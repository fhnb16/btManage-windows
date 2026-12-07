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
InfoModelNumber | Model number | Номер модели
InfoFirmware | Firmware | Прошивка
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

MakerSection | Headphone settings | Настройки наушников
MakerUntested | Not tried on these headphones yet: a setting may not take. | Ещё не проверено на этих наушниках: настройка может не примениться.
MakerNoLink | Windows cannot open this maker's channel (L2CAP). | Windows не умеет открывать канал этого производителя (L2CAP).
MakerBand_hz | {0} Hz | {0} Гц
MakerBand_khz | {0} kHz | {0} кГц
MakerBand_place | Band {0} | Полоса {0}
MakerKey_adaptive_level | Adaptive audio level | Уровень адаптивного звука
MakerKey_adaptive_noise_cancellation | Adaptive noise cancellation | Адаптивное шумоподавление
MakerKey_adaptive_sound | Adaptive sound | Адаптивный звук
MakerKey_adaptive_volume | Adaptive volume | Адаптивная громкость
MakerKey_allow_off | Allow noise control off | Разрешить выключение управления шумом
MakerKey_ambient_level | Ambient sound level | Уровень окружающего звука
MakerKey_ambient_sound | Ambient sound | Окружающий звук
MakerKey_aptx_lossless | aptX Lossless | aptX Lossless
MakerKey_audio_limiter | Audio limiter | Ограничитель звука
MakerKey_auto_answer | Answer calls automatically | Автоответ на звонки
MakerKey_auto_compensation | Noise cancellation fitted to the ears | Шумоподавление по форме ушей
MakerKey_auto_mute | Mute the microphone when taken off | Выключать микрофон, когда наушники сняты
MakerKey_auto_off | Turn off by itself | Выключение без использования
MakerKey_auto_pause | Pause when taken off | Пауза, когда наушники сняты
MakerKey_auto_sides | Find left and right by themselves | Сами определяют левый и правый
MakerKey_auto_sleep | Sleep when idle | Сон без использования
MakerKey_awareness_mode | Awareness | Режим прозрачности
MakerKey_balance | Balance | Баланс
MakerKey_bass_boost | Bass boost | Усиление басов
MakerKey_bass_level | Bass | Басы
MakerKey_battery_protection | Battery protection | Защита аккумулятора
MakerKey_boom_answer | Answer by lowering the microphone | Ответ опусканием микрофона
MakerKey_busy_light | Busy light | Индикатор занятости
MakerKey_button_action | Button | Кнопка
MakerKey_call_controls | Press in a call | Нажатие во время звонка
MakerKey_call_noise_reduction | Noise reduction in calls | Шумоподавление в разговоре
MakerKey_call_pickup | Call microphone | Микрофон в разговоре
MakerKey_case_tones | Case sounds | Звуки футляра
MakerKey_clear_bass | Clear Bass | Clear Bass
MakerKey_comfort_call | Comfort call | Комфортный разговор
MakerKey_comfort_mode | Comfort mode | Комфортный режим
MakerKey_connection_mode | Connection | Соединение
MakerKey_conversation_awareness | Conversation awareness | Распознавание разговора
MakerKey_conversation_detection | Conversation detection | Распознавание разговора
MakerKey_crown_reversed | Digital crown reversed | Обратное направление колёсика
MakerKey_cycle_adaptive | Press and hold: adaptive | Долгое нажатие: адаптивный
MakerKey_cycle_noise_cancellation | Press and hold: noise cancellation | Долгое нажатие: шумоподавление
MakerKey_cycle_off | Press and hold: off | Долгое нажатие: выключено
MakerKey_cycle_transparency | Press and hold: transparency | Долгое нажатие: прозрачность
MakerKey_dac_gain | Output gain | Усиление выхода
MakerKey_desktop_mode | Desktop mode | Настольный режим
MakerKey_dolby_atmos | Dolby Atmos | Dolby Atmos
MakerKey_double_tap | Double tap | Двойное касание
MakerKey_double_tap_left | Double tap, left | Двойное касание, левый
MakerKey_double_tap_right | Double tap, right | Двойное касание, правый
MakerKey_double_tap_volume | Double tap for volume | Громкость двойным касанием
MakerKey_drop_detection | Drop detection | Обнаружение выпадения
MakerKey_dynamic_eq | Dynamic equalizer | Динамический эквалайзер
MakerKey_ear_detection | Ear detection | Определение ношения
MakerKey_ear_tips | Ear tips | Амбушюры
MakerKey_eco_mode | Eco mode | Экономный режим
MakerKey_environment_detection | Environment detection | Распознавание обстановки
MakerKey_eq_custom | Custom equalizer | Свой эквалайзер
MakerKey_eq_high | Equalizer: high | Эквалайзер: высокие
MakerKey_eq_high_middle | Equalizer: high middle | Эквалайзер: верхние средние
MakerKey_eq_low | Equalizer: low | Эквалайзер: низкие
MakerKey_eq_low_middle | Equalizer: low middle | Эквалайзер: нижние средние
MakerKey_eq_middle | Equalizer: middle | Эквалайзер: средние
MakerKey_eq_preset | Equalizer | Эквалайзер
MakerKey_focus_on_voice | Focus on voice | Фокус на голосе
MakerKey_game_mode | Game mode | Игровой режим
MakerKey_hd_calls | HD calls | HD-звонки
MakerKey_head_gestures | Head gestures | Жесты головой
MakerKey_head_tracking | Head tracking | Отслеживание головы
MakerKey_hearing_enhancement | Hearing enhancement | Улучшение слуха
MakerKey_high_quality_audio | High-quality audio | Звук высокого качества
MakerKey_hold | Touch and hold | Удержание
MakerKey_hold_duration | Press and hold duration | Длительность удержания
MakerKey_hold_left | Touch and hold, left | Удержание, левый
MakerKey_hold_right | Touch and hold, right | Удержание, правый
MakerKey_in_ear_tone | Sound when put in | Звук при надевании
MakerKey_knock_detection | Knock detection | Распознавание постукивания
MakerKey_ldac | LDAC | LDAC
MakerKey_le_audio | LE Audio (the headphones restart) | LE Audio (наушники перезапустятся)
MakerKey_lights | Lights | Подсветка
MakerKey_long_hold_left | Long hold, left | Долгое удержание, левый
MakerKey_long_hold_right | Long hold, right | Долгое удержание, правый
MakerKey_long_press_volume | Volume by long press | Громкость долгим нажатием
MakerKey_loudness | Loudness | Тонкомпенсация
MakerKey_low_battery_prompt | Low battery prompt | Предупреждение о низком заряде
MakerKey_low_latency | Low latency | Низкая задержка
MakerKey_mic_noise_reduction | Microphone noise reduction | Шумоподавление микрофона
MakerKey_microphone | Microphone | Микрофон
MakerKey_mono_audio | Mono audio | Моно
MakerKey_movie_mode | Movie mode | Режим кино
MakerKey_multipoint | Two devices at once | Два устройства одновременно
MakerKey_music_mode | Sound mode | Режим звука
MakerKey_noise_cancellation | Noise cancellation | Шумоподавление
MakerKey_noise_cancellation_level | Noise cancelling strength | Сила шумоподавления
MakerKey_noise_mode | Noise control | Управление шумом
MakerKey_noise_scene | Noise cancelling scene | Сценарий шумоподавления
MakerKey_one_bud_anc | Noise control with one earbud | Управление шумом с одним наушником
MakerKey_open_ear_tips | Open ear tips | Открытые амбушюры
MakerKey_personalized_volume | Personalized volume | Персонализированная громкость
MakerKey_podcast_mode | Podcast mode | Режим подкастов
MakerKey_power_saving | Power saving | Экономия энергии
MakerKey_press_speed | Press speed | Скорость нажатия
MakerKey_privacy_mode | Privacy mode | Режим приватности
MakerKey_rapid_mode | Rapid mode (with the adapter) | Быстрый режим (с адаптером)
MakerKey_rest_reminder | Rest reminders | Напоминания об отдыхе
MakerKey_sharing_detection | Sharing detection | Распознавание общего прослушивания
MakerKey_sidetone | Own voice in calls | Свой голос в разговоре
MakerKey_sidetone_level | Own voice level | Громкость своего голоса
MakerKey_single_tap_left | Single tap, left | Одно касание, левый
MakerKey_single_tap_right | Single tap, right | Одно касание, правый
MakerKey_sleep_detection | Pause when falling asleep | Пауза при засыпании
MakerKey_sleep_mode | Sleep mode | Режим сна
MakerKey_smart_charging | Smart charging | Умная зарядка
MakerKey_sound_effect | Sound effect | Звуковой эффект
MakerKey_sound_leak_compensation | Sound leak compensation | Компенсация утечки звука
MakerKey_sound_leakage_reduction | Sound leakage reduction | Снижение утечки звука
MakerKey_spatial_audio | Spatial audio | Пространственный звук
MakerKey_speak_to_chat | Speak to chat | Разговор без снятия наушников
MakerKey_speech_perception | Speech perception | Разборчивость речи
MakerKey_surround_sound | 3D sound | Объёмный звук
MakerKey_swap_channels | Swap left and right | Поменять левый и правый
MakerKey_tap_sensitivity | Tap sensitivity | Чувствительность касаний
MakerKey_tap_to_mute | Tap to mute calls | Касание выключает микрофон
MakerKey_tone_volume | Tone volume | Громкость сигналов
MakerKey_touch_controls | Touch controls | Сенсорное управление
MakerKey_touch_lock | Touch lock | Блокировка касаний
MakerKey_touch_tone | Touch tone | Звук касания
MakerKey_transparency_level | Transparency level | Уровень прозрачности
MakerKey_transparency_pause | Pause music in transparency | Пауза музыки в режиме прозрачности
MakerKey_triple_tap | Triple tap | Тройное касание
MakerKey_triple_tap_left | Triple tap, left | Тройное касание, левый
MakerKey_triple_tap_right | Triple tap, right | Тройное касание, правый
MakerKey_upscaling | Upscaling (DSEE) | Улучшение звука (DSEE)
MakerKey_vibration | Vibration | Вибрация
MakerKey_vocal_enhancement | Vocal enhancement | Усиление голоса
MakerKey_voice_content | Voice content mode | Режим речи
MakerKey_voice_control | Voice control | Голосовое управление
MakerKey_voice_guidance | Voice guidance | Голосовые подсказки
MakerKey_volume_boost_in_noise | Louder in noise | Громче в шуме
MakerKey_volume_eq | Volume EQ | Эквалайзер по громкости
MakerKey_volume_limit | Volume limit | Ограничение громкости
MakerKey_volume_notifications | Low volume notices | Уведомления о тихой громкости
MakerKey_volume_swipe | Swipe for volume | Громкость смахиванием
MakerKey_volume_swipe_length | Volume swipe interval | Интервал смахивания громкости
MakerKey_wind_noise_reduction | Wind noise reduction | Подавление шума ветра
MakerOption_acoustic | Acoustic | Акустика
MakerOption_airplane | Airplane | Самолёт
MakerOption_ambient | Ambient sound | Окружающий звук
MakerOption_automatic | Automatic | Автоматически
MakerOption_balanced | Balanced | Сбалансированный
MakerOption_bass_boost | Bass boost | Усиление басов
MakerOption_bass_booster | Bass boost | Усиление басов
MakerOption_bass_reducer | Less bass | Меньше басов
MakerOption_bold | Bold | Насыщенный
MakerOption_bright | Bright | Яркий
MakerOption_clarity | Clarity | Чёткость
MakerOption_classical | Classical | Классика
MakerOption_clear | Clear | Чистый
MakerOption_club | Club | Клуб
MakerOption_comfort | Comfort | Мягкое
MakerOption_commuting | Commuting | Поездки
MakerOption_concert_hall | Concert hall | Концертный зал
MakerOption_custom | Custom | Свой
MakerOption_dance | Dance | Танцевальная
MakerOption_db | {0} dB | {0} дБ
MakerOption_deep | Deep | Глубокий
MakerOption_default | Default | По умолчанию
MakerOption_detail_clarity | Detail and clarity | Детальность и чистота
MakerOption_director | Director | Режиссёрский
MakerOption_dynamic | Dynamic | Динамичный
MakerOption_ear_adaptive | Fitted to your ears | Под ваши уши
MakerOption_edm | EDM | EDM
MakerOption_electronic | Electronic | Электроника
MakerOption_excited | Excited | Энергичный
MakerOption_fixed | Fixed | Неподвижный
MakerOption_flat | Flat | Ровный
MakerOption_full | Full | Полная
MakerOption_gaming | Gaming | Игры
MakerOption_hard | Hard | Жёсткий
MakerOption_head_tracking | Head tracking | За головой
MakerOption_heavy | Heavy | Тяжёлый
MakerOption_heavy_bass | Heavy bass | Много басов
MakerOption_high | High | Высокий
MakerOption_hip_hop | Hip-hop | Хип-хоп
MakerOption_hiphop | Hip-hop | Хип-хоп
MakerOption_home | Home | Дом
MakerOption_immersive | Immersive | Объёмный
MakerOption_indoor | Indoors | В помещении
MakerOption_jazz | Jazz | Джаз
MakerOption_left | Left | Левый
MakerOption_less_noise | Less noise | Меньше шума
MakerOption_light | Light | Лёгкий
MakerOption_light_bass | Light bass | Мало басов
MakerOption_lively | Lively | Живой
MakerOption_longer | Longer | Длиннее
MakerOption_longest | Longest | Длиннее всего
MakerOption_lounge | Lounge | Лаунж
MakerOption_low | Low | Низкий
MakerOption_low_latency | Low latency | Низкая задержка
MakerOption_main | Main | Основной
MakerOption_medium | Medium | Средний
MakerOption_mellow | Mellow | Мягкий тёплый
MakerOption_memory_foam | Memory foam | Пена с памятью
MakerOption_minutes | {0} min | {0} мин
MakerOption_moderate | Moderate | Умеренный
MakerOption_more_bass | More bass | Больше басов
MakerOption_more_noise | More noise | Больше шума
MakerOption_more_treble | More treble | Больше высоких
MakerOption_movie | Movie | Кино
MakerOption_music | Music | Музыка
MakerOption_natural | Natural | Естественный
MakerOption_nc_high | Noise cancellation, high | Шумоподавление, сильное
MakerOption_noise_cancellation_high | Noise cancellation, high | Шумоподавление, сильное
MakerOption_nc_low | Noise cancellation, low | Шумоподавление, слабое
MakerOption_noise_cancellation_low | Noise cancellation, low | Шумоподавление, слабое
MakerOption_nc_mid | Noise cancellation, medium | Шумоподавление, среднее
MakerOption_noise_cancellation_mid | Noise cancellation, medium | Шумоподавление, среднее
MakerOption_neutral | Neutral | Нейтральный
MakerOption_never | Never | Никогда
MakerOption_next_track | Next track | Следующий трек
MakerOption_noise_cancellation_off | Noise cancellation off | Шумоподавление выключено
MakerOption_noise_control | Noise control | Управление шумом
MakerOption_noisy | Noisy place | Шумное место
MakerOption_none | Nothing | Ничего
MakerOption_normal | Normal | Обычный
MakerOption_outdoor | Outdoors | На улице
MakerOption_pass_through | Pass-through | Сквозной звук
MakerOption_pause | Pause | Пауза
MakerOption_pause_and_resume | Pause and resume | Пауза и продолжение
MakerOption_play_pause | Play and pause | Пуск и пауза
MakerOption_podcast | Podcast | Подкасты
MakerOption_pop | Pop | Поп
MakerOption_preset | Preset {0} | Пресет {0}
MakerOption_press_once_to_mute | Once to mute, twice to hang up | Одно — выключить микрофон, два — завершить
MakerOption_press_twice_to_mute | Once to hang up, twice to mute | Одно — завершить, два — выключить микрофон
MakerOption_previous_track | Previous track | Предыдущий трек
MakerOption_punchy | Punchy | Напористый
MakerOption_r_and_b | R&B | R&B
MakerOption_rnb | R&B | R&B
MakerOption_latin | Latin | Латино
MakerOption_piano | Piano | Фортепиано
MakerOption_small_speakers | Small speakers | Маленькие динамики
MakerOption_soundcore_signature | Soundcore Signature | Soundcore Signature
MakerOption_spoken_word | Spoken word | Речь
MakerOption_treble_booster | Treble boost | Усиление высоких
MakerOption_treble_reducer | Less treble | Меньше высоких
MakerOption_relaxed | Relaxed | Расслабленный
MakerOption_right | Right | Правый
MakerOption_rock | Rock | Рок
MakerOption_shooter_games | Shooter games | Шутеры
MakerOption_shorter | Shorter | Короче
MakerOption_shortest | Shortest | Короче всего
MakerOption_silicone | Silicone | Силикон
MakerOption_slower | Slower | Медленнее
MakerOption_slowest | Slowest | Медленнее всего
MakerOption_smart | Smart | Умный
MakerOption_soft | Soft | Мягкий
MakerOption_sound_by_luca | Sound by Luca | Sound by Luca
MakerOption_sound_quality | Sound quality | Качество звука
MakerOption_speech | Speech | Речь
MakerOption_spotify | Spotify | Spotify
MakerOption_stable_connection | Stable connection | Стабильность связи
MakerOption_strong | Strong | Сильный
MakerOption_studio | Studio | Студия
MakerOption_surroundings | Surroundings | Окружение
MakerOption_talk_thru | TalkThru | TalkThru
MakerOption_tones | Tones | Сигналы
MakerOption_tones_and_voice | Tones and voice | Сигналы и голос
MakerOption_track_control | Tracks | Треки
MakerOption_traffic | Traffic | Транспорт
MakerOption_transparency_high | Transparency, high | Прозрачность, сильная
MakerOption_transparency_low | Transparency, low | Прозрачность, слабая
MakerOption_traveling | Travelling | Путешествия
MakerOption_treble_boost | Treble boost | Усиление высоких
MakerOption_ultra | Ultra | Максимальное
MakerOption_user | User {0} | Пользовательский {0}
MakerOption_vocal | Vocal | Вокал
MakerOption_vocal_boost | Vocal boost | Усиление голоса
MakerOption_vocal_booster | Vocal boost | Усиление голоса
MakerOption_voice | Voice | Голос
MakerOption_voice_assistant | Voice assistant | Голосовой помощник
MakerOption_voice_boost | Voice boost | Усиление голоса
MakerOption_voice_focus | Voice focus | Фокус на голосе
MakerOption_volume_control | Volume | Громкость
MakerOption_volume_down | Volume down | Тише
MakerOption_volume_up | Volume up | Громче
MakerOption_wind | Wind | Ветер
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
