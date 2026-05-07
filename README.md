# libWinAPI — Windows API Wrapper for Nim

A complete, type-safe Windows API wrapper for Nim, optimized for **Windows 10/11**. Combines high-level helpers (`libWin`) with direct, low-level DLL wrappers for maximum flexibility.

## ✨ Features

- 🔤 **Automatic UTF-8 ↔ UTF-16 conversion** – Use Nim strings seamlessly; all APIs use `W`-versions.
- 🎨 **Modern UI by default** – Windows 10/11 visual styles, DWM dark mode, rounded corners, custom caption/border colors.
- 🛠️ **High-level API** – Window management, controls, menus, common dialogs, GDI drawing, clipboard, registry, timers, system tray.
- ⚡ **Low-level access** – Direct wrappers for `user32`, `gdi32`, `kernel32`, `comctl32`, `dwmapi`, `uxtheme`, `shell32`, `ws2_32`, `ntdll`, and more.
- 🧹 **Clean calling style** – `functionName(arg1, arg2)` (no dot notation). All public symbols are exported.

## How it looks on Fedora Linux

![How it looks on Windows 11](./screenshots/Screen_1.png)

## 🚀 Quick Start

```nim
import libWin, libWinUser, winTypes

proc wndProc(hwnd: HWND, msg: UINT, wp: WPARAM, lp: LPARAM): LRESULT {.stdcall.} =
  case msg
  of WM_DESTROY: postQuit()
  else: return defWindowProc(hwnd, msg, wp, lp)
  return 0

proc WinMain(hInst: HINSTANCE, _: HINSTANCE, _: LPWSTR, cmdShow: INT): INT {.stdcall, exportc.} =
  initCommonControls()
  var cls = WindowClassConfig(name: "MyClass", wndProc: wndProc, hInstance: hInst)
  discard registerWindowClass(cls)

  let hwnd = createMainWindow("MyClass", "Nim App", hInst, 600, 400)
  centerWindow(hwnd)
  showAndUpdate(hwnd, cmdShow)
  return INT(runMessageLoop())
```

> ⚠️ **Manifest Required**: Embed `app.res` via `{.link: "app.res".}` to activate ComCtl32 v6 and DPI awareness. Without it, controls fall back to legacy Win95 styling.

## 📦 Architecture

```
libWin.nim          ← High-level API (GUI, utilities, templates)
├── winTypes.nim    ← Base types, structures, constants
├── libWinUser.nim  ← user32.dll (windows, messages, controls)
├── libWinGdi.nim   ← gdi32.dll (drawing, fonts, bitmaps)
├── libWinKernel.nim← kernel32.dll / ntdll.dll (processes, files, memory)
├── libWinDwm.nim   ← dwmapi.dll (glass, dark mode, Win11 attributes)
└── ...             ← Direct wrappers for all major system DLLs
```

## 🔨 Building

```bash
# 1. Compile manifest resource (MinGW)
windres app.rc -O coff -o app.res

# 2. Build GUI application
nim c -d:release --app:gui main.nim
```

## ⚙️ Compatibility

| Component    | Requirement                                            |
| ------------ | ------------------------------------------------------ |
| **OS**       | Windows 10+ (Win11 for rounded corners/caption colors) |
| **Nim**      | 2.x                                                    |
| **Compiler** | MinGW-w64 / GCC                                        |

> 💡 **Note**: `libWinNt` provides direct NT API access (`NtXxx`/`ZwXxx`). Use with caution, as signatures may change across Windows versions. Prefer standard Win32 wrappers for production.

## 📖 Documentation

See the full repository for detailed API references, DWM theming examples, control helpers, `WM_NOTIFY` patterns, and DPI-aware resizing guides.

```

This version is optimized for GitHub: it's scannable, highlights key features upfront, includes a minimal working example, and preserves all critical build/compatibility info while removing redundant tables. Let me know if you'd like it tailored further (e.g., badges, CI/CD section, or specific license header).