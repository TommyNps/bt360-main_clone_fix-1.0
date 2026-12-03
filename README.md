8# BT360 — Custom Build (DS4 Clones, A2DP & Stability Fix)

> **Original Author / Оригинальный автор:** **[Tupapa2712](https://github.com/tupapa2712/)** ([Original Repository / Оригинальный репозиторий bt360](https://github.com/Tupapa2712/bt360))

[English](#english) | [Русский](#русский)

---

<a name="english"></a>
## 🇬🇧 English

A custom community build of the **BT360** Bluetooth system plugin for Xbox 360 (RGH / JTAG), tested on Retail Kernel `2.0.17559.0` with a `CSR8510 A10` (`0A12:0001`) dongle.

> **Credits & Original Author:**  
> This project is based on **[bt360](https://github.com/Tupapa2712/bt360)** created by **[Tupapa2712](https://github.com/tupapa2712/)**. All credit for the core architecture, static BTstack port, XInput detours, and A2DP audio capture goes to **Tupapa2712**.

### What Was Fixed & Changed

1. **DualShock 4 & Third-Party Clone Support (No Freeze on Connect / Rumble):**
   - Disabled `GET_REPORT 0x02` and the 78-byte `Output Report 0x11` over Bluetooth, which caused third-party DS4 clones (and certain controller revisions) to lock up right after pairing or during vibration.
   - Keeps DualShock 4 controllers running in standard 10-byte `0x01` HID report mode.

2. **A2DP Bluetooth Audio Security Fix (`L2CAP status 0x6A`):**
   - Enabled `LEVEL_2` link security/encryption before opening AVDTP audio channels (`BtAudio_Init` / `BtAudio_Connect`), while preserving `LEVEL_0` for legacy Classic HID controllers (such as DualShock 3).
   - Resolves `L2CAP_CONNECTION_REFUSED_SECURITY (0x6A)` errors on modern Bluetooth headphones and speakers.

3. **Initialization Order Fix (`UsbdSecPatch` before Driver Registration):**
   - Patched `UsbdIsDeviceAuthenticated` prior to calling `BtUsb_RegisterDriver()`.

4. **Wi-Fi Coexistence & Manager Navigation:**
   - Improved Wi-Fi stability while the Bluetooth stack is active and fixed gamepad input handling inside `bt360_manager.xex`.

---

### Important Usage Notes & Hardware Quirks (`CSR8510 A10`)

- **Initial Pairing Requires an Original Xbox 360 Controller:**  
  To navigate `bt360_manager.xex` and pair your first Bluetooth controller, you need an **original wired or wireless Xbox 360 controller**. Once the first Bluetooth gamepad is paired and assigned, **that first gamepad can control the manager UI** itself.
- **Reconnecting After Console Reboot:**  
  1. On Retail Kernel `2.0.17559.0`, if the `CSR8510 A10` (`0A12:0001`) dongle is already plugged in before powering on the console, **unplug and replug it once** after the dashboard loads so `xboxkrnl` enumerates the USB port.  
  2. Auto-reconnect for previously paired controllers can be hit-or-miss (and still requires replugging the dongle after turning on the console), so in most cases controllers (especially third-party DS4 clones) need to be reconnected manually via `Scan -> Connect` in `bt360_manager.xex`.
- **Second Controller & Clone Quirks:**  
  - After connecting a **second controller**, its inputs may not respond immediately — give it **about 10 seconds** to finish initializing and bind to the player slot.  
  - Third-party DS4 clones can occasionally freeze on connect/disconnect; if a controller stops responding or won't turn off, press the **pinhole Reset button** on the back of the gamepad and reconnect it.
- **Simultaneous Device Limit (`CSR8510 A10`):**  
  Due to the `CSR8510 A10` hardware buffer limit (4 × 310-byte ACL buffers over USB 1.1), you can typically use **1 gamepad + Bluetooth headphones**, OR **2 gamepads simultaneously (without headphones)** — overall behavior and stability depend heavily on your specific hardware, Bluetooth adapter, and whether the controllers/headset are genuine or third-party clones.

---

### Installation
1. Download `bt360.xex` from the [Releases](../../releases) page (and `bt360_manager.xex` from the original repository (https://github.com/Tupapa2712/bt360) if not already installed).
2. Copy `bt360.xex` to `Hdd1:\bt360.xex`.
3. Add `plugin1 = Hdd:\bt360.xex` to your `launch.ini` (via DashLaunch) and reboot the console.

---

<a name="русский"></a>
## 🇷🇺 Русский

Кастомная сборка системного Bluetooth-плагина **BT360** для Xbox 360 (RGH / JTAG), протестированная на ядре `2.0.17559.0` с адаптером `CSR8510 A10` (`0A12:0001`).

> **Авторство и благодарности:**  
> Сборка основана на оригинальном проекте **[bt360](https://github.com/Tupapa2712/bt360)** от разработчика **[Tupapa2712](https://github.com/tupapa2712/)**. Вся базовая архитектура, портирование BTstack, хуки XInput и захват звука A2DP принадлежат **Tupapa2712**.

### Что исправлено и улучшено

1. **Поддержка DualShock 4 и китайских реплик (без зависания при подключении и вибрации):**
   - Отключена отправка `GET_REPORT 0x02` и 78-байтного `Output Report 0x11` по Bluetooth, из-за которых реплики DS4 (и некоторые ревизии оригиналов) намертво зависали сразу после подключения или при срабатывании вибромоторов в играх.
   - Геймпады стабильно работают в стандартном 10-байтном режиме отчётов `0x01`.

2. **Исправлена ошибка подключения Bluetooth-наушников A2DP (`L2CAP status 0x6A`):**
   - Включён уровень безопасности/шифрования `LEVEL_2` при инициализации звука (`BtAudio_Init`) и подключении гарнитур (`BtAudio_Connect`), при этом для старых Classic HID геймпадов (включая DualShock 3) сохранён `LEVEL_0`.
   - Устраняет отказ `L2CAP_CONNECTION_REFUSED_SECURITY (0x6A)` на современных наушниках и колонках.

3. **Исправлен порядок инициализации USB-патча:**
   - Патч `UsbdIsDeviceAuthenticated` теперь применяется строго до регистрации USB-драйвера `BtUsb_RegisterDriver()`.

4. **Совместимость с Wi-Fi и работа геймпадов в менеджере:**
   - Улучшена стабильность Wi-Fi при активном стеке Bluetooth и исправлено управление геймпадами внутри `bt360_manager.xex`.

---

### Важные особенности работы (`CSR8510 A10` и реплики DS4)

- **Для первого сопряжения нужен родной геймпад Xbox 360:**  
  Чтобы зайти в `bt360_manager.xex` и привязать первый Bluetooth-контроллер, понадобится **оригинальный проводной или беспроводной геймпад Xbox 360**. Как только первый Bluetooth-геймпад будет привязан, **управлять менеджером можно будет уже с него**.
- **Переподключение после перезагрузки консоли:**  
  1. На ядре `2.0.17559.0`, если свисток `CSR8510 A10` (`0A12:0001`) был вставлен до включения питания консоли, после загрузки дашборда его нужно **один раз вытащить и вставить обратно**, чтобы ядро `xboxkrnl` проинициализировало порт.  
  2. Авто-реконнект ранее привязанных геймпадов может срабатывать через раз (и опять же только после перетыкания свистка при включении приставки), поэтому в большинстве случаев после перезагрузки геймпады (особенно реплики DS4) нужно переподключать вручную через `Scan -> Connect` в `bt360_manager.xex`.
- **Особенности второго геймпада и китайских реплик:**  
  - После подключения **второго геймпада** он может заработать не сразу — подождите **около 10 секунд**, пока завершится привязка слота игрока.  
  - Китайские реплики DS4 могут периодически зависать при подключении или выключении: если контроллер перестал реагировать на кнопки или не выключается, нажмите **скрепкой кнопку Reset** в отверстии на задней стороне корпуса и подключите его заново.
- **Ограничение одновременной работы устройств (`CSR8510 A10`):**  
  Из-за аппаратного лимита буферов самого чипа `CSR8510 A10` (4 ACL-буфера по 310 байт на шине USB 1.1) можно использовать **либо 1 геймпад + наушники**, **либо 2 геймпада одновременно, но без наушников** — при этом всё напрямую зависит от конкретного железа, Bluetooth-адаптера, специфики и оригинальности устройств.

### Установка
1. Скачайте готовый `bt360.xex` со страницы [Releases](../../releases) (а также менеджер `bt360_manager.xex` из оригинального репозитория [Tupapa2712](https://github.com/Tupapa2712/bt360), если он ещё не установлен).
2. Скопируйте `bt360.xex` в корень внутреннего диска: `Hdd1:\bt360.xex`.
3. Пропишите `plugin1 = Hdd:\bt360.xex` в файле `launch.ini` (через DashLaunch) и перезагрузите приставку.
