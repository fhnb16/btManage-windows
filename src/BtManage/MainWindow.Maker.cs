using BtManage.Bluetooth;
using BtManage.Interop;
using Microsoft.UI.Dispatching;
using Microsoft.UI.Xaml;
using Microsoft.UI.Xaml.Controls;
using Microsoft.UI.Xaml.Controls.Primitives;

namespace BtManage;

/// <summary>
/// The headphone settings the maker's own protocol offers (noise control, equalizer and the
/// rest), as the core reports them on the device. The rows are built again only when what is
/// offered changes; otherwise only their values move, so a control the user holds is not
/// replaced under the pointer. Not tried with real headphones.
/// </summary>
public sealed partial class MainWindow
{
    /// <summary>A slider sends its value once it has rested this long.</summary>
    private static readonly TimeSpan SliderRest = TimeSpan.FromMilliseconds(300);

    private string _makerSignature = string.Empty;
    private readonly Dictionary<string, Control> _makerControls = [];
    private readonly Dictionary<string, TextBlock> _makerValues = [];
    private readonly Dictionary<string, int> _makerPending = [];
    private DispatcherQueueTimer? _makerTimer;
    private string? _makerDevice;

    private void ShowMaker(Device device)
    {
        var settings = device.MakerSettings;
        var unsupported = _links?.IsUnsupported(device.Id) == true;
        if (settings.Count == 0 && !unsupported)
        {
            MakerPanel.Visibility = Visibility.Collapsed;
            ClearMaker();
            return;
        }

        MakerPanel.Visibility = Visibility.Visible;
        MakerTitle.Text = device.Brand is { } brand
            ? $"{Strings.Get("MakerSection")}, {MakerText.Brand(brand)}"
            : Strings.Get("MakerSection");
        MakerNote.Text = Strings.Get(settings.Count == 0 ? "MakerNoLink" : "MakerUntested");

        var signature = device.Id + "\n" + string.Join('\n', settings.Select(setting =>
            $"{setting.Key}|{setting.Type}|{setting.Min}|{setting.Max}|{setting.Step}|"
            + string.Join(',', (setting.Options ?? []).Select(option => $"{option.Value}={option.Label}"))));
        var open = _links?.IsOpen(device.Id) == true;

        _updating = true;
        try
        {
            if (signature != _makerSignature)
            {
                ClearMaker();
                _makerSignature = signature;
                _makerDevice = device.Id;
                foreach (var setting in settings)
                {
                    MakerRows.Children.Add(MakerRow(device.Id, setting));
                }
            }

            foreach (var setting in settings)
            {
                ShowMakerValue(setting, open);
            }
        }
        finally
        {
            _updating = false;
        }
    }

    private void ClearMaker()
    {
        MakerRows.Children.Clear();
        _makerControls.Clear();
        _makerValues.Clear();
        _makerPending.Clear();
        _makerSignature = string.Empty;
        _makerDevice = null;
    }

    /// <summary>One setting: its name on the left, its control on the right.</summary>
    private Grid MakerRow(string deviceId, MakerSetting setting)
    {
        var row = new Grid { ColumnSpacing = 16, MinHeight = 36 };
        row.ColumnDefinitions.Add(new ColumnDefinition { Width = new GridLength(1, GridUnitType.Star) });
        row.ColumnDefinitions.Add(new ColumnDefinition { Width = GridLength.Auto });
        row.Children.Add(new TextBlock
        {
            Text = MakerText.Key(setting.Key),
            TextWrapping = TextWrapping.Wrap,
            VerticalAlignment = VerticalAlignment.Center,
        });

        FrameworkElement control;
        switch (setting.Type)
        {
            case "switch":
            {
                var toggle = new ToggleSwitch { OnContent = string.Empty, OffContent = string.Empty, MinWidth = 0 };
                toggle.Toggled += (_, _) =>
                {
                    if (!_updating)
                    {
                        SetMaker(deviceId, setting.Key, toggle.IsOn ? 1 : 0);
                    }
                };
                _makerControls[setting.Key] = toggle;
                control = toggle;
                break;
            }

            case "choice":
            {
                var options = setting.Options ?? [];
                var box = new ComboBox { MinWidth = 176 };
                foreach (var option in options)
                {
                    box.Items.Add(MakerText.Option(option.Label));
                }

                box.SelectionChanged += (_, _) =>
                {
                    if (!_updating && box.SelectedIndex >= 0 && box.SelectedIndex < options.Count)
                    {
                        SetMaker(deviceId, setting.Key, options[box.SelectedIndex].Value);
                    }
                };
                _makerControls[setting.Key] = box;
                control = box;
                break;
            }

            default:
            {
                var slider = new Slider
                {
                    Minimum = setting.Min ?? 0,
                    Maximum = setting.Max ?? 100,
                    StepFrequency = Math.Max(1, setting.Step ?? 1),
                    SnapsTo = SliderSnapsTo.StepValues,
                    Width = 200,
                };
                var value = new TextBlock
                {
                    MinWidth = 32,
                    TextAlignment = TextAlignment.Right,
                    VerticalAlignment = VerticalAlignment.Center,
                    Style = Appearance.Style("BtmSecondaryTextStyle"),
                };
                slider.ValueChanged += (_, args) =>
                {
                    value.Text = ((int)args.NewValue).ToString(System.Globalization.CultureInfo.CurrentCulture);
                    if (!_updating)
                    {
                        RestSlider(deviceId, setting.Key, (int)Math.Round(args.NewValue));
                    }
                };
                _makerControls[setting.Key] = slider;
                _makerValues[setting.Key] = value;
                var pair = new StackPanel { Orientation = Orientation.Horizontal, Spacing = 8 };
                pair.Children.Add(value);
                pair.Children.Add(slider);
                control = pair;
                break;
            }
        }

        control.VerticalAlignment = VerticalAlignment.Center;
        Grid.SetColumn(control, 1);
        row.Children.Add(control);
        return row;
    }

    /// <summary>Puts the value the core reports into a setting's control. Unknown stays empty.</summary>
    private void ShowMakerValue(MakerSetting setting, bool open)
    {
        if (!_makerControls.TryGetValue(setting.Key, out var control))
        {
            return;
        }

        control.IsEnabled = open;
        switch (control)
        {
            case ToggleSwitch toggle:
                toggle.IsOn = setting.Value is 1;
                break;
            case ComboBox box:
                var options = setting.Options ?? [];
                var index = setting.Value is { } chosen ? options.ToList().FindIndex(option => option.Value == chosen) : -1;
                if (box.SelectedIndex != index)
                {
                    box.SelectedIndex = index;
                }

                break;
            case Slider slider when !_makerPending.ContainsKey(setting.Key):
                if (setting.Value is { } level)
                {
                    slider.Value = level;
                }

                if (_makerValues.TryGetValue(setting.Key, out var text))
                {
                    text.Text = setting.Value?.ToString(System.Globalization.CultureInfo.CurrentCulture) ?? string.Empty;
                }

                break;
        }
    }

    /// <summary>Remembers a slider's value and sends it once the slider rests.</summary>
    private void RestSlider(string deviceId, string key, int value)
    {
        _makerPending[key] = value;
        if (_makerTimer is null)
        {
            _makerTimer = DispatcherQueue.CreateTimer();
            _makerTimer.IsRepeating = false;
            _makerTimer.Tick += (_, _) => SendPendingSliders();
        }

        _makerTimer.Interval = SliderRest;
        _makerTimer.Stop();
        _makerTimer.Start();
    }

    private void SendPendingSliders()
    {
        if (_makerDevice is not { } deviceId)
        {
            _makerPending.Clear();
            return;
        }

        var pending = _makerPending.ToList();
        _makerPending.Clear();
        foreach (var (key, value) in pending)
        {
            SetMaker(deviceId, key, value);
        }
    }

    private void SetMaker(string deviceId, string key, int value) => _links?.Set(deviceId, key, value);
}
