# Writes the two string tables, Strings/en-US and Strings/ru-RU Resources.resw, from the
# one list below, so a string and its translation stay side by side.
#
#   pwsh tools/make-strings.ps1
#
# Format of a line: Key | English | Russian. The generated .resw files are committed.

$strings = @'
AppName | btManage | btManage
UnknownApple | Apple headphones | Наушники Apple
UnknownFastPair | Fast Pair earbuds | Наушники Fast Pair

KindEarbuds | Earbuds | Наушники
KindHeadphones | Headphones | Наушники
KindHeadset | Headset | Гарнитура
KindSpeaker | Speaker | Колонка
KindMouse | Mouse | Мышь
KindKeyboard | Keyboard | Клавиатура
KindGamepad | Game controller | Геймпад
KindRemote | Remote | Пульт
KindPhone | Phone | Телефон
KindTablet | Tablet | Планшет
KindComputer | Computer | Компьютер
KindWatch | Watch | Часы
KindWearable | Wearable | Носимое устройство
KindCar | Car | Автомобиль
KindOther | Bluetooth device | Устройство Bluetooth

RoleLeft | Left | Левый
RoleRight | Right | Правый
RoleCase | Case | Кейс
RoleMain | Battery | Заряд
InEar | in ear | в ухе
Charging | charging | заряжается
PercentFormat | {0}% | {0} %

StatusConnected | Connected | Подключено
StatusNearby | Nearby | Рядом
StatusDisconnected | Not connected | Не подключено
AgeMinutes | {0} min ago | {0} мин назад
AgeHours | {0} h ago | {0} ч назад
AgeDays | {0} d ago | {0} дн назад
EstimateHoursMinutes | About {0} h {1} min left | Хватит примерно на {0} ч {1} мин
EstimateHours | About {0} h left | Хватит примерно на {0} ч
EstimateMinutes | About {0} min left | Хватит примерно на {0} мин

EmptyTitle | No active devices | Нет активных устройств
EmptyHint | Connected devices and earbuds nearby show up here | Здесь появятся подключённые устройства и наушники поблизости
BluetoothOffTitle | Bluetooth is off | Bluetooth выключен
BluetoothOffHint | Turn Bluetooth on to see your devices | Включите Bluetooth, чтобы видеть устройства
BluetoothMissingTitle | No Bluetooth adapter | Нет адаптера Bluetooth
BluetoothMissingHint | This computer has no Bluetooth adapter | На этом компьютере не найден адаптер Bluetooth
TurnOnBluetooth | Turn on Bluetooth | Включить Bluetooth
AllDevices | All devices | Все устройства
BluetoothSettings | Bluetooth settings | Параметры Bluetooth

MenuOpen | Open btManage | Открыть btManage
MenuExit | Exit | Выход

GroupConnected | Connected | Подключены
GroupNearby | Nearby | Рядом
GroupOther | Not connected | Не подключены
Settings | Settings | Параметры
NoDevicesTitle | No paired devices | Сопряжённых устройств нет
NoDevicesHint | Add a device in Windows Bluetooth settings | Добавьте устройство в параметрах Bluetooth Windows

Connect | Connect | Подключить
Disconnect | Disconnect | Отключить
UseForSound | Use for sound | Выводить звук сюда
More | More | Ещё
RemoveDevice | Remove device | Удалить устройство
ForgetHistory | Clear battery history | Очистить историю заряда
SectionBattery | Battery | Заряд
NoBattery | This device does not report its battery | Устройство не сообщает заряд
SectionHistory | Battery over 24 hours | Заряд за 24 часа
HistoryEmpty | The history shows up once there is data | История появится, когда накопятся данные
ChartNow | now | сейчас
SectionInfo | Details | Сведения
InfoType | Type | Тип
InfoModel | Model | Модель
InfoAddress | Address | Адрес
InfoTransport | Link | Соединение
TransportClassic | Bluetooth Classic | Bluetooth Classic
TransportLe | Bluetooth LE | Bluetooth LE
TransportDual | Classic and LE | Classic и LE
InfoProfiles | Profiles | Профили
InfoSignal | Signal | Сигнал
SignalFormat | {0} dBm | {0} дБм
InfoIds | Identifiers | Идентификаторы
InfoSource | Battery read from | Источник заряда
SourceAdvert | Bluetooth LE advertisements | Объявления Bluetooth LE
SourceSystem | Windows | Windows
SourceGatt | Battery Service | Служба батареи
SourceHid | HID report | HID-отчёт
SourceGamepad | Game controller interface | Интерфейс игровых контроллеров
InfoLastConnected | Last connected | Последнее подключение
DeviceNotifications | Notifications about this device | Уведомления об этом устройстве

RemoveDialogTitle | Remove {0}? | Удалить {0}?
RemoveDialogText | The pairing will be removed. To use the device again you will have to pair it anew | Сопряжение будет разорвано. Чтобы пользоваться устройством снова, его придётся подключить заново
Cancel | Cancel | Отмена
ActionFailed | That did not work | Не получилось
ActionFailedHint | Windows refused the request. Try from Windows Bluetooth settings | Windows отклонила запрос. Попробуйте через параметры Bluetooth Windows

SettingsGeneral | General | Общие
SettingAutostart | Start with Windows | Запускать вместе с Windows
SettingBluetooth | Bluetooth | Bluetooth
SettingsAppearance | Appearance | Оформление
SettingDesign | Design | Стиль интерфейса
DesignFluent | Fluent | Fluent
DesignMaterial | Material | Material
SettingTheme | Theme | Тема
ThemeSystem | Use system setting | Как в системе
ThemeLight | Light | Светлая
ThemeDark | Dark | Тёмная
SettingAccent | Accent colour | Акцентный цвет
AccentSystem | Use system setting | Как в системе
AccentBluetooth | Bluetooth blue | Синий Bluetooth
SettingBackdrop | Window backdrop | Фон окон
BackdropAuto | Automatic | Авто
BackdropAcrylic | Acrylic | Acrylic
BackdropMica | Mica | Mica
BackdropMicaAlt | Mica Alt | Mica Alt
SettingLanguage | Language | Язык
LanguageSystem | Use system setting | Как в системе
SettingRestartHint | The application restarts to apply this | Для применения приложение перезапустится
SettingsNotifications | Notifications | Уведомления
SettingNotifyArrival | When headphones connect or come near | Когда наушники подключаются или оказываются рядом
SettingNotifyLow | When a battery runs low | Когда заряд становится низким
SettingThreshold | Low battery threshold | Порог низкого заряда
SettingsControllers | Game controllers | Геймпады
SettingPlayStation | Read the battery of PlayStation controllers | Читать заряд геймпадов PlayStation
SettingPlayStationHint | Switches the controller to full reports. Games that read it through DirectInput may stop seeing it until it reconnects | Переводит геймпад в режим полных отчётов. Игры, которые читают его через DirectInput, могут перестать его видеть до переподключения
SettingsUpdates | Updates | Обновления
SettingAutoUpdate | Check for updates once a day | Проверять обновления раз в день
UpdateCheck | Check now | Проверить сейчас
UpdateChecking | Checking | Проверка
UpdateUpToDate | You have the latest version | Установлена последняя версия
UpdateAvailable | Version {0} is available | Доступна версия {0}
UpdateInstall | Install | Установить
UpdateDownloading | Downloading, {0}% | Загрузка, {0} %
UpdateCheckFailed | Could not check for updates | Не удалось проверить обновления
UpdateInstallFailed | Could not install it. Download it from the release page | Не удалось установить. Скачайте обновление со страницы выпуска
UpdateReleasePage | Release page | Страница выпуска
SettingsAbout | About | О программе
AboutVersion | Version {0}, core {1} | Версия {0}, ядро {1}

ToastLow | Low battery: {0} | Низкий заряд: {0}

SourceAap | Accessory protocol | Протокол аксессуаров
UpdateRetry | Try again | Повторить
SettingsSharing | Sharing with other devices | Обмен с другими устройствами
ShareReceive | Take files and text from paired devices | Принимать файлы и текст от связанных устройств
SharePage | Share | Обмен
AddDevice | Add a device | Добавить устройство
AddDeviceHint | Put the device into pairing mode and keep it near. Devices ready to pair show up here | Переведите устройство в режим сопряжения и держите его рядом. Готовые к сопряжению устройства появятся здесь
AddDevicePair | Pair | Связать
AddDeviceDone | {0} is paired | {0} сопряжено
AddDeviceFailed | {0} was not paired | {0} не удалось сопрячь
AddDeviceFailedHint | Windows answered: {0}. Put the device into pairing mode again and retry, or use Windows Settings | Ответ Windows: {0}. Снова переведите устройство в режим сопряжения и повторите или воспользуйтесь параметрами Windows
AddDeviceCode | Compare the codes | Сверьте коды
AddDeviceCodeHint | Does the device show {0}? | Устройство показывает {0}?
AddDeviceCodeMatches | It matches | Совпадает
ShareThisComputer | This computer | Этот компьютер
ShareVisible | Other devices with btManage on this network see it as {0}. Its address: {1} | Другие устройства с btManage в этой сети видят его как {0}. Его адрес: {1}
ShareCode | Pairing code | Код сопряжения
ShareCodeHint | Type it in on the other device to pair the two. Paired devices send to each other; others cannot. Nothing is encrypted yet | Введите его на другом устройстве, чтобы связать их. Связанные устройства могут отправлять друг другу, остальные нет. Шифрования пока нет
ShareByAddress | Enter an address | Ввести адрес
ShareTypedAddress | Address entered by hand | Адрес, введённый вручную
SharePaired | paired | связано
ShareNotPaired | not paired | не связано
SharePair | Pair | Связать
ShareKindFile | File | Файл
ShareForget | Unpair | Отвязать
ShareHistory | Recent | Недавние
ShareNothingYet | Nothing sent or received yet | Пока ничего не отправлено и не получено
ShareFrom | From {0} | От {0}
ShareTo | To {0} | Для {0}
SharePairedWith | Paired with {0} | Связано с {0}
ShareNotSent | Not sent to {0} | Не отправлено на {0}
ShareNeedsPairing | The other device does not know this one yet. Pair them first | Другое устройство пока не знает этот компьютер. Сначала свяжите их
ShareCopy | Copy | Копировать
ShareOpen | Open | Открыть
ShareShowInFolder | Show in folder | Показать в папке
SharePairWith | Pair with {0} | Связать с {0}
SharePairHint | Enter the six digits shown on {0}, under Share | Введите шесть цифр, которые показаны на {0} в разделе «Обмен»
ShareTextTo | Text to {0} | Текст для {0}
ShareSend | Send | Отправить
ShareAdd | Add | Добавить
ShareReceiveHint | Phones and computers with btManage on the same network. Nothing is encrypted yet: switch this on only on a network you trust. Files go to Downloads\btManage | Телефоны и компьютеры с btManage в той же сети. Шифрования пока нет: включайте только в сети, которой доверяете. Файлы сохраняются в «Загрузки\btManage»
SharePeers | Devices on the network | Устройства в сети
ShareNoPeers | No other btManage heard yet | Других btManage пока не слышно
ShareAddress | Address, as ip:port | Адрес в виде ip:порт
ShareText | Text | Текст
ShareSendText | Send text | Отправить текст
ShareSendFile | Send a file | Отправить файл
ShareOpenFolder | Received files | Полученные файлы
ShareNotRunning | Sharing could not start: there is no network, or the core library is missing | Обмен не запустился: нет сети или нет библиотеки ядра
ShareThisDevice | This computer: {0}, reachable at {1} | Этот компьютер: {0}, адрес {1}
ShareKindText | Text | Текст
ShareReceived | {0} from {1} | {0} от {1}
ShareSent | {0} to {1} | {0} для {1}
ShareFailed | Not sent, {0}: {1} | Не отправлено, {0}: {1}
BackdropSolid | Solid | Сплошной
SettingsDeveloper | For developers | Для разработчиков
SettingDeveloper | Developer tools | Инструменты разработчика
SettingDeveloperHint | Commands of your own to a device. A wrong command can change a device's settings | Свои команды устройству. Неверная команда может изменить настройки устройства
ConsoleOpen | Open | Открыть
ConsoleTitle | Console | Консоль
ConsoleHint | GATT and serial channels: read, write, subscribe, send AT commands | GATT и последовательные каналы: чтение, запись, подписка, AT-команды
ConsoleDevice | Device | Устройство
ConsoleWaySerial | Serial (RFCOMM) | Порт (RFCOMM)
ConsoleConnect | Connect | Подключить
ConsoleDisconnect | Disconnect | Отключить
ConsoleClosed | Disconnected | Отключено
ConsoleNotConnected | Not connected | Не подключено
ConsoleConnecting | Connecting to {0} | Подключение к {0}
ConsoleTemplate | Ready command | Готовая команда
ConsoleTemplateNone | None | Нет
ConsoleTemplateHint | Fields filled in. Press {0} | Поля заполнены. Нажмите «{0}»
ConsoleCharacteristics | Characteristics of the device | Характеристики устройства
ConsoleCharacteristicsEmpty | Listed after connecting | Появятся после подключения
ConsoleTarget | Characteristic or service | Характеристика или служба
ConsoleTargetGattHint | 2A19 or a full UUID | 2A19 или полный UUID
ConsoleTargetSerialHint | Service: 1101 for a serial port, or a full UUID | Служба: 1101 для последовательного порта или полный UUID
ConsoleData | Data | Данные
ConsoleDataHint | Text, or bytes such as 04 00 0F with Hex on | Текст или байты вида 04 00 0F при включённом Hex
ConsoleHex | Hex | Hex
ConsoleEnding | Line ending | Конец строки
ConsoleEndingNone | No ending | Без конца строки
ConsoleSend | Send | Отправить
ConsoleRead | Read | Прочитать
ConsoleSubscribe | Subscribe | Подписаться
ConsoleOutput | Exchange | Обмен
ConsoleCopy | Copy | Копировать
ConsoleClear | Clear | Очистить
ConsoleBadHex | Not hexadecimal: pairs of digits 0–9 and A–F | Не шестнадцатеричное число: нужны пары цифр 0–9 и A–F
ConsoleBadCharacteristic | Characteristic: four hex digits or a full UUID | Характеристика: четыре шестнадцатеричные цифры или полный UUID
ConsoleBadService | Service: four hex digits or a full UUID | Служба: четыре шестнадцатеричные цифры или полный UUID
ConsoleTplBattery | Battery level, 2A19 | Уровень заряда, 2A19
ConsoleTplBatteryNotify | Battery level changes, 2A19 | Изменения заряда, 2A19
ConsoleTplName | Device name, 2A00 | Имя устройства, 2A00
ConsoleTplMaker | Manufacturer, 2A29 | Производитель, 2A29
ConsoleTplModel | Model, 2A24 | Модель, 2A24
ConsoleTplFirmware | Firmware, 2A26 | Прошивка, 2A26
ConsoleTplSerial | Serial number, 2A25 | Серийный номер, 2A25
ConsoleTplHeartRate | Heart rate, 2A37 | Пульс, 2A37
ConsoleTplUartListen | Nordic UART: listen | Nordic UART: слушать
ConsoleTplUartBattery | Nordic UART: Battery; (Lovense) | Nordic UART: Battery; (Lovense)
ConsoleTplAt | AT | AT
ConsoleTplAtVersion | AT+VERSION? | AT+VERSION?
ConsoleTplAtName | AT+NAME? | AT+NAME?
ConsoleTplAtBattery | AT+CBC, battery | AT+CBC, заряд
ConsoleTplFastPairRing | Fast Pair: ring the earbuds | Fast Pair: звук наушников
'@

function Write-Resw([string]$language, [int]$column) {
    $builder = [System.Text.StringBuilder]::new()
    [void]$builder.AppendLine('<?xml version="1.0" encoding="utf-8"?>')
    [void]$builder.AppendLine('<!-- Generated by tools/make-strings.ps1. Edit the list there, not this file. -->')
    [void]$builder.AppendLine('<root>')
    foreach ($header in @(
            @('resmimetype', 'text/microsoft-resx'),
            @('version', '2.0'),
            @('reader', 'System.Resources.ResXResourceReader, System.Windows.Forms, Version=4.0.0.0, Culture=neutral, PublicKeyToken=b77a5c561934e089'),
            @('writer', 'System.Resources.ResXResourceWriter, System.Windows.Forms, Version=4.0.0.0, Culture=neutral, PublicKeyToken=b77a5c561934e089'))) {
        [void]$builder.AppendLine("  <resheader name=`"$($header[0])`"><value>$($header[1])</value></resheader>")
    }

    foreach ($line in $strings -split "`r?`n") {
        if ([string]::IsNullOrWhiteSpace($line)) { continue }
        $parts = $line -split '\s*\|\s*'
        if ($parts.Count -ne 3) { throw "Bad line: $line" }
        $value = [System.Security.SecurityElement]::Escape($parts[$column].Trim())
        # A no-break space keeps a number and its unit on one line.
        $value = $value -replace '\{0\} %', "{0}$([char]0x00A0)%"
        [void]$builder.AppendLine("  <data name=`"$($parts[0].Trim())`" xml:space=`"preserve`"><value>$value</value></data>")
    }

    [void]$builder.AppendLine('</root>')
    $path = Join-Path $PSScriptRoot "..\src\BtManage\Strings\$language\Resources.resw"
    [System.IO.File]::WriteAllText($path, $builder.ToString(), [System.Text.UTF8Encoding]::new($false))
    "Wrote $path"
}

Write-Resw 'en-US' 1
Write-Resw 'ru-RU' 2
