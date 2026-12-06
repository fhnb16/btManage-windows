using System.Runtime.InteropServices;

namespace BtManage.Bluetooth;

/// <summary>
/// Connects and disconnects the audio profiles of a Bluetooth device.
///
/// Windows has no public Bluetooth call for this. The audio driver has one: every Bluetooth
/// audio endpoint hangs off a kernel streaming filter that accepts the documented properties
/// KSPROPERTY_ONESHOT_RECONNECT and KSPROPERTY_ONESHOT_DISCONNECT. This class walks from the
/// audio endpoints to those filters and matches them to a device by the device node each
/// filter belongs to.
/// </summary>
internal static class AudioConnection
{
    private static readonly Guid BluetoothAudio = new("7FA06C40-B8F6-4C7E-8556-E8C33A12E54D");
    private const uint OneShotReconnect = 0;
    private const uint OneShotDisconnect = 1;
    private const uint PropertyTypeGet = 1;

    /// <summary>Instance identifier of the device node a kernel streaming filter belongs to.</summary>
    private static readonly PropertyKey DeviceInstanceId = new(new Guid("78C34FC8-104A-4ACA-9EA4-524D52996E57"), 256);

    private const int Render = 0;
    private const int Capture = 1;
    private const int AllDataFlows = 2;
    private const int ActiveState = 0x01;
    private const int AllStates = 0x0F;
    private const int RoleConsole = 0;
    private const int RoleMultimedia = 1;
    private const int RoleCommunications = 2;
    private const int ClsCtxAll = 23;
    private const int StorageRead = 0;
    private const ushort VariantString = 31;

    /// <summary>Whether Windows has audio endpoints for the device, connected or not.</summary>
    /// <param name="nodes">Instance identifiers of the device's nodes; see <see cref="SystemDeviceSource.NodesOf"/>.</param>
    public static bool Supports(IReadOnlySet<string> nodes) => Filters(nodes).Count > 0;

    /// <summary>Asks the audio driver to connect the device's audio profiles.</summary>
    public static bool Connect(IReadOnlySet<string> nodes) => Send(nodes, OneShotReconnect);

    /// <summary>Asks the audio driver to drop the device's audio profiles.</summary>
    public static bool Disconnect(IReadOnlySet<string> nodes) => Send(nodes, OneShotDisconnect);

    private static bool Send(IReadOnlySet<string> nodes, uint property)
    {
        var sent = false;
        foreach (var control in Filters(nodes))
        {
            var request = new KsProperty { Set = BluetoothAudio, Id = property, Flags = PropertyTypeGet };
            sent |= control.KsProperty(ref request, (uint)Marshal.SizeOf<KsProperty>(), 0, 0, out _) >= 0;
        }

        return sent;
    }

    /// <summary>
    /// Makes the device the default for sound and for calls, as choosing it in the sound
    /// settings does: its stereo output for everything, its hands-free output and microphone
    /// for calls. True when Windows took the output for sound.
    ///
    /// Windows has no public call for this. <c>IPolicyConfig</c> is the interface its own
    /// sound settings use; it has kept its place since Windows 7, and SoundSwitch and
    /// EarTrumpet rely on it. Not tried on a device here.
    /// </summary>
    public static bool MakeDefault(IReadOnlySet<string> nodes)
    {
        try
        {
            var outputs = Endpoints(nodes, Render);
            if (outputs.Count == 0)
            {
                return false;
            }

            // Windows 11 may join both profiles in one endpoint; then it takes every role.
            var music = outputs.Where(output => !output.HandsFree).Select(output => output.Id).FirstOrDefault() ?? outputs[0].Id;
            var calls = outputs.Where(output => output.HandsFree).Select(output => output.Id).FirstOrDefault() ?? music;
            var policy = (IPolicyConfig)new PolicyConfigClient();
            var done = policy.SetDefaultEndpoint(music, RoleConsole) >= 0;
            done &= policy.SetDefaultEndpoint(music, RoleMultimedia) >= 0;
            _ = policy.SetDefaultEndpoint(calls, RoleCommunications);

            // The microphone only for calls: as the default for everything it would pull
            // the headphones into hands-free sound whenever any program listened.
            if (Endpoints(nodes, Capture).Select(input => input.Id).FirstOrDefault() is { } microphone)
            {
                _ = policy.SetDefaultEndpoint(microphone, RoleCommunications);
            }

            return done;
        }
        catch (Exception exception) when (exception is COMException or InvalidCastException)
        {
            return false;
        }
    }

    private static List<IKsControl> Filters(IReadOnlySet<string> nodes) =>
        [.. Enumerate().Where(filter => nodes.Contains(filter.Node)).Select(filter => filter.Control)];

    /// <summary>Every audio filter with its device node, once each: a device has one per profile.</summary>
    private static List<(string Node, IKsControl Control)> Enumerate()
    {
        var filters = new List<(string, IKsControl)>();
        var seen = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
        try
        {
            var enumerator = (IMMDeviceEnumerator)new MMDeviceEnumerator();
            if (enumerator.EnumAudioEndpoints(AllDataFlows, AllStates, out var endpoints) < 0
                || endpoints.GetCount(out var count) < 0)
            {
                return filters;
            }

            var controlId = typeof(IKsControl).GUID;
            for (uint index = 0; index < count; index++)
            {
                if (endpoints.Item(index, out var endpoint) < 0
                    || Filter(enumerator, endpoint) is not (var filterId, var filter, var node)
                    || !seen.Add(filterId)
                    || filter.Activate(ref controlId, ClsCtxAll, 0, out var control) < 0)
                {
                    continue;
                }

                filters.Add((node, (IKsControl)control));
            }
        }
        catch (Exception exception) when (exception is COMException or InvalidCastException)
        {
            // No audio service, or an endpoint without a topology: nothing to control.
        }

        return filters;
    }

    /// <summary>
    /// The active endpoints of the device in one direction, with whether each is the
    /// hands-free one.
    /// </summary>
    private static List<(string Id, bool HandsFree)> Endpoints(IReadOnlySet<string> nodes, int flow)
    {
        var found = new List<(string, bool)>();
        var enumerator = (IMMDeviceEnumerator)new MMDeviceEnumerator();
        if (enumerator.EnumAudioEndpoints(flow, ActiveState, out var endpoints) < 0
            || endpoints.GetCount(out var count) < 0)
        {
            return found;
        }

        for (uint index = 0; index < count; index++)
        {
            if (endpoints.Item(index, out var endpoint) < 0
                || endpoint.GetId(out var id) < 0
                || Filter(enumerator, endpoint) is not (_, _, var node)
                || !nodes.Contains(node))
            {
                continue;
            }

            found.Add((id, node.StartsWith("BTHHFENUM", StringComparison.OrdinalIgnoreCase)));
        }

        return found;
    }

    /// <summary>
    /// The Bluetooth kernel streaming filter behind an endpoint: endpoint → its topology →
    /// the first connector → the filter on the other side, with the device node it belongs
    /// to. Null for an endpoint that is not Bluetooth.
    /// </summary>
    private static (string Id, IMMDevice Filter, string Node)? Filter(IMMDeviceEnumerator enumerator, IMMDevice endpoint)
    {
        var topologyId = typeof(IDeviceTopology).GUID;
        if (endpoint.Activate(ref topologyId, ClsCtxAll, 0, out var topology) < 0
            || ((IDeviceTopology)topology).GetConnector(0, out var connector) < 0
            || connector.GetDeviceIdConnectedTo(out var filterId) < 0
            || enumerator.GetDevice(filterId, out var filter) < 0
            || ReadString(filter, DeviceInstanceId) is not { Length: > 0 } node
            || !node.StartsWith("BTH", StringComparison.OrdinalIgnoreCase))
        {
            return null;
        }

        return (filterId, filter, node);
    }

    private static string? ReadString(IMMDevice device, PropertyKey key)
    {
        if (device.OpenPropertyStore(StorageRead, out var store) < 0 || store.GetValue(ref key, out var value) < 0)
        {
            return null;
        }

        try
        {
            return value.Type == VariantString ? Marshal.PtrToStringUni(value.Pointer) : null;
        }
        finally
        {
            PropVariantClear(ref value);
        }
    }

    [DllImport("ole32.dll")]
    private static extern int PropVariantClear(ref PropVariant value);

    [StructLayout(LayoutKind.Sequential)]
    private struct PropertyKey(Guid format, uint id)
    {
        public Guid Format = format;
        public uint Id = id;
    }

    [StructLayout(LayoutKind.Sequential)]
    private struct PropVariant
    {
        public ushort Type;
        public ushort Reserved1;
        public ushort Reserved2;
        public ushort Reserved3;
        public nint Pointer;
        public nint Padding;
    }

    [StructLayout(LayoutKind.Sequential)]
    private struct KsProperty
    {
        public Guid Set;
        public uint Id;
        public uint Flags;
    }

    [ComImport]
    [Guid("BCDE0395-E52F-467C-8E3D-C4579291692E")]
    private class MMDeviceEnumerator;

    [ComImport]
    [Guid("A95664D2-9614-4F35-A746-DE8DB63617E6")]
    [InterfaceType(ComInterfaceType.InterfaceIsIUnknown)]
    private interface IMMDeviceEnumerator
    {
        [PreserveSig]
        int EnumAudioEndpoints(int dataFlow, int stateMask, out IMMDeviceCollection devices);

        [PreserveSig]
        int GetDefaultAudioEndpoint(int dataFlow, int role, out IMMDevice endpoint);

        [PreserveSig]
        int GetDevice([MarshalAs(UnmanagedType.LPWStr)] string id, out IMMDevice device);
    }

    [ComImport]
    [Guid("0BD7A1BE-7A1A-44DB-8397-CC5392387B5E")]
    [InterfaceType(ComInterfaceType.InterfaceIsIUnknown)]
    private interface IMMDeviceCollection
    {
        [PreserveSig]
        int GetCount(out uint count);

        [PreserveSig]
        int Item(uint index, out IMMDevice device);
    }

    [ComImport]
    [Guid("D666063F-1587-4E43-81F1-B948E807363F")]
    [InterfaceType(ComInterfaceType.InterfaceIsIUnknown)]
    private interface IMMDevice
    {
        [PreserveSig]
        int Activate(ref Guid interfaceId, int context, nint activationParameters, [MarshalAs(UnmanagedType.IUnknown)] out object instance);

        [PreserveSig]
        int OpenPropertyStore(int access, out IPropertyStore store);

        [PreserveSig]
        int GetId([MarshalAs(UnmanagedType.LPWStr)] out string id);

        [PreserveSig]
        int GetState(out int state);
    }

    [ComImport]
    [Guid("886D8EEB-8CF2-4446-8D02-CDBA1DBDCF99")]
    [InterfaceType(ComInterfaceType.InterfaceIsIUnknown)]
    private interface IPropertyStore
    {
        [PreserveSig]
        int GetCount(out uint count);

        [PreserveSig]
        int GetAt(uint index, out PropertyKey key);

        [PreserveSig]
        int GetValue(ref PropertyKey key, out PropVariant value);
    }

    [ComImport]
    [Guid("2A07407E-6497-4A18-9787-32F79BD0D98F")]
    [InterfaceType(ComInterfaceType.InterfaceIsIUnknown)]
    private interface IDeviceTopology
    {
        [PreserveSig]
        int GetConnectorCount(out uint count);

        [PreserveSig]
        int GetConnector(uint index, out IConnector connector);
    }

    [ComImport]
    [Guid("9C2C4058-23F5-41DE-877A-DF3AF236A09E")]
    [InterfaceType(ComInterfaceType.InterfaceIsIUnknown)]
    private interface IConnector
    {
        [PreserveSig]
        int GetType(out int type);

        [PreserveSig]
        int GetDataFlow(out int flow);

        [PreserveSig]
        int ConnectTo(IConnector connector);

        [PreserveSig]
        int Disconnect();

        [PreserveSig]
        int IsConnected([MarshalAs(UnmanagedType.Bool)] out bool connected);

        [PreserveSig]
        int GetConnectedTo(out IConnector connector);

        [PreserveSig]
        int GetConnectorIdConnectedTo([MarshalAs(UnmanagedType.LPWStr)] out string id);

        [PreserveSig]
        int GetDeviceIdConnectedTo([MarshalAs(UnmanagedType.LPWStr)] out string id);
    }

    [ComImport]
    [Guid("870AF99C-171D-4F9E-AF0D-E63DF40C2BC9")]
    private class PolicyConfigClient;

    /// <summary>
    /// The interface of Windows' sound settings, outside the public interface. Only
    /// <see cref="SetDefaultEndpoint"/> is called; the methods before it hold their places
    /// in the table.
    /// </summary>
    [ComImport]
    [Guid("F8679F50-850A-41CF-9C72-430F290290C8")]
    [InterfaceType(ComInterfaceType.InterfaceIsIUnknown)]
    private interface IPolicyConfig
    {
        [PreserveSig]
        int GetMixFormat(nint id, nint format);

        [PreserveSig]
        int GetDeviceFormat(nint id, int useDefault, nint format);

        [PreserveSig]
        int ResetDeviceFormat(nint id);

        [PreserveSig]
        int SetDeviceFormat(nint id, nint endpointFormat, nint mixFormat);

        [PreserveSig]
        int GetProcessingPeriod(nint id, int useDefault, nint defaultPeriod, nint minimumPeriod);

        [PreserveSig]
        int SetProcessingPeriod(nint id, nint period);

        [PreserveSig]
        int GetShareMode(nint id, nint mode);

        [PreserveSig]
        int SetShareMode(nint id, nint mode);

        [PreserveSig]
        int GetPropertyValue(nint id, nint key, nint value);

        [PreserveSig]
        int SetPropertyValue(nint id, nint key, nint value);

        [PreserveSig]
        int SetDefaultEndpoint([MarshalAs(UnmanagedType.LPWStr)] string id, int role);

        [PreserveSig]
        int SetEndpointVisibility([MarshalAs(UnmanagedType.LPWStr)] string id, int visible);
    }

    [ComImport]
    [Guid("28F54685-06FD-11D2-B27A-00A0C9223196")]
    [InterfaceType(ComInterfaceType.InterfaceIsIUnknown)]
    private interface IKsControl
    {
        [PreserveSig]
        int KsProperty(ref KsProperty property, uint propertyLength, nint data, uint dataLength, out uint bytesReturned);
    }
}
