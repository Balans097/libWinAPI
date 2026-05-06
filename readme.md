# 📚 libWinAPI — Complete Windows API Wrapper for Nim

High-level utilities and low-level wrappers for the Windows 10/11 API, built in Nim. The library provides an idiomatic interface, automatic Unicode handling, convenient templates for common tasks, and comprehensive coverage of the OS's core subsystems.

> 💡 **Architecture is designed with future cross-platform support in mind** (Windows + Fedora Linux / GNOME / GTK 4).

---

## 🏗 Architecture & Conventions

| Principle | Description |
|:---|:---|
| **Call Style** | `functionName(arg1, arg2)` — Dot notation is used **only** for struct fields |
| **Encoding** | All APIs use **W-versions** (Unicode) |
| **Visibility** | All public symbols are marked with an asterisk `*` |
| **Modularity** | Clear separation between low-level wrappers (`libWin*`) and types/constants (`winTypes`) |
| **Ergonomics** | Built-in templates, RAII helpers, automatic string conversion (`W("Text")`, `toWide()`, `wideToStr()`) |

---

## 📦 Module Map (Reference)

The library is split into logical modules. Import only what your project needs.

| Module | Purpose | Key Features |
|:---|:---|:---|
| `winTypes` | Base types, structs, constants | `HWND`, `DWORD`, `RECT`, `MSG`, `GUID`, string converters, `LOWORD/HIWORD/RGB` macros |
| `libWin` | **Main module** | High-level GUI helpers, message loops, DWM, tray, registry, dialogs, timers, GDI helpers |
| `libWinKernel` | `kernel32.dll` / `ntdll.dll` | Processes, threads, virtual memory, files, synchronization, DLLs, console, exceptions |
| `libWinUser` | `user32.dll` | Windows, messages, menus, input (mouse/keyboard/touch), DPI, monitors, hooks, accelerators, clipboard |
| `libWinGdi` | `gdi32.dll` / `msimg32.dll` | Drawing contexts, pens/brushes, fonts, bitmaps, regions, transformations, OpenGL init |
| `libWinAdvApi` | `advapi32.dll` | Registry, SID/ACL/SD, access tokens, privileges, DPAPI, CryptoAPI, Services (SCM), EventLog, LSA |
| `libWinShell` | `shell32.dll` / `shlwapi.dll` | `ShellExecute`, special folders, icons, Drag&Drop, RecycleBin, file operations, URL handling |
| `libWinComCtl` | `comctl32.dll` | ListView, TreeView, TabControl, Toolbar, Header, ImageList, StatusBar, ProgressBar, ToolTips, Subclassing |
| `libWinComDlg` | `comdlg32.dll` | File open/save, color/font pickers, printing, find/replace dialogs |
| `libWinDwm` | `dwmapi.dll` | Blur Behind, rounded corners, frame/title colors, dark mode, Mica/Acrylic, thumbnails, frame timing |
| `libWinUxTheme` | `uxtheme.dll` | Visual styles, theme drawing, Buffered Paint, control customization |
| `libWinMM` | `winmm.dll` | Wave (audio), MIDI, Mixer, Joystick, multimedia timers, MCI |
| `libWinSock` | `ws2_32.dll` / `mswsock.dll` | TCP/UDP, DNS, Overlapped I/O, RIO, `select()`/`WSAPoll()`, TCP_INFO, `withWsa`/`withSocket` templates |
| `libWinNt` | `ntdll.dll` | Native NT functions (`Nt*`/`Zw*`), PEB/TEB, WNF, debugging, transactions (KTM), low-level memory |

---

## 🚀 Quick Start

### 1. Minimal Window Application
```nim
import libWin

# Window procedure
proc wndProc(hwnd: HWND, msg: UINT, wp: WPARAM, lp: LPARAM): LRESULT {.stdcall.} =
  case msg
  of WM_DESTROY: postQuit()
  else: discard defWindowProc(hwnd, msg, wp, lp)

proc main() =
  # Register window class and create window
  let hInst = getModuleHandle()
  discard registerWindowClass("NimApp", wndProc, hInst)
  
  let hwnd = createWindow("NimApp", "Hello, WinAPI!", hInst, 800, 600)
  centerWindow(hwnd)
  showAndUpdate(hwnd, SW_SHOW)
  
  # Message loop
  discard runMessageLoop()

when isMainModule: main()
```

### 2. Drawing with automatic `BeginPaint`/`EndPaint`
```nim
import libWin

proc paintHandler(hwnd: HWND; msg: UINT; wp: WPARAM; lp: LPARAM): LRESULT {.stdcall.} =
  case msg
  of WM_PAINT:
    withPaint(hwnd, ctx): # Automatically defers endPaint(ctx)
      let rc = getClientRect(hwnd)
      drawText(ctx.hdc, "Drawing via GDI", rc, DT_CENTER or DT_VCENTER or DT_SINGLELINE)
      drawRect(ctx.hdc, rc, clAccentBlue, 2)
    return 0
  of WM_DESTROY: postQuit()
  else: discard defWindowProc(hwnd, msg, wp, lp)
```

### 3. Working with Sockets (RAII Templates)
```nim
import libWinSock

proc tcpServer() =
  withWsa(): # Automatically calls WSAStartup / WSACleanup
    let srv = listenOn(8080)
    if srv == INVALID_SOCKET: raise newException(OSError, "Cannot listen")
    
    echo "Waiting for connections..."
    var client: SOCKET
    withSocket(client, AF_INET, SOCK_STREAM, 0):
      let addrlen: cint = sizeof(SOCKADDR_IN)
      discard accept(srv, cast[ptr SOCKADDR](addr client.sin_addr), addr addrlen)
      echo "Client connected!"
      # ... handle connection ...
```

---

## 🔧 Build & Linking

The library automatically links dependencies via `{.dynlib.}` pragmas, but for static linking or explicit library flags, use:

```bash
# GUI application (no console)
nim c --app:gui --passL:"-lkernel32 -luser32 -lgdi32 -lcomctl32 -lcomdlg32 -lshell32 -ladvapi32 -ldwmapi -lwinmm -lws2_32 -lntdll" main.nim

# Console application
nim c --app:console main.nim
```

> ✅ It is recommended to use **Nim 2.x** and compile for `amd64-windows`.

---

## 💡 Usage Tips

### 📝 Working with Strings
All APIs expect `LPCWSTR`. The library provides convenient converters:
```nim
# Macro for literals (generates a temporary buffer)
CreateWindowExW(0, W("BUTTON"), W("OK"), ...)

# Dynamic strings
var w = toWide("Russian text here")
let s = wideToStr(w)
```

### 🎨 High-Level Helpers (`libWin`)
| Function | Description |
|:---|:---|
| `createMainWindow(...)` | Quick creation of a main window with default styles |
| `runMessageLoop(accel)` | Standard message loop with accelerator support |
| `centerWindow(hwnd)` | Centers the window on the screen |
| `msgBox(parent, text, title, buttons, icon)` | Shows a message dialog |
| `trayAdd / trayBalloon` | System tray operations |
| `dwmEnableBlur / dwmSetWindowCornerPreference` | Modern Windows 11 effects |
| `regReadString / regWriteDword` | Simplified registry operations |

### 🛡 Security & Low-Level Operations (`libWinAdvApi` + `libWinNt`)
```nim
# Check admin privileges
if isElevated(): echo "Running as administrator"

# Read registry with automatic handle closure
withRegistryKey(HKCU, W(r"Software\MyApp"), KEY_READ):
  echo regReadString(hKey, W("ConfigPath"), "default")

# Native NT call (use with caution)
var pi: PROCESS_INFORMATION
var si: STARTUPINFOW; si.cb = DWORD(sizeof(si))
let ok = CreateProcessW(nil, W("notepad.exe"), nil, nil, FALSE, 0, nil, nil, addr si, addr pi)
```

---

## 📖 Project Structure (Recommended)
```
your_project/
├── libwin/          # Downloaded .nim wrapper files
├── src/
│   └── main.nim     # Your code (import libWin or specific modules)
└── nim.cfg          # Compiler options (optional)
```

---

## ⚠️ Notes
1. **Entry point**: Use `when isMainModule: main()` or `proc main() =` with the `--main:main` flag.
2. **Converters**: The `winTypes` module exports automatic `WideCString` ↔ `LPCWSTR` converters. Do not pass raw `string` to WinAPI functions.
3. **NT API**: Functions in `libWinNt.nim` return `NTSTATUS`. Check success via `NT_SUCCESS(status)`.
4. **Thread Safety**: WinAPI does not guarantee handle thread-safety. Use `CRITICAL_SECTION`, `SRWLOCK`, or `Mutex` from `libWinKernel`.

---

## 📄 License
Distributed under the **MIT** license. Free to use in commercial and open-source projects without restrictions.

---
*This reference was generated based on the `libWinAPI` source code. For detailed descriptions of constants and structs, refer to the comments in `winTypes.nim` and the official Microsoft Learn documentation.*