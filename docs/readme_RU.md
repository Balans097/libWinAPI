# libWinAPI — Обёртка Windows API на Nim

Полная типобезопасная обёртка Windows API для языка Nim, ориентированная на Windows 10 / Windows 11. Состоит из высокоуровневого модуля `libWin` и набора низкоуровневых обёрток для каждой системной DLL.

---

## Архитектура

```
libWin.nim          ← высокоуровневый API (GUI, утилиты, шаблоны)
│
├── winTypes.nim        — все базовые типы, структуры, константы
├── libWinUser.nim      — user32.dll  (окна, сообщения, контролы)
├── libWinGdi.nim       — gdi32.dll   (рисование, шрифты, bitmap)
├── libWinKernel.nim    — kernel32.dll / ntdll.dll (процессы, файлы, память)
├── libWinAdvApi.nim    — advapi32.dll (реестр, безопасность, службы)
├── libWinComCtl.nim    — comctl32.dll (ListView, TreeView, ToolBar и др.)
├── libWinComDlg.nim    — comdlg32.dll (стандартные диалоги)
├── libWinDwm.nim       — dwmapi.dll  (Desktop Window Manager)
├── libWinUxTheme.nim   — uxtheme.dll (визуальные стили)
├── libWinShell.nim     — shell32.dll / shlwapi.dll (Shell, трей, ярлыки)
├── libWinMM.nim        — winmm.dll   (мультимедиа, аудио, таймеры)
├── libWinNt.nim        — ntdll.dll   (Native NT API)
└── libWinSock.nim      — ws2_32.dll  (Winsock2, TCP/IP)
```

**Соглашения:**
- Все публичные символы помечены `*`
- Везде используются W-версии функций (Unicode / UTF-16)
- Строки Nim (UTF-8) ↔ WinAPI (UTF-16) конвертируются автоматически
- Стиль вызовов: `functionName(arg1, arg2)` — без точечной нотации

---

## Быстрый старт

```nim
import libWin, libWinUser, libWinGdi, libWinKernel, winTypes
import strutils

# Встраиваем манифест ComCtl32 v6 (стиль Windows 10/11) — ОБЯЗАТЕЛЬНО
{.link: "app.res".}

proc wndProc(hwnd: HWND, msg: UINT, wp: WPARAM, lp: LPARAM): LRESULT {.stdcall.} =
  case msg
  of WM_DESTROY:
    postQuit()
  else:
    return defWindowProc(hwnd, msg, wp, lp)
  return 0

proc WinMain(hInst: HINSTANCE, hPrev: HINSTANCE,
             cmdLine: LPWSTR, cmdShow: INT): INT {.stdcall, exportc.} =
  initCommonControls()

  var cls: WindowClassConfig
  cls.name     = "MyClass"
  cls.wndProc  = wndProc
  cls.hInstance = hInst
  discard registerWindowClass(cls)

  let hwnd = createMainWindow("MyClass", "Моё приложение", hInst, 800, 600)
  centerWindow(hwnd)
  showAndUpdate(hwnd, cmdShow)

  result = INT(runMessageLoop())
```

### Манифест (ComCtl32 v6)

Для стиля Windows 10/11 необходимо создать и подключить манифест:

**app.manifest:**
```xml
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<assembly xmlns="urn:schemas-microsoft-com:asm.v1" manifestVersion="1.0">
  <assemblyIdentity version="1.0.0.0" processorArchitecture="*"
    name="MyApp" type="win32"/>
  <dependency>
    <dependentAssembly>
      <assemblyIdentity type="win32"
        name="Microsoft.Windows.Common-Controls" version="6.0.0.0"
        processorArchitecture="*" publicKeyToken="6595b64144ccf1df"
        language="*"/>
    </dependentAssembly>
  </dependency>
  <compatibility xmlns="urn:schemas-microsoft-com:compatibility.v1">
    <application>
      <supportedOS Id="{8e0f7a12-bfb3-4fe8-b9a5-48fd50a15a9a}"/>
    </application>
  </compatibility>
  <application xmlns="urn:schemas-microsoft-com:asm.v3">
    <windowsSettings>
      <dpiAwareness xmlns="http://schemas.microsoft.com/SMI/2016/WindowsSettings">
        PerMonitorV2
      </dpiAwareness>
    </windowsSettings>
  </application>
</assembly>
```

**app.rc:**
```rc
#include <windows.h>
1 RT_MANIFEST "app.manifest"
```

```bat
windres app.rc -O coff -o app.res
```

**WinProgram.nim:**
```nim
{.link: "app.res".}
```

---

## libWin — Высокоуровневый API

### Строки (UTF-8 ↔ UTF-16)

| Функция | Описание |
|---------|----------|
| `toWide(s: string): seq[Utf16Char]` | UTF-8 → UTF-16 с нулевым терминатором |
| `wideToStr(p: LPCWSTR): string` | UTF-16 → UTF-8 |
| `wideLen(p: LPCWSTR): int` | Длина WCHAR-строки без терминатора |
| `widePtr(buf: var seq[Utf16Char]): LPCWSTR` | Указатель из `seq[Utf16Char]` |
| `W(s: static[string]): LPCWSTR` | Литерал → LPCWSTR (макрос, для аргументов функций) |

```nim
let w = toWide("Привет")
let s = wideToStr(cast[LPCWSTR](addr w[0]))
discard CreateWindowExW(0, W("BUTTON"), W("OK"), ...)
```

---

### Цвета

| Функция / Константа | Описание |
|--------------------|----------|
| `rgb(r, g, b: uint8): COLORREF` | Собрать цвет из компонент |
| `rgbR(c) / rgbG(c) / rgbB(c)` | Извлечь компоненту из COLORREF |
| `clBlack`, `clWhite`, `clRed`, `clGreen`, `clBlue` | Стандартные цвета |
| `clGray`, `clSilver`, `clYellow`, `clCyan`, `clMagenta` | Стандартные цвета |
| `clOrange`, `clDarkGray` | Дополнительные цвета |
| `clAccentBlue` | `rgb(0, 120, 212)` — акцент Windows 11 |
| `clAccentLight` | `rgb(96, 165, 250)` — светлый акцент |

```nim
let color = rgb(0, 120, 212)
let r = rgbR(color)  # → 0
```

---

### Геометрия (RECT, POINT, SIZE)

| Функция | Описание |
|---------|----------|
| `makeRect(left, top, right, bottom: int32): RECT` | Создать прямоугольник |
| `makePoint(x, y: int32): POINT` | Создать точку |
| `makeSize(cx, cy: int32): SIZE` | Создать размер |
| `rectWidth(r: RECT): int32` | Ширина прямоугольника |
| `rectHeight(r: RECT): int32` | Высота прямоугольника |
| `rectCenter(r: RECT): POINT` | Центр прямоугольника |
| `inflateRect(r: RECT, dx, dy: int32): RECT` | Расширить прямоугольник |
| `offsetRect(r: RECT, dx, dy: int32): RECT` | Сдвинуть прямоугольник |
| `containsPoint(r: RECT, p: POINT): bool` | Точка внутри прямоугольника |

---

### Регистрация класса окна

```nim
type WindowClassConfig* = object
  name*:       string      # Имя класса
  wndProc*:    WNDPROC     # Оконная процедура
  hInstance*:  HINSTANCE
  icon*:       HICON       # nil = IDI_APPLICATION
  iconSm*:     HICON
  cursor*:     HCURSOR     # nil = IDC_ARROW
  background*: HBRUSH      # nil = COLOR_WINDOW+1
  style*:      UINT        # CS_* флаги
  extraBytes*: int         # cbWndExtra
```

```nim
proc registerWindowClass*(cfg: WindowClassConfig): ATOM
```

---

### Создание окон

```nim
type WindowConfig* = object
  className*, title*: string
  hInstance*:  HINSTANCE
  parent*:     HWND
  menu*:       HMENU
  x*, y*:      int         # 0 → CW_USEDEFAULT
  width*, height*: int
  style*:      DWORD       # WS_* стили
  exStyle*:    DWORD       # WS_EX_* стили
  param*:      pointer
```

| Функция | Описание |
|---------|----------|
| `createWindow(cfg: WindowConfig): HWND` | Создать окно по конфигу |
| `createMainWindow(className, title, hInst, width, height, style): HWND` | Быстрое создание главного окна |
| `centerWindow(hwnd: HWND)` | Центрировать на экране |
| `showAndUpdate(hwnd: HWND, cmd = SW_SHOW)` | Показать и обновить |

---

### Цикл сообщений

| Функция | Описание |
|---------|----------|
| `runMessageLoop(): int` | Стандартный цикл, возвращает код выхода |
| `runMessageLoopEx(accel: HACCEL): int` | Цикл с акселераторами |
| `postQuit(exitCode = 0)` | Послать WM_QUIT |
| `defWindowProc(hwnd, msg, wp, lp): LRESULT` | Псевдоним DefWindowProcW |

---

### Элементы управления

#### Общий хелпер
```nim
proc createControl*(parent: HWND; className, text: string;
                    id, x, y, w, h: int;
                    style: DWORD = WS_CHILD or WS_VISIBLE;
                    exStyle: DWORD = 0;
                    hInst: HINSTANCE = nil): HWND
```

#### Кнопки
```nim
proc createButton*(parent, text, id, x, y, w, h; style): HWND
proc createCheckBox*(parent, text, id, x, y, w, h; checked = false): HWND
proc createRadioButton*(parent, text, id, x, y, w, h; first = false): HWND
proc isChecked*(hwnd: HWND): bool
proc setChecked*(hwnd: HWND; checked: bool)
```

#### Edit (поле ввода)
```nim
proc createEdit*(parent, id, x, y, w, h;
                 text = ""; multiline = false;
                 readOnly = false; password = false): HWND
proc getText*(hwnd: HWND): string          # любой контрол
proc setText*(hwnd: HWND; text: string)    # любой контрол
proc setEditReadOnly*(hwnd: HWND; readOnly: bool)
proc appendText*(hwnd: HWND; text: string) # добавить в конец
```

#### Label (Static)
```nim
proc createLabel*(parent, text, id, x, y, w, h; style): HWND
```

#### ListBox
```nim
proc createListBox*(parent, id, x, y, w, h; multi = false; sort = true): HWND
proc listBoxAdd*(hwnd: HWND; text: string): int
proc listBoxInsert*(hwnd: HWND; idx: int; text: string): int
proc listBoxDelete*(hwnd: HWND; idx: int)
proc listBoxClear*(hwnd: HWND)
proc listBoxCount*(hwnd: HWND): int
proc listBoxSelected*(hwnd: HWND): int
proc listBoxGetText*(hwnd: HWND; idx: int): string
proc listBoxSetData*(hwnd: HWND; idx: int; data: LPARAM)
proc listBoxGetData*(hwnd: HWND; idx: int): LPARAM
```

#### ComboBox
```nim
proc createComboBox*(parent, id, x, y, w, h; dropDown = true; sort = false): HWND
proc comboAdd*(hwnd: HWND; text: string): int
proc comboClear*(hwnd: HWND)
proc comboSelected*(hwnd: HWND): int
proc comboSelect*(hwnd: HWND; idx: int)
proc comboGetText*(hwnd: HWND; idx: int): string
proc comboCount*(hwnd: HWND): int
```

#### ScrollBar
```nim
proc createScrollBar*(parent, id, x, y, w, h; vertical = true): HWND
proc setScrollRange*(hwnd; minVal, maxVal, page: int; vertical = true)
proc getScrollPos*(hwnd: HWND; vertical = true): int
```

#### ProgressBar
```nim
proc createProgressBar*(parent, id, x, y, w, h; vertical = false): HWND
proc setProgress*(hwnd: HWND; pos: int)
proc setProgressRange*(hwnd: HWND; minVal, maxVal: int)
proc setProgressMarquee*(hwnd: HWND; on: bool; interval = 30)
```

#### TrackBar (Slider)
```nim
proc createTrackBar*(parent, id, x, y, w, h;
                     minVal = 0; maxVal = 100; vertical = false): HWND
proc getTrackPos*(hwnd: HWND): int
proc setTrackPos*(hwnd: HWND; pos: int)
```

#### StatusBar
```nim
proc createStatusBar*(parent: HWND; id: int; parts: openArray[int] = []): HWND
proc setStatusText*(hwnd: HWND; part: int; text: string)
```

#### ToolTip
```nim
proc createToolTip*(parent: HWND): HWND
proc addToolTip*(tipWnd, target: HWND; text: string)
```

---

### Меню

```nim
type MenuItemKind* = enum miString, miSeparator, miSubMenu
type MenuItem* = object
  id*, text*, kind*, checked*, grayed*, subMenu*: ...
```

| Функция | Описание |
|---------|----------|
| `createMenu(): HMENU` | Пустое меню верхнего уровня |
| `createPopupMenu(): HMENU` | Пустое контекстное меню |
| `appendMenuString(hmenu, id, text; grayed, checked)` | Добавить пункт |
| `appendMenuSeparator(hmenu: HMENU)` | Добавить разделитель |
| `appendSubMenu(hmenu, sub: HMENU; text: string)` | Добавить подменю |
| `buildMenu(items: openArray[MenuItem]): HMENU` | Собрать меню из массива |
| `checkMenuItem(hmenu; id: int; check: bool)` | Установить/снять флажок |
| `enableMenuItem(hmenu; id: int; enable: bool)` | Включить/отключить пункт |
| `trackPopupMenu(hmenu; x, y: int; owner: HWND)` | Показать контекстное меню |

```nim
var fileMenu = createPopupMenu()
appendMenuString(fileMenu, ID_OPEN, "&Открыть")
appendMenuSeparator(fileMenu)
appendMenuString(fileMenu, ID_EXIT, "Вы&ход")

var mainMenu = createMenu()
appendSubMenu(mainMenu, fileMenu, "&Файл")
discard SetMenu(hwnd, mainMenu)
```

---

### GDI — рисование

```nim
type PaintContext* = object
  hwnd*: HWND
  hdc*:  HDC
  ps*:   PAINTSTRUCT
```

| Функция | Описание |
|---------|----------|
| `beginPaint(hwnd): PaintContext` | Начать рисование |
| `endPaint(ctx: var PaintContext)` | Завершить рисование |
| `withPaint(hwnd, ctx, body)` | Шаблон: auto begin/end paint |
| `fillRect(hdc, rc: RECT, color: COLORREF)` | Залить прямоугольник |
| `clearDC(hdc, rc: RECT, color: COLORREF)` | Алиас fillRect |
| `drawText(hdc, text, rc: RECT, flags: UINT)` | Текст в прямоугольнике |
| `drawLine(hdc, x1, y1, x2, y2, color; width, style)` | Нарисовать линию |
| `drawRect(hdc, rc: RECT, color; width)` | Контур прямоугольника |
| `drawEllipse(hdc, rc: RECT, borderColor, fillColor)` | Эллипс |
| `setTextColor(hdc, color): COLORREF` | Цвет текста |
| `setBkColor(hdc, color): COLORREF` | Цвет фона текста |
| `setBkTransparent(hdc)` | Прозрачный фон текста |

```nim
of WM_PAINT:
  withPaint(hwnd, ctx):
    let rc = makeRect(10, 10, 200, 100)
    fillRect(ctx.hdc, rc, clAccentBlue)
    setBkTransparent(ctx.hdc)
    drawText(ctx.hdc, "Привет!", rc, DT_CENTER or DT_VCENTER or DT_SINGLELINE)
```

---

### Шрифты

```nim
type FontConfig* = object
  name*:      string
  size*:      int       # >0 пункты, <0 пиксели
  bold*:      bool
  italic*:    bool
  underline*: bool
  strikeOut*: bool
  charset*:   BYTE
```

| Функция | Описание |
|---------|----------|
| `createFont(cfg: FontConfig): HFONT` | Создать шрифт по конфигу |
| `createFont(name, size; bold, italic): HFONT` | Краткий вариант |
| `setFont(hwnd, hfont; redraw = true)` | Применить шрифт к контролу |
| `getDefaultGuiFont(): HFONT` | Системный GUI-шрифт (Segoe UI) |
| `pointsToPixels(points: int; hdc): int` | Пункты → пиксели (с учётом DPI) |

```nim
let font = createFont("Segoe UI", 11)
setFont(hwndButton, font)

# Или системный шрифт:
let sysFont = getDefaultGuiFont()
```

---

### Диалоговые окна

#### Сообщения
```nim
type MsgBoxIcon* = enum mbNone, mbInfo, mbWarning, mbError, mbQuestion
type MsgBoxButtons* = enum mbOK, mbOKCancel, mbYesNo, mbYesNoCancel, ...

proc msgBox*(parent; text, title: string; buttons, icon): int
proc infoBox*(parent; text: string; title = "Информация")
proc errorBox*(parent; text: string; title = "Ошибка")
proc warnBox*(parent; text: string; title = "Предупреждение")
proc confirm*(parent; text: string; title = "Подтверждение"): bool
```

#### Файловые диалоги
```nim
type FileDialogConfig* = object
  title*, filter*, defExt*, initDir*: string
  multiselect*: bool

proc buildFilter*(pairs: openArray[(string, string)]): string
proc openFileDialog*(parent: HWND; cfg: FileDialogConfig): string
proc saveFileDialog*(parent: HWND; cfg: FileDialogConfig): string
```

```nim
var cfg: FileDialogConfig
cfg.title  = "Открыть файл"
cfg.filter = buildFilter([("Текст", "*.txt"), ("Все", "*.*")])
cfg.defExt = "txt"
let path = openFileDialog(hwnd, cfg)
if path.len > 0:
  echo "Выбран: ", path
```

#### Прочие диалоги
```nim
proc colorDialog*(parent: HWND; initial = clBlack): COLORREF
proc fontDialog*(parent: HWND; hdc: HDC; font: var LOGFONTW): bool
proc browseForFolder*(parent: HWND; title: string): string
```

---

### Таймеры

```nim
proc setTimer*(hwnd; id, intervalMs: int; callback: TIMERPROC = nil): bool
proc killTimer*(hwnd: HWND; id: int)
```

```nim
# Установить таймер на 500 мс
discard setTimer(hwnd, 1, 500)

# В WndProc:
of WM_TIMER:
  if wp == 1:
    # срабатывает каждые 500 мс
```

---

### Буфер обмена

```nim
proc clipboardSetText*(hwnd: HWND; text: string): bool
proc clipboardGetText*(hwnd: HWND): string
proc clipboardHasText*(): bool
```

---

### Shell и файловая система

| Функция | Описание |
|---------|----------|
| `openURL*(url: string)` | Открыть URL в браузере |
| `openFile*(path: string)` | Открыть файл ассоциированным приложением |
| `shellExecute*(verb, file, params: string; showCmd): bool` | ShellExecuteW |
| `getDesktopPath*(): string` | Путь к рабочему столу |
| `getDocumentsPath*(): string` | Путь к папке Documents |
| `getAppDataPath*(): string` | Путь к AppData\Roaming |
| `getTempPath*(): string` | Путь к временной папке |

---

### DWM — современный вид Windows 10/11

| Функция | Описание |
|---------|----------|
| `isDwmEnabled(): bool` | Включена ли DWM-композиция |
| `extendFrameIntoClient*(hwnd; left, right, top, bottom: int)` | Стеклянная рамка в клиентскую область |
| `setWindowRoundedCorners*(hwnd; kind = 2)` | Скруглённые углы (Win11): 0=default, 1=нет, 2=round, 3=small |
| `setWindowBorderColor*(hwnd; color: COLORREF)` | Цвет рамки (Win11) |
| `setWindowCaptionColor*(hwnd; color: COLORREF)` | Цвет заголовка (Win11) |
| `setWindowTextColor*(hwnd; color: COLORREF)` | Цвет текста заголовка (Win11) |
| `enableDarkMode*(hwnd; enable: bool)` | Тёмная рамка (Win10 build 18985+) |
| `getDwmAccentColor*(): COLORREF` | Текущий акцентный цвет Windows |

```nim
of WM_CREATE:
  if isDwmEnabled():
    setWindowRoundedCorners(hwnd, 2)
    setWindowBorderColor(hwnd, clAccentBlue)
    setWindowCaptionColor(hwnd, rgb(32, 32, 32))
    setWindowTextColor(hwnd, clWhite)
    enableDarkMode(hwnd, true)
```

---

### UxTheme — визуальные стили

| Функция | Описание |
|---------|----------|
| `isThemeActive*(): bool` | Активны ли визуальные стили |
| `enableVisualStyles*()` | Активировать стили программно |
| `setWindowTheme*(hwnd; appName, subList: string)` | Переключить тему элемента |
| `applyExplorerTheme*(hwnd: HWND)` | Стиль Explorer для ListView/TreeView |

```nim
applyExplorerTheme(gHwndList)   # современный вид списка
applyExplorerTheme(gHwndCombo)  # современный вид комбобокса
```

---

### Трей (System Tray)

```nim
const WM_TRAYICON* = WM_USER + 1

type TrayIcon* = object
  hwnd*: HWND; id*: UINT; hIcon*: HICON
```

| Функция | Описание |
|---------|----------|
| `trayAdd*(hwnd; id; hIcon; tooltip): TrayIcon` | Добавить иконку в трей |
| `trayRemove*(ti: TrayIcon)` | Удалить иконку из трея |
| `trayBalloon*(ti; title, text; icon, timeoutMs)` | Показать balloon tip |

```nim
let hIcon = LoadIconW(nil, cast[LPCWSTR](IDI_APPLICATION))
let tray  = trayAdd(hwnd, 1, hIcon, "Моё приложение")
trayBalloon(tray, "Запуск", "Приложение запущено", NIIF_INFO)

# В WndProc:
of WM_TRAYICON:
  if lp == WM_RBUTTONUP:
    # показать контекстное меню трея
```

---

### Реестр Windows

```nim
const
  HKLM* = cast[HKEY](0x80000002'u)  # HKEY_LOCAL_MACHINE
  HKCU* = cast[HKEY](0x80000001'u)  # HKEY_CURRENT_USER
  HKCR* = cast[HKEY](0x80000000'u)  # HKEY_CLASSES_ROOT
  HKUS* = cast[HKEY](0x80000003'u)  # HKEY_USERS
```

| Функция | Описание |
|---------|----------|
| `regReadString*(root, subKey, name): string` | Прочитать строковое значение |
| `regWriteString*(root, subKey, name, value): bool` | Записать строку (REG_SZ) |
| `regReadDword*(root, subKey, name): uint32` | Прочитать DWORD |
| `regWriteDword*(root, subKey, name, value: uint32): bool` | Записать DWORD |

```nim
let theme = regReadString(HKCU,
  "Software\\Microsoft\\Windows\\CurrentVersion\\Themes\\Personalize",
  "AppsUseLightTheme")

discard regWriteString(HKCU,
  "Software\\MyApp", "LastFile", "C:\\file.txt")
```

---

### Вспомогательные шаблоны для WndProc

| Шаблон | Описание |
|--------|----------|
| `LOWORD(lp: LPARAM): int16` | Младшее слово |
| `HIWORD(lp: LPARAM): int16` | Старшее слово |
| `LOWORDU(wp: WPARAM): uint16` | Младшее слово (беззнаковый) |
| `HIWORDU(wp: WPARAM): uint16` | Старшее слово (беззнаковый) |
| `GET_X_LPARAM(lp): int16` | X-координата из LPARAM |
| `GET_Y_LPARAM(lp): int16` | Y-координата из LPARAM |
| `MAKEWPARAM(lo, hi: int): WPARAM` | Собрать WPARAM |
| `notifyCode(wp: WPARAM): int` | Код уведомления из WM_COMMAND/WM_NOTIFY |
| `notifyId(wp: WPARAM): int` | ID контрола из WM_COMMAND |
| `notifyHwnd(lp: LPARAM): HWND` | HWND контрола из WM_COMMAND |
| `scrollCode(wp: WPARAM): int` | Код прокрутки из WM_HSCROLL/WM_VSCROLL |
| `scrollPos(wp: WPARAM): int` | Позиция из WM_HSCROLL/WM_VSCROLL |

```nim
of WM_COMMAND:
  let id   = notifyId(wp)
  let code = notifyCode(wp)
  if id == ID_BTN_OK and code == BN_CLICKED:
    discard msgBox(hwnd, "Нажата кнопка", "OK")
```

---

### Утилиты

| Функция | Описание |
|---------|----------|
| `initCommonControls*(flags: DWORD)` | Инициализировать ComCtl32 (вызывать до создания контролов) |
| `getScreenSize*(): SIZE` | Размер экрана |
| `getClientSize*(hwnd): SIZE` | Размер клиентской области |
| `getWindowSize*(hwnd): SIZE` | Размер окна включая рамку |
| `getWindowPos*(hwnd): POINT` | Позиция окна на экране |
| `moveWindow*(hwnd; x, y, w, h; repaint)` | Переместить/изменить размер |
| `enableWindow*(hwnd; enable: bool)` | Включить/выключить окно |
| `isWindowEnabled*(hwnd): bool` | Проверить доступность |
| `invalidate*(hwnd; erase = false)` | Инициировать перерисовку |
| `flashWindow*(hwnd; count, intervalMs)` | Мигание иконки в панели задач |
| `getModuleHandle*(): HINSTANCE` | HINSTANCE текущего модуля |
| `getLastErrorMsg*(): string` | Текст последней WinAPI-ошибки |
| `checkResult*(res: BOOL; op): bool` | Проверить BOOL-результат, показать ошибку |

### Шаблон WndProc

```nim
template wndProcBody*(hwnd, msg, wp, lp: untyped; body: untyped): LRESULT
```

```nim
proc wndProc(hwnd: HWND, msg: UINT, wp: WPARAM, lp: LPARAM): LRESULT {.stdcall.} =
  wndProcBody(hwnd, msg, wp, lp):
    case msg
    of WM_DESTROY: postQuit()
    of WM_COMMAND:
      case notifyId(wp)
      of ID_BTN_ADD: discard
      else: discard
    else:
      result = defWindowProc(hwnd, msg, wp, lp)
```

---

## Низкоуровневые модули

Все низкоуровневые модули содержат прямые импорты функций соответствующих DLL. Используются напрямую когда высокоуровневого API `libWin` недостаточно.

| Модуль | DLL | Экспортов | Содержимое |
|--------|-----|-----------|-----------|
| `winTypes` | — | — | Все типы, структуры, константы WinAPI |
| `libWinUser` | user32.dll | ~420 | Окна, сообщения, контролы, ввод, меню, иконки |
| `libWinGdi` | gdi32.dll, msimg32.dll | ~285 | Рисование, шрифты, bitmap, OpenGL |
| `libWinKernel` | kernel32.dll, ntdll.dll | ~460 | Процессы, потоки, файлы, память, синхронизация |
| `libWinAdvApi` | advapi32.dll | ~250 | Реестр, безопасность, ACL, DPAPI, службы, EventLog |
| `libWinComCtl` | comctl32.dll | ~455 | ListView, TreeView, TabControl, ToolBar, ImageList |
| `libWinComDlg` | comdlg32.dll | ~19 | GetOpenFileName, ChooseColor, ChooseFont, PrintDlg |
| `libWinDwm` | dwmapi.dll | ~50 | DWM-композиция, стеклянный эффект, атрибуты окна |
| `libWinUxTheme` | uxtheme.dll | ~95 | Визуальные стили, темы, OpenThemeData |
| `libWinShell` | shell32.dll, shlwapi.dll | ~215 | ShellExecute, SHGetFolder, трей, ярлыки, перетаскивание |
| `libWinMM` | winmm.dll | ~160 | Аудио (waveOut/In, MIDI), PlaySound, таймеры высокого разрешения |
| `libWinNt` | ntdll.dll | ~330 | Native NT API (NtXxx/ZwXxx), NTSTATUS |
| `libWinSock` | ws2_32.dll | ~150 | Winsock2, TCP/IP, UDP, DNS, IPv6 |

### winTypes

Содержит все базовые типы WinAPI:

- **Скалярные типы:** `BOOL`, `BYTE`, `WORD`, `DWORD`, `QWORD`, `INT`, `UINT`, `LONG`, `ULONG`, `HANDLE`, `HWND`, `HDC`, `HFONT`, `HBRUSH`, `HPEN`, `HBITMAP`, `HICON`, `HCURSOR`, `HMENU`, `HKEY`, `HINSTANCE`, `WPARAM`, `LPARAM`, `LRESULT`, `LPWSTR`, `LPCWSTR`, `LPBYTE`, `SIZE_T` и т.д.
- **Структуры:** `RECT`, `POINT`, `SIZE`, `MSG`, `WNDCLASSEXW`, `PAINTSTRUCT`, `LOGFONTW`, `NONCLIENTMETRICSW`, `SCROLLINFO`, `NOTIFYICONDATAW`, `FLASHWINFO`, `MARGINS`, `INITCOMMONCONTROLSEX` и сотни других
- **Константы:** все `WM_*`, `WS_*`, `CS_*`, `SW_*`, `MB_*`, `MF_*`, `LB_*`, `CB_*`, `EM_*`, `PBM_*`, `TBM_*`, `SB_*`, `ICC_*`, `REG_*`, `CSIDL_*`, `DWMWA_*`, `NIIF_*` и т.д.
- **Proc-типы:** `WNDPROC`, `DLGPROC`, `TIMERPROC`, `HOOKPROC` и др.

### libWinComCtl

Полная обёртка comctl32.dll. Все классы контролов:

```
SysListView32    — ListView
SysTreeView32    — TreeView
SysTabControl32  — Tab Control
ToolbarWindow32  — Toolbar
ReBarWindow32    — Rebar
msctls_statusbar32   — Status Bar
msctls_progress32    — Progress Bar
msctls_trackbar32    — Track Bar (Slider)
msctls_updown32      — Up-Down
SysHeader32          — Header
tooltips_class32     — Tooltip
msctls_hotkey32      — Hot Key
SysMonthCal32        — Month Calendar
SysDateTimePick32    — Date/Time Picker
SysIPAddress32       — IP Address
SysPager             — Pager
SysLink              — Link (гиперссылка)
```

### libWinSock

```nim
# Линковка:
{.passL: "-lws2_32".}

# Пример:
import libWinSock
var wsa: WsaData
discard wsaStartup(MAKEWORD(2, 2), addr wsa)
let sock = socket(AF_INET, SOCK_STREAM, IPPROTO_TCP)
```

### libWinNt

Прямой вызов Native NT API. Возвращают `NTSTATUS`.

```nim
import libWinNt
# NT_SUCCESS(status) — макрос проверки
let status = NtQuerySystemInformation(SystemBasicInformation, addr info, ...)
```

> ⚠️ NT-функции не рекомендованы для продуктивного кода — используйте Win32 API через другие модули.

---

## Типичные паттерны

### Полный минимальный WinMain

```nim
import libWin, libWinUser, winTypes
{.link: "app.res".}

const ID_BTN = 100

proc wndProc(hwnd: HWND, msg: UINT, wp: WPARAM, lp: LPARAM): LRESULT {.stdcall.} =
  case msg
  of WM_CREATE:
    discard createButton(hwnd, "Нажми меня", ID_BTN, 10, 10, 120, 30)
    return 0
  of WM_COMMAND:
    if notifyId(wp) == ID_BTN:
      infoBox(hwnd, "Кнопка нажата!")
    return 0
  of WM_DESTROY:
    postQuit()
    return 0
  else:
    return defWindowProc(hwnd, msg, wp, lp)

proc WinMain(hInst: HINSTANCE, _: HINSTANCE,
             _: LPWSTR, cmdShow: INT): INT {.stdcall, exportc.} =
  initCommonControls()
  var cls: WindowClassConfig
  cls.name      = "MyWnd"
  cls.wndProc   = wndProc
  cls.hInstance = hInst
  discard registerWindowClass(cls)
  let hwnd = createMainWindow("MyWnd", "Приложение", hInst, 400, 300)
  centerWindow(hwnd)
  showAndUpdate(hwnd, cmdShow)
  result = INT(runMessageLoop())
```

### Обработка WM_NOTIFY (ListView, TreeView)

```nim
of WM_NOTIFY:
  let hdr = cast[ptr NMHDR](lp)
  if hdr.idFrom == ID_LISTVIEW:
    case hdr.code
    of NM_CLICK:
      let nmi = cast[ptr NMITEMACTIVATE](lp)
      echo "Клик по элементу: ", nmi.iItem
    of LVN_GETDISPINFOW:
      discard
    else: discard
```

### DPI-осведомлённое масштабирование

```nim
# Манифест уже содержит PerMonitorV2.
# Для получения DPI текущего монитора:
of WM_DPICHANGED:
  let newDpi = LOWORDU(wp)
  let rc = cast[ptr RECT](lp)
  discard SetWindowPos(hwnd, nil,
    rc.left, rc.top, rectWidth(rc[]), rectHeight(rc[]),
    SWP_NOZORDER or SWP_NOACTIVATE)
```

---

## Компиляция

```bat
# Обычная сборка GUI-приложения
nim c -d:release --app:gui WinProgram.nim

# С отладочной информацией
nim c --app:gui WinProgram.nim

# Создание .res из манифеста (MinGW)
windres app.rc -O coff -o app.res
```

---

## Совместимость

| Компонент | Минимальная версия |
|-----------|-------------------|
| Windows | Windows 10 (build 10240) |
| Rounded corners / Caption color | Windows 11 (build 22000) |
| Dark mode frame (`enableDarkMode`) | Windows 10 (build 18985) |
| Nim | 2.x |
| Компилятор C | MinGW-w64 / GCC |
