# 📚 libWinAPI — полная обёртка Windows API для Nim

Высокоуровневые функции и низкоуровневая обёртка Windows API для Windows 10/11, разработанная на Nim. Библиотека предоставляет идиоматичный интерфейс, автоматическую работу с Unicode, удобные шаблоны для типичных задач и полное покрытие основных подсистем ОС.

---

## 🏗 Архитектура и соглашения

| Принцип | Описание |
|:---|:---|
| **Стиль вызовов** | `functionName(arg1, arg2)` — точечная нотация используется **только** для полей структур |
| **Кодировка** | Везде используются **W-версии** (Unicode) API |
| **Видимость** | Все публичные символы помечены звёздочкой `*` |
| **Модульность** | Чёткое разделение на низкоуровневые обёртки (`libWin*`) и типы/константы (`winTypes`) |
| **Эргономика** | Встроенные шаблоны, RAII-хелперы, авто-конвертация строк (`W("Текст")`, `toWide()`, `wideToStr()`) |

---

## 📦 Карта модулей (справочник)

Библиотека разделена на логические модули. Импортируйте только то, что нужно вашему проекту.

| Модуль | Назначение | Ключевые возможности |
|:---|:---|:---|
| `winTypes` | Базовые типы, структуры, константы | `HWND`, `DWORD`, `RECT`, `MSG`, `GUID`, конвертеры строк, макросы `LOWORD/HIWORD/RGB` |
| `libWin` | **Главный модуль** | Высокоуровневые хелперы GUI, циклы сообщений, DWM, трей, реестр, диалоги, таймеры, GDI-хелперы |
| `libWinKernel` | `kernel32.dll` / `ntdll.dll` | Процессы, потоки, виртуальная память, файлы, синхронизация, DLL, консоль, исключения |
| `libWinUser` | `user32.dll` | Окна, сообщения, меню, ввод (мышь/клавиатура/тач), DPI, мониторы, хуки, акселераторы, буфер обмена |
| `libWinGdi` | `gdi32.dll` / `msimg32.dll` | Контексты рисования, перья/кисти, шрифты, битмапы, регионы, трансформации, OpenGL-инициализация |
| `libWinAdvApi` | `advapi32.dll` | Реестр, SID/ACL/SD, токены доступа, привилегии, DPAPI, CryptoAPI, службы (SCM), EventLog, LSA |
| `libWinShell` | `shell32.dll` / `shlwapi.dll` | `ShellExecute`, специальные папки, иконки, Drag&Drop, RecycleBin, файловые операции, URL-обработка |
| `libWinComCtl` | `comctl32.dll` | ListView, TreeView, TabControl, Toolbar, Header, ImageList, StatusBar, ProgressBar, ToolTips, Subclassing |
| `libWinComDlg` | `comdlg32.dll` | Открытие/сохранение файлов, выбор цвета/шрифта, печать, диалоги поиска/замены |
| `libWinDwm` | `dwmapi.dll` | Blur Behind, скруглённые углы, цвета рамки/заголовка, тёмный режим, Mica/Acrylic, миниатюры, тайминг кадров |
| `libWinUxTheme` | `uxtheme.dll` | Визуальные стили, отрисовка тем, буферизованная отрисовка (Buffered Paint), кастомизация элементов |
| `libWinMM` | `winmm.dll` | Wave (аудио), MIDI, Mixer (микшер), Joystick, мультимедийные таймеры, MCI |
| `libWinSock` | `ws2_32.dll` / `mswsock.dll` | TCP/UDP, DNS, Overlapped I/O, RIO, `select()`/`WSAPoll()`, TCP_INFO, шаблоны `withWsa`/`withSocket` |
| `libWinNt` | `ntdll.dll` | Нативные NT-функции (`Nt*`/`Zw*`), PEB/TEB, WNF, отладка, транзакции (KTM), низкоуровневая память |

---

## 🚀 Быстрый старт

### 1. Минимальное оконное приложение
```nim
import libWin

# Оконная процедура
proc wndProc(hwnd: HWND, msg: UINT, wp: WPARAM, lp: LPARAM): LRESULT {.stdcall.} =
  case msg
  of WM_DESTROY: postQuit()
  else: discard defWindowProc(hwnd, msg, wp, lp)

proc main() =
  # Регистрация класса и создание окна
  let hInst = getModuleHandle()
  discard registerWindowClass("NimApp", wndProc, hInst)
  
  let hwnd = createWindow("NimApp", "Привет, WinAPI!", hInst, 800, 600)
  centerWindow(hwnd)
  showAndUpdate(hwnd, SW_SHOW)
  
  # Цикл сообщений
  discard runMessageLoop()

when isMainModule: main()
```

### 2. Отрисовка с автоматическим `BeginPaint`/`EndPaint`
```nim
import libWin

proc paintHandler(hwnd: HWND; msg: UINT; wp: WPARAM; lp: LPARAM): LRESULT {.stdcall.} =
  case msg
  of WM_PAINT:
    withPaint(hwnd, ctx): # Автоматический defer endPaint(ctx)
      let rc = getClientRect(hwnd)
      drawText(ctx.hdc, "Отрисовка через GDI", rc, DT_CENTER or DT_VCENTER or DT_SINGLELINE)
      drawRect(ctx.hdc, rc, clAccentBlue, 2)
    return 0
  of WM_DESTROY: postQuit()
  else: discard defWindowProc(hwnd, msg, wp, lp)
```

### 3. Работа с сокетами (RAII-шаблоны)
```nim
import libWinSock

proc tcpServer() =
  withWsa(): # Автоматический WSAStartup / WSACleanup
    let srv = listenOn(8080)
    if srv == INVALID_SOCKET: raise newException(OSError, "Cannot listen")
    
    echo "Ожидание подключений..."
    var client: SOCKET
    withSocket(client, AF_INET, SOCK_STREAM, 0):
      let addrlen: cint = sizeof(SOCKADDR_IN)
      discard accept(srv, cast[ptr SOCKADDR](addr client.sin_addr), addr addrlen)
      echo "Клиент подключён!"
      # ... обработка ...
```

---

## 🔧 Сборка и линковка

Библиотека автоматически подтягивает зависимости через прагмы `{.dynlib.}`, но для статической линковки или явного указания библиотек используйте:

```bash
# Графическое приложение (без консоли)
nim c --app:gui --passL:"-lkernel32 -luser32 -lgdi32 -lcomctl32 -lcomdlg32 -lshell32 -ladvapi32 -ldwmapi -lwinmm -lws2_32 -lntdll" main.nim

# Консольное приложение
nim c --app:console main.nim
```

> ✅ Рекомендуется использовать **Nim 2.x** и компиляцию под `amd64-windows`.

---

## 💡 Особенности использования

### 📝 Работа со строками
Все API ожидают `LPCWSTR`. Библиотека предоставляет удобные конвертеры:
```nim
# Макрос для литералов (генерирует временный буфер)
CreateWindowExW(0, W("BUTTON"), W("OK"), ...)

# Динамические строки
var w = toWide("Текст на русском")
let s = wideToStr(w)
```

### 🎨 Высокоуровневые хелперы (`libWin`)
| Функция | Описание |
|:---|:---|
| `createMainWindow(...)` | Быстрое создание главного окна с дефолтными стилями |
| `runMessageLoop(accel)` | Стандартный цикл сообщений с поддержкой акселераторов |
| `centerWindow(hwnd)` | Центрирование окна относительно экрана |
| `msgBox(parent, text, title, buttons, icon)` | Показ диалога сообщения |
| `trayAdd / trayBalloon` | Работа с системным треем |
| `dwmEnableBlur / dwmSetWindowCornerPreference` | Современные эффекты Windows 11 |
| `regReadString / regWriteDword` | Упрощённая работа с реестром |

### 🛡 Безопасность и низкоуровневые операции (`libWinAdvApi` + `libWinNt`)
```nim
# Проверка прав администратора
if isElevated(): echo "Запущено от имени администратора"

# Чтение реестра с автоматическим закрытием хендла
withRegistryKey(HKCU, W(r"Software\MyApp"), KEY_READ):
  echo regReadString(hKey, W("ConfigPath"), "default")

# Нативный NT-вызов (использовать с осторожностью)
var pi: PROCESS_INFORMATION
var si: STARTUPINFOW; si.cb = DWORD(sizeof(si))
let ok = CreateProcessW(nil, W("notepad.exe"), nil, nil, FALSE, 0, nil, nil, addr si, addr pi)
```

---

## 📖 Структура проекта (рекомендуемая)
```
your_project/
├── libwin/          # Скачанные .nim файлы обёртки
├── src/
│   └── main.nim     # Ваш код (import libWin или конкретные модули)
└── nim.cfg          # Опции компилятора (опционально)
```

---

## ⚠️ Примечания
1. **Точка входа**: Используйте `when isMainModule: main()` или `proc main() =` с флагом `--main:main`.
2. **Конвертеры**: Модуль `winTypes` экспортирует автоматические конвертеры `WideCString` ↔ `LPCWSTR`. Не передавайте сырые `string` в WinAPI-функции.
3. **NT API**: Функции из `libWinNt.nim` возвращают `NTSTATUS`. Проверяйте успех через `NT_SUCCESS(status)`.
4. **Потокобезопасность**: WinAPI не гарантирует потокобезопасность хендлов. Используйте `CRITICAL_SECTION`, `SRWLOCK` или `Mutex` из `libWinKernel`.

---

## 📄 Лицензия
Распространяется по лицензии **MIT**. Используйте в коммерческих и открытых проектах без ограничений.

---
*Справочник сгенерирован на основе исходного кода `libWinAPI`. Для детального описания констант и структур обращайтесь к комментариям в `winTypes.nim` и официальным документам Microsoft Learn.*