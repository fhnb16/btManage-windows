using System.Collections.Concurrent;
using BtManage.Interop;
using Windows.Devices.Bluetooth;
using Windows.Devices.Bluetooth.GenericAttributeProfile;
using Windows.Devices.Bluetooth.Rfcomm;
using Windows.Networking.Sockets;
using Windows.Security.Cryptography;
using Windows.Storage.Streams;

namespace BtManage.Bluetooth;

/// <summary>
/// Opens the makers' own channels to connected headphones, as the core asks: an RFCOMM serial
/// channel or a GATT service. What the device says goes to the core, which reads the levels and
/// the settings out of it and gives back what to send; the settings then show on the device's
/// page. Windows cannot open an L2CAP channel (AirPods' accessory protocol), so those are left
/// alone. Nothing here has been tried with real headphones.
/// </summary>
internal sealed class VendorLinks : IDisposable
{
    /// <summary>After a link fails to open, wait this long before trying the device again.</summary>
    private static readonly TimeSpan Retry = TimeSpan.FromMinutes(2);

    private readonly DeviceMonitor _monitor;
    private readonly ConcurrentDictionary<string, Link> _links = new();
    private readonly ConcurrentDictionary<string, DateTime> _failed = new();
    private readonly HashSet<string> _unsupported = [];
    private bool _disposed;

    public VendorLinks(DeviceMonitor monitor)
    {
        _monitor = monitor;
        _monitor.Changed += OnChanged;
        _monitor.Tick += OnTick;
    }

    /// <summary>Raised on the thread that noticed it when a device's link opens or closes.</summary>
    public event Action? LinksChanged;

    /// <summary>Whether the maker's channel of a device is open.</summary>
    public bool IsOpen(string deviceId) => _links.ContainsKey(deviceId);

    /// <summary>Whether the core knows the device's maker but Windows cannot open its channel.</summary>
    public bool IsUnsupported(string deviceId)
    {
        lock (_unsupported)
        {
            return _unsupported.Contains(deviceId);
        }
    }

    /// <summary>Changes a setting of a device over its maker's protocol.</summary>
    public void Set(string deviceId, string key, int value)
    {
        if (!_links.TryGetValue(deviceId, out var link))
        {
            return;
        }

        _ = link.SendAsync(_monitor.VendorSet(deviceId, key, value));
    }

    public void Dispose()
    {
        _disposed = true;
        _monitor.Changed -= OnChanged;
        _monitor.Tick -= OnTick;
        foreach (var id in _links.Keys.ToList())
        {
            Close(id, tellCore: false);
        }
    }

    /// <summary>Opens links to the paired devices that came, closes those of the ones that left.</summary>
    private void OnChanged()
    {
        if (_disposed)
        {
            return;
        }

        var connected = _monitor.Current.Devices
            .Where(device => device is { Paired: true, Connected: true, Address: not null })
            .ToDictionary(device => device.Id);

        foreach (var id in _links.Keys.Where(id => !connected.ContainsKey(id)).ToList())
        {
            Close(id, tellCore: true);
        }

        foreach (var device in connected.Values)
        {
            if (_links.ContainsKey(device.Id) || IsUnsupported(device.Id))
            {
                continue;
            }

            if (_failed.TryGetValue(device.Id, out var at) && DateTime.UtcNow - at < Retry)
            {
                continue;
            }

            _ = OpenAsync(device);
        }
    }

    private void OnTick()
    {
        foreach (var (id, link) in _links)
        {
            var send = _monitor.VendorTick(id);
            if (send.Count > 0)
            {
                _ = link.SendAsync(send);
            }
        }
    }

    private async Task OpenAsync(Device device)
    {
        if (DeviceConsole.Address(device.Address) is not { } address)
        {
            return;
        }

        // Taken before the first await, so a second change does not open a second link.
        var placeholder = new Link(device.Id, this);
        if (!_links.TryAdd(device.Id, placeholder))
        {
            return;
        }

        try
        {
            if (_monitor.VendorOpen(device.Id) is not { } open)
            {
                // No maker's protocol fits; ask again only after a while.
                _links.TryRemove(device.Id, out _);
                _failed[device.Id] = DateTime.UtcNow;
                return;
            }

            var opened = open.Transport.Kind switch
            {
                "rfcomm" => await placeholder.OpenRfcommAsync(address, open.Transport),
                "gatt" => await placeholder.OpenGattAsync(address, open.Transport),
                _ => false,
            };

            if (open.Transport.Kind is not ("rfcomm" or "gatt"))
            {
                lock (_unsupported)
                {
                    _unsupported.Add(device.Id);
                }
            }

            if (!opened)
            {
                Close(device.Id, tellCore: true);
                _failed[device.Id] = DateTime.UtcNow;
                return;
            }

            _failed.TryRemove(device.Id, out _);
            LinksChanged?.Invoke();
            await placeholder.SendAsync(open.Send);
        }
        catch (Exception)
        {
            Close(device.Id, tellCore: true);
            _failed[device.Id] = DateTime.UtcNow;
        }
    }

    private void Received(string deviceId, byte[] bytes)
    {
        if (_disposed || !_links.TryGetValue(deviceId, out var link))
        {
            return;
        }

        var send = _monitor.VendorReceive(deviceId, bytes);
        if (send.Count > 0)
        {
            _ = link.SendAsync(send);
        }
    }

    private void Close(string deviceId, bool tellCore)
    {
        if (_links.TryRemove(deviceId, out var link))
        {
            link.Dispose();
            if (tellCore && !_disposed)
            {
                _monitor.VendorClose(deviceId);
            }

            LinksChanged?.Invoke();
        }
    }

    /// <summary>One open channel: a serial socket, or a GATT service's two characteristics.</summary>
    private sealed class Link(string deviceId, VendorLinks owner) : IDisposable
    {
        private readonly SemaphoreSlim _sending = new(1, 1);
        private StreamSocket? _socket;
        private DataWriter? _writer;
        private BluetoothLEDevice? _le;
        private GattCharacteristic? _write;
        private GattCharacteristic? _notify;
        private bool _closed;

        public async Task<bool> OpenRfcommAsync(ulong address, VendorTransport transport)
        {
            if (!Guid.TryParse(transport.Uuid, out var uuid))
            {
                return false;
            }

            using var device = await BluetoothDevice.FromBluetoothAddressAsync(address);
            if (device is null)
            {
                return false;
            }

            var services = await device.GetRfcommServicesForIdAsync(RfcommServiceId.FromUuid(uuid), BluetoothCacheMode.Uncached);
            if (services.Services.Count == 0)
            {
                // Windows reaches a channel only through the service record; a channel number
                // alone (the core's fallback) cannot be opened here.
                return false;
            }

            var service = services.Services[0];
            var socket = new StreamSocket();
            var protection = transport.Secure
                ? SocketProtectionLevel.BluetoothEncryptionWithAuthentication
                : SocketProtectionLevel.BluetoothEncryptionAllowNullAuthentication;
            await socket.ConnectAsync(service.ConnectionHostName, service.ConnectionServiceName, protection);
            if (_closed)
            {
                socket.Dispose();
                return false;
            }

            _socket = socket;
            _writer = new DataWriter(socket.OutputStream);
            _ = ReadLoopAsync(socket);
            return true;
        }

        public async Task<bool> OpenGattAsync(ulong address, VendorTransport transport)
        {
            if (!Guid.TryParse(transport.Service, out var serviceId)
                || !Guid.TryParse(transport.Write, out var writeId)
                || !Guid.TryParse(transport.Notify, out var notifyId))
            {
                return false;
            }

            var target = DeviceConsole.Address(transport.Address) ?? address;
            var le = await BluetoothLEDevice.FromBluetoothAddressAsync(target);
            if (le is null)
            {
                return false;
            }

            _le = le;
            var services = await le.GetGattServicesForUuidAsync(serviceId, BluetoothCacheMode.Uncached);
            if (services.Status != GattCommunicationStatus.Success || services.Services.Count == 0)
            {
                return false;
            }

            var service = services.Services[0];
            var write = await service.GetCharacteristicsForUuidAsync(writeId, BluetoothCacheMode.Uncached);
            var notify = writeId == notifyId ? write : await service.GetCharacteristicsForUuidAsync(notifyId, BluetoothCacheMode.Uncached);
            if (write.Characteristics.Count == 0 || notify.Characteristics.Count == 0)
            {
                return false;
            }

            _write = write.Characteristics[0];
            _notify = notify.Characteristics[0];
            _notify.ValueChanged += OnValueChanged;
            var indicate = _notify.CharacteristicProperties.HasFlag(GattCharacteristicProperties.Indicate)
                && !_notify.CharacteristicProperties.HasFlag(GattCharacteristicProperties.Notify);
            var status = await _notify.WriteClientCharacteristicConfigurationDescriptorAsync(indicate
                ? GattClientCharacteristicConfigurationDescriptorValue.Indicate
                : GattClientCharacteristicConfigurationDescriptorValue.Notify);
            return status == GattCommunicationStatus.Success && !_closed;
        }

        private void OnValueChanged(GattCharacteristic sender, GattValueChangedEventArgs args)
        {
            CryptographicBuffer.CopyToByteArray(args.CharacteristicValue, out var bytes);
            if (bytes is { Length: > 0 })
            {
                owner.Received(deviceId, bytes);
            }
        }

        private async Task ReadLoopAsync(StreamSocket socket)
        {
            try
            {
                using var reader = new DataReader(socket.InputStream) { InputStreamOptions = InputStreamOptions.Partial };
                while (!_closed)
                {
                    var count = await reader.LoadAsync(1024);
                    if (count == 0)
                    {
                        break;
                    }

                    var bytes = new byte[count];
                    reader.ReadBytes(bytes);
                    owner.Received(deviceId, bytes);
                }
            }
            catch (Exception)
            {
                // The headphones went away or closed the channel.
            }

            if (!_closed)
            {
                owner.Close(deviceId, tellCore: true);
            }
        }

        /// <summary>Sends packets in hexadecimal, in order, one after another.</summary>
        public async Task SendAsync(IReadOnlyList<string> packets)
        {
            if (packets.Count == 0)
            {
                return;
            }

            await _sending.WaitAsync();
            try
            {
                foreach (var hex in packets)
                {
                    if (_closed)
                    {
                        return;
                    }

                    var bytes = Convert.FromHexString(hex);
                    if (_writer is { } writer)
                    {
                        writer.WriteBytes(bytes);
                        await writer.StoreAsync();
                    }
                    else if (_write is { } characteristic)
                    {
                        var option = characteristic.CharacteristicProperties.HasFlag(GattCharacteristicProperties.WriteWithoutResponse)
                            ? GattWriteOption.WriteWithoutResponse
                            : GattWriteOption.WriteWithResponse;
                        await characteristic.WriteValueWithResultAsync(CryptographicBuffer.CreateFromByteArray(bytes), option);
                    }
                }
            }
            catch (Exception)
            {
                // A write that failed: the read loop or the next change closes the link.
            }
            finally
            {
                _sending.Release();
            }
        }

        public void Dispose()
        {
            _closed = true;
            if (_notify is { } notify)
            {
                notify.ValueChanged -= OnValueChanged;
            }

            _notify = null;
            _write = null;
            _le?.Dispose();
            _le = null;
            _writer?.Dispose();
            _writer = null;
            _socket?.Dispose();
            _socket = null;
        }
    }
}
