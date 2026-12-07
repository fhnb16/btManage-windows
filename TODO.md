# To do: Windows

## Needs trying on real hardware

- Sharing with other btManage (0.5.0, `Sharing.cs`, `Interop/ShareSession.cs`, the Share page, `MainWindow.Share.cs`): the firewall question at the first start, finding a phone on the same network, pairing by code both ways, text and files, the notification of an item received while the window is closed, the paired devices kept after a restart.
- Adding a device (0.5.0, `Bluetooth/PairingSearch.cs`, `MainWindow.Pairing.cs`): headphones in pairing mode show up, pairing goes through, the code comparison of a device that shows one, an old headset that wants "0000".
- The update button reads "Try again" after a failed check or installation, and does that.
- The developer console (0.6.0, `ConsoleWindow.cs`, `Bluetooth/DeviceConsole.cs`), written without a build: GATT on a Bluetooth LE mouse (connect lists the characteristics, read 2A19, subscribe), a serial module on SPP with AT commands, the Fast Pair ring on Fast Pair earbuds. The window follows the theme and backdrop; the log stays scrolled to its end.

- Headphone settings over the maker's channel (0.8.0, `Bluetooth/VendorLinks.cs`, `MainWindow.Maker.cs`, `MakerText.cs`), built, never run. To try with any supported pair: the channel opens by itself once the headphones connect; the card shows the settings with the current values; a change takes; sliders send once they rest; the card goes grey when the headphones leave and comes back when they return. A model whose service record Windows does not list cannot be opened (the core's fallback is a bare channel number, which Windows cannot dial). GATT makers (some Baseus, QCY, Skullcandy) need a look at whether Windows wants the LE device paired first.

- Connect and disconnect of audio devices (`Bluetooth/AudioConnection.cs`). Finding the audio filters is checked; sending the request is not.
- "Use for sound" (0.7.0, `AudioConnection.MakeDefault`): the stereo output becomes the default for sound, the hands-free output and microphone the default for calls, through `IPolicyConfig`, which is outside the public interface. Built, not run. To try: the sound flyout shows the headphones as the output afterwards; a call in Teams uses their microphone; on Windows 11 with one joined endpoint per headset, that one takes every role.
- Removing a pairing.
- Fast Pair earbuds, Xbox controllers on Bluetooth Classic, DUALSHOCK 4 and DualSense.
- Windows 10: Acrylic fallback, tray glyph on the older icon font, the installer.
- Windows on ARM.
- The installer (`installer/btManage.iss`) has not been built yet, neither locally nor on a runner.
- A click on a notification opening the window on the device.
- The Material design and the settings that now apply without a restart (`Appearance`, 0.3.0): written without a build or a look at the result. Switch design, theme, accent and backdrop back and forth with both windows open and check that every surface, text colour, the caption buttons, the chart and the dialogs follow. The accent is the least certain: whether the controls take a new accent colour without a restart depends on how WinUI resolves the accent brushes.

## Devices and data

- Audio codec in use. Windows gives applications no way to ask; the only known route is tracing the Bluetooth audio driver, which needs administrator rights.
- AirPods controls: noise control, conversation awareness, ear detection, levels in steps of 1 %. These go over AAP on L2CAP, which Windows applications cannot open without a kernel driver. The packets themselves are in the core (`apple::aap`), as Android and Linux use them. The way to it: a KMDF Bluetooth profile driver (the shape of Microsoft's `bthecho` sample) that binds to the AirPods' AAP service entry, opens L2CAP PSM 0x1001 with BRBs and hands packets to the application through an IOCTL interface. It needs the WDK, and either Microsoft's attestation signing (an EV certificate and a Partner Center account) or test-signing mode on each computer.
- Headphones of makers without a public description of their protocol (HOCO and the like). Many have no way to switch noise control from a phone or computer at all.
- Battery of Bluetooth Classic keyboards and mice that report it only in a HID report (generic battery strength usage).
- Direct read of the GATT Battery Service for Bluetooth LE devices Windows does not keep a level for.
- Phones: the level a phone reports to a hands-free unit.
- Tell two pairs of the same earbud model apart.
- Per-device options: a name of your own, an icon, hide from the list.

## Interface

- Tray menu in the dark theme. The Win32 menu follows the light theme only.
- Battery level in the tray icon itself, for a device of the user's choice.
- The language without a restart.
- Second language pass by a native English speaker.

## Distribution

- Code signing. The workflow is ready for a certificate (`WINDOWS_CERTIFICATE_BASE64`, `WINDOWS_CERTIFICATE_PASSWORD`); the uninstaller inside the installer is not signed by it yet.
- Trim the self-contained build, about 170 MB unpacked.
- MSIX package and the Microsoft Store.
- winget manifest.

## Beyond Bluetooth devices

The application is meant to grow into a general companion utility:

- AirPlay: receive audio and screen from Apple devices, and send to AirPlay receivers.
- AirDrop: receive files from, and send files to, Apple devices nearby.
- Nearby Share / Quick Share with Android devices.
- Clipboard and notification sync with a paired phone.
