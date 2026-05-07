# libWinAPI — Windows API Wrapper for Nim

A complete, type-safe Windows API wrapper for the Nim language, targeting Windows 10 / Windows 11. Consists of a high-level `libWin` module and a set of low-level wrappers for each system DLL.

---

## Architecture

```
libWin.nim          ← high-level API (GUI, utilities, templates)
│
├── winTypes.nim        — all base types, structures, constants
├── libWinUser.nim      — user32.dll  (windows, messages, controls)
├── libWinGdi.nim       — gdi32.dll   (drawing, fonts, bitmaps)
├── libWinKernel.nim    — kernel32.dll / ntdll.dll (processes, files, memory)
├── libWinAdvApi.nim    — advapi32.dll (registry, security, services)
├── libWinComCtl.nim    — comctl32.dll (ListView, TreeView, ToolBar, etc.)
├── libWinComDlg.nim    — comdlg32.dll (common dialogs)
├── libWinDwm.nim       — dwmapi.dll  (Desktop Window Manager)
├── libWinUxTheme.nim   — uxtheme.dll (visual styles)
├── libWinShell.nim     — shell32.dll / shlwapi.dll (Shell, tray, shortcuts)
├── libWinMM.nim        — winmm.dll   (multimedia, audio, timers)
├── libWinNt.nim        — ntdll.dll   (Native NT API)
└── libWinSock.nim      — ws2_32.dll  (Winsock2, TCP/IP)
```

**Conventions:**
- All public symbols are marked with `*`
- W-versions of functions are used everywhere (Unicode / UTF-16)
- Nim strings (UTF-8) and WinAPI strings (UTF-16) are converted automatically
- Call style: `functionName(arg1, arg2)` — no dot notation

---

## Quick Start

```nim
import libWin, libWinUser, libWinGdi, libWinKernel, winTypes
import strutils

# Embed the ComCtl32 v6 manifest (Windows 10/11 style) — REQUIRED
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
  cls.name      = "MyClass"
  cls.wndProc   = wndProc
  cls.hInstance = hInst
  discard registerWindowClass(cls)

  let hwnd = createMainWindow("MyClass", "My Application", hInst, 800, 600)
  centerWindow(hwnd)
  showAndUpdate(hwnd, cmdShow)

  result = INT(runMessageLoop())
```

### Manifest (ComCtl32 v6)

A manifest is required to get the Windows 10/11 visual style for controls.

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

> **Why this matters:** Without the manifest, Windows loads comctl32.dll v5 (Win95 style). With it, the OS activates v6 via the Activation Context mechanism before any application code runs, giving all controls the modern Windows 10/11 appearance automatically.

---

## libWin — High-Level API

### String Encoding (UTF-8 ↔ UTF-16)

| Function | Description |
|---------|-------------|
| `toWide(s: string): seq[Utf16Char]` | UTF-8 to UTF-16 with null terminator |
| `wideToStr(p: LPCWSTR): string` | UTF-16 to UTF-8 |
| `wideLen(p: LPCWSTR): int` | Length of a WCHAR string without terminator |
| `widePtr(buf: var seq[Utf16Char]): LPCWSTR` | Pointer from seq[Utf16Char] |

```nim
let w = toWide("Hello")
let s = wideToStr(cast[LPCWSTR](addr w[0]))
```

---

### Colors

| Function / Constant | Description |
|--------------------|-------------|
| `rgb(r, g, b: uint8): COLORREF` | Build a color from components |
| `rgbR(c) / rgbG(c) / rgbB(c)` | Extract a component from COLORREF |
| `clBlack`, `clWhite`, `clRed`, `clGreen`, `clBlue` | Standard colors |
| `clGray`, `clSilver`, `clYellow`, `clCyan`, `clMagenta` | Standard colors |
| `clOrange`, `clDarkGray` | Additional colors |
| `clAccentBlue` | rgb(0, 120, 212) — Windows 11 accent |
| `clAccentLight` | rgb(96, 165, 250) — light accent |

---

### Geometry (RECT, POINT, SIZE)

| Function | Description |
|---------|-------------|
| `makeRect(left, top, right, bottom: int32): RECT` | Create a rectangle |
| `makePoint(x, y: int32): POINT` | Create a point |
| `makeSize(cx, cy: int32): SIZE` | Create a size |
| `rectWidth(r: RECT): int32` | Rectangle width |
| `rectHeight(r: RECT): int32` | Rectangle height |
| `rectCenter(r: RECT): POINT` | Center of rectangle |
| `inflateRect(r: RECT, dx, dy: int32): RECT` | Expand rectangle |
| `offsetRect(r: RECT, dx, dy: int32): RECT` | Shift rectangle |
| `containsPoint(r: RECT, p: POINT): bool` | Point inside rectangle |

---

### Window Class Registration

```nim
type WindowClassConfig* = object
  name*:       string      # Class name
  wndProc*:    WNDPROC     # Window procedure
  hInstance*:  HINSTANCE
  icon*:       HICON       # nil = IDI_APPLICATION
  iconSm*:     HICON
  cursor*:     HCURSOR     # nil = IDC_ARROW
  background*: HBRUSH      # nil = COLOR_WINDOW+1
  style*:      UINT        # CS_* flags
  extraBytes*: int         # cbWndExtra

proc registerWindowClass*(cfg: WindowClassConfig): ATOM
```

---

### Window Creation

```nim
type WindowConfig* = object
  className*, title*: string
  hInstance*:      HINSTANCE
  parent*:         HWND
  menu*:           HMENU
  x*, y*:          int      # 0 means CW_USEDEFAULT
  width*, height*: int
  style*:          DWORD    # WS_* styles
  exStyle*:        DWORD    # WS_EX_* styles
  param*:          pointer
```

| Function | Description |
|---------|-------------|
| `createWindow(cfg: WindowConfig): HWND` | Create window from config |
| `createMainWindow(className, title, hInst, width, height, style): HWND` | Quick main window |
| `centerWindow(hwnd: HWND)` | Center on screen |
| `showAndUpdate(hwnd: HWND, cmd = SW_SHOW)` | Show and update |

---

### Message Loop

| Function | Description |
|---------|-------------|
| `runMessageLoop(): int` | Standard loop, returns exit code |
| `runMessageLoopEx(accel: HACCEL): int` | Loop with accelerator support |
| `postQuit(exitCode = 0)` | Post WM_QUIT |
| `defWindowProc(hwnd, msg, wp, lp): LRESULT` | Alias for DefWindowProcW |

---

### Controls

#### Common Helper
```nim
proc createControl*(parent: HWND; className, text: string;
                    id, x, y, w, h: int;
                    style: DWORD = WS_CHILD or WS_VISIBLE;
                    exStyle: DWORD = 0;
                    hInst: HINSTANCE = nil): HWND
```

#### Buttons
```nim
proc createButton*(parent, text, id, x, y, w, h; style): HWND
proc createCheckBox*(parent, text, id, x, y, w, h; checked = false): HWND
proc createRadioButton*(parent, text, id, x, y, w, h; first = false): HWND
proc isChecked*(hwnd: HWND): bool
proc setChecked*(hwnd: HWND; checked: bool)
```

#### Edit (Text Input)
```nim
proc createEdit*(parent, id, x, y, w, h;
                 text = ""; multiline = false;
                 readOnly = false; password = false): HWND
proc getText*(hwnd: HWND): string
proc setText*(hwnd: HWND; text: string)
proc setEditReadOnly*(hwnd: HWND; readOnly: bool)
proc appendText*(hwnd: HWND; text: string)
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

### Menus

| Function | Description |
|---------|-------------|
| `createMenu(): HMENU` | Empty top-level menu |
| `createPopupMenu(): HMENU` | Empty popup / context menu |
| `appendMenuString(hmenu, id, text; grayed, checked)` | Add a string item |
| `appendMenuSeparator(hmenu: HMENU)` | Add a separator |
| `appendSubMenu(hmenu, sub: HMENU; text: string)` | Add a submenu |
| `buildMenu(items: openArray[MenuItem]): HMENU` | Build menu from array |
| `checkMenuItem(hmenu; id: int; check: bool)` | Check / uncheck item |
| `enableMenuItem(hmenu; id: int; enable: bool)` | Enable / disable item |
| `trackPopupMenu(hmenu; x, y: int; owner: HWND)` | Show context menu |

```nim
var fileMenu = createPopupMenu()
appendMenuString(fileMenu, ID_OPEN, "&Open")
appendMenuSeparator(fileMenu)
appendMenuString(fileMenu, ID_EXIT, "E&xit")

var mainMenu = createMenu()
appendSubMenu(mainMenu, fileMenu, "&File")
discard SetMenu(hwnd, mainMenu)
```

---

### GDI — Drawing

```nim
type PaintContext* = object
  hwnd*: HWND
  hdc*:  HDC
  ps*:   PAINTSTRUCT
```

| Function | Description |
|---------|-------------|
| `beginPaint(hwnd): PaintContext` | Begin painting |
| `endPaint(ctx: var PaintContext)` | End painting |
| `withPaint(hwnd, ctx, body)` | Template: auto begin/end paint |
| `fillRect(hdc, rc: RECT, color: COLORREF)` | Fill rectangle with solid color |
| `clearDC(hdc, rc: RECT, color: COLORREF)` | Alias for fillRect |
| `drawText(hdc, text, rc: RECT, flags: UINT)` | Draw text in rectangle |
| `drawLine(hdc, x1, y1, x2, y2, color; width, style)` | Draw a line |
| `drawRect(hdc, rc: RECT, color; width)` | Draw rectangle outline |
| `drawEllipse(hdc, rc: RECT, borderColor, fillColor)` | Draw ellipse |
| `setTextColor(hdc, color): COLORREF` | Set text color |
| `setBkColor(hdc, color): COLORREF` | Set text background color |
| `setBkTransparent(hdc)` | Transparent text background |

```nim
of WM_PAINT:
  withPaint(hwnd, ctx):
    let rc = makeRect(10, 10, 200, 100)
    fillRect(ctx.hdc, rc, clAccentBlue)
    setBkTransparent(ctx.hdc)
    drawText(ctx.hdc, "Hello!", rc, DT_CENTER or DT_VCENTER or DT_SINGLELINE)
```

---

### Fonts

```nim
type FontConfig* = object
  name*:      string
  size*:      int       # >0 points, <0 pixels
  bold*:      bool
  italic*:    bool
  underline*: bool
  strikeOut*: bool
  charset*:   BYTE
```

| Function | Description |
|---------|-------------|
| `createFont(cfg: FontConfig): HFONT` | Create font from config |
| `createFont(name, size; bold, italic): HFONT` | Short form |
| `setFont(hwnd, hfont; redraw = true)` | Apply font to a control |
| `getDefaultGuiFont(): HFONT` | System GUI font (Segoe UI) |
| `pointsToPixels(points: int; hdc): int` | Points to pixels (DPI-aware) |

```nim
let font = createFont("Segoe UI", 11)
setFont(hwndButton, font)

let sysFont = getDefaultGuiFont()  # uses NONCLIENTMETRICS
```

---

### Dialog Boxes

#### Message Boxes
```nim
type MsgBoxIcon*    = enum mbNone, mbInfo, mbWarning, mbError, mbQuestion
type MsgBoxButtons* = enum mbOK, mbOKCancel, mbYesNo, mbYesNoCancel,
                           mbRetryCancel, mbAbortRetryIgnore

proc msgBox*(parent; text, title: string; buttons, icon): int
proc infoBox*(parent; text: string; title = "Information")
proc errorBox*(parent; text: string; title = "Error")
proc warnBox*(parent; text: string; title = "Warning")
proc confirm*(parent; text: string; title = "Confirm"): bool
```

#### File Dialogs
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
cfg.title  = "Open File"
cfg.filter = buildFilter([("Text files", "*.txt"), ("All files", "*.*")])
cfg.defExt = "txt"
let path = openFileDialog(hwnd, cfg)
if path.len > 0:
  echo "Selected: ", path
```

#### Other Dialogs
```nim
proc colorDialog*(parent: HWND; initial = clBlack): COLORREF
proc fontDialog*(parent: HWND; hdc: HDC; font: var LOGFONTW): bool
proc browseForFolder*(parent: HWND; title: string): string
```

---

### Timers

```nim
proc setTimer*(hwnd; id, intervalMs: int; callback: TIMERPROC = nil): bool
proc killTimer*(hwnd: HWND; id: int)
```

```nim
discard setTimer(hwnd, 1, 500)   # 500ms timer, id=1

of WM_TIMER:
  if wp == 1:
    # fires every 500ms
```

---

### Clipboard

```nim
proc clipboardSetText*(hwnd: HWND; text: string): bool
proc clipboardGetText*(hwnd: HWND): string
proc clipboardHasText*(): bool
```

---

### Shell and File System

| Function | Description |
|---------|-------------|
| `openURL*(url: string)` | Open URL in default browser |
| `openFile*(path: string)` | Open file with associated application |
| `shellExecute*(verb, file, params: string; showCmd): bool` | General ShellExecuteW wrapper |
| `getDesktopPath*(): string` | Path to Desktop |
| `getDocumentsPath*(): string` | Path to Documents |
| `getAppDataPath*(): string` | Path to AppData\Roaming |
| `getTempPath*(): string` | Path to temporary folder |

---

### DWM — Modern Windows 10/11 Appearance

| Function | Description |
|---------|-------------|
| `isDwmEnabled(): bool` | Check if DWM composition is active |
| `extendFrameIntoClient*(hwnd; left, right, top, bottom)` | Glass frame into client area |
| `setWindowRoundedCorners*(hwnd; kind = 2)` | Rounded corners (Win11): 0=default 1=none 2=round 3=small |
| `setWindowBorderColor*(hwnd; color: COLORREF)` | Border color (Win11) |
| `setWindowCaptionColor*(hwnd; color: COLORREF)` | Title bar background (Win11) |
| `setWindowTextColor*(hwnd; color: COLORREF)` | Title bar text color (Win11) |
| `enableDarkMode*(hwnd; enable: bool)` | Dark frame (Win10 build 18985+) |
| `getDwmAccentColor*(): COLORREF` | Current Windows accent color |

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

### UxTheme — Visual Styles

| Function | Description |
|---------|-------------|
| `isThemeActive*(): bool` | Check if visual styles are active |
| `enableVisualStyles*()` | Activate styles programmatically |
| `setWindowTheme*(hwnd; appName, subList: string)` | Switch element theme |
| `applyExplorerTheme*(hwnd: HWND)` | Explorer style for ListView / TreeView |

```nim
applyExplorerTheme(gHwndList)   # modern list appearance
applyExplorerTheme(gHwndCombo)  # modern combobox appearance
```

---

### System Tray

```nim
const WM_TRAYICON* = WM_USER + 1

type TrayIcon* = object
  hwnd*: HWND; id*: UINT; hIcon*: HICON
```

| Function | Description |
|---------|-------------|
| `trayAdd*(hwnd; id; hIcon; tooltip): TrayIcon` | Add icon to notification area |
| `trayRemove*(ti: TrayIcon)` | Remove icon from tray |
| `trayBalloon*(ti; title, text; icon, timeoutMs)` | Show balloon tip |

```nim
let hIcon = LoadIconW(nil, cast[LPCWSTR](IDI_APPLICATION))
let tray  = trayAdd(hwnd, 1, hIcon, "My Application")
trayBalloon(tray, "Started", "Application is running", NIIF_INFO)

of WM_TRAYICON:
  if lp == WM_RBUTTONUP:
    # show tray context menu
```

---

### Windows Registry

```nim
const
  HKLM* = cast[HKEY](0x80000002'u)  # HKEY_LOCAL_MACHINE
  HKCU* = cast[HKEY](0x80000001'u)  # HKEY_CURRENT_USER
  HKCR* = cast[HKEY](0x80000000'u)  # HKEY_CLASSES_ROOT
  HKUS* = cast[HKEY](0x80000003'u)  # HKEY_USERS
```

| Function | Description |
|---------|-------------|
| `regReadString*(root, subKey, name): string` | Read a string value |
| `regWriteString*(root, subKey, name, value): bool` | Write string (REG_SZ) |
| `regReadDword*(root, subKey, name): uint32` | Read a DWORD value |
| `regWriteDword*(root, subKey, name, value: uint32): bool` | Write DWORD |

```nim
let theme = regReadString(HKCU,
  "Software\\Microsoft\\Windows\\CurrentVersion\\Themes\\Personalize",
  "AppsUseLightTheme")

discard regWriteString(HKCU, "Software\\MyApp", "LastFile", "C:\\file.txt")
```

---

### WndProc Helper Templates

| Template | Description |
|---------|-------------|
| `LOWORD(lp: LPARAM): int16` | Low word |
| `HIWORD(lp: LPARAM): int16` | High word |
| `LOWORDU(wp: WPARAM): uint16` | Low word (unsigned) |
| `HIWORDU(wp: WPARAM): uint16` | High word (unsigned) |
| `GET_X_LPARAM(lp): int16` | X coordinate from LPARAM |
| `GET_Y_LPARAM(lp): int16` | Y coordinate from LPARAM |
| `MAKEWPARAM(lo, hi: int): WPARAM` | Build WPARAM from two words |
| `notifyCode(wp: WPARAM): int` | Notification code from WM_COMMAND / WM_NOTIFY |
| `notifyId(wp: WPARAM): int` | Control ID from WM_COMMAND |
| `notifyHwnd(lp: LPARAM): HWND` | Control HWND from WM_COMMAND |
| `scrollCode(wp: WPARAM): int` | Scroll code from WM_HSCROLL / WM_VSCROLL |
| `scrollPos(wp: WPARAM): int` | Scroll position from WM_HSCROLL / WM_VSCROLL |

```nim
of WM_COMMAND:
  let id   = notifyId(wp)
  let code = notifyCode(wp)
  if id == ID_BTN_OK and code == BN_CLICKED:
    discard msgBox(hwnd, "Button clicked", "OK")
```

---

### Utilities

| Function | Description |
|---------|-------------|
| `initCommonControls*(flags: DWORD)` | Initialize ComCtl32 — call before creating any controls |
| `getScreenSize*(): SIZE` | Screen dimensions |
| `getClientSize*(hwnd): SIZE` | Client area size |
| `getWindowSize*(hwnd): SIZE` | Window size including border |
| `getWindowPos*(hwnd): POINT` | Window position on screen |
| `moveWindow*(hwnd; x, y, w, h; repaint)` | Move and/or resize window |
| `enableWindow*(hwnd; enable: bool)` | Enable / disable window |
| `isWindowEnabled*(hwnd): bool` | Check if window is enabled |
| `invalidate*(hwnd; erase = false)` | Trigger a repaint |
| `flashWindow*(hwnd; count, intervalMs)` | Flash taskbar icon |
| `getModuleHandle*(): HINSTANCE` | HINSTANCE of the current module |
| `getLastErrorMsg*(): string` | Last WinAPI error as a human-readable string |
| `checkResult*(res: BOOL; op): bool` | Check BOOL result, show error dialog on failure |

### WndProc Template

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

## Low-Level Modules

All low-level modules contain direct imports of DLL functions. Use them when the high-level `libWin` API is not sufficient. Because Nim does not re-export transitive imports, any module whose symbols you use directly must be imported explicitly.

| Module | DLL | Exports | Contents |
|--------|-----|---------|----------|
| `winTypes` | — | — | All WinAPI types, structures, constants |
| `libWinUser` | user32.dll | ~420 | Windows, messages, controls, input, menus, icons |
| `libWinGdi` | gdi32.dll, msimg32.dll | ~285 | Drawing, fonts, bitmaps, OpenGL |
| `libWinKernel` | kernel32.dll, ntdll.dll | ~460 | Processes, threads, files, memory, synchronization |
| `libWinAdvApi` | advapi32.dll | ~250 | Registry, security, ACL, DPAPI, services, EventLog |
| `libWinComCtl` | comctl32.dll | ~455 | ListView, TreeView, TabControl, ToolBar, ImageList |
| `libWinComDlg` | comdlg32.dll | ~19 | GetOpenFileName, ChooseColor, ChooseFont, PrintDlg |
| `libWinDwm` | dwmapi.dll | ~50 | DWM composition, glass effect, window attributes |
| `libWinUxTheme` | uxtheme.dll | ~95 | Visual styles, themes, OpenThemeData |
| `libWinShell` | shell32.dll, shlwapi.dll | ~215 | ShellExecute, SHGetFolder, tray, shortcuts, drag-drop |
| `libWinMM` | winmm.dll | ~160 | Audio (waveOut/In, MIDI), PlaySound, high-res timers |
| `libWinNt` | ntdll.dll | ~330 | Native NT API (NtXxx / ZwXxx), NTSTATUS |
| `libWinSock` | ws2_32.dll | ~150 | Winsock2, TCP/IP, UDP, DNS, IPv6 |

### winTypes

Contains all base WinAPI types:

- **Scalar types:** `BOOL`, `BYTE`, `WORD`, `DWORD`, `QWORD`, `INT`, `UINT`, `LONG`, `ULONG`, `HANDLE`, `HWND`, `HDC`, `HFONT`, `HBRUSH`, `HPEN`, `HBITMAP`, `HICON`, `HCURSOR`, `HMENU`, `HKEY`, `HINSTANCE`, `WPARAM`, `LPARAM`, `LRESULT`, `LPWSTR`, `LPCWSTR`, `LPBYTE`, `SIZE_T`, etc.
- **Structures:** `RECT`, `POINT`, `SIZE`, `MSG`, `WNDCLASSEXW`, `PAINTSTRUCT`, `LOGFONTW`, `NONCLIENTMETRICSW`, `SCROLLINFO`, `NOTIFYICONDATAW`, `FLASHWINFO`, `MARGINS`, `INITCOMMONCONTROLSEX`, and hundreds more
- **Constants:** all `WM_*`, `WS_*`, `CS_*`, `SW_*`, `MB_*`, `MF_*`, `LB_*`, `CB_*`, `EM_*`, `PBM_*`, `TBM_*`, `SB_*`, `ICC_*`, `REG_*`, `CSIDL_*`, `DWMWA_*`, `NIIF_*`, etc.
- **Proc types:** `WNDPROC`, `DLGPROC`, `TIMERPROC`, `HOOKPROC`, etc.

### libWinComCtl

Full comctl32.dll wrapper covering all standard control classes:

```
SysListView32        — ListView
SysTreeView32        — TreeView
SysTabControl32      — Tab Control
ToolbarWindow32      — Toolbar
ReBarWindow32        — Rebar
msctls_statusbar32   — Status Bar
msctls_progress32    — Progress Bar
msctls_trackbar32    — Track Bar / Slider
msctls_updown32      — Up-Down
SysHeader32          — Header
tooltips_class32     — Tooltip
msctls_hotkey32      — Hot Key
SysMonthCal32        — Month Calendar
SysDateTimePick32    — Date/Time Picker
SysIPAddress32       — IP Address
SysPager             — Pager
SysLink              — Link (hyperlink label)
```

Also covers ImageList and PropertySheet APIs.

### libWinSock

```nim
# Required linker flag:
{.passL: "-lws2_32".}

import libWinSock
var wsa: WsaData
discard wsaStartup(MAKEWORD(2, 2), addr wsa)
let sock = socket(AF_INET, SOCK_STREAM, IPPROTO_TCP)
```

### libWinNt

Direct calls to the Native NT API. All functions return `NTSTATUS`.

```nim
import libWinNt
let status = NtQuerySystemInformation(SystemBasicInformation, addr info, ...)
# Use NT_SUCCESS(status) to check the result
```

> NT functions are not recommended for production code. Use the Win32 API through other modules instead. Signatures may change across Windows versions without notice.

---

## Common Patterns

### Minimal WinMain

```nim
import libWin, libWinUser, winTypes
{.link: "app.res".}

const ID_BTN = 100

proc wndProc(hwnd: HWND, msg: UINT, wp: WPARAM, lp: LPARAM): LRESULT {.stdcall.} =
  case msg
  of WM_CREATE:
    discard createButton(hwnd, "Click me", ID_BTN, 10, 10, 120, 30)
    return 0
  of WM_COMMAND:
    if notifyId(wp) == ID_BTN:
      infoBox(hwnd, "Button clicked!")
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
  let hwnd = createMainWindow("MyWnd", "My Application", hInst, 400, 300)
  centerWindow(hwnd)
  showAndUpdate(hwnd, cmdShow)
  result = INT(runMessageLoop())
```

### Handling WM_NOTIFY (ListView, TreeView)

```nim
of WM_NOTIFY:
  let hdr = cast[ptr NMHDR](lp)
  if hdr.idFrom == ID_LISTVIEW:
    case hdr.code
    of NM_CLICK:
      let nmi = cast[ptr NMITEMACTIVATE](lp)
      echo "Clicked item: ", nmi.iItem
    of LVN_GETDISPINFOW:
      discard
    else: discard
```

### DPI-Aware Resizing

```nim
# The manifest already declares PerMonitorV2.
# Handle DPI changes at runtime:
of WM_DPICHANGED:
  let rc = cast[ptr RECT](lp)
  discard SetWindowPos(hwnd, nil,
    rc.left, rc.top, rectWidth(rc[]), rectHeight(rc[]),
    SWP_NOZORDER or SWP_NOACTIVATE)
```

### Dark Title Bar + Rounded Corners (Windows 11)

```nim
of WM_CREATE:
  createControls(hwnd)
  if isDwmEnabled():
    setWindowRoundedCorners(hwnd, 2)
    setWindowBorderColor(hwnd, clAccentBlue)
    setWindowCaptionColor(hwnd, rgb(32, 32, 32))
    setWindowTextColor(hwnd, clWhite)
    enableDarkMode(hwnd, true)
  applyExplorerTheme(gHwndList)
  applyExplorerTheme(gHwndCombo)
```

---

## Building

```bat
rem Release GUI application
nim c -d:release --app:gui WinProgram.nim

rem Debug build
nim c --app:gui WinProgram.nim

rem Compile manifest resource (MinGW)
windres app.rc -O coff -o app.res
```

---

## Compatibility

| Component | Minimum version |
|-----------|----------------|
| Windows | Windows 10 (build 10240) |
| Rounded corners / Caption color | Windows 11 (build 22000) |
| Dark mode frame (`enableDarkMode`) | Windows 10 (build 18985) |
| Nim | 2.x |
| C compiler | MinGW-w64 / GCC |
