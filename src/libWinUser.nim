## libWinUser.nim
## Полная обёртка user32.dll для Windows 10 / Windows 11
## Часть проекта WinAPI wrapper на Nim
## Стиль вызовов: functionName(arg1, arg2) — без точечной нотации
## Все константы, типы и структуры — в winTypes.nim

import winTypes

{.pragma: winapi, stdcall, dynlib: "user32", importc.}


# ============================================================
# Регистрация классов окон
# ============================================================

proc RegisterClassExW*(lpWndClassEx: ptr WNDCLASSEXW): ATOM
  {.winapi, importc: "RegisterClassExW".}

proc RegisterClassW*(lpWndClass: ptr WNDCLASSW): ATOM
  {.winapi, importc: "RegisterClassW".}

proc UnregisterClassW*(lpClassName: LPCWSTR, hInstance: HINSTANCE): BOOL
  {.winapi, importc: "UnregisterClassW".}

proc GetClassInfoExW*(hInstance: HINSTANCE, lpszClass: LPCWSTR,
  lpwcx: ptr WNDCLASSEXW): BOOL
  {.winapi, importc: "GetClassInfoExW".}

proc GetClassInfoW*(hInstance: HINSTANCE, lpClassName: LPCWSTR,
  lpWndClass: ptr WNDCLASSW): BOOL
  {.winapi, importc: "GetClassInfoW".}


# ============================================================
# Создание и уничтожение окон
# ============================================================

proc CreateWindowExW*(dwExStyle: DWORD, lpClassName: LPCWSTR,
  lpWindowName: LPCWSTR, dwStyle: DWORD, X, Y, nWidth, nHeight: INT,
  hWndParent: HWND, hMenu: HMENU, hInstance: HINSTANCE,
  lpParam: LPVOID): HWND
  {.winapi, importc: "CreateWindowExW".}

proc DestroyWindow*(hWnd: HWND): BOOL
  {.winapi, importc: "DestroyWindow".}

proc CloseWindow*(hWnd: HWND): BOOL
  {.winapi, importc: "CloseWindow".}

proc OpenIcon*(hWnd: HWND): BOOL
  {.winapi, importc: "OpenIcon".}


# ============================================================
# Отображение и обновление окон
# ============================================================

proc ShowWindow*(hWnd: HWND, nCmdShow: INT): BOOL
  {.winapi, importc: "ShowWindow".}

proc ShowWindowAsync*(hWnd: HWND, nCmdShow: INT): BOOL
  {.winapi, importc: "ShowWindowAsync".}

proc UpdateWindow*(hWnd: HWND): BOOL
  {.winapi, importc: "UpdateWindow".}

proc InvalidateRect*(hWnd: HWND, lpRect: ptr RECT, bErase: BOOL): BOOL
  {.winapi, importc: "InvalidateRect".}

proc InvalidateRgn*(hWnd: HWND, hRgn: HRGN, bErase: BOOL): BOOL
  {.winapi, importc: "InvalidateRgn".}

proc ValidateRect*(hWnd: HWND, lpRect: ptr RECT): BOOL
  {.winapi, importc: "ValidateRect".}

proc ValidateRgn*(hWnd: HWND, hRgn: HRGN): BOOL
  {.winapi, importc: "ValidateRgn".}

proc RedrawWindow*(hWnd: HWND, lprcUpdate: ptr RECT, hrgnUpdate: HRGN,
  flags: UINT): BOOL
  {.winapi, importc: "RedrawWindow".}

proc LockWindowUpdate*(hWndLock: HWND): BOOL
  {.winapi, importc: "LockWindowUpdate".}


# ============================================================
# Цикл сообщений
# ============================================================

proc GetMessageW*(lpMsg: ptr MSG, hWnd: HWND,
  wMsgFilterMin, wMsgFilterMax: UINT): BOOL
  {.winapi, importc: "GetMessageW".}

proc PeekMessageW*(lpMsg: ptr MSG, hWnd: HWND,
  wMsgFilterMin, wMsgFilterMax: UINT, wRemoveMsg: UINT): BOOL
  {.winapi, importc: "PeekMessageW".}

proc TranslateMessage*(lpMsg: ptr MSG): BOOL
  {.winapi, importc: "TranslateMessage".}

proc DispatchMessageW*(lpMsg: ptr MSG): LRESULT
  {.winapi, importc: "DispatchMessageW".}

proc PostMessageW*(hWnd: HWND, Msg: UINT, wParam: WPARAM,
  lParam: LPARAM): BOOL
  {.winapi, importc: "PostMessageW".}

proc SendMessageW*(hWnd: HWND, Msg: UINT, wParam: WPARAM,
  lParam: LPARAM): LRESULT
  {.winapi, importc: "SendMessageW".}

proc SendMessageTimeoutW*(hWnd: HWND, Msg: UINT, wParam: WPARAM,
  lParam: LPARAM, fuFlags: UINT, uTimeout: UINT,
  lpdwResult: ptr DWORD_PTR): LRESULT
  {.winapi, importc: "SendMessageTimeoutW".}

proc SendNotifyMessageW*(hWnd: HWND, Msg: UINT, wParam: WPARAM,
  lParam: LPARAM): BOOL
  {.winapi, importc: "SendNotifyMessageW".}

proc PostThreadMessageW*(idThread: DWORD, Msg: UINT, wParam: WPARAM,
  lParam: LPARAM): BOOL
  {.winapi, importc: "PostThreadMessageW".}

proc PostQuitMessage*(nExitCode: INT)
  {.winapi, importc: "PostQuitMessage".}

proc WaitMessage*(): BOOL
  {.winapi, importc: "WaitMessage".}

proc InSendMessage*(): BOOL
  {.winapi, importc: "InSendMessage".}

proc InSendMessageEx*(lpReserved: LPVOID): DWORD
  {.winapi, importc: "InSendMessageEx".}

proc ReplyMessage*(lResult: LRESULT): BOOL
  {.winapi, importc: "ReplyMessage".}

proc GetMessageTime*(): LONG
  {.winapi, importc: "GetMessageTime".}

proc GetMessagePos*(): DWORD
  {.winapi, importc: "GetMessagePos".}

proc GetMessageExtraInfo*(): LPARAM
  {.winapi, importc: "GetMessageExtraInfo".}

proc SetMessageExtraInfo*(lParam: LPARAM): LPARAM
  {.winapi, importc: "SetMessageExtraInfo".}


# ============================================================
# Оконные процедуры
# ============================================================

proc DefWindowProcW*(hWnd: HWND, Msg: UINT, wParam: WPARAM,
  lParam: LPARAM): LRESULT
  {.winapi, importc: "DefWindowProcW".}

proc CallWindowProcW*(lpPrevWndFunc: WNDPROC, hWnd: HWND, Msg: UINT,
  wParam: WPARAM, lParam: LPARAM): LRESULT
  {.winapi, importc: "CallWindowProcW".}

proc DefDlgProcW*(hDlg: HWND, Msg: UINT, wParam: WPARAM,
  lParam: LPARAM): LRESULT
  {.winapi, importc: "DefDlgProcW".}

proc DefFrameProcW*(hWnd, hWndMDIClient: HWND, uMsg: UINT, wParam: WPARAM,
  lParam: LPARAM): LRESULT
  {.winapi, importc: "DefFrameProcW".}

proc DefMDIChildProcW*(hWnd: HWND, uMsg: UINT, wParam: WPARAM,
  lParam: LPARAM): LRESULT
  {.winapi, importc: "DefMDIChildProcW".}


# ============================================================
# Диалоговые окна (сообщения)
# ============================================================

proc MessageBoxW*(hWnd: HWND, lpText, lpCaption: LPCWSTR, uType: UINT): INT
  {.winapi, importc: "MessageBoxW".}

proc MessageBoxExW*(hWnd: HWND, lpText, lpCaption: LPCWSTR, uType: UINT,
  wLanguageId: WORD): INT
  {.winapi, importc: "MessageBoxExW".}

proc MessageBoxIndirectW*(lpMsgBoxParams: pointer): INT
  {.winapi, importc: "MessageBoxIndirectW".}


# ============================================================
# Поиск и перечисление окон
# ============================================================

proc FindWindowW*(lpClassName, lpWindowName: LPCWSTR): HWND
  {.winapi, importc: "FindWindowW".}

proc FindWindowExW*(hwndParent, hwndChildAfter: HWND, lpszClass,
  lpszWindow: LPCWSTR): HWND
  {.winapi, importc: "FindWindowExW".}

proc EnumWindows*(lpEnumFunc: WNDENUMPROC, lParam: LPARAM): BOOL
  {.winapi, importc: "EnumWindows".}

proc EnumChildWindows*(hWndParent: HWND, lpEnumFunc: WNDENUMPROC,
  lParam: LPARAM): BOOL
  {.winapi, importc: "EnumChildWindows".}

proc EnumThreadWindows*(dwThreadId: DWORD, lpfn: WNDENUMPROC,
  lParam: LPARAM): BOOL
  {.winapi, importc: "EnumThreadWindows".}

proc EnumDesktopWindows*(hDesktop: HDESK, lpfn: WNDENUMPROC,
  lParam: LPARAM): BOOL
  {.winapi, importc: "EnumDesktopWindows".}


# ============================================================
# Проверка состояния окна
# ============================================================

proc IsWindow*(hWnd: HWND): BOOL
  {.winapi, importc: "IsWindow".}

proc IsWindowVisible*(hWnd: HWND): BOOL
  {.winapi, importc: "IsWindowVisible".}

proc IsWindowEnabled*(hWnd: HWND): BOOL
  {.winapi, importc: "IsWindowEnabled".}

proc IsWindowUnicode*(hWnd: HWND): BOOL
  {.winapi, importc: "IsWindowUnicode".}

proc IsZoomed*(hWnd: HWND): BOOL
  {.winapi, importc: "IsZoomed".}

proc IsIconic*(hWnd: HWND): BOOL
  {.winapi, importc: "IsIconic".}

proc IsChild*(hWndParent, hWnd: HWND): BOOL
  {.winapi, importc: "IsChild".}

proc IsHungAppWindow*(hwnd: HWND): BOOL
  {.winapi, importc: "IsHungAppWindow".}

proc EnableWindow*(hWnd: HWND, bEnable: BOOL): BOOL
  {.winapi, importc: "EnableWindow".}


# ============================================================
# Позиционирование и размеры окон
# ============================================================

proc MoveWindow*(hWnd: HWND, X, Y, nWidth, nHeight: INT,
  bRepaint: BOOL): BOOL
  {.winapi, importc: "MoveWindow".}

proc SetWindowPos*(hWnd: HWND, hWndInsertAfter: HWND, X, Y, cx, cy: INT,
  uFlags: UINT): BOOL
  {.winapi, importc: "SetWindowPos".}

proc GetWindowRect*(hWnd: HWND, lpRect: ptr RECT): BOOL
  {.winapi, importc: "GetWindowRect".}

proc GetClientRect*(hWnd: HWND, lpRect: ptr RECT): BOOL
  {.winapi, importc: "GetClientRect".}

proc AdjustWindowRect*(lpRect: ptr RECT, dwStyle: DWORD, bMenu: BOOL): BOOL
  {.winapi, importc: "AdjustWindowRect".}

proc AdjustWindowRectEx*(lpRect: ptr RECT, dwStyle: DWORD, bMenu: BOOL,
  dwExStyle: DWORD): BOOL
  {.winapi, importc: "AdjustWindowRectEx".}

proc AdjustWindowRectExForDpi*(lpRect: ptr RECT, dwStyle: DWORD, bMenu: BOOL,
  dwExStyle: DWORD, dpi: UINT): BOOL
  {.winapi, importc: "AdjustWindowRectExForDpi".}

proc ScreenToClient*(hWnd: HWND, lpPoint: ptr POINT): BOOL
  {.winapi, importc: "ScreenToClient".}

proc ClientToScreen*(hWnd: HWND, lpPoint: ptr POINT): BOOL
  {.winapi, importc: "ClientToScreen".}

proc MapWindowPoints*(hWndFrom, hWndTo: HWND, lpPoints: ptr POINT,
  cPoints: UINT): INT
  {.winapi, importc: "MapWindowPoints".}

proc GetWindowPlacement*(hWnd: HWND, lpwndpl: ptr WINDOWPLACEMENT): BOOL
  {.winapi, importc: "GetWindowPlacement".}

proc SetWindowPlacement*(hWnd: HWND, lpwndpl: ptr WINDOWPLACEMENT): BOOL
  {.winapi, importc: "SetWindowPlacement".}

proc GetWindowInfo*(hWnd: HWND, pwi: ptr WINDOWINFO): BOOL
  {.winapi, importc: "GetWindowInfo".}

proc GetTitleBarInfo*(hWnd: HWND, pti: ptr TITLEBARINFO): BOOL
  {.winapi, importc: "GetTitleBarInfo".}

proc BeginDeferWindowPos*(nNumWindows: INT): HANDLE
  {.winapi, importc: "BeginDeferWindowPos".}

proc DeferWindowPos*(hWinPosInfo: HANDLE, hWnd: HWND,
  hWndInsertAfter: HWND, x, y, cx, cy: INT, uFlags: UINT): HANDLE
  {.winapi, importc: "DeferWindowPos".}

proc EndDeferWindowPos*(hWinPosInfo: HANDLE): BOOL
  {.winapi, importc: "EndDeferWindowPos".}

proc SetWindowRgn*(hWnd: HWND, hRgn: HRGN, bRedraw: BOOL): INT
  {.winapi, importc: "SetWindowRgn".}

proc GetWindowRgn*(hWnd: HWND, hRgn: HRGN): INT
  {.winapi, importc: "GetWindowRgn".}

proc GetWindowRgnBox*(hWnd: HWND, lprc: ptr RECT): INT
  {.winapi, importc: "GetWindowRgnBox".}

proc CopyRect*(lprcDst, lprcSrc: ptr RECT): BOOL
  {.winapi, importc: "CopyRect".}

proc SetRect*(lprc: ptr RECT, xLeft, yTop, xRight, yBottom: INT): BOOL
  {.winapi, importc: "SetRect".}

proc SetRectEmpty*(lprc: ptr RECT): BOOL
  {.winapi, importc: "SetRectEmpty".}

proc IsRectEmpty*(lprc: ptr RECT): BOOL
  {.winapi, importc: "IsRectEmpty".}

proc EqualRect*(lprc1, lprc2: ptr RECT): BOOL
  {.winapi, importc: "EqualRect".}

proc IntersectRect*(lprcDst, lprcSrc1, lprcSrc2: ptr RECT): BOOL
  {.winapi, importc: "IntersectRect".}

proc UnionRect*(lprcDst, lprcSrc1, lprcSrc2: ptr RECT): BOOL
  {.winapi, importc: "UnionRect".}

proc SubtractRect*(lprcDst, lprcSrc1, lprcSrc2: ptr RECT): BOOL
  {.winapi, importc: "SubtractRect".}

proc InflateRect*(lprc: ptr RECT, dx, dy: INT): BOOL
  {.winapi, importc: "InflateRect".}

proc OffsetRect*(lprc: ptr RECT, dx, dy: INT): BOOL
  {.winapi, importc: "OffsetRect".}

proc PtInRect*(lprc: ptr RECT, pt: POINT): BOOL
  {.winapi, importc: "PtInRect".}


# ============================================================
# Текст и свойства окна
# ============================================================

proc GetWindowTextW*(hWnd: HWND, lpString: LPWSTR, nMaxCount: INT): INT
  {.winapi, importc: "GetWindowTextW".}

proc GetWindowTextLengthW*(hWnd: HWND): INT
  {.winapi, importc: "GetWindowTextLengthW".}

proc SetWindowTextW*(hWnd: HWND, lpString: LPCWSTR): BOOL
  {.winapi, importc: "SetWindowTextW".}

proc GetWindowLongW*(hWnd: HWND, nIndex: INT): LONG
  {.winapi, importc: "GetWindowLongW".}

proc SetWindowLongW*(hWnd: HWND, nIndex: INT, dwNewLong: LONG): LONG
  {.winapi, importc: "SetWindowLongW".}

proc GetWindowLongPtrW*(hWnd: HWND, nIndex: INT): LONG_PTR
  {.winapi, importc: "GetWindowLongPtrW".}

proc SetWindowLongPtrW*(hWnd: HWND, nIndex: INT, dwNewLong: LONG_PTR): LONG_PTR
  {.winapi, importc: "SetWindowLongPtrW".}

proc SubclassWindow*(hWnd: HWND, lpfnWndProc: WNDPROC): WNDPROC =
  ## Вспомогательная функция смены оконной процедуры
  cast[WNDPROC](SetWindowLongPtrW(hWnd, GWLP_WNDPROC,
    cast[LONG_PTR](lpfnWndProc)))

proc GetClassLongW*(hWnd: HWND, nIndex: INT): DWORD
  {.winapi, importc: "GetClassLongW".}

proc SetClassLongW*(hWnd: HWND, nIndex: INT, dwNewLong: LONG): DWORD
  {.winapi, importc: "SetClassLongW".}

proc GetClassLongPtrW*(hWnd: HWND, nIndex: INT): ULONG_PTR
  {.winapi, importc: "GetClassLongPtrW".}

proc SetClassLongPtrW*(hWnd: HWND, nIndex: INT, dwNewLong: LONG_PTR): ULONG_PTR
  {.winapi, importc: "SetClassLongPtrW".}

proc GetClassNameW*(hWnd: HWND, lpClassName: LPWSTR, nMaxCount: INT): INT
  {.winapi, importc: "GetClassNameW".}

proc RealGetWindowClassW*(hwnd: HWND, ptszClassName: LPWSTR,
  cchClassNameMax: UINT): UINT
  {.winapi, importc: "RealGetWindowClassW".}

proc GetPropW*(hWnd: HWND, lpString: LPCWSTR): HANDLE
  {.winapi, importc: "GetPropW".}

proc SetPropW*(hWnd: HWND, lpString: LPCWSTR, hData: HANDLE): BOOL
  {.winapi, importc: "SetPropW".}

proc RemovePropW*(hWnd: HWND, lpString: LPCWSTR): HANDLE
  {.winapi, importc: "RemovePropW".}

proc EnumPropsW*(hWnd: HWND, lpEnumFunc: PROPENUMPROC): INT
  {.winapi, importc: "EnumPropsW".}

proc EnumPropsExW*(hWnd: HWND, lpEnumFunc: PROPENUMPROC,
  lParam: LPARAM): INT
  {.winapi, importc: "EnumPropsExW".}


# ============================================================
# Иерархия окон
# ============================================================

proc GetParent*(hWnd: HWND): HWND
  {.winapi, importc: "GetParent".}

proc SetParent*(hWndChild: HWND, hWndNewParent: HWND): HWND
  {.winapi, importc: "SetParent".}

proc GetWindow*(hWnd: HWND, uCmd: UINT): HWND
  {.winapi, importc: "GetWindow".}

proc GetDesktopWindow*(): HWND
  {.winapi, importc: "GetDesktopWindow".}

proc GetForegroundWindow*(): HWND
  {.winapi, importc: "GetForegroundWindow".}

proc SetForegroundWindow*(hWnd: HWND): BOOL
  {.winapi, importc: "SetForegroundWindow".}

proc AllowSetForegroundWindow*(dwProcessId: DWORD): BOOL
  {.winapi, importc: "AllowSetForegroundWindow".}

proc LockSetForegroundWindow*(uLockCode: UINT): BOOL
  {.winapi, importc: "LockSetForegroundWindow".}

proc GetActiveWindow*(): HWND
  {.winapi, importc: "GetActiveWindow".}

proc SetActiveWindow*(hWnd: HWND): HWND
  {.winapi, importc: "SetActiveWindow".}

proc GetShellWindow*(): HWND
  {.winapi, importc: "GetShellWindow".}

proc GetTopWindow*(hWnd: HWND): HWND
  {.winapi, importc: "GetTopWindow".}

proc GetLastActivePopup*(hWnd: HWND): HWND
  {.winapi, importc: "GetLastActivePopup".}

proc GetAncestor*(hwnd: HWND, gaFlags: UINT): HWND
  {.winapi, importc: "GetAncestor".}

proc WindowFromPoint*(Point: POINT): HWND
  {.winapi, importc: "WindowFromPoint".}

proc ChildWindowFromPoint*(hWndParent: HWND, Point: POINT): HWND
  {.winapi, importc: "ChildWindowFromPoint".}

proc ChildWindowFromPointEx*(hwnd: HWND, pt: POINT, flags: UINT): HWND
  {.winapi, importc: "ChildWindowFromPointEx".}

proc WindowFromDC*(hDC: HDC): HWND
  {.winapi, importc: "WindowFromDC".}

proc BringWindowToTop*(hWnd: HWND): BOOL
  {.winapi, importc: "BringWindowToTop".}

proc SwitchToThisWindow*(hWnd: HWND, fUnknown: BOOL)
  {.winapi, importc: "SwitchToThisWindow".}

proc FlashWindow*(hWnd: HWND, bInvert: BOOL): BOOL
  {.winapi, importc: "FlashWindow".}

proc FlashWindowEx*(pfwi: ptr FLASHWINFO): BOOL
  {.winapi, importc: "FlashWindowEx".}

proc AnimateWindow*(hWnd: HWND, dwTime: DWORD, dwFlags: DWORD): BOOL
  {.winapi, importc: "AnimateWindow".}


# ============================================================
# Фокус и захват
# ============================================================

proc GetFocus*(): HWND
  {.winapi, importc: "GetFocus".}

proc SetFocus*(hWnd: HWND): HWND
  {.winapi, importc: "SetFocus".}

proc GetCapture*(): HWND
  {.winapi, importc: "GetCapture".}

proc SetCapture*(hWnd: HWND): HWND
  {.winapi, importc: "SetCapture".}

proc ReleaseCapture*(): BOOL
  {.winapi, importc: "ReleaseCapture".}


# ============================================================
# Контекст устройства (DC)
# ============================================================

proc GetDC*(hWnd: HWND): HDC
  {.winapi, importc: "GetDC".}

proc GetDCEx*(hWnd: HWND, hrgnClip: HRGN, flags: DWORD): HDC
  {.winapi, importc: "GetDCEx".}

proc GetWindowDC*(hWnd: HWND): HDC
  {.winapi, importc: "GetWindowDC".}

proc ReleaseDC*(hWnd: HWND, hDC: HDC): INT
  {.winapi, importc: "ReleaseDC".}

proc BeginPaint*(hWnd: HWND, lpPaint: ptr PAINTSTRUCT): HDC
  {.winapi, importc: "BeginPaint".}

proc EndPaint*(hWnd: HWND, lpPaint: ptr PAINTSTRUCT): BOOL
  {.winapi, importc: "EndPaint".}

proc GetUpdateRect*(hWnd: HWND, lpRect: ptr RECT, bErase: BOOL): BOOL
  {.winapi, importc: "GetUpdateRect".}

proc GetUpdateRgn*(hWnd: HWND, hRgn: HRGN, bErase: BOOL): INT
  {.winapi, importc: "GetUpdateRgn".}

proc ExcludeUpdateRgn*(hDC: HDC, hWnd: HWND): INT
  {.winapi, importc: "ExcludeUpdateRgn".}


# ============================================================
# Курсор
# ============================================================

proc GetCursorPos*(lpPoint: ptr POINT): BOOL
  {.winapi, importc: "GetCursorPos".}

proc SetCursorPos*(X, Y: INT): BOOL
  {.winapi, importc: "SetCursorPos".}

proc GetPhysicalCursorPos*(lpPoint: ptr POINT): BOOL
  {.winapi, importc: "GetPhysicalCursorPos".}

proc SetPhysicalCursorPos*(X, Y: INT): BOOL
  {.winapi, importc: "SetPhysicalCursorPos".}

proc GetCursor*(): HCURSOR
  {.winapi, importc: "GetCursor".}

proc SetCursor*(hCursor: HCURSOR): HCURSOR
  {.winapi, importc: "SetCursor".}

proc LoadCursorW*(hInstance: HINSTANCE, lpCursorName: LPCWSTR): HCURSOR
  {.winapi, importc: "LoadCursorW".}

proc LoadCursorFromFileW*(lpFileName: LPCWSTR): HCURSOR
  {.winapi, importc: "LoadCursorFromFileW".}

proc CreateCursor*(hInst: HINSTANCE, xHotSpot, yHotSpot, nWidth,
  nHeight: INT, pvANDPlane, pvXORPlane: pointer): HCURSOR
  {.winapi, importc: "CreateCursor".}

proc DestroyCursor*(hCursor: HCURSOR): BOOL
  {.winapi, importc: "DestroyCursor".}

proc ShowCursor*(bShow: BOOL): INT
  {.winapi, importc: "ShowCursor".}

proc ClipCursor*(lpRect: ptr RECT): BOOL
  {.winapi, importc: "ClipCursor".}

proc GetClipCursor*(lpRect: ptr RECT): BOOL
  {.winapi, importc: "GetClipCursor".}

proc GetCursorInfo*(pci: ptr CURSORINFO): BOOL
  {.winapi, importc: "GetCursorInfo".}

proc CopyIcon*(hIcon: HICON): HICON
  {.winapi, importc: "CopyIcon".}

proc CopyCursor*(hCursor: HCURSOR): HCURSOR =
  ## Копирование курсора через CopyIcon
  cast[HCURSOR](CopyIcon(cast[HICON](hCursor)))


# ============================================================
# Иконки
# ============================================================

proc LoadIconW*(hInstance: HINSTANCE, lpIconName: LPCWSTR): HICON
  {.winapi, importc: "LoadIconW".}

proc LoadImageW*(hInst: HINSTANCE, name: LPCWSTR, `type`, cx,
  cy: UINT, fuLoad: UINT): HANDLE
  {.winapi, importc: "LoadImageW".}

proc DestroyIcon*(hIcon: HICON): BOOL
  {.winapi, importc: "DestroyIcon".}

proc DrawIcon*(hDC: HDC, X, Y: INT, hIcon: HICON): BOOL
  {.winapi, importc: "DrawIcon".}

proc DrawIconEx*(hdc: HDC, xLeft, yTop: INT, hIcon: HICON, cxWidth,
  cyWidth: INT, istepIfAniCur: UINT, hbrFlickerFreeDraw: HBRUSH,
  diFlags: UINT): BOOL
  {.winapi, importc: "DrawIconEx".}

proc GetIconInfo*(hIcon: HICON, piconinfo: ptr ICONINFO): BOOL
  {.winapi, importc: "GetIconInfo".}

proc GetIconInfoExW*(hicon: HICON, piconinfo: ptr ICONINFOEXW): BOOL
  {.winapi, importc: "GetIconInfoExW".}

proc CreateIcon*(hInstance: HINSTANCE, nWidth, nHeight: INT,
  cPlanes, cBitsPixel: BYTE, lpbANDbits, lpbXORbits: ptr BYTE): HICON
  {.winapi, importc: "CreateIcon".}

proc CreateIconFromResource*(presbits: ptr BYTE, dwResSize: DWORD,
  fIcon: BOOL, dwVer: DWORD): HICON
  {.winapi, importc: "CreateIconFromResource".}

proc CreateIconFromResourceEx*(presbits: ptr BYTE, dwResSize: DWORD,
  fIcon: BOOL, dwVer: DWORD, cxDesired, cyDesired: INT,
  Flags: UINT): HICON
  {.winapi, importc: "CreateIconFromResourceEx".}

proc CreateIconIndirect*(piconinfo: ptr ICONINFO): HICON
  {.winapi, importc: "CreateIconIndirect".}

proc LookupIconIdFromDirectory*(presbits: ptr BYTE, fIcon: BOOL): INT
  {.winapi, importc: "LookupIconIdFromDirectory".}

proc LookupIconIdFromDirectoryEx*(presbits: ptr BYTE, fIcon: BOOL,
  cxDesired, cyDesired: INT, Flags: UINT): INT
  {.winapi, importc: "LookupIconIdFromDirectoryEx".}


# ============================================================
# Клавиатура
# ============================================================

proc GetKeyState*(nVirtKey: INT): SHORT
  {.winapi, importc: "GetKeyState".}

proc GetAsyncKeyState*(vKey: INT): SHORT
  {.winapi, importc: "GetAsyncKeyState".}

proc GetKeyboardState*(lpKeyState: ptr BYTE): BOOL
  {.winapi, importc: "GetKeyboardState".}

proc SetKeyboardState*(lpKeyState: ptr BYTE): BOOL
  {.winapi, importc: "SetKeyboardState".}

proc ToUnicode*(wVirtKey, wScanCode: UINT, lpKeyState: ptr BYTE,
  pwszBuff: LPWSTR, cchBuff: INT, wFlags: UINT): INT
  {.winapi, importc: "ToUnicode".}

proc ToUnicodeEx*(wVirtKey, wScanCode: UINT, lpKeyState: ptr BYTE,
  pwszBuff: LPWSTR, cchBuff: INT, wFlags: UINT, dwhkl: pointer): INT
  {.winapi, importc: "ToUnicodeEx".}

proc MapVirtualKeyW*(uCode, uMapType: UINT): UINT
  {.winapi, importc: "MapVirtualKeyW".}

proc MapVirtualKeyExW*(uCode, uMapType: UINT, dwhkl: pointer): UINT
  {.winapi, importc: "MapVirtualKeyExW".}

proc VkKeyScanW*(ch: WCHAR): SHORT
  {.winapi, importc: "VkKeyScanW".}

proc VkKeyScanExW*(ch: WCHAR, dwhkl: pointer): SHORT
  {.winapi, importc: "VkKeyScanExW".}

proc GetKeyNameTextW*(lParam: LONG, lpString: LPWSTR, cchSize: INT): INT
  {.winapi, importc: "GetKeyNameTextW".}

proc OemKeyScan*(wOemChar: WORD): DWORD
  {.winapi, importc: "OemKeyScan".}

proc GetKeyboardLayout*(idThread: DWORD): pointer
  {.winapi, importc: "GetKeyboardLayout".}

proc GetKeyboardLayoutList*(nBuff: INT, lpList: ptr pointer): INT
  {.winapi, importc: "GetKeyboardLayoutList".}

proc GetKeyboardLayoutNameW*(pwszKLID: LPWSTR): BOOL
  {.winapi, importc: "GetKeyboardLayoutNameW".}

proc LoadKeyboardLayoutW*(pwszKLID: LPCWSTR, Flags: UINT): pointer
  {.winapi, importc: "LoadKeyboardLayoutW".}

proc ActivateKeyboardLayout*(hkl: pointer, Flags: UINT): pointer
  {.winapi, importc: "ActivateKeyboardLayout".}

proc UnloadKeyboardLayout*(hkl: pointer): BOOL
  {.winapi, importc: "UnloadKeyboardLayout".}

proc GetKeyboardType*(nTypeFlag: INT): INT
  {.winapi, importc: "GetKeyboardType".}

proc EnableDeadKeyFeedback*(hwnd: HWND): BOOL
  {.winapi, importc: "EnableDeadKeyFeedback".}

proc BlockInput*(fBlockIt: BOOL): BOOL
  {.winapi, importc: "BlockInput".}


# ============================================================
# Ввод (SendInput, хоткеи, Raw Input)
# ============================================================

proc SendInput*(cInputs: UINT, pInputs: ptr INPUT, cbSize: INT): UINT
  {.winapi, importc: "SendInput".}

proc RegisterHotKey*(hWnd: HWND, id: INT, fsModifiers: UINT,
  vk: UINT): BOOL
  {.winapi, importc: "RegisterHotKey".}

proc UnregisterHotKey*(hWnd: HWND, id: INT): BOOL
  {.winapi, importc: "UnregisterHotKey".}

proc TrackMouseEvent*(lpEventTrack: ptr TRACKMOUSEEVENT): BOOL
  {.winapi, importc: "TrackMouseEvent".}

proc RegisterRawInputDevices*(pRawInputDevices: ptr RAWINPUTDEVICE,
  uiNumDevices: UINT, cbSize: UINT): BOOL
  {.winapi, importc: "RegisterRawInputDevices".}

proc GetRegisteredRawInputDevices*(pRawInputDevices: ptr RAWINPUTDEVICE,
  puiNumDevices: ptr UINT, cbSize: UINT): UINT
  {.winapi, importc: "GetRegisteredRawInputDevices".}

proc GetRawInputData*(hRawInput: HRAWINPUT, uiCommand: UINT,
  pData: pointer, pcbSize: ptr UINT, cbSizeHeader: UINT): UINT
  {.winapi, importc: "GetRawInputData".}

proc GetRawInputBuffer*(pData: pointer, pcbSize: ptr UINT,
  cbSizeHeader: UINT): UINT
  {.winapi, importc: "GetRawInputBuffer".}

proc GetRawInputDeviceInfoW*(hDevice: HANDLE, uiCommand: UINT,
  pData: pointer, pcbSize: ptr UINT): UINT
  {.winapi, importc: "GetRawInputDeviceInfoW".}

proc GetRawInputDeviceList*(pRawInputDeviceList: pointer,
  puiNumDevices: ptr UINT, cbSize: UINT): UINT
  {.winapi, importc: "GetRawInputDeviceList".}

proc DefRawInputProc*(paRawInput: ptr pointer, nInput: INT,
  cbSizeHeader: UINT): LRESULT
  {.winapi, importc: "DefRawInputProc".}


# ============================================================
# Меню
# ============================================================

proc GetMenuBarInfo*(hwnd: HWND, idObject: LONG, idItem: LONG,
  pmbi: ptr MENUBARINFO): BOOL
  {.winapi, importc: "GetMenuBarInfo".}

proc CreateMenu*(): HMENU
  {.winapi, importc: "CreateMenu".}

proc CreatePopupMenu*(): HMENU
  {.winapi, importc: "CreatePopupMenu".}

proc DestroyMenu*(hMenu: HMENU): BOOL
  {.winapi, importc: "DestroyMenu".}

proc GetMenu*(hWnd: HWND): HMENU
  {.winapi, importc: "GetMenu".}

proc SetMenu*(hWnd: HWND, hMenu: HMENU): BOOL
  {.winapi, importc: "SetMenu".}

proc DrawMenuBar*(hWnd: HWND): BOOL
  {.winapi, importc: "DrawMenuBar".}

proc AppendMenuW*(hMenu: HMENU, uFlags: UINT, uIDNewItem: UINT_PTR,
  lpNewItem: LPCWSTR): BOOL
  {.winapi, importc: "AppendMenuW".}

proc InsertMenuW*(hMenu: HMENU, uPosition: UINT, uFlags: UINT,
  uIDNewItem: UINT_PTR, lpNewItem: LPCWSTR): BOOL
  {.winapi, importc: "InsertMenuW".}

proc ModifyMenuW*(hMnu: HMENU, uPosition: UINT, uFlags: UINT,
  uIDNewItem: UINT_PTR, lpNewItem: LPCWSTR): BOOL
  {.winapi, importc: "ModifyMenuW".}

proc RemoveMenu*(hMenu: HMENU, uPosition: UINT, uFlags: UINT): BOOL
  {.winapi, importc: "RemoveMenu".}

proc DeleteMenu*(hMenu: HMENU, uPosition: UINT, uFlags: UINT): BOOL
  {.winapi, importc: "DeleteMenu".}

proc InsertMenuItemW*(hmenu: HMENU, item: UINT, fByPosition: BOOL,
  lpmi: ptr MENUITEMINFOW): BOOL
  {.winapi, importc: "InsertMenuItemW".}

proc GetMenuItemInfoW*(hmenu: HMENU, item: UINT, fByPosition: BOOL,
  lpmii: ptr MENUITEMINFOW): BOOL
  {.winapi, importc: "GetMenuItemInfoW".}

proc SetMenuItemInfoW*(hmenu: HMENU, item: UINT, fByPosition: BOOL,
  lpmii: ptr MENUITEMINFOW): BOOL
  {.winapi, importc: "SetMenuItemInfoW".}

proc CheckMenuItem*(hMenu: HMENU, uIDCheckItem: UINT, uCheck: UINT): DWORD
  {.winapi, importc: "CheckMenuItem".}

proc CheckMenuRadioItem*(hmenu: HMENU, first, last, check,
  flags: UINT): BOOL
  {.winapi, importc: "CheckMenuRadioItem".}

proc EnableMenuItem*(hMenu: HMENU, uIDEnableItem: UINT,
  uEnable: UINT): BOOL
  {.winapi, importc: "EnableMenuItem".}

proc GetMenuItemCount*(hMenu: HMENU): INT
  {.winapi, importc: "GetMenuItemCount".}

proc GetMenuItemID*(hMenu: HMENU, nPos: INT): UINT
  {.winapi, importc: "GetMenuItemID".}

proc GetMenuState*(hMenu: HMENU, uId: UINT, uFlags: UINT): UINT
  {.winapi, importc: "GetMenuState".}

proc GetMenuStringW*(hMenu: HMENU, uIDItem: UINT, lpString: LPWSTR,
  cchMax: INT, flags: UINT): INT
  {.winapi, importc: "GetMenuStringW".}

proc GetSubMenu*(hMenu: HMENU, nPos: INT): HMENU
  {.winapi, importc: "GetSubMenu".}

proc HiliteMenuItem*(hWnd: HWND, hMenu: HMENU, uItemHilite: UINT,
  uHilite: UINT): BOOL
  {.winapi, importc: "HiliteMenuItem".}

proc TrackPopupMenu*(hMenu: HMENU, uFlags: UINT, x, y: INT,
  nReserved: INT, hWnd: HWND, prcRect: ptr RECT): BOOL
  {.winapi, importc: "TrackPopupMenu".}

proc TrackPopupMenuEx*(hmenu: HMENU, fuFlags: UINT, x, y: INT,
  hwnd: HWND, lptpm: ptr TPMPARAMS): BOOL
  {.winapi, importc: "TrackPopupMenuEx".}

proc LoadMenuW*(hInstance: HINSTANCE, lpMenuName: LPCWSTR): HMENU
  {.winapi, importc: "LoadMenuW".}

proc LoadMenuIndirectW*(lpMenuTemplate: pointer): HMENU
  {.winapi, importc: "LoadMenuIndirectW".}

proc SetMenuInfo*(hmenu: HMENU, lpcmi: ptr MENUINFO): BOOL
  {.winapi, importc: "SetMenuInfo".}

proc GetMenuInfo*(hmenu: HMENU, lpcmi: ptr MENUINFO): BOOL
  {.winapi, importc: "GetMenuInfo".}

proc MenuItemFromPoint*(hWnd: HWND, hMenu: HMENU, ptScreen: POINT): INT
  {.winapi, importc: "MenuItemFromPoint".}

proc GetSystemMenu*(hWnd: HWND, bRevert: BOOL): HMENU
  {.winapi, importc: "GetSystemMenu".}

proc SetMenuDefaultItem*(hMenu: HMENU, uItem: UINT,
  fByPos: UINT): BOOL
  {.winapi, importc: "SetMenuDefaultItem".}

proc GetMenuDefaultItem*(hMenu: HMENU, fByPos: UINT,
  gmdiFlags: UINT): UINT
  {.winapi, importc: "GetMenuDefaultItem".}

proc IsMenu*(hMenu: HMENU): BOOL
  {.winapi, importc: "IsMenu".}

proc EndMenu*(): BOOL
  {.winapi, importc: "EndMenu".}


# ============================================================
# Таймеры
# ============================================================

proc SetTimer*(hWnd: HWND, nIDEvent: UINT_PTR, uElapse: UINT,
  lpTimerFunc: TIMERPROC): UINT_PTR
  {.winapi, importc: "SetTimer".}

proc KillTimer*(hWnd: HWND, uIDEvent: UINT_PTR): BOOL
  {.winapi, importc: "KillTimer".}

proc SetCoalescableTimer*(hWnd: HWND, nIDEvent: UINT_PTR, uElapse: UINT,
  lpTimerFunc: TIMERPROC, uToleranceDelay: ULONG): UINT_PTR
  {.winapi, importc: "SetCoalescableTimer".}


# ============================================================
# Полосы прокрутки (ScrollBar)
# ============================================================

proc GetScrollInfo*(hwnd: HWND, nBar: INT, lpsi: ptr SCROLLINFO): BOOL
  {.winapi, importc: "GetScrollInfo".}

proc SetScrollInfo*(hwnd: HWND, nBar: INT, lpsi: ptr SCROLLINFO,
  redraw: BOOL): INT
  {.winapi, importc: "SetScrollInfo".}

proc GetScrollPos*(hWnd: HWND, nBar: INT): INT
  {.winapi, importc: "GetScrollPos".}

proc SetScrollPos*(hWnd: HWND, nBar: INT, nPos: INT, bRedraw: BOOL): INT
  {.winapi, importc: "SetScrollPos".}

proc SetScrollRange*(hWnd: HWND, nBar: INT, nMinPos: INT,
  nMaxPos: INT, bRedraw: BOOL): BOOL
  {.winapi, importc: "SetScrollRange".}

proc GetScrollRange*(hWnd: HWND, nBar: INT,
  lpMinPos, lpMaxPos: ptr INT): BOOL
  {.winapi, importc: "GetScrollRange".}

proc ShowScrollBar*(hWnd: HWND, wBar: INT, bShow: BOOL): BOOL
  {.winapi, importc: "ShowScrollBar".}

proc EnableScrollBar*(hWnd: HWND, wSBflags: UINT, wArrows: UINT): BOOL
  {.winapi, importc: "EnableScrollBar".}

proc ScrollWindow*(hWnd: HWND, XAmount, YAmount: INT,
  lpRect: ptr RECT, lpClipRect: ptr RECT): BOOL
  {.winapi, importc: "ScrollWindow".}

proc ScrollWindowEx*(hWnd: HWND, dx, dy: INT,
  prcScroll, prcClip: ptr RECT, hrgnUpdate: HRGN,
  prcUpdate: ptr RECT, flags: UINT): INT
  {.winapi, importc: "ScrollWindowEx".}

proc ScrollDC*(hDC: HDC, dx, dy: INT, lprcScroll, lprcClip: ptr RECT,
  hrgnUpdate: HRGN, lprcUpdate: ptr RECT): BOOL
  {.winapi, importc: "ScrollDC".}

proc GetScrollBarInfo*(hwnd: HWND, idObject: LONG,
  psbi: ptr SCROLLBARINFO): BOOL
  {.winapi, importc: "GetScrollBarInfo".}


# ============================================================
# Буфер обмена (Clipboard)
# ============================================================

proc OpenClipboard*(hWndNewOwner: HWND): BOOL
  {.winapi, importc: "OpenClipboard".}

proc CloseClipboard*(): BOOL
  {.winapi, importc: "CloseClipboard".}

proc EmptyClipboard*(): BOOL
  {.winapi, importc: "EmptyClipboard".}

proc GetClipboardData*(uFormat: UINT): HANDLE
  {.winapi, importc: "GetClipboardData".}

proc SetClipboardData*(uFormat: UINT, hMem: HANDLE): HANDLE
  {.winapi, importc: "SetClipboardData".}

proc IsClipboardFormatAvailable*(format: UINT): BOOL
  {.winapi, importc: "IsClipboardFormatAvailable".}

proc CountClipboardFormats*(): INT
  {.winapi, importc: "CountClipboardFormats".}

proc EnumClipboardFormats*(format: UINT): UINT
  {.winapi, importc: "EnumClipboardFormats".}

proc RegisterClipboardFormatW*(lpszFormat: LPCWSTR): UINT
  {.winapi, importc: "RegisterClipboardFormatW".}

proc GetClipboardFormatNameW*(format: UINT, lpszFormatName: LPWSTR,
  cchMaxCount: INT): INT
  {.winapi, importc: "GetClipboardFormatNameW".}

proc AddClipboardFormatListener*(hwnd: HWND): BOOL
  {.winapi, importc: "AddClipboardFormatListener".}

proc RemoveClipboardFormatListener*(hwnd: HWND): BOOL
  {.winapi, importc: "RemoveClipboardFormatListener".}

proc GetClipboardOwner*(): HWND
  {.winapi, importc: "GetClipboardOwner".}

proc SetClipboardViewer*(hWndNewViewer: HWND): HWND
  {.winapi, importc: "SetClipboardViewer".}

proc ChangeClipboardChain*(hWndRemove: HWND, hWndNewNext: HWND): BOOL
  {.winapi, importc: "ChangeClipboardChain".}

proc GetClipboardSequenceNumber*(): DWORD
  {.winapi, importc: "GetClipboardSequenceNumber".}

proc GetOpenClipboardWindow*(): HWND
  {.winapi, importc: "GetOpenClipboardWindow".}

proc GetPriorityClipboardFormat*(paFormatPriorityList: ptr UINT,
  cFormats: INT): INT
  {.winapi, importc: "GetPriorityClipboardFormat".}

proc GetUpdatedClipboardFormats*(lpuiFormats: ptr UINT,
  cFormats: UINT, pcFormatsOut: ptr UINT): BOOL
  {.winapi, importc: "GetUpdatedClipboardFormats".}


# ============================================================
# Системные метрики и параметры
# ============================================================

proc GetSystemMetrics*(nIndex: INT): INT
  {.winapi, importc: "GetSystemMetrics".}

proc GetSystemMetricsForDpi*(nIndex: INT, dpi: UINT): INT
  {.winapi, importc: "GetSystemMetricsForDpi".}

proc SystemParametersInfoW*(uiAction: UINT, uiParam: UINT,
  pvParam: PVOID, fWinIni: UINT): BOOL
  {.winapi, importc: "SystemParametersInfoW".}

proc SystemParametersInfoForDpi*(uiAction: UINT, uiParam: UINT,
  pvParam: PVOID, fWinIni: UINT, dpi: UINT): BOOL
  {.winapi, importc: "SystemParametersInfoForDpi".}

proc GetSysColor*(nIndex: INT): DWORD
  {.winapi, importc: "GetSysColor".}

proc GetSysColorBrush*(nIndex: INT): HBRUSH
  {.winapi, importc: "GetSysColorBrush".}

proc SetSysColors*(cElements: INT, lpaElements: ptr INT,
  lpaRgbValues: ptr COLORREF): BOOL
  {.winapi, importc: "SetSysColors".}


# ============================================================
# DPI / масштабирование
# ============================================================

proc GetDpiForWindow*(hwnd: HWND): UINT
  {.winapi, importc: "GetDpiForWindow".}

proc GetDpiForSystem*(): UINT
  {.winapi, importc: "GetDpiForSystem".}

proc SetProcessDpiAwarenessContext*(value: HANDLE): BOOL
  {.winapi, importc: "SetProcessDpiAwarenessContext".}

proc GetDpiAwarenessContextForProcess*(hProcess: HANDLE): HANDLE
  {.winapi, importc: "GetDpiAwarenessContextForProcess".}

proc SetThreadDpiAwarenessContext*(dpiContext: HANDLE): HANDLE
  {.winapi, importc: "SetThreadDpiAwarenessContext".}

proc GetThreadDpiAwarenessContext*(): HANDLE
  {.winapi, importc: "GetThreadDpiAwarenessContext".}

proc AreDpiAwarenessContextsEqual*(dpiContextA, dpiContextB: HANDLE): BOOL
  {.winapi, importc: "AreDpiAwarenessContextsEqual".}

proc IsValidDpiAwarenessContext*(value: HANDLE): BOOL
  {.winapi, importc: "IsValidDpiAwarenessContext".}

proc GetDpiFromDpiAwarenessContext*(value: HANDLE): UINT
  {.winapi, importc: "GetDpiFromDpiAwarenessContext".}

proc EnableNonClientDpiScaling*(hwnd: HWND): BOOL
  {.winapi, importc: "EnableNonClientDpiScaling".}

proc SetThreadDpiHostingBehavior*(value: UINT): UINT
  {.winapi, importc: "SetThreadDpiHostingBehavior".}

proc GetThreadDpiHostingBehavior*(): UINT
  {.winapi, importc: "GetThreadDpiHostingBehavior".}

proc GetWindowDpiHostingBehavior*(hwnd: HWND): UINT
  {.winapi, importc: "GetWindowDpiHostingBehavior".}

proc LogicalToPhysicalPointForPerMonitorDPI*(hwnd: HWND,
  lpPoint: ptr POINT): BOOL
  {.winapi, importc: "LogicalToPhysicalPointForPerMonitorDPI".}

proc PhysicalToLogicalPointForPerMonitorDPI*(hwnd: HWND,
  lpPoint: ptr POINT): BOOL
  {.winapi, importc: "PhysicalToLogicalPointForPerMonitorDPI".}


# ============================================================
# Мониторы
# ============================================================

proc MonitorFromWindow*(hwnd: HWND, dwFlags: DWORD): HMONITOR
  {.winapi, importc: "MonitorFromWindow".}

proc MonitorFromPoint*(pt: POINT, dwFlags: DWORD): HMONITOR
  {.winapi, importc: "MonitorFromPoint".}

proc MonitorFromRect*(lprc: ptr RECT, dwFlags: DWORD): HMONITOR
  {.winapi, importc: "MonitorFromRect".}

proc GetMonitorInfoW*(hMonitor: HMONITOR, lpmi: ptr MONITORINFO): BOOL
  {.winapi, importc: "GetMonitorInfoW".}

proc EnumDisplayMonitors*(hdc: HDC, lprcClip: ptr RECT,
  lpfnEnum: MONITORENUMPROC, dwData: LPARAM): BOOL
  {.winapi, importc: "EnumDisplayMonitors".}

proc EnumDisplaySettingsW*(lpszDeviceName: LPCWSTR, iModeNum: DWORD,
  lpDevMode: ptr DEVMODEW): BOOL
  {.winapi, importc: "EnumDisplaySettingsW".}

proc EnumDisplaySettingsExW*(lpszDeviceName: LPCWSTR, iModeNum: DWORD,
  lpDevMode: ptr DEVMODEW, dwFlags: DWORD): BOOL
  {.winapi, importc: "EnumDisplaySettingsExW".}

proc ChangeDisplaySettingsW*(lpDevMode: ptr DEVMODEW, dwFlags: DWORD): LONG
  {.winapi, importc: "ChangeDisplaySettingsW".}

proc ChangeDisplaySettingsExW*(lpszDeviceName: LPCWSTR,
  lpDevMode: ptr DEVMODEW, hwnd: HWND, dwflags: DWORD,
  lParam: LPVOID): LONG
  {.winapi, importc: "ChangeDisplaySettingsExW".}

proc EnumDisplayDevicesW*(lpDevice: LPCWSTR, iDevNum: DWORD,
  lpDisplayDevice: ptr DISPLAY_DEVICEW, dwFlags: DWORD): BOOL
  {.winapi, importc: "EnumDisplayDevicesW".}


# ============================================================
# Информация о GUI потоках
# ============================================================

proc GetGuiResources*(hProcess: HANDLE, uiFlags: DWORD): DWORD
  {.winapi, importc: "GetGuiResources".}

proc GetGUIThreadInfo*(idThread: DWORD, pgui: ptr GUITHREADINFO): BOOL
  {.winapi, importc: "GetGUIThreadInfo".}


# ============================================================
# Отрисовка текста (user32)
# ============================================================

proc DrawTextW*(hDC: HDC, lpchText: LPCWSTR, cchText: INT,
  lprc: ptr RECT, uFormat: UINT): INT
  {.winapi, importc: "DrawTextW".}

proc DrawTextExW*(hdc: HDC, lpchText: LPWSTR, cchText: INT,
  lprc: ptr RECT, format: UINT, lpdtp: ptr DRAWTEXTPARAMS): INT
  {.winapi, importc: "DrawTextExW".}

proc GrayStringW*(hDC: HDC, hBrush: HBRUSH,
  lpOutputFunc: GRAYSTRINGPROC, lpData: LPARAM, nCount: INT,
  X, Y, nWidth, nHeight: INT): BOOL
  {.winapi, importc: "GrayStringW".}

proc TabbedTextOutW*(hdc: HDC, x, y: INT, lpString: LPCWSTR,
  chCount: INT, nTabPositions: INT, lpnTabStopPositions: ptr INT,
  nTabOrigin: INT): LONG
  {.winapi, importc: "TabbedTextOutW".}

proc GetTabbedTextExtentW*(hdc: HDC, lpString: LPCWSTR, chCount: INT,
  nTabPositions: INT, lpnTabStopPositions: ptr INT): DWORD
  {.winapi, importc: "GetTabbedTextExtentW".}

proc FrameRect*(hDC: HDC, lprc: ptr RECT, hbr: HBRUSH): INT
  {.winapi, importc: "FrameRect".}

proc InvertRect*(hDC: HDC, lprc: ptr RECT): BOOL
  {.winapi, importc: "InvertRect".}

proc DrawFocusRect*(hDC: HDC, lprc: ptr RECT): BOOL
  {.winapi, importc: "DrawFocusRect".}

proc DrawEdge*(hDC: HDC, qrc: ptr RECT, edge: UINT,
  grfFlags: UINT): BOOL
  {.winapi, importc: "DrawEdge".}

proc DrawFrameControl*(hDC: HDC, lprc: ptr RECT,
  uType: UINT, uState: UINT): BOOL
  {.winapi, importc: "DrawFrameControl".}

proc DrawStateW*(hdc: HDC, hbr: HBRUSH, lpOutputFunc: pointer,
  lData: LPARAM, wData: WPARAM, x, y, cx, cy: INT,
  fuFlags: UINT): BOOL
  {.winapi, importc: "DrawStateW".}

proc SetLayeredWindowAttributes*(hwnd: HWND, crKey: COLORREF,
  bAlpha: BYTE, dwFlags: DWORD): BOOL
  {.winapi, importc: "SetLayeredWindowAttributes".}

proc GetLayeredWindowAttributes*(hwnd: HWND, pcrKey: ptr COLORREF,
  pbAlpha: ptr BYTE, pdwFlags: ptr DWORD): BOOL
  {.winapi, importc: "GetLayeredWindowAttributes".}

proc UpdateLayeredWindow*(hwnd: HWND, hdcDst: HDC, pptDst: ptr POINT,
  psize: ptr SIZE, hdcSrc: HDC, pptSrc: ptr POINT, crKey: COLORREF,
  pblend: ptr BLENDFUNCTION, dwFlags: DWORD): BOOL
  {.winapi, importc: "UpdateLayeredWindow".}

proc UpdateLayeredWindowIndirect*(hwnd: HWND, pULWInfo: pointer): BOOL
  {.winapi, importc: "UpdateLayeredWindowIndirect".}


# ============================================================
# Хуки
# ============================================================

proc SetWindowsHookExW*(idHook: INT, lpfn: HOOKPROC, hmod: HINSTANCE,
  dwThreadId: DWORD): HHOOK
  {.winapi, importc: "SetWindowsHookExW".}

proc UnhookWindowsHookEx*(hhk: HHOOK): BOOL
  {.winapi, importc: "UnhookWindowsHookEx".}

proc CallNextHookEx*(hhk: HHOOK, nCode: INT, wParam: WPARAM,
  lParam: LPARAM): LRESULT
  {.winapi, importc: "CallNextHookEx".}

proc SetWinEventHook*(eventMin, eventMax: DWORD,
  hmodWinEventProc: HMODULE, pfnWinEventProc: pointer,
  idProcess, idThread: DWORD, dwFlags: DWORD): HHOOK
  {.winapi, importc: "SetWinEventHook".}

proc UnhookWinEvent*(hWinEventHook: HHOOK): BOOL
  {.winapi, importc: "UnhookWinEvent".}

proc NotifyWinEvent*(event: DWORD, hwnd: HWND, idObject, idChild: LONG)
  {.winapi, importc: "NotifyWinEvent".}


# ============================================================
# Акселераторы
# ============================================================

proc CreateAcceleratorTableW*(paccel: ptr ACCEL, cAccel: INT): HACCEL
  {.winapi, importc: "CreateAcceleratorTableW".}

proc DestroyAcceleratorTable*(hAccel: HACCEL): BOOL
  {.winapi, importc: "DestroyAcceleratorTable".}

proc LoadAcceleratorsW*(hInstance: HINSTANCE, lpTableName: LPCWSTR): HACCEL
  {.winapi, importc: "LoadAcceleratorsW".}

proc TranslateAcceleratorW*(hWnd: HWND, hAccTable: HACCEL,
  lpMsg: ptr MSG): INT
  {.winapi, importc: "TranslateAcceleratorW".}

proc CopyAcceleratorTableW*(hAccelSrc: HACCEL, lpAccelDst: ptr ACCEL,
  cAccelEntries: INT): INT
  {.winapi, importc: "CopyAcceleratorTableW".}


# ============================================================
# Сенсорный ввод и жесты
# ============================================================

proc RegisterTouchWindow*(hwnd: HWND, ulFlags: ULONG): BOOL
  {.winapi, importc: "RegisterTouchWindow".}

proc UnregisterTouchWindow*(hwnd: HWND): BOOL
  {.winapi, importc: "UnregisterTouchWindow".}

proc IsTouchWindow*(hwnd: HWND, pulFlags: ptr ULONG): BOOL
  {.winapi, importc: "IsTouchWindow".}

proc GetTouchInputInfo*(hTouchInput: HTOUCHINPUT, cInputs: UINT,
  pInputs: ptr TOUCHINPUT, cbSize: INT): BOOL
  {.winapi, importc: "GetTouchInputInfo".}

proc CloseTouchInputHandle*(hTouchInput: HTOUCHINPUT): BOOL
  {.winapi, importc: "CloseTouchInputHandle".}

proc GetGestureInfo*(hGestureInfo: HANDLE,
  pGestureInfo: ptr GESTUREINFO): BOOL
  {.winapi, importc: "GetGestureInfo".}

proc CloseGestureInfoHandle*(hGestureInfo: HANDLE): BOOL
  {.winapi, importc: "CloseGestureInfoHandle".}

proc EnableMouseInPointer*(fEnable: BOOL): BOOL
  {.winapi, importc: "EnableMouseInPointer".}

proc IsMouseInPointerEnabled*(): BOOL
  {.winapi, importc: "IsMouseInPointerEnabled".}

proc GetPointerType*(pointerId: UINT, pointerType: ptr DWORD): BOOL
  {.winapi, importc: "GetPointerType".}

proc SkipPointerFrameMessages*(pointerId: UINT): BOOL
  {.winapi, importc: "SkipPointerFrameMessages".}

proc RegisterPointerDeviceNotifications*(window: HWND,
  notifyRange: BOOL): BOOL
  {.winapi, importc: "RegisterPointerDeviceNotifications".}


# ============================================================
# Диалоги
# ============================================================

proc CreateDialogParamW*(hInstance: HINSTANCE,
  lpTemplateName: LPCWSTR, hWndParent: HWND, lpDialogFunc: DLGPROC,
  dwInitParam: LPARAM): HWND
  {.winapi, importc: "CreateDialogParamW".}

proc CreateDialogIndirectParamW*(hInstance: HINSTANCE,
  lpTemplate: pointer, hWndParent: HWND, lpDialogFunc: DLGPROC,
  dwInitParam: LPARAM): HWND
  {.winapi, importc: "CreateDialogIndirectParamW".}

proc DialogBoxParamW*(hInstance: HINSTANCE, lpTemplateName: LPCWSTR,
  hWndParent: HWND, lpDialogFunc: DLGPROC, dwInitParam: LPARAM): INT_PTR
  {.winapi, importc: "DialogBoxParamW".}

proc DialogBoxIndirectParamW*(hInstance: HINSTANCE,
  hDialogTemplate: pointer, hWndParent: HWND, lpDialogFunc: DLGPROC,
  dwInitParam: LPARAM): INT_PTR
  {.winapi, importc: "DialogBoxIndirectParamW".}

proc EndDialog*(hDlg: HWND, nResult: INT_PTR): BOOL
  {.winapi, importc: "EndDialog".}

proc IsDialogMessageW*(hDlg: HWND, lpMsg: ptr MSG): BOOL
  {.winapi, importc: "IsDialogMessageW".}

proc GetNextDlgGroupItem*(hDlg: HWND, hCtl: HWND, bPrevious: BOOL): HWND
  {.winapi, importc: "GetNextDlgGroupItem".}

proc GetNextDlgTabItem*(hDlg: HWND, hCtl: HWND, bPrevious: BOOL): HWND
  {.winapi, importc: "GetNextDlgTabItem".}

proc GetDlgCtrlID*(hDlg: HWND): INT
  {.winapi, importc: "GetDlgCtrlID".}

proc GetDlgItem*(hDlg: HWND, nIDDlgItem: INT): HWND
  {.winapi, importc: "GetDlgItem".}

proc GetDlgItemInt*(hDlg: HWND, nIDDlgItem: INT, lpTranslated: ptr BOOL,
  bSigned: BOOL): UINT
  {.winapi, importc: "GetDlgItemInt".}

proc SetDlgItemInt*(hDlg: HWND, nIDDlgItem: INT, uValue: UINT,
  bSigned: BOOL): BOOL
  {.winapi, importc: "SetDlgItemInt".}

proc GetDlgItemTextW*(hDlg: HWND, nIDDlgItem: INT, lpString: LPWSTR,
  cchMax: INT): UINT
  {.winapi, importc: "GetDlgItemTextW".}

proc SetDlgItemTextW*(hDlg: HWND, nIDDlgItem: INT,
  lpString: LPCWSTR): BOOL
  {.winapi, importc: "SetDlgItemTextW".}

proc SendDlgItemMessageW*(hDlg: HWND, nIDDlgItem: INT, Msg: UINT,
  wParam: WPARAM, lParam: LPARAM): LRESULT
  {.winapi, importc: "SendDlgItemMessageW".}

proc IsDlgButtonChecked*(hDlg: HWND, nIDButton: INT): UINT
  {.winapi, importc: "IsDlgButtonChecked".}

proc CheckDlgButton*(hDlg: HWND, nIDButton: INT, uCheck: UINT): BOOL
  {.winapi, importc: "CheckDlgButton".}

proc CheckRadioButton*(hDlg: HWND, nIDFirstButton, nIDLastButton,
  nIDCheckButton: INT): BOOL
  {.winapi, importc: "CheckRadioButton".}

proc MapDialogRect*(hDlg: HWND, lpRect: ptr RECT): BOOL
  {.winapi, importc: "MapDialogRect".}

proc GetDialogBaseUnits*(): LONG
  {.winapi, importc: "GetDialogBaseUnits".}


# ============================================================
# Помощь и контекст
# ============================================================

proc SetWindowContextHelpId*(hwnd: HWND, dwContextHelpId: DWORD): BOOL
  {.winapi, importc: "SetWindowContextHelpId".}

proc GetWindowContextHelpId*(hwnd: HWND): DWORD
  {.winapi, importc: "GetWindowContextHelpId".}

proc SetMenuContextHelpId*(hmenu: HMENU, dwContextHelpId: DWORD): BOOL
  {.winapi, importc: "SetMenuContextHelpId".}

proc GetMenuContextHelpId*(hmenu: HMENU): DWORD
  {.winapi, importc: "GetMenuContextHelpId".}

proc WinHelpW*(hWndMain: HWND, lpszHelp: LPCWSTR, uCommand: UINT,
  dwData: ULONG_PTR): BOOL
  {.winapi, importc: "WinHelpW".}


# ============================================================
# Сообщения окна
# ============================================================

proc RegisterWindowMessageW*(lpString: LPCWSTR): UINT
  {.winapi, importc: "RegisterWindowMessageW".}

proc BroadcastSystemMessageW*(flags: DWORD, lpdwRecipients: ptr DWORD,
  uiMessage: UINT, wParam: WPARAM, lParam: LPARAM): LONG
  {.winapi, importc: "BroadcastSystemMessageW".}

proc BroadcastSystemMessageExW*(flags: DWORD,
  lpdwRecipients: ptr DWORD, uiMessage: UINT, wParam: WPARAM,
  lParam: LPARAM, pbsmInfo: pointer): LONG
  {.winapi, importc: "BroadcastSystemMessageExW".}

proc ChangeWindowMessageFilter*(message: UINT, dwFlag: DWORD): BOOL
  {.winapi, importc: "ChangeWindowMessageFilter".}

proc ChangeWindowMessageFilterEx*(hwnd: HWND, message: UINT,
  action: DWORD, pChangeFilterStruct: ptr CHANGEFILTERSTRUCT): BOOL
  {.winapi, importc: "ChangeWindowMessageFilterEx".}


# ============================================================
# TaskDialog (Vista+)
# ============================================================

proc TaskDialog*(hwndOwner: HWND, hInstance: HINSTANCE,
  pszWindowTitle, pszMainInstruction, pszContent: LPCWSTR,
  dwCommonButtons: DWORD, pszIcon: LPCWSTR,
  pnButton: ptr INT): HRESULT
  {.stdcall, dynlib: "comctl32", importc: "TaskDialog".}

proc TaskDialogIndirect*(pTaskConfig: ptr TASKDIALOGCONFIG,
  pnButton, pnRadioButton: ptr INT,
  pfVerificationFlagChecked: ptr BOOL): HRESULT
  {.stdcall, dynlib: "comctl32", importc: "TaskDialogIndirect".}


# ============================================================
# Drag & Drop (shell32)
# ============================================================

proc DragAcceptFiles*(hWnd: HWND, fAccept: BOOL)
  {.stdcall, dynlib: "shell32", importc: "DragAcceptFiles".}

proc DragQueryFileW*(hDrop: HANDLE, iFile: UINT, lpszFile: LPWSTR,
  cch: UINT): UINT
  {.stdcall, dynlib: "shell32", importc: "DragQueryFileW".}

proc DragQueryPoint*(hDrop: HANDLE, lppt: ptr POINT): BOOL
  {.stdcall, dynlib: "shell32", importc: "DragQueryPoint".}

proc DragFinish*(hDrop: HANDLE)
  {.stdcall, dynlib: "shell32", importc: "DragFinish".}


# ============================================================
# Прочие утилиты
# ============================================================

proc MsgWaitForMultipleObjects*(nCount: DWORD, pHandles: ptr HANDLE,
  fWaitAll: BOOL, dwMilliseconds: DWORD, dwWakeMask: DWORD): DWORD
  {.winapi, importc: "MsgWaitForMultipleObjects".}

proc MsgWaitForMultipleObjectsEx*(nCount: DWORD, pHandles: ptr HANDLE,
  dwMilliseconds: DWORD, dwWakeMask: DWORD, dwFlags: DWORD): DWORD
  {.winapi, importc: "MsgWaitForMultipleObjectsEx".}

proc GetQueueStatus*(flags: UINT): DWORD
  {.winapi, importc: "GetQueueStatus".}

proc GetInputState*(): BOOL
  {.winapi, importc: "GetInputState".}

proc SetDoubleClickTime*(uInterval: UINT): BOOL
  {.winapi, importc: "SetDoubleClickTime".}

proc GetDoubleClickTime*(): UINT
  {.winapi, importc: "GetDoubleClickTime".}

proc SwapMouseButton*(fSwap: BOOL): BOOL
  {.winapi, importc: "SwapMouseButton".}

proc mouse_event*(dwFlags: DWORD, dx, dy: DWORD,
  dwData: DWORD, dwExtraInfo: ULONG_PTR)
  {.winapi, importc: "mouse_event".}

proc keybd_event*(bVk: BYTE, bScan: BYTE, dwFlags: DWORD,
  dwExtraInfo: ULONG_PTR)
  {.winapi, importc: "keybd_event".}

proc ExitWindowsEx*(uFlags: UINT, dwReason: DWORD): BOOL
  {.winapi, importc: "ExitWindowsEx".}

proc LockWorkStation*(): BOOL
  {.winapi, importc: "LockWorkStation".}

proc ShutdownBlockReasonCreate*(hWnd: HWND,
  pwszReason: LPCWSTR): BOOL
  {.winapi, importc: "ShutdownBlockReasonCreate".}

proc ShutdownBlockReasonDestroy*(hWnd: HWND): BOOL
  {.winapi, importc: "ShutdownBlockReasonDestroy".}

proc ShutdownBlockReasonQuery*(hWnd: HWND, pwszBuff: LPWSTR,
  pcchBuff: ptr DWORD): BOOL
  {.winapi, importc: "ShutdownBlockReasonQuery".}

proc RegisterShellHookWindow*(hwnd: HWND): BOOL
  {.winapi, importc: "RegisterShellHookWindow".}

proc DeregisterShellHookWindow*(hwnd: HWND): BOOL
  {.winapi, importc: "DeregisterShellHookWindow".}

proc SoundSentry*(): BOOL
  {.winapi, importc: "SoundSentry".}

proc GetCaretPos*(lpPoint: ptr POINT): BOOL
  {.winapi, importc: "GetCaretPos".}

proc SetCaretPos*(X, Y: INT): BOOL
  {.winapi, importc: "SetCaretPos".}

proc CreateCaret*(hWnd: HWND, hBitmap: HBITMAP, nWidth, nHeight: INT): BOOL
  {.winapi, importc: "CreateCaret".}

proc DestroyCaret*(): BOOL
  {.winapi, importc: "DestroyCaret".}

proc ShowCaret*(hWnd: HWND): BOOL
  {.winapi, importc: "ShowCaret".}

proc HideCaret*(hWnd: HWND): BOOL
  {.winapi, importc: "HideCaret".}

proc GetCaretBlinkTime*(): UINT
  {.winapi, importc: "GetCaretBlinkTime".}

proc SetCaretBlinkTime*(uMSeconds: UINT): BOOL
  {.winapi, importc: "SetCaretBlinkTime".}

proc LoadStringW*(hInstance: HINSTANCE, uID: UINT, lpBuffer: LPWSTR,
  cchBufferMax: INT): INT
  {.winapi, importc: "LoadStringW".}

proc wsprintfW*(lpOut: LPWSTR, lpFmt: LPCWSTR): INT
  {.winapi, varargs, importc: "wsprintfW".}

proc wvsprintfW*(lpOutput: LPWSTR, lpFmt: LPCWSTR,
  arglist: pointer): INT
  {.winapi, importc: "wvsprintfW".}

proc GetProcessWindowStation*(): HWINSTA
  {.winapi, importc: "GetProcessWindowStation".}

proc GetThreadDesktop*(dwThreadId: DWORD): HDESK
  {.winapi, importc: "GetThreadDesktop".}

proc OpenWindowStationW*(lpszWinSta: LPCWSTR, fInherit: BOOL,
  dwDesiredAccess: DWORD): HWINSTA
  {.winapi, importc: "OpenWindowStationW".}

proc CloseWindowStation*(hWinSta: HWINSTA): BOOL
  {.winapi, importc: "CloseWindowStation".}

proc EnumWindowStationsW*(lpEnumFunc: pointer, lParam: LPARAM): BOOL
  {.winapi, importc: "EnumWindowStationsW".}

proc OpenDesktopW*(lpszDesktop: LPCWSTR, dwFlags: DWORD,
  fInherit: BOOL, dwDesiredAccess: DWORD): HDESK
  {.winapi, importc: "OpenDesktopW".}

proc CloseDesktop*(hDesktop: HDESK): BOOL
  {.winapi, importc: "CloseDesktop".}

proc SwitchDesktop*(hDesktop: HDESK): BOOL
  {.winapi, importc: "SwitchDesktop".}

proc SetThreadDesktop*(hDesktop: HDESK): BOOL
  {.winapi, importc: "SetThreadDesktop".}