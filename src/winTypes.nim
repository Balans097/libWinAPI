## winTypes.nim
## Все базовые типы, структуры, proc-типы и константы Windows API
## для Windows 10 / Windows 11
## Часть проекта WinAPI wrapper на Nim
## Используется в: libWinUser, libWinGdi, libWinKernel, libWinShell,
##   libWinComDlg, libWinComCtl, libWinAdvApi, libWinNt,
##   libWinDwm, libWinUxTheme, libWinMM, libWinSock

import std/widestrs
export widestrs.Utf16Char, widestrs.WideCString, widestrs.WideCStringObj

# ============================================================
# Базовые типы Windows
# ============================================================
type
  BOOL*       = int32
  BYTE*       = uint8
  WORD*       = uint16
  DWORD*      = uint32
  QWORD*      = uint64
  LONG*       = int32
  ULONG*      = uint32
  LONGLONG*   = int64
  ULONGLONG*  = uint64
  SHORT*      = int16
  USHORT*     = uint16
  UINT*       = uint32
  INT*        = int32
  FLOAT*      = float32
  DOUBLE*     = float64
  DWORD64*    = uint64    ## 64-битное беззнаковое (CONTEXT, perf-счётчики)

  HANDLE*     = pointer
  HWND*       = HANDLE
  HDC*        = HANDLE
  HINSTANCE*  = HANDLE
  HMODULE*    = HANDLE
  HMENU*      = HANDLE
  HBITMAP*    = HANDLE
  HICON*      = HANDLE
  HCURSOR*    = HANDLE
  HBRUSH*     = HANDLE
  HPEN*       = HANDLE
  HFONT*      = HANDLE
  HRGN*       = HANDLE
  HPALETTE*   = HANDLE
  HKEY*       = HANDLE
  HGLOBAL*    = HANDLE
  HLOCAL*     = HANDLE
  HFILE*      = HANDLE
  HTHREAD*    = HANDLE
  HPROCESS*   = HANDLE
  HEVENT*     = HANDLE
  HMUTEX*     = HANDLE
  HSEMAPHORE* = HANDLE
  HPIPE*      = HANDLE
  HTIMER*     = HANDLE
  HACCEL*     = HANDLE
  HDESK*      = HANDLE
  HWINSTA*    = HANDLE
  HMONITOR*   = HANDLE
  HHOOK*      = HANDLE
  HGDIOBJ*    = HANDLE
  HENHMETAFILE* = HANDLE
  HMETAFILE*  = HANDLE
  HRSRC*      = HANDLE
  HTHEME*     = HANDLE
  HGLRC*      = HANDLE
  HINTERNET*  = HANDLE
  HRAWINPUT*  = HANDLE
  HTOUCHINPUT* = HANDLE
  HTHUMBNAIL* = HANDLE
  HIMC*       = HANDLE
  HIMCC*      = HANDLE
  HCOLORSPACE* = HANDLE
  HCONV*      = HANDLE
  HCONVLIST*  = HANDLE
  HDDEDATA*   = HANDLE
  HDROP*      = HANDLE
  HDWP*       = HANDLE
  HPOWERNOTIFY* = HANDLE
  HPSS*       = HANDLE
  HSNAPSHOTDEF* = HANDLE
  HSZ*        = HANDLE
  HKL*        = HANDLE
  HIMAGELIST*   = HANDLE   ## Common Controls: список изображений
  HTREEITEM*    = HANDLE   ## Common Controls: элемент дерева
  HPROPSHEETPAGE* = HANDLE ## Property Sheet: страница
  HDPA*         = HANDLE   ## Dynamic Pointer Array
  HDSA*         = HANDLE   ## Dynamic Structure Array

  WPARAM*     = uint   # pointer-sized
  LPARAM*     = int    # pointer-sized
  LRESULT*    = int
  ATOM*       = WORD

  LPSTR*      = ptr char
  LPCSTR*     = ptr char
  LPWSTR*     = ptr Utf16Char
  LPCWSTR*    = ptr Utf16Char
  LPVOID*     = pointer
  LPCVOID*    = pointer
  LPBYTE*     = ptr BYTE
  LPDWORD*    = ptr DWORD
  LPWORD*     = ptr WORD
  LPLONG*     = ptr LONG
  LPBOOL*     = ptr BOOL
  LPUINT*     = ptr UINT
  LPHANDLE*   = ptr HANDLE
  PVOID*      = pointer

  WCHAR*      = Utf16Char

  INT_PTR*    = int
  UINT_PTR*   = uint
  LONG_PTR*   = int
  ULONG_PTR*  = uint
  DWORD_PTR*  = uint
  SSIZE_T*    = int
  SIZE_T*     = uint

  COLORREF*   = DWORD
  COLOR16*    = USHORT
  SOCKET*     = UINT_PTR

  INT16*      = int16
  HRESULT*    = int32     ## COM-результат
  NTSTATUS*   = uint32    ## NT статус-код
  LCID*       = DWORD     ## Locale ID
  LCTYPE*     = DWORD     ## Locale info type
  LANGID*     = WORD      ## Language ID
  DWORDLONG*  = uint64    ## 64-битное целое без знака (псевдоним)

# ============================================================
# Базовые числовые структуры с доступом к половинам
# ============================================================
type
  LARGE_INTEGER* {.pure, union.} = object
    ## 64-битное целое со знаком; union для доступа к частям.
    QuadPart*: LONGLONG
    LowPart*:  DWORD
    HighPart*: LONG

  ULARGE_INTEGER* {.pure, union.} = object
    ## 64-битное целое без знака.
    QuadPart*: ULONGLONG
    LowPart*:  DWORD
    HighPart*: DWORD

# ============================================================
# Структуры — базовые геометрические типы
# ============================================================
type
  POINT* {.pure.} = object
    x*, y*: LONG

  POINTS* {.pure.} = object
    x*, y*: SHORT

  RECT* {.pure.} = object
    left*, top*, right*, bottom*: LONG

  SIZE* {.pure.} = object
    cx*, cy*: LONG

  SIZEL* = SIZE

  MARGINS* {.pure.} = object
    cxLeftWidth*, cxRightWidth*, cyTopHeight*, cyBottomHeight*: INT

# ============================================================
# Структуры — время и файловая система (базовые)
# ============================================================
type
  FILETIME* {.pure.} = object
    dwLowDateTime*:  DWORD
    dwHighDateTime*: DWORD

  SYSTEMTIME* {.pure.} = object
    wYear*:         WORD
    wMonth*:        WORD
    wDayOfWeek*:    WORD
    wDay*:          WORD
    wHour*:         WORD
    wMinute*:       WORD
    wSecond*:       WORD
    wMilliseconds*: WORD

  TIME_ZONE_INFORMATION* {.pure.} = object
    Bias*:         LONG
    StandardName*: array[32, Utf16Char]
    StandardDate*: SYSTEMTIME
    StandardBias*: LONG
    DaylightName*: array[32, Utf16Char]
    DaylightDate*: SYSTEMTIME
    DaylightBias*: LONG

  WIN32_FIND_DATAW* {.pure.} = object
    dwFileAttributes*:   DWORD
    ftCreationTime*:     FILETIME
    ftLastAccessTime*:   FILETIME
    ftLastWriteTime*:    FILETIME
    nFileSizeHigh*:      DWORD
    nFileSizeLow*:       DWORD
    dwReserved0*:        DWORD
    dwReserved1*:        DWORD
    cFileName*:          array[260, Utf16Char]
    cAlternateFileName*: array[14, Utf16Char]

  BY_HANDLE_FILE_INFORMATION* {.pure.} = object
    dwFileAttributes*:     DWORD
    ftCreationTime*:       FILETIME
    ftLastAccessTime*:     FILETIME
    ftLastWriteTime*:      FILETIME
    dwVolumeSerialNumber*: DWORD
    nFileSizeHigh*:        DWORD
    nFileSizeLow*:         DWORD
    nNumberOfLinks*:       DWORD
    nFileIndexHigh*:       DWORD
    nFileIndexLow*:        DWORD

  WIN32_FILE_ATTRIBUTE_DATA* {.pure.} = object
    ## Возвращается из GetFileAttributesExW
    dwFileAttributes*: DWORD
    ftCreationTime*:   FILETIME
    ftLastAccessTime*: FILETIME
    ftLastWriteTime*:  FILETIME
    nFileSizeHigh*:    DWORD
    nFileSizeLow*:     DWORD

# ============================================================
# Структуры — перекрытый ввод/вывод
# ============================================================
type
  OVERLAPPED* {.pure.} = object
    Internal*:     ULONG_PTR
    InternalHigh*: ULONG_PTR
    Offset*:       DWORD
    OffsetHigh*:   DWORD
    hEvent*:       HANDLE

  OVERLAPPED_ENTRY* {.pure.} = object
    ## IOCP — запись очереди завершения
    lpCompletionKey*:            ULONG_PTR
    lpOverlapped*:               ptr OVERLAPPED
    Internal*:                   ULONG_PTR
    dwNumberOfBytesTransferred*: DWORD

  FILE_SEGMENT_ELEMENT* {.pure, union.} = object
    Buffer*:    PVOID
    Alignment*: ULONGLONG

# ============================================================
# Структуры — безопасность
# ============================================================
type
  SECURITY_ATTRIBUTES* {.pure.} = object
    nLength*:              DWORD
    lpSecurityDescriptor*: LPVOID
    bInheritHandle*:       BOOL

  PSECURITY_DESCRIPTOR* = PVOID
  SECURITY_INFORMATION* = DWORD
  PSID*                 = PVOID  ## Непрозрачный указатель на SID
  UCHAR*                = uint8  ## Беззнаковый символ (NT)

  SECURITY_DESCRIPTOR* {.pure.} = object
    Revision*:  BYTE
    Sbz1*:      BYTE
    Control*:   WORD
    Owner*:     PVOID
    Group*:     PVOID
    Sacl*:      PVOID
    Dacl*:      PVOID

# ============================================================
# Структуры — система и процессор
# ============================================================
type
  SYSTEM_INFO* {.pure.} = object
    ## Примечание: wProcessorArchitecture и wReserved образуют
    ## union с dwOemId; здесь используется развёрнутый вариант.
    wProcessorArchitecture*:      WORD
    wReserved*:                   WORD
    dwPageSize*:                  DWORD
    lpMinimumApplicationAddress*: LPVOID
    lpMaximumApplicationAddress*: LPVOID
    dwActiveProcessorMask*:       ULONG_PTR
    dwNumberOfProcessors*:        DWORD
    dwProcessorType*:             DWORD
    dwAllocationGranularity*:     DWORD
    wProcessorLevel*:             WORD
    wProcessorRevision*:          WORD

  OSVERSIONINFOEXW* {.pure.} = object
    dwOSVersionInfoSize*: DWORD
    dwMajorVersion*:      DWORD
    dwMinorVersion*:      DWORD
    dwBuildNumber*:       DWORD
    dwPlatformId*:        DWORD
    szCSDVersion*:        array[128, Utf16Char]
    wServicePackMajor*:   WORD
    wServicePackMinor*:   WORD
    wSuiteMask*:          WORD
    wProductType*:        BYTE
    wReserved*:           BYTE

  MEMORYSTATUSEX* {.pure.} = object
    dwLength*:                DWORD
    dwMemoryLoad*:            DWORD
    ullTotalPhys*:            ULONGLONG
    ullAvailPhys*:            ULONGLONG
    ullTotalPageFile*:        ULONGLONG
    ullAvailPageFile*:        ULONGLONG
    ullTotalVirtual*:         ULONGLONG
    ullAvailVirtual*:         ULONGLONG
    ullAvailExtendedVirtual*: ULONGLONG

  MEMORY_BASIC_INFORMATION* {.pure.} = object
    BaseAddress*:       PVOID
    AllocationBase*:    PVOID
    AllocationProtect*: DWORD
    PartitionId*:       WORD
    RegionSize*:        SIZE_T
    State*:             DWORD
    Protect*:           DWORD
    Type*:              DWORD

  PROCESS_HEAP_ENTRY* {.pure.} = object
    lpData*:              PVOID
    cbData*:              DWORD
    cbOverhead*:          BYTE
    iRegionIndex*:        BYTE
    wFlags*:              WORD
    hMem*:                HANDLE
    dwCommittedSize*:     DWORD
    dwUnCommittedSize*:   DWORD
    lpFirstBlock*:        LPVOID
    lpLastBlock*:         LPVOID

# ============================================================
# Структуры — процессы и потоки
# ============================================================
type
  STARTUPINFOW* {.pure.} = object
    cb*:              DWORD
    lpReserved*:      LPWSTR
    lpDesktop*:       LPWSTR
    lpTitle*:         LPWSTR
    dwX*, dwY*:       DWORD
    dwXSize*, dwYSize*: DWORD
    dwXCountChars*, dwYCountChars*: DWORD
    dwFillAttribute*: DWORD
    dwFlags*:         DWORD
    wShowWindow*:     WORD
    cbReserved2*:     WORD
    lpReserved2*:     LPBYTE
    hStdInput*:       HANDLE
    hStdOutput*:      HANDLE
    hStdError*:       HANDLE

  PROCESS_INFORMATION* {.pure.} = object
    hProcess*:    HANDLE
    hThread*:     HANDLE
    dwProcessId*: DWORD
    dwThreadId*:  DWORD

# ============================================================
# Структуры — исключения и отладка
# ============================================================
type
  EXCEPTION_RECORD* {.pure.} = object
    ExceptionCode*:        DWORD
    ExceptionFlags*:       DWORD
    ExceptionRecord*:      ptr EXCEPTION_RECORD
    ExceptionAddress*:     PVOID
    NumberParameters*:     DWORD
    ExceptionInformation*: array[15, ULONG_PTR]

  CONTEXT* {.pure.} = object
    ## Платформозависимая структура контекста потока (x64).
    ## Упрощённое объявление — полный вариант включает все регистры.
    ContextFlags*: DWORD
    # Регистры общего назначения x64
    Rax*, Rcx*, Rdx*, Rbx*: DWORD64
    Rsp*, Rbp*, Rsi*, Rdi*: DWORD64
    R8*, R9*, R10*, R11*:    DWORD64
    R12*, R13*, R14*, R15*:  DWORD64
    Rip*: DWORD64
    EFlags*: DWORD
    SegCs*, SegDs*, SegEs*, SegFs*, SegGs*, SegSs*: WORD

  EXCEPTION_POINTERS* {.pure.} = object
    ExceptionRecord*: ptr EXCEPTION_RECORD
    ContextRecord*:   ptr CONTEXT

  DEBUG_EVENT* {.pure.} = object
    dwDebugEventCode*: DWORD
    dwProcessId*:      DWORD
    dwThreadId*:       DWORD
    ## Объединение данных события — упрощённо, через сырой буфер.
    u*: array[160, BYTE]

# ============================================================
# Структуры — синхронизация
# ============================================================
type
  CRITICAL_SECTION* {.pure.} = object
    ## Непрозрачная структура — используется только через указатель.
    ## Реальный размер — 40 байт на x64.
    DebugInfo*:      pointer
    LockCount*:      LONG
    RecursionCount*: LONG
    OwningThread*:   HANDLE
    LockSemaphore*:  HANDLE
    SpinCount*:      ULONG_PTR

  SRWLOCK* {.pure.} = object
    ## Slim Reader/Writer Lock — одно pointer-sized поле.
    Ptr*: PVOID

  CONDITION_VARIABLE* {.pure.} = object
    ## Condition Variable — одно pointer-sized поле.
    Ptr*: PVOID

  INIT_ONCE* {.pure.} = object
    ## One-Time Initialization.
    Ptr*: PVOID

# ============================================================
# Типы proc (callback)
# ============================================================
type
  WNDPROC*    = proc(hwnd: HWND, msg: UINT, wp: WPARAM, lp: LPARAM): LRESULT {.stdcall.}
  HOOKPROC*   = proc(code: INT, wp: WPARAM, lp: LPARAM): LRESULT {.stdcall.}
  TIMERPROC*  = proc(hwnd: HWND, msg: UINT, idEvent: UINT, time: DWORD) {.stdcall.}
  GRAYSTRINGPROC* = proc(hdc: HDC, lp: LPARAM, i: INT): BOOL {.stdcall.}
  WNDENUMPROC* = proc(hwnd: HWND, lp: LPARAM): BOOL {.stdcall.}
  MONITORENUMPROC* = proc(mon: HMONITOR, hdc: HDC, rc: pointer, lp: LPARAM): BOOL {.stdcall.}
  PROPENUMPROC* = proc(hwnd: HWND, str: LPCWSTR, data: HANDLE): BOOL {.stdcall.}
  THREADPROC*  = proc(param: pointer): DWORD {.stdcall.}
  PFNTHREADPROC* = THREADPROC
  ABORTPROC*   = proc(hdc: HDC, err: INT): BOOL {.stdcall.}
  DLGPROC*     = proc(hwnd: HWND, msg: UINT, wp: WPARAM, lp: LPARAM): INT_PTR {.stdcall.}
  SUBCLASSPROC* = proc(hwnd: HWND, msg: UINT, wp: WPARAM, lp: LPARAM,
                   id: UINT_PTR, data: DWORD_PTR): LRESULT {.stdcall.}
  WINEVENTPROC* = proc(hWinEventHook: HANDLE, event: DWORD, hwnd: HWND,
                   idObject, idChild: LONG,
                   idEventThread, dwmsEventTime: DWORD) {.stdcall.}
  ENUMFONTFAMEXPROC* = proc(lpelfe: pointer, lpntme: pointer,
                        fontType: DWORD, lParam: LPARAM): INT {.stdcall.}
  FONTENUMPROCW* = proc(lpelf: pointer, lpntm: pointer,
                    FontType: DWORD, lParam: LPARAM): INT {.stdcall.}
  PAPCFUNC* = proc(Parameter: ULONG_PTR) {.stdcall.}
  PTIMERAPCROUTINE* = proc(lpArgToCompletionRoutine: LPVOID,
    dwTimerLowValue: DWORD, dwTimerHighValue: DWORD) {.stdcall.}
  LPOVERLAPPED_COMPLETION_ROUTINE* = proc(
    dwErrorCode: DWORD, dwNumberOfBytesTransferred: DWORD,
    lpOverlapped: ptr OVERLAPPED) {.stdcall.}
  ## LPPROGRESS_ROUTINE использует LARGE_INTEGER — объявлен после него
  LPPROGRESS_ROUTINE* = proc(
    TotalFileSize: LARGE_INTEGER, TotalBytesTransferred: LARGE_INTEGER,
    StreamSize: LARGE_INTEGER, StreamBytesTransferred: LARGE_INTEGER,
    dwStreamNumber: DWORD, dwCallbackReason: DWORD,
    hSourceFile: HANDLE, hDestinationFile: HANDLE,
    lpData: LPVOID): DWORD {.stdcall.}
  PFIBER_START_ROUTINE* = proc(lpFiberParameter: LPVOID) {.stdcall.}
  LPTOP_LEVEL_EXCEPTION_FILTER* =
    proc(ExceptionInfo: ptr EXCEPTION_POINTERS): LONG {.stdcall.}
  PVECTORED_EXCEPTION_HANDLER* =
    proc(ExceptionInfo: ptr EXCEPTION_POINTERS): LONG {.stdcall.}
  PHANDLER_ROUTINE* = proc(dwCtrlType: DWORD): BOOL {.stdcall.}
  PINIT_ONCE_FN* = proc(InitOnce: ptr INIT_ONCE, Parameter: PVOID,
    Context: ptr PVOID): BOOL {.stdcall.}
  ENUMRESTYPEPROC* = proc(hModule: HMODULE, lpType: LPWSTR,
    lParam: LONG_PTR): BOOL {.stdcall.}
  ENUMRESNAMEPROC* = proc(hModule: HMODULE, lpType: LPCWSTR,
    lpName: LPWSTR, lParam: LONG_PTR): BOOL {.stdcall.}
  ENUMRESLANGPROC* = proc(hModule: HMODULE, lpType: LPCWSTR,
    lpName: LPCWSTR, wLang: WORD, lParam: LONG_PTR): BOOL {.stdcall.}

# ============================================================
# Структуры — окна и сообщения
# ============================================================
type
  WNDCLASSEXW* {.pure.} = object
    cbSize*:        UINT
    style*:         UINT
    lpfnWndProc*:   WNDPROC
    cbClsExtra*:    INT
    cbWndExtra*:    INT
    hInstance*:     HINSTANCE
    hIcon*:         HICON
    hCursor*:       HCURSOR
    hbrBackground*: HBRUSH
    lpszMenuName*:  LPCWSTR
    lpszClassName*: LPCWSTR
    hIconSm*:       HICON

  WNDCLASSW* {.pure.} = object
    style*:         UINT
    lpfnWndProc*:   WNDPROC
    cbClsExtra*:    INT
    cbWndExtra*:    INT
    hInstance*:     HINSTANCE
    hIcon*:         HICON
    hCursor*:       HCURSOR
    hbrBackground*: HBRUSH
    lpszMenuName*:  LPCWSTR
    lpszClassName*: LPCWSTR

  MSG* {.pure.} = object
    hwnd*:     HWND
    message*:  UINT
    wParam*:   WPARAM
    lParam*:   LPARAM
    time*:     DWORD
    pt*:       POINT
    lPrivate*: DWORD

  CREATESTRUCTW* {.pure.} = object
    lpCreateParams*: pointer
    hInstance*:      HINSTANCE
    hMenu*:          HMENU
    hwndParent*:     HWND
    cy*, cx*:        INT
    y*, x*:          INT
    style*:          LONG
    lpszName*:       LPCWSTR
    lpszClass*:      LPCWSTR
    dwExStyle*:      DWORD

  WINDOWPLACEMENT* {.pure.} = object
    length*:           UINT
    flags*:            UINT
    showCmd*:          UINT
    ptMinPosition*:    POINT
    ptMaxPosition*:    POINT
    rcNormalPosition*: RECT
    rcDevice*:         RECT

  WINDOWINFO* {.pure.} = object
    cbSize*:          UINT
    rcWindow*:        RECT
    rcClient*:        RECT
    dwStyle*:         DWORD
    dwExStyle*:       DWORD
    dwWindowStatus*:  DWORD
    cxWindowBorders*: UINT
    cyWindowBorders*: UINT
    atomWindowType*:  ATOM
    wCreatorVersion*: WORD

  TITLEBARINFO* {.pure.} = object
    cbSize*:     UINT
    rcTitleBar*: RECT
    rgstate*:    array[6, DWORD]

  TITLEBARINFOEX* {.pure.} = object
    cbSize*:     UINT
    rcTitleBar*: RECT
    rgstate*:    array[6, DWORD]
    rgrect*:     array[6, RECT]

  NCCALCSIZE_PARAMS* {.pure.} = object
    rgrc*:  array[3, RECT]
    lppos*: pointer   # ptr WINDOWPOS

  WINDOWPOS* {.pure.} = object
    hwnd*:            HWND
    hwndInsertAfter*: HWND
    x*, y*:           INT
    cx*, cy*:         INT
    flags*:           UINT

  MINMAXINFO* {.pure.} = object
    ptReserved*:     POINT
    ptMaxSize*:      POINT
    ptMaxPosition*:  POINT
    ptMinTrackSize*: POINT
    ptMaxTrackSize*: POINT

  STYLESTRUCT* {.pure.} = object
    styleOld*: DWORD
    styleNew*: DWORD

  COPYDATASTRUCT* {.pure.} = object
    dwData*: ULONG_PTR
    cbData*: DWORD
    lpData*: LPVOID

  FLASHWINFO* {.pure.} = object
    cbSize*:    UINT
    hwnd*:      HWND
    dwFlags*:   DWORD
    uCount*:    UINT
    dwTimeout*: DWORD

  CHANGEFILTERSTRUCT* {.pure.} = object
    cbSize*:    UINT
    ExtStatus*: DWORD

  HELPINFO* {.pure.} = object
    cbSize*:       UINT
    iContextType*: INT
    iCtrlId*:      INT
    hItemHandle*:  HANDLE
    dwContextId*:  DWORD
    MousePos*:     POINT

# ============================================================
# Структуры — GDI и рисование
# ============================================================
type
  PAINTSTRUCT* {.pure.} = object
    hdc*:         HDC
    fErase*:      BOOL
    rcPaint*:     RECT
    fRestore*:    BOOL
    fIncUpdate*:  BOOL
    rgbReserved*: array[32, BYTE]

  LOGFONTW* {.pure.} = object
    lfHeight*:         LONG
    lfWidth*:          LONG
    lfEscapement*:     LONG
    lfOrientation*:    LONG
    lfWeight*:         LONG
    lfItalic*:         BYTE
    lfUnderline*:      BYTE
    lfStrikeOut*:      BYTE
    lfCharSet*:        BYTE
    lfOutPrecision*:   BYTE
    lfClipPrecision*:  BYTE
    lfQuality*:        BYTE
    lfPitchAndFamily*: BYTE
    lfFaceName*:       array[32, Utf16Char]

  ENUMLOGFONTEXW* {.pure.} = object
    elfLogFont*:   LOGFONTW
    elfFullName*:  array[64, Utf16Char]
    elfStyle*:     array[32, Utf16Char]
    elfScript*:    array[32, Utf16Char]

  NEWTEXTMETRICW* {.pure.} = object
    tmHeight*:           LONG
    tmAscent*:           LONG
    tmDescent*:          LONG
    tmInternalLeading*:  LONG
    tmExternalLeading*:  LONG
    tmAveCharWidth*:     LONG
    tmMaxCharWidth*:     LONG
    tmWeight*:           LONG
    tmOverhang*:         LONG
    tmDigitizedAspectX*: LONG
    tmDigitizedAspectY*: LONG
    tmFirstChar*:        WCHAR
    tmLastChar*:         WCHAR
    tmDefaultChar*:      WCHAR
    tmBreakChar*:        WCHAR
    tmItalic*:           BYTE
    tmUnderlined*:       BYTE
    tmStruckOut*:        BYTE
    tmPitchAndFamily*:   BYTE
    tmCharSet*:          BYTE
    ntmFlags*:           DWORD
    ntmSizeEM*:          UINT
    ntmCellHeight*:      UINT
    ntmAvgWidth*:        UINT

  NEWTEXTMETRICEXW* {.pure.} = object
    ntmTm*:      NEWTEXTMETRICW
    ntmFontSig*: array[2, DWORD]   # FONTSIGNATURE упрощённо

  TEXTMETRICW* {.pure.} = object
    tmHeight*:           LONG
    tmAscent*:           LONG
    tmDescent*:          LONG
    tmInternalLeading*:  LONG
    tmExternalLeading*:  LONG
    tmAveCharWidth*:     LONG
    tmMaxCharWidth*:     LONG
    tmWeight*:           LONG
    tmOverhang*:         LONG
    tmDigitizedAspectX*: LONG
    tmDigitizedAspectY*: LONG
    tmFirstChar*:        WCHAR
    tmLastChar*:         WCHAR
    tmDefaultChar*:      WCHAR
    tmBreakChar*:        WCHAR
    tmItalic*:           BYTE
    tmUnderlined*:       BYTE
    tmStruckOut*:        BYTE
    tmPitchAndFamily*:   BYTE
    tmCharSet*:          BYTE

  ABC* {.pure.} = object
    abcA*: INT
    abcB*: UINT
    abcC*: INT

  ABCFLOAT* {.pure.} = object  ## Версия ABC с float-значениями
    abcfA*: cfloat
    abcfB*: cfloat
    abcfC*: cfloat

  KERNINGPAIR* {.pure.} = object
    wFirst*:      WORD
    wSecond*:     WORD
    iKernAmount*: INT

  GLYPHMETRICS* {.pure.} = object
    gmBlackBoxX*:     UINT
    gmBlackBoxY*:     UINT
    gmptGlyphOrigin*: POINT
    gmCellIncX*:      SHORT
    gmCellIncY*:      SHORT

  ## FIXED — дробное 16.16 число, используется в MAT2
  FIXED* {.pure.} = object
    fract*: WORD
    value*: SHORT

  ## MAT2 — матрица трансформации для GetGlyphOutlineW
  MAT2* {.pure.} = object
    eM11*, eM12*: FIXED
    eM21*, eM22*: FIXED

  MAT2PROPER* = MAT2  ## Псевдоним MAT2 используемый в libWinGdi

  OUTLINETEXTMETRICW* {.pure.} = object
    otmSize*:               UINT
    otmTextMetrics*:        TEXTMETRICW
    otmFiller*:             BYTE
    otmPanoseNumber*:       array[10, BYTE]
    otmfsSelection*:        UINT
    otmfsType*:             UINT
    otmsCharSlopeRise*:     INT
    otmsCharSlopeRun*:      INT
    otmItalicAngle*:        INT
    otmEMSquare*:           UINT
    otmAscent*:             INT
    otmDescent*:            INT
    otmLineGap*:            UINT
    otmsCapEmHeight*:       UINT
    otmsXHeight*:           UINT
    otmrcFontBox*:          RECT
    otmMacAscent*:          INT
    otmMacDescent*:         INT
    otmMacLineGap*:         UINT
    otmusMinimumPPEM*:      UINT
    otmptSubscriptSize*:    POINT
    otmptSubscriptOffset*:  POINT
    otmptSuperscriptSize*:  POINT
    otmptSuperscriptOffset*: POINT
    otmsStrikeoutSize*:     UINT
    otmsStrikeoutPosition*: INT
    otmsUnderscoreSize*:    INT
    otmsUnderscorePosition*: INT
    otmpFamilyName*:        pointer  # offset
    otmpFaceName*:          pointer
    otmpStyleName*:         pointer
    otmpFullName*:          pointer

  BITMAPINFOHEADER* {.pure.} = object
    biSize*:          DWORD
    biWidth*:         LONG
    biHeight*:        LONG
    biPlanes*:        WORD
    biBitCount*:      WORD
    biCompression*:   DWORD
    biSizeImage*:     DWORD
    biXPelsPerMeter*: LONG
    biYPelsPerMeter*: LONG
    biClrUsed*:       DWORD
    biClrImportant*:  DWORD

  BITMAPV4HEADER* {.pure.} = object
    bV4Size*:          DWORD
    bV4Width*:         LONG
    bV4Height*:        LONG
    bV4Planes*:        WORD
    bV4BitCount*:      WORD
    bV4V4Compression*: DWORD
    bV4SizeImage*:     DWORD
    bV4XPelsPerMeter*: LONG
    bV4YPelsPerMeter*: LONG
    bV4ClrUsed*:       DWORD
    bV4ClrImportant*:  DWORD
    bV4RedMask*:       DWORD
    bV4GreenMask*:     DWORD
    bV4BlueMask*:      DWORD
    bV4AlphaMask*:     DWORD
    bV4CSType*:        DWORD
    bV4Endpoints*:     array[36, BYTE]  # CIEXYZTRIPLE
    bV4GammaRed*:      DWORD
    bV4GammaGreen*:    DWORD
    bV4GammaBlue*:     DWORD

  BITMAPV5HEADER* {.pure.} = object
    bV5Size*:          DWORD
    bV5Width*:         LONG
    bV5Height*:        LONG
    bV5Planes*:        WORD
    bV5BitCount*:      WORD
    bV5Compression*:   DWORD
    bV5SizeImage*:     DWORD
    bV5XPelsPerMeter*: LONG
    bV5YPelsPerMeter*: LONG
    bV5ClrUsed*:       DWORD
    bV5ClrImportant*:  DWORD
    bV5RedMask*:       DWORD
    bV5GreenMask*:     DWORD
    bV5BlueMask*:      DWORD
    bV5AlphaMask*:     DWORD
    bV5CSType*:        DWORD
    bV5Endpoints*:     array[36, BYTE]
    bV5GammaRed*:      DWORD
    bV5GammaGreen*:    DWORD
    bV5GammaBlue*:     DWORD
    bV5Intent*:        DWORD
    bV5ProfileData*:   DWORD
    bV5ProfileSize*:   DWORD
    bV5Reserved*:      DWORD

  RGBTRIPLE* {.pure.} = object
    rgbtBlue*:  BYTE
    rgbtGreen*: BYTE
    rgbtRed*:   BYTE

  RGBQUAD* {.pure.} = object
    rgbBlue*:     BYTE
    rgbGreen*:    BYTE
    rgbRed*:      BYTE
    rgbReserved*: BYTE

  BITMAPINFO* {.pure.} = object
    bmiHeader*: BITMAPINFOHEADER
    bmiColors*: array[1, RGBQUAD]

  BITMAPCOREHEADER* {.pure.} = object
    bcSize*:     DWORD
    bcWidth*:    WORD
    bcHeight*:   WORD
    bcPlanes*:   WORD
    bcBitCount*: WORD

  BITMAP* {.pure.} = object
    bmType*:       LONG
    bmWidth*:      LONG
    bmHeight*:     LONG
    bmWidthBytes*: LONG
    bmPlanes*:     WORD
    bmBitsPixel*:  WORD
    bmBits*:       LPVOID

  DIBSECTION* {.pure.} = object
    dsBm*:        BITMAP
    dsBmih*:      BITMAPINFOHEADER
    dsBitfields*: array[3, DWORD]
    dshSection*:  HANDLE
    dsOffset*:    DWORD

  LOGBRUSH* {.pure.} = object
    lbStyle*: UINT
    lbColor*: COLORREF
    lbHatch*: ULONG_PTR

  LOGPEN* {.pure.} = object
    lopnStyle*: UINT
    lopnWidth*: POINT
    lopnColor*: COLORREF

  EXTLOGPEN* {.pure.} = object
    elpPenStyle*:   DWORD
    elpWidth*:      DWORD
    elpBrushStyle*: UINT
    elpColor*:      COLORREF
    elpHatch*:      ULONG_PTR
    elpNumEntries*: DWORD
    elpStyleEntry*: array[1, DWORD]

  COLORADJUSTMENT* {.pure.} = object
    caSize*:            WORD
    caFlags*:           WORD
    caIlluminantIndex*: WORD
    caRedGamma*:        WORD
    caGreenGamma*:      WORD
    caBlueGamma*:       WORD
    caReferenceBlack*:  WORD
    caReferenceWhite*:  WORD
    caContrast*:        SHORT
    caBrightness*:      SHORT
    caColorfulness*:    SHORT
    caRedGreenTint*:    SHORT

  XFORM* {.pure.} = object
    eM11*, eM12*: FLOAT
    eM21*, eM22*: FLOAT
    eDx*,  eDy*:  FLOAT

  PALETTEENTRY* {.pure.} = object
    peRed*:   BYTE
    peGreen*: BYTE
    peBlue*:  BYTE
    peFlags*: BYTE

  LOGPALETTE* {.pure.} = object
    palVersion*:    WORD
    palNumEntries*: WORD
    palPalEntry*:   array[1, PALETTEENTRY]

  BLENDFUNCTION* {.pure.} = object
    BlendOp*:             BYTE
    BlendFlags*:          BYTE
    SourceConstantAlpha*: BYTE
    AlphaFormat*:         BYTE

  TRIVERTEX* {.pure.} = object
    x*, y*:        LONG
    Red*, Green*:  COLOR16
    Blue*, Alpha*: COLOR16

  GRADIENT_RECT* {.pure.} = object
    UpperLeft*, LowerRight*: ULONG

  GRADIENT_TRIANGLE* {.pure.} = object
    Vertex1*, Vertex2*, Vertex3*: ULONG

  DRAWTEXTPARAMS* {.pure.} = object
    cbSize*:        UINT
    iTabLength*:    INT
    iLeftMargin*:   INT
    iRightMargin*:  INT
    uiLengthDrawn*: UINT

  PIXELFORMATDESCRIPTOR* {.pure.} = object
    ## Описание формата пикселей (OpenGL / GDI)
    nSize*:           WORD
    nVersion*:        WORD
    dwFlags*:         DWORD
    iPixelType*:      BYTE
    cColorBits*:      BYTE
    cRedBits*:        BYTE
    cRedShift*:       BYTE
    cGreenBits*:      BYTE
    cGreenShift*:     BYTE
    cBlueBits*:       BYTE
    cBlueShift*:      BYTE
    cAlphaBits*:      BYTE
    cAlphaShift*:     BYTE
    cAccumBits*:      BYTE
    cAccumRedBits*:   BYTE
    cAccumGreenBits*: BYTE
    cAccumBlueBits*:  BYTE
    cAccumAlphaBits*: BYTE
    cDepthBits*:      BYTE
    cStencilBits*:    BYTE
    cAuxBuffers*:     BYTE
    iLayerType*:      BYTE
    bReserved*:       BYTE
    dwLayerMask*:     DWORD
    dwVisibleMask*:   DWORD
    dwDamageMask*:    DWORD

  DEVMODEW* {.pure.} = object
    ## Режим устройства — принтер / монитор.
    ## Часть полей объединены в union; здесь представлен развёрнутый вариант.
    dmDeviceName*:    array[32, Utf16Char]
    dmSpecVersion*:   WORD
    dmDriverVersion*: WORD
    dmSize*:          WORD
    dmDriverExtra*:   WORD
    dmFields*:        DWORD
    dmOrientation*:   SHORT      # union — первое поле
    dmPaperSize*:     SHORT
    dmPaperLength*:   SHORT
    dmPaperWidth*:    SHORT
    dmScale*:         SHORT
    dmCopies*:        SHORT
    dmDefaultSource*: SHORT
    dmPrintQuality*:  SHORT
    dmColor*:         SHORT
    dmDuplex*:        SHORT
    dmYResolution*:   SHORT
    dmTTOption*:      SHORT
    dmCollate*:       SHORT
    dmFormName*:      array[32, Utf16Char]
    dmLogPixels*:     WORD
    dmBitsPerPel*:    DWORD
    dmPelsWidth*:     DWORD
    dmPelsHeight*:    DWORD
    dmDisplayFlags*:  DWORD     # union с dmNup
    dmDisplayFrequency*: DWORD
    dmICMMethod*:     DWORD
    dmICMIntent*:     DWORD
    dmMediaType*:     DWORD
    dmDitherType*:    DWORD
    dmReserved1*:     DWORD
    dmReserved2*:     DWORD
    dmPanningWidth*:  DWORD
    dmPanningHeight*: DWORD

  DOCINFOW* {.pure.} = object
    ## Описание документа для печати
    cbSize*:       INT
    lpszDocName*:  LPCWSTR
    lpszOutput*:   LPCWSTR
    lpszDatatype*: LPCWSTR
    fwType*:       DWORD

  ENHMETAHEADER* {.pure.} = object
    ## Заголовок расширенного метафайла
    iType*:          DWORD
    nSize*:          DWORD
    rclBounds*:      RECT    # RECTL
    rclFrame*:       RECT
    dSignature*:     DWORD
    nVersion*:       DWORD
    nBytes*:         DWORD
    nRecords*:       DWORD
    nHandles*:       WORD
    sReserved*:      WORD
    nDescription*:   DWORD
    offDescription*: DWORD
    nPalEntries*:    DWORD
    szlDevice*:      SIZE
    szlMillimeters*: SIZE
    cbPixelFormat*:  DWORD
    offPixelFormat*: DWORD
    bOpenGL*:        DWORD
    szlMicrometers*: SIZE

  RGNDATAHEADER* {.pure.} = object
    dwSize*:   DWORD
    iType*:    DWORD
    nCount*:   DWORD
    nRgnSize*: DWORD
    rcBound*:  RECT

  RGNDATA* {.pure.} = object
    rdh*:    RGNDATAHEADER
    Buffer*: array[1, char]

  METARECORD* {.pure.} = object
    ## Запись метафайла (WMF — устаревший формат)
    rdSize*:     DWORD
    rdFunction*: WORD
    rdParm*:     array[1, WORD]

  METAHEADER* {.pure.} = object
    mtType*:         WORD
    mtHeaderSize*:   WORD
    mtVersion*:      WORD
    mtSize*:         DWORD
    mtNoObjects*:    WORD
    mtMaxRecord*:    DWORD
    mtNoParameters*: WORD

# ============================================================
# Структуры — ввод (мышь, клавиатура, touch)
# ============================================================
type
  MOUSEINPUT* {.pure.} = object
    dx*, dy*:      LONG
    mouseData*:    DWORD
    dwFlags*:      DWORD
    time*:         DWORD
    dwExtraInfo*:  ULONG_PTR

  KEYBDINPUT* {.pure.} = object
    wVk*:          WORD
    wScan*:        WORD
    dwFlags*:      DWORD
    time*:         DWORD
    dwExtraInfo*:  ULONG_PTR

  HARDWAREINPUT* {.pure.} = object
    uMsg*:    DWORD
    wParamL*: WORD
    wParamH*: WORD

  INPUT_UNION* {.pure, union.} = object
    mi*: MOUSEINPUT
    ki*: KEYBDINPUT
    hi*: HARDWAREINPUT

  INPUT* {.pure.} = object
    `type`*: DWORD
    u*: INPUT_UNION

  RAWINPUTDEVICE* {.pure.} = object
    usUsagePage*: USHORT
    usUsage*:     USHORT
    dwFlags*:     DWORD
    hwndTarget*:  HWND

  RAWINPUTHEADER* {.pure.} = object
    dwType*:  DWORD
    dwSize*:  DWORD
    hDevice*: HANDLE
    wParam*:  WPARAM

  RAWMOUSE* {.pure.} = object
    usFlags*:            USHORT
    usButtonFlags*:      USHORT
    usButtonData*:       USHORT
    ulRawButtons*:       ULONG
    lLastX*, lLastY*:    LONG
    ulExtraInformation*: ULONG

  RAWKEYBOARD* {.pure.} = object
    MakeCode*:         USHORT
    Flags*:            USHORT
    Reserved*:         USHORT
    VKey*:             USHORT
    Message*:          UINT
    ExtraInformation*: ULONG

  RAWHID* {.pure.} = object
    dwSizeHid*: DWORD
    dwCount*:   DWORD
    bRawData*:  array[1, BYTE]

  RAWINPUT_UNION* {.pure, union.} = object
    mouse*:    RAWMOUSE
    keyboard*: RAWKEYBOARD
    hid*:      RAWHID

  RAWINPUT* {.pure.} = object
    header*: RAWINPUTHEADER
    data*:   RAWINPUT_UNION

  RAWINPUTDEVICELIST* {.pure.} = object
    hDevice*:    HANDLE
    dwType*:     DWORD

  TRACKMOUSEEVENT* {.pure.} = object
    cbSize*:      DWORD
    dwFlags*:     DWORD
    hwndTrack*:   HWND
    dwHoverTime*: DWORD

  MOUSEKEYS* {.pure.} = object
    cbSize*:          DWORD
    dwFlags*:         DWORD
    iMaxSpeed*:       DWORD
    iTimeToMaxSpeed*: DWORD
    iCtrlSpeed*:      DWORD
    dwReserved1*:     DWORD
    dwReserved2*:     DWORD

  TOUCHINPUT* {.pure.} = object
    x*, y*:       LONG
    hSource*:     HANDLE
    dwID*:        DWORD
    dwFlags*:     DWORD
    dwMask*:      DWORD
    dwTime*:      DWORD
    dwExtraInfo*: ULONG_PTR
    cxContact*:   DWORD
    cyContact*:   DWORD

  GESTUREINFO* {.pure.} = object
    cbSize*:       UINT
    dwFlags*:      DWORD
    dwID*:         DWORD
    hwndTarget*:   HWND
    ptsLocation*:  POINTS
    dwInstanceID*: DWORD
    dwSequenceID*: DWORD
    ullArguments*: ULONGLONG
    cbExtraArgs*:  UINT

  POINTER_INFO* {.pure.} = object
    ## Информация о pointer-событии (WM_POINTER*)
    pointerType*:         UINT
    pointerId*:           UINT
    frameId*:             UINT
    pointerFlags*:        UINT
    sourceDevice*:        HANDLE
    hwndTarget*:          HWND
    ptPixelLocation*:     POINT
    ptHimetricLocation*:  POINT
    ptPixelLocationRaw*:  POINT
    ptHimetricLocationRaw*: POINT
    dwTime*:              DWORD
    historyCount*:        UINT
    InputData*:           INT
    dwKeyStates*:         DWORD
    PerformanceCount*:    ULONGLONG
    ButtonChangeType*:    UINT  # POINTER_BUTTON_CHANGE_TYPE

# ============================================================
# Структуры — меню и акселераторы
# ============================================================
type
  ACCEL* {.pure.} = object
    fVirt*: BYTE
    key*:   WORD
    cmd*:   WORD

  MENUITEMINFOW* {.pure.} = object
    cbSize*:        UINT
    fMask*:         UINT
    fType*:         UINT
    fState*:        UINT
    wID*:           UINT
    hSubMenu*:      HMENU
    hbmpChecked*:   HBITMAP
    hbmpUnchecked*: HBITMAP
    dwItemData*:    ULONG_PTR
    dwTypeData*:    LPWSTR
    cch*:           UINT
    hbmpItem*:      HBITMAP

  MENUINFO* {.pure.} = object
    cbSize*:          DWORD
    fMask*:           DWORD
    dwStyle*:         DWORD
    cyMax*:           UINT
    hbrBack*:         HBRUSH
    dwContextHelpID*: DWORD
    dwMenuData*:      ULONG_PTR

  MENUBARINFO* {.pure.} = object
    cbSize*:        DWORD
    rcBar*:         RECT
    hMenu*:         HMENU
    hwndMenu*:      HWND
    fBarFocused*:   BOOL
    fFocused*:      BOOL

  TPMPARAMS* {.pure.} = object
    cbSize*:    UINT
    rcExclude*: RECT

  MEASUREITEMSTRUCT* {.pure.} = object
    CtlType*:    UINT
    CtlID*:      UINT
    itemID*:     UINT
    itemWidth*:  UINT
    itemHeight*: UINT
    itemData*:   ULONG_PTR

  DRAWITEMSTRUCT* {.pure.} = object
    CtlType*:    UINT
    CtlID*:      UINT
    itemID*:     UINT
    itemAction*: UINT
    itemState*:  UINT
    hwndItem*:   HWND
    hDC*:        HDC
    rcItem*:     RECT
    itemData*:   ULONG_PTR

  DELETEITEMSTRUCT* {.pure.} = object
    CtlType*:  UINT
    CtlID*:    UINT
    itemID*:   UINT
    hwndItem*: HWND
    itemData*: ULONG_PTR

  COMPAREITEMSTRUCT* {.pure.} = object
    CtlType*:    UINT
    CtlID*:      UINT
    hwndItem*:   HWND
    itemID1*:    UINT
    itemData1*:  ULONG_PTR
    itemID2*:    UINT
    itemData2*:  ULONG_PTR
    dwLocaleId*: DWORD

# ============================================================
# Структуры — скроллбар
# ============================================================
type
  SCROLLINFO* {.pure.} = object
    cbSize*:    UINT
    fMask*:     UINT
    nMin*:      INT
    nMax*:      INT
    nPage*:     UINT
    nPos*:      INT
    nTrackPos*: INT

  SCROLLBARINFO* {.pure.} = object
    cbSize*:        DWORD
    rcScrollBar*:   RECT
    dxyLineButton*: INT
    xyThumbTop*:    INT
    xyThumbBottom*: INT
    reserved*:      INT
    rgstate*:       array[6, DWORD]

# ============================================================
# Структуры — диалоги и уведомления
# ============================================================
type
  CHOOSEFONTW* {.pure.} = object
    lStructSize*:       DWORD
    hwndOwner*:         HWND
    hDC*:               HDC
    lpLogFont*:         ptr LOGFONTW
    iPointSize*:        INT
    Flags*:             DWORD
    rgbColors*:         COLORREF
    lCustData*:         LPARAM
    lpfnHook*:          pointer
    lpTemplateName*:    LPCWSTR
    hInstance*:         HINSTANCE
    lpszStyle*:         LPWSTR
    nFontType*:         WORD
    MISSING_ALIGNMENT*: WORD
    nSizeMin*:          INT
    nSizeMax*:          INT

  FINDREPLACEW* {.pure.} = object
    lStructSize*:      DWORD
    hwndOwner*:        HWND
    hInstance*:        HINSTANCE
    Flags*:            DWORD
    lpstrFindWhat*:    LPWSTR
    lpstrReplaceWith*: LPWSTR
    wFindWhatLen*:     WORD
    wReplaceWithLen*:  WORD
    lCustData*:        LPARAM
    lpfnHook*:         pointer
    lpTemplateName*:   LPCWSTR

  PAGESETUPDLGW* {.pure.} = object
    lStructSize*:              DWORD
    hwndOwner*:                HWND
    hDevMode*:                 HGLOBAL
    hDevNames*:                HGLOBAL
    Flags*:                    DWORD
    ptPaperSize*:              POINT
    rtMinMargin*:              RECT
    rtMargin*:                 RECT
    hInstance*:                HINSTANCE
    lCustData*:                LPARAM
    lpfnPageSetupHook*:        pointer
    lpfnPagePaintHook*:        pointer
    lpPageSetupTemplateName*:  LPCWSTR
    hPageSetupTemplate*:       HGLOBAL

  PRINTDLGEXW* {.pure.} = object
    lStructSize*:        DWORD
    hwndOwner*:          HWND
    hDevMode*:           HGLOBAL
    hDevNames*:          HGLOBAL
    hDC*:                HDC
    Flags*:              DWORD
    Flags2*:             DWORD
    ExclusionFlags*:     DWORD
    nPageRanges*:        DWORD
    nMaxPageRanges*:     DWORD
    lpPageRanges*:       pointer  # ptr PRINTPAGERANGE
    nMinPage*:           DWORD
    nMaxPage*:           DWORD
    nCopies*:            DWORD
    hInstance*:          HINSTANCE
    lpPrintTemplateName*: LPCWSTR
    lpCallback*:         pointer
    nPropertyPages*:     DWORD
    lphPropertyPages*:   pointer
    nStartPage*:         DWORD
    dwResultAction*:     DWORD

  NMHDR* {.pure.} = object
    hwndFrom*: HWND
    idFrom*:   UINT_PTR
    code*:     UINT

  NMCUSTOMDRAW* {.pure.} = object
    hdr*:         NMHDR
    dwDrawStage*: DWORD
    hdc*:         HDC
    rc*:          RECT
    dwItemSpec*:  DWORD_PTR
    uItemState*:  UINT
    lItemlParam*: LPARAM

  NMTTDISPINFOW* {.pure.} = object
    hdr*:      NMHDR
    lpszText*: LPWSTR
    szText*:   array[80, Utf16Char]
    hinst*:    HINSTANCE
    uFlags*:   UINT
    lParam*:   LPARAM

  GUITHREADINFO* {.pure.} = object
    cbSize*:        DWORD
    flags*:         DWORD
    hwndActive*:    HWND
    hwndFocus*:     HWND
    hwndCapture*:   HWND
    hwndMenuOwner*: HWND
    hwndMoveSize*:  HWND
    hwndCaret*:     HWND
    rcCaret*:       RECT

  CURSORINFO* {.pure.} = object
    cbSize*:      DWORD
    flags*:       DWORD
    hCursor*:     HCURSOR
    ptScreenPos*: POINT

  ICONINFO* {.pure.} = object
    fIcon*:    BOOL
    xHotspot*: DWORD
    yHotspot*: DWORD
    hbmMask*:  HBITMAP
    hbmColor*: HBITMAP

  ICONINFOEXW* {.pure.} = object
    cbSize*:    DWORD
    fIcon*:     BOOL
    xHotspot*:  DWORD
    yHotspot*:  DWORD
    hbmMask*:   HBITMAP
    hbmColor*:  HBITMAP
    wResID*:    WORD
    szModName*: array[260, Utf16Char]
    szResName*: array[260, Utf16Char]

# ============================================================
# Структуры — монитор и дисплей
# ============================================================
type
  MONITORINFO* {.pure.} = object
    cbSize*:    DWORD
    rcMonitor*: RECT
    rcWork*:    RECT
    dwFlags*:   DWORD

  MONITORINFOEXW* {.pure.} = object
    cbSize*:    DWORD
    rcMonitor*: RECT
    rcWork*:    RECT
    dwFlags*:   DWORD
    szDevice*:  array[32, Utf16Char]

  DISPLAY_DEVICEW* {.pure.} = object
    cb*:           DWORD
    DeviceName*:   array[32, Utf16Char]
    DeviceString*: array[128, Utf16Char]
    StateFlags*:   DWORD
    DeviceID*:     array[128, Utf16Char]
    DeviceKey*:    array[128, Utf16Char]

# ============================================================
# Структуры — реестр
# ============================================================
type
  KEY_VALUE_BASIC_INFORMATION* {.pure.} = object
    TitleIndex*: ULONG
    Type*:       ULONG
    NameLength*: ULONG
    Name*:       array[1, Utf16Char]

  KEY_VALUE_FULL_INFORMATION* {.pure.} = object
    TitleIndex*: ULONG
    Type*:       ULONG
    DataOffset*: ULONG
    DataLength*: ULONG
    NameLength*: ULONG
    Name*:       array[1, Utf16Char]

  KEY_VALUE_PARTIAL_INFORMATION* {.pure.} = object
    TitleIndex*: ULONG
    Type*:       ULONG
    DataLength*: ULONG
    Data*:       array[1, BYTE]

  KEY_BASIC_INFORMATION* {.pure.} = object
    LastWriteTime*: LARGE_INTEGER
    TitleIndex*:    ULONG
    NameLength*:    ULONG
    Name*:          array[1, Utf16Char]

# ============================================================
# Структуры — сеть и сокеты
# ============================================================
type
  WSADATA* {.pure.} = object
    wVersion*:       WORD
    wHighVersion*:   WORD
    szDescription*:  array[257, char]
    szSystemStatus*: array[129, char]
    iMaxSockets*:    USHORT
    iMaxUdpDg*:      USHORT
    lpVendorInfo*:   ptr char

  SOCKADDR* {.pure.} = object
    sa_family*: USHORT
    sa_data*:   array[14, char]

  IN_ADDR* {.pure.} = object
    s_addr*: ULONG

  SOCKADDR_IN* {.pure.} = object
    sin_family*: SHORT
    sin_port*:   USHORT
    sin_addr*:   IN_ADDR
    sin_zero*:   array[8, char]

  IN6_ADDR* {.pure.} = object
    Byte*: array[16, BYTE]

  SOCKADDR_IN6* {.pure.} = object
    sin6_family*:   SHORT
    sin6_port*:     USHORT
    sin6_flowinfo*: ULONG
    sin6_addr*:     IN6_ADDR
    sin6_scope_id*: ULONG

  SOCKADDR_STORAGE* {.pure.} = object
    ## Достаточно большая структура для любого адреса (IPv4/IPv6)
    ss_family*:    USHORT
    ss_pad1*:      array[6, char]
    ss_align*:     int64
    ss_pad2*:      array[112, char]

  FD_SET* {.pure.} = object
    fd_count*: UINT
    fd_array*: array[64, SOCKET]

  TIMEVAL* {.pure.} = object
    tv_sec*:  LONG
    tv_usec*: LONG

  ADDRINFOW* {.pure.} = object
    ai_flags*:     INT
    ai_family*:    INT
    ai_socktype*:  INT
    ai_protocol*:  INT
    ai_addrlen*:   SIZE_T
    ai_canonname*: LPWSTR
    ai_addr*:      ptr SOCKADDR
    ai_next*:      ptr ADDRINFOW

  WSABUF* {.pure.} = object
    len*: ULONG
    buf*: ptr char

  WSAMSG* {.pure.} = object
    name*:           ptr SOCKADDR
    namelen*:        INT
    lpBuffers*:      ptr WSABUF
    dwBufferCount*:  DWORD
    Control*:        WSABUF
    dwFlags*:        DWORD

  SOCKET_ADDRESS* {.pure.} = object
    lpSockaddr*:      ptr SOCKADDR
    iSockaddrLength*: INT

# ============================================================
# Константы — SysLink / Common Controls
# ============================================================
const
  MAX_LINKID_TEXT*  = 48
  L_MAX_URL_LENGTH* = 2084

# ============================================================
# Структуры — TaskDialog и Shell
# ============================================================
type
  TASKDIALOGCONFIG* {.pure.} = object
    cbSize*:                  UINT
    hwndParent*:              HWND
    hInstance*:               HINSTANCE
    dwFlags*:                 DWORD
    dwCommonButtons*:         DWORD
    pszWindowTitle*:          LPCWSTR
    hMainIcon*:               HICON
    pszMainInstruction*:      LPCWSTR
    pszContent*:              LPCWSTR
    cButtons*:                UINT
    pButtons*:                pointer
    nDefaultButton*:          INT
    cRadioButtons*:           UINT
    pRadioButtons*:           pointer
    nDefaultRadioButton*:     INT
    pszVerificationText*:     LPCWSTR
    pszExpandedInformation*:  LPCWSTR
    pszExpandedControlText*:  LPCWSTR
    pszCollapsedControlText*: LPCWSTR
    hFooterIcon*:             HICON
    pszFooter*:               LPCWSTR
    pfCallback*:              pointer
    lpCallbackData*:          LONG_PTR
    cxWidth*:                 UINT

  TASKDIALOG_BUTTON* {.pure.} = object
    nButtonID*:     INT
    pszButtonText*: LPCWSTR

  TASKDIALOG_COMMON_BUTTON_FLAGS* = DWORD  ## TDCBF_* флаги

  # DPA proc-типы
  PFNDPACOMPARE* = proc(p1, p2: pointer; lParam: LPARAM): INT {.stdcall.}
  PFNDPAMERGE*   = proc(uMsg: UINT; pvDest, pvSrc: pointer; lParam: LPARAM): pointer {.stdcall.}

  # ReBar структуры
  REBARINFO* {.pure.} = object
    cbSize*:  UINT
    fMask*:   UINT
    himl*:    HIMAGELIST

  RBHITTESTINFO* {.pure.} = object
    pt*:    POINT
    flags*: UINT
    iBand*: INT

  # SysLink структуры
  LITEM* {.pure.} = object
    mask*:      UINT
    iLink*:     INT
    state*:     UINT
    stateMask*: UINT
    szID*:      array[MAX_LINKID_TEXT, Utf16Char]
    szUrl*:     array[L_MAX_URL_LENGTH, Utf16Char]

  LHITTESTINFO* {.pure.} = object
    pt*:   POINT
    item*: LITEM

  # Property Sheet
  PROPSHEETPAGEW* {.pure.} = object
    dwSize*:      DWORD
    dwFlags*:     DWORD
    hInstance*:   HINSTANCE
    pszTemplate*: LPCWSTR
    hIcon*:       HICON
    pszTitle*:    LPCWSTR
    pfnDlgProc*:  pointer
    lParam*:      LPARAM
    pfnCallback*: pointer
    pcRefParent*: ptr UINT

  PROPSHEETHEADERW* {.pure.} = object
    dwSize*:       DWORD
    dwFlags*:      DWORD
    hwndParent*:   HWND
    hInstance*:    HINSTANCE
    hIcon*:        HICON
    pszCaption*:   LPCWSTR
    nPages*:       UINT
    nStartPage*:   UINT
    ppsp*:         ptr PROPSHEETPAGEW
    pfnCallback*:  pointer

  NOTIFYICONDATAW* {.pure.} = object
    cbSize*:           DWORD
    hWnd*:             HWND
    uID*:              UINT
    uFlags*:           UINT
    uCallbackMessage*: UINT
    hIcon*:            HICON
    szTip*:            array[128, Utf16Char]
    dwState*:          DWORD
    dwStateMask*:      DWORD
    szInfo*:           array[256, Utf16Char]
    uVersion*:         UINT
    szInfoTitle*:      array[64, Utf16Char]
    dwInfoFlags*:      DWORD
    guidItem*:         array[16, BYTE]
    hBalloonIcon*:     HICON

  SHFILEOPSTRUCTW* {.pure.} = object
    hwnd*:                  HWND
    wFunc*:                 UINT
    pFrom*:                 LPCWSTR
    pTo*:                   LPCWSTR
    fFlags*:                WORD
    fAnyOperationsAborted*: BOOL
    hNameMappings*:         pointer
    lpszProgressTitle*:     LPCWSTR

  SHELLEXECUTEINFOW* {.pure.} = object
    cbSize*:       DWORD
    fMask*:        ULONG
    hwnd*:         HWND
    lpVerb*:       LPCWSTR
    lpFile*:       LPCWSTR
    lpParameters*: LPCWSTR
    lpDirectory*:  LPCWSTR
    nShow*:        INT
    hInstApp*:     HINSTANCE
    lpIDList*:     pointer
    lpClass*:      LPCWSTR
    hkeyClass*:    HKEY
    dwHotKey*:     DWORD
    hIcon*:        HANDLE
    hProcess*:     HANDLE

  DROPFILES* {.pure.} = object
    pFiles*: DWORD
    pt*:     POINT
    fNC*:    BOOL
    fWide*:  BOOL

  FILEDESCRIPTORW* {.pure.} = object
    dwFlags*:          DWORD
    clsid*:            array[16, BYTE]
    sizel*:            SIZEL
    pointl*:           POINT
    dwFileAttributes*: DWORD
    ftCreationTime*:   FILETIME
    ftLastAccessTime*: FILETIME
    ftLastWriteTime*:  FILETIME
    nFileSizeHigh*:    DWORD
    nFileSizeLow*:     DWORD
    cFileName*:        array[260, Utf16Char]

  FILEGROUPDESCRIPTORW* {.pure.} = object
    cItems*: UINT
    fgd*:    array[1, FILEDESCRIPTORW]

# ============================================================
# Структуры — DWM
# ============================================================
type
  DWM_BLURBEHIND* {.pure.} = object
    dwFlags*:                DWORD
    fEnable*:                BOOL
    hRgnBlur*:               HRGN
    fTransitionOnMaximized*: BOOL

  DWMWINDOWATTRIBUTE* = DWORD

  DWM_COLORIZATION_PARAMS* {.pure.} = object
    clrColor*:                    DWORD
    clrAfterGlow*:                DWORD
    nIntensity*:                  UINT
    clrAfterGlowBalance*:         UINT
    clrBlurBalance*:              UINT
    clrGlassReflectionIntensity*: UINT
    fOpaque*:                     BOOL

  DWM_THUMBNAIL_PROPERTIES* {.pure.} = object
    dwFlags*:              DWORD
    rcDestination*:        RECT
    rcSource*:             RECT
    opacity*:              BYTE
    fVisible*:             BOOL
    fSourceClientAreaOnly*: BOOL

  UNSIGNED_RATIO* {.pure.} = object
    uiNumerator*:   UINT
    uiDenominator*: UINT

  DWM_TIMING_INFO* {.pure.} = object
    cbSize*:               UINT
    rateRefresh*:          UNSIGNED_RATIO
    qpcRefreshPeriod*:     ULONGLONG
    rateCompose*:          UNSIGNED_RATIO
    qpcVBlank*:            ULONGLONG
    cRefresh*:             ULONGLONG
    cDXRefresh*:           UINT
    qpcCompose*:           ULONGLONG
    cFrame*:               ULONGLONG
    cDXPresent*:           UINT
    cRefreshFrame*:        ULONGLONG
    cFrameSubmitted*:      ULONGLONG
    cDXPresentSubmitted*:  UINT
    cFrameConfirmed*:      ULONGLONG
    cDXPresentConfirmed*:  UINT
    cRefreshConfirmed*:    ULONGLONG
    cDXRefreshConfirmed*:  UINT
    cFramesLate*:          ULONGLONG
    cFramesOutstanding*:   UINT
    cFrameDisplayed*:      ULONGLONG
    qpcFrameDisplayed*:    ULONGLONG
    cRefreshFrameDisplayed*: ULONGLONG
    cFrameComplete*:       ULONGLONG
    qpcFrameComplete*:     ULONGLONG
    cFramePending*:        ULONGLONG
    qpcFramePending*:      ULONGLONG
    cFramesDisplayed*:     ULONGLONG
    cFramesComplete*:      ULONGLONG
    cFramesPending*:       ULONGLONG
    cFramesAvailable*:     ULONGLONG
    cFramesDropped*:       ULONGLONG
    cFramesMissed*:        ULONGLONG
    cRefreshNextDisplayed*: ULONGLONG
    cRefreshNextPresented*: ULONGLONG
    cRefreshesDisplayed*:  ULONGLONG
    cRefreshesPresented*:  ULONGLONG
    cRefreshStarted*:      ULONGLONG
    cPixelsReceived*:      ULONGLONG
    cPixelsDrawn*:         ULONGLONG
    cBuffersEmpty*:        ULONGLONG

# ============================================================
# Структуры — Common Controls (ComCtl32)
# ============================================================
type
  INITCOMMONCONTROLSEX* {.pure.} = object
    dwSize*: DWORD
    dwICC*:  DWORD

  TOOLINFOW* {.pure.} = object
    cbSize*:     UINT
    uFlags*:     UINT
    hwnd*:       HWND
    uId*:        UINT_PTR
    rect*:       RECT
    hinst*:      HINSTANCE
    lpszText*:   LPWSTR
    lParam*:     LPARAM
    lpReserved*: pointer

  LVITEMW* {.pure.} = object
    mask*:       UINT
    iItem*:      INT
    iSubItem*:   INT
    state*:      UINT
    stateMask*:  UINT
    pszText*:    LPWSTR
    cchTextMax*: INT
    iImage*:     INT
    lParam*:     LPARAM
    iIndent*:    INT
    iGroupId*:   INT
    cColumns*:   UINT
    puColumns*:  ptr UINT
    piColFmt*:   ptr INT
    iGroup*:     INT

  LVCOLUMNW* {.pure.} = object
    mask*:       UINT
    fmt*:        INT
    cx*:         INT
    pszText*:    LPWSTR
    cchTextMax*: INT
    iSubItem*:   INT
    iImage*:     INT
    iOrder*:     INT
    cxMin*:      INT
    cxDefault*:  INT
    cxIdeal*:    INT

  NMLISTVIEW* {.pure.} = object
    hdr*:       NMHDR
    iItem*:     INT
    iSubItem*:  INT
    uNewState*: UINT
    uOldState*: UINT
    uChanged*:  UINT
    ptAction*:  POINT
    lParam*:    LPARAM

  LVFINDINFOW* {.pure.} = object
    flags*:      UINT
    psz*:        LPCWSTR
    lParam*:     LPARAM
    pt*:         POINT
    vkDirection*: UINT

  LVHITTESTINFO* {.pure.} = object
    pt*:      POINT
    flags*:   UINT
    iItem*:   INT
    iSubItem*: INT
    iGroup*:  INT

  TVITEMW* {.pure.} = object
    mask*:           UINT
    hItem*:          HANDLE
    state*:          UINT
    stateMask*:      UINT
    pszText*:        LPWSTR
    cchTextMax*:     INT
    iImage*:         INT
    iSelectedImage*: INT
    cChildren*:      INT
    lParam*:         LPARAM

  TVINSERTSTRUCTW* {.pure.} = object
    hParent*:      HANDLE
    hInsertAfter*: HANDLE
    item*:         TVITEMW

  NMTREEVIEWW* {.pure.} = object
    hdr*:      NMHDR
    action*:   UINT
    itemOld*:  TVITEMW
    itemNew*:  TVITEMW
    ptDrag*:   POINT

  TCITEMW* {.pure.} = object
    mask*:        UINT
    dwState*:     DWORD
    dwStateMask*: DWORD
    pszText*:     LPWSTR
    cchTextMax*:  INT
    iImage*:      INT
    lParam*:      LPARAM

  REBARBANDINFOW* {.pure.} = object
    cbSize*:     UINT
    fMask*:      UINT
    fStyle*:     UINT
    clrFore*:    COLORREF
    clrBack*:    COLORREF
    lpText*:     LPWSTR
    cch*:        UINT
    iImage*:     INT
    hwndChild*:  HWND
    cxMinChild*: UINT
    cyMinChild*: UINT
    cx*:         UINT
    hbmBack*:    HBITMAP
    wID*:        UINT
    cyChild*:    UINT
    cyMaxChild*: UINT
    cyIntegral*: UINT
    cxIdeal*:    UINT
    lParam*:     LPARAM
    cxHeader*:   UINT

  HDITEMW* {.pure.} = object
    mask*:       UINT
    cxy*:        INT
    pszText*:    LPWSTR
    hbm*:        HBITMAP
    cchTextMax*: INT
    fmt*:        INT
    lParam*:     LPARAM
    iImage*:     INT
    iOrder*:     INT
    `type`*:     UINT
    pvFilter*:   pointer
    state*:      UINT

  IMAGELISTDRAWPARAMS* {.pure.} = object
    cbSize*:    DWORD
    himl*:      HANDLE
    i*:         INT
    hdcDst*:    HDC
    x*, y*:     INT
    cx*, cy*:   INT
    xBitmap*, yBitmap*: INT
    rgbBk*:     COLORREF
    rgbFg*:     COLORREF
    fStyle*:    UINT
    dwRop*:     DWORD
    fState*:    DWORD
    Frame*:     DWORD
    crEffect*:  COLORREF

  NMLVCUSTOMDRAW* {.pure.} = object
    nmcd*:       NMCUSTOMDRAW
    clrText*:    COLORREF
    clrTextBk*:  COLORREF
    iSubItem*:   INT
    dwItemType*: DWORD
    clrFace*:    COLORREF
    iIconEffect*: INT
    iIconPhase*: INT
    iPartId*:    INT
    iStateId*:   INT
    rcText*:     RECT
    uAlign*:     UINT

# ============================================================
# Структуры — консоль
# ============================================================
type
  COORD* {.pure.} = object
    X*, Y*: SHORT

  SMALL_RECT* {.pure.} = object
    Left*, Top*, Right*, Bottom*: SHORT

  CONSOLE_SCREEN_BUFFER_INFO* {.pure.} = object
    dwSize*:              COORD
    dwCursorPosition*:    COORD
    wAttributes*:         WORD
    srWindow*:            SMALL_RECT
    dwMaximumWindowSize*: COORD

  CONSOLE_SCREEN_BUFFER_INFOEX* {.pure.} = object
    cbSize*:               DWORD
    dwSize*:               COORD
    dwCursorPosition*:     COORD
    wAttributes*:          WORD
    srWindow*:             SMALL_RECT
    dwMaximumWindowSize*:  COORD
    wPopupAttributes*:     WORD
    bFullscreenSupported*: BOOL
    ColorTable*:           array[16, COLORREF]

  CONSOLE_CURSOR_INFO* {.pure.} = object
    dwSize*:   DWORD
    bVisible*: BOOL

  CHAR_INFO* {.pure.} = object
    UnicodeChar*: WCHAR
    Attributes*:  WORD

  KEY_EVENT_RECORD* {.pure.} = object
    bKeyDown*:          BOOL
    wRepeatCount*:      WORD
    wVirtualKeyCode*:   WORD
    wVirtualScanCode*:  WORD
    UnicodeChar*:       WCHAR
    dwControlKeyState*: DWORD

  MOUSE_EVENT_RECORD* {.pure.} = object
    dwMousePosition*:   COORD
    dwButtonState*:     DWORD
    dwControlKeyState*: DWORD
    dwEventFlags*:      DWORD

  WINDOW_BUFFER_SIZE_RECORD* {.pure.} = object
    dwSize*: COORD

  MENU_EVENT_RECORD* {.pure.} = object
    dwCommandId*: UINT

  FOCUS_EVENT_RECORD* {.pure.} = object
    bSetFocus*: BOOL

  INPUT_RECORD_EVENT* {.pure, union.} = object
    KeyEvent*:              KEY_EVENT_RECORD
    MouseEvent*:            MOUSE_EVENT_RECORD
    WindowBufferSizeEvent*: WINDOW_BUFFER_SIZE_RECORD
    MenuEvent*:             MENU_EVENT_RECORD
    FocusEvent*:            FOCUS_EVENT_RECORD

  INPUT_RECORD* {.pure.} = object
    EventType*: WORD
    Event*:     INPUT_RECORD_EVENT

# ============================================================
# Структуры — кодовые страницы
# ============================================================
type
  CPINFO* {.pure.} = object
    MaxCharSize*: UINT
    DefaultChar*: array[2, BYTE]
    LeadByte*:    array[12, BYTE]

  CPINFOEXW* {.pure.} = object
    MaxCharSize*:        UINT
    DefaultChar*:        array[2, BYTE]
    LeadByte*:           array[12, BYTE]
    UnicodeDefaultChar*: WCHAR
    CodePage*:           UINT
    CodePageName*:       array[260, Utf16Char]

# ============================================================
# Структуры — файловые операции (расширенные типы-enum)
# ============================================================
type
  GET_FILEEX_INFO_LEVELS* = INT
  FILE_INFO_BY_HANDLE_CLASS* = INT
  FINDEX_INFO_LEVELS* = INT
  FINDEX_SEARCH_OPS* = INT
  COMPUTER_NAME_FORMAT* = INT
  HEAP_INFORMATION_CLASS* = INT
  SYSTEM_INFORMATION_CLASS* = INT
  PROCESSINFOCLASS* = INT
  THREADINFOCLASS* = INT

  COPYFILE2_EXTENDED_PARAMETERS* {.pure.} = object
    ## Используется в CopyFile2
    dwSize*:             DWORD
    dwCopyFlags*:        DWORD
    pfCancel*:           ptr BOOL
    pProgressRoutine*:   LPPROGRESS_ROUTINE
    pvCallbackContext*:  PVOID

# ============================================================
# Константы — общие значения
# ============================================================
const
  TRUE*  = 1.BOOL
  FALSE* = 0.BOOL
  NULL*  = nil

  INVALID_HANDLE_VALUE*         = cast[HANDLE](-1)
  INVALID_FILE_SIZE*            = 0xFFFFFFFF.DWORD
  INVALID_SET_FILE_POINTER*     = 0xFFFFFFFF.DWORD
  INVALID_FILE_ATTRIBUTES*      = 0xFFFFFFFF.DWORD

  MAX_PATH* = 260



# ============================================================
# Константы — стили окна (WS_*)
# ============================================================
const
  WS_OVERLAPPED*   = 0x00000000.DWORD
  WS_POPUP*        = 0x80000000.DWORD
  WS_CHILD*        = 0x40000000.DWORD
  WS_MINIMIZE*     = 0x20000000.DWORD
  WS_VISIBLE*      = 0x10000000.DWORD
  WS_DISABLED*     = 0x08000000.DWORD
  WS_CLIPSIBLINGS* = 0x04000000.DWORD
  WS_CLIPCHILDREN* = 0x02000000.DWORD
  WS_MAXIMIZE*     = 0x01000000.DWORD
  WS_CAPTION*      = 0x00C00000.DWORD
  WS_BORDER*       = 0x00800000.DWORD
  WS_DLGFRAME*     = 0x00400000.DWORD
  WS_VSCROLL*      = 0x00200000.DWORD
  WS_HSCROLL*      = 0x00100000.DWORD
  WS_SYSMENU*      = 0x00080000.DWORD
  WS_THICKFRAME*   = 0x00040000.DWORD
  ## WS_GROUP и WS_MINIMIZEBOX имеют одно значение (0x20000) — это верно по WinAPI
  WS_GROUP*        = 0x00020000.DWORD
  WS_MINIMIZEBOX*  = 0x00020000.DWORD
  ## WS_TABSTOP и WS_MAXIMIZEBOX имеют одно значение (0x10000) — это верно по WinAPI
  WS_TABSTOP*      = 0x00010000.DWORD
  WS_MAXIMIZEBOX*  = 0x00010000.DWORD
  WS_SIZEBOX*      = WS_THICKFRAME
  WS_TILED*        = WS_OVERLAPPED
  WS_ICONIC*       = WS_MINIMIZE
  WS_CHILDWINDOW*  = WS_CHILD
  WS_OVERLAPPEDWINDOW* = WS_OVERLAPPED or WS_CAPTION or WS_SYSMENU or
                         WS_THICKFRAME or WS_MINIMIZEBOX or WS_MAXIMIZEBOX
  WS_POPUPWINDOW*  = WS_POPUP or WS_BORDER or WS_SYSMENU
  WS_TILEDWINDOW*  = WS_OVERLAPPEDWINDOW

# ============================================================
# Константы — расширенные стили окна (WS_EX_*)
# ============================================================
const
  WS_EX_DLGMODALFRAME*       = 0x00000001.DWORD
  WS_EX_NOPARENTNOTIFY*      = 0x00000004.DWORD
  WS_EX_TOPMOST*             = 0x00000008.DWORD
  WS_EX_ACCEPTFILES*         = 0x00000010.DWORD
  WS_EX_TRANSPARENT*         = 0x00000020.DWORD
  WS_EX_MDICHILD*            = 0x00000040.DWORD
  WS_EX_TOOLWINDOW*          = 0x00000080.DWORD
  WS_EX_WINDOWEDGE*          = 0x00000100.DWORD
  WS_EX_CLIENTEDGE*          = 0x00000200.DWORD
  WS_EX_CONTEXTHELP*         = 0x00000400.DWORD
  WS_EX_RIGHT*               = 0x00001000.DWORD
  WS_EX_LEFT*                = 0x00000000.DWORD
  WS_EX_RTLREADING*          = 0x00002000.DWORD
  WS_EX_LTRREADING*          = 0x00000000.DWORD
  WS_EX_LEFTSCROLLBAR*       = 0x00004000.DWORD
  WS_EX_RIGHTSCROLLBAR*      = 0x00000000.DWORD
  WS_EX_CONTROLPARENT*       = 0x00010000.DWORD
  WS_EX_STATICEDGE*          = 0x00020000.DWORD
  WS_EX_APPWINDOW*           = 0x00040000.DWORD
  WS_EX_LAYERED*             = 0x00080000.DWORD
  WS_EX_NOINHERITLAYOUT*     = 0x00100000.DWORD
  WS_EX_NOREDIRECTIONBITMAP* = 0x00200000.DWORD
  WS_EX_LAYOUTRTL*           = 0x00400000.DWORD
  WS_EX_COMPOSITED*          = 0x02000000.DWORD
  WS_EX_NOACTIVATE*          = 0x08000000.DWORD
  WS_EX_NOOWNERZORDER*       = WS_EX_NOPARENTNOTIFY
  WS_EX_OVERLAPPEDWINDOW*    = WS_EX_WINDOWEDGE or WS_EX_CLIENTEDGE
  WS_EX_PALETTEWINDOW*       = WS_EX_WINDOWEDGE or WS_EX_TOOLWINDOW or WS_EX_TOPMOST

# ============================================================
# Константы — классы окна (CS_*)
# ============================================================
const
  CS_VREDRAW*         = 0x0001.UINT
  CS_HREDRAW*         = 0x0002.UINT
  CS_DBLCLKS*         = 0x0008.UINT
  CS_OWNDC*           = 0x0020.UINT
  CS_CLASSDC*         = 0x0040.UINT
  CS_PARENTDC*        = 0x0080.UINT
  CS_NOCLOSE*         = 0x0200.UINT
  CS_SAVEBITS*        = 0x0800.UINT
  CS_BYTEALIGNCLIENT* = 0x1000.UINT
  CS_BYTEALIGNWINDOW* = 0x2000.UINT
  CS_GLOBALCLASS*     = 0x4000.UINT
  CS_IME*             = 0x00010000.UINT
  CS_DROPSHADOW*      = 0x00020000.UINT

# ============================================================
# Константы — сообщения окна (WM_*)
# ============================================================
const
  WM_NULL*              = 0x0000.UINT
  WM_CREATE*            = 0x0001.UINT
  WM_DESTROY*           = 0x0002.UINT
  WM_MOVE*              = 0x0003.UINT
  WM_SIZE*              = 0x0005.UINT
  WM_ACTIVATE*          = 0x0006.UINT
  WM_SETFOCUS*          = 0x0007.UINT
  WM_KILLFOCUS*         = 0x0008.UINT
  WM_ENABLE*            = 0x000A.UINT
  WM_SETREDRAW*         = 0x000B.UINT
  WM_SETTEXT*           = 0x000C.UINT
  WM_GETTEXT*           = 0x000D.UINT
  WM_GETTEXTLENGTH*     = 0x000E.UINT
  WM_PAINT*             = 0x000F.UINT
  WM_CLOSE*             = 0x0010.UINT
  WM_QUERYENDSESSION*   = 0x0011.UINT
  WM_QUIT*              = 0x0012.UINT
  WM_QUERYOPEN*         = 0x0013.UINT
  WM_ERASEBKGND*        = 0x0014.UINT
  WM_SYSCOLORCHANGE*    = 0x0015.UINT
  WM_ENDSESSION*        = 0x0016.UINT
  WM_SHOWWINDOW*        = 0x0018.UINT
  WM_WININICHANGE*      = 0x001A.UINT
  WM_SETTINGCHANGE*     = WM_WININICHANGE
  WM_DEVMODECHANGE*     = 0x001B.UINT
  WM_ACTIVATEAPP*       = 0x001C.UINT
  WM_FONTCHANGE*        = 0x001D.UINT
  WM_TIMECHANGE*        = 0x001E.UINT
  WM_CANCELMODE*        = 0x001F.UINT
  WM_SETCURSOR*         = 0x0020.UINT
  WM_MOUSEACTIVATE*     = 0x0021.UINT
  WM_CHILDACTIVATE*     = 0x0022.UINT
  WM_QUEUESYNC*         = 0x0023.UINT
  WM_GETMINMAXINFO*     = 0x0024.UINT
  WM_PAINTICON*         = 0x0026.UINT
  WM_ICONERASEBKGND*    = 0x0027.UINT
  WM_NEXTDLGCTL*        = 0x0028.UINT
  WM_SPOOLERSTATUS*     = 0x002A.UINT
  WM_DRAWITEM*          = 0x002B.UINT
  WM_MEASUREITEM*       = 0x002C.UINT
  WM_DELETEITEM*        = 0x002D.UINT
  WM_VKEYTOITEM*        = 0x002E.UINT
  WM_CHARTOITEM*        = 0x002F.UINT
  WM_SETFONT*           = 0x0030.UINT
  WM_GETFONT*           = 0x0031.UINT
  WM_SETHOTKEY*         = 0x0032.UINT
  WM_GETHOTKEY*         = 0x0033.UINT
  WM_QUERYDRAGICON*     = 0x0037.UINT
  WM_COMPAREITEM*       = 0x0039.UINT
  WM_GETOBJECT*         = 0x003D.UINT
  WM_COMPACTING*        = 0x0041.UINT
  WM_COMMNOTIFY*        = 0x0044.UINT
  WM_WINDOWPOSCHANGING* = 0x0046.UINT
  WM_WINDOWPOSCHANGED*  = 0x0047.UINT
  WM_POWER*             = 0x0048.UINT
  WM_COPYDATA*          = 0x004A.UINT
  WM_CANCELJOURNAL*     = 0x004B.UINT
  WM_NOTIFY*            = 0x004E.UINT
  WM_INPUTLANGCHANGEREQUEST* = 0x0050.UINT
  WM_INPUTLANGCHANGE*   = 0x0051.UINT
  WM_TCARD*             = 0x0052.UINT
  WM_HELP*              = 0x0053.UINT
  WM_USERCHANGED*       = 0x0054.UINT
  WM_NOTIFYFORMAT*      = 0x0055.UINT
  WM_CONTEXTMENU*       = 0x007B.UINT
  WM_STYLECHANGING*     = 0x007C.UINT
  WM_STYLECHANGED*      = 0x007D.UINT
  WM_DISPLAYCHANGE*     = 0x007E.UINT
  WM_GETICON*           = 0x007F.UINT
  WM_SETICON*           = 0x0080.UINT
  WM_NCCREATE*          = 0x0081.UINT
  WM_NCDESTROY*         = 0x0082.UINT
  WM_NCCALCSIZE*        = 0x0083.UINT
  WM_NCHITTEST*         = 0x0084.UINT
  WM_NCPAINT*           = 0x0085.UINT
  WM_NCACTIVATE*        = 0x0086.UINT
  WM_GETDLGCODE*        = 0x0087.UINT
  WM_SYNCPAINT*         = 0x0088.UINT
  WM_NCMOUSEMOVE*       = 0x00A0.UINT
  WM_NCLBUTTONDOWN*     = 0x00A1.UINT
  WM_NCLBUTTONUP*       = 0x00A2.UINT
  WM_NCLBUTTONDBLCLK*   = 0x00A3.UINT
  WM_NCRBUTTONDOWN*     = 0x00A4.UINT
  WM_NCRBUTTONUP*       = 0x00A5.UINT
  WM_NCRBUTTONDBLCLK*   = 0x00A6.UINT
  WM_NCMBUTTONDOWN*     = 0x00A7.UINT
  WM_NCMBUTTONUP*       = 0x00A8.UINT
  WM_NCMBUTTONDBLCLK*   = 0x00A9.UINT
  WM_NCXBUTTONDOWN*     = 0x00AB.UINT
  WM_NCXBUTTONUP*       = 0x00AC.UINT
  WM_NCXBUTTONDBLCLK*   = 0x00AD.UINT
  WM_INPUT_DEVICE_CHANGE* = 0x00FE.UINT
  WM_INPUT*             = 0x00FF.UINT
  WM_KEYDOWN*           = 0x0100.UINT
  WM_KEYUP*             = 0x0101.UINT
  WM_CHAR*              = 0x0102.UINT
  WM_DEADCHAR*          = 0x0103.UINT
  WM_SYSKEYDOWN*        = 0x0104.UINT
  WM_SYSKEYUP*          = 0x0105.UINT
  WM_SYSCHAR*           = 0x0106.UINT
  WM_SYSDEADCHAR*       = 0x0107.UINT
  WM_UNICHAR*           = 0x0109.UINT
  WM_IME_STARTCOMPOSITION* = 0x010D.UINT
  WM_IME_ENDCOMPOSITION*   = 0x010E.UINT
  WM_IME_COMPOSITION*      = 0x010F.UINT
  WM_IME_KEYLAST*          = 0x010F.UINT
  WM_INITDIALOG*        = 0x0110.UINT
  WM_COMMAND*           = 0x0111.UINT
  WM_SYSCOMMAND*        = 0x0112.UINT
  WM_TIMER*             = 0x0113.UINT
  WM_HSCROLL*           = 0x0114.UINT
  WM_VSCROLL*           = 0x0115.UINT
  WM_INITMENU*          = 0x0116.UINT
  WM_INITMENUPOPUP*     = 0x0117.UINT
  WM_GESTURE*           = 0x0119.UINT
  WM_GESTURENOTIFY*     = 0x011A.UINT
  WM_MENUSELECT*        = 0x011F.UINT
  WM_MENUCHAR*          = 0x0120.UINT
  WM_ENTERIDLE*         = 0x0121.UINT
  WM_MENURBUTTONUP*     = 0x0122.UINT
  WM_MENUDRAG*          = 0x0123.UINT
  WM_MENUGETOBJECT*     = 0x0124.UINT
  WM_UNINITMENUPOPUP*   = 0x0125.UINT
  WM_MENUCOMMAND*       = 0x0126.UINT
  WM_CHANGEUISTATE*     = 0x0127.UINT
  WM_UPDATEUISTATE*     = 0x0128.UINT
  WM_QUERYUISTATE*      = 0x0129.UINT
  WM_CTLCOLORMSGBOX*    = 0x0132.UINT
  WM_CTLCOLOREDIT*      = 0x0133.UINT
  WM_CTLCOLORLISTBOX*   = 0x0134.UINT
  WM_CTLCOLORBTN*       = 0x0135.UINT
  WM_CTLCOLORDLG*       = 0x0136.UINT
  WM_CTLCOLORSCROLLBAR* = 0x0137.UINT
  WM_CTLCOLORSTATIC*    = 0x0138.UINT
  WM_MOUSEFIRST*        = 0x0200.UINT
  WM_MOUSEMOVE*         = 0x0200.UINT
  WM_LBUTTONDOWN*       = 0x0201.UINT
  WM_LBUTTONUP*         = 0x0202.UINT
  WM_LBUTTONDBLCLK*     = 0x0203.UINT
  WM_RBUTTONDOWN*       = 0x0204.UINT
  WM_RBUTTONUP*         = 0x0205.UINT
  WM_RBUTTONDBLCLK*     = 0x0206.UINT
  WM_MBUTTONDOWN*       = 0x0207.UINT
  WM_MBUTTONUP*         = 0x0208.UINT
  WM_MBUTTONDBLCLK*     = 0x0209.UINT
  WM_MOUSEWHEEL*        = 0x020A.UINT
  WM_XBUTTONDOWN*       = 0x020B.UINT
  WM_XBUTTONUP*         = 0x020C.UINT
  WM_XBUTTONDBLCLK*     = 0x020D.UINT
  WM_MOUSEHWHEEL*       = 0x020E.UINT
  WM_MOUSELAST*         = 0x020E.UINT
  WM_PARENTNOTIFY*      = 0x0210.UINT
  WM_ENTERMENULOOP*     = 0x0211.UINT
  WM_EXITMENULOOP*      = 0x0212.UINT
  WM_NEXTMENU*          = 0x0213.UINT
  WM_SIZING*            = 0x0214.UINT
  WM_CAPTURECHANGED*    = 0x0215.UINT
  WM_MOVING*            = 0x0216.UINT
  WM_POWERBROADCAST*    = 0x0218.UINT
  WM_DEVICECHANGE*      = 0x0219.UINT
  WM_MDICREATE*         = 0x0220.UINT
  WM_MDIDESTROY*        = 0x0221.UINT
  WM_MDIACTIVATE*       = 0x0222.UINT
  WM_MDIRESTORE*        = 0x0223.UINT
  WM_MDINEXT*           = 0x0224.UINT
  WM_MDIMAXIMIZE*       = 0x0225.UINT
  WM_MDITILE*           = 0x0226.UINT
  WM_MDICASCADE*        = 0x0227.UINT
  WM_MDIICONARRANGE*    = 0x0228.UINT
  WM_MDIGETACTIVE*      = 0x0229.UINT
  WM_MDISETMENU*        = 0x0230.UINT
  WM_ENTERSIZEMOVE*     = 0x0231.UINT
  WM_EXITSIZEMOVE*      = 0x0232.UINT
  WM_DROPFILES*         = 0x0233.UINT
  WM_MDIREFRESHMENU*    = 0x0234.UINT
  WM_POINTERDEVICECHANGE*     = 0x0238.UINT
  WM_POINTERDEVICEINRANGE*    = 0x0239.UINT
  WM_POINTERDEVICEOUTOFRANGE* = 0x023A.UINT
  WM_TOUCH*             = 0x0240.UINT
  WM_NCPOINTERUPDATE*   = 0x0241.UINT
  WM_NCPOINTERDOWN*     = 0x0242.UINT
  WM_NCPOINTERUP*       = 0x0243.UINT
  WM_POINTERUPDATE*     = 0x0245.UINT
  WM_POINTERDOWN*       = 0x0246.UINT
  WM_POINTERUP*         = 0x0247.UINT
  WM_POINTERENTER*      = 0x0249.UINT
  WM_POINTERLEAVE*      = 0x024A.UINT
  WM_POINTERACTIVATE*   = 0x024B.UINT
  WM_POINTERCAPTURECHANGED* = 0x024C.UINT
  WM_TOUCHHITTESTING*   = 0x024D.UINT
  WM_POINTERWHEEL*      = 0x024E.UINT
  WM_POINTERHWHEEL*     = 0x024F.UINT
  WM_POINTERROUTEDTO*   = 0x0251.UINT
  WM_POINTERROUTEDAWAY* = 0x0252.UINT
  WM_POINTERROUTEDRELEASED* = 0x0253.UINT
  WM_IME_SETCONTEXT*    = 0x0281.UINT
  WM_IME_NOTIFY*        = 0x0282.UINT
  WM_IME_CONTROL*       = 0x0283.UINT
  WM_IME_COMPOSITIONFULL* = 0x0284.UINT
  WM_IME_SELECT*        = 0x0285.UINT
  WM_IME_CHAR*          = 0x0286.UINT
  WM_IME_REQUEST*       = 0x0288.UINT
  WM_IME_KEYDOWN*       = 0x0290.UINT
  WM_IME_KEYUP*         = 0x0291.UINT
  WM_MOUSEHOVER*        = 0x02A1.UINT
  WM_MOUSELEAVE*        = 0x02A3.UINT
  WM_NCMOUSEHOVER*      = 0x02A0.UINT
  WM_NCMOUSELEAVE*      = 0x02A2.UINT
  WM_WTSSESSION_CHANGE* = 0x02B1.UINT
  WM_TABLET_FIRST*      = 0x02C0.UINT
  WM_TABLET_LAST*       = 0x02DF.UINT
  WM_DPICHANGED*        = 0x02E0.UINT
  WM_DPICHANGED_BEFOREPARENT* = 0x02E2.UINT
  WM_DPICHANGED_AFTERPARENT*  = 0x02E3.UINT
  WM_GETDPISCALEDSIZE*  = 0x02E4.UINT
  WM_CUT*               = 0x0300.UINT
  WM_COPY*              = 0x0301.UINT
  WM_PASTE*             = 0x0302.UINT
  WM_CLEAR*             = 0x0303.UINT
  WM_UNDO*              = 0x0304.UINT
  WM_RENDERFORMAT*      = 0x0305.UINT
  WM_RENDERALLFORMATS*  = 0x0306.UINT
  WM_DESTROYCLIPBOARD*  = 0x0307.UINT
  WM_DRAWCLIPBOARD*     = 0x0308.UINT
  WM_PAINTCLIPBOARD*    = 0x0309.UINT
  WM_VSCROLLCLIPBOARD*  = 0x030A.UINT
  WM_SIZECLIPBOARD*     = 0x030B.UINT
  WM_ASKCBFORMATNAME*   = 0x030C.UINT
  WM_CHANGECBCHAIN*     = 0x030D.UINT
  WM_HSCROLLCLIPBOARD*  = 0x030E.UINT
  WM_QUERYNEWPALETTE*   = 0x030F.UINT
  WM_PALETTEISCHANGING* = 0x0310.UINT
  WM_PALETTECHANGED*    = 0x0311.UINT
  WM_HOTKEY*            = 0x0312.UINT
  WM_PRINT*             = 0x0317.UINT
  WM_PRINTCLIENT*       = 0x0318.UINT
  WM_APPCOMMAND*        = 0x0319.UINT
  WM_THEMECHANGED*      = 0x031A.UINT
  WM_CLIPBOARDUPDATE*   = 0x031D.UINT
  WM_DWMCOMPOSITIONCHANGED*      = 0x031E.UINT
  WM_DWMNCRENDERINGCHANGED*      = 0x031F.UINT
  WM_DWMCOLORIZATIONCOLORCHANGED* = 0x0320.UINT
  WM_DWMWINDOWMAXIMIZEDCHANGE*   = 0x0321.UINT
  WM_DWMSENDICONICTHUMBNAIL*     = 0x0323.UINT
  WM_DWMSENDICONICLIVEPREVIEWBITMAP* = 0x0326.UINT
  WM_GETTITLEBARINFOEX* = 0x033F.UINT
  WM_HANDHELDFIRST*     = 0x0358.UINT
  WM_HANDHELDLAST*      = 0x035F.UINT
  WM_AFXFIRST*          = 0x0360.UINT
  WM_AFXLAST*           = 0x037F.UINT
  WM_PENWINFIRST*       = 0x0380.UINT
  WM_PENWINLAST*        = 0x038F.UINT
  WM_APP*               = 0x8000.UINT
  WM_USER*              = 0x0400.UINT

# ============================================================
# Константы — ShowWindow команды (SW_*)
# ============================================================
const
  SW_HIDE*            = 0.INT
  SW_SHOWNORMAL*      = 1.INT
  SW_NORMAL*          = 1.INT
  SW_SHOWMINIMIZED*   = 2.INT
  SW_SHOWMAXIMIZED*   = 3.INT
  SW_MAXIMIZE*        = 3.INT
  SW_SHOWNOACTIVATE*  = 4.INT
  SW_SHOW*            = 5.INT
  SW_MINIMIZE*        = 6.INT
  SW_SHOWMINNOACTIVE* = 7.INT
  SW_SHOWNA*          = 8.INT
  SW_RESTORE*         = 9.INT
  SW_SHOWDEFAULT*     = 10.INT
  SW_FORCEMINIMIZE*   = 11.INT

# ============================================================
# Константы — SetWindowPos флаги (SWP_*)
# ============================================================
const
  SWP_NOSIZE*         = 0x0001.UINT
  SWP_NOMOVE*         = 0x0002.UINT
  SWP_NOZORDER*       = 0x0004.UINT
  SWP_NOREDRAW*       = 0x0008.UINT
  SWP_NOACTIVATE*     = 0x0010.UINT
  SWP_DRAWFRAME*      = 0x0020.UINT
  SWP_FRAMECHANGED*   = 0x0020.UINT
  SWP_SHOWWINDOW*     = 0x0040.UINT
  SWP_HIDEWINDOW*     = 0x0080.UINT
  SWP_NOCOPYBITS*     = 0x0100.UINT
  SWP_NOOWNERZORDER*  = 0x0200.UINT
  SWP_NOREPOSITION*   = 0x0200.UINT
  SWP_NOSENDCHANGING* = 0x0400.UINT
  SWP_DEFERERASE*     = 0x2000.UINT
  SWP_ASYNCWINDOWPOS* = 0x4000.UINT

# Z-order дескрипторы для SetWindowPos
const
  HWND_TOP*       = cast[HWND](0)
  HWND_BOTTOM*    = cast[HWND](1)
  HWND_TOPMOST*   = cast[HWND](-1)
  HWND_NOTOPMOST* = cast[HWND](-2)
  HWND_MESSAGE*   = cast[HWND](-3)

# ============================================================
# Константы — MessageBox флаги (MB_*) и возвращаемые значения
# ============================================================
const
  MB_OK*                   = 0x00000000.UINT
  MB_OKCANCEL*             = 0x00000001.UINT
  MB_ABORTRETRYIGNORE*     = 0x00000002.UINT
  MB_YESNOCANCEL*          = 0x00000003.UINT
  MB_YESNO*                = 0x00000004.UINT
  MB_RETRYCANCEL*          = 0x00000005.UINT
  MB_CANCELTRYCONTINUE*    = 0x00000006.UINT
  MB_ICONHAND*             = 0x00000010.UINT
  MB_ICONQUESTION*         = 0x00000020.UINT
  MB_ICONEXCLAMATION*      = 0x00000030.UINT
  MB_ICONASTERISK*         = 0x00000040.UINT
  MB_USERICON*             = 0x00000080.UINT
  MB_ICONWARNING*          = MB_ICONEXCLAMATION
  MB_ICONERROR*            = MB_ICONHAND
  MB_ICONINFORMATION*      = MB_ICONASTERISK
  MB_ICONSTOP*             = MB_ICONHAND
  MB_DEFBUTTON1*           = 0x00000000.UINT
  MB_DEFBUTTON2*           = 0x00000100.UINT
  MB_DEFBUTTON3*           = 0x00000200.UINT
  MB_DEFBUTTON4*           = 0x00000300.UINT
  MB_APPLMODAL*            = 0x00000000.UINT
  MB_SYSTEMMODAL*          = 0x00001000.UINT
  MB_TASKMODAL*            = 0x00002000.UINT
  MB_HELP*                 = 0x00004000.UINT
  MB_NOFOCUS*              = 0x00008000.UINT
  MB_SETFOREGROUND*        = 0x00010000.UINT
  MB_DEFAULT_DESKTOP_ONLY* = 0x00020000.UINT
  MB_TOPMOST*              = 0x00040000.UINT
  MB_RIGHT*                = 0x00080000.UINT
  MB_RTLREADING*           = 0x00100000.UINT
  MB_SERVICE_NOTIFICATION* = 0x00200000.UINT

  IDOK*       = 1.INT
  IDCANCEL*   = 2.INT
  IDABORT*    = 3.INT
  IDRETRY*    = 4.INT
  IDIGNORE*   = 5.INT
  IDYES*      = 6.INT
  IDNO*       = 7.INT
  IDCLOSE*    = 8.INT
  IDHELP*     = 9.INT
  IDTRYAGAIN* = 10.INT
  IDCONTINUE* = 11.INT
  IDTIMEOUT*  = 32000.INT

# ============================================================
# Константы — NCHITTEST коды
# ============================================================
const
  HTERROR*       = -2.INT
  HTTRANSPARENT* = -1.INT
  HTNOWHERE*     = 0.INT
  HTCLIENT*      = 1.INT
  HTCAPTION*     = 2.INT
  HTSYSMENU*     = 3.INT
  HTGROWBOX*     = 4.INT
  HTSIZE*        = HTGROWBOX
  HTMENU*        = 5.INT
  HTHSCROLL*     = 6.INT
  HTVSCROLL*     = 7.INT
  HTMINBUTTON*   = 8.INT
  HTMAXBUTTON*   = 9.INT
  HTLEFT*        = 10.INT
  HTRIGHT*       = 11.INT
  HTTOP*         = 12.INT
  HTTOPLEFT*     = 13.INT
  HTTOPRIGHT*    = 14.INT
  HTBOTTOM*      = 15.INT
  HTBOTTOMLEFT*  = 16.INT
  HTBOTTOMRIGHT* = 17.INT
  HTBORDER*      = 18.INT
  HTREDUCE*      = HTMINBUTTON
  HTZOOM*        = HTMAXBUTTON
  HTSIZEFIRST*   = HTLEFT
  HTSIZELAST*    = HTBOTTOMRIGHT
  HTOBJECT*      = 19.INT
  HTCLOSE*       = 20.INT
  HTHELP*        = 21.INT

# ============================================================
# Константы — DrawText флаги (DT_*)
# ============================================================
const
  DT_TOP*              = 0x00000000.UINT
  DT_LEFT*             = 0x00000000.UINT
  DT_CENTER*           = 0x00000001.UINT
  DT_RIGHT*            = 0x00000002.UINT
  DT_VCENTER*          = 0x00000004.UINT
  DT_BOTTOM*           = 0x00000008.UINT
  DT_WORDBREAK*        = 0x00000010.UINT
  DT_SINGLELINE*       = 0x00000020.UINT
  DT_EXPANDTABS*       = 0x00000040.UINT
  DT_TABSTOP*          = 0x00000080.UINT
  DT_NOCLIP*           = 0x00000100.UINT
  DT_EXTERNALLEADING*  = 0x00000200.UINT
  DT_CALCRECT*         = 0x00000400.UINT
  DT_NOPREFIX*         = 0x00000800.UINT
  DT_INTERNAL*         = 0x00001000.UINT
  DT_EDITCONTROL*      = 0x00002000.UINT
  DT_PATH_ELLIPSIS*    = 0x00004000.UINT
  DT_END_ELLIPSIS*     = 0x00008000.UINT
  DT_MODIFYSTRING*     = 0x00010000.UINT
  DT_RTLREADING*       = 0x00020000.UINT
  DT_WORD_ELLIPSIS*    = 0x00040000.UINT
  DT_NOFULLWIDTHCHARBREAK* = 0x00080000.UINT
  DT_HIDEPREFIX*       = 0x00100000.UINT
  DT_PREFIXONLY*       = 0x00200000.UINT

# ============================================================
# Константы — меню (MF_*, TPM_*)
# ============================================================
const
  MF_INSERT*          = 0x00000000.UINT
  MF_CHANGE*          = 0x00000080.UINT
  MF_APPEND*          = 0x00000100.UINT
  MF_DELETE*          = 0x00000200.UINT
  MF_REMOVE*          = 0x00001000.UINT
  MF_BYCOMMAND*       = 0x00000000.UINT
  MF_BYPOSITION*      = 0x00000400.UINT
  MF_SEPARATOR*       = 0x00000800.UINT
  MF_ENABLED*         = 0x00000000.UINT
  MF_GRAYED*          = 0x00000001.UINT
  MF_DISABLED*        = 0x00000002.UINT
  MF_UNCHECKED*       = 0x00000000.UINT
  MF_CHECKED*         = 0x00000008.UINT
  MF_USECHECKBITMAPS* = 0x00000200.UINT
  MF_STRING*          = 0x00000000.UINT
  MF_BITMAP*          = 0x00000004.UINT
  MF_OWNERDRAW*       = 0x00000100.UINT
  MF_POPUP*           = 0x00000010.UINT
  MF_MENUBARBREAK*    = 0x00000020.UINT
  MF_MENUBREAK*       = 0x00000040.UINT
  MF_UNHILITE*        = 0x00000000.UINT
  MF_HILITE*          = 0x00000080.UINT
  MF_DEFAULT*         = 0x00001000.UINT
  MF_SYSMENU*         = 0x00002000.UINT
  MF_HELP*            = 0x00004000.UINT
  MF_RIGHTJUSTIFY*    = 0x00004000.UINT
  MF_MOUSESELECT*     = 0x00008000.UINT

  TPM_LEFTBUTTON*      = 0x0000.UINT
  TPM_RIGHTBUTTON*     = 0x0002.UINT
  TPM_LEFTALIGN*       = 0x0000.UINT
  TPM_CENTERALIGN*     = 0x0004.UINT
  TPM_RIGHTALIGN*      = 0x0008.UINT
  TPM_TOPALIGN*        = 0x0000.UINT
  TPM_VCENTERALIGN*    = 0x0010.UINT
  TPM_BOTTOMALIGN*     = 0x0020.UINT
  TPM_NONOTIFY*        = 0x0080.UINT
  TPM_RETURNCMD*       = 0x0100.UINT
  TPM_RECURSE*         = 0x0001.UINT
  TPM_HORPOSANIMATION* = 0x0400.UINT
  TPM_HORNEGANIMATION* = 0x0800.UINT
  TPM_VERPOSANIMATION* = 0x1000.UINT
  TPM_VERNEGANIMATION* = 0x2000.UINT
  TPM_NOANIMATION*     = 0x4000.UINT
  TPM_LAYOUTRTL*       = 0x8000.UINT
  TPM_WORKAREA*        = 0x10000.UINT

# ============================================================
# Константы — SC_* (системные команды WM_SYSCOMMAND)
# ============================================================
const
  SC_SIZE*         = 0xF000.UINT
  SC_MOVE*         = 0xF010.UINT
  SC_MINIMIZE*     = 0xF020.UINT
  SC_MAXIMIZE*     = 0xF030.UINT
  SC_NEXTWINDOW*   = 0xF040.UINT
  SC_PREVWINDOW*   = 0xF050.UINT
  SC_CLOSE*        = 0xF060.UINT
  SC_VSCROLL*      = 0xF070.UINT
  SC_HSCROLL*      = 0xF080.UINT
  SC_MOUSEMENU*    = 0xF090.UINT
  SC_KEYMENU*      = 0xF100.UINT
  SC_ARRANGE*      = 0xF110.UINT
  SC_RESTORE*      = 0xF120.UINT
  SC_TASKLIST*     = 0xF130.UINT
  SC_SCREENSAVE*   = 0xF140.UINT
  SC_HOTKEY*       = 0xF150.UINT
  SC_DEFAULT*      = 0xF160.UINT
  SC_MONITORPOWER* = 0xF170.UINT
  SC_CONTEXTHELP*  = 0xF180.UINT
  SC_SEPARATOR*    = 0xF00F.UINT

# ============================================================
# Константы — виртуальные клавиши (VK_*)
# ============================================================
const
  VK_LBUTTON*     = 0x01.INT
  VK_RBUTTON*     = 0x02.INT
  VK_CANCEL*      = 0x03.INT
  VK_MBUTTON*     = 0x04.INT
  VK_XBUTTON1*    = 0x05.INT
  VK_XBUTTON2*    = 0x06.INT
  VK_BACK*        = 0x08.INT
  VK_TAB*         = 0x09.INT
  VK_CLEAR*       = 0x0C.INT
  VK_RETURN*      = 0x0D.INT
  VK_SHIFT*       = 0x10.INT
  VK_CONTROL*     = 0x11.INT
  VK_MENU*        = 0x12.INT
  VK_PAUSE*       = 0x13.INT
  VK_CAPITAL*     = 0x14.INT
  VK_KANA*        = 0x15.INT
  VK_HANGUL*      = 0x15.INT
  VK_IME_ON*      = 0x16.INT
  VK_JUNJA*       = 0x17.INT
  VK_FINAL*       = 0x18.INT
  VK_HANJA*       = 0x19.INT
  VK_KANJI*       = 0x19.INT
  VK_IME_OFF*     = 0x1A.INT
  VK_ESCAPE*      = 0x1B.INT
  VK_CONVERT*     = 0x1C.INT
  VK_NONCONVERT*  = 0x1D.INT
  VK_ACCEPT*      = 0x1E.INT
  VK_MODECHANGE*  = 0x1F.INT
  VK_SPACE*       = 0x20.INT
  VK_PRIOR*       = 0x21.INT
  VK_NEXT*        = 0x22.INT
  VK_END*         = 0x23.INT
  VK_HOME*        = 0x24.INT
  VK_LEFT*        = 0x25.INT
  VK_UP*          = 0x26.INT
  VK_RIGHT*       = 0x27.INT
  VK_DOWN*        = 0x28.INT
  VK_SELECT*      = 0x29.INT
  VK_PRINT*       = 0x2A.INT
  VK_EXECUTE*     = 0x2B.INT
  VK_SNAPSHOT*    = 0x2C.INT
  VK_INSERT*      = 0x2D.INT
  VK_DELETE*      = 0x2E.INT
  VK_HELP*        = 0x2F.INT
  # Цифровые клавиши 0-9: 0x30-0x39
  # Буквенные клавиши A-Z: 0x41-0x5A
  VK_LWIN*        = 0x5B.INT
  VK_RWIN*        = 0x5C.INT
  VK_APPS*        = 0x5D.INT
  VK_SLEEP*       = 0x5F.INT
  VK_NUMPAD0*     = 0x60.INT
  VK_NUMPAD1*     = 0x61.INT
  VK_NUMPAD2*     = 0x62.INT
  VK_NUMPAD3*     = 0x63.INT
  VK_NUMPAD4*     = 0x64.INT
  VK_NUMPAD5*     = 0x65.INT
  VK_NUMPAD6*     = 0x66.INT
  VK_NUMPAD7*     = 0x67.INT
  VK_NUMPAD8*     = 0x68.INT
  VK_NUMPAD9*     = 0x69.INT
  VK_MULTIPLY*    = 0x6A.INT
  VK_ADD*         = 0x6B.INT
  VK_SEPARATOR*   = 0x6C.INT
  VK_SUBTRACT*    = 0x6D.INT
  VK_DECIMAL*     = 0x6E.INT
  VK_DIVIDE*      = 0x6F.INT
  VK_F1*          = 0x70.INT
  VK_F2*          = 0x71.INT
  VK_F3*          = 0x72.INT
  VK_F4*          = 0x73.INT
  VK_F5*          = 0x74.INT
  VK_F6*          = 0x75.INT
  VK_F7*          = 0x76.INT
  VK_F8*          = 0x77.INT
  VK_F9*          = 0x78.INT
  VK_F10*         = 0x79.INT
  VK_F11*         = 0x7A.INT
  VK_F12*         = 0x7B.INT
  VK_F13*         = 0x7C.INT
  VK_F14*         = 0x7D.INT
  VK_F15*         = 0x7E.INT
  VK_F16*         = 0x7F.INT
  VK_F17*         = 0x80.INT
  VK_F18*         = 0x81.INT
  VK_F19*         = 0x82.INT
  VK_F20*         = 0x83.INT
  VK_F21*         = 0x84.INT
  VK_F22*         = 0x85.INT
  VK_F23*         = 0x86.INT
  VK_F24*         = 0x87.INT
  VK_NUMLOCK*     = 0x90.INT
  VK_SCROLL*      = 0x91.INT
  VK_LSHIFT*      = 0xA0.INT
  VK_RSHIFT*      = 0xA1.INT
  VK_LCONTROL*    = 0xA2.INT
  VK_RCONTROL*    = 0xA3.INT
  VK_LMENU*       = 0xA4.INT
  VK_RMENU*       = 0xA5.INT
  VK_BROWSER_BACK*      = 0xA6.INT
  VK_BROWSER_FORWARD*   = 0xA7.INT
  VK_BROWSER_REFRESH*   = 0xA8.INT
  VK_BROWSER_STOP*      = 0xA9.INT
  VK_BROWSER_SEARCH*    = 0xAA.INT
  VK_BROWSER_FAVORITES* = 0xAB.INT
  VK_BROWSER_HOME*      = 0xAC.INT
  VK_VOLUME_MUTE*       = 0xAD.INT
  VK_VOLUME_DOWN*       = 0xAE.INT
  VK_VOLUME_UP*         = 0xAF.INT
  VK_MEDIA_NEXT_TRACK*  = 0xB0.INT
  VK_MEDIA_PREV_TRACK*  = 0xB1.INT
  VK_MEDIA_STOP*        = 0xB2.INT
  VK_MEDIA_PLAY_PAUSE*  = 0xB3.INT
  VK_LAUNCH_MAIL*       = 0xB4.INT
  VK_LAUNCH_MEDIA_SELECT* = 0xB5.INT
  VK_LAUNCH_APP1*       = 0xB6.INT
  VK_LAUNCH_APP2*       = 0xB7.INT
  VK_OEM_1*             = 0xBA.INT  # ; :
  VK_OEM_PLUS*          = 0xBB.INT  # = +
  VK_OEM_COMMA*         = 0xBC.INT  # , <
  VK_OEM_MINUS*         = 0xBD.INT  # - _
  VK_OEM_PERIOD*        = 0xBE.INT  # . >
  VK_OEM_2*             = 0xBF.INT  # / ?
  VK_OEM_3*             = 0xC0.INT  # ` ~
  VK_OEM_4*             = 0xDB.INT  # [ {
  VK_OEM_5*             = 0xDC.INT  # \ |
  VK_OEM_6*             = 0xDD.INT  # ] }
  VK_OEM_7*             = 0xDE.INT  # ' "
  VK_OEM_8*             = 0xDF.INT
  VK_OEM_102*           = 0xE2.INT
  VK_PROCESSKEY*        = 0xE5.INT
  VK_PACKET*            = 0xE7.INT
  VK_ATTN*              = 0xF6.INT
  VK_CRSEL*             = 0xF7.INT
  VK_EXSEL*             = 0xF8.INT
  VK_EREOF*             = 0xF9.INT
  VK_PLAY*              = 0xFA.INT
  VK_ZOOM*              = 0xFB.INT
  VK_NONAME*            = 0xFC.INT
  VK_PA1*               = 0xFD.INT
  VK_OEM_CLEAR*         = 0xFE.INT

  # Hot key модификаторы
  MOD_ALT*      = 0x0001.UINT
  MOD_CONTROL*  = 0x0002.UINT
  MOD_SHIFT*    = 0x0004.UINT
  MOD_WIN*      = 0x0008.UINT
  MOD_NOREPEAT* = 0x4000.UINT

# ============================================================
# Константы — буфер обмена (CF_*)
# ============================================================
const
  CF_TEXT*            = 1.UINT
  CF_BITMAP*          = 2.UINT
  CF_METAFILEPICT*    = 3.UINT
  CF_SYLK*            = 4.UINT
  CF_DIF*             = 5.UINT
  CF_TIFF*            = 6.UINT
  CF_OEMTEXT*         = 7.UINT
  CF_DIB*             = 8.UINT
  CF_PALETTE*         = 9.UINT
  CF_PENDATA*         = 10.UINT
  CF_RIFF*            = 11.UINT
  CF_WAVE*            = 12.UINT
  CF_UNICODETEXT*     = 13.UINT
  CF_ENHMETAFILE*     = 14.UINT
  CF_HDROP*           = 15.UINT
  CF_LOCALE*          = 16.UINT
  CF_DIBV5*           = 17.UINT
  CF_OWNERDISPLAY*    = 0x0080.UINT
  CF_DSPTEXT*         = 0x0081.UINT
  CF_DSPBITMAP*       = 0x0082.UINT
  CF_DSPMETAFILEPICT* = 0x0083.UINT
  CF_DSPENHMETAFILE*  = 0x008E.UINT
  CF_PRIVATEFIRST*    = 0x0200.UINT
  CF_PRIVATELAST*     = 0x02FF.UINT
  CF_GDIOBJFIRST*     = 0x0300.UINT
  CF_GDIOBJLAST*      = 0x03FF.UINT

# ============================================================
# Константы — монитор (MONITOR_*)
# ============================================================
const
  MONITOR_DEFAULTTONULL*    = 0x00000000.DWORD
  MONITOR_DEFAULTTOPRIMARY* = 0x00000001.DWORD
  MONITOR_DEFAULTTONEAREST* = 0x00000002.DWORD

# ============================================================
# Константы — TrackMouseEvent (TME_*)
# ============================================================
const
  TME_HOVER*     = 0x00000001.DWORD
  TME_LEAVE*     = 0x00000002.DWORD
  TME_NONCLIENT* = 0x00000010.DWORD
  TME_QUERY*     = 0x40000000.DWORD
  TME_CANCEL*    = 0x80000000.DWORD
  HOVER_DEFAULT* = 0xFFFFFFFF.DWORD

# ============================================================
# Константы — DPI Awareness
# ============================================================
const
  DPI_AWARENESS_CONTEXT_UNAWARE*              = cast[HANDLE](-1)
  DPI_AWARENESS_CONTEXT_SYSTEM_AWARE*         = cast[HANDLE](-2)
  DPI_AWARENESS_CONTEXT_PER_MONITOR_AWARE*    = cast[HANDLE](-3)
  DPI_AWARENESS_CONTEXT_PER_MONITOR_AWARE_V2* = cast[HANDLE](-4)
  DPI_AWARENESS_CONTEXT_UNAWARE_GDISCALED*    = cast[HANDLE](-5)

  USER_DEFAULT_SCREEN_DPI* = 96.INT

# ============================================================
# Константы — AnimateWindow (AW_*)
# ============================================================
const
  AW_SLIDE*        = 0x00040000.DWORD
  AW_ACTIVATE*     = 0x00020000.DWORD
  AW_BLEND*        = 0x00080000.DWORD
  AW_HIDE*         = 0x00010000.DWORD
  AW_CENTER*       = 0x00000010.DWORD
  AW_HOR_POSITIVE* = 0x00000001.DWORD
  AW_HOR_NEGATIVE* = 0x00000002.DWORD
  AW_VER_POSITIVE* = 0x00000004.DWORD
  AW_VER_NEGATIVE* = 0x00000008.DWORD

# ============================================================
# Константы — ExitWindowsEx (EWX_*)
# ============================================================
const
  EWX_LOGOFF*          = 0x00000000.UINT
  EWX_SHUTDOWN*        = 0x00000001.UINT
  EWX_REBOOT*          = 0x00000002.UINT
  EWX_FORCE*           = 0x00000004.UINT
  EWX_POWEROFF*        = 0x00000008.UINT
  EWX_FORCEIFHUNG*     = 0x00000010.UINT
  EWX_QUICKRESOLVE*    = 0x00000020.UINT
  EWX_RESTARTAPPS*     = 0x00000040.UINT
  EWX_HYBRID_SHUTDOWN* = 0x00400000.UINT
  EWX_BOOTOPTIONS*     = 0x01000000.UINT

# ============================================================
# Константы — FlashWindowEx (FLASHW_*)
# ============================================================
const
  FLASHW_STOP*      = 0.DWORD
  FLASHW_CAPTION*   = 0x00000001.DWORD
  FLASHW_TRAY*      = 0x00000002.DWORD
  FLASHW_ALL*       = FLASHW_CAPTION or FLASHW_TRAY
  FLASHW_TIMER*     = 0x00000004.DWORD
  FLASHW_TIMERNOFG* = 0x0000000C.DWORD

# ============================================================
# Константы — SendInput (INPUT_*, KEYEVENTF_*, MOUSEEVENTF_*)
# ============================================================
const
  INPUT_MOUSE*    = 0.DWORD
  INPUT_KEYBOARD* = 1.DWORD
  INPUT_HARDWARE* = 2.DWORD

  KEYEVENTF_EXTENDEDKEY* = 0x0001.DWORD
  KEYEVENTF_KEYUP*       = 0x0002.DWORD
  KEYEVENTF_UNICODE*     = 0x0004.DWORD
  KEYEVENTF_SCANCODE*    = 0x0008.DWORD

  MOUSEEVENTF_MOVE*            = 0x0001.DWORD
  MOUSEEVENTF_LEFTDOWN*        = 0x0002.DWORD
  MOUSEEVENTF_LEFTUP*          = 0x0004.DWORD
  MOUSEEVENTF_RIGHTDOWN*       = 0x0008.DWORD
  MOUSEEVENTF_RIGHTUP*         = 0x0010.DWORD
  MOUSEEVENTF_MIDDLEDOWN*      = 0x0020.DWORD
  MOUSEEVENTF_MIDDLEUP*        = 0x0040.DWORD
  MOUSEEVENTF_XDOWN*           = 0x0080.DWORD
  MOUSEEVENTF_XUP*             = 0x0100.DWORD
  MOUSEEVENTF_WHEEL*           = 0x0800.DWORD
  MOUSEEVENTF_HWHEEL*          = 0x1000.DWORD
  MOUSEEVENTF_MOVE_NOCOALESCE* = 0x2000.DWORD
  MOUSEEVENTF_VIRTUALDESK*     = 0x4000.DWORD
  MOUSEEVENTF_ABSOLUTE*        = 0x8000.DWORD

  ## Данные WM_MOUSEWHEEL / WM_MOUSEHWHEEL
  WHEEL_DELTA* = 120.INT

  ## Кнопки XBUTTON
  XBUTTON1* = 0x0001.WORD
  XBUTTON2* = 0x0002.WORD

# ============================================================
# Константы — ChangeWindowMessageFilterEx
# ============================================================
const
  MSGFLT_RESET*    = 0.DWORD
  MSGFLT_ALLOW*    = 1.DWORD
  MSGFLT_DISALLOW* = 2.DWORD

# ============================================================
# Константы — WA_ (WM_ACTIVATE параметры)
# ============================================================
const
  WA_INACTIVE*    = 0.UINT
  WA_ACTIVE*      = 1.UINT
  WA_CLICKACTIVE* = 2.UINT

# ============================================================
# Константы — GetAncestor флаги
# ============================================================
const
  GA_PARENT*    = 1.UINT
  GA_ROOT*      = 2.UINT
  GA_ROOTOWNER* = 3.UINT

# ============================================================
# Константы — RedrawWindow флаги (RDW_*)
# ============================================================
const
  RDW_INVALIDATE*      = 0x0001.UINT
  RDW_INTERNALPAINT*   = 0x0002.UINT
  RDW_ERASE*           = 0x0004.UINT
  RDW_VALIDATE*        = 0x0008.UINT
  RDW_NOINTERNALPAINT* = 0x0010.UINT
  RDW_NOERASE*         = 0x0020.UINT
  RDW_NOCHILDREN*      = 0x0040.UINT
  RDW_ALLCHILDREN*     = 0x0080.UINT
  RDW_UPDATENOW*       = 0x0100.UINT
  RDW_ERASENOW*        = 0x0200.UINT
  RDW_FRAME*           = 0x0400.UINT
  RDW_NOFRAME*         = 0x0800.UINT

# ============================================================
# Константы — LockSetForegroundWindow
# ============================================================
const
  LSFW_LOCK*   = 1.UINT
  LSFW_UNLOCK* = 2.UINT

# ============================================================
# Константы — Hook типы (WH_*)
# ============================================================
const
  WH_JOURNALRECORD*   = 0.INT
  WH_JOURNALPLAYBACK* = 1.INT
  WH_KEYBOARD*        = 2.INT
  WH_GETMESSAGE*      = 3.INT
  WH_CALLWNDPROC*     = 4.INT
  WH_CBT*             = 5.INT
  WH_SYSMSGFILTER*    = 6.INT
  WH_MOUSE*           = 7.INT
  WH_HARDWARE*        = 8.INT
  WH_DEBUG*           = 9.INT
  WH_SHELL*           = 10.INT
  WH_FOREGROUNDIDLE*  = 11.INT
  WH_CALLWNDPROCRET*  = 12.INT
  WH_KEYBOARD_LL*     = 13.INT
  WH_MOUSE_LL*        = 14.INT

# ============================================================
# Константы — GDI: типы технологий устройств (GetDeviceCaps TECHNOLOGY)
# ============================================================
const
  DT_PLOTTER*    = 0.INT
  DT_RASDISPLAY* = 1.INT
  DT_RASPRINTER* = 2.INT
  DT_RASCAMERA*  = 3.INT
  DT_CHARSTREAM* = 4.INT
  DT_METAFILE*   = 5.INT
  DT_DISPFILE*   = 6.INT

# ============================================================
# Константы — GDI: шрифты — начертание (FW_*)
# ============================================================
const
  FW_DONTCARE*   = 0.INT
  FW_THIN*       = 100.INT
  FW_EXTRALIGHT* = 200.INT
  FW_LIGHT*      = 300.INT
  FW_NORMAL*     = 400.INT
  FW_MEDIUM*     = 500.INT
  FW_SEMIBOLD*   = 600.INT
  FW_BOLD*       = 700.INT
  FW_EXTRABOLD*  = 800.INT
  FW_HEAVY*      = 900.INT
  FW_ULTRALIGHT* = FW_EXTRALIGHT
  FW_REGULAR*    = FW_NORMAL
  FW_DEMIBOLD*   = FW_SEMIBOLD
  FW_ULTRABOLD*  = FW_EXTRABOLD
  FW_BLACK*      = FW_HEAVY

# ============================================================
# Константы — GDI: кодовые страницы шрифтов (..CHARSET)
# ============================================================
const
  ANSI_CHARSET*        = 0.BYTE
  DEFAULT_CHARSET*     = 1.BYTE
  SYMBOL_CHARSET*      = 2.BYTE
  MAC_CHARSET*         = 77.BYTE
  SHIFTJIS_CHARSET*    = 128.BYTE
  HANGEUL_CHARSET*     = 129.BYTE
  HANGUL_CHARSET*      = 129.BYTE
  JOHAB_CHARSET*       = 130.BYTE
  GB2312_CHARSET*      = 134.BYTE
  CHINESEBIG5_CHARSET* = 136.BYTE
  GREEK_CHARSET*       = 161.BYTE
  TURKISH_CHARSET*     = 162.BYTE
  VIETNAMESE_CHARSET*  = 163.BYTE
  HEBREW_CHARSET*      = 177.BYTE
  ARABIC_CHARSET*      = 178.BYTE
  BALTIC_CHARSET*      = 186.BYTE
  RUSSIAN_CHARSET*     = 204.BYTE
  THAI_CHARSET*        = 222.BYTE
  EASTEUROPE_CHARSET*  = 238.BYTE
  OEM_CHARSET*         = 255.BYTE

# ============================================================
# Константы — GDI: точность вывода шрифта (OUT_*_PRECIS)
# ============================================================
const
  OUT_DEFAULT_PRECIS*        = 0.BYTE
  OUT_STRING_PRECIS*         = 1.BYTE
  OUT_CHARACTER_PRECIS*      = 2.BYTE
  OUT_STROKE_PRECIS*         = 3.BYTE
  OUT_TT_PRECIS*             = 4.BYTE
  OUT_DEVICE_PRECIS*         = 5.BYTE
  OUT_RASTER_PRECIS*         = 6.BYTE
  OUT_TT_ONLY_PRECIS*        = 7.BYTE
  OUT_OUTLINE_PRECIS*        = 8.BYTE
  OUT_SCREEN_OUTLINE_PRECIS* = 9.BYTE
  OUT_PS_ONLY_PRECIS*        = 10.BYTE

# ============================================================
# Константы — GDI: точность отсечения шрифта (CLIP_*_PRECIS)
# ============================================================
const
  CLIP_DEFAULT_PRECIS*   = 0.BYTE
  CLIP_CHARACTER_PRECIS* = 1.BYTE
  CLIP_STROKE_PRECIS*    = 2.BYTE
  CLIP_MASK*             = 0x0F.BYTE
  CLIP_LH_ANGLES*        = 0x10.BYTE
  CLIP_TT_ALWAYS*        = 0x20.BYTE
  CLIP_DFA_DISABLE*      = 0x40.BYTE
  CLIP_EMBEDDED*         = 0x80.BYTE

# ============================================================
# Константы — GDI: качество шрифта (*_QUALITY)
# ============================================================
const
  DEFAULT_QUALITY*           = 0.BYTE
  DRAFT_QUALITY*             = 1.BYTE
  PROOF_QUALITY*             = 2.BYTE
  NONANTIALIASED_QUALITY*    = 3.BYTE
  ANTIALIASED_QUALITY*       = 4.BYTE
  CLEARTYPE_QUALITY*         = 5.BYTE
  CLEARTYPE_NATURAL_QUALITY* = 6.BYTE

# ============================================================
# Константы — GDI: шаг и семейство шрифта (PITCH_*, FF_*)
# ============================================================
const
  DEFAULT_PITCH*  = 0.BYTE
  FIXED_PITCH*    = 1.BYTE
  VARIABLE_PITCH* = 2.BYTE
  MONO_FONT*      = 8.BYTE
  FF_DONTCARE*    = 0x00.BYTE
  FF_ROMAN*       = 0x10.BYTE
  FF_SWISS*       = 0x20.BYTE
  FF_MODERN*      = 0x30.BYTE
  FF_SCRIPT*      = 0x40.BYTE
  FF_DECORATIVE*  = 0x50.BYTE

# ============================================================
# Константы — GDI: GetGlyphOutline формат (GGO_*)
# ============================================================
const
  GGO_METRICS*      = 0.UINT
  GGO_BITMAP*       = 1.UINT
  GGO_NATIVE*       = 2.UINT
  GGO_BEZIER*       = 3.UINT
  GGO_GRAY2_BITMAP* = 4.UINT
  GGO_GRAY4_BITMAP* = 5.UINT
  GGO_GRAY8_BITMAP* = 6.UINT
  GGO_GLYPH_INDEX*  = 0x0080.UINT
  GGO_UNHINTED*     = 0x0100.UINT
  GGO_ERROR*        = cast[DWORD](0xFFFFFFFF)

# ============================================================
# Константы — GDI: AlphaBlend (AC_*)
# ============================================================
const
  AC_SRC_OVER*  = 0x00.BYTE
  AC_SRC_ALPHA* = 0x01.BYTE

# ============================================================
# Константы — GDI: GradientFill режимы (GRADIENT_FILL_*)
# ============================================================
const
  GRADIENT_FILL_RECT_H*   = 0x00000000.ULONG
  GRADIENT_FILL_RECT_V*   = 0x00000001.ULONG
  GRADIENT_FILL_TRIANGLE* = 0x00000002.ULONG
  GRADIENT_FILL_OP_FLAG*  = 0x000000FF.ULONG

# ============================================================
# Константы — GDI: флаги Layout (LAYOUT_*)
# ============================================================
const
  LAYOUT_RTL*                          = 0x00000001.DWORD
  LAYOUT_BTT*                          = 0x00000002.DWORD
  LAYOUT_VBH*                          = 0x00000004.DWORD
  LAYOUT_ORIENTATIONMASK*              = 0x00000007.DWORD
  LAYOUT_BITMAPORIENTATIONPRESERVED*   = 0x00000008.DWORD

# ============================================================
# Константы — GDI: флаги AddFontResourceEx (FR_*)
# ============================================================
const
  FR_PRIVATE*  = 0x10.DWORD
  FR_NOT_ENUM* = 0x20.DWORD

# ============================================================
# Константы — GDI: флаги PIXELFORMATDESCRIPTOR (PFD_*)
# ============================================================
const
  PFD_SINGLEBUFFER*          = 0x00000000.DWORD
  PFD_DOUBLEBUFFER*          = 0x00000001.DWORD
  PFD_STEREO*                = 0x00000002.DWORD
  PFD_DRAW_TO_WINDOW*        = 0x00000004.DWORD
  PFD_DRAW_TO_BITMAP*        = 0x00000008.DWORD
  PFD_SUPPORT_GDI*           = 0x00000010.DWORD
  PFD_SUPPORT_OPENGL*        = 0x00000020.DWORD
  PFD_GENERIC_FORMAT*        = 0x00000040.DWORD
  PFD_NEED_PALETTE*          = 0x00000080.DWORD
  PFD_NEED_SYSTEM_PALETTE*   = 0x00000100.DWORD
  PFD_SWAP_EXCHANGE*         = 0x00000200.DWORD
  PFD_SWAP_COPY*             = 0x00000400.DWORD
  PFD_SWAP_LAYER_BUFFERS*    = 0x00000800.DWORD
  PFD_GENERIC_ACCELERATED*   = 0x00001000.DWORD
  PFD_SUPPORT_DIRECTDRAW*    = 0x00002000.DWORD
  PFD_DIRECT3D_ACCELERATED*  = 0x00004000.DWORD
  PFD_SUPPORT_COMPOSITION*   = 0x00008000.DWORD
  PFD_DEPTH_DONTCARE*        = 0x20000000.DWORD
  PFD_DOUBLEBUFFER_DONTCARE* = 0x40000000.DWORD
  PFD_STEREO_DONTCARE*       = 0x80000000.DWORD
  PFD_TYPE_RGBA*             = 0.BYTE
  PFD_TYPE_COLORINDEX*       = 1.BYTE
  PFD_MAIN_PLANE*            = 0.BYTE
  PFD_OVERLAY_PLANE*         = 1.BYTE
  PFD_UNDERLAY_PLANE*        = cast[BYTE](255)  # -1

# ============================================================
# Константы — GDI: флаги EnumFontFamiliesEx (типы шрифтов)
# ============================================================
const
  RASTER_FONTTYPE*   = 0x0001.DWORD
  DEVICE_FONTTYPE*   = 0x0002.DWORD
  TRUETYPE_FONTTYPE* = 0x0004.DWORD

# ============================================================
# Константы — IDC курсоры и IDI иконки
# ============================================================
const
  IDC_ARROW*       = cast[LPCWSTR](32512)
  IDC_IBEAM*       = cast[LPCWSTR](32513)
  IDC_WAIT*        = cast[LPCWSTR](32514)
  IDC_CROSS*       = cast[LPCWSTR](32515)
  IDC_UPARROW*     = cast[LPCWSTR](32516)
  IDC_SIZENWSE*    = cast[LPCWSTR](32642)
  IDC_SIZENESW*    = cast[LPCWSTR](32643)
  IDC_SIZEWE*      = cast[LPCWSTR](32644)
  IDC_SIZENS*      = cast[LPCWSTR](32645)
  IDC_SIZEALL*     = cast[LPCWSTR](32646)
  IDC_NO*          = cast[LPCWSTR](32648)
  IDC_HAND*        = cast[LPCWSTR](32649)
  IDC_APPSTARTING* = cast[LPCWSTR](32650)
  IDC_HELP*        = cast[LPCWSTR](32651)
  IDC_PIN*         = cast[LPCWSTR](32671)
  IDC_PERSON*      = cast[LPCWSTR](32672)

  IDI_APPLICATION* = cast[LPCWSTR](32512)
  IDI_HAND*        = cast[LPCWSTR](32513)
  IDI_QUESTION*    = cast[LPCWSTR](32514)
  IDI_EXCLAMATION* = cast[LPCWSTR](32515)
  IDI_ASTERISK*    = cast[LPCWSTR](32516)
  IDI_WINLOGO*     = cast[LPCWSTR](32517)
  IDI_SHIELD*      = cast[LPCWSTR](32518)
  IDI_WARNING*     = IDI_EXCLAMATION
  IDI_ERROR*       = IDI_HAND
  IDI_INFORMATION* = IDI_ASTERISK

# ============================================================
# Константы — ScrollBar (SB_*, SIF_*)
# ============================================================
const
  SB_LINEUP*        = 0.INT
  SB_LINELEFT*      = 0.INT
  SB_LINEDOWN*      = 1.INT
  SB_LINERIGHT*     = 1.INT
  SB_PAGEUP*        = 2.INT
  SB_PAGELEFT*      = 2.INT
  SB_PAGEDOWN*      = 3.INT
  SB_PAGERIGHT*     = 3.INT
  SB_THUMBPOSITION* = 4.INT
  SB_THUMBTRACK*    = 5.INT
  SB_TOP*           = 6.INT
  SB_LEFT*          = 6.INT
  SB_BOTTOM*        = 7.INT
  SB_RIGHT*         = 7.INT
  SB_ENDSCROLL*     = 8.INT
  SB_HORZ*          = 0.INT
  SB_VERT*          = 1.INT
  SB_CTL*           = 2.INT
  SB_BOTH*          = 3.INT
  SIF_RANGE*        = 0x0001.UINT
  SIF_PAGE*         = 0x0002.UINT
  SIF_POS*          = 0x0004.UINT
  SIF_DISABLENOSCROLL* = 0x0008.UINT
  SIF_TRACKPOS*     = 0x0010.UINT
  SIF_ALL*          = SIF_RANGE or SIF_PAGE or SIF_POS or SIF_TRACKPOS

# ============================================================
# Константы — Layered window (LWA_*, ULW_*)
# ============================================================
const
  LWA_COLORKEY* = 0x00000001.DWORD
  LWA_ALPHA*    = 0x00000002.DWORD
  ULW_COLORKEY* = 0x00000001.DWORD
  ULW_ALPHA*    = 0x00000002.DWORD
  ULW_OPAQUE*   = 0x00000004.DWORD

# ============================================================
# Константы — GetWindowLongPtr индексы (GWL_*, GWLP_*, GCL_*)
# ============================================================
const
  GWL_WNDPROC*       = -4.INT
  GWL_HINSTANCE*     = -6.INT
  GWL_HWNDPARENT*    = -8.INT
  GWL_STYLE*         = -16.INT
  GWL_EXSTYLE*       = -20.INT
  GWL_USERDATA*      = -21.INT
  GWL_ID*            = -12.INT
  GCL_MENUNAME*      = -8.INT
  GCL_HBRBACKGROUND* = -10.INT
  GCL_HCURSOR*       = -12.INT
  GCL_HICON*         = -14.INT
  GCL_HMODULE*       = -16.INT
  GCL_WNDPROC*       = -24.INT
  GCL_STYLE*         = -26.INT
  GCL_HICONSM*       = -34.INT
  GWLP_WNDPROC*      = GWL_WNDPROC
  GWLP_HINSTANCE*    = GWL_HINSTANCE
  GWLP_HWNDPARENT*   = GWL_HWNDPARENT
  GWLP_USERDATA*     = GWL_USERDATA
  GWLP_ID*           = GWL_ID

# ============================================================
# Константы — GetWindow команды (GW_*)
# ============================================================
const
  GW_HWNDFIRST*    = 0.UINT
  GW_HWNDLAST*     = 1.UINT
  GW_HWNDNEXT*     = 2.UINT
  GW_HWNDPREV*     = 3.UINT
  GW_OWNER*        = 4.UINT
  GW_CHILD*        = 5.UINT
  GW_ENABLEDPOPUP* = 6.UINT

# ============================================================
# Константы — PeekMessage (PM_*) и SendMessageTimeout (SMTO_*)
# ============================================================
const
  PM_NOREMOVE* = 0x0000.UINT
  PM_REMOVE*   = 0x0001.UINT
  PM_NOYIELD*  = 0x0002.UINT

  SMTO_NORMAL*             = 0x0000.UINT
  SMTO_BLOCK*              = 0x0001.UINT
  SMTO_ABORTIFHUNG*        = 0x0002.UINT
  SMTO_NOTIMEOUTIFNOTHUNG* = 0x0008.UINT
  SMTO_ERRORONEXIT*        = 0x0020.UINT

# ============================================================
# Константы — Common Controls init (ICC_*)
# ============================================================
const
  ICC_LISTVIEW_CLASSES*   = 0x00000001.DWORD
  ICC_TREEVIEW_CLASSES*   = 0x00000002.DWORD
  ICC_BAR_CLASSES*        = 0x00000004.DWORD
  ICC_TAB_CLASSES*        = 0x00000008.DWORD
  ICC_UPDOWN_CLASS*       = 0x00000010.DWORD
  ICC_PROGRESS_CLASS*     = 0x00000020.DWORD
  ICC_HOTKEY_CLASS*       = 0x00000040.DWORD
  ICC_ANIMATE_CLASS*      = 0x00000080.DWORD
  ICC_WIN95_CLASSES*      = 0x000000FF.DWORD
  ICC_DATE_CLASSES*       = 0x00000100.DWORD
  ICC_USEREX_CLASSES*     = 0x00000200.DWORD
  ICC_COOL_CLASSES*       = 0x00000400.DWORD
  ICC_INTERNET_CLASSES*   = 0x00000800.DWORD
  ICC_PAGESCROLLER_CLASS* = 0x00001000.DWORD
  ICC_NATIVEFNTCTL_CLASS* = 0x00002000.DWORD
  ICC_STANDARD_CLASSES*   = 0x00004000.DWORD
  ICC_LINK_CLASS*         = 0x00008000.DWORD

# ============================================================
# Константы — ListView уведомления (LVN_*)
# ============================================================
const
  LVN_FIRST*               = cast[UINT](0 - 100)
  LVN_ITEMCHANGING*        = cast[UINT](LVN_FIRST - 0)
  LVN_ITEMCHANGED*         = cast[UINT](LVN_FIRST - 1)
  LVN_INSERTITEM*          = cast[UINT](LVN_FIRST - 2)
  LVN_DELETEITEM*          = cast[UINT](LVN_FIRST - 3)
  LVN_DELETEALLITEMS*      = cast[UINT](LVN_FIRST - 4)
  LVN_BEGINLABELEDITW*     = cast[UINT](LVN_FIRST - 75)
  LVN_ENDLABELEDITW*       = cast[UINT](LVN_FIRST - 76)
  LVN_COLUMNCLICK*         = cast[UINT](LVN_FIRST - 8)
  LVN_BEGINDRAG*           = cast[UINT](LVN_FIRST - 9)
  LVN_BEGINRDRAG*          = cast[UINT](LVN_FIRST - 11)
  LVN_GETDISPINFOW*        = cast[UINT](LVN_FIRST - 77)
  LVN_SETDISPINFOW*        = cast[UINT](LVN_FIRST - 78)
  LVN_KEYDOWN*             = cast[UINT](LVN_FIRST - 55)
  LVN_MARQUEEBEGIN*        = cast[UINT](LVN_FIRST - 56)
  LVN_GETINFOTIPW*         = cast[UINT](LVN_FIRST - 58)
  LVN_INCREMENTALSEARCHW*  = cast[UINT](LVN_FIRST - 63)
  LVN_COLUMNDROPDOWN*      = cast[UINT](LVN_FIRST - 64)
  LVN_COLUMNOVERFLOWCLICK* = cast[UINT](LVN_FIRST - 66)
  LVN_BEGINSCROLL*         = cast[UINT](LVN_FIRST - 80)
  LVN_ENDSCROLL*           = cast[UINT](LVN_FIRST - 81)
  LVN_LINKCLICK*           = cast[UINT](LVN_FIRST - 84)
  LVN_GETEMPTYMARKUP*      = cast[UINT](LVN_FIRST - 87)

# ============================================================
# Константы — TreeView уведомления (TVN_*)
# ============================================================
const
  TVN_FIRST*           = cast[UINT](0 - 400)
  TVN_SELCHANGINGW*    = cast[UINT](TVN_FIRST - 50)
  TVN_SELCHANGEDW*     = cast[UINT](TVN_FIRST - 51)
  TVN_GETDISPINFOW*    = cast[UINT](TVN_FIRST - 52)
  TVN_SETDISPINFOW*    = cast[UINT](TVN_FIRST - 53)
  TVN_ITEMEXPANDINGW*  = cast[UINT](TVN_FIRST - 54)
  TVN_ITEMEXPANDEDW*   = cast[UINT](TVN_FIRST - 55)
  TVN_BEGINDRAGNW*     = cast[UINT](TVN_FIRST - 56)
  TVN_BEGINRDRAGNW*    = cast[UINT](TVN_FIRST - 57)
  TVN_DELETITEMW*      = cast[UINT](TVN_FIRST - 58)
  TVN_BEGINLABELEDITW* = cast[UINT](TVN_FIRST - 59)
  TVN_ENDLABELEDITW*   = cast[UINT](TVN_FIRST - 60)
  TVN_KEYDOWN*         = cast[UINT](TVN_FIRST - 12)
  TVN_GETINFOTIPW*     = cast[UINT](TVN_FIRST - 64)
  TVN_SINGLEEXPAND*    = cast[UINT](TVN_FIRST - 15)
  TVN_ITEMCHANGINGW*   = cast[UINT](TVN_FIRST - 17)
  TVN_ITEMCHANGEDW*    = cast[UINT](TVN_FIRST - 19)
  TVN_ASYNCDRAW*       = cast[UINT](TVN_FIRST - 20)

# ============================================================
# Константы — Tab Control уведомления (TCN_*)
# ============================================================
const
  TCN_FIRST*       = cast[UINT](0 - 550)
  TCN_KEYDOWN*     = cast[UINT](TCN_FIRST - 0)
  TCN_SELCHANGE*   = cast[UINT](TCN_FIRST - 1)
  TCN_SELCHANGING* = cast[UINT](TCN_FIRST - 2)
  TCN_GETOBJECT*   = cast[UINT](TCN_FIRST - 3)
  TCN_FOCUSCHANGE* = cast[UINT](TCN_FIRST - 4)

# ============================================================
# Константы — GDI: Stock objects
# ============================================================
const
  WHITE_BRUSH*         = 0.INT
  LTGRAY_BRUSH*        = 1.INT
  GRAY_BRUSH*          = 2.INT
  DKGRAY_BRUSH*        = 3.INT
  BLACK_BRUSH*         = 4.INT
  NULL_BRUSH*          = 5.INT
  HOLLOW_BRUSH*        = NULL_BRUSH
  WHITE_PEN*           = 6.INT
  BLACK_PEN*           = 7.INT
  NULL_PEN*            = 8.INT
  OEM_FIXED_FONT*      = 10.INT
  ANSI_FIXED_FONT*     = 11.INT
  ANSI_VAR_FONT*       = 12.INT
  SYSTEM_FONT*         = 13.INT
  DEVICE_DEFAULT_FONT* = 14.INT
  DEFAULT_PALETTE*     = 15.INT
  SYSTEM_FIXED_FONT*   = 16.INT
  DEFAULT_GUI_FONT*    = 17.INT
  DC_BRUSH*            = 18.INT
  DC_PEN*              = 19.INT

# ============================================================
# Константы — GDI: Raster operations
# ============================================================
const
  R2_BLACK*       = 1.INT
  R2_NOTMERGEPEN* = 2.INT
  R2_MASKNOTPEN*  = 3.INT
  R2_NOTCOPYPEN*  = 4.INT
  R2_MASKPENNOT*  = 5.INT
  R2_NOT*         = 6.INT
  R2_XORPEN*      = 7.INT
  R2_NOTMASKPEN*  = 8.INT
  R2_MASKPEN*     = 9.INT
  R2_NOTXORPEN*   = 10.INT
  R2_NOP*         = 11.INT
  R2_MERGENOTPEN* = 12.INT
  R2_COPYPEN*     = 13.INT
  R2_MERGEPENNOT* = 14.INT
  R2_MERGEPEN*    = 15.INT
  R2_WHITE*       = 16.INT

  SRCCOPY*        = 0x00CC0020.DWORD
  SRCPAINT*       = 0x00EE0086.DWORD
  SRCAND*         = 0x008800C6.DWORD
  SRCINVERT*      = 0x00660046.DWORD
  SRCERASE*       = 0x00440328.DWORD
  NOTSRCCOPY*     = 0x00330008.DWORD
  NOTSRCERASE*    = 0x001100A6.DWORD
  MERGECOPY*      = 0x00C000CA.DWORD
  MERGEPAINT*     = 0x00BB0226.DWORD
  PATCOPY*        = 0x00F00021.DWORD
  PATPAINT*       = 0x00FB0A09.DWORD
  PATINVERT*      = 0x005A0049.DWORD
  DSTINVERT*      = 0x00550009.DWORD
  BLACKNESS*      = 0x00000042.DWORD
  WHITENESS*      = 0x00FF0062.DWORD
  NOMIRRORBITMAP* = 0x80000000.DWORD
  CAPTUREBLT*     = 0x40000000.DWORD

# ============================================================
# Константы — GDI: Стили пера (PS_*)
# ============================================================
const
  PS_SOLID*         = 0.INT
  PS_DASH*          = 1.INT
  PS_DOT*           = 2.INT
  PS_DASHDOT*       = 3.INT
  PS_DASHDOTDOT*    = 4.INT
  PS_NULL*          = 5.INT
  PS_INSIDEFRAME*   = 6.INT
  PS_USERSTYLE*     = 7.INT
  PS_ALTERNATE*     = 8.INT
  PS_STYLE_MASK*    = 0x0000000F.INT
  PS_ENDCAP_ROUND*  = 0x00000000.INT
  PS_ENDCAP_SQUARE* = 0x00000100.INT
  PS_ENDCAP_FLAT*   = 0x00000200.INT
  PS_ENDCAP_MASK*   = 0x00000F00.INT
  PS_JOIN_ROUND*    = 0x00000000.INT
  PS_JOIN_BEVEL*    = 0x00001000.INT
  PS_JOIN_MITER*    = 0x00002000.INT
  PS_JOIN_MASK*     = 0x0000F000.INT
  PS_COSMETIC*      = 0x00000000.INT
  PS_GEOMETRIC*     = 0x00010000.INT
  PS_TYPE_MASK*     = 0x000F0000.INT

# ============================================================
# Константы — GDI: Стили кисти (BS_*) и штриховки (HS_*)
# ============================================================
const
  BS_SOLID*         = 0.UINT
  BS_NULL*          = 1.UINT
  BS_HOLLOW*        = BS_NULL
  BS_HATCHED*       = 2.UINT
  BS_PATTERN*       = 3.UINT
  BS_INDEXED*       = 4.UINT
  BS_DIBPATTERN*    = 5.UINT
  BS_DIBPATTERNPT*  = 6.UINT
  BS_PATTERN8X8*    = 7.UINT
  BS_DIBPATTERN8X8* = 8.UINT
  BS_MONOPATTERN*   = 9.UINT

  HS_HORIZONTAL* = 0.INT
  HS_VERTICAL*   = 1.INT
  HS_FDIAGONAL*  = 2.INT
  HS_BDIAGONAL*  = 3.INT
  HS_CROSS*      = 4.INT
  HS_DIAGCROSS*  = 5.INT

# ============================================================
# Константы — GDI: Выравнивание текста (TA_*)
# ============================================================
const
  TA_NOUPDATECP* = 0.UINT
  TA_UPDATECP*   = 1.UINT
  TA_LEFT*       = 0.UINT
  TA_RIGHT*      = 2.UINT
  TA_CENTER*     = 6.UINT
  TA_TOP*        = 0.UINT
  TA_BOTTOM*     = 8.UINT
  TA_BASELINE*   = 24.UINT
  TA_RTLREADING* = 256.UINT
  TA_MASK*       = TA_BASELINE + TA_CENTER + TA_UPDATECP + TA_RTLREADING

# ============================================================
# Константы — GDI: Фон (TRANSPARENT / OPAQUE)
# ============================================================
const
  TRANSPARENT* = 1.INT
  OPAQUE*      = 2.INT

# ============================================================
# Константы — GDI: GetDeviceCaps индексы
# ============================================================
const
  DRIVERVERSION*   = 0.INT
  TECHNOLOGY*      = 2.INT
  HORZSIZE*        = 4.INT
  VERTSIZE*        = 6.INT
  HORZRES*         = 8.INT
  VERTRES*         = 10.INT
  BITSPIXEL*       = 12.INT
  PLANES*          = 14.INT
  NUMBRUSHES*      = 16.INT
  NUMPENS*         = 18.INT
  NUMMARKERS*      = 20.INT
  NUMFONTS*        = 22.INT
  NUMCOLORS*       = 24.INT
  PDEVICESIZE*     = 26.INT
  CURVECAPS*       = 28.INT
  LINECAPS*        = 30.INT
  POLYGONALCAPS*   = 32.INT
  TEXTCAPS*        = 34.INT
  CLIPCAPS*        = 36.INT
  RASTERCAPS*      = 38.INT
  ASPECTX*         = 40.INT
  ASPECTY*         = 42.INT
  ASPECTXY*        = 44.INT
  LOGPIXELSX*      = 88.INT
  LOGPIXELSY*      = 90.INT
  SIZEPALETTE*     = 104.INT
  NUMRESERVED*     = 106.INT
  COLORRES*        = 108.INT
  PHYSICALWIDTH*   = 110.INT
  PHYSICALHEIGHT*  = 111.INT
  PHYSICALOFFSETX* = 112.INT
  PHYSICALOFFSETY* = 113.INT
  SCALINGFACTORX*  = 114.INT
  SCALINGFACTORY*  = 115.INT
  VREFRESH*        = 116.INT
  DESKTOPVERTRES*  = 117.INT
  DESKTOPHORZRES*  = 118.INT
  BLTALIGNMENT*    = 119.INT
  SHADEBLENDCAPS*  = 120.INT
  COLORMGMTCAPS*   = 121.INT

# ============================================================
# Константы — GDI: StretchBlt режимы
# ============================================================
const
  BLACKONWHITE*      = 1.INT
  WHITEONBLACK*      = 2.INT
  COLORONCOLOR*      = 3.INT
  HALFTONE*          = 4.INT
  MAXSTRETCHBLTMODE* = 4.INT

# ============================================================
# Константы — GDI: Регионы
# ============================================================
const
  RGN_AND*       = 1.INT
  RGN_OR*        = 2.INT
  RGN_XOR*       = 3.INT
  RGN_DIFF*      = 4.INT
  RGN_COPY*      = 5.INT
  NULLREGION*    = 1.INT
  SIMPLEREGION*  = 2.INT
  COMPLEXREGION* = 3.INT
  ERROR_RGN*     = 0.INT

# ============================================================
# Константы — GDI: Graphics mode
# ============================================================
const
  GM_COMPATIBLE* = 1.INT
  GM_ADVANCED*   = 2.INT

# ============================================================
# Константы — GDI: DrawEdge (BDR_*, EDGE_*, BF_*)
# ============================================================
const
  BDR_RAISEDOUTER* = 0x0001.UINT
  BDR_SUNKENOUTER* = 0x0002.UINT
  BDR_RAISEDINNER* = 0x0004.UINT
  BDR_SUNKENINNER* = 0x0008.UINT
  BDR_OUTER*       = BDR_RAISEDOUTER or BDR_SUNKENOUTER
  BDR_INNER*       = BDR_RAISEDINNER or BDR_SUNKENINNER
  BDR_RAISED*      = BDR_RAISEDOUTER or BDR_RAISEDINNER
  BDR_SUNKEN*      = BDR_SUNKENOUTER or BDR_SUNKENINNER
  EDGE_RAISED*     = BDR_RAISEDOUTER or BDR_RAISEDINNER
  EDGE_SUNKEN*     = BDR_SUNKENOUTER or BDR_SUNKENINNER
  EDGE_ETCHED*     = BDR_SUNKENOUTER or BDR_RAISEDINNER
  EDGE_BUMP*       = BDR_RAISEDOUTER or BDR_SUNKENINNER
  BF_LEFT*         = 0x0001.UINT
  BF_TOP*          = 0x0002.UINT
  BF_RIGHT*        = 0x0004.UINT
  BF_BOTTOM*       = 0x0008.UINT
  BF_TOPLEFT*      = BF_TOP or BF_LEFT
  BF_TOPRIGHT*     = BF_TOP or BF_RIGHT
  BF_BOTTOMLEFT*   = BF_BOTTOM or BF_LEFT
  BF_BOTTOMRIGHT*  = BF_BOTTOM or BF_RIGHT
  BF_RECT*         = BF_LEFT or BF_TOP or BF_RIGHT or BF_BOTTOM
  BF_DIAGONAL*     = 0x0010.UINT
  BF_MIDDLE*       = 0x0800.UINT
  BF_SOFT*         = 0x1000.UINT
  BF_ADJUST*       = 0x2000.UINT
  BF_FLAT*         = 0x4000.UINT
  BF_MONO*         = 0x8000.UINT

# ============================================================
# Константы — GDI: Режимы отображения (MM_*)
# ============================================================
const
  MM_TEXT*        = 1.INT
  MM_LOMETRIC*    = 2.INT
  MM_HIMETRIC*    = 3.INT
  MM_LOENGLISH*   = 4.INT
  MM_HIENGLISH*   = 5.INT
  MM_TWIPS*       = 6.INT
  MM_ISOTROPIC*   = 7.INT
  MM_ANISOTROPIC* = 8.INT

# ============================================================
# Константы — GDI: PolyFill, Arc
# ============================================================
const
  ALTERNATE* = 1.INT
  WINDING*   = 2.INT

  AD_COUNTERCLOCKWISE* = 1.INT
  AD_CLOCKWISE*        = 2.INT

# ============================================================
# Константы — GDI: DIB и Bitmap
# ============================================================
const
  DIB_RGB_COLORS* = 0.UINT
  DIB_PAL_COLORS* = 1.UINT
  CBM_INIT*       = 4.DWORD
  BI_RGB*         = 0.DWORD
  BI_RLE8*        = 1.DWORD
  BI_RLE4*        = 2.DWORD
  BI_BITFIELDS*   = 3.DWORD
  BI_JPEG*        = 4.DWORD
  BI_PNG*         = 5.DWORD

# ============================================================
# Константы — WinEvent (WINEVENT_*)
# ============================================================
const
  WINEVENT_OUTOFCONTEXT*   = 0x0000.DWORD
  WINEVENT_SKIPOWNTHREAD*  = 0x0001.DWORD
  WINEVENT_SKIPOWNPROCESS* = 0x0002.DWORD
  WINEVENT_INCONTEXT*      = 0x0004.DWORD

# ============================================================
# Константы — Файловые атрибуты и флаги (FILE_ATTRIBUTE_*, FILE_FLAG_*)
# ============================================================
const
  FILE_ATTRIBUTE_READONLY*               = 0x00000001.DWORD
  FILE_ATTRIBUTE_HIDDEN*                 = 0x00000002.DWORD
  FILE_ATTRIBUTE_SYSTEM*                 = 0x00000004.DWORD
  FILE_ATTRIBUTE_DIRECTORY*              = 0x00000010.DWORD
  FILE_ATTRIBUTE_ARCHIVE*                = 0x00000020.DWORD
  FILE_ATTRIBUTE_DEVICE*                 = 0x00000040.DWORD
  FILE_ATTRIBUTE_NORMAL*                 = 0x00000080.DWORD
  FILE_ATTRIBUTE_TEMPORARY*              = 0x00000100.DWORD
  FILE_ATTRIBUTE_SPARSE_FILE*            = 0x00000200.DWORD
  FILE_ATTRIBUTE_REPARSE_POINT*          = 0x00000400.DWORD
  FILE_ATTRIBUTE_COMPRESSED*             = 0x00000800.DWORD
  FILE_ATTRIBUTE_OFFLINE*                = 0x00001000.DWORD
  FILE_ATTRIBUTE_NOT_CONTENT_INDEXED*    = 0x00002000.DWORD
  FILE_ATTRIBUTE_ENCRYPTED*              = 0x00004000.DWORD
  FILE_ATTRIBUTE_INTEGRITY_STREAM*       = 0x00008000.DWORD
  FILE_ATTRIBUTE_VIRTUAL*                = 0x00010000.DWORD
  FILE_ATTRIBUTE_NO_SCRUB_DATA*          = 0x00020000.DWORD
  FILE_ATTRIBUTE_EA*                     = 0x00040000.DWORD
  FILE_ATTRIBUTE_PINNED*                 = 0x00080000.DWORD
  FILE_ATTRIBUTE_UNPINNED*               = 0x00100000.DWORD
  FILE_ATTRIBUTE_RECALL_ON_OPEN*         = 0x00040000.DWORD
  FILE_ATTRIBUTE_RECALL_ON_DATA_ACCESS*  = 0x00400000.DWORD

  FILE_FLAG_WRITE_THROUGH*      = 0x80000000.DWORD
  FILE_FLAG_OVERLAPPED*         = 0x40000000.DWORD
  FILE_FLAG_NO_BUFFERING*       = 0x20000000.DWORD
  FILE_FLAG_RANDOM_ACCESS*      = 0x10000000.DWORD
  FILE_FLAG_SEQUENTIAL_SCAN*    = 0x08000000.DWORD
  FILE_FLAG_DELETE_ON_CLOSE*    = 0x04000000.DWORD
  FILE_FLAG_BACKUP_SEMANTICS*   = 0x02000000.DWORD
  FILE_FLAG_POSIX_SEMANTICS*    = 0x01000000.DWORD
  FILE_FLAG_SESSION_AWARE*      = 0x00800000.DWORD
  FILE_FLAG_OPEN_REPARSE_POINT* = 0x00200000.DWORD
  FILE_FLAG_OPEN_NO_RECALL*     = 0x00100000.DWORD
  FILE_FLAG_FIRST_PIPE_INSTANCE* = 0x00080000.DWORD

  FILE_TYPE_UNKNOWN* = 0x0000.DWORD
  FILE_TYPE_DISK*    = 0x0001.DWORD
  FILE_TYPE_CHAR*    = 0x0002.DWORD
  FILE_TYPE_PIPE*    = 0x0003.DWORD
  FILE_TYPE_REMOTE*  = 0x8000.DWORD

# ============================================================
# Константы — Доступ к файлам (GENERIC_*, FILE_SHARE_*, CREATE_*, FILE_*)
# ============================================================
const
  GENERIC_READ*    = 0x80000000.DWORD
  GENERIC_WRITE*   = 0x40000000.DWORD
  GENERIC_EXECUTE* = 0x20000000.DWORD
  GENERIC_ALL*     = 0x10000000.DWORD

  FILE_SHARE_NONE*   = 0x00000000.DWORD
  FILE_SHARE_READ*   = 0x00000001.DWORD
  FILE_SHARE_WRITE*  = 0x00000002.DWORD
  FILE_SHARE_DELETE* = 0x00000004.DWORD

  CREATE_NEW*        = 1.DWORD
  CREATE_ALWAYS*     = 2.DWORD
  OPEN_EXISTING*     = 3.DWORD
  OPEN_ALWAYS*       = 4.DWORD
  TRUNCATE_EXISTING* = 5.DWORD

  FILE_BEGIN*   = 0.DWORD
  FILE_CURRENT* = 1.DWORD
  FILE_END*     = 2.DWORD

# ============================================================
# Константы — Реестр (REG_*, KEY_*, HKEY_*)
# ============================================================
const
  REG_NONE*                = 0.DWORD
  REG_SZ*                  = 1.DWORD
  REG_EXPAND_SZ*           = 2.DWORD
  REG_BINARY*              = 3.DWORD
  REG_DWORD*               = 4.DWORD
  REG_DWORD_LITTLE_ENDIAN* = 4.DWORD
  REG_DWORD_BIG_ENDIAN*    = 5.DWORD
  REG_LINK*                = 6.DWORD
  REG_MULTI_SZ*            = 7.DWORD
  REG_RESOURCE_LIST*       = 8.DWORD
  REG_QWORD*               = 11.DWORD

  KEY_QUERY_VALUE*        = 0x0001.DWORD
  KEY_SET_VALUE*          = 0x0002.DWORD
  KEY_CREATE_SUB_KEY*     = 0x0004.DWORD
  KEY_ENUMERATE_SUB_KEYS* = 0x0008.DWORD
  KEY_NOTIFY*             = 0x0010.DWORD
  KEY_CREATE_LINK*        = 0x0020.DWORD
  KEY_READ*               = 0x20019.DWORD
  KEY_WRITE*              = 0x20006.DWORD
  KEY_ALL_ACCESS*         = 0xF003F.DWORD
  KEY_WOW64_64KEY*        = 0x0100.DWORD
  KEY_WOW64_32KEY*        = 0x0200.DWORD

  REG_OPTION_NON_VOLATILE* = 0x00000000.DWORD
  REG_OPTION_VOLATILE*     = 0x00000001.DWORD
  REG_OPTION_CREATE_LINK*  = 0x00000002.DWORD
  REG_OPTION_BACKUP_RESTORE* = 0x00000004.DWORD

  REG_CREATED_NEW_KEY*     = 0x00000001.DWORD
  REG_OPENED_EXISTING_KEY* = 0x00000002.DWORD

  HKEY_CLASSES_ROOT*     = cast[HKEY](0x80000000'u)
  HKEY_CURRENT_USER*     = cast[HKEY](0x80000001'u)
  HKEY_LOCAL_MACHINE*    = cast[HKEY](0x80000002'u)
  HKEY_USERS*            = cast[HKEY](0x80000003'u)
  HKEY_PERFORMANCE_DATA* = cast[HKEY](0x80000004'u)
  HKEY_CURRENT_CONFIG*   = cast[HKEY](0x80000005'u)
  HKEY_DYN_DATA*         = cast[HKEY](0x80000006'u)

# ============================================================
# Константы — Процессы и приоритеты (PROCESS_*, CREATE_*)
# ============================================================
const
  PROCESS_TERMINATE*                 = 0x0001.DWORD
  PROCESS_CREATE_THREAD*             = 0x0002.DWORD
  PROCESS_VM_OPERATION*              = 0x0008.DWORD
  PROCESS_VM_READ*                   = 0x0010.DWORD
  PROCESS_VM_WRITE*                  = 0x0020.DWORD
  PROCESS_QUERY_INFORMATION*         = 0x0400.DWORD
  PROCESS_QUERY_LIMITED_INFORMATION* = 0x1000.DWORD
  PROCESS_ALL_ACCESS*                = 0x1FFFFF.DWORD

  CREATE_SUSPENDED*           = 0x00000004.DWORD
  CREATE_NEW_CONSOLE*         = 0x00000010.DWORD
  CREATE_NEW_PROCESS_GROUP*   = 0x00000200.DWORD
  CREATE_UNICODE_ENVIRONMENT* = 0x00000400.DWORD
  CREATE_NO_WINDOW*           = 0x08000000.DWORD
  DETACHED_PROCESS*           = 0x00000008.DWORD

  NORMAL_PRIORITY_CLASS*       = 0x00000020.DWORD
  IDLE_PRIORITY_CLASS*         = 0x00000040.DWORD
  HIGH_PRIORITY_CLASS*         = 0x00000080.DWORD
  REALTIME_PRIORITY_CLASS*     = 0x00000100.DWORD
  BELOW_NORMAL_PRIORITY_CLASS* = 0x00004000.DWORD
  ABOVE_NORMAL_PRIORITY_CLASS* = 0x00008000.DWORD

# ============================================================
# Константы — Thread
# ============================================================
const
  THREAD_TERMINATE*                 = 0x0001.DWORD
  THREAD_SUSPEND_RESUME*            = 0x0002.DWORD
  THREAD_GET_CONTEXT*               = 0x0008.DWORD
  THREAD_SET_CONTEXT*               = 0x0010.DWORD
  THREAD_QUERY_INFORMATION*         = 0x0040.DWORD
  THREAD_SET_INFORMATION*           = 0x0020.DWORD
  THREAD_SET_THREAD_TOKEN*          = 0x0080.DWORD
  THREAD_IMPERSONATE*               = 0x0100.DWORD
  THREAD_DIRECT_IMPERSONATION*      = 0x0200.DWORD
  THREAD_SET_LIMITED_INFORMATION*   = 0x0400.DWORD
  THREAD_QUERY_LIMITED_INFORMATION* = 0x0800.DWORD
  THREAD_RESUME*                    = 0x1000.DWORD
  THREAD_ALL_ACCESS*                = 0x1FFFFF.DWORD

  THREAD_PRIORITY_IDLE*            = -15.INT
  THREAD_PRIORITY_LOWEST*          = -2.INT
  THREAD_PRIORITY_BELOW_NORMAL*    = -1.INT
  THREAD_PRIORITY_NORMAL*          = 0.INT
  THREAD_PRIORITY_ABOVE_NORMAL*    = 1.INT
  THREAD_PRIORITY_HIGHEST*         = 2.INT
  THREAD_PRIORITY_TIME_CRITICAL*   = 15.INT
  THREAD_PRIORITY_ERROR_RETURN*    = 0x7FFFFFFF.INT

  CREATE_THREAD_STACK_SIZE_PARAM_IS_A_RESERVATION* = 0x00010000.DWORD
  STACK_SIZE_PARAM_IS_A_RESERVATION*               = 0x00010000.DWORD

# ============================================================
# Константы — TLS
# ============================================================
const
  TLS_OUT_OF_INDEXES* = 0xFFFFFFFF.DWORD

# ============================================================
# Константы — Сокеты (AF_*, SOCK_*, IPPROTO_*, WSAERROR)
# ============================================================
const
  AF_UNSPEC*  = 0.INT
  AF_INET*    = 2.INT
  AF_INET6*   = 23.INT
  AF_BTH*     = 32.INT

  SOCK_STREAM*    = 1.INT
  SOCK_DGRAM*     = 2.INT
  SOCK_RAW*       = 3.INT
  SOCK_SEQPACKET* = 5.INT

  IPPROTO_IP*   = 0.INT
  IPPROTO_TCP*  = 6.INT
  IPPROTO_UDP*  = 17.INT
  IPPROTO_IPV6* = 41.INT
  IPPROTO_ICMP* = 1.INT
  IPPROTO_ICMPV6* = 58.INT

  INADDR_ANY*       = 0x00000000.ULONG
  INADDR_LOOPBACK*  = 0x7F000001.ULONG
  INADDR_BROADCAST* = 0xFFFFFFFF.ULONG

  INVALID_SOCKET* = cast[SOCKET](not 0)
  SOCKET_ERROR*   = -1.INT

  SD_RECEIVE* = 0.INT
  SD_SEND*    = 1.INT
  SD_BOTH*    = 2.INT

  FIONBIO*  = cast[DWORD](0x8004667E)
  FIONREAD* = cast[DWORD](0x4004667F)

  SOL_SOCKET*   = 0xFFFF.INT
  SO_REUSEADDR* = 0x0004.INT
  SO_KEEPALIVE* = 0x0008.INT
  SO_DONTLINGER* = 0x0080.INT
  SO_LINGER*    = 0x0080.INT
  SO_SNDBUF*    = 0x1001.INT
  SO_RCVBUF*    = 0x1002.INT
  SO_ERROR*     = 0x1007.INT
  SO_TYPE*      = 0x1008.INT
  SO_RCVTIMEO*  = 0x1006.INT
  SO_SNDTIMEO*  = 0x1005.INT
  SO_EXCLUSIVEADDRUSE* = cast[INT](not SO_REUSEADDR)

  WSAEWOULDBLOCK*  = 10035.INT
  WSAEINPROGRESS*  = 10036.INT
  WSAEALREADY*     = 10037.INT
  WSAENOTSOCK*     = 10038.INT
  WSAEDESTADDRREQ* = 10039.INT
  WSAEMSGSIZE*     = 10040.INT
  WSAECONNREFUSED* = 10061.INT
  WSAETIMEDOUT*    = 10060.INT
  WSAEHOSTUNREACH* = 10065.INT
  WSAENETUNREACH*  = 10051.INT
  WSAEADDRINUSE*   = 10048.INT
  WSAEADDRNOTAVAIL* = 10049.INT
  WSAECONNRESET*   = 10054.INT
  WSAECONNABORTED* = 10053.INT
  WSAESHUTDOWN*    = 10058.INT
  WSAENOTCONN*     = 10057.INT

# ============================================================
# Константы — Виртуальная память (MEM_*, PAGE_*)
# ============================================================
const
  MEM_COMMIT*      = 0x00001000.DWORD
  MEM_RESERVE*     = 0x00002000.DWORD
  MEM_DECOMMIT*    = 0x00004000.DWORD
  MEM_RELEASE*     = 0x00008000.DWORD
  MEM_FREE*        = 0x00010000.DWORD
  MEM_RESET*       = 0x00080000.DWORD
  MEM_LARGE_PAGES* = 0x20000000.DWORD
  MEM_4MB_PAGES*   = 0x80000000.DWORD
  MEM_TOP_DOWN*    = 0x00100000.DWORD
  MEM_WRITE_WATCH* = 0x00200000.DWORD
  MEM_PHYSICAL*    = 0x00400000.DWORD

  PAGE_NOACCESS*          = 0x01.DWORD
  PAGE_READONLY*          = 0x02.DWORD
  PAGE_READWRITE*         = 0x04.DWORD
  PAGE_WRITECOPY*         = 0x08.DWORD
  PAGE_EXECUTE*           = 0x10.DWORD
  PAGE_EXECUTE_READ*      = 0x20.DWORD
  PAGE_EXECUTE_READWRITE* = 0x40.DWORD
  PAGE_EXECUTE_WRITECOPY* = 0x80.DWORD
  PAGE_GUARD*             = 0x100.DWORD
  PAGE_NOCACHE*           = 0x200.DWORD
  PAGE_WRITECOMBINE*      = 0x400.DWORD
  PAGE_TARGETS_INVALID*   = 0x40000000.DWORD
  PAGE_TARGETS_NO_UPDATE* = 0x40000000.DWORD

# ============================================================
# Константы — STARTUPINFO флаги (STARTF_*)
# ============================================================
const
  STARTF_USESHOWWINDOW*    = 0x00000001.DWORD
  STARTF_USESIZE*          = 0x00000002.DWORD
  STARTF_USEPOSITION*      = 0x00000004.DWORD
  STARTF_USECOUNTCHARS*    = 0x00000008.DWORD
  STARTF_USEFILLATTRIBUTE* = 0x00000010.DWORD
  STARTF_RUNFULLSCREEN*    = 0x00000020.DWORD
  STARTF_FORCEONFEEDBACK*  = 0x00000040.DWORD
  STARTF_FORCEOFFFEEDBACK* = 0x00000080.DWORD
  STARTF_USESTDHANDLES*    = 0x00000100.DWORD

# ============================================================
# Константы — Стандартные дескрипторы (STD_*)
# ============================================================
const
  STD_INPUT_HANDLE*  = cast[DWORD](-10)
  STD_OUTPUT_HANDLE* = cast[DWORD](-11)
  STD_ERROR_HANDLE*  = cast[DWORD](-12)

# ============================================================
# Константы — DWM атрибуты (DWMWA_*)
# ============================================================
const
  DWMWA_NCRENDERING_ENABLED*         = 1.DWORD
  DWMWA_NCRENDERING_POLICY*          = 2.DWORD
  DWMWA_TRANSITIONS_FORCEDISABLED*   = 3.DWORD
  DWMWA_ALLOW_NCPAINT*               = 4.DWORD
  DWMWA_CAPTION_BUTTON_BOUNDS*       = 5.DWORD
  DWMWA_NONCLIENT_RTL_LAYOUT*        = 6.DWORD
  DWMWA_FORCE_ICONIC_REPRESENTATION* = 7.DWORD
  DWMWA_FLIP3D_POLICY*               = 8.DWORD
  DWMWA_EXTENDED_FRAME_BOUNDS*       = 9.DWORD
  DWMWA_HAS_ICONIC_BITMAP*           = 10.DWORD
  DWMWA_DISALLOW_PEEK*               = 11.DWORD
  DWMWA_EXCLUDED_FROM_PEEK*          = 12.DWORD
  DWMWA_CLOAK*                       = 13.DWORD
  DWMWA_CLOAKED*                     = 14.DWORD
  DWMWA_FREEZE_REPRESENTATION*       = 15.DWORD
  DWMWA_USE_IMMERSIVE_DARK_MODE*     = 20.DWORD
  DWMWA_WINDOW_CORNER_PREFERENCE*    = 33.DWORD
  DWMWA_BORDER_COLOR*                = 34.DWORD
  DWMWA_CAPTION_COLOR*               = 35.DWORD
  DWMWA_TEXT_COLOR*                  = 36.DWORD
  DWMWA_VISIBLE_FRAME_BORDER_THICKNESS* = 37.DWORD
  DWMWA_SYSTEMBACKDROP_TYPE*         = 38.DWORD

  # DWM_WINDOW_CORNER_PREFERENCE
  DWMWCP_DEFAULT*    = 0.DWORD
  DWMWCP_DONOTROUND* = 1.DWORD
  DWMWCP_ROUND*      = 2.DWORD
  DWMWCP_ROUNDSMALL* = 3.DWORD

  # DWM_SYSTEMBACKDROP_TYPE (Windows 11)
  DWMSBT_AUTO*            = 0.DWORD
  DWMSBT_NONE*            = 1.DWORD
  DWMSBT_MAINWINDOW*      = 2.DWORD   # Mica
  DWMSBT_TRANSIENTWINDOW* = 3.DWORD   # Acrylic
  DWMSBT_TABBEDWINDOW*    = 4.DWORD   # Mica Alt

# ============================================================
# Константы — COLORREF предопределённые системные цвета (COLOR_*)
# ============================================================
const
  COLOR_SCROLLBAR*               = 0.INT
  COLOR_BACKGROUND*              = 1.INT
  COLOR_ACTIVECAPTION*           = 2.INT
  COLOR_INACTIVECAPTION*         = 3.INT
  COLOR_MENU*                    = 4.INT
  COLOR_WINDOW*                  = 5.INT
  COLOR_WINDOWFRAME*             = 6.INT
  COLOR_MENUTEXT*                = 7.INT
  COLOR_WINDOWTEXT*              = 8.INT
  COLOR_CAPTIONTEXT*             = 9.INT
  COLOR_ACTIVEBORDER*            = 10.INT
  COLOR_INACTIVEBORDER*          = 11.INT
  COLOR_APPWORKSPACE*            = 12.INT
  COLOR_HIGHLIGHT*               = 13.INT
  COLOR_HIGHLIGHTTEXT*           = 14.INT
  COLOR_BTNFACE*                 = 15.INT
  COLOR_BTNSHADOW*               = 16.INT
  COLOR_GRAYTEXT*                = 17.INT
  COLOR_BTNTEXT*                 = 18.INT
  COLOR_INACTIVECAPTIONTEXT*     = 19.INT
  COLOR_BTNHIGHLIGHT*            = 20.INT
  COLOR_3DDKSHADOW*              = 21.INT
  COLOR_3DLIGHT*                 = 22.INT
  COLOR_INFOTEXT*                = 23.INT
  COLOR_INFOBK*                  = 24.INT
  COLOR_HOTLIGHT*                = 26.INT
  COLOR_GRADIENTACTIVECAPTION*   = 27.INT
  COLOR_GRADIENTINACTIVECAPTION* = 28.INT
  COLOR_MENUHILIGHT*             = 29.INT
  COLOR_MENUBAR*                 = 30.INT
  COLOR_DESKTOP*                 = COLOR_BACKGROUND
  COLOR_3DFACE*                  = COLOR_BTNFACE
  COLOR_3DSHADOW*                = COLOR_BTNSHADOW
  COLOR_3DHIGHLIGHT*             = COLOR_BTNHIGHLIGHT
  COLOR_3DHILIGHT*               = COLOR_BTNHIGHLIGHT
  COLOR_BTNHILIGHT*              = COLOR_BTNHIGHLIGHT

# ============================================================
# Константы — синхронизация (WAIT_*, INFINITE)
# ============================================================
const
  INFINITE*           = 0xFFFFFFFF.DWORD
  WAIT_OBJECT_0*      = 0x00000000.DWORD
  WAIT_ABANDONED*     = 0x00000080.DWORD
  WAIT_ABANDONED_0*   = 0x00000080.DWORD
  WAIT_TIMEOUT*       = 0x00000102.DWORD
  WAIT_FAILED*        = 0xFFFFFFFF.DWORD
  WAIT_IO_COMPLETION* = 0x000000C0.DWORD

  MAXIMUM_WAIT_OBJECTS* = 64.DWORD

# ============================================================
# Константы — INIT_ONCE
# ============================================================
const
  INIT_ONCE_STATIC_INIT* = 0.DWORD
  INIT_ONCE_CHECK_ONLY*  = 1.DWORD
  INIT_ONCE_ASYNC*       = 2.DWORD
  INIT_ONCE_INIT_FAILED* = 4.DWORD

# ============================================================
# Константы — Waitable Timer
# ============================================================
const
  CREATE_WAITABLE_TIMER_MANUAL_RESET*    = 0x00000001.DWORD
  CREATE_WAITABLE_TIMER_HIGH_RESOLUTION* = 0x00000002.DWORD

# ============================================================
# Константы — Heap
# ============================================================
const
  HEAP_NO_SERIALIZE*             = 0x00000001.DWORD
  HEAP_GROWABLE*                 = 0x00000002.DWORD
  HEAP_GENERATE_EXCEPTIONS*      = 0x00000004.DWORD
  HEAP_ZERO_MEMORY*              = 0x00000008.DWORD
  HEAP_REALLOC_IN_PLACE_ONLY*    = 0x00000010.DWORD
  HEAP_TAIL_CHECKING_ENABLED*    = 0x00000020.DWORD
  HEAP_FREE_CHECKING_ENABLED*    = 0x00000040.DWORD
  HEAP_DISABLE_COALESCE_ON_FREE* = 0x00000080.DWORD
  HEAP_CREATE_ALIGN_16*          = 0x00010000.DWORD
  HEAP_CREATE_ENABLE_TRACING*    = 0x00020000.DWORD
  HEAP_CREATE_ENABLE_EXECUTE*    = 0x00040000.DWORD

# ============================================================
# Константы — GlobalAlloc / LocalAlloc
# ============================================================
const
  GMEM_FIXED*          = 0x0000.UINT
  GMEM_MOVEABLE*       = 0x0002.UINT
  GMEM_NOCOMPACT*      = 0x0010.UINT
  GMEM_NODISCARD*      = 0x0020.UINT
  GMEM_ZEROINIT*       = 0x0040.UINT
  GMEM_MODIFY*         = 0x0080.UINT
  GMEM_DISCARDABLE*    = 0x0100.UINT
  GMEM_NOT_BANKED*     = 0x1000.UINT
  GMEM_SHARE*          = 0x2000.UINT
  GMEM_DDESHARE*       = 0x2000.UINT
  GMEM_NOTIFY*         = 0x4000.UINT
  GMEM_LOWER*          = GMEM_NOT_BANKED
  GMEM_VALID_FLAGS*    = 0x7F72.UINT
  GMEM_INVALID_HANDLE* = 0x8000.UINT
  GHND*                = (GMEM_MOVEABLE or GMEM_ZEROINIT)
  GPTR*                = (GMEM_FIXED or GMEM_ZEROINIT)

  LMEM_FIXED*       = 0x0000.UINT
  LMEM_MOVEABLE*    = 0x0002.UINT
  LMEM_NOCOMPACT*   = 0x0010.UINT
  LMEM_NODISCARD*   = 0x0020.UINT
  LMEM_ZEROINIT*    = 0x0040.UINT
  LMEM_MODIFY*      = 0x0080.UINT
  LMEM_DISCARDABLE* = 0x0F00.UINT
  LHND*             = (LMEM_MOVEABLE or LMEM_ZEROINIT)
  LPTR*             = (LMEM_FIXED or LMEM_ZEROINIT)

# ============================================================
# Константы — Named Pipe
# ============================================================
const
  PIPE_ACCESS_INBOUND*      = 0x00000001.DWORD
  PIPE_ACCESS_OUTBOUND*     = 0x00000002.DWORD
  PIPE_ACCESS_DUPLEX*       = 0x00000003.DWORD

  PIPE_TYPE_BYTE*           = 0x00000000.DWORD
  PIPE_TYPE_MESSAGE*        = 0x00000004.DWORD
  PIPE_READMODE_BYTE*       = 0x00000000.DWORD
  PIPE_READMODE_MESSAGE*    = 0x00000002.DWORD
  PIPE_WAIT*                = 0x00000000.DWORD
  PIPE_NOWAIT*              = 0x00000001.DWORD

  PIPE_UNLIMITED_INSTANCES* = 255.DWORD

  NMPWAIT_USE_DEFAULT_WAIT* = 0x00000000.DWORD
  NMPWAIT_NOWAIT*           = 0x00000001.DWORD
  NMPWAIT_WAIT_FOREVER*     = 0xFFFFFFFF.DWORD

# ============================================================
# Константы — File Mapping
# ============================================================
const
  FILE_MAP_WRITE*           = 0x00000002.DWORD
  FILE_MAP_READ*            = 0x00000004.DWORD
  FILE_MAP_ALL_ACCESS*      = 0x000F001F.DWORD
  FILE_MAP_COPY*            = 0x00000001.DWORD
  FILE_MAP_EXECUTE*         = 0x00000020.DWORD
  FILE_MAP_LARGE_PAGES*     = 0x20000000.DWORD
  FILE_MAP_TARGETS_INVALID* = 0x40000000.DWORD

  SEC_IMAGE*           = 0x01000000.DWORD
  SEC_COMMIT*          = 0x08000000.DWORD
  SEC_RESERVE*         = 0x04000000.DWORD
  SEC_NOCACHE*         = 0x10000000.DWORD
  SEC_WRITECOMBINE*    = 0x40000000.DWORD
  SEC_LARGE_PAGES*     = 0x80000000.DWORD
  SEC_IMAGE_NO_EXECUTE* = 0x11000000.DWORD

# ============================================================
# Константы — LoadLibraryEx флаги
# ============================================================
const
  DONT_RESOLVE_DLL_REFERENCES*         = 0x00000001.DWORD
  LOAD_LIBRARY_AS_DATAFILE*            = 0x00000002.DWORD
  LOAD_WITH_ALTERED_SEARCH_PATH*       = 0x00000008.DWORD
  LOAD_LIBRARY_AS_IMAGE_RESOURCE*      = 0x00000020.DWORD
  LOAD_LIBRARY_AS_DATAFILE_EXCLUSIVE*  = 0x00000040.DWORD
  LOAD_LIBRARY_REQUIRE_SIGNED_TARGET*  = 0x00000080.DWORD
  LOAD_LIBRARY_SEARCH_DLL_LOAD_DIR*    = 0x00000100.DWORD
  LOAD_LIBRARY_SEARCH_APPLICATION_DIR* = 0x00000200.DWORD
  LOAD_LIBRARY_SEARCH_USER_DIRS*       = 0x00000400.DWORD
  LOAD_LIBRARY_SEARCH_SYSTEM32*        = 0x00000800.DWORD
  LOAD_LIBRARY_SEARCH_DEFAULT_DIRS*    = 0x00001000.DWORD
  LOAD_LIBRARY_SAFE_CURRENT_DIRS*      = 0x00002000.DWORD

# ============================================================
# Константы — Консоль
# ============================================================
const
  ENABLE_PROCESSED_INPUT*          = 0x0001.DWORD
  ENABLE_LINE_INPUT*               = 0x0002.DWORD
  ENABLE_ECHO_INPUT*               = 0x0004.DWORD
  ENABLE_WINDOW_INPUT*             = 0x0008.DWORD
  ENABLE_MOUSE_INPUT*              = 0x0010.DWORD
  ENABLE_INSERT_MODE*              = 0x0020.DWORD
  ENABLE_QUICK_EDIT_MODE*          = 0x0040.DWORD
  ENABLE_EXTENDED_FLAGS*           = 0x0080.DWORD
  ENABLE_AUTO_POSITION*            = 0x0100.DWORD
  ENABLE_VIRTUAL_TERMINAL_INPUT*   = 0x0200.DWORD

  ENABLE_PROCESSED_OUTPUT*         = 0x0001.DWORD
  ENABLE_WRAP_AT_EOL_OUTPUT*       = 0x0002.DWORD
  ENABLE_VIRTUAL_TERMINAL_PROCESSING* = 0x0004.DWORD
  DISABLE_NEWLINE_AUTO_RETURN*     = 0x0008.DWORD
  ENABLE_LVB_GRID_WORLDWIDE*       = 0x0010.DWORD

  ATTACH_PARENT_PROCESS*           = 0xFFFFFFFF.DWORD

  CTRL_C_EVENT*       = 0.DWORD
  CTRL_BREAK_EVENT*   = 1.DWORD
  CTRL_CLOSE_EVENT*   = 2.DWORD
  CTRL_LOGOFF_EVENT*  = 5.DWORD
  CTRL_SHUTDOWN_EVENT* = 6.DWORD

  KEY_EVENT*                = 0x0001.WORD
  MOUSE_EVENT*              = 0x0002.WORD
  WINDOW_BUFFER_SIZE_EVENT* = 0x0004.WORD
  MENU_EVENT*               = 0x0008.WORD
  FOCUS_EVENT*              = 0x0010.WORD

  FOREGROUND_BLUE*      = 0x0001.WORD
  FOREGROUND_GREEN*     = 0x0002.WORD
  FOREGROUND_RED*       = 0x0004.WORD
  FOREGROUND_INTENSITY* = 0x0008.WORD
  BACKGROUND_BLUE*      = 0x0010.WORD
  BACKGROUND_GREEN*     = 0x0020.WORD
  BACKGROUND_RED*       = 0x0040.WORD
  BACKGROUND_INTENSITY* = 0x0080.WORD

# ============================================================
# Константы — GetFileAttributesEx
# ============================================================
const
  GetFileExInfoStandard* = 0.GET_FILEEX_INFO_LEVELS
  GetFileExMaxInfoLevel* = 1.GET_FILEEX_INFO_LEVELS

# ============================================================
# Константы — FindFirstFileEx
# ============================================================
const
  FindExInfoStandard*     = 0.FINDEX_INFO_LEVELS
  FindExInfoBasic*        = 1.FINDEX_INFO_LEVELS
  FindExInfoMaxInfoLevel* = 2.FINDEX_INFO_LEVELS

  FindExSearchNameMatch*          = 0.FINDEX_SEARCH_OPS
  FindExSearchLimitToDirectories* = 1.FINDEX_SEARCH_OPS
  FindExSearchLimitToDevices*     = 2.FINDEX_SEARCH_OPS

  FIND_FIRST_EX_CASE_SENSITIVE*       = 0x00000001.DWORD
  FIND_FIRST_EX_LARGE_FETCH*          = 0x00000002.DWORD
  FIND_FIRST_EX_ON_DISK_ENTRIES_ONLY* = 0x00000004.DWORD

# ============================================================
# Константы — MoveFileEx
# ============================================================
const
  MOVEFILE_REPLACE_EXISTING*    = 0x00000001.DWORD
  MOVEFILE_COPY_ALLOWED*        = 0x00000002.DWORD
  MOVEFILE_DELAY_UNTIL_REBOOT*  = 0x00000004.DWORD
  MOVEFILE_WRITE_THROUGH*       = 0x00000008.DWORD
  MOVEFILE_CREATE_HARDLINK*     = 0x00000010.DWORD
  MOVEFILE_FAIL_IF_NOT_TRACKABLE* = 0x00000020.DWORD

# ============================================================
# Константы — CreateSymbolicLink
# ============================================================
const
  SYMBOLIC_LINK_FLAG_FILE*                       = 0x0.DWORD
  SYMBOLIC_LINK_FLAG_DIRECTORY*                  = 0x1.DWORD
  SYMBOLIC_LINK_FLAG_ALLOW_UNPRIVILEGED_CREATE*  = 0x2.DWORD

# ============================================================
# Константы — CopyFileEx (прогресс)
# ============================================================
const
  COPY_FILE_FAIL_IF_EXISTS*          = 0x00000001.DWORD
  COPY_FILE_RESTARTABLE*             = 0x00000002.DWORD
  COPY_FILE_OPEN_SOURCE_FOR_WRITE*   = 0x00000004.DWORD
  COPY_FILE_ALLOW_DECRYPTED_DESTINATION* = 0x00000008.DWORD
  COPY_FILE_COPY_SYMLINK*            = 0x00000800.DWORD
  COPY_FILE_NO_BUFFERING*            = 0x00001000.DWORD
  COPY_FILE_REQUEST_SECURITY_PRIVILEGES* = 0x00002000.DWORD
  COPY_FILE_RESUME_FROM_PAUSE*       = 0x00004000.DWORD
  COPY_FILE_NO_OFFLOAD*              = 0x00040000.DWORD
  COPY_FILE_IGNORE_EDP_BLOCK*        = 0x00400000.DWORD
  COPY_FILE_IGNORE_SOURCE_ENCRYPTION* = 0x00800000.DWORD

  PROGRESS_CONTINUE* = 0.DWORD
  PROGRESS_CANCEL*   = 1.DWORD
  PROGRESS_STOP*     = 2.DWORD
  PROGRESS_QUIET*    = 3.DWORD

  CALLBACK_CHUNK_FINISHED* = 0x00000000.DWORD
  CALLBACK_STREAM_SWITCH*  = 0x00000001.DWORD

# ============================================================
# Константы — DuplicateHandle
# ============================================================
const
  DUPLICATE_CLOSE_SOURCE* = 0x00000001.DWORD
  DUPLICATE_SAME_ACCESS*  = 0x00000002.DWORD

# ============================================================
# Константы — FormatMessage
# ============================================================
const
  FORMAT_MESSAGE_ALLOCATE_BUFFER* = 0x00000100.DWORD
  FORMAT_MESSAGE_FROM_SYSTEM*     = 0x00001000.DWORD
  FORMAT_MESSAGE_FROM_HMODULE*    = 0x00000800.DWORD
  FORMAT_MESSAGE_FROM_STRING*     = 0x00000400.DWORD
  FORMAT_MESSAGE_IGNORE_INSERTS*  = 0x00000200.DWORD
  FORMAT_MESSAGE_ARGUMENT_ARRAY*  = 0x00002000.DWORD
  FORMAT_MESSAGE_MAX_WIDTH_MASK*  = 0x000000FF.DWORD

# ============================================================
# Константы — Исключения
# ============================================================
const
  EXCEPTION_ACCESS_VIOLATION*          = 0xC0000005.DWORD
  EXCEPTION_DATATYPE_MISALIGNMENT*     = 0x80000002.DWORD
  EXCEPTION_BREAKPOINT*                = 0x80000003.DWORD
  EXCEPTION_SINGLE_STEP*               = 0x80000004.DWORD
  EXCEPTION_ARRAY_BOUNDS_EXCEEDED*     = 0xC000008C.DWORD
  EXCEPTION_FLT_DENORMAL_OPERAND*      = 0xC000008D.DWORD
  EXCEPTION_FLT_DIVIDE_BY_ZERO*        = 0xC000008E.DWORD
  EXCEPTION_FLT_INEXACT_RESULT*        = 0xC000008F.DWORD
  EXCEPTION_FLT_INVALID_OPERATION*     = 0xC0000090.DWORD
  EXCEPTION_FLT_OVERFLOW*              = 0xC0000091.DWORD
  EXCEPTION_FLT_STACK_CHECK*           = 0xC0000092.DWORD
  EXCEPTION_FLT_UNDERFLOW*             = 0xC0000093.DWORD
  EXCEPTION_INT_DIVIDE_BY_ZERO*        = 0xC0000094.DWORD
  EXCEPTION_INT_OVERFLOW*              = 0xC0000095.DWORD
  EXCEPTION_PRIV_INSTRUCTION*          = 0xC0000096.DWORD
  EXCEPTION_IN_PAGE_ERROR*             = 0xC0000006.DWORD
  EXCEPTION_ILLEGAL_INSTRUCTION*       = 0xC000001D.DWORD
  EXCEPTION_NONCONTINUABLE_EXCEPTION*  = 0xC0000025.DWORD
  EXCEPTION_STACK_OVERFLOW*            = 0xC00000FD.DWORD
  EXCEPTION_INVALID_DISPOSITION*       = 0xC0000026.DWORD
  EXCEPTION_GUARD_PAGE*                = 0x80000001.DWORD
  EXCEPTION_INVALID_HANDLE*            = 0xC0000008.DWORD
  EXCEPTION_POSSIBLE_DEADLOCK*         = 0xC0000194.DWORD

  EXCEPTION_CONTINUE_EXECUTION* = -1.LONG
  EXCEPTION_CONTINUE_SEARCH*    = 0.LONG
  EXCEPTION_EXECUTE_HANDLER*    = 1.LONG
  EXCEPTION_NONCONTINUABLE*     = 0x00000001.DWORD

# ============================================================
# Константы — отладка
# ============================================================
const
  DBG_CONTINUE*               = 0x00010002.DWORD
  DBG_EXCEPTION_NOT_HANDLED*  = 0x80010001.DWORD
  DBG_EXCEPTION_HANDLED*      = 0x00010001.DWORD
  DBG_REPLY_LATER*            = 0x40010001.DWORD

  EXCEPTION_DEBUG_EVENT*      = 1.DWORD
  CREATE_THREAD_DEBUG_EVENT*  = 2.DWORD
  CREATE_PROCESS_DEBUG_EVENT* = 3.DWORD
  EXIT_THREAD_DEBUG_EVENT*    = 4.DWORD
  EXIT_PROCESS_DEBUG_EVENT*   = 5.DWORD
  LOAD_DLL_DEBUG_EVENT*       = 6.DWORD
  UNLOAD_DLL_DEBUG_EVENT*     = 7.DWORD
  OUTPUT_DEBUG_STRING_EVENT*  = 8.DWORD
  RIP_EVENT*                  = 9.DWORD

# ============================================================
# Константы — Версия ОС (VerifyVersionInfo)
# ============================================================
const
  VER_MINORVERSION*    = 0x00000001.DWORD
  VER_MAJORVERSION*    = 0x00000002.DWORD
  VER_BUILDNUMBER*     = 0x00000004.DWORD
  VER_PLATFORMID*      = 0x00000008.DWORD
  VER_SERVICEPACKMINOR* = 0x00000010.DWORD
  VER_SERVICEPACKMAJOR* = 0x00000020.DWORD
  VER_SUITENAME*       = 0x00000040.DWORD
  VER_PRODUCT_TYPE*    = 0x00000080.DWORD

  VER_EQUAL*         = 1.BYTE
  VER_GREATER*       = 2.BYTE
  VER_GREATER_EQUAL* = 3.BYTE
  VER_LESS*          = 4.BYTE
  VER_LESS_EQUAL*    = 5.BYTE
  VER_AND*           = 6.BYTE
  VER_OR*            = 7.BYTE

  VER_PLATFORM_WIN32s*        = 0.DWORD
  VER_PLATFORM_WIN32_WINDOWS* = 1.DWORD
  VER_PLATFORM_WIN32_NT*      = 2.DWORD

  VER_NT_WORKSTATION*       = 0x0000001.BYTE
  VER_NT_DOMAIN_CONTROLLER* = 0x0000002.BYTE
  VER_NT_SERVER*            = 0x0000003.BYTE

# ============================================================
# Константы — Кодовые страницы
# ============================================================
const
  CP_ACP*        = 0.UINT     ## Системная ANSI
  CP_OEMCP*      = 1.UINT     ## Системная OEM
  CP_MACCP*      = 2.UINT     ## Системная Mac
  CP_THREAD_ACP* = 3.UINT     ## ANSI текущего потока
  CP_SYMBOL*     = 42.UINT    ## Символьная
  CP_UTF7*       = 65000.UINT ## UTF-7
  CP_UTF8*       = 65001.UINT ## UTF-8

# ============================================================
# Константы — GetTimeZoneInformation
# ============================================================
const
  TIME_ZONE_ID_UNKNOWN*  = 0.DWORD
  TIME_ZONE_ID_STANDARD* = 1.DWORD
  TIME_ZONE_ID_DAYLIGHT* = 2.DWORD
  TIME_ZONE_ID_INVALID*  = 0xFFFFFFFF.DWORD

# ============================================================
# Константы — CompareStringEx
# ============================================================
const
  NORM_IGNORECASE*           = 0x00000001.DWORD
  NORM_IGNORENONSPACE*       = 0x00000002.DWORD
  NORM_IGNORESYMBOLS*        = 0x00000004.DWORD
  NORM_IGNOREKANATYPE*       = 0x00010000.DWORD
  NORM_IGNOREWIDTH*          = 0x00020000.DWORD
  NORM_LINGUISTIC_CASING*    = 0x08000000.DWORD
  LINGUISTIC_IGNORECASE*     = 0x00000010.DWORD
  LINGUISTIC_IGNOREDIACRITIC* = 0x00000020.DWORD
  SORT_STRINGSORT*           = 0x00001000.DWORD
  SORT_DIGITSASNUMBERS*      = 0x00000008.DWORD
  CSTR_LESS_THAN*            = 1.INT
  CSTR_EQUAL*                = 2.INT
  CSTR_GREATER_THAN*         = 3.INT

# ============================================================
# Константы — NT статусы
# ============================================================
const
  STATUS_SUCCESS*                  = 0x00000000.NTSTATUS
  STATUS_WAIT_0*                   = 0x00000000.NTSTATUS
  STATUS_WAIT_1*                   = 0x00000001.NTSTATUS
  STATUS_ABANDONED_WAIT_0*         = 0x00000080.NTSTATUS
  STATUS_USER_APC*                 = 0x000000C0.NTSTATUS
  STATUS_TIMEOUT*                  = 0x00000102.NTSTATUS
  STATUS_PENDING*                  = 0x00000103.NTSTATUS
  STATUS_ACCESS_VIOLATION*         = 0xC0000005.NTSTATUS
  STATUS_IN_PAGE_ERROR*            = 0xC0000006.NTSTATUS
  STATUS_INVALID_HANDLE*           = 0xC0000008.NTSTATUS
  STATUS_NO_MEMORY*                = 0xC0000017.NTSTATUS
  STATUS_ILLEGAL_INSTRUCTION*      = 0xC000001D.NTSTATUS
  STATUS_NONCONTINUABLE_EXCEPTION* = 0xC0000025.NTSTATUS
  STATUS_INVALID_DISPOSITION*      = 0xC0000026.NTSTATUS
  STATUS_ARRAY_BOUNDS_EXCEEDED*    = 0xC000008C.NTSTATUS
  STATUS_FLOAT_DENORMAL_OPERAND*   = 0xC000008D.NTSTATUS
  STATUS_FLOAT_DIVIDE_BY_ZERO*     = 0xC000008E.NTSTATUS
  STATUS_INTEGER_DIVIDE_BY_ZERO*   = 0xC0000094.NTSTATUS
  STATUS_INTEGER_OVERFLOW*         = 0xC0000095.NTSTATUS
  STATUS_PRIVILEGED_INSTRUCTION*   = 0xC0000096.NTSTATUS
  STATUS_STACK_OVERFLOW*           = 0xC00000FD.NTSTATUS
  STATUS_CONTROL_C_EXIT*           = 0xC000013A.NTSTATUS
  STATUS_FLOAT_MULTIPLE_FAULTS*    = 0xC00002B4.NTSTATUS
  STATUS_FLOAT_MULTIPLE_TRAPS*     = 0xC00002B5.NTSTATUS
  STATUS_BREAKPOINT*               = 0x80000003.NTSTATUS
  STATUS_SINGLE_STEP*              = 0x80000004.NTSTATUS
  STATUS_GUARD_PAGE_VIOLATION*     = 0x80000001.NTSTATUS
  STATUS_BUFFER_OVERFLOW*          = 0x80000005.NTSTATUS
  STATUS_BUFFER_TOO_SMALL*         = 0xC0000023.NTSTATUS
  
  
  

# ============================================================
# Макрос-хелперы: LOWORD / HIWORD / MAKELONG / RGB
# ============================================================
template LOWORD*(x: untyped): WORD  = cast[WORD](cast[uint](x) and 0xFFFF)
template HIWORD*(x: untyped): WORD  = cast[WORD]((cast[uint](x) shr 16) and 0xFFFF)
template LOBYTE*(x: untyped): BYTE  = cast[BYTE](cast[uint](x) and 0xFF)
template HIBYTE*(x: untyped): BYTE  = cast[BYTE]((cast[uint](x) shr 8) and 0xFF)
template MAKELONG*(lo, hi: untyped): DWORD =
  cast[DWORD](cast[WORD](lo) or (cast[DWORD](cast[WORD](hi)) shl 16))
template MAKEWPARAM*(lo, hi: untyped): WPARAM = cast[WPARAM](MAKELONG(lo, hi))
template MAKELPARAM*(lo, hi: untyped): LPARAM = cast[LPARAM](MAKELONG(lo, hi))
template MAKELRESULT*(lo, hi: untyped): LRESULT = cast[LRESULT](MAKELONG(lo, hi))
template GET_X_LPARAM*(lp: LPARAM): INT = cast[INT](cast[int16](LOWORD(lp)))
template GET_Y_LPARAM*(lp: LPARAM): INT = cast[INT](cast[int16](HIWORD(lp)))
template RGB*(r, g, b: BYTE): COLORREF =
  cast[COLORREF](r) or (cast[COLORREF](g) shl 8) or (cast[COLORREF](b) shl 16)
template GetRValue*(rgb: COLORREF): BYTE = cast[BYTE](rgb)
template GetGValue*(rgb: COLORREF): BYTE = cast[BYTE]((rgb shr 8) and 0xFF)
template GetBValue*(rgb: COLORREF): BYTE = cast[BYTE]((rgb shr 16) and 0xFF)

template PALETTERGB*(r, g, b: BYTE): COLORREF =
  0x02000000.COLORREF or RGB(r, g, b)
template PALETTEINDEX*(i: WORD): COLORREF =
  cast[COLORREF](0x01000000'u32 or cast[DWORD](i))









## ============================================================
## ДОПОЛНЕНИЕ к winTypes.nim — Shell API (shell32 + shlwapi)
## ============================================================

# ============================================================
# Типы — PIDL (Pointer to Item IDentifier List)
# ============================================================
type
  SHITEMID* {.pure.} = object
    cb*:    USHORT
    abID*:  array[1, BYTE]

  ITEMIDLIST* {.pure.} = object
    mkid*: SHITEMID

  PIDLIST_ABSOLUTE*   = ptr ITEMIDLIST
  PCIDLIST_ABSOLUTE*  = ptr ITEMIDLIST
  PUIDLIST_RELATIVE*  = ptr ITEMIDLIST
  PCUIDLIST_RELATIVE* = ptr ITEMIDLIST
  PUITEMID_CHILD*     = ptr ITEMIDLIST
  PCUITEMID_CHILD*    = ptr ITEMIDLIST

  SFGAOF* = ULONG   ## Shell Folder GetAttributesOf flags

# ============================================================
# STRRET — результат IShellFolder::GetDisplayNameOf
# ============================================================
type
  STRRET_TYPE* = UINT

const
  STRRET_WSTR*  = 0.STRRET_TYPE
  STRRET_OFFSET* = 1.STRRET_TYPE
  STRRET_CSTR*  = 2.STRRET_TYPE

type
  STRRET* {.pure, union.} = object
    uType*:    STRRET_TYPE
    pOleStr*:  LPWSTR      ## STRRET_WSTR
    uOffset*:  UINT        ## STRRET_OFFSET
    cStr*:     array[260, char] ## STRRET_CSTR

# ============================================================
# KNOWNFOLDERID (GUID-тип)
# ============================================================
type
  GUID* {.pure.} = object
    Data1*: DWORD
    Data2*: WORD
    Data3*: WORD
    Data4*: array[8, BYTE]

  CLSID*          = GUID
  IID*            = GUID
  KNOWNFOLDERID*  = GUID
  FMTID*          = GUID
  PROPERTYKEY* {.pure.} = object
    fmtid*: FMTID
    pid*:   DWORD

# ============================================================
# CSIDL — специальные папки (устаревший, но широко используемый)
# ============================================================
const
  CSIDL_DESKTOP*                = 0x0000
  CSIDL_INTERNET*               = 0x0001
  CSIDL_PROGRAMS*               = 0x0002
  CSIDL_CONTROLS*               = 0x0003
  CSIDL_PRINTERS*               = 0x0004
  CSIDL_PERSONAL*               = 0x0005  ## My Documents
  CSIDL_FAVORITES*              = 0x0006
  CSIDL_STARTUP*                = 0x0007
  CSIDL_RECENT*                 = 0x0008
  CSIDL_SENDTO*                 = 0x0009
  CSIDL_BITBUCKET*              = 0x000A  ## Recycle Bin
  CSIDL_STARTMENU*              = 0x000B
  CSIDL_MYDOCUMENTS*            = 0x000C
  CSIDL_MYMUSIC*                = 0x000D
  CSIDL_MYVIDEO*                = 0x000E
  CSIDL_DESKTOPDIRECTORY*       = 0x0010
  CSIDL_DRIVES*                 = 0x0011  ## My Computer
  CSIDL_NETWORK*                = 0x0012
  CSIDL_NETHOOD*                = 0x0013
  CSIDL_FONTS*                  = 0x0014
  CSIDL_TEMPLATES*              = 0x0015
  CSIDL_COMMON_STARTMENU*       = 0x0016
  CSIDL_COMMON_PROGRAMS*        = 0x0017
  CSIDL_COMMON_STARTUP*         = 0x0018
  CSIDL_COMMON_DESKTOPDIRECTORY* = 0x0019
  CSIDL_APPDATA*                = 0x001A
  CSIDL_PRINTHOOD*              = 0x001B
  CSIDL_LOCAL_APPDATA*          = 0x001C
  CSIDL_ALTSTARTUP*             = 0x001D
  CSIDL_COMMON_ALTSTARTUP*      = 0x001E
  CSIDL_COMMON_FAVORITES*       = 0x001F
  CSIDL_INTERNET_CACHE*         = 0x0020
  CSIDL_COOKIES*                = 0x0021
  CSIDL_HISTORY*                = 0x0022
  CSIDL_COMMON_APPDATA*         = 0x0023
  CSIDL_WINDOWS*                = 0x0024
  CSIDL_SYSTEM*                 = 0x0025
  CSIDL_PROGRAM_FILES*          = 0x0026
  CSIDL_MYPICTURES*             = 0x0027
  CSIDL_PROFILE*                = 0x0028
  CSIDL_SYSTEMX86*              = 0x0029
  CSIDL_PROGRAM_FILESX86*       = 0x002A
  CSIDL_PROGRAM_FILES_COMMON*   = 0x002B
  CSIDL_PROGRAM_FILES_COMMONX86* = 0x002C
  CSIDL_COMMON_TEMPLATES*       = 0x002D
  CSIDL_COMMON_DOCUMENTS*       = 0x002E
  CSIDL_COMMON_ADMINTOOLS*      = 0x002F
  CSIDL_ADMINTOOLS*             = 0x0030
  CSIDL_CONNECTIONS*            = 0x0031
  CSIDL_COMMON_MUSIC*           = 0x0035
  CSIDL_COMMON_PICTURES*        = 0x0036
  CSIDL_COMMON_VIDEO*           = 0x0037
  CSIDL_RESOURCES*              = 0x0038
  CSIDL_RESOURCES_LOCALIZED*    = 0x0039
  CSIDL_COMMON_OEM_LINKS*       = 0x003A
  CSIDL_CDBURN_AREA*            = 0x003B
  CSIDL_COMPUTERSNEARME*        = 0x003D
  CSIDL_FLAG_CREATE*            = 0x8000
  CSIDL_FLAG_DONT_VERIFY*       = 0x4000
  CSIDL_FLAG_NO_ALIAS*          = 0x1000
  CSIDL_FLAG_PER_USER_INIT*     = 0x0800
  CSIDL_FLAG_MASK*              = 0xFF00

# ============================================================
# KnownFolder flags (SHGetKnownFolderPath dwFlags)
# ============================================================
const
  KF_FLAG_DEFAULT*               = 0x00000000.DWORD
  KF_FLAG_FORCE_APP_DATA_REDIRECTION* = 0x00080000.DWORD
  KF_FLAG_RETURN_FILTER_REDIRECTION_TARGET* = 0x00040000.DWORD
  KF_FLAG_FORCE_PACKAGE_REDIRECTION* = 0x00020000.DWORD
  KF_FLAG_NO_PACKAGE_REDIRECTION* = 0x00010000.DWORD
  KF_FLAG_FORCE_APPCONTAINER_REDIRECTION* = 0x00020000.DWORD
  KF_FLAG_NO_APPCONTAINER_REDIRECTION* = 0x00010000.DWORD
  KF_FLAG_CREATE*                = 0x00008000.DWORD
  KF_FLAG_DONT_VERIFY*           = 0x00004000.DWORD
  KF_FLAG_DONT_UNEXPAND*         = 0x00002000.DWORD
  KF_FLAG_NO_ALIAS*              = 0x00001000.DWORD
  KF_FLAG_INIT*                  = 0x00000800.DWORD
  KF_FLAG_DEFAULT_PATH*          = 0x00000400.DWORD
  KF_FLAG_NOT_PARENT_RELATIVE*   = 0x00000200.DWORD
  KF_FLAG_SIMPLE_IDLIST*         = 0x00000100.DWORD
  KF_FLAG_ALIAS_ONLY*            = 0x80000000.DWORD



# ============================================================
# ShellExecute fMask константы
# ============================================================
const
  SEE_MASK_DEFAULT*          = 0x00000000.ULONG
  SEE_MASK_CLASSNAME*        = 0x00000001.ULONG
  SEE_MASK_CLASSKEY*         = 0x00000003.ULONG
  SEE_MASK_IDLIST*           = 0x00000004.ULONG
  SEE_MASK_INVOKEIDLIST*     = 0x0000000C.ULONG
  SEE_MASK_ICON*             = 0x00000010.ULONG
  SEE_MASK_HOTKEY*           = 0x00000020.ULONG
  SEE_MASK_NOCLOSEPROCESS*   = 0x00000040.ULONG
  SEE_MASK_CONNECTNETDRV*    = 0x00000080.ULONG
  SEE_MASK_NOASYNC*          = 0x00000100.ULONG
  SEE_MASK_FLAG_DDEWAIT*     = 0x00000100.ULONG
  SEE_MASK_DOENVSUBST*       = 0x00000200.ULONG
  SEE_MASK_FLAG_NO_UI*       = 0x00000400.ULONG
  SEE_MASK_UNICODE*          = 0x00004000.ULONG
  SEE_MASK_NO_CONSOLE*       = 0x00008000.ULONG
  SEE_MASK_ASYNCOK*          = 0x00100000.ULONG
  SEE_MASK_HMONITOR*         = 0x00200000.ULONG
  SEE_MASK_NOZONECHECKS*     = 0x00800000.ULONG
  SEE_MASK_NOQUERYCLASSSTORE* = 0x01000000.ULONG
  SEE_MASK_WAITFORINPUTIDLE* = 0x02000000.ULONG
  SEE_MASK_FLAG_LOG_USAGE*   = 0x04000000.ULONG
  SEE_MASK_FLAG_HINST_IS_SITE* = 0x08000000.ULONG

# ============================================================
# BROWSEINFOW
# ============================================================
type
  BFFCALLBACK* = proc(hwnd: HWND; uMsg: UINT; lParam: LPARAM;
                      lpData: LPARAM): INT {.stdcall.}

  BROWSEINFOW* {.pure.} = object
    hwndOwner*:      HWND
    pidlRoot*:       PCIDLIST_ABSOLUTE
    pszDisplayName*: LPWSTR
    lpszTitle*:      LPCWSTR
    ulFlags*:        UINT
    lpfn*:           BFFCALLBACK
    lParam*:         LPARAM
    iImage*:         INT

# ============================================================
# BIF_ flags (SHBrowseForFolder)
# ============================================================
const
  BIF_RETURNONLYFSDIRS*   = 0x00000001.UINT
  BIF_DONTGOBELOWDOMAIN*  = 0x00000002.UINT
  BIF_STATUSTEXT*         = 0x00000004.UINT
  BIF_RETURNFSANCESTORS*  = 0x00000008.UINT
  BIF_EDITBOX*            = 0x00000010.UINT
  BIF_VALIDATE*           = 0x00000020.UINT
  BIF_NEWDIALOGSTYLE*     = 0x00000040.UINT
  BIF_USENEWUI*           = 0x00000050.UINT  ## EDITBOX | NEWDIALOGSTYLE
  BIF_BROWSEINCLUDEURLS*  = 0x00000080.UINT
  BIF_UAHINT*             = 0x00000100.UINT
  BIF_NONEWFOLDERBUTTON*  = 0x00000200.UINT
  BIF_NOTRANSLATETARGETS* = 0x00000400.UINT
  BIF_BROWSEFORCOMPUTER*  = 0x00001000.UINT
  BIF_BROWSEFORPRINTER*   = 0x00002000.UINT
  BIF_BROWSEINCLUDEFILES* = 0x00004000.UINT
  BIF_SHAREABLE*          = 0x00008000.UINT
  BIF_BROWSEFILEJUNCTIONS* = 0x00010000.UINT

# BrowseForFolder callback messages
const
  BFFM_INITIALIZED*       = 1.UINT
  BFFM_SELCHANGED*        = 2.UINT
  BFFM_VALIDATEFAILEDA*   = 3.UINT
  BFFM_VALIDATEFAILEDW*   = 4.UINT
  BFFM_IUNKNOWN*          = 5.UINT
  BFFM_SETSTATUSTEXTA*    = WM_USER + 100
  BFFM_ENABLEOK*          = WM_USER + 101
  BFFM_SETSELECTIONA*     = WM_USER + 102
  BFFM_SETSELECTIONW*     = WM_USER + 103
  BFFM_SETSTATUSTEXTW*    = WM_USER + 104
  BFFM_SETOKTEXT*         = WM_USER + 105
  BFFM_SETEXPANDED*       = WM_USER + 106

# ============================================================
# NOTIFYICONDATAW (системный трей)
# ============================================================
type
  NOTIFYICONIDENTIFIER* {.pure.} = object
    cbSize*: DWORD
    hWnd*:   HWND
    uID*:    UINT
    guidItem*: GUID

# ============================================================
# NIF_ flags (NOTIFYICONDATA.uFlags)
# ============================================================
const
  NIF_MESSAGE*  = 0x00000001.UINT
  NIF_ICON*     = 0x00000002.UINT
  NIF_TIP*      = 0x00000004.UINT
  NIF_STATE*    = 0x00000008.UINT
  NIF_INFO*     = 0x00000010.UINT
  NIF_GUID*     = 0x00000020.UINT
  NIF_REALTIME* = 0x00000040.UINT
  NIF_SHOWTIP*  = 0x00000080.UINT

# NIM_ сообщения (Shell_NotifyIcon dwMessage)
const
  NIM_ADD*        = 0x00000000.DWORD
  NIM_MODIFY*     = 0x00000001.DWORD
  NIM_DELETE*     = 0x00000002.DWORD
  NIM_SETFOCUS*   = 0x00000003.DWORD
  NIM_SETVERSION* = 0x00000004.DWORD

# NOTIFYICON_VERSION
const
  NOTIFYICON_VERSION*   = 3.UINT
  NOTIFYICON_VERSION_4* = 4.UINT

# NIS_ state flags
const
  NIS_HIDDEN*    = 0x00000001.DWORD
  NIS_SHAREDICON* = 0x00000002.DWORD

# NIIF_ balloon icon flags
const
  NIIF_NONE*               = 0x00000000.DWORD
  NIIF_INFO*               = 0x00000001.DWORD
  NIIF_WARNING*            = 0x00000002.DWORD
  NIIF_ERROR*              = 0x00000003.DWORD
  NIIF_USER*               = 0x00000004.DWORD
  NIIF_NOSOUND*            = 0x00000010.DWORD
  NIIF_LARGE_ICON*         = 0x00000020.DWORD
  NIIF_RESPECT_QUIET_TIME* = 0x00000080.DWORD
  NIIF_ICON_MASK*          = 0x0000000F.DWORD

# ============================================================
# SHFILEOPSTRUCTW (SHFileOperation)
# ============================================================
type
  FILEOP_FLAGS* = WORD

# wFunc
const
  FO_MOVE*   = 0x0001.UINT
  FO_COPY*   = 0x0002.UINT
  FO_DELETE* = 0x0003.UINT
  FO_RENAME* = 0x0004.UINT

# FOF_ flags
const
  FOF_MULTIDESTFILES*        = 0x0001.FILEOP_FLAGS
  FOF_CONFIRMMOUSE*          = 0x0002.FILEOP_FLAGS
  FOF_SILENT*                = 0x0004.FILEOP_FLAGS
  FOF_RENAMEONCOLLISION*     = 0x0008.FILEOP_FLAGS
  FOF_NOCONFIRMATION*        = 0x0010.FILEOP_FLAGS
  FOF_WANTMAPPINGHANDLE*     = 0x0020.FILEOP_FLAGS
  FOF_ALLOWUNDO*             = 0x0040.FILEOP_FLAGS
  FOF_FILESONLY*             = 0x0080.FILEOP_FLAGS
  FOF_SIMPLEPROGRESS*        = 0x0100.FILEOP_FLAGS
  FOF_NOCONFIRMMKDIR*        = 0x0200.FILEOP_FLAGS
  FOF_NOERRORUI*             = 0x0400.FILEOP_FLAGS
  FOF_NOCOPYSECURITYATTRIBS* = 0x0800.FILEOP_FLAGS
  FOF_NORECURSION*           = 0x1000.FILEOP_FLAGS
  FOF_NO_CONNECTED_ELEMENTS* = 0x2000.FILEOP_FLAGS
  FOF_WANTNUKEWARNING*       = 0x4000.FILEOP_FLAGS
  FOF_NORECURSEREPARSE*      = 0x8000.FILEOP_FLAGS

# ============================================================
# SHFILEINFOW (SHGetFileInfo)
# ============================================================
type
  SHFILEINFOW* {.pure.} = object
    hIcon*:         HICON
    iIcon*:         INT
    dwAttributes*:  DWORD
    szDisplayName*: array[MAX_PATH, Utf16Char]
    szTypeName*:    array[80, Utf16Char]

# SHGFI_ flags
const
  SHGFI_ICON*              = 0x000000100.UINT
  SHGFI_DISPLAYNAME*       = 0x000000200.UINT
  SHGFI_TYPENAME*          = 0x000000400.UINT
  SHGFI_ATTRIBUTES*        = 0x000000800.UINT
  SHGFI_ICONLOCATION*      = 0x000001000.UINT
  SHGFI_EXETYPE*           = 0x000002000.UINT
  SHGFI_SYSICONINDEX*      = 0x000004000.UINT
  SHGFI_LINKOVERLAY*       = 0x000008000.UINT
  SHGFI_SELECTED*          = 0x000010000.UINT
  SHGFI_ATTR_SPECIFIED*    = 0x000020000.UINT
  SHGFI_LARGEICON*         = 0x000000000.UINT
  SHGFI_SMALLICON*         = 0x000000001.UINT
  SHGFI_OPENICON*          = 0x000000002.UINT
  SHGFI_SHELLICONSIZE*     = 0x000000004.UINT
  SHGFI_PIDL*              = 0x000000008.UINT
  SHGFI_USEFILEATTRIBUTES* = 0x000000010.UINT
  SHGFI_ADDOVERLAYS*       = 0x000000020.UINT
  SHGFI_OVERLAYINDEX*      = 0x000000040.UINT

# ============================================================
# SHSTOCKICONINFO / SHSTOCKICONID
# ============================================================
type
  SHSTOCKICONINFO* {.pure.} = object
    cbSize*:     DWORD
    hIcon*:      HICON
    iSysImageIndex*: INT
    iIcon*:      INT
    szPath*:     array[MAX_PATH, Utf16Char]

  SHSTOCKICONID* = UINT

const
  SIID_DOCNOASSOC*        = 0.SHSTOCKICONID
  SIID_DOCASSOC*          = 1.SHSTOCKICONID
  SIID_APPLICATION*       = 2.SHSTOCKICONID
  SIID_FOLDER*            = 3.SHSTOCKICONID
  SIID_FOLDEROPEN*        = 4.SHSTOCKICONID
  SIID_DRIVE525*          = 5.SHSTOCKICONID
  SIID_DRIVE35*           = 6.SHSTOCKICONID
  SIID_DRIVEREMOVE*       = 7.SHSTOCKICONID
  SIID_DRIVEFIXED*        = 8.SHSTOCKICONID
  SIID_DRIVENET*          = 9.SHSTOCKICONID
  SIID_DRIVENETDISABLED*  = 10.SHSTOCKICONID
  SIID_DRIVECD*           = 11.SHSTOCKICONID
  SIID_DRIVERAM*          = 12.SHSTOCKICONID
  SIID_WORLD*             = 13.SHSTOCKICONID
  SIID_SERVER*            = 15.SHSTOCKICONID
  SIID_PRINTER*           = 16.SHSTOCKICONID
  SIID_MYNETWORK*         = 17.SHSTOCKICONID
  SIID_FIND*              = 22.SHSTOCKICONID
  SIID_HELP*              = 23.SHSTOCKICONID
  SIID_SHARE*             = 28.SHSTOCKICONID
  SIID_LINK*              = 29.SHSTOCKICONID
  SIID_SLOWFILE*          = 30.SHSTOCKICONID
  SIID_RECYCLER*          = 31.SHSTOCKICONID
  SIID_RECYCLERFULL*      = 32.SHSTOCKICONID
  SIID_MEDIACDAUDIO*      = 40.SHSTOCKICONID
  SIID_LOCK*              = 47.SHSTOCKICONID
  SIID_AUTOLIST*          = 49.SHSTOCKICONID
  SIID_PRINTERNET*        = 50.SHSTOCKICONID
  SIID_SERVERSHARE*       = 51.SHSTOCKICONID
  SIID_PRINTERFAX*        = 52.SHSTOCKICONID
  SIID_PRINTERFAXNET*     = 53.SHSTOCKICONID
  SIID_PRINTERFILE*       = 54.SHSTOCKICONID
  SIID_STACK*             = 55.SHSTOCKICONID
  SIID_SVCD*              = 56.SHSTOCKICONID
  SIID_STUFFEDFOLDER*     = 57.SHSTOCKICONID
  SIID_DRIVEUNKNOWN*      = 58.SHSTOCKICONID
  SIID_DRIVEDVD*          = 59.SHSTOCKICONID
  SIID_MEDIADVD*          = 60.SHSTOCKICONID
  SIID_MEDIADVDRAM*       = 61.SHSTOCKICONID
  SIID_MEDIADVDRW*        = 62.SHSTOCKICONID
  SIID_MEDIADVDR*         = 63.SHSTOCKICONID
  SIID_MEDIADVDROM*       = 64.SHSTOCKICONID
  SIID_MEDIACDAUDIOPLUS*  = 65.SHSTOCKICONID
  SIID_MEDIACDRW*         = 66.SHSTOCKICONID
  SIID_MEDIACDR*          = 67.SHSTOCKICONID
  SIID_MEDIACDBURN*       = 68.SHSTOCKICONID
  SIID_MEDIABLANKCD*      = 69.SHSTOCKICONID
  SIID_MEDIACDROM*        = 70.SHSTOCKICONID
  SIID_AUDIOFILES*        = 71.SHSTOCKICONID
  SIID_IMAGEFILES*        = 72.SHSTOCKICONID
  SIID_VIDEOFILES*        = 73.SHSTOCKICONID
  SIID_MIXEDFILES*        = 74.SHSTOCKICONID
  SIID_FOLDERBACK*        = 75.SHSTOCKICONID
  SIID_FOLDERFRONT*       = 76.SHSTOCKICONID
  SIID_SHIELD*            = 77.SHSTOCKICONID
  SIID_WARNING*           = 78.SHSTOCKICONID
  SIID_INFO*              = 79.SHSTOCKICONID
  SIID_ERROR*             = 80.SHSTOCKICONID
  SIID_KEY*               = 81.SHSTOCKICONID
  SIID_SOFTWARE*          = 82.SHSTOCKICONID
  SIID_RENAME*            = 83.SHSTOCKICONID
  SIID_DELETE*            = 84.SHSTOCKICONID
  SIID_MEDIAAUDIODVD*     = 85.SHSTOCKICONID
  SIID_MEDIAMOVIEDVD*     = 86.SHSTOCKICONID
  SIID_MEDIAENHANCEDCD*   = 87.SHSTOCKICONID
  SIID_MEDIAENHANCEDDVD*  = 88.SHSTOCKICONID
  SIID_MEDIAHDDVD*        = 89.SHSTOCKICONID
  SIID_MEDIABLURAY*       = 90.SHSTOCKICONID
  SIID_MEDIAVHDDVD*       = 91.SHSTOCKICONID
  SIID_MEDIADVDPLUSR*     = 92.SHSTOCKICONID
  SIID_MEDIADVDPLUSRW*    = 93.SHSTOCKICONID
  SIID_DESKTOPPC*         = 94.SHSTOCKICONID
  SIID_MOBILEPC*          = 95.SHSTOCKICONID
  SIID_USERS*             = 96.SHSTOCKICONID
  SIID_MEDIASMARTMEDIA*   = 97.SHSTOCKICONID
  SIID_MEDIACOMPACTFLASH* = 98.SHSTOCKICONID
  SIID_DEVICECELLPHONE*   = 99.SHSTOCKICONID
  SIID_DEVICECAMERA*      = 100.SHSTOCKICONID
  SIID_DEVICEVIDEOCAMERA* = 101.SHSTOCKICONID
  SIID_DEVICEAUDIOPLAYER* = 102.SHSTOCKICONID
  SIID_NETWORKCONNECT*    = 103.SHSTOCKICONID
  SIID_INTERNET*          = 104.SHSTOCKICONID
  SIID_ZIPFILE*           = 105.SHSTOCKICONID
  SIID_SETTINGS*          = 106.SHSTOCKICONID
  SIID_DRIVEHDDVD*        = 132.SHSTOCKICONID
  SIID_DRIVEBD*           = 133.SHSTOCKICONID
  SIID_MEDIAHDDVDROM*     = 134.SHSTOCKICONID
  SIID_MEDIAHDDVDR*       = 135.SHSTOCKICONID
  SIID_MEDIAHDDVDRAM*     = 136.SHSTOCKICONID
  SIID_MEDIABDROM*        = 137.SHSTOCKICONID
  SIID_MEDIABDR*          = 138.SHSTOCKICONID
  SIID_MEDIABDRE*         = 139.SHSTOCKICONID
  SIID_CLUSTEREDDRIVE*    = 140.SHSTOCKICONID
  SIID_MAX_ICONS*         = 181.SHSTOCKICONID

# SHGSI_ flags (SHGetStockIconInfo)
const
  SHGSI_ICONLOCATION* = 0.UINT
  SHGSI_ICON*         = SHGFI_ICON
  SHGSI_SYSICONINDEX* = SHGFI_SYSICONINDEX
  SHGSI_LINKOVERLAY*  = SHGFI_LINKOVERLAY
  SHGSI_SELECTED*     = SHGFI_SELECTED
  SHGSI_LARGEICON*    = SHGFI_LARGEICON
  SHGSI_SMALLICON*    = SHGFI_SMALLICON
  SHGSI_SHELLICONSIZE* = SHGFI_SHELLICONSIZE

# ============================================================
# SHQUERYRBINFO (SHQueryRecycleBin)
# ============================================================
type
  SHQUERYRBINFO* {.pure.} = object
    cbSize*:   DWORD
    i64Size*:  LONGLONG
    i64NumItems*: LONGLONG

# SHERB_ flags (SHEmptyRecycleBin)
const
  SHERB_NOCONFIRMATION* = 0x00000001.DWORD
  SHERB_NOPROGRESSUI*   = 0x00000002.DWORD
  SHERB_NOSOUND*        = 0x00000004.DWORD

# ============================================================
# APPBARDATA (SHAppBarMessage)
# ============================================================
type
  APPBARDATA* {.pure.} = object
    cbSize*:          DWORD
    hWnd*:            HWND
    uCallbackMessage*: UINT
    uEdge*:           UINT
    rc*:              RECT
    lParam*:          LPARAM

# ABM_ messages
const
  ABM_NEW*           = 0x00000000.DWORD
  ABM_REMOVE*        = 0x00000001.DWORD
  ABM_QUERYPOS*      = 0x00000002.DWORD
  ABM_SETPOS*        = 0x00000003.DWORD
  ABM_GETSTATE*      = 0x00000004.DWORD
  ABM_GETTASKBARPOS* = 0x00000005.DWORD
  ABM_ACTIVATE*      = 0x00000006.DWORD
  ABM_GETAUTOHIDEBAR* = 0x00000007.DWORD
  ABM_SETAUTOHIDEBAR* = 0x00000008.DWORD
  ABM_WINDOWPOSCHANGED* = 0x00000009.DWORD
  ABM_SETSTATE*      = 0x0000000A.DWORD
  ABM_GETAUTOHIDEBAREX* = 0x0000000B.DWORD
  ABM_SETAUTOHIDEBAREX* = 0x0000000C.DWORD

# ABE_ edge constants
const
  ABE_LEFT*   = 0.UINT
  ABE_TOP*    = 1.UINT
  ABE_RIGHT*  = 2.UINT
  ABE_BOTTOM* = 3.UINT

# ABS_ state bits
const
  ABS_AUTOHIDE*    = 0x0000001.DWORD
  ABS_ALWAYSONTOP* = 0x0000002.DWORD

# ABN_ callback notifications
const
  ABN_STATECHANGE*    = 0x0000000
  ABN_POSCHANGED*     = 0x0000001
  ABN_FULLSCREENAPP*  = 0x0000002
  ABN_WINDOWARRANGE*  = 0x0000003

# ============================================================
# ASSOCF / ASSOCSTR / ASSOCKEY (AssocQueryString)
# ============================================================
type
  ASSOCF*   = DWORD
  ASSOCSTR* = INT
  ASSOCKEY* = INT

const
  # ASSOCF flags
  ASSOCF_NONE*                  = 0x00000000.ASSOCF
  ASSOCF_INIT_NOREMAPCLSID*     = 0x00000001.ASSOCF
  ASSOCF_INIT_BYEXENAME*        = 0x00000002.ASSOCF
  ASSOCF_OPEN_BYEXENAME*        = 0x00000002.ASSOCF
  ASSOCF_INIT_DEFAULTTOSTAR*    = 0x00000004.ASSOCF
  ASSOCF_INIT_DEFAULTTOFOLDER*  = 0x00000008.ASSOCF
  ASSOCF_NOUSERSETTINGS*        = 0x00000010.ASSOCF
  ASSOCF_NOTRUNCATE*            = 0x00000020.ASSOCF
  ASSOCF_VERIFY*                = 0x00000040.ASSOCF
  ASSOCF_REMAPRUNDLL*           = 0x00000080.ASSOCF
  ASSOCF_NOFIXUPS*              = 0x00000100.ASSOCF
  ASSOCF_IGNOREBASECLASS*       = 0x00000200.ASSOCF
  ASSOCF_INIT_IGNOREUNKNOWN*    = 0x00000400.ASSOCF
  ASSOCF_INIT_FIXED_PROGID*     = 0x00000800.ASSOCF
  ASSOCF_IS_PROTOCOL*           = 0x00001000.ASSOCF
  ASSOCF_INIT_FOR_FILE*         = 0x00002000.ASSOCF

  # ASSOCSTR values
  ASSOCSTR_COMMAND*             = 1.ASSOCSTR
  ASSOCSTR_EXECUTABLE*          = 2.ASSOCSTR
  ASSOCSTR_FRIENDLYDOCNAME*     = 3.ASSOCSTR
  ASSOCSTR_FRIENDLYAPPNAME*     = 4.ASSOCSTR
  ASSOCSTR_NOOPEN*              = 5.ASSOCSTR
  ASSOCSTR_SHELLNEWVALUE*       = 6.ASSOCSTR
  ASSOCSTR_DDECOMMAND*          = 7.ASSOCSTR
  ASSOCSTR_DDEIFEXEC*           = 8.ASSOCSTR
  ASSOCSTR_DDEAPPLICATION*      = 9.ASSOCSTR
  ASSOCSTR_DDETOPIC*            = 10.ASSOCSTR
  ASSOCSTR_INFOTIP*             = 11.ASSOCSTR
  ASSOCSTR_QUICKTIP*            = 12.ASSOCSTR
  ASSOCSTR_TILEINFO*            = 13.ASSOCSTR
  ASSOCSTR_CONTENTTYPE*         = 14.ASSOCSTR
  ASSOCSTR_DEFAULTICON*         = 15.ASSOCSTR
  ASSOCSTR_SHELLEXTENSION*      = 16.ASSOCSTR
  ASSOCSTR_DROPTARGET*          = 17.ASSOCSTR
  ASSOCSTR_DELEGATEEXECUTE*     = 18.ASSOCSTR
  ASSOCSTR_SUPPORTED_URI_PROTOCOLS* = 19.ASSOCSTR
  ASSOCSTR_PROGID*              = 20.ASSOCSTR
  ASSOCSTR_APPID*               = 21.ASSOCSTR
  ASSOCSTR_APPPUBLISHER*        = 22.ASSOCSTR
  ASSOCSTR_APPICONREFERENCE*    = 23.ASSOCSTR
  ASSOCSTR_MAX*                 = 24.ASSOCSTR

# ============================================================
# OPENASINFO (SHOpenWithDialog)
# ============================================================
type
  OPEN_AS_INFO_FLAGS* = UINT

const
  OAIF_ALLOW_REGISTRATION* = 0x00000001.OPEN_AS_INFO_FLAGS
  OAIF_REGISTER_EXT*       = 0x00000002.OPEN_AS_INFO_FLAGS
  OAIF_EXEC*               = 0x00000004.OPEN_AS_INFO_FLAGS
  OAIF_FORCE_REGISTRATION* = 0x00000008.OPEN_AS_INFO_FLAGS
  OAIF_HIDE_REGISTRATION*  = 0x00000020.OPEN_AS_INFO_FLAGS
  OAIF_URL_PROTOCOL*       = 0x00000040.OPEN_AS_INFO_FLAGS
  OAIF_FILE_IS_URI*        = 0x00000080.OPEN_AS_INFO_FLAGS

type
  OPENASINFO* {.pure.} = object
    pcszFile*:      LPCWSTR
    pcszClass*:     LPCWSTR
    oaifInFlags*:   OPEN_AS_INFO_FLAGS

# ============================================================
# SHObjectProperties dwType
# ============================================================
const
  SHOP_PRINTERNAME* = 0x00000001.DWORD
  SHOP_FILEPATH*    = 0x00000002.DWORD
  SHOP_VOLUMEGUID*  = 0x00000004.DWORD

# ============================================================
# SHChangeNotify events (wEventId)
# ============================================================
const
  SHCNE_RENAMEITEM*       = 0x00000001.LONG
  SHCNE_CREATE*           = 0x00000002.LONG
  SHCNE_DELETE*           = 0x00000004.LONG
  SHCNE_MKDIR*            = 0x00000008.LONG
  SHCNE_RMDIR*            = 0x00000010.LONG
  SHCNE_MEDIAINSERTED*    = 0x00000020.LONG
  SHCNE_MEDIAREMOVED*     = 0x00000040.LONG
  SHCNE_DRIVEREMOVED*     = 0x00000080.LONG
  SHCNE_DRIVEADD*         = 0x00000100.LONG
  SHCNE_NETSHARE*         = 0x00000200.LONG
  SHCNE_NETUNSHARE*       = 0x00000400.LONG
  SHCNE_ATTRIBUTES*       = 0x00000800.LONG
  SHCNE_UPDATEDIR*        = 0x00001000.LONG
  SHCNE_UPDATEITEM*       = 0x00002000.LONG
  SHCNE_SERVERDISCONNECT* = 0x00004000.LONG
  SHCNE_UPDATEIMAGE*      = 0x00008000.LONG
  SHCNE_DRIVEADDGUI*      = 0x00010000.LONG
  SHCNE_RENAMEFOLDER*     = 0x00020000.LONG
  SHCNE_FREESPACE*        = 0x00040000.LONG
  SHCNE_EXTENDED_EVENT*   = 0x04000000.LONG
  SHCNE_ASSOCCHANGED*     = 0x08000000.LONG
  SHCNE_DISKEVENTS*       = 0x0002381F.LONG
  SHCNE_GLOBALEVENTS*     = 0x0C0581E0.LONG
  SHCNE_ALLEVENTS*        = 0x7FFFFFFF.LONG
  SHCNE_INTERRUPT*        = cast[LONG](0x80000000'u32)

# SHCNF_ flags (uFlags)
const
  SHCNF_IDLIST*    = 0x0000.UINT
  SHCNF_PATHA*     = 0x0001.UINT
  SHCNF_PRINTERA*  = 0x0002.UINT
  SHCNF_DWORD*     = 0x0003.UINT
  SHCNF_PATHW*     = 0x0005.UINT
  SHCNF_PRINTERW*  = 0x0006.UINT
  SHCNF_TYPE*      = 0x00FF.UINT
  SHCNF_FLUSH*     = 0x1000.UINT
  SHCNF_FLUSHNOWAIT* = 0x3000.UINT
  SHCNF_NOTIFYRECURSIVE* = 0x10000.UINT

type
  SHChangeNotifyEntry* {.pure.} = object
    pidl*:     PCIDLIST_ABSOLUTE
    fRecursive*: BOOL

# ============================================================
# QUERY_USER_NOTIFICATION_STATE (SHQueryUserNotificationState)
# ============================================================
type
  QUERY_USER_NOTIFICATION_STATE* = INT

const
  QUNS_NOT_PRESENT*              = 1.QUERY_USER_NOTIFICATION_STATE
  QUNS_BUSY*                     = 2.QUERY_USER_NOTIFICATION_STATE
  QUNS_RUNNING_D3D_FULL_SCREEN*  = 3.QUERY_USER_NOTIFICATION_STATE
  QUNS_PRESENTATION_MODE*        = 4.QUERY_USER_NOTIFICATION_STATE
  QUNS_ACCEPTS_NOTIFICATIONS*    = 5.QUERY_USER_NOTIFICATION_STATE
  QUNS_QUIET_TIME*               = 6.QUERY_USER_NOTIFICATION_STATE
  QUNS_APP*                      = 7.QUERY_USER_NOTIFICATION_STATE

# ============================================================
# HUSKEY (shlwapi registry helpers)
# ============================================================
type
  HUSKEY* = HANDLE

  SHREGDEL_FLAGS* = UINT

const
  SHREGDEL_DEFAULT* = 0x00000000.SHREGDEL_FLAGS
  SHREGDEL_HKCU*    = 0x00000001.SHREGDEL_FLAGS
  SHREGDEL_HKLM*    = 0x00000010.SHREGDEL_FLAGS
  SHREGDEL_BOTH*    = 0x00000011.SHREGDEL_FLAGS

  SHREGENUM_DEFAULT* = 0.UINT
  SHREGENUM_HKCU*    = 1.UINT
  SHREGENUM_HKLM*    = 2.UINT
  SHREGENUM_BOTH*    = 3.UINT

  SRRF_RT_REG_NONE*    = 0x00000001.DWORD
  SRRF_RT_REG_SZ*      = 0x00000002.DWORD
  SRRF_RT_REG_EXPAND_SZ* = 0x00000004.DWORD
  SRRF_RT_REG_BINARY*  = 0x00000008.DWORD
  SRRF_RT_REG_DWORD*   = 0x00000010.DWORD
  SRRF_RT_REG_MULTI_SZ* = 0x00000020.DWORD
  SRRF_RT_REG_QWORD*   = 0x00000040.DWORD
  SRRF_RT_ANY*         = 0x0000FFFF.DWORD
  SRRF_NOEXPAND*       = 0x10000000.DWORD
  SRRF_ZEROONFAILURE*  = 0x20000000.DWORD
  SRRF_KEEPTYPE*       = 0x40000000.DWORD

# REGSAM
type
  REGSAM* = DWORD

# ============================================================
# URL_ flags (shlwapi UrlXxx)
# ============================================================
type
  URLIS* = UINT

const
  URLIS_URL*          = 0.URLIS
  URLIS_OPAQUE*       = 1.URLIS
  URLIS_NOHISTORY*    = 2.URLIS
  URLIS_FILEURL*      = 3.URLIS
  URLIS_APPLIABLE*    = 4.URLIS
  URLIS_DIRECTORY*    = 5.URLIS
  URLIS_HASQUERY*     = 6.URLIS

  URL_ESCAPE_SPACES_ONLY*      = 0x04000000.DWORD
  URL_ESCAPE_PERCENT*          = 0x00001000.DWORD
  URL_ESCAPE_SEGMENT_ONLY*     = 0x00002000.DWORD
  URL_DONT_ESCAPE_EXTRA_INFO*  = 0x02000000.DWORD
  URL_ESCAPE_ASCII_URI_COMPONENT* = 0x00080000.DWORD
  URL_UNESCAPE_INPLACE*        = 0x00100000.DWORD
  URL_UNESCAPE_HIGH_ANSI_ONLY* = 0x00400000.DWORD
  URL_CONVERT_IF_DOSPATH*      = 0x00200000.DWORD
  URL_APPLY_DEFAULT*           = 0x00000001.DWORD
  URL_APPLY_GUESSSCHEME*       = 0x00000002.DWORD
  URL_APPLY_GUESSFILE*         = 0x00000004.DWORD
  URL_APPLY_FORCEAPPLY*        = 0x00000008.DWORD

  URL_PART_NONE*      = 0.DWORD
  URL_PART_SCHEME*    = 1.DWORD
  URL_PART_HOSTNAME*  = 2.DWORD
  URL_PART_USERNAME*  = 3.DWORD
  URL_PART_PASSWORD*  = 4.DWORD
  URL_PART_PORT*      = 5.DWORD
  URL_PART_QUERY*     = 6.DWORD

# ============================================================
# SHAutoComplete flags
# ============================================================
const
  SHACF_DEFAULT*                = 0x00000000.DWORD
  SHACF_FILESYSTEM*             = 0x00000001.DWORD
  SHACF_URLALL*                 = 0x00000006.DWORD
  SHACF_URLHISTORY*             = 0x00000002.DWORD
  SHACF_URLMRU*                 = 0x00000004.DWORD
  SHACF_USETAB*                 = 0x00000008.DWORD
  SHACF_FILESYS_ONLY*           = 0x00000010.DWORD
  SHACF_FILESYS_DIRS*           = 0x00000020.DWORD
  SHACF_AUTOSUGGEST_FORCE_ON*   = 0x10000000.DWORD
  SHACF_AUTOSUGGEST_FORCE_OFF*  = 0x20000000.DWORD
  SHACF_AUTOAPPEND_FORCE_ON*    = 0x40000000.DWORD
  SHACF_AUTOAPPEND_FORCE_OFF*   = 0x80000000.DWORD

# ============================================================
# SFGAO_ — Shell Folder GetAttributesOf flags
# ============================================================
const
  SFGAO_CANCOPY*          = 0x00000001.SFGAOF
  SFGAO_CANMOVE*          = 0x00000002.SFGAOF
  SFGAO_CANLINK*          = 0x00000004.SFGAOF
  SFGAO_STORAGE*          = 0x00000008.SFGAOF
  SFGAO_CANRENAME*        = 0x00000010.SFGAOF
  SFGAO_CANDELETE*        = 0x00000020.SFGAOF
  SFGAO_HASPROPSHEET*     = 0x00000040.SFGAOF
  SFGAO_DROPTARGET*       = 0x00000100.SFGAOF
  SFGAO_CAPABILITYMASK*   = 0x00000177.SFGAOF
  SFGAO_SYSTEM*           = 0x00001000.SFGAOF
  SFGAO_ENCRYPTED*        = 0x00002000.SFGAOF
  SFGAO_ISSLOW*           = 0x00004000.SFGAOF
  SFGAO_GHOSTED*          = 0x00008000.SFGAOF
  SFGAO_LINK*             = 0x00010000.SFGAOF
  SFGAO_SHARE*            = 0x00020000.SFGAOF
  SFGAO_READONLY*         = 0x00040000.SFGAOF
  SFGAO_HIDDEN*           = 0x00080000.SFGAOF
  SFGAO_DISPLAYATTRMASK*  = 0x000FC000.SFGAOF
  SFGAO_NONENUMERATED*    = 0x00100000.SFGAOF
  SFGAO_NEWCONTENT*       = 0x00200000.SFGAOF
  SFGAO_CANMONIKER*       = 0x00400000.SFGAOF
  SFGAO_HASSTORAGE*       = 0x00400000.SFGAOF
  SFGAO_STREAM*           = 0x00400000.SFGAOF
  SFGAO_STORAGEANCESTOR*  = 0x00800000.SFGAOF
  SFGAO_VALIDATE*         = 0x01000000.SFGAOF
  SFGAO_REMOVABLE*        = 0x02000000.SFGAOF
  SFGAO_COMPRESSED*       = 0x04000000.SFGAOF
  SFGAO_BROWSABLE*        = 0x08000000.SFGAOF
  SFGAO_FILESYSANCESTOR*  = 0x10000000.SFGAOF
  SFGAO_FOLDER*           = 0x20000000.SFGAOF
  SFGAO_FILESYSTEM*       = 0x40000000.SFGAOF
  SFGAO_STORAGECAPMASK*   = 0x70C50008.SFGAOF
  SFGAO_HASSUBFOLDER*     = 0x80000000.SFGAOF
  SFGAO_CONTENTSMASK*     = 0x80000000.SFGAOF
  SFGAO_PKEYSFGAOMASK*    = 0x81044000.SFGAOF

# ============================================================
# COM COINIT_ flags (CoInitializeEx)
# ============================================================
const
  COINIT_APARTMENTTHREADED* = 0x2.DWORD
  COINIT_MULTITHREADED*     = 0x0.DWORD
  COINIT_DISABLE_OLE1DDE*   = 0x4.DWORD
  COINIT_SPEED_OVER_MEMORY* = 0x8.DWORD

# ============================================================
# CLSCTX_ flags (CoCreateInstance)
# ============================================================
const
  CLSCTX_INPROC_SERVER*    = 0x1.DWORD
  CLSCTX_INPROC_HANDLER*   = 0x2.DWORD
  CLSCTX_LOCAL_SERVER*     = 0x4.DWORD
  CLSCTX_INPROC_SERVER16*  = 0x8.DWORD
  CLSCTX_REMOTE_SERVER*    = 0x10.DWORD
  CLSCTX_INPROC_HANDLER16* = 0x20.DWORD
  CLSCTX_NO_CODE_DOWNLOAD* = 0x400.DWORD
  CLSCTX_NO_CUSTOM_MARSHAL* = 0x1000.DWORD
  CLSCTX_ENABLE_CODE_DOWNLOAD* = 0x2000.DWORD
  CLSCTX_NO_FAILURE_LOG*   = 0x4000.DWORD
  CLSCTX_DISABLE_AAA*      = 0x8000.DWORD
  CLSCTX_ENABLE_AAA*       = 0x10000.DWORD
  CLSCTX_FROM_DEFAULT_CONTEXT* = 0x20000.DWORD
  CLSCTX_ACTIVATE_X86_SERVER* = 0x40000.DWORD
  CLSCTX_ACTIVATE_64_BIT_SERVER* = 0x80000.DWORD
  CLSCTX_ENABLE_CLOAKING*  = 0x100000.DWORD
  CLSCTX_APPCONTAINER*     = 0x400000.DWORD
  CLSCTX_ACTIVATE_AAA_AS_IU* = 0x800000.DWORD
  CLSCTX_PS_DLL*           = 0x80000000.DWORD
  CLSCTX_ALL* = CLSCTX_INPROC_SERVER or CLSCTX_INPROC_HANDLER or CLSCTX_LOCAL_SERVER

# ============================================================
# HRESULT общие значения (Shell context)
# ============================================================
const
  S_OK*    = 0x00000000.HRESULT
  S_FALSE* = 0x00000001.HRESULT
  E_NOTIMPL*    = cast[HRESULT](0x80004001'u32)
  E_NOINTERFACE* = cast[HRESULT](0x80004002'u32)
  E_POINTER*    = cast[HRESULT](0x80004003'u32)
  E_ABORT*      = cast[HRESULT](0x80004004'u32)
  E_FAIL*       = cast[HRESULT](0x80004005'u32)
  E_UNEXPECTED* = cast[HRESULT](0x8000FFFF'u32)
  E_ACCESSDENIED* = cast[HRESULT](0x80070005'u32)
  E_HANDLE*     = cast[HRESULT](0x80070006'u32)
  E_OUTOFMEMORY* = cast[HRESULT](0x8007000E'u32)
  E_INVALIDARG* = cast[HRESULT](0x80070057'u32)
  E_PENDING*    = cast[HRESULT](0x8000000A'u32)

# Shell-специфичные HRESULT
const
  COPYENGINE_S_YES*                  = 0x00270001.HRESULT
  COPYENGINE_S_NOT_HANDLED*          = 0x00270003.HRESULT
  COPYENGINE_S_USER_IGNORED*         = 0x00270004.HRESULT
  COPYENGINE_S_MERGE*                = 0x00270005.HRESULT
  COPYENGINE_S_DONT_PROCESS_CHILDREN* = 0x00270008.HRESULT
  COPYENGINE_S_ALREADY_DONE*         = 0x0027000A.HRESULT
  COPYENGINE_S_PENDING*              = 0x0027000B.HRESULT
  COPYENGINE_S_KEEP_BOTH*            = 0x0027000C.HRESULT
  COPYENGINE_E_USER_CANCELLED*       = cast[HRESULT](0x80270000'u32)
  COPYENGINE_E_REQUIRES_ELEVATION*   = cast[HRESULT](0x80270003'u32)
  COPYENGINE_E_SAME_FILE*            = cast[HRESULT](0x80270009'u32)
  COPYENGINE_E_DIFF_DIR*             = cast[HRESULT](0x8027000A'u32)
  COPYENGINE_E_MANY_SRC_1_DEST*      = cast[HRESULT](0x8027000B'u32)
  COPYENGINE_E_DEST_SUBTREE*         = cast[HRESULT](0x8027000C'u32)
  COPYENGINE_E_DEST_SAME_TREE*       = cast[HRESULT](0x8027000D'u32)
  COPYENGINE_E_FLD_IS_FILE_DEST*     = cast[HRESULT](0x8027000E'u32)
  COPYENGINE_E_FILE_IS_FLD_DEST*     = cast[HRESULT](0x8027000F'u32)
  COPYENGINE_E_FILE_TOO_LARGE*       = cast[HRESULT](0x80270010'u32)
  COPYENGINE_E_REMOVABLE_FULL*       = cast[HRESULT](0x80270011'u32)
  COPYENGINE_E_DEST_IS_RO_CD*        = cast[HRESULT](0x80270012'u32)
  COPYENGINE_E_DEST_IS_RW_CD*        = cast[HRESULT](0x80270013'u32)
  COPYENGINE_E_DEST_IS_AUDIO_CD*     = cast[HRESULT](0x80270014'u32)
  COPYENGINE_E_DEST_IS_RO_DVD*       = cast[HRESULT](0x80270015'u32)
  COPYENGINE_E_DEST_IS_RW_DVD*       = cast[HRESULT](0x80270016'u32)
  COPYENGINE_E_DEST_IS_AUDIO_DVD*    = cast[HRESULT](0x80270017'u32)
  COPYENGINE_E_ACCESS_DENIED_SRC*    = cast[HRESULT](0x80270018'u32)
  COPYENGINE_E_ACCESS_DENIED_DEST*   = cast[HRESULT](0x80270019'u32)
  COPYENGINE_E_PATH_TOO_DEEP_SRC*    = cast[HRESULT](0x8027001A'u32)
  COPYENGINE_E_PATH_TOO_DEEP_DEST*   = cast[HRESULT](0x8027001B'u32)
  COPYENGINE_E_ROOT_MOVE*            = cast[HRESULT](0x8027001C'u32)
  COPYENGINE_E_CONNECTED_FILES*      = cast[HRESULT](0x8027001D'u32)
  COPYENGINE_E_SHARING_VIOLATION_SRC* = cast[HRESULT](0x8027001E'u32)
  COPYENGINE_E_SHARING_VIOLATION_DEST* = cast[HRESULT](0x8027001F'u32)
  COPYENGINE_E_ALREADY_EXISTS_NORMAL* = cast[HRESULT](0x80270020'u32)
  COPYENGINE_E_ALREADY_EXISTS_READONLY* = cast[HRESULT](0x80270021'u32)
  COPYENGINE_E_ALREADY_EXISTS_SYSTEM* = cast[HRESULT](0x80270022'u32)
  COPYENGINE_E_ALREADY_EXISTS_FOLDER* = cast[HRESULT](0x80270023'u32)
  COPYENGINE_E_INVALID_FILES_SRC*    = cast[HRESULT](0x80270024'u32)
  COPYENGINE_E_INVALID_FILES_DEST*   = cast[HRESULT](0x80270025'u32)
  COPYENGINE_E_PATH_TOO_LONG*        = cast[HRESULT](0x80270026'u32)
  COPYENGINE_E_NEWFILE_NAME_TOO_LONG* = cast[HRESULT](0x80270027'u32)
  COPYENGINE_E_NEWFOLDER_NAME_TOO_LONG* = cast[HRESULT](0x80270028'u32)
  COPYENGINE_E_NET_DISCONNECT_SRC*   = cast[HRESULT](0x80270029'u32)
  COPYENGINE_E_NET_DISCONNECT_DEST*  = cast[HRESULT](0x8027002A'u32)
  COPYENGINE_E_CANT_MOVE_FLD_INTO_ITSELF* = cast[HRESULT](0x8027002B'u32)
  COPYENGINE_E_DEST_LOCKED*          = cast[HRESULT](0x8027002D'u32)
  COPYENGINE_E_HARD_LINK_LIMIT*      = cast[HRESULT](0x8027002E'u32)

# ============================================================
# IShellFolder stub (COM-интерфейс — только для proc-типов)
# ============================================================
type
  IShellFolder* {.pure.} = object
    lpVtbl*: pointer   ## полный vtbl определяется при необходимости

# ============================================================
# Известные GUIDs для Shell
# ============================================================
## Использование: var clsid = CLSID_ShellLink; CoCreateInstance(addr clsid, ...)
var
  CLSID_ShellLink* = GUID(
    Data1: 0x00021401, Data2: 0x0000, Data3: 0x0000,
    Data4: [0xC0'u8,0x00,0x00,0x00,0x00,0x00,0x00,0x46])

  IID_IShellLinkW* = GUID(
    Data1: 0x000214F9, Data2: 0x0000, Data3: 0x0000,
    Data4: [0xC0'u8,0x00,0x00,0x00,0x00,0x00,0x00,0x46])

  IID_IPersistFile* = GUID(
    Data1: 0x0000010B, Data2: 0x0000, Data3: 0x0000,
    Data4: [0xC0'u8,0x00,0x00,0x00,0x00,0x00,0x00,0x46])

  IID_IShellItem* = GUID(
    Data1: 0x43826D1E, Data2: 0xE718'u16, Data3: 0x42EE'u16,
    Data4: [0xBC'u8,0x55,0xA1,0xE2,0x61,0xC3,0x7B,0xFE])

  IID_IShellItem2* = GUID(
    Data1: 0x7E9FB0D3, Data2: 0x6B19'u16, Data3: 0x4173'u16,
    Data4: [0xAE'u8,0xAB,0x26,0x4B,0x68,0x84,0xD4,0xF8])

  CLSID_FileOpenDialog* = GUID(
    Data1: 0xDC1C5A9C'u32, Data2: 0xE88A'u16, Data3: 0x4DDE'u16,
    Data4: [0xA5'u8,0xA1,0x60,0xF8,0x2A,0x20,0x89,0x2D])

  CLSID_FileSaveDialog* = GUID(
    Data1: 0xC0B4E2F3'u32, Data2: 0xBA21'u16, Data3: 0x4773'u16,
    Data4: [0x8D'u8,0xBA,0x33,0x5E,0xC9,0x46,0xEB,0x8B])

  IID_IFileDialog* = GUID(
    Data1: 0x42F85136, Data2: 0xDB7E'u16, Data3: 0x439C'u16,
    Data4: [0x85'u8,0xF1,0xE4,0x07,0x5D,0x13,0x5F,0xC8])

  IID_IFileOpenDialog* = GUID(
    Data1: 0xD57C7288'u32, Data2: 0xD4AD'u16, Data3: 0x4768'u16,
    Data4: [0xBE'u8,0x02,0x9D,0x96,0x95,0x32,0xD9,0x60])

  IID_IFileSaveDialog* = GUID(
    Data1: 0x84BCCD23'u32, Data2: 0x5FDE'u16, Data3: 0x4CDB'u16,
    Data4: [0xAE'u8,0xA4,0xAF,0x64,0xB8,0x3D,0x78,0xAB])

  IID_ITaskbarList3* = GUID(
    Data1: 0xEA1AFB91'u32, Data2: 0x9E28'u16, Data3: 0x4B86'u16,
    Data4: [0x90'u8,0xE9,0x9E,0x9F,0x8A,0x5E,0xEF,0xAF])

  CLSID_TaskbarList* = GUID(
    Data1: 0x56FDF344, Data2: 0xFD6D'u16, Data3: 0x11D0'u16,
    Data4: [0x95'u8,0x8A,0x00,0x60,0x97,0xC9,0xA0,0x90])






# ============================================================
# ERROR_SUCCESS (если не определён ранее)
# ============================================================
when not declared(ERROR_SUCCESS):
  const ERROR_SUCCESS* = 0.DWORD




  # # ============================================================
  # # РАЗДЕЛ: Константы LOGFONTW — добавить в секцию констант GDI
  # # ============================================================
const
  LF_FACESIZE*          = 32
  LF_FULLFACESIZE*      = 64


# ============================================================
# РАЗДЕЛ: Структура DEVMODEW — используется PrintDlg / PageSetupDlg
# Добавить в секцию "Структуры — печать / устройства"
# ============================================================
const
  CCHDEVICENAME* = 32
  CCHFORMNAME*   = 32

type
  # DEVMODEW — дубликат, первое объявление выше
  # dmDeviceName*:       array[CCHDEVICENAME, Utf16Char]
  # dmSpecVersion*:      WORD
  # dmDriverVersion*:    WORD
  # dmSize*:             WORD
  # dmDriverExtra*:      WORD
  # dmFields*:           DWORD
  # ## Объединение: позиция/размер бумаги (union)
  # dmOrientation*:      INT16
  # dmPaperSize*:        INT16
  # dmPaperLength*:      INT16
  # dmPaperWidth*:       INT16
  # dmScale*:            INT16
  # dmCopies*:           INT16
  # dmDefaultSource*:    INT16
  # dmPrintQuality*:     INT16
  # ## Конец union-части
  # dmColor*:            INT16
  # dmDuplex*:           INT16
  # dmYResolution*:      INT16
  # dmTTOption*:         INT16
  # dmCollate*:          INT16
  # dmFormName*:         array[CCHFORMNAME, Utf16Char]
  # dmLogPixels*:        WORD
  # dmBitsPerPel*:       DWORD
  # dmPelsWidth*:        DWORD
  # dmPelsHeight*:       DWORD
  # dmDisplayFlags*:     DWORD          ## или dmNup
  # dmDisplayFrequency*: DWORD
  # dmICMMethod*:        DWORD
  # dmICMIntent*:        DWORD
  # dmMediaType*:        DWORD
  # dmDitherType*:       DWORD
  # dmReserved1*:        DWORD
  # dmReserved2*:        DWORD
  # dmPanningWidth*:     DWORD
  # dmPanningHeight*:    DWORD

  LPDEVMODEW* = ptr DEVMODEW


# ============================================================
# РАЗДЕЛ: Константы DEVMODEW.dmFields
# ============================================================
const
  DM_ORIENTATION*         = 0x00000001.DWORD
  DM_PAPERSIZE*           = 0x00000002.DWORD
  DM_PAPERLENGTH*         = 0x00000004.DWORD
  DM_PAPERWIDTH*          = 0x00000008.DWORD
  DM_SCALE*               = 0x00000010.DWORD
  DM_POSITION*            = 0x00000020.DWORD
  DM_NUP*                 = 0x00000040.DWORD
  DM_DISPLAYORIENTATION*  = 0x00000080.DWORD
  DM_COPIES*              = 0x00000100.DWORD
  DM_DEFAULTSOURCE*       = 0x00000200.DWORD
  DM_PRINTQUALITY*        = 0x00000400.DWORD
  DM_COLOR*               = 0x00000800.DWORD
  DM_DUPLEX*              = 0x00001000.DWORD
  DM_YRESOLUTION*         = 0x00002000.DWORD
  DM_TTOPTION*            = 0x00004000.DWORD
  DM_COLLATE*             = 0x00008000.DWORD
  DM_FORMNAME*            = 0x00010000.DWORD
  DM_LOGPIXELS*           = 0x00020000.DWORD
  DM_BITSPERPEL*          = 0x00040000.DWORD
  DM_PELSWIDTH*           = 0x00080000.DWORD
  DM_PELSHEIGHT*          = 0x00100000.DWORD
  DM_DISPLAYFLAGS*        = 0x00200000.DWORD
  DM_DISPLAYFREQUENCY*    = 0x00400000.DWORD
  DM_ICMMETHOD*           = 0x00800000.DWORD
  DM_ICMINTENT*           = 0x01000000.DWORD
  DM_MEDIATYPE*           = 0x02000000.DWORD
  DM_DITHERTYPE*          = 0x04000000.DWORD
  DM_PANNINGWIDTH*        = 0x08000000.DWORD
  DM_PANNINGHEIGHT*       = 0x10000000.DWORD
  DM_DISPLAYFIXEDOUTPUT*  = 0x20000000.DWORD

  # dmOrientation
  DMORIENT_PORTRAIT*      = 1.INT16
  DMORIENT_LANDSCAPE*     = 2.INT16

  # dmPaperSize (часто используемые)
  DMPAPER_LETTER*         = 1.INT16
  DMPAPER_LETTERSMALL*    = 2.INT16
  DMPAPER_TABLOID*        = 3.INT16
  DMPAPER_LEDGER*         = 4.INT16
  DMPAPER_LEGAL*          = 5.INT16
  DMPAPER_STATEMENT*      = 6.INT16
  DMPAPER_EXECUTIVE*      = 7.INT16
  DMPAPER_A3*             = 8.INT16
  DMPAPER_A4*             = 9.INT16
  DMPAPER_A4SMALL*        = 10.INT16
  DMPAPER_A5*             = 11.INT16
  DMPAPER_B4*             = 12.INT16
  DMPAPER_B5*             = 13.INT16
  DMPAPER_FOLIO*          = 14.INT16
  DMPAPER_QUARTO*         = 15.INT16
  DMPAPER_10X14*          = 16.INT16
  DMPAPER_11X17*          = 17.INT16
  DMPAPER_NOTE*           = 18.INT16
  DMPAPER_ENV_9*          = 19.INT16
  DMPAPER_ENV_10*         = 20.INT16
  DMPAPER_ENV_11*         = 21.INT16
  DMPAPER_ENV_12*         = 22.INT16
  DMPAPER_ENV_14*         = 23.INT16
  DMPAPER_ENV_DL*         = 27.INT16
  DMPAPER_ENV_C5*         = 28.INT16
  DMPAPER_ENV_C3*         = 29.INT16
  DMPAPER_ENV_C4*         = 30.INT16
  DMPAPER_ENV_C6*         = 31.INT16
  DMPAPER_ENV_C65*        = 32.INT16
  DMPAPER_ENV_B4*         = 33.INT16
  DMPAPER_ENV_B5*         = 34.INT16
  DMPAPER_ENV_B6*         = 35.INT16
  DMPAPER_LAST*           = DMPAPER_ENV_B6
  DMPAPER_USER*           = 256.INT16

  # dmColor
  DMCOLOR_MONOCHROME*     = 1.INT16
  DMCOLOR_COLOR*          = 2.INT16

  # dmDuplex
  DMDUP_SIMPLEX*          = 1.INT16
  DMDUP_VERTICAL*         = 2.INT16
  DMDUP_HORIZONTAL*       = 3.INT16

  # dmCollate
  DMCOLLATE_FALSE*        = 0.INT16
  DMCOLLATE_TRUE*         = 1.INT16

  # dmTTOption
  DMTT_BITMAP*            = 1.INT16
  DMTT_DOWNLOAD*          = 2.INT16
  DMTT_SUBDEV*            = 3.INT16
  DMTT_DOWNLOAD_OUTLINE*  = 4.INT16

  # dmPrintQuality (предопределённые отрицательные значения)
  DMRES_DRAFT*            = -1.INT16
  DMRES_LOW*              = -2.INT16
  DMRES_MEDIUM*           = -3.INT16
  DMRES_HIGH*             = -4.INT16







## ============================================================
## ДОПОЛНЕНИЕ к winTypes.nim — Common Controls (comctl32.dll)
## ============================================================

# ============================================================
# Handles — Common Controls
# ============================================================
# ============================================================
# INITCOMMONCONTROLSEX
# ============================================================

  # # ICC_ flags
const
  # [dup] ICC_LISTVIEW_CLASSES*   = 0x00000001.DWORD
  # [dup] ICC_TREEVIEW_CLASSES*   = 0x00000002.DWORD
  # [dup] ICC_BAR_CLASSES*        = 0x00000004.DWORD
  # [dup] ICC_TAB_CLASSES*        = 0x00000008.DWORD
  # [dup] ICC_UPDOWN_CLASS*       = 0x00000010.DWORD
  # [dup] ICC_PROGRESS_CLASS*     = 0x00000020.DWORD
  # [dup] ICC_HOTKEY_CLASS*       = 0x00000040.DWORD
  # [dup] ICC_ANIMATE_CLASS*      = 0x00000080.DWORD
  # [dup] ICC_WIN95_CLASSES*      = 0x000000FF.DWORD
  # [dup] ICC_DATE_CLASSES*       = 0x00000100.DWORD
  # [dup] ICC_USEREX_CLASSES*     = 0x00000200.DWORD
  # [dup] ICC_COOL_CLASSES*       = 0x00000400.DWORD
  # [dup] ICC_INTERNET_CLASSES*   = 0x00000800.DWORD
  # [dup] ICC_PAGESCROLLER_CLASS* = 0x00001000.DWORD
  # [dup] ICC_NATIVEFNTCTL_CLASS* = 0x00002000.DWORD
  # [dup] ICC_STANDARD_CLASSES*   = 0x00004000.DWORD
  # [dup] ICC_LINK_CLASS*         = 0x00008000.DWORD
  ICC_ALL_CLASSES*        = 0x0000BFFF.DWORD

# ============================================================
# Common Controls Window Class Names
# ============================================================
const
  WC_LISTVIEW*      = "SysListView32"
  WC_TREEVIEW*      = "SysTreeView32"
  WC_TABCONTROL*    = "SysTabControl32"
  WC_HEADER*        = "SysHeader32"
  WC_TOOLBAR*       = "ToolbarWindow32"
  WC_STATUSBAR*     = "msctls_statusbar32"
  WC_PROGRESS*      = "msctls_progress32"
  WC_TRACKBAR*      = "msctls_trackbar32"
  WC_UPDOWN*        = "msctls_updown32"
  WC_HOTKEY*        = "msctls_hotkey32"
  WC_MONTHCAL*      = "SysMonthCal32"
  WC_DATETIMEPICK*  = "SysDateTimePick32"
  WC_IPADDRESS*     = "SysIPAddress32"
  WC_PAGESCROLLER*  = "SysPager"
  WC_LINK*          = "SysLink"
  WC_ANIMATE*       = "SysAnimate32"
  WC_BUTTON*        = "Button"
  WC_EDIT*          = "Edit"
  WC_STATIC*        = "Static"
  WC_LISTBOX*       = "ListBox"
  WC_COMBOBOX*      = "ComboBox"
  WC_SCROLLBAR*     = "ScrollBar"
  WC_REBAR*         = "ReBarWindow32"
  TOOLTIPS_CLASSW*  = "tooltips_class32"


# ============================================================
# ImageList flags (ILC_)
# ============================================================
const
  ILC_MASK*         = 0x00000001.UINT
  ILC_COLOR*        = 0x00000000.UINT
  ILC_COLORDDB*     = 0x000000FE.UINT
  ILC_COLOR4*       = 0x00000004.UINT
  ILC_COLOR8*       = 0x00000008.UINT
  ILC_COLOR16*      = 0x00000010.UINT
  ILC_COLOR24*      = 0x00000018.UINT
  ILC_COLOR32*      = 0x00000020.UINT
  ILC_PALETTE*      = 0x00000800.UINT
  ILC_MIRROR*       = 0x00002000.UINT
  ILC_PERITEMMIRROR* = 0x00008000.UINT
  ILC_ORIGINALSIZE* = 0x00010000.UINT
  ILC_HIGHQUALITYSCALE* = 0x00020000.UINT

# ILD_ draw flags
const
  ILD_NORMAL*       = 0x00000000.UINT
  ILD_TRANSPARENT*  = 0x00000001.UINT
  ILD_MASK*         = 0x00000010.UINT
  ILD_IMAGE*        = 0x00000020.UINT
  ILD_ROP*          = 0x00000040.UINT
  ILD_OVERLAYMASK*  = 0x00000F00.UINT
  ILD_PRESERVEALPHA* = 0x00001000.UINT
  ILD_SCALE*        = 0x00002000.UINT
  ILD_DPISCALE*     = 0x00004000.UINT
  ILD_ASYNC*        = 0x00008000.UINT
  ILD_BLEND25*      = 0x00000002.UINT
  ILD_BLEND50*      = 0x00000004.UINT
  ILD_SELECTED*     = ILD_BLEND50
  ILD_FOCUS*        = ILD_BLEND25
  ILD_BLEND*        = ILD_BLEND50

# ILCF_ copy flags
const
  ILCF_MOVE* = 0x00000000.UINT
  ILCF_SWAP* = 0x00000001.UINT

# ILS_ state flags
const
  ILS_NORMAL*  = 0x00000000.UINT
  ILS_GLOW*    = 0x00000001.UINT
  ILS_SHADOW*  = 0x00000002.UINT
  ILS_SATURATE* = 0x00000004.UINT
  ILS_ALPHA*   = 0x00000008.UINT

type
  # IMAGELISTDRAWPARAMS — дубликат, первое объявление выше
  # cbSize*:     DWORD
  # himl*:       HIMAGELIST
  # i*:          INT
  # hdcDst*:     HDC
  # x*, y*:      INT
  # cx*, cy*:    INT
  # xBitmap*, yBitmap*: INT
  # rgbBk*:      COLORREF
  # rgbFg*:      COLORREF
  # fStyle*:     UINT
  # dwRop*:      DWORD
  # fState*:     DWORD
  # Frame*:      DWORD
  # crEffect*:   COLORREF

  IMAGEINFO* {.pure.} = object
    hbmImage*: HBITMAP
    hbmMask*:  HBITMAP
    Unused1*:  INT
    Unused2*:  INT
    rcImage*:  RECT

# ============================================================
# Header Control messages / structures
# ============================================================

# HDM_ messages
const
  HDM_FIRST*           = 0x1200.UINT
  HDM_GETITEMCOUNT*    = HDM_FIRST + 0
  HDM_INSERTITEMA*     = HDM_FIRST + 1
  HDM_DELETEITEM*      = HDM_FIRST + 2
  HDM_GETITEMA*        = HDM_FIRST + 3
  HDM_SETITEMA*        = HDM_FIRST + 4
  HDM_LAYOUT*          = HDM_FIRST + 5
  HDM_HITTEST*         = HDM_FIRST + 6
  HDM_GETITEMRECT*     = HDM_FIRST + 7
  HDM_SETIMAGELIST*    = HDM_FIRST + 8
  HDM_GETIMAGELIST*    = HDM_FIRST + 9
  HDM_INSERTITEMW*     = HDM_FIRST + 10
  HDM_GETITEMW*        = HDM_FIRST + 11
  HDM_SETITEMW*        = HDM_FIRST + 12
  HDM_GETORDERARRAY*   = HDM_FIRST + 17
  HDM_SETORDERARRAY*   = HDM_FIRST + 18
  HDM_SETHOTDIVIDER*   = HDM_FIRST + 19
  HDM_SETBITMAPMARGIN* = HDM_FIRST + 20
  HDM_GETBITMAPMARGIN* = HDM_FIRST + 21
  HDM_ORDERTOINDEX*    = HDM_FIRST + 15
  HDM_SETUNICODEFORMAT* = HDM_FIRST + 29   # (CCM_SETUNICODEFORMAT)
  HDM_GETUNICODEFORMAT* = HDM_FIRST + 30
  HDM_CREATEDRAGIMAGE* = HDM_FIRST + 16
  HDM_GETITEMDROPDOWNRECT* = HDM_FIRST + 25
  HDM_GETOVERFLOWTARGET* = HDM_FIRST + 26
  HDM_GETFOCUSEDITEM*  = HDM_FIRST + 27
  HDM_SETFOCUSEDITEM*  = HDM_FIRST + 28
  HDM_SETFILTERCHANGETIMEOUT* = HDM_FIRST + 23
  HDM_EDITFILTER*      = HDM_FIRST + 24
  HDM_CLEARFILTER*     = HDM_FIRST + 24

# ============================================================
# HotKey control messages
# ============================================================
const
  HKM_SETHOTKEY*  = 0x0401.UINT
  HKM_GETHOTKEY*  = 0x0402.UINT
  HKM_SETRULES*   = 0x0403.UINT

# ============================================================
# SysLink messages (LM_*)
# ============================================================
const
  LM_HITTEST*       = (WM_USER + 0x300).UINT
  LM_GETIDEALHEIGHT* = (WM_USER + 0x301).UINT
  LM_SETITEM*       = (WM_USER + 0x302).UINT
  LM_GETITEM*       = (WM_USER + 0x303).UINT
  LM_GETIDEALSIZE*  = LM_GETIDEALHEIGHT

# ============================================================
# Pager control messages (PGM_*)
# ============================================================
const
  PGM_FIRST*        = 0x1400.UINT
  PGM_SETCHILD*     = PGM_FIRST + 1
  PGM_RECALCSIZE*   = PGM_FIRST + 2
  PGM_FORWARDMOUSE* = PGM_FIRST + 3
  PGM_SETBKCOLOR*   = PGM_FIRST + 4
  PGM_GETBKCOLOR*   = PGM_FIRST + 5
  PGM_SETBORDER*    = PGM_FIRST + 6
  PGM_GETBORDER*    = PGM_FIRST + 7
  PGM_SETPOS*       = PGM_FIRST + 8
  PGM_GETPOS*       = PGM_FIRST + 9
  PGM_SETBUTTONSIZE* = PGM_FIRST + 10
  PGM_GETBUTTONSIZE* = PGM_FIRST + 11
  PGM_GETBUTTONSTATE* = PGM_FIRST + 12
  PGM_GETDROPTARGET* = (0x2000.UINT + 4)  ## = CCM_GETDROPTARGET

# ============================================================
# ListView ImageList и дополнительные
# ============================================================
const
  LVM_SETIMAGELIST* = (0x1000.UINT + 3)  ## = LVM_FIRST + 3
  LVM_GETIMAGELIST* = (0x1000.UINT + 2)  ## = LVM_FIRST + 2

# ============================================================
# TaskDialog кнопки (TDCBF_*)
# ============================================================
const
  TDCBF_OK_BUTTON*     = 0x0001.TASKDIALOG_COMMON_BUTTON_FLAGS
  TDCBF_YES_BUTTON*    = 0x0002.TASKDIALOG_COMMON_BUTTON_FLAGS
  TDCBF_NO_BUTTON*     = 0x0004.TASKDIALOG_COMMON_BUTTON_FLAGS
  TDCBF_CANCEL_BUTTON* = 0x0008.TASKDIALOG_COMMON_BUTTON_FLAGS
  TDCBF_RETRY_BUTTON*  = 0x0010.TASKDIALOG_COMMON_BUTTON_FLAGS
  TDCBF_CLOSE_BUTTON*  = 0x0020.TASKDIALOG_COMMON_BUTTON_FLAGS

# ============================================================
# ReBar — RB_MOVEBAND
# ============================================================
const
  RB_MOVEBAND* = (WM_USER + 39).UINT

# CW_USEDEFAULT — позиция/размер окна по умолчанию
const
  CW_USEDEFAULT* = cast[INT](0x80000000'u32)

# HDI_ mask flags
const
  HDI_WIDTH*      = 0x0001.UINT
  HDI_HEIGHT*     = HDI_WIDTH
  HDI_TEXT*       = 0x0002.UINT
  HDI_FORMAT*     = 0x0004.UINT
  HDI_LPARAM*     = 0x0008.UINT
  HDI_BITMAP*     = 0x0010.UINT
  HDI_IMAGE*      = 0x0020.UINT
  HDI_DI_SETITEM* = 0x0040.UINT
  HDI_ORDER*      = 0x0080.UINT
  HDI_FILTER*     = 0x0100.UINT
  HDI_STATE*      = 0x0200.UINT

# HDF_ format flags
const
  HDF_LEFT*            = 0x0000.UINT
  HDF_RIGHT*           = 0x0001.UINT
  HDF_CENTER*          = 0x0002.UINT
  HDF_JUSTIFYMASK*     = 0x0003.UINT
  HDF_RTLREADING*      = 0x0004.UINT
  HDF_CHECKBOX*        = 0x0040.UINT
  HDF_CHECKED*         = 0x0080.UINT
  HDF_FIXEDWIDTH*      = 0x0100.UINT
  HDF_SORTDOWN*        = 0x0200.UINT
  HDF_SORTUP*          = 0x0400.UINT
  HDF_IMAGE*           = 0x0800.UINT
  HDF_BITMAP_ON_RIGHT* = 0x1000.UINT
  HDF_BITMAP*          = 0x2000.UINT
  HDF_STRING*          = 0x4000.UINT
  HDF_OWNERDRAW*       = 0x8000.UINT
  HDF_SPLITBUTTON*     = 0x1000000.UINT

# HDIS_ state flags
const
  HDIS_FOCUSED* = 0x00000001.UINT

type
  # HDITEMW — дубликат, первое объявление выше
  # mask*:       UINT
  # cxy*:        INT
  # pszText*:    LPWSTR
  # hbm*:        HBITMAP
  # cchTextMax*: INT
  # fmt*:        INT
  # lParam*:     LPARAM
  # iImage*:     INT
  # iOrder*:     INT
  # `type`*:     UINT
  # pvFilter*:   pointer
  # state*:      UINT

  HDLAYOUT* {.pure.} = object
    prc*:   ptr RECT
    pwpos*: ptr WINDOWPOS

  HDHITTESTINFO* {.pure.} = object
    pt*:    POINT
    flags*: UINT
    iItem*: INT

# HHT_ hit-test flags
const
  HHT_NOWHERE*           = 0x0001.UINT
  HHT_ONHEADER*          = 0x0002.UINT
  HHT_ONDIVIDER*         = 0x0004.UINT
  HHT_ONDIVOPEN*         = 0x0008.UINT
  HHT_ONFILTER*          = 0x0010.UINT
  HHT_ONFILTERBUTTON*    = 0x0020.UINT
  HHT_ABOVE*             = 0x0100.UINT
  HHT_BELOW*             = 0x0200.UINT
  HHT_TORIGHT*           = 0x0400.UINT
  HHT_TOLEFT*            = 0x0800.UINT
  HHT_ONITEMSTATEICON*   = 0x1000.UINT
  HHT_ONDROPDOWN*        = 0x2000.UINT
  HHT_ONOVERFLOW*        = 0x4000.UINT

# Header notifications
const
  HDN_FIRST*             = cast[UINT](-300)
  HDN_ITEMCHANGINGA*     = HDN_FIRST - 0
  HDN_ITEMCHANGINGW*     = HDN_FIRST - 20
  HDN_ITEMCHANGEDA*      = HDN_FIRST - 1
  HDN_ITEMCHANGEDW*      = HDN_FIRST - 21
  HDN_ITEMCLICKA*        = HDN_FIRST - 2
  HDN_ITEMCLICKW*        = HDN_FIRST - 22
  HDN_ITEMDBLCLICKA*     = HDN_FIRST - 3
  HDN_ITEMDBLCLICKW*     = HDN_FIRST - 23
  HDN_DIVIDERDBLCLICKA*  = HDN_FIRST - 5
  HDN_DIVIDERDBLCLICKW*  = HDN_FIRST - 25
  HDN_BEGINTRACKA*       = HDN_FIRST - 6
  HDN_BEGINTRACKW*       = HDN_FIRST - 26
  HDN_ENDTRACKA*         = HDN_FIRST - 7
  HDN_ENDTRACKW*         = HDN_FIRST - 27
  HDN_TRACKA*            = HDN_FIRST - 8
  HDN_TRACKW*            = HDN_FIRST - 28
  HDN_GETDISPINFOA*      = HDN_FIRST - 9
  HDN_GETDISPINFOW*      = HDN_FIRST - 29
  HDN_BEGINDRAG*         = HDN_FIRST - 10
  HDN_ENDDRAG*           = HDN_FIRST - 11
  HDN_FILTERCHANGE*      = HDN_FIRST - 12
  HDN_FILTERBTNCLICK*    = HDN_FIRST - 13
  HDN_BEGINFILTEREDIT*   = HDN_FIRST - 14
  HDN_ENDFILTEREDIT*     = HDN_FIRST - 15
  HDN_ITEMSTATEICONCLICK* = HDN_FIRST - 16
  HDN_ITEMKEYDOWN*       = HDN_FIRST - 17
  HDN_DROPDOWN*          = HDN_FIRST - 18
  HDN_OVERFLOWCLICK*     = HDN_FIRST - 19

# ============================================================
# ListView messages / structures / constants
# ============================================================

const
  LVM_FIRST*             = 0x1000.UINT

  LVM_GETITEMCOUNT*      = LVM_FIRST + 4
  LVM_GETITEMA*          = LVM_FIRST + 5
  LVM_SETITEMA*          = LVM_FIRST + 6
  LVM_INSERTITEMA*       = LVM_FIRST + 7
  LVM_DELETEITEM*        = LVM_FIRST + 8
  LVM_DELETEALLITEMS*    = LVM_FIRST + 9
  LVM_GETCALLBACKMASK*   = LVM_FIRST + 10
  LVM_SETCALLBACKMASK*   = LVM_FIRST + 11
  LVM_GETNEXTITEM*       = LVM_FIRST + 12
  LVM_FINDITEMA*         = LVM_FIRST + 13
  LVM_GETITEMRECT*       = LVM_FIRST + 14
  LVM_SETITEMPOSITION*   = LVM_FIRST + 15
  LVM_GETITEMPOSITION*   = LVM_FIRST + 16
  LVM_GETSTRINGWIDTHA*   = LVM_FIRST + 17
  LVM_HITTEST*           = LVM_FIRST + 18
  LVM_ENSUREVISIBLE*     = LVM_FIRST + 19
  LVM_SCROLL*            = LVM_FIRST + 20
  LVM_REDRAWITEMS*       = LVM_FIRST + 21
  LVM_ARRANGE*           = LVM_FIRST + 22
  LVM_EDITLABELA*        = LVM_FIRST + 23
  LVM_GETEDITCONTROL*    = LVM_FIRST + 24
  LVM_GETCOLUMNA*        = LVM_FIRST + 25
  LVM_SETCOLUMNA*        = LVM_FIRST + 26
  LVM_INSERTCOLUMNA*     = LVM_FIRST + 27
  LVM_DELETECOLUMN*      = LVM_FIRST + 28
  LVM_GETCOLUMNWIDTH*    = LVM_FIRST + 29
  LVM_SETCOLUMNWIDTH*    = LVM_FIRST + 30
  LVM_GETHEADER*         = LVM_FIRST + 31
  LVM_CREATEDRAGIMAGE*   = LVM_FIRST + 33
  LVM_GETVIEWRECT*       = LVM_FIRST + 34
  LVM_GETTEXTCOLOR*      = LVM_FIRST + 35
  LVM_SETTEXTCOLOR*      = LVM_FIRST + 36
  LVM_GETTEXTBKCOLOR*    = LVM_FIRST + 37
  LVM_SETTEXTBKCOLOR*    = LVM_FIRST + 38
  LVM_GETTOPINDEX*       = LVM_FIRST + 39
  LVM_GETCOUNTPERPAGE*   = LVM_FIRST + 40
  LVM_GETORIGIN*         = LVM_FIRST + 41
  LVM_UPDATE*            = LVM_FIRST + 42
  LVM_SETITEMSTATE*      = LVM_FIRST + 43
  LVM_GETITEMSTATE*      = LVM_FIRST + 44
  LVM_GETITEMTEXTA*      = LVM_FIRST + 45
  LVM_SETITEMTEXTA*      = LVM_FIRST + 46
  LVM_SETITEMCOUNT*      = LVM_FIRST + 47
  LVM_SORTITEMS*         = LVM_FIRST + 48
  LVM_SETITEMPOSITION32* = LVM_FIRST + 49
  LVM_GETSELECTEDCOUNT*  = LVM_FIRST + 50
  LVM_GETITEMSPACING*    = LVM_FIRST + 51
  LVM_GETISEARCHSTRINGA* = LVM_FIRST + 52
  LVM_SETICONSPACING*    = LVM_FIRST + 53
  LVM_SETEXTENDEDLISTVIEWSTYLE* = LVM_FIRST + 54
  LVM_GETEXTENDEDLISTVIEWSTYLE* = LVM_FIRST + 55
  LVM_GETSUBITEMRECT*    = LVM_FIRST + 56
  LVM_SUBITEMHITTEST*    = LVM_FIRST + 57
  LVM_SETCOLUMNORDERARRAY* = LVM_FIRST + 58
  LVM_GETCOLUMNORDERARRAY* = LVM_FIRST + 59
  LVM_SETHOTITEM*        = LVM_FIRST + 60
  LVM_GETHOTITEM*        = LVM_FIRST + 61
  LVM_SETHOTCURSOR*      = LVM_FIRST + 62
  LVM_GETHOTCURSOR*      = LVM_FIRST + 63
  LVM_APPROXIMATEVIEWRECT* = LVM_FIRST + 64
  LVM_SETWORKAREAS*      = LVM_FIRST + 65
  LVM_GETSELECTIONMARK*  = LVM_FIRST + 66
  LVM_SETSELECTIONMARK*  = LVM_FIRST + 67
  LVM_SETBKIMAGEA*       = LVM_FIRST + 68
  LVM_GETBKIMAGEA*       = LVM_FIRST + 69
  LVM_GETWORKAREAS*      = LVM_FIRST + 70
  LVM_SETHOVERTIME*      = LVM_FIRST + 71
  LVM_GETHOVERTIME*      = LVM_FIRST + 72
  LVM_GETNUMBEROFWORKAREAS* = LVM_FIRST + 73
  LVM_SETTOOLTIPS*       = LVM_FIRST + 74
  LVM_GETITEMW*          = LVM_FIRST + 75
  LVM_SETITEMW*          = LVM_FIRST + 76
  LVM_INSERTITEMW*       = LVM_FIRST + 77
  LVM_GETTOOLTIPS*       = LVM_FIRST + 78
  LVM_SORTITEMSEX*       = LVM_FIRST + 81
  LVM_FINDITEMW*         = LVM_FIRST + 83
  LVM_GETSTRINGWIDTHW*   = LVM_FIRST + 87
  LVM_GETCOLUMNW*        = LVM_FIRST + 95
  LVM_SETCOLUMNW*        = LVM_FIRST + 96
  LVM_INSERTCOLUMNW*     = LVM_FIRST + 97
  LVM_GETITEMTEXTW*      = LVM_FIRST + 115
  LVM_SETITEMTEXTW*      = LVM_FIRST + 116
  LVM_GETISEARCHSTRINGW* = LVM_FIRST + 117
  LVM_EDITLABELW*        = LVM_FIRST + 118
  LVM_GETVIEW*           = LVM_FIRST + 143
  LVM_SETVIEW*           = LVM_FIRST + 142
  LVM_INSERTGROUP*       = LVM_FIRST + 145
  LVM_SETGROUPINFO*      = LVM_FIRST + 147
  LVM_GETGROUPINFO*      = LVM_FIRST + 149
  LVM_REMOVEGROUP*       = LVM_FIRST + 150
  LVM_MOVEGROUP*         = LVM_FIRST + 151
  LVM_GETGROUPCOUNT*     = LVM_FIRST + 152
  LVM_GETGROUPINFOBYINDEX* = LVM_FIRST + 153
  LVM_MOVEITEMTOGROUP*   = LVM_FIRST + 154
  LVM_SETGROUPMETRICS*   = LVM_FIRST + 155
  LVM_GETGROUPMETRICS*   = LVM_FIRST + 156
  LVM_ENABLEGROUPVIEW*   = LVM_FIRST + 157
  LVM_SORTGROUPS*        = LVM_FIRST + 158
  LVM_INSERTGROUPSORTED* = LVM_FIRST + 159
  LVM_REMOVEALLGROUPS*   = LVM_FIRST + 160
  LVM_HASGROUP*          = LVM_FIRST + 161
  LVM_SETTILEVIEWINFO*   = LVM_FIRST + 162
  LVM_GETTILEVIEWINFO*   = LVM_FIRST + 163
  LVM_SETTILEINFO*       = LVM_FIRST + 164
  LVM_GETTILEINFO*       = LVM_FIRST + 165
  LVM_SETINSERTMARK*     = LVM_FIRST + 166
  LVM_GETINSERTMARK*     = LVM_FIRST + 167
  LVM_INSERTMARKHITTEST* = LVM_FIRST + 168
  LVM_GETINSERTMARKRECT* = LVM_FIRST + 169
  LVM_SETINSERTMARKCOLOR* = LVM_FIRST + 170
  LVM_GETINSERTMARKCOLOR* = LVM_FIRST + 171
  LVM_SETINFOTIP*        = LVM_FIRST + 173
  LVM_GETSELECTEDCOLUMN* = LVM_FIRST + 174
  LVM_ISGROUPVIEWENABLED* = LVM_FIRST + 175
  LVM_GETOUTLINECOLOR*   = LVM_FIRST + 176
  LVM_SETOUTLINECOLOR*   = LVM_FIRST + 177
  LVM_CANCELEDITLABEL*   = LVM_FIRST + 179
  LVM_MAPINDEXTOID*      = LVM_FIRST + 180
  LVM_MAPIDTOINDEX*      = LVM_FIRST + 181
  LVM_ISITEMVISIBLE*     = LVM_FIRST + 182
  LVM_GETEMPTYTEXT*      = LVM_FIRST + 204
  LVM_GETFOOTERRECT*     = LVM_FIRST + 205
  LVM_GETFOOTERITEM*     = LVM_FIRST + 206
  LVM_GETFOOTERITEMRECT* = LVM_FIRST + 207
  LVM_SETFOOTERITEM*     = LVM_FIRST + 208
  LVM_GETITEMINDEXRECT*  = LVM_FIRST + 209
  LVM_SETITEMINDEXSTATE* = LVM_FIRST + 210
  LVM_GETNEXTITEMINDEX*  = LVM_FIRST + 211
  LVM_SETBKCOLOR*        = LVM_FIRST + 1
  LVM_GETBKCOLOR*        = LVM_FIRST + 0

# LVNI_ flags (ListView_GetNextItem)
const
  LVNI_ALL*          = 0x0000.UINT
  LVNI_FOCUSED*      = 0x0001.UINT
  LVNI_SELECTED*     = 0x0002.UINT
  LVNI_CUT*          = 0x0004.UINT
  LVNI_DROPHILITED*  = 0x0008.UINT
  LVNI_ABOVE*        = 0x0100.UINT
  LVNI_BELOW*        = 0x0200.UINT
  LVNI_TOLEFT*       = 0x0400.UINT
  LVNI_TORIGHT*      = 0x0800.UINT
  LVNI_VISIBLEORDER* = 0x0010.UINT
  LVNI_PREVIOUS*     = 0x0020.UINT
  LVNI_VISIBLEONLY*  = 0x0040.UINT
  LVNI_SAMEGROUPONLY* = 0x0080.UINT

# LVIF_ mask flags
const
  LVIF_TEXT*       = 0x00000001.UINT
  LVIF_IMAGE*      = 0x00000002.UINT
  LVIF_PARAM*      = 0x00000004.UINT
  LVIF_STATE*      = 0x00000008.UINT
  LVIF_INDENT*     = 0x00000010.UINT
  LVIF_NORECOMPUTE* = 0x00000800.UINT
  LVIF_GROUPID*    = 0x00000100.UINT
  LVIF_COLUMNS*    = 0x00000200.UINT
  LVIF_COLFMT*     = 0x00010000.UINT
  LVIF_DISETITEM*  = 0x01000000.UINT

# LVIS_ state flags
const
  LVIS_FOCUSED*       = 0x0001.UINT
  LVIS_SELECTED*      = 0x0002.UINT
  LVIS_CUT*           = 0x0004.UINT
  LVIS_DROPHILITED*   = 0x0008.UINT
  LVIS_GLOW*          = 0x0010.UINT
  LVIS_ACTIVATING*    = 0x0020.UINT
  LVIS_OVERLAYMASK*   = 0x0F00.UINT
  LVIS_STATEIMAGEMASK* = 0xF000.UINT

# LVCF_ column mask
const
  LVCF_FMT*     = 0x0001.UINT
  LVCF_WIDTH*   = 0x0002.UINT
  LVCF_TEXT*    = 0x0004.UINT
  LVCF_SUBITEM* = 0x0008.UINT
  LVCF_IMAGE*   = 0x0010.UINT
  LVCF_ORDER*   = 0x0020.UINT
  LVCF_MINWIDTH* = 0x0040.UINT
  LVCF_DEFAULTWIDTH* = 0x0080.UINT
  LVCF_IDEALWIDTH* = 0x0100.UINT

# LVCFMT_ column format
const
  LVCFMT_LEFT*           = 0x0000
  LVCFMT_RIGHT*          = 0x0001
  LVCFMT_CENTER*         = 0x0002
  LVCFMT_JUSTIFYMASK*    = 0x0003
  LVCFMT_IMAGE*          = 0x0800
  LVCFMT_BITMAP_ON_RIGHT* = 0x1000
  LVCFMT_COL_HAS_IMAGES* = 0x8000
  LVCFMT_FIXED_WIDTH*    = 0x00100
  LVCFMT_NO_DPI_SCALE*   = 0x40000
  LVCFMT_FIXED_RATIO*    = 0x80000
  LVCFMT_LINE_BREAK*     = 0x100000
  LVCFMT_FILL*           = 0x200000
  LVCFMT_WRAP*           = 0x400000
  LVCFMT_NO_TITLE*       = 0x800000
  LVCFMT_TILE_PLACEMENTMASK* = LVCFMT_LINE_BREAK or LVCFMT_FILL

# LVA_ arrange codes
const
  LVA_DEFAULT*      = 0x0000.UINT
  LVA_ALIGNLEFT*    = 0x0001.UINT
  LVA_ALIGNTOP*     = 0x0002.UINT
  LVA_SNAPTOGRID*   = 0x0005.UINT

# LVIR_ item rect codes
const
  LVIR_BOUNDS*        = 0
  LVIR_ICON*          = 1
  LVIR_LABEL*         = 2
  LVIR_SELECTBOUNDS*  = 3

# LVSIL_ image list types
const
  LVSIL_NORMAL*      = 0
  LVSIL_SMALL*       = 1
  LVSIL_STATE*       = 2
  LVSIL_GROUPHEADER* = 3

# LVS_ window styles
const
  LVS_ICON*            = 0x0000.DWORD
  LVS_REPORT*          = 0x0001.DWORD
  LVS_SMALLICON*       = 0x0002.DWORD
  LVS_LIST*            = 0x0003.DWORD
  LVS_TYPEMASK*        = 0x0003.DWORD
  LVS_SINGLESEL*       = 0x0004.DWORD
  LVS_SHOWSELALWAYS*   = 0x0008.DWORD
  LVS_SORTASCENDING*   = 0x0010.DWORD
  LVS_SORTDESCENDING*  = 0x0020.DWORD
  LVS_SHAREIMAGELISTS* = 0x0040.DWORD
  LVS_NOLABELWRAP*     = 0x0080.DWORD
  LVS_AUTOARRANGE*     = 0x0100.DWORD
  LVS_EDITLABELS*      = 0x0200.DWORD
  LVS_OWNERDATA*       = 0x1000.DWORD
  LVS_NOSCROLL*        = 0x2000.DWORD
  LVS_TYPESTYLEMASK*   = 0xFC00.DWORD
  LVS_ALIGNTOP*        = 0x0000.DWORD
  LVS_ALIGNLEFT*       = 0x0800.DWORD
  LVS_ALIGNMASK*       = 0x0C00.DWORD
  LVS_OWNERDRAWFIXED*  = 0x0400.DWORD
  LVS_NOCOLUMNHEADER*  = 0x4000.DWORD
  LVS_NOSORTHEADER*    = 0x8000.DWORD

# LVS_EX_ extended styles
const
  LVS_EX_GRIDLINES*        = 0x00000001.DWORD
  LVS_EX_SUBITEMIMAGES*    = 0x00000002.DWORD
  LVS_EX_CHECKBOXES*       = 0x00000004.DWORD
  LVS_EX_TRACKSELECT*      = 0x00000008.DWORD
  LVS_EX_HEADERDRAGDROP*   = 0x00000010.DWORD
  LVS_EX_FULLROWSELECT*    = 0x00000020.DWORD
  LVS_EX_ONECLICKACTIVATE* = 0x00000040.DWORD
  LVS_EX_TWOCLICKACTIVATE* = 0x00000080.DWORD
  LVS_EX_FLATSB*           = 0x00000100.DWORD
  LVS_EX_REGIONAL*         = 0x00000200.DWORD
  LVS_EX_INFOTIP*          = 0x00000400.DWORD
  LVS_EX_UNDERLINEHOT*     = 0x00000800.DWORD
  LVS_EX_UNDERLINECOLD*    = 0x00001000.DWORD
  LVS_EX_MULTIWORKAREAS*   = 0x00002000.DWORD
  LVS_EX_LABELTIP*         = 0x00004000.DWORD
  LVS_EX_BORDERSELECT*     = 0x00008000.DWORD
  LVS_EX_DOUBLEBUFFER*     = 0x00010000.DWORD
  LVS_EX_HIDELABELS*       = 0x00020000.DWORD
  LVS_EX_SINGLEROW*        = 0x00040000.DWORD
  LVS_EX_SNAPTOGRID*       = 0x00080000.DWORD
  LVS_EX_SIMPLESELECT*     = 0x00100000.DWORD
  LVS_EX_JUSTIFYCOLUMNS*   = 0x00200000.DWORD
  LVS_EX_TRANSPARENTBKGND* = 0x00400000.DWORD
  LVS_EX_TRANSPARENTSHADOWTEXT* = 0x00800000.DWORD
  LVS_EX_AUTOAUTOARRANGE*  = 0x01000000.DWORD
  LVS_EX_HEADERINALLVIEWS* = 0x02000000.DWORD
  LVS_EX_AUTOCHECKSELECT*  = 0x08000000.DWORD
  LVS_EX_AUTOSIZECOLUMNS*  = 0x10000000.DWORD
  LVS_EX_COLUMNSNAPPOINTS* = 0x40000000.DWORD
  LVS_EX_COLUMNOVERFLOW*   = 0x80000000.DWORD

# LV_VIEW_ view constants
const
  LV_VIEW_ICON*      = 0x0000.DWORD
  LV_VIEW_DETAILS*   = 0x0001.DWORD
  LV_VIEW_SMALLICON* = 0x0002.DWORD
  LV_VIEW_LIST*      = 0x0003.DWORD
  LV_VIEW_TILE*      = 0x0004.DWORD
  LV_VIEW_MAX*       = 0x0004.DWORD

# LVCOLUMN_SETITEMCOUNT flags
const
  LVSICF_NOINVALIDATEALL* = 0x00000001.DWORD
  LVSICF_NOSCROLL*        = 0x00000002.DWORD

type
  # LVCOLUMNW — дубликат, первое объявление выше
  # mask*:        UINT
  # fmt*:         INT
  # cx*:          INT
  # pszText*:     LPWSTR
  # cchTextMax*:  INT
  # iSubItem*:    INT
  # iImage*:      INT
  # iOrder*:      INT
  # cxMin*:       INT
  # cxDefault*:   INT
  # cxIdeal*:     INT

  # LVITEMW — дубликат, первое объявление выше
  # mask*:        UINT
  # iItem*:       INT
  # iSubItem*:    INT
  # state*:       UINT
  # stateMask*:   UINT
  # pszText*:     LPWSTR
  # cchTextMax*:  INT
  # iImage*:      INT
  # lParam*:      LPARAM
  # iIndent*:     INT
  # iGroupId*:    INT
  # cColumns*:    UINT
  # puColumns*:   ptr UINT
  # piColFmt*:    ptr INT
  # iGroup*:      INT

  # LVHITTESTINFO — дубликат, первое объявление выше
  # pt*:       POINT
  # flags*:    UINT
  # iItem*:    INT
  # iSubItem*: INT
  # iGroup*:   INT

  # LVFINDINFOW — дубликат, первое объявление выше
  # flags*:     UINT
  # psz*:       LPCWSTR
  # lParam*:    LPARAM
  # pt*:        POINT
  # vkDirection*: UINT

  LVGROUP* {.pure.} = object
    cbSize*:         UINT
    mask*:           UINT
    pszHeader*:      LPWSTR
    cchHeader*:      INT
    pszFooter*:      LPWSTR
    cchFooter*:      INT
    iGroupId*:       INT
    stateMask*:      UINT
    state*:          UINT
    uAlign*:         UINT
    pszSubtitle*:    LPWSTR
    cchSubtitle*:    UINT
    pszTask*:        LPWSTR
    cchTask*:        UINT
    pszDescriptionTop*: LPWSTR
    cchDescriptionTop*: UINT
    pszDescriptionBottom*: LPWSTR
    cchDescriptionBottom*: UINT
    iTitleImage*:    INT
    iExtendedImage*: INT
    iFirstItem*:     INT
    cItems*:         UINT
    pszSubsetTitle*: LPWSTR
    cchSubsetTitle*: UINT

  LVTILEVIEWINFO* {.pure.} = object
    cbSize*:     UINT
    dwMask*:     UINT
    dwFlags*:    UINT
    sizeTile*:   SIZE
    cLines*:     INT
    rcLabelMargin*: RECT

  LVTILEINFO* {.pure.} = object
    cbSize*:   UINT
    iItem*:    INT
    cColumns*: UINT
    puColumns*: ptr UINT
    piColFmt*: ptr INT

  PFNLVCOMPARE* = proc(lParam1, lParam2, lParamSort: LPARAM): INT {.stdcall.}

# LVGF_ group mask flags
const
  LVGF_NONE*        = 0x00000000.UINT
  LVGF_HEADER*      = 0x00000001.UINT
  LVGF_FOOTER*      = 0x00000002.UINT
  LVGF_STATE*       = 0x00000004.UINT
  LVGF_ALIGN*       = 0x00000008.UINT
  LVGF_GROUPID*     = 0x00000010.UINT
  LVGF_SUBTITLE*    = 0x00000100.UINT
  LVGF_TASK*        = 0x00000200.UINT
  LVGF_DESCRIPTIONTOP* = 0x00000400.UINT
  LVGF_DESCRIPTIONBOTTOM* = 0x00000800.UINT
  LVGF_TITLEIMAGE*  = 0x00001000.UINT
  LVGF_EXTENDEDIMAGE* = 0x00002000.UINT
  LVGF_ITEMS*       = 0x00004000.UINT
  LVGF_SUBSET*      = 0x00008000.UINT
  LVGF_SUBSETITEMS* = 0x00010000.UINT

# LVGS_ group state
const
  LVGS_NORMAL*         = 0x00000000.UINT
  LVGS_COLLAPSED*      = 0x00000001.UINT
  LVGS_HIDDEN*         = 0x00000002.UINT
  LVGS_NOHEADER*       = 0x00000004.UINT
  LVGS_COLLAPSIBLE*    = 0x00000008.UINT
  LVGS_FOCUSED*        = 0x00000010.UINT
  LVGS_SELECTED*       = 0x00000020.UINT
  LVGS_SUBSETED*       = 0x00000040.UINT
  LVGS_SUBSETLINKFOCUSED* = 0x00000080.UINT

# LVTVIF_ tileview info flags
const
  LVTVIF_AUTOSIZE* = 0x00000000.UINT
  LVTVIF_FIXEDWIDTH* = 0x00000001.UINT
  LVTVIF_FIXEDHEIGHT* = 0x00000002.UINT
  LVTVIF_FIXEDSIZE* = 0x00000003.UINT
  LVTVIF_EXTENDED* = 0x00000004.UINT

# LVTVIM_ mask
const
  LVTVIM_TILESIZE* = 0x00000001.UINT
  LVTVIM_COLUMNS*  = 0x00000002.UINT
  LVTVIM_LABELMARGIN* = 0x00000004.UINT

# ListView hit-test flags
const
  LVHT_NOWHERE*         = 0x00000001.UINT
  LVHT_ONITEMICON*      = 0x00000002.UINT
  LVHT_ONITEMLABEL*     = 0x00000004.UINT
  LVHT_ONITEMSTATEICON* = 0x00000008.UINT
  LVHT_ONITEM*          = LVHT_ONITEMICON or LVHT_ONITEMLABEL or LVHT_ONITEMSTATEICON
  LVHT_ABOVE*           = 0x00000008.UINT
  LVHT_BELOW*           = 0x00000010.UINT
  LVHT_TORIGHT*         = 0x00000020.UINT
  LVHT_TOLEFT*          = 0x00000040.UINT
  LVHT_EX_GROUP_HEADER* = 0x10000000.UINT
  LVHT_EX_GROUP_FOOTER* = 0x20000000.UINT
  LVHT_EX_GROUP_COLLAPSE* = 0x40000000.UINT
  LVHT_EX_GROUP_BACKGROUND* = 0x80000000.UINT
  LVHT_EX_GROUP_STATEICON* = 0x01000000.UINT
  LVHT_EX_GROUP_SUBSETLINK* = 0x02000000.UINT
  LVHT_EX_GROUP*        = 0x00000048.UINT
  LVHT_EX_ONCONTENTS*   = 0x04000000.UINT
  LVHT_EX_FOOTER*       = 0x08000000.UINT

# LVFI_ find flags
const
  LVFI_PARAM*    = 0x0001.UINT
  LVFI_STRING*   = 0x0002.UINT
  LVFI_SUBSTRING* = 0x0004.UINT
  LVFI_PARTIAL*  = 0x0008.UINT
  LVFI_WRAP*     = 0x0020.UINT
  LVFI_NEARESTXY* = 0x0040.UINT

# ListView notifications
const
  # [dup] LVN_FIRST*              = cast[UINT](-100)
  # [dup] LVN_ITEMCHANGING*       = LVN_FIRST - 0
  # [dup] LVN_ITEMCHANGED*        = LVN_FIRST - 1
  # [dup] LVN_INSERTITEM*         = LVN_FIRST - 2
  # [dup] LVN_DELETEITEM*         = LVN_FIRST - 3
  # [dup] LVN_DELETEALLITEMS*     = LVN_FIRST - 4
  LVN_BEGINLABELEDITA*    = LVN_FIRST - 5
  LVN_ENDLABELEDITA*      = LVN_FIRST - 6
  # [dup] LVN_COLUMNCLICK*        = LVN_FIRST - 8
  # [dup] LVN_BEGINDRAG*          = LVN_FIRST - 9
  # [dup] LVN_BEGINRDRAG*         = LVN_FIRST - 11
  LVN_ODCACHEHINT*        = LVN_FIRST - 13
  LVN_ODFINDITEM*         = LVN_FIRST - 79
  LVN_ITEMACTIVATE*       = LVN_FIRST - 14
  LVN_ODSTATECHANGED*     = LVN_FIRST - 15
  LVN_HOTTRACK*           = LVN_FIRST - 21
  LVN_GETDISPINFOA*       = LVN_FIRST - 50
  LVN_SETDISPINFOA*       = LVN_FIRST - 51
  LVN_ODFINDITEMA*        = LVN_FIRST - 52
  # [dup] LVN_KEYDOWN*            = LVN_FIRST - 55
  # [dup] LVN_MARQUEEBEGIN*       = LVN_FIRST - 56
  LVN_GETINFOTIPA*        = LVN_FIRST - 57
  # [dup] LVN_GETINFOTIPW*        = LVN_FIRST - 58
  LVN_INCREMENTALSEARCHA* = LVN_FIRST - 62
  # [dup] LVN_INCREMENTALSEARCHW* = LVN_FIRST - 63
  # [dup] LVN_COLUMNDROPDOWN*     = LVN_FIRST - 64
  # [dup] LVN_COLUMNOVERFLOWCLICK* = LVN_FIRST - 66
  # [dup] LVN_BEGINSCROLL*        = LVN_FIRST - 80
  # [dup] LVN_ENDSCROLL*          = LVN_FIRST - 81
  LVN_LINKACTIVATE*       = LVN_FIRST - 84
  # [dup] LVN_GETEMPTYMARKUP*     = LVN_FIRST - 87
  # [dup] LVN_GETDISPINFOW*       = LVN_FIRST - 77
  # [dup] LVN_SETDISPINFOW*       = LVN_FIRST - 78
  # [dup] LVN_BEGINLABELEDITW*    = LVN_FIRST - 75
  # [dup] LVN_ENDLABELEDITW*      = LVN_FIRST - 76

# ============================================================
# TreeView messages / structures / constants
# ============================================================

const
  TV_FIRST*  = 0x1100.UINT

  TVM_INSERTITEMA*       = TV_FIRST + 0
  TVM_DELETEITEM*        = TV_FIRST + 1
  TVM_EXPAND*            = TV_FIRST + 2
  TVM_GETITEMRECT*       = TV_FIRST + 4
  TVM_GETCOUNT*          = TV_FIRST + 5
  TVM_GETINDENT*         = TV_FIRST + 6
  TVM_SETINDENT*         = TV_FIRST + 7
  TVM_GETIMAGELIST*      = TV_FIRST + 8
  TVM_SETIMAGELIST*      = TV_FIRST + 9
  TVM_GETNEXTITEM*       = TV_FIRST + 10
  TVM_SELECTITEM*        = TV_FIRST + 11
  TVM_GETITEMA*          = TV_FIRST + 12
  TVM_SETITEMA*          = TV_FIRST + 13
  TVM_EDITLABELA*        = TV_FIRST + 14
  TVM_GETEDITCONTROL*    = TV_FIRST + 15
  TVM_GETVISIBLECOUNT*   = TV_FIRST + 16
  TVM_HITTEST*           = TV_FIRST + 17
  TVM_CREATEDRAGIMAGE*   = TV_FIRST + 18
  TVM_SORTCHILDREN*      = TV_FIRST + 19
  TVM_ENSUREVISIBLE*     = TV_FIRST + 20
  TVM_SORTCHILDRENCB*    = TV_FIRST + 21
  TVM_ENDEDITLABELNOW*   = TV_FIRST + 22
  TVM_GETISEARCHSTRINGA* = TV_FIRST + 23
  TVM_SETTOOLTIPS*       = TV_FIRST + 24
  TVM_GETTOOLTIPS*       = TV_FIRST + 25
  TVM_SETINSERTMARK*     = TV_FIRST + 26
  TVM_SETITEMHEIGHT*     = TV_FIRST + 27
  TVM_GETITEMHEIGHT*     = TV_FIRST + 28
  TVM_SETBKCOLOR*        = TV_FIRST + 29
  TVM_SETTEXTCOLOR*      = TV_FIRST + 30
  TVM_GETBKCOLOR*        = TV_FIRST + 31
  TVM_GETTEXTCOLOR*      = TV_FIRST + 32
  TVM_SETSCROLLTIME*     = TV_FIRST + 33
  TVM_GETSCROLLTIME*     = TV_FIRST + 34
  TVM_SETINSERTMARKCOLOR* = TV_FIRST + 37
  TVM_GETINSERTMARKCOLOR* = TV_FIRST + 38
  TVM_GETITEMSTATE*      = TV_FIRST + 39
  TVM_SETLINECOLOR*      = TV_FIRST + 40
  TVM_GETLINECOLOR*      = TV_FIRST + 41
  TVM_MAPACCIDTOHTREEITEM* = TV_FIRST + 42
  TVM_MAPHTREEITEMTOACCID* = TV_FIRST + 43
  TVM_SETEXTENDEDSTYLE*  = TV_FIRST + 44
  TVM_GETEXTENDEDSTYLE*  = TV_FIRST + 45
  TVM_INSERTITEMW*       = TV_FIRST + 50
  TVM_GETITEMW*          = TV_FIRST + 62
  TVM_SETITEMW*          = TV_FIRST + 63
  TVM_GETISEARCHSTRINGW* = TV_FIRST + 64
  TVM_EDITLABELW*        = TV_FIRST + 65
  TVM_GETSELECTEDCOUNT*  = TV_FIRST + 70
  TVM_SHOWINFOTIP*       = TV_FIRST + 71
  TVM_GETITEMPARTRECT*   = TV_FIRST + 72

# TVI_ special insert positions
var
  TVI_ROOT*  = cast[HTREEITEM](0xFFFF0000'u)
  TVI_FIRST* = cast[HTREEITEM](0xFFFF0001'u)
  TVI_LAST*  = cast[HTREEITEM](0xFFFF0002'u)
  TVI_SORT*  = cast[HTREEITEM](0xFFFF0003'u)

# TVGN_ get-next codes
const
  TVGN_ROOT*        = 0x0000.UINT
  TVGN_NEXT*        = 0x0001.UINT
  TVGN_PREVIOUS*    = 0x0002.UINT
  TVGN_PARENT*      = 0x0003.UINT
  TVGN_CHILD*       = 0x0004.UINT
  TVGN_FIRSTVISIBLE* = 0x0005.UINT
  TVGN_NEXTVISIBLE* = 0x0006.UINT
  TVGN_PREVIOUSVISIBLE* = 0x0007.UINT
  TVGN_DROPHILITE*  = 0x0008.UINT
  TVGN_CARET*       = 0x0009.UINT
  TVGN_LASTVISIBLE* = 0x000A.UINT
  TVGN_NEXTSELECTED* = 0x000B.UINT

# TVE_ expand codes
const
  TVE_COLLAPSE*      = 0x0001.UINT
  TVE_EXPAND*        = 0x0002.UINT
  TVE_TOGGLE*        = 0x0003.UINT
  TVE_EXPANDPARTIAL* = 0x4000.UINT
  TVE_COLLAPSERESET* = 0x8000.UINT

# TVIF_ mask
const
  TVIF_TEXT*          = 0x0001.UINT
  TVIF_IMAGE*         = 0x0002.UINT
  TVIF_PARAM*         = 0x0004.UINT
  TVIF_STATE*         = 0x0008.UINT
  TVIF_HANDLE*        = 0x0010.UINT
  TVIF_SELECTEDIMAGE* = 0x0020.UINT
  TVIF_CHILDREN*      = 0x0040.UINT
  TVIF_INTEGRAL*      = 0x0080.UINT
  TVIF_STATEEX*       = 0x0100.UINT
  TVIF_EXPANDEDIMAGE* = 0x0200.UINT
  TVIF_DI_SETITEM*    = 0x1000.UINT

# TVIS_ state flags
const
  TVIS_SELECTED*       = 0x0002.UINT
  TVIS_CUT*            = 0x0004.UINT
  TVIS_DROPHILITED*    = 0x0008.UINT
  TVIS_BOLD*           = 0x0010.UINT
  TVIS_EXPANDED*       = 0x0020.UINT
  TVIS_EXPANDEDONCE*   = 0x0040.UINT
  TVIS_EXPANDPARTIAL*  = 0x0080.UINT
  TVIS_OVERLAYMASK*    = 0x0F00.UINT
  TVIS_STATEIMAGEMASK* = 0xF000.UINT
  TVIS_USERMASK*       = 0xF000.UINT

# TVIS_EX_ extended state
const
  TVIS_EX_FLAT*     = 0x0001.UINT
  TVIS_EX_DISABLED* = 0x0002.UINT
  TVIS_EX_ALL*      = 0x0002.UINT

# TVS_ styles
const
  TVS_HASBUTTONS*      = 0x0001.DWORD
  TVS_HASLINES*        = 0x0002.DWORD
  TVS_LINESATROOT*     = 0x0004.DWORD
  TVS_EDITLABELS*      = 0x0008.DWORD
  TVS_DISABLEDRAGDROP* = 0x0010.DWORD
  TVS_SHOWSELALWAYS*   = 0x0020.DWORD
  TVS_RTLREADING*      = 0x0040.DWORD
  TVS_NOTOOLTIPS*      = 0x0080.DWORD
  TVS_CHECKBOXES*      = 0x0100.DWORD
  TVS_TRACKSELECT*     = 0x0200.DWORD
  TVS_SINGLEEXPAND*    = 0x0400.DWORD
  TVS_INFOTIP*         = 0x0800.DWORD
  TVS_FULLROWSELECT*   = 0x1000.DWORD
  TVS_NOSCROLL*        = 0x2000.DWORD
  TVS_NONEVENHEIGHT*   = 0x4000.DWORD
  TVS_NOHSCROLL*       = 0x8000.DWORD

# TVS_EX_ extended styles
const
  TVS_EX_NOSINGLECOLLAPSE*  = 0x0001.DWORD
  TVS_EX_MULTISELECT*       = 0x0002.DWORD
  TVS_EX_DOUBLEBUFFER*      = 0x0004.DWORD
  TVS_EX_NOINDENTSTATE*     = 0x0008.DWORD
  TVS_EX_RICHTOOLTIP*       = 0x0010.DWORD
  TVS_EX_AUTOHSCROLL*       = 0x0020.DWORD
  TVS_EX_FADEINOUTEXPANDOS* = 0x0040.DWORD
  TVS_EX_PARTIALCHECKBOXES* = 0x0080.DWORD
  TVS_EX_EXCLUSIONCHECKBOXES* = 0x0100.DWORD
  TVS_EX_DIMMEDCHECKBOXES*  = 0x0200.DWORD
  TVS_EX_DRAWIMAGEASYNC*    = 0x0400.DWORD

# TVHT_ hit-test flags
const
  TVHT_NOWHERE*         = 0x0001.UINT
  TVHT_ONITEMICON*      = 0x0002.UINT
  TVHT_ONITEMLABEL*     = 0x0004.UINT
  TVHT_ONITEMINDENT*    = 0x0008.UINT
  TVHT_ONITEMBUTTON*    = 0x0010.UINT
  TVHT_ONITEMRIGHT*     = 0x0020.UINT
  TVHT_ONITEMSTATEICON* = 0x0040.UINT
  TVHT_ONITEM*          = TVHT_ONITEMICON or TVHT_ONITEMLABEL or TVHT_ONITEMSTATEICON
  TVHT_ABOVE*           = 0x0100.UINT
  TVHT_BELOW*           = 0x0200.UINT
  TVHT_TORIGHT*         = 0x0400.UINT
  TVHT_TOLEFT*          = 0x0800.UINT

# I_CHILDREN / I_IMAGECALLBACK
const
  I_CHILDRENCALLBACK* = -1
  I_IMAGECALLBACK*    = -1
  I_IMAGENONE*        = -2
  I_GROUPIDCALLBACK*  = -1
  I_GROUPIDNONE*      = -2

type
  # TVITEMW — дубликат, первое объявление выше
  # mask*:           UINT
  # hItem*:          HTREEITEM
  # state*:          UINT
  # stateMask*:      UINT
  # pszText*:        LPWSTR
  # cchTextMax*:     INT
  # iImage*:         INT
  # iSelectedImage*: INT
  # cChildren*:      INT
  # lParam*:         LPARAM

  TVITEMEXW* {.pure.} = object
    mask*:           UINT
    hItem*:          HTREEITEM
    state*:          UINT
    stateMask*:      UINT
    pszText*:        LPWSTR
    cchTextMax*:     INT
    iImage*:         INT
    iSelectedImage*: INT
    cChildren*:      INT
    lParam*:         LPARAM
    iIntegral*:      INT
    uStateEx*:       UINT
    hwnd*:           HWND
    iExpandedImage*: INT
    iReserved*:      INT

  # TVINSERTSTRUCTW — дубликат, первое объявление выше
  # hParent*:      HTREEITEM
  # hInsertAfter*: HTREEITEM
  # itemex*:       TVITEMEXW

  TVHITTESTINFO* {.pure.} = object
    pt*:    POINT
    flags*: UINT
    hItem*: HTREEITEM

  PFNTVCOMPARE* = proc(lParam1, lParam2, lParamSort: LPARAM): INT {.stdcall.}

  TVSORTCB* {.pure.} = object
    hParent*:     HTREEITEM
    lpfnCompare*: PFNTVCOMPARE
    lParam*:      LPARAM

# TreeView notifications
const
  # [dup] TVN_FIRST*           = cast[UINT](-400)
  TVN_SELCHANGINGA*    = TVN_FIRST - 1
  # [dup] TVN_SELCHANGINGW*    = TVN_FIRST - 50
  TVN_SELCHANGEDA*     = TVN_FIRST - 2
  # [dup] TVN_SELCHANGEDW*     = TVN_FIRST - 51
  TVN_GETDISPINFOA*    = TVN_FIRST - 3
  # [dup] TVN_GETDISPINFOW*    = TVN_FIRST - 52
  TVN_SETDISPINFOA*    = TVN_FIRST - 4
  # [dup] TVN_SETDISPINFOW*    = TVN_FIRST - 53
  TVN_ITEMEXPANDINGA*  = TVN_FIRST - 5
  # [dup] TVN_ITEMEXPANDINGW*  = TVN_FIRST - 54
  TVN_ITEMEXPANDEDA*   = TVN_FIRST - 6
  # [dup] TVN_ITEMEXPANDEDW*   = TVN_FIRST - 55
  TVN_BEGINDRAGA*      = TVN_FIRST - 7
  TVN_BEGINDRAGW*      = TVN_FIRST - 56
  TVN_BEGINRDRAGA*     = TVN_FIRST - 8
  TVN_BEGINRDRAGW*     = TVN_FIRST - 57
  TVN_DELETEITEMA*     = TVN_FIRST - 9
  TVN_DELETEITEMW*     = TVN_FIRST - 58
  TVN_BEGINLABELEDITA* = TVN_FIRST - 10
  # [dup] TVN_BEGINLABELEDITW* = TVN_FIRST - 59
  TVN_ENDLABELEDITA*   = TVN_FIRST - 11
  # [dup] TVN_ENDLABELEDITW*   = TVN_FIRST - 60
  # [dup] TVN_KEYDOWN*         = TVN_FIRST - 12
  TVN_GETINFOTIPA*     = TVN_FIRST - 13
  # [dup] TVN_GETINFOTIPW*     = TVN_FIRST - 14
  # [dup] TVN_SINGLEEXPAND*    = TVN_FIRST - 15
  TVN_ITEMCHANGINGA*   = TVN_FIRST - 16
  # [dup] TVN_ITEMCHANGINGW*   = TVN_FIRST - 17
  TVN_ITEMCHANGEDA*    = TVN_FIRST - 18
  # [dup] TVN_ITEMCHANGEDW*    = TVN_FIRST - 19
  # [dup] TVN_ASYNCDRAW*       = TVN_FIRST - 20

# ============================================================
# Tab Control messages / structures / constants
# ============================================================

const
  TCM_FIRST*           = 0x1300.UINT
  TCM_GETIMAGELIST*    = TCM_FIRST + 2
  TCM_SETIMAGELIST*    = TCM_FIRST + 3
  TCM_GETITEMCOUNT*    = TCM_FIRST + 4
  TCM_GETITEMA*        = TCM_FIRST + 5
  TCM_SETITEMA*        = TCM_FIRST + 6
  TCM_INSERTITEMA*     = TCM_FIRST + 7
  TCM_DELETEITEM*      = TCM_FIRST + 8
  TCM_DELETEALLITEMS*  = TCM_FIRST + 9
  TCM_GETITEMRECT*     = TCM_FIRST + 10
  TCM_GETCURSEL*       = TCM_FIRST + 11
  TCM_SETCURSEL*       = TCM_FIRST + 12
  TCM_HITTEST*         = TCM_FIRST + 13
  TCM_SETITEMEXTRA*    = TCM_FIRST + 14
  TCM_ADJUSTRECT*      = TCM_FIRST + 40
  TCM_SETITEMSIZE*     = TCM_FIRST + 41
  TCM_REMOVEIMAGE*     = TCM_FIRST + 42
  TCM_SETPADDING*      = TCM_FIRST + 43
  TCM_GETROWCOUNT*     = TCM_FIRST + 44
  TCM_GETTOOLTIPS*     = TCM_FIRST + 45
  TCM_SETTOOLTIPS*     = TCM_FIRST + 46
  TCM_GETCURFOCUS*     = TCM_FIRST + 47
  TCM_SETCURFOCUS*     = TCM_FIRST + 48
  TCM_SETMINTABWIDTH*  = TCM_FIRST + 49
  TCM_DESELECTALL*     = TCM_FIRST + 50
  TCM_HIGHLIGHTITEM*   = TCM_FIRST + 51
  TCM_SETEXTENDEDSTYLE* = TCM_FIRST + 52
  TCM_GETEXTENDEDSTYLE* = TCM_FIRST + 53
  TCM_SETUNICODEFORMAT* = TCM_FIRST + 5
  TCM_GETUNICODEFORMAT* = TCM_FIRST + 6
  TCM_GETITEMW*        = TCM_FIRST + 60
  TCM_SETITEMW*        = TCM_FIRST + 61
  TCM_INSERTITEMW*     = TCM_FIRST + 62

# TCIF_ mask
const
  TCIF_TEXT*    = 0x0001.UINT
  TCIF_IMAGE*   = 0x0002.UINT
  TCIF_RTLREADING* = 0x0004.UINT
  TCIF_PARAM*   = 0x0008.UINT
  TCIF_STATE*   = 0x0010.UINT

# TCIS_ state flags
const
  TCIS_BUTTONPRESSED* = 0x0001.UINT
  TCIS_HIGHLIGHTED*   = 0x0002.UINT

# TCS_ styles
const
  TCS_SCROLLOPPOSITE*   = 0x0001.DWORD
  TCS_BOTTOM*           = 0x0002.DWORD
  TCS_RIGHT*            = 0x0002.DWORD
  TCS_MULTISELECT*      = 0x0004.DWORD
  TCS_FLATBUTTONS*      = 0x0008.DWORD
  TCS_FORCEICONLEFT*    = 0x0010.DWORD
  TCS_FORCELABELLEFT*   = 0x0020.DWORD
  TCS_HOTTRACK*         = 0x0040.DWORD
  TCS_VERTICAL*         = 0x0080.DWORD
  TCS_TABS*             = 0x0000.DWORD
  TCS_BUTTONS*          = 0x0100.DWORD
  TCS_SINGLELINE*       = 0x0000.DWORD
  TCS_MULTILINE*        = 0x0200.DWORD
  TCS_RIGHTJUSTIFY*     = 0x0000.DWORD
  TCS_FIXEDWIDTH*       = 0x0400.DWORD
  TCS_RAGGEDRIGHT*      = 0x0800.DWORD
  TCS_FOCUSONBUTTONDOWN* = 0x1000.DWORD
  TCS_OWNERDRAWFIXED*   = 0x2000.DWORD
  TCS_TOOLTIPS*         = 0x4000.DWORD
  TCS_FOCUSNEVER*       = 0x8000.DWORD

# TCS_EX_ extended styles
const
  TCS_EX_FLATSEPARATORS* = 0x00000001.DWORD
  TCS_EX_REGISTERDROP*   = 0x00000002.DWORD

# Tab hit-test flags
const
  TCHT_NOWHERE*     = 0x0001.UINT
  TCHT_ONITEMICON*  = 0x0002.UINT
  TCHT_ONITEMLABEL* = 0x0004.UINT
  TCHT_ONITEM*      = TCHT_ONITEMICON or TCHT_ONITEMLABEL

type
  # TCITEMW — дубликат, первое объявление выше
  # mask*:       UINT
  # dwState*:    DWORD
  # dwStateMask*: DWORD
  # pszText*:    LPWSTR
  # cchTextMax*: INT
  # iImage*:     INT
  # lParam*:     LPARAM

  TCHITTESTINFO* {.pure.} = object
    pt*:    POINT
    flags*: UINT



# ============================================================
# Toolbar messages / structures
# ============================================================

const
  TB_ENABLEBUTTON*    = WM_USER + 1
  TB_CHECKBUTTON*     = WM_USER + 2
  TB_PRESSBUTTON*     = WM_USER + 3
  TB_HIDEBUTTON*      = WM_USER + 4
  TB_INDETERMINATE*   = WM_USER + 5
  TB_MARKBUTTON*      = WM_USER + 6
  TB_ISBUTTONENABLED* = WM_USER + 9
  TB_ISBUTTONCHECKED* = WM_USER + 10
  TB_ISBUTTONPRESSED* = WM_USER + 11
  TB_ISBUTTONHIDDEN*  = WM_USER + 12
  TB_ISBUTTONINDETERMINATE* = WM_USER + 13
  TB_ISBUTTONHIGHLIGHTED* = WM_USER + 14
  TB_SETSTATE*        = WM_USER + 17
  TB_GETSTATE*        = WM_USER + 18
  TB_ADDBITMAP*       = WM_USER + 19
  TB_ADDBUTTONSA*     = WM_USER + 20
  TB_INSERTBUTTON*    = WM_USER + 21
  TB_DELETEBUTTON*    = WM_USER + 22
  TB_GETBUTTON*       = WM_USER + 23
  TB_BUTTONCOUNT*     = WM_USER + 24
  TB_COMMANDTOINDEX*  = WM_USER + 25
  TB_SAVERESTORE*     = WM_USER + 26
  TB_CUSTOMIZE*       = WM_USER + 27
  TB_ADDSTRINGA*      = WM_USER + 28
  TB_GETITEMRECT*     = WM_USER + 29
  TB_BUTTONSTRUCTSIZE* = WM_USER + 30
  TB_SETBUTTONSIZE*   = WM_USER + 31
  TB_SETBITMAPSIZE*   = WM_USER + 32
  TB_AUTOSIZE*        = WM_USER + 33
  TB_GETTOOLTIPS*     = WM_USER + 35
  TB_SETTOOLTIPS*     = WM_USER + 36
  TB_SETPARENT*       = WM_USER + 37
  TB_SETROWS*         = WM_USER + 39
  TB_GETROWS*         = WM_USER + 40
  TB_GETBITMAPFLAGS*  = WM_USER + 41
  TB_SETCMDID*        = WM_USER + 42
  TB_CHANGEBITMAP*    = WM_USER + 43
  TB_GETBITMAP*       = WM_USER + 44
  TB_GETBUTTONTEXTA*  = WM_USER + 45
  TB_REPLACEBITMAP*   = WM_USER + 46
  TB_SETINDENT*       = WM_USER + 47
  TB_SETIMAGELIST*    = WM_USER + 48
  TB_GETIMAGELIST*    = WM_USER + 49
  TB_LOADIMAGES*      = WM_USER + 50
  TB_GETRECT*         = WM_USER + 51
  TB_SETHOTIMAGELIST* = WM_USER + 52
  TB_GETHOTIMAGELIST* = WM_USER + 53
  TB_SETDISABLEDIMAGELIST* = WM_USER + 54
  TB_GETDISABLEDIMAGELIST* = WM_USER + 55
  TB_SETSTYLE*        = WM_USER + 56
  TB_GETSTYLE*        = WM_USER + 57
  TB_GETBUTTONSIZE*   = WM_USER + 58
  TB_SETBUTTONWIDTH*  = WM_USER + 59
  TB_SETMAXTEXTROWS*  = WM_USER + 60
  TB_GETTEXTROWS*     = WM_USER + 61
  TB_GETOBJECT*       = WM_USER + 62
  TB_GETBUTTONINFOW*  = WM_USER + 63
  TB_SETBUTTONINFOW*  = WM_USER + 64
  TB_GETBUTTONINFOA*  = WM_USER + 65
  TB_SETBUTTONINFOA*  = WM_USER + 66
  TB_INSERTBUTTONA*   = WM_USER + 67
  TB_ADDBUTTONSW*     = WM_USER + 68  ## alias: TB_ADDBUTTONS
  TB_HITTEST*         = WM_USER + 69
  TB_SETDRAWTEXTFLAGS* = WM_USER + 70
  TB_GETHOTITEM*      = WM_USER + 71
  TB_SETHOTITEM*      = WM_USER + 72
  TB_SETANCHORHIGHLIGHT* = WM_USER + 73
  TB_GETANCHORHIGHLIGHT* = WM_USER + 74
  TB_GETBUTTONTEXTW*  = WM_USER + 75
  TB_SAVERESTOREA*    = WM_USER + 76
  TB_SAVERESTOREW*    = WM_USER + 76
  TB_ADDSTRINGSW*     = WM_USER + 77
  TB_MAPACCELERATORA* = WM_USER + 78
  TB_GETINSERTMARK*   = WM_USER + 79
  TB_SETINSERTMARK*   = WM_USER + 80
  TB_INSERTMARKHITTEST* = WM_USER + 81
  TB_MOVEBUTTON*      = WM_USER + 82
  TB_GETMAXSIZE*      = WM_USER + 83
  TB_SETEXTENDEDSTYLE* = WM_USER + 84
  TB_GETEXTENDEDSTYLE* = WM_USER + 85
  TB_GETPADDING*      = WM_USER + 86
  TB_SETPADDING*      = WM_USER + 87
  TB_SETINSERTMARKCOLOR* = WM_USER + 88
  TB_GETINSERTMARKCOLOR* = WM_USER + 89
  TB_MAPACCELERATORW* = WM_USER + 90
  TB_GETSTRING*       = WM_USER + 91
  TB_SETHOTITEM2*     = WM_USER + 94
  TB_HASACCELERATOR*  = WM_USER + 95
  TB_SETLISTGAP*      = WM_USER + 96
  TB_GETIMAGELISTCOUNT* = WM_USER + 98
  TB_GETIDEALSIZE*    = WM_USER + 99
  TB_TRANSLATEACCELERATOR* = WM_USER + 40

  TB_ADDBUTTONS*      = TB_ADDBUTTONSW

# TBSTATE_ button states
const
  TBSTATE_CHECKED*       = 0x01.BYTE
  TBSTATE_PRESSED*       = 0x02.BYTE
  TBSTATE_ENABLED*       = 0x04.BYTE
  TBSTATE_HIDDEN*        = 0x08.BYTE
  TBSTATE_INDETERMINATE* = 0x10.BYTE
  TBSTATE_WRAP*          = 0x20.BYTE
  TBSTATE_ELLIPSES*      = 0x40.BYTE
  TBSTATE_MARKED*        = 0x80.BYTE

# TBSTYLE_ button styles
const
  TBSTYLE_BUTTON*     = 0x0000.DWORD
  TBSTYLE_SEP*        = 0x0001.DWORD
  TBSTYLE_CHECK*      = 0x0002.DWORD
  TBSTYLE_GROUP*      = 0x0004.DWORD
  TBSTYLE_CHECKGROUP* = TBSTYLE_GROUP or TBSTYLE_CHECK
  TBSTYLE_DROPDOWN*   = 0x0008.DWORD
  TBSTYLE_AUTOSIZE*   = 0x0010.DWORD
  TBSTYLE_NOPREFIX*   = 0x0020.DWORD
  TBSTYLE_TOOLTIPS*   = 0x0100.DWORD
  TBSTYLE_WRAPABLE*   = 0x0200.DWORD
  TBSTYLE_ALTDRAG*    = 0x0400.DWORD
  TBSTYLE_FLAT*       = 0x0800.DWORD
  TBSTYLE_LIST*       = 0x1000.DWORD
  TBSTYLE_CUSTOMERASE* = 0x2000.DWORD
  TBSTYLE_REGISTERDROP* = 0x4000.DWORD
  TBSTYLE_TRANSPARENT* = 0x8000.DWORD
  TBSTYLE_EX_DRAWDDARROWS* = 0x00000001.DWORD
  TBSTYLE_EX_MIXEDBUTTONS* = 0x00000008.DWORD
  TBSTYLE_EX_HIDECLIPPEDBUTTONS* = 0x00000010.DWORD
  TBSTYLE_EX_MULTICOLUMN* = 0x00000002.DWORD
  TBSTYLE_EX_VERTICAL* = 0x00000004.DWORD
  TBSTYLE_EX_DOUBLEBUFFER* = 0x00000080.DWORD

# BTNS_ button styles (same values as TBSTYLE_)
const
  BTNS_BUTTON*    = TBSTYLE_BUTTON
  BTNS_SEP*       = TBSTYLE_SEP
  BTNS_CHECK*     = TBSTYLE_CHECK
  BTNS_GROUP*     = TBSTYLE_GROUP
  BTNS_CHECKGROUP* = TBSTYLE_CHECKGROUP
  BTNS_DROPDOWN*  = TBSTYLE_DROPDOWN
  BTNS_AUTOSIZE*  = TBSTYLE_AUTOSIZE
  BTNS_NOPREFIX*  = TBSTYLE_NOPREFIX
  BTNS_SHOWTEXT*  = 0x0040.DWORD
  BTNS_WHOLEDROPDOWN* = 0x0080.DWORD

# STD_ standard bitmaps (HINSTANCE = HINST_COMMCTRL)
const
  IDB_STD_SMALL_COLOR*  = 0.INT
  IDB_STD_LARGE_COLOR*  = 1.INT
  IDB_VIEW_SMALL_COLOR* = 4.INT
  IDB_VIEW_LARGE_COLOR* = 5.INT
  IDB_HIST_SMALL_COLOR* = 8.INT
  IDB_HIST_LARGE_COLOR* = 9.INT
  IDB_HIST_NORMAL*      = 12.INT
  IDB_HIST_HOT*         = 13.INT
  IDB_HIST_DISABLED*    = 14.INT
  IDB_HIST_PRESSED*     = 15.INT

var HINST_COMMCTRL* = cast[HINSTANCE](-1)

type
  TBBUTTON* {.pure.} = object
    iBitmap*:   INT
    idCommand*: INT
    fsState*:   BYTE
    fsStyle*:   BYTE
    bReserved*: array[6, BYTE]
    dwData*:    DWORD_PTR
    iString*:   INT_PTR

  TBBUTTONINFOW* {.pure.} = object
    cbSize*:     UINT
    dwMask*:     DWORD
    idCommand*:  INT
    iImage*:     INT
    fsState*:    BYTE
    fsStyle*:    BYTE
    cx*:         WORD
    lParam*:     DWORD_PTR
    pszText*:    LPWSTR
    cchText*:    INT

  COLORMAP* {.pure.} = object
    `from`*: COLORREF
    `to`*:   COLORREF

# TBIF_ button info mask
const
  TBIF_IMAGE*   = 0x00000001.DWORD
  TBIF_TEXT*    = 0x00000002.DWORD
  TBIF_STATE*   = 0x00000004.DWORD
  TBIF_STYLE*   = 0x00000008.DWORD
  TBIF_LPARAM*  = 0x00000010.DWORD
  TBIF_COMMAND* = 0x00000020.DWORD
  TBIF_SIZE*    = 0x00000040.DWORD
  TBIF_BYINDEX* = 0x80000000.DWORD

# Toolbar notifications
const
  TBN_FIRST*           = cast[UINT](-700)
  TBN_GETBUTTONINFOA*  = TBN_FIRST - 0
  TBN_BEGINDRAG*       = TBN_FIRST - 1
  TBN_ENDDRAG*         = TBN_FIRST - 2
  TBN_BEGINADJUST*     = TBN_FIRST - 3
  TBN_ENDADJUST*       = TBN_FIRST - 4
  TBN_RESET*           = TBN_FIRST - 5
  TBN_QUERYINSERT*     = TBN_FIRST - 6
  TBN_QUERYDELETE*     = TBN_FIRST - 7
  TBN_TOOLBARCHANGE*   = TBN_FIRST - 8
  TBN_CUSTHELP*        = TBN_FIRST - 9
  TBN_DROPDOWN*        = TBN_FIRST - 10
  TBN_CLOSEUP*         = TBN_FIRST - 11
  TBN_GETOBJECT*       = TBN_FIRST - 12
  TBN_HOTITEMCHANGE*   = TBN_FIRST - 13
  TBN_DRAGOUT*         = TBN_FIRST - 14
  TBN_DELETINGBUTTON*  = TBN_FIRST - 15
  TBN_GETDISPINFOA*    = TBN_FIRST - 16
  TBN_GETDISPINFOW*    = TBN_FIRST - 17
  TBN_GETINFOTIPA*     = TBN_FIRST - 18
  TBN_GETINFOTIPW*     = TBN_FIRST - 19
  TBN_GETBUTTONINFOW*  = TBN_FIRST - 20
  TBN_RESTORE*         = TBN_FIRST - 21
  TBN_SAVE*            = TBN_FIRST - 22
  TBN_INITCUSTOMIZE*   = TBN_FIRST - 23
  TBN_WRAPHOTITEM*     = TBN_FIRST - 24
  TBN_DUPACCELERATOR*  = TBN_FIRST - 25
  TBN_WRAPACCELERATOR* = TBN_FIRST - 26
  TBN_DRAGOVER*        = TBN_FIRST - 27
  TBN_MAPACCELERATOR*  = TBN_FIRST - 28

# ============================================================
# CCM_ — Common Controls Manager (базовые сообщения ComCtl32)
# ============================================================
const
  CCM_FIRST*            = 0x2000.UINT
  CCM_SETBKCOLOR*       = CCM_FIRST + 1
  CCM_SETCOLORSCHEME*   = CCM_FIRST + 2
  CCM_GETCOLORSCHEME*   = CCM_FIRST + 3
  CCM_GETDROPTARGET*    = CCM_FIRST + 4
  CCM_SETUNICODEFORMAT* = CCM_FIRST + 5
  CCM_GETUNICODEFORMAT* = CCM_FIRST + 6
  CCM_SETVERSION*       = CCM_FIRST + 7
  CCM_GETVERSION*       = CCM_FIRST + 8
  CCM_SETNOTIFYWINDOW*  = CCM_FIRST + 9
  CCM_SETWINDOWTHEME*   = CCM_FIRST + 11
  CCM_DPISCALE*         = CCM_FIRST + 12

# ============================================================
# StatusBar messages / constants
# ============================================================

const
  SB_SETTEXTA*        = WM_USER + 1
  SB_GETTEXTA*        = WM_USER + 2
  SB_GETTEXTLENGTHA*  = WM_USER + 3
  SB_SETPARTS*        = WM_USER + 4
  SB_GETPARTS*        = WM_USER + 6
  SB_GETBORDERS*      = WM_USER + 7
  SB_SETMINHEIGHT*    = WM_USER + 8
  SB_SIMPLE*          = WM_USER + 9
  SB_GETRECT*         = WM_USER + 10
  SB_SETTEXTW*        = WM_USER + 11
  SB_GETTEXTLENGTHW*  = WM_USER + 12
  SB_GETTEXTW*        = WM_USER + 13
  SB_ISSIMPLE*        = WM_USER + 14
  SB_SETICON*         = WM_USER + 15
  SB_SETTIPTEXTA*     = WM_USER + 16
  SB_SETTIPTEXTW*     = WM_USER + 17
  SB_GETTIPTEXTA*     = WM_USER + 18
  SB_GETTIPTEXTW*     = WM_USER + 19
  SB_GETICON*         = WM_USER + 20
  SB_SETUNICODEFORMAT* = CCM_SETUNICODEFORMAT
  SB_GETUNICODEFORMAT* = CCM_GETUNICODEFORMAT
  SB_SETBKCOLOR*      = CCM_SETBKCOLOR

  SBT_NOBORDERS*      = 0x0100.WORD
  SBT_POPOUT*         = 0x0200.WORD
  SBT_RTLREADING*     = 0x0400.WORD
  SBT_NOTABPARSING*   = 0x0800.WORD
  SBT_OWNERDRAW*      = 0x1000.WORD

  SBARS_SIZEGRIP*     = 0x0100.DWORD
  SBARS_TOOLTIPS*     = 0x0800.DWORD

# StatusBar notifications
const
  SBN_FIRST*          = cast[UINT](-880)
  SBN_SIMPLEMODECHANGE* = SBN_FIRST - 0

# ============================================================
# ProgressBar messages / constants
# ============================================================

const
  PBM_SETRANGE*   = WM_USER + 1
  PBM_SETPOS*     = WM_USER + 2
  PBM_DELTAPOS*   = WM_USER + 3
  PBM_SETSTEP*    = WM_USER + 4
  PBM_STEPIT*     = WM_USER + 5
  PBM_SETRANGE32* = WM_USER + 6
  PBM_GETRANGE*   = WM_USER + 7
  PBM_GETPOS*     = WM_USER + 8
  PBM_SETBARCOLOR* = WM_USER + 9
  PBM_SETBKCOLOR* = CCM_SETBKCOLOR
  PBM_SETMARQUEE* = WM_USER + 10
  PBM_GETSTEP*    = WM_USER + 13
  PBM_GETBKCOLOR* = WM_USER + 14
  PBM_GETBARCOLOR* = WM_USER + 15
  PBM_SETSTATE*   = WM_USER + 16
  PBM_GETSTATE*   = WM_USER + 17

  PBST_NORMAL*    = 0x0001.INT
  PBST_ERROR*     = 0x0002.INT
  PBST_PAUSED*    = 0x0003.INT

  PBS_SMOOTH*     = 0x01.DWORD
  PBS_VERTICAL*   = 0x04.DWORD
  PBS_MARQUEE*    = 0x08.DWORD
  PBS_SMOOTHREVERSE* = 0x10.DWORD

type
  PBRANGE* {.pure.} = object
    iLow*:  INT
    iHigh*: INT

# ============================================================
# TrackBar messages / constants
# ============================================================

const
  TBM_GETPOS*        = WM_USER
  TBM_GETRANGEMIN*   = WM_USER + 1
  TBM_GETRANGEMAX*   = WM_USER + 2
  TBM_GETTIC*        = WM_USER + 3
  TBM_SETTIC*        = WM_USER + 4
  TBM_SETPOS*        = WM_USER + 5
  TBM_SETRANGE*      = WM_USER + 6
  TBM_SETRANGEMIN*   = WM_USER + 7
  TBM_SETRANGEMAX*   = WM_USER + 8
  TBM_CLEARTICS*     = WM_USER + 9
  TBM_SETSEL*        = WM_USER + 10
  TBM_SETSELSTART*   = WM_USER + 11
  TBM_SETSELEND*     = WM_USER + 12
  TBM_GETPTICS*      = WM_USER + 14
  TBM_GETTICPOS*     = WM_USER + 15
  TBM_GETNUMTICS*    = WM_USER + 16
  TBM_GETSELSTART*   = WM_USER + 17
  TBM_GETSELEND*     = WM_USER + 18
  TBM_CLEARSEL*      = WM_USER + 19
  TBM_SETTICFREQ*    = WM_USER + 20
  TBM_SETPAGESIZE*   = WM_USER + 21
  TBM_GETPAGESIZE*   = WM_USER + 22
  TBM_SETLINESIZE*   = WM_USER + 23
  TBM_GETLINESIZE*   = WM_USER + 24
  TBM_GETTHUMBRECT*  = WM_USER + 25
  TBM_GETCHANNELRECT* = WM_USER + 26
  TBM_SETTHUMBLENGTH* = WM_USER + 27
  TBM_GETTHUMBLENGTH* = WM_USER + 28
  TBM_SETTOOLTIPS*   = WM_USER + 29
  TBM_GETTOOLTIPS*   = WM_USER + 30
  TBM_SETTIPSIDE*    = WM_USER + 31
  TBM_SETBUDDY*      = WM_USER + 32
  TBM_GETBUDDY*      = WM_USER + 33
  TBM_SETPOSNOTIFY*  = WM_USER + 34
  TBM_SETUNICODEFORMAT* = CCM_SETUNICODEFORMAT
  TBM_GETUNICODEFORMAT* = CCM_GETUNICODEFORMAT

  TBS_AUTOTICKS*        = 0x0001.DWORD
  TBS_VERT*             = 0x0002.DWORD
  TBS_HORZ*             = 0x0000.DWORD
  TBS_TOP*              = 0x0004.DWORD
  TBS_BOTTOM*           = 0x0000.DWORD
  TBS_LEFT*             = 0x0004.DWORD
  TBS_RIGHT*            = 0x0000.DWORD
  TBS_BOTH*             = 0x0008.DWORD
  TBS_NOTICKS*          = 0x0010.DWORD
  TBS_ENABLESELRANGE*   = 0x0020.DWORD
  TBS_FIXEDLENGTH*      = 0x0040.DWORD
  TBS_NOTHUMB*          = 0x0080.DWORD
  TBS_TOOLTIPS*         = 0x0100.DWORD
  TBS_REVERSED*         = 0x0200.DWORD
  TBS_DOWNISLEFT*       = 0x0400.DWORD
  TBS_NOTIFYBEFOREMOVE* = 0x0800.DWORD
  TBS_TRANSPARENTBKGND* = 0x1000.DWORD

  TBTS_TOP*    = 0.UINT
  TBTS_LEFT*   = 1.UINT
  TBTS_BOTTOM* = 2.UINT
  TBTS_RIGHT*  = 3.UINT

# TrackBar notifications (WM_HSCROLL / WM_VSCROLL codes)
const
  TB_LINEUP*        = 0
  TB_LINEDOWN*      = 1
  TB_PAGEUP*        = 2
  TB_PAGEDOWN*      = 3
  TB_THUMBPOSITION* = 4
  TB_THUMBTRACK*    = 5
  TB_TOP*           = 6
  TB_BOTTOM*        = 7
  TB_ENDTRACK*      = 8

# ============================================================
# UpDown messages / constants
# ============================================================

const
  UDM_SETRANGE*   = WM_USER + 101
  UDM_GETRANGE*   = WM_USER + 102
  UDM_SETPOS*     = WM_USER + 103
  UDM_GETPOS*     = WM_USER + 104
  UDM_SETBUDDY*   = WM_USER + 105
  UDM_GETBUDDY*   = WM_USER + 106
  UDM_SETACCEL*   = WM_USER + 107
  UDM_GETACCEL*   = WM_USER + 108
  UDM_SETBASE*    = WM_USER + 109
  UDM_GETBASE*    = WM_USER + 110
  UDM_SETRANGE32* = WM_USER + 111
  UDM_GETRANGE32* = WM_USER + 112
  UDM_SETUNICODEFORMAT* = CCM_SETUNICODEFORMAT
  UDM_GETUNICODEFORMAT* = CCM_GETUNICODEFORMAT
  UDM_SETPOS32*   = WM_USER + 113
  UDM_GETPOS32*   = WM_USER + 114

  UDS_WRAP*        = 0x0001.DWORD
  UDS_SETBUDDYINT* = 0x0002.DWORD
  UDS_ALIGNRIGHT*  = 0x0004.DWORD
  UDS_ALIGNLEFT*   = 0x0008.DWORD
  UDS_AUTOBUDDY*   = 0x0010.DWORD
  UDS_ARROWKEYS*   = 0x0020.DWORD
  UDS_HORZ*        = 0x0040.DWORD
  UDS_NOTHOUSANDS* = 0x0080.DWORD
  UDS_HOTTRACK*    = 0x0100.DWORD

type
  UDACCEL* {.pure.} = object
    nSec*:  UINT
    nInc*:  UINT

  NMUPDOWN* {.pure.} = object
    hdr*:  NMHDR
    iPos*: INT
    iDelta*: INT

# UDN_ notifications
const
  UDN_FIRST*      = cast[UINT](-721)
  UDN_DELTAPOS*   = UDN_FIRST - 1

# ============================================================
# Tooltip messages / structures / constants
# ============================================================

const
  TTM_ACTIVATE*          = WM_USER + 1
  TTM_SETDELAYTIME*      = WM_USER + 3
  TTM_ADDTOOLA*          = WM_USER + 4
  TTM_DELTOOLA*          = WM_USER + 5
  TTM_NEWTOOLRECTA*      = WM_USER + 6
  TTM_RELAYEVENT*        = WM_USER + 7
  TTM_GETTOOLINFOA*      = WM_USER + 8
  TTM_SETTOOLINFOA*      = WM_USER + 9
  TTM_HITTESTA*          = WM_USER + 10
  TTM_GETTEXTA*          = WM_USER + 11
  TTM_UPDATETIPTEXTA*    = WM_USER + 12
  TTM_GETTOOLCOUNT*      = WM_USER + 13
  TTM_ENUMTOOLSA*        = WM_USER + 14
  TTM_GETCURRENTTOOLA*   = WM_USER + 15
  TTM_WINDOWFROMPOINT*   = WM_USER + 16
  TTM_TRACKACTIVATE*     = WM_USER + 17
  TTM_TRACKPOSITION*     = WM_USER + 18
  TTM_SETTIPBKCOLOR*     = WM_USER + 19
  TTM_SETTIPTEXTCOLOR*   = WM_USER + 20
  TTM_GETDELAYTIME*      = WM_USER + 21
  TTM_GETTIPBKCOLOR*     = WM_USER + 22
  TTM_GETTIPTEXTCOLOR*   = WM_USER + 23
  TTM_SETMAXTIPWIDTH*    = WM_USER + 24
  TTM_GETMAXTIPWIDTH*    = WM_USER + 25
  TTM_SETMARGIN*         = WM_USER + 26
  TTM_GETMARGIN*         = WM_USER + 27
  TTM_POP*               = WM_USER + 28
  TTM_UPDATE*            = WM_USER + 29
  TTM_GETBUBBLESIZE*     = WM_USER + 30
  TTM_ADJUSTRECT*        = WM_USER + 31
  TTM_SETTITLEA*         = WM_USER + 32
  TTM_SETTITLEW*         = WM_USER + 33
  TTM_POPUP*             = WM_USER + 34
  TTM_GETTITLE*          = WM_USER + 35
  TTM_ADDTOOLW*          = WM_USER + 50
  TTM_DELTOOLW*          = WM_USER + 51
  TTM_NEWTOOLRECTW*      = WM_USER + 52
  TTM_GETTOOLINFOW*      = WM_USER + 53
  TTM_SETTOOLINFOW*      = WM_USER + 54
  TTM_HITTESTW*          = WM_USER + 55
  TTM_GETTEXTW*          = WM_USER + 56
  TTM_UPDATETIPTEXTW*    = WM_USER + 57
  TTM_ENUMTOOLSW*        = WM_USER + 58
  TTM_GETCURRENTTOOLW*   = WM_USER + 59
  TTM_SETWINDOWTHEME*    = CCM_SETWINDOWTHEME

  TTDT_AUTOMATIC*   = 0.INT
  TTDT_RESHOW*      = 1.INT
  TTDT_AUTOPOP*     = 2.INT
  TTDT_INITIAL*     = 3.INT

# TTF_ flags
const
  TTF_IDISHWND*      = 0x0001.UINT
  TTF_CENTERTIP*     = 0x0002.UINT
  TTF_RTLREADING*    = 0x0004.UINT
  TTF_SUBCLASS*      = 0x0010.UINT
  TTF_TRACK*         = 0x0020.UINT
  TTF_ABSOLUTE*      = 0x0080.UINT
  TTF_TRANSPARENT*   = 0x0100.UINT
  TTF_PARSELINKS*    = 0x1000.UINT
  TTF_DI_SETITEM*    = 0x8000.UINT

# TTS_ styles
const
  TTS_ALWAYSTIP*     = 0x01.DWORD
  TTS_NOPREFIX*      = 0x02.DWORD
  TTS_NOANIMATE*     = 0x10.DWORD
  TTS_NOFADE*        = 0x20.DWORD
  TTS_BALLOON*       = 0x40.DWORD
  TTS_CLOSE*         = 0x80.DWORD
  TTS_USEVISUALSTYLE* = 0x100.DWORD

# TTI_ title icon
const
  TTI_NONE*     = 0.UINT
  TTI_INFO*     = 1.UINT
  TTI_WARNING*  = 2.UINT
  TTI_ERROR*    = 3.UINT
  TTI_INFO_LARGE*    = 4.UINT
  TTI_WARNING_LARGE* = 5.UINT
  TTI_ERROR_LARGE*   = 6.UINT

type
  # TOOLINFOW — дубликат, первое объявление выше
  # cbSize*:     UINT
  # uFlags*:     UINT
  # hwnd*:       HWND
  # uId*:        UINT_PTR
  # rect*:       RECT
  # hinst*:      HINSTANCE
  # lpszText*:   LPWSTR
  # lParam*:     LPARAM
  # lpReserved*: pointer

  TTHITTESTINFOW* {.pure.} = object
    hwnd*:  HWND
    pt*:    POINT
    ti*:    TOOLINFOW

# Tooltip notifications
const
  TTN_FIRST*       = cast[UINT](-520)
  TTN_GETDISPINFOA* = TTN_FIRST - 0
  TTN_GETDISPINFOW* = TTN_FIRST - 10
  TTN_SHOW*        = TTN_FIRST - 1
  TTN_POP*         = TTN_FIRST - 2
  TTN_LINKCLICK*   = TTN_FIRST - 3
  TTN_NEEDTEXTA*   = TTN_GETDISPINFOA
  TTN_NEEDTEXTW*   = TTN_GETDISPINFOW

# ============================================================
# Month Calendar messages / constants
# ============================================================

const
  MCM_FIRST*            = 0x1000.UINT

  MCM_GETCURSEL*        = MCM_FIRST + 1
  MCM_SETCURSEL*        = MCM_FIRST + 2
  MCM_GETMAXSELCOUNT*   = MCM_FIRST + 3
  MCM_SETMAXSELCOUNT*   = MCM_FIRST + 4
  MCM_GETSELRANGE*      = MCM_FIRST + 5
  MCM_SETSELRANGE*      = MCM_FIRST + 6
  MCM_GETMONTHRANGE*    = MCM_FIRST + 7
  MCM_SETDAYSTATE*      = MCM_FIRST + 8
  MCM_GETMINREQRECT*    = MCM_FIRST + 9
  MCM_SETCOLOR*         = MCM_FIRST + 10
  MCM_GETCOLOR*         = MCM_FIRST + 11
  MCM_SETTODAY*         = MCM_FIRST + 12
  MCM_GETTODAY*         = MCM_FIRST + 13
  MCM_HITTEST*          = MCM_FIRST + 14
  MCM_SETFIRSTDAYOFWEEK* = MCM_FIRST + 15
  MCM_GETFIRSTDAYOFWEEK* = MCM_FIRST + 16
  MCM_GETRANGE*         = MCM_FIRST + 17
  MCM_SETRANGE*         = MCM_FIRST + 18
  MCM_GETMONTHDELTA*    = MCM_FIRST + 19
  MCM_SETMONTHDELTA*    = MCM_FIRST + 20
  MCM_GETMAXTODAYWIDTH* = MCM_FIRST + 21
  MCM_SETUNICODEFORMAT* = CCM_SETUNICODEFORMAT
  MCM_GETUNICODEFORMAT* = CCM_GETUNICODEFORMAT
  MCM_GETCURRENTVIEW*   = MCM_FIRST + 22
  MCM_GETCALENDARCOUNT* = MCM_FIRST + 23
  MCM_GETCALENDARGRIDINFO* = MCM_FIRST + 24
  MCM_GETCALID*         = MCM_FIRST + 27
  MCM_SETCALID*         = MCM_FIRST + 28
  MCM_SIZERECTTOMIN*    = MCM_FIRST + 29
  MCM_SETCALENDARBORDER* = MCM_FIRST + 30
  MCM_GETCALENDARBORDER* = MCM_FIRST + 31
  MCM_SETCURRENTVIEW*   = MCM_FIRST + 32

  GMR_VISIBLE*  = 0.DWORD
  GMR_DAYSTATE* = 1.DWORD

  MCSC_BACKGROUND*   = 0.INT
  MCSC_TEXT*         = 1.INT
  MCSC_TITLEBK*      = 2.INT
  MCSC_TITLETEXT*    = 3.INT
  MCSC_MONTHBK*      = 4.INT
  MCSC_TRAILINGTEXT* = 5.INT

  GDTR_MIN* = 0x0001.DWORD
  GDTR_MAX* = 0x0002.DWORD

  MCS_DAYSTATE*         = 0x0001.DWORD
  MCS_MULTISELECT*      = 0x0002.DWORD
  MCS_WEEKNUMBERS*      = 0x0004.DWORD
  MCS_NOTODAYCIRCLE*    = 0x0008.DWORD
  MCS_NOTODAY*          = 0x0010.DWORD
  MCS_NOTRAILINGDATES*  = 0x0040.DWORD
  MCS_SHORTDAYSOFWEEK*  = 0x0080.DWORD
  MCS_NOSELCHANGEONNAV* = 0x0100.DWORD

type
  MONTHDAYSTATE* = DWORD

  MCHITTESTINFO* {.pure.} = object
    cbSize*:   UINT
    pt*:       POINT
    uHit*:     UINT
    st*:       SYSTEMTIME
    rc*:       RECT
    iOffset*:  INT
    iRow*:     INT
    iCol*:     INT

# MCHT_ hit-test flags
const
  MCHT_TITLE*           = 0x00010000.UINT
  MCHT_CALENDAR*        = 0x00020000.UINT
  MCHT_TODAYLINK*       = 0x00030000.UINT
  MCHT_CALENDARCONTROL* = 0x00100000.UINT
  MCHT_NEXT*            = 0x01000000.UINT
  MCHT_PREV*            = 0x02000000.UINT
  MCHT_NOWHERE*         = 0x00000000.UINT
  MCHT_TITLEBK*         = MCHT_TITLE
  MCHT_TITLEMONTH*      = MCHT_TITLE or 0x0001.UINT
  MCHT_TITLEYEAR*       = MCHT_TITLE or 0x0002.UINT
  MCHT_TITLEBTNNEXT*    = MCHT_TITLE or MCHT_NEXT or 0x0003.UINT
  MCHT_TITLEBTNPREV*    = MCHT_TITLE or MCHT_PREV or 0x0003.UINT
  MCHT_CALENDARBK*      = MCHT_CALENDAR
  MCHT_CALENDARDATE*    = MCHT_CALENDAR or 0x0001.UINT
  MCHT_CALENDARDATENEXT* = MCHT_CALENDARDATE or MCHT_NEXT
  MCHT_CALENDARDATEPREV* = MCHT_CALENDARDATE or MCHT_PREV
  MCHT_CALENDARDAY*     = MCHT_CALENDAR or 0x0002.UINT
  MCHT_CALENDARWEEKNUM* = MCHT_CALENDAR or 0x0003.UINT

# MonthCal notifications
const
  MCN_FIRST*          = cast[UINT](-750)
  MCN_SELCHANGE*      = MCN_FIRST - 3
  MCN_GETDAYSTATE*    = MCN_FIRST - 1
  MCN_SELECT*         = MCN_FIRST - 4
  MCN_VIEWCHANGE*     = MCN_FIRST - 5

# ============================================================
# DateTime Picker messages / constants
# ============================================================

const
  DTM_FIRST*            = 0x1000.UINT
  DTM_GETSYSTEMTIME*    = DTM_FIRST + 1
  DTM_SETSYSTEMTIME*    = DTM_FIRST + 2
  DTM_GETRANGE*         = DTM_FIRST + 3
  DTM_SETRANGE*         = DTM_FIRST + 4
  DTM_SETFORMATA*       = DTM_FIRST + 5
  DTM_SETFORMATW*       = DTM_FIRST + 50
  DTM_SETMCCOLOR*       = DTM_FIRST + 6
  DTM_GETMCCOLOR*       = DTM_FIRST + 7
  DTM_GETMONTHCAL*      = DTM_FIRST + 8
  DTM_SETMCFONT*        = DTM_FIRST + 9
  DTM_GETMCFONT*        = DTM_FIRST + 10
  DTM_SETMCSTYLE*       = DTM_FIRST + 11
  DTM_GETMCSTYLE*       = DTM_FIRST + 12
  DTM_CLOSEMONTHCAL*    = DTM_FIRST + 13
  DTM_GETDATETIMEPICKERINFO* = DTM_FIRST + 14
  DTM_GETIDEALSIZE*     = DTM_FIRST + 15

  GDT_ERROR*   = -1.DWORD
  GDT_VALID*   = 0.DWORD
  GDT_NONE*    = 1.DWORD

  DTS_UPDOWN*          = 0x0001.DWORD
  DTS_SHOWNONE*        = 0x0002.DWORD
  DTS_SHORTDATEFORMAT* = 0x0000.DWORD
  DTS_LONGDATEFORMAT*  = 0x0004.DWORD
  DTS_SHORTDATECENTURYFORMAT* = 0x000C.DWORD
  DTS_TIMEFORMAT*      = 0x0009.DWORD
  DTS_APPCANPARSE*     = 0x0010.DWORD
  DTS_RIGHTALIGN*      = 0x0020.DWORD

# DTP notifications
const
  DTN_FIRST*           = cast[UINT](-740)
  DTN_FIRST2*          = cast[UINT](-753)
  DTN_DATETIMECHANGE*  = DTN_FIRST2 - 6
  DTN_USERSTRINGA*     = DTN_FIRST - 5
  DTN_USERSTRINGW*     = DTN_FIRST2 - 5
  DTN_WMKEYDOWNA*      = DTN_FIRST - 4
  DTN_WMKEYDOWNW*      = DTN_FIRST2 - 4
  DTN_FORMATA*         = DTN_FIRST - 3
  DTN_FORMATW*         = DTN_FIRST2 - 3
  DTN_FORMATQUERYA*    = DTN_FIRST - 2
  DTN_FORMATQUERYW*    = DTN_FIRST2 - 2
  DTN_DROPDOWN*        = DTN_FIRST2 - 1
  DTN_CLOSEUP*         = DTN_FIRST2 - 0

# ============================================================
# IP Address messages / constants
# ============================================================

const
  IPM_CLEARADDRESS* = WM_USER + 100
  IPM_SETADDRESS*   = WM_USER + 101
  IPM_GETADDRESS*   = WM_USER + 102
  IPM_SETRANGE*     = WM_USER + 103
  IPM_SETFOCUS*     = WM_USER + 104
  IPM_ISBLANK*      = WM_USER + 105

  IPN_FIRST*        = cast[UINT](-860)
  IPN_FIELDCHANGED* = IPN_FIRST - 0

template MAKEIPRANGE*(low, high: BYTE): WORD =
  cast[WORD](cast[WORD](high) shl 8 or cast[WORD](low))

template MAKEIPADDRESS*(b1, b2, b3, b4: BYTE): DWORD =
  (cast[DWORD](b1) shl 24) or (cast[DWORD](b2) shl 16) or
  (cast[DWORD](b3) shl 8)  or cast[DWORD](b4)

template FIRST_IPADDRESS*(x: DWORD):  BYTE = cast[BYTE]((x shr 24) and 0xFF)
template SECOND_IPADDRESS*(x: DWORD): BYTE = cast[BYTE]((x shr 16) and 0xFF)
template THIRD_IPADDRESS*(x: DWORD):  BYTE = cast[BYTE]((x shr  8) and 0xFF)
template FOURTH_IPADDRESS*(x: DWORD): BYTE = cast[BYTE](x and 0xFF)

# ============================================================
# ReBar messages / structures / constants
# ============================================================

const
  RB_INSERTBANDA*       = WM_USER + 1
  RB_DELETEBAND*        = WM_USER + 2
  RB_GETBARINFO*        = WM_USER + 3
  RB_SETBARINFO*        = WM_USER + 4
  RB_GETBANDINFO*       = WM_USER + 5  ## A version
  RB_SETBANDINFOA*      = WM_USER + 6
  RB_SETPARENT*         = WM_USER + 7
  RB_HITTEST*           = WM_USER + 8
  RB_GETRECT*           = WM_USER + 9
  RB_INSERTBANDW*       = WM_USER + 10
  RB_SETBANDINFOW*      = WM_USER + 11
  RB_GETBANDCOUNT*      = WM_USER + 12
  RB_GETROWCOUNT*       = WM_USER + 13
  RB_GETROWHEIGHT*      = WM_USER + 14
  RB_IDTOINDEX*         = WM_USER + 16
  RB_GETTOOLTIPS*       = WM_USER + 17
  RB_SETTOOLTIPS*       = WM_USER + 18
  RB_SETBKCOLOR*        = WM_USER + 19
  RB_GETBKCOLOR*        = WM_USER + 20
  RB_SETTEXTCOLOR*      = WM_USER + 21
  RB_GETTEXTCOLOR*      = WM_USER + 22
  RB_SIZETORECT*        = WM_USER + 23
  RB_BEGINDRAG*         = WM_USER + 24
  RB_ENDDRAG*           = WM_USER + 25
  RB_DRAGMOVE*          = WM_USER + 26
  RB_GETBARHEIGHT*      = WM_USER + 27
  RB_GETBANDINFOW*      = WM_USER + 28
  RB_GETBANDINFOA*      = WM_USER + 29
  RB_MINIMIZEBAND*      = WM_USER + 30
  RB_MAXIMIZEBAND*      = WM_USER + 31
  RB_GETDROPTARGET*     = CCM_GETDROPTARGET
  RB_GETBANDBORDERS*    = WM_USER + 34
  RB_SHOWBAND*          = WM_USER + 35















## ============================================================
## winTypes_AdvApi_addon.nim — типы вынесены в libWinAdvApi.nim
## ============================================================


# ============================================================
# РАЗДЕЛ: Структуры безопасности — SID
# Добавить в секцию "Структуры — безопасность"
# ============================================================
type
  SID_IDENTIFIER_AUTHORITY* {.pure.} = object
    Value*: array[6, BYTE]

  SID* {.pure.} = object
    Revision*:            BYTE
    SubAuthorityCount*:   BYTE
    IdentifierAuthority*: SID_IDENTIFIER_AUTHORITY
    SubAuthority*:        array[1, DWORD]

  SID_AND_ATTRIBUTES* {.pure.} = object
    Sid*:        PSID
    Attributes*: DWORD

  SID_AND_ATTRIBUTES_HASH* {.pure.} = object
    SidCount*: DWORD
    SidAttr*:  ptr SID_AND_ATTRIBUTES
    Hash*:     array[32, ULONG_PTR]   ## SID_HASH_SIZE = 32


# ============================================================
# РАЗДЕЛ: Структуры — ACL и ACE
# Добавить в секцию "Структуры — безопасность"
# ============================================================
type
  ACL* {.pure.} = object
    AclRevision*: BYTE
    Sbz1*:        BYTE
    AclSize*:     WORD
    AceCount*:    WORD
    Sbz2*:        WORD

  PACL* = ptr ACL

  ACL_REVISION_INFORMATION* {.pure.} = object
    AclRevision*: DWORD

  ACL_SIZE_INFORMATION* {.pure.} = object
    AceCount*:       DWORD
    AclBytesInUse*:  DWORD
    AclBytesFree*:   DWORD

  ACE_HEADER* {.pure.} = object
    AceType*:  BYTE
    AceFlags*: BYTE
    AceSize*:  WORD

  ACCESS_ALLOWED_ACE* {.pure.} = object
    Header*:   ACE_HEADER
    Mask*:     DWORD
    SidStart*: DWORD

  ACCESS_DENIED_ACE* {.pure.} = object
    Header*:   ACE_HEADER
    Mask*:     DWORD
    SidStart*: DWORD

  SYSTEM_AUDIT_ACE* {.pure.} = object
    Header*:   ACE_HEADER
    Mask*:     DWORD
    SidStart*: DWORD

  SYSTEM_MANDATORY_LABEL_ACE* {.pure.} = object
    Header*:   ACE_HEADER
    Mask*:     DWORD
    SidStart*: DWORD

  ACCESS_ALLOWED_OBJECT_ACE* {.pure.} = object
    Header*:                 ACE_HEADER
    Mask*:                   DWORD
    Flags*:                  DWORD
    ObjectType*:             array[16, BYTE]
    InheritedObjectType*:    array[16, BYTE]
    SidStart*:               DWORD

  ACCESS_DENIED_OBJECT_ACE* {.pure.} = object
    Header*:                 ACE_HEADER
    Mask*:                   DWORD
    Flags*:                  DWORD
    ObjectType*:             array[16, BYTE]
    InheritedObjectType*:    array[16, BYTE]
    SidStart*:               DWORD


# ============================================================
# РАЗДЕЛ: Структуры — Security Descriptor (расширение)
# winTypes.nim содержит базовый SECURITY_DESCRIPTOR.
# Добавить эти типы, если отсутствуют:
# ============================================================
type
  SECURITY_DESCRIPTOR_CONTROL* = WORD

  ## Типы для EXPLICIT_ACCESS / SetEntriesInAcl
  TRUSTEE_FORM* = DWORD
  TRUSTEE_TYPE* = DWORD
  ACCESS_MODE*  = DWORD

  TRUSTEE_W* {.pure.} = object
    pMultipleTrustee*:         pointer
    MultipleTrusteeOperation*: DWORD
    TrusteeForm*:              TRUSTEE_FORM
    TrusteeType*:              TRUSTEE_TYPE
    ptstrName*:                LPWSTR

  EXPLICIT_ACCESS_W* {.pure.} = object
    grfAccessPermissions*: DWORD
    grfAccessMode*:        ACCESS_MODE
    grfInheritance*:       DWORD
    Trustee*:              TRUSTEE_W

  OBJECTS_AND_SID* {.pure.} = object
    ObjectsPresent*:           DWORD
    ObjectTypeGuid*:           array[16, BYTE]
    InheritedObjectTypeGuid*:  array[16, BYTE]
    pSid*:                     PSID

  OBJECTS_AND_NAME_W* {.pure.} = object
    ObjectsPresent*:              DWORD
    ObjectType*:                  DWORD
    ObjectTypeName*:              LPWSTR
    InheritedObjectTypeName*:     LPWSTR
    ptstrName*:                   LPWSTR


# ============================================================
# РАЗДЕЛ: Структуры — GENERIC_MAPPING
# Требуется для AccessCheck и MapGenericMask.
# Добавить в секцию "Структуры — безопасность" если отсутствует:
# ============================================================
type
  GENERIC_MAPPING* {.pure.} = object
    GenericRead*:    DWORD
    GenericWrite*:   DWORD
    GenericExecute*: DWORD
    GenericAll*:     DWORD


# ============================================================
# РАЗДЕЛ: Структуры — Токены доступа
# Добавить в секцию "Структуры — безопасность"
# ============================================================
type
  TOKEN_TYPE_T* = DWORD

  LUID* {.pure.} = object
    LowPart*:  DWORD
    HighPart*: LONG

  LUID_AND_ATTRIBUTES* {.pure.} = object
    Luid*:       LUID
    Attributes*: DWORD

  TOKEN_PRIVILEGES_T* {.pure.} = object
    PrivilegeCount*: DWORD
    Privileges*:     array[1, LUID_AND_ATTRIBUTES]

  TOKEN_USER_T* {.pure.} = object
    User*: SID_AND_ATTRIBUTES

  TOKEN_GROUPS_T* {.pure.} = object
    GroupCount*: DWORD
    Groups*:     array[1, SID_AND_ATTRIBUTES]

  TOKEN_OWNER_T* {.pure.} = object
    Owner*: PSID

  TOKEN_PRIMARY_GROUP_T* {.pure.} = object
    PrimaryGroup*: PSID

  TOKEN_DEFAULT_DACL_T* {.pure.} = object
    DefaultDacl*: PACL

  TOKEN_SOURCE_T* {.pure.} = object
    SourceName*:       array[8, char]
    SourceIdentifier*: LUID

  TOKEN_STATISTICS_T* {.pure.} = object
    TokenId*:            LUID
    AuthenticationId*:   LUID
    ExpirationTime*:     LARGE_INTEGER
    TokenType*:          TOKEN_TYPE_T
    ImpersonationLevel*: DWORD
    DynamicCharged*:     DWORD
    DynamicAvailable*:   DWORD
    GroupCount*:         DWORD
    PrivilegeCount*:     DWORD
    ModifiedId*:         LUID

  TOKEN_ELEVATION_T* {.pure.} = object
    TokenIsElevated*: DWORD

  TOKEN_ELEVATION_TYPE_T* = DWORD

  TOKEN_LINKED_TOKEN_T* {.pure.} = object
    LinkedToken*: HANDLE

  TOKEN_MANDATORY_LABEL* {.pure.} = object
    Label*: SID_AND_ATTRIBUTES

  TOKEN_MANDATORY_POLICY* {.pure.} = object
    Policy*: DWORD

  TOKEN_APPCONTAINER_INFORMATION* {.pure.} = object
    TokenAppContainer*: PSID

  TOKEN_INFORMATION_CLASS* = enum
    TokenUser = 1,
    TokenGroups,
    TokenPrivileges,
    TokenOwner,
    TokenPrimaryGroup,
    TokenDefaultDacl,
    TokenSource,
    TokenType,
    TokenImpersonationLevel,
    TokenStatistics,
    TokenRestrictedSids,
    TokenSessionId,
    TokenGroupsAndPrivileges,
    TokenSessionReference,
    TokenSandBoxInert,
    TokenAuditPolicy,
    TokenOrigin,
    TokenElevation,
    TokenLinkedToken,
    TokenElevationType,
    TokenIntegrityLevel


  PRIVILEGE_SET* {.pure.} = object
    PrivilegeCount*: DWORD
    Control*:        DWORD
    Privilege*:      array[1, LUID_AND_ATTRIBUTES]

  QUOTA_LIMITS* {.pure.} = object
    PagedPoolLimit*:        SIZE_T
    NonPagedPoolLimit*:     SIZE_T
    MinimumWorkingSetSize*: SIZE_T
    MaximumWorkingSetSize*: SIZE_T
    PagefileLimit*:         SIZE_T
    TimeLimit*:             LARGE_INTEGER


# ============================================================
# РАЗДЕЛ: Структуры — Реестр
# ============================================================
type
  VALENT_W* {.pure.} = object
    ve_valuename*: LPWSTR
    ve_valuelen*:  DWORD
    ve_valueptr*:  DWORD_PTR
    ve_type*:      DWORD


# ============================================================
# РАЗДЕЛ: Структуры — SCM
# Добавить в секцию "Структуры — службы / SCM"
# ============================================================
type
  SERVICE_STATUS* {.pure.} = object
    dwServiceType*:              DWORD
    dwCurrentState*:             DWORD
    dwControlsAccepted*:         DWORD
    dwWin32ExitCode*:            DWORD
    dwServiceSpecificExitCode*:  DWORD
    dwCheckPoint*:               DWORD
    dwWaitHint*:                 DWORD

  SERVICE_STATUS_PROCESS* {.pure.} = object
    dwServiceType*:              DWORD
    dwCurrentState*:             DWORD
    dwControlsAccepted*:         DWORD
    dwWin32ExitCode*:            DWORD
    dwServiceSpecificExitCode*:  DWORD
    dwCheckPoint*:               DWORD
    dwWaitHint*:                 DWORD
    dwProcessId*:                DWORD
    dwServiceFlags*:             DWORD

  ENUM_SERVICE_STATUSW* {.pure.} = object
    lpServiceName*: LPWSTR
    lpDisplayName*: LPWSTR
    ServiceStatus*: SERVICE_STATUS

  ENUM_SERVICE_STATUS_PROCESSW* {.pure.} = object
    lpServiceName*:       LPWSTR
    lpDisplayName*:       LPWSTR
    ServiceStatusProcess*: SERVICE_STATUS_PROCESS

  QUERY_SERVICE_CONFIGW* {.pure.} = object
    dwServiceType*:      DWORD
    dwStartType*:        DWORD
    dwErrorControl*:     DWORD
    lpBinaryPathName*:   LPWSTR
    lpLoadOrderGroup*:   LPWSTR
    dwTagId*:            DWORD
    lpDependencies*:     LPWSTR
    lpServiceStartName*: LPWSTR
    lpDisplayName*:      LPWSTR

  QUERY_SERVICE_LOCK_STATUSW* {.pure.} = object
    fIsLocked*:      DWORD
    lpLockOwner*:    LPWSTR
    dwLockDuration*: DWORD

  SERVICE_DESCRIPTION_W* {.pure.} = object
    lpDescription*: LPWSTR

  SC_ACTION* {.pure.} = object
    Type*:  DWORD
    Delay*: DWORD

  SERVICE_FAILURE_ACTIONSW* {.pure.} = object
    dwResetPeriod*: DWORD
    lpRebootMsg*:   LPWSTR
    lpCommand*:     LPWSTR
    cActions*:      DWORD
    lpsaActions*:   ptr SC_ACTION

  SERVICE_DELAYED_AUTO_START_INFO* {.pure.} = object
    fDelayedAutostart*: BOOL

  SERVICE_TRIGGER_SPECIFIC_DATA_ITEM* {.pure.} = object
    dwDataType*: DWORD
    cbData*:     DWORD
    pData*:      LPBYTE

  SERVICE_TRIGGER* {.pure.} = object
    dwTriggerType*:    DWORD
    dwAction*:         DWORD
    pTriggerSubtype*:  pointer
    cDataItems*:       DWORD
    pDataItems*:       ptr SERVICE_TRIGGER_SPECIFIC_DATA_ITEM

  SERVICE_TRIGGER_INFO* {.pure.} = object
    cTriggers*: DWORD
    pTriggers*: ptr SERVICE_TRIGGER
    pReserved*: LPBYTE

  LPSERVICE_MAIN_FUNCTIONW* =
    proc(dwArgc: DWORD; lpszArgv: ptr LPWSTR) {.stdcall.}
  LPHANDLER_FUNCTION* =
    proc(dwControl: DWORD) {.stdcall.}
  LPHANDLER_FUNCTION_EX* =
    proc(dwControl: DWORD; dwEventType: DWORD;
         lpEventData: LPVOID; lpContext: LPVOID): DWORD {.stdcall.}

  SERVICE_TABLE_ENTRYW* {.pure.} = object
    lpServiceName*: LPWSTR
    lpServiceProc*: LPSERVICE_MAIN_FUNCTIONW


# ============================================================
# РАЗДЕЛ: Структуры — LSA Policy
# ============================================================
type
  LSA_UNICODE_STRING* {.pure.} = object
    Length*:        USHORT
    MaximumLength*: USHORT
    Buffer*:        LPWSTR

  LSA_OBJECT_ATTRIBUTES* {.pure.} = object
    Length*:                   ULONG
    RootDirectory*:            HANDLE
    ObjectName*:               ptr LSA_UNICODE_STRING
    Attributes*:               ULONG
    SecurityDescriptor*:       PVOID
    SecurityQualityOfService*: PVOID

  POLICY_INFORMATION_CLASS* = DWORD
  LSA_HANDLE*               = PVOID
  PLSA_HANDLE*              = ptr LSA_HANDLE

  POLICY_AUDIT_EVENTS_INFO* {.pure.} = object
    AuditingMode*:            BOOL
    EventAuditingOptions*:    ptr DWORD
    MaximumAuditEventCount*:  ULONG

  POLICY_PRIMARY_DOMAIN_INFO* {.pure.} = object
    Name*: LSA_UNICODE_STRING
    Sid*:  PSID

  POLICY_DNS_DOMAIN_INFO* {.pure.} = object
    Name*:          LSA_UNICODE_STRING
    DnsDomainName*: LSA_UNICODE_STRING
    DnsForestName*: LSA_UNICODE_STRING
    DomainGuid*:    array[16, BYTE]
    Sid*:           PSID

  POLICY_ACCOUNT_DOMAIN_INFO* {.pure.} = object
    DomainName*: LSA_UNICODE_STRING
    DomainSid*:  PSID

  POLICY_LSA_SERVER_ROLE_INFO* {.pure.} = object
    LsaServerRole*: DWORD

  TRUSTED_DOMAIN_INFORMATION_EX* {.pure.} = object
    Name*:            LSA_UNICODE_STRING
    FlatName*:        LSA_UNICODE_STRING
    Sid*:             PSID
    TrustDirection*:  ULONG
    TrustType*:       ULONG
    TrustAttributes*: ULONG


# ============================================================
# РАЗДЕЛ: Структуры — EventLog
# ============================================================
type
  EVENTLOGRECORD* {.pure.} = object
    Length*:              DWORD
    Reserved*:            DWORD
    RecordNumber*:        DWORD
    TimeGenerated*:       DWORD
    TimeWritten*:         DWORD
    EventID*:             DWORD
    EventType*:           WORD
    NumStrings*:          WORD
    EventCategory*:       WORD
    ReservedFlags*:       WORD
    ClosingRecordNumber*: DWORD
    StringOffset*:        DWORD
    UserSidLength*:       DWORD
    UserSidOffset*:       DWORD
    DataLength*:          DWORD
    DataOffset*:          DWORD

  EVENTLOG_FULL_INFORMATION* {.pure.} = object
    dwFull*: DWORD


# ============================================================
# РАЗДЕЛ: Структуры — DPAPI
# ============================================================
type
  DATA_BLOB* {.pure.} = object
    cbData*: DWORD
    pbData*: LPBYTE

  CRYPTPROTECT_PROMPTSTRUCT* {.pure.} = object
    cbSize*:        DWORD
    dwPromptFlags*: DWORD
    hwndApp*:       HWND
    szPrompt*:      LPCWSTR


# ============================================================
# РАЗДЕЛ: Структуры — CryptoAPI (базовые BLOB)
# ============================================================
type
  CRYPT_INTEGER_BLOB* {.pure.} = object
    cbData*: DWORD
    pbData*: LPBYTE

  CRYPT_BIT_BLOB* {.pure.} = object
    cbData*:      DWORD
    pbData*:      LPBYTE
    cUnusedBits*: DWORD

  CRYPT_ALGORITHM_IDENTIFIER* {.pure.} = object
    pszObjId*:   LPSTR
    Parameters*: CRYPT_INTEGER_BLOB

  SECURITY_QUALITY_OF_SERVICE* {.pure.} = object
    Length*:              DWORD
    ImpersonationLevel*:  DWORD   ## SECURITY_IMPERSONATION_LEVEL
    ContextTrackingMode*: BYTE    ## SECURITY_CONTEXT_TRACKING_MODE
    EffectiveOnly*:       BOOL


# ============================================================
# РАЗДЕЛ: Константы — реестр (корневые разделы)
# Добавить в секцию "Константы — реестр"
# ============================================================
const
  # [dup] HKEY_CLASSES_ROOT*        = cast[HKEY](0x80000000'u)
  # [dup] HKEY_CURRENT_USER*        = cast[HKEY](0x80000001'u)
  # [dup] HKEY_LOCAL_MACHINE*       = cast[HKEY](0x80000002'u)
  # [dup] HKEY_USERS*               = cast[HKEY](0x80000003'u)
  # [dup] HKEY_PERFORMANCE_DATA*    = cast[HKEY](0x80000004'u)
  HKEY_PERFORMANCE_TEXT*    = cast[HKEY](0x80000050'u)
  HKEY_PERFORMANCE_NLSTEXT* = cast[HKEY](0x80000060'u)
  # [dup] HKEY_CURRENT_CONFIG*      = cast[HKEY](0x80000005'u)
  # [dup] HKEY_DYN_DATA*            = cast[HKEY](0x80000006'u)
  HKEY_CURRENT_USER_LOCAL_SETTINGS* = cast[HKEY](0x80000007'u)


# ============================================================
# РАЗДЕЛ: Константы — реестр: типы значений
# ============================================================
const
  # [dup] REG_NONE*                       = 0.DWORD
  # [dup] REG_SZ*                         = 1.DWORD
  # [dup] REG_EXPAND_SZ*                  = 2.DWORD
  # [dup] REG_BINARY*                     = 3.DWORD
  # [dup] REG_DWORD*                      = 4.DWORD
  # [dup] REG_DWORD_LITTLE_ENDIAN*        = 4.DWORD
  # [dup] REG_DWORD_BIG_ENDIAN*           = 5.DWORD
  # [dup] REG_LINK*                       = 6.DWORD
  # [dup] REG_MULTI_SZ*                   = 7.DWORD
  # [dup] REG_RESOURCE_LIST*              = 8.DWORD
  REG_FULL_RESOURCE_DESCRIPTOR*   = 9.DWORD
  REG_RESOURCE_REQUIREMENTS_LIST* = 10.DWORD
  # [dup] REG_QWORD*                      = 11.DWORD
  REG_QWORD_LITTLE_ENDIAN*        = 11.DWORD


# ============================================================
# РАЗДЕЛ: Константы — реестр: права доступа (REGSAM)
# ============================================================
const
  # [dup] KEY_QUERY_VALUE*        = 0x0001.REGSAM
  # [dup] KEY_SET_VALUE*          = 0x0002.REGSAM
  # [dup] KEY_CREATE_SUB_KEY*     = 0x0004.REGSAM
  # [dup] KEY_ENUMERATE_SUB_KEYS* = 0x0008.REGSAM
  # [dup] KEY_NOTIFY*             = 0x0010.REGSAM
  # [dup] KEY_CREATE_LINK*        = 0x0020.REGSAM
  # [dup] KEY_WOW64_32KEY*        = 0x0200.REGSAM
  # [dup] KEY_WOW64_64KEY*        = 0x0100.REGSAM
  KEY_WOW64_RES*          = 0x0300.REGSAM
  # [dup] KEY_READ*               = 0x20019.REGSAM
  # [dup] KEY_WRITE*              = 0x20006.REGSAM
  KEY_EXECUTE*            = KEY_READ
  # [dup] KEY_ALL_ACCESS*         = 0xF003F.REGSAM

  # [dup] REG_OPTION_NON_VOLATILE*   = 0x00000000.DWORD
  # [dup] REG_OPTION_VOLATILE*       = 0x00000001.DWORD
  # [dup] REG_OPTION_CREATE_LINK*    = 0x00000002.DWORD
  # [dup] REG_OPTION_BACKUP_RESTORE* = 0x00000004.DWORD
  REG_OPTION_OPEN_LINK*      = 0x00000008.DWORD

  # [dup] REG_CREATED_NEW_KEY*     = 0x00000001.DWORD
  # [dup] REG_OPENED_EXISTING_KEY* = 0x00000002.DWORD

  REG_NOTIFY_CHANGE_NAME*       = 0x00000001.DWORD
  REG_NOTIFY_CHANGE_ATTRIBUTES* = 0x00000002.DWORD
  REG_NOTIFY_CHANGE_LAST_SET*   = 0x00000004.DWORD
  REG_NOTIFY_CHANGE_SECURITY*   = 0x00000008.DWORD
  REG_NOTIFY_THREAD_AGNOSTIC*   = 0x10000000.DWORD

  ## Флаги RegGetValueW (dwFlags = RRF_xxx)
  RRF_RT_REG_NONE*        = 0x00000001.DWORD
  RRF_RT_REG_SZ*          = 0x00000002.DWORD
  RRF_RT_REG_EXPAND_SZ*   = 0x00000004.DWORD
  RRF_RT_REG_BINARY*      = 0x00000008.DWORD
  RRF_RT_REG_DWORD*       = 0x00000010.DWORD
  RRF_RT_REG_MULTI_SZ*    = 0x00000020.DWORD
  RRF_RT_REG_QWORD*       = 0x00000040.DWORD
  RRF_RT_DWORD*           = RRF_RT_REG_BINARY or RRF_RT_REG_DWORD
  RRF_RT_QWORD*           = RRF_RT_REG_BINARY or RRF_RT_REG_QWORD
  RRF_RT_ANY*             = 0x0000FFFF.DWORD
  RRF_SUBKEY_WOW6464KEY*  = 0x00010000.DWORD
  RRF_SUBKEY_WOW6432KEY*  = 0x00020000.DWORD
  RRF_NOEXPAND*           = 0x10000000.DWORD
  RRF_ZEROONFAILURE*      = 0x20000000.DWORD


# ============================================================
# РАЗДЕЛ: Константы — Security Descriptor Control
# ============================================================
const
  SE_OWNER_DEFAULTED*       = 0x0001.WORD
  SE_GROUP_DEFAULTED*       = 0x0002.WORD
  SE_DACL_PRESENT*          = 0x0004.WORD
  SE_DACL_DEFAULTED*        = 0x0008.WORD
  SE_SACL_PRESENT*          = 0x0010.WORD
  SE_SACL_DEFAULTED*        = 0x0020.WORD
  SE_DACL_AUTO_INHERIT_REQ* = 0x0100.WORD
  SE_SACL_AUTO_INHERIT_REQ* = 0x0200.WORD
  SE_DACL_AUTO_INHERITED*   = 0x0400.WORD
  SE_SACL_AUTO_INHERITED*   = 0x0800.WORD
  SE_DACL_PROTECTED*        = 0x1000.WORD
  SE_SACL_PROTECTED*        = 0x2000.WORD
  SE_RM_CONTROL_VALID*      = 0x4000.WORD
  SE_SELF_RELATIVE*         = 0x8000.WORD

  SECURITY_DESCRIPTOR_REVISION*  = 1.DWORD
  ACL_REVISION*                  = 2.DWORD
  ACL_REVISION_DS*               = 4.DWORD
  ACL_REVISION2*                 = 2.DWORD
  ACL_REVISION3*                 = 3.DWORD
  ACL_REVISION4*                 = 4.DWORD
  MIN_ACL_REVISION*              = 2.DWORD
  MAX_ACL_REVISION*              = 4.DWORD


# ============================================================
# РАЗДЕЛ: Константы — Security Information
# ============================================================
const
  OWNER_SECURITY_INFORMATION*            = 0x00000001.DWORD
  GROUP_SECURITY_INFORMATION*            = 0x00000002.DWORD
  DACL_SECURITY_INFORMATION*             = 0x00000004.DWORD
  SACL_SECURITY_INFORMATION*             = 0x00000008.DWORD
  LABEL_SECURITY_INFORMATION*            = 0x00000010.DWORD
  ATTRIBUTE_SECURITY_INFORMATION*        = 0x00000020.DWORD
  SCOPE_SECURITY_INFORMATION*            = 0x00000040.DWORD
  PROCESS_TRUST_LABEL_SECURITY_INFORMATION* = 0x00000080.DWORD
  ACCESS_FILTER_SECURITY_INFORMATION*    = 0x00000100.DWORD
  BACKUP_SECURITY_INFORMATION*           = 0x00010000.DWORD
  PROTECTED_DACL_SECURITY_INFORMATION*   = 0x80000000.DWORD
  PROTECTED_SACL_SECURITY_INFORMATION*   = 0x40000000.DWORD
  UNPROTECTED_DACL_SECURITY_INFORMATION* = 0x20000000.DWORD
  UNPROTECTED_SACL_SECURITY_INFORMATION* = 0x10000000.DWORD


# ============================================================
# РАЗДЕЛ: Константы — TOKEN
# ============================================================
const
  # TOKEN_TYPE
  TokenPrimary*       = 1.TOKEN_TYPE_T
  TokenImpersonation* = 2.TOKEN_TYPE_T

  # Уровни олицетворения
  SecurityAnonymous*      = 0.DWORD
  SecurityIdentification* = 1.DWORD
  SecurityImpersonation*  = 2.DWORD
  SecurityDelegation*     = 3.DWORD

  # TOKEN_ELEVATION_TYPE
  TokenElevationTypeDefault* = 1.TOKEN_ELEVATION_TYPE_T
  TokenElevationTypeFull*    = 2.TOKEN_ELEVATION_TYPE_T
  TokenElevationTypeLimited* = 3.TOKEN_ELEVATION_TYPE_T

  # TOKEN_INFORMATION_CLASS значения
  #[ TokenUserClass*                   = 1.TOKEN_INFORMATION_CLASS
  TokenGroupsInfo*                  = 2.TOKEN_INFORMATION_CLASS
  TokenPrivilegesInfo*              = 3.TOKEN_INFORMATION_CLASS
  TokenOwnerInfo*                   = 4.TOKEN_INFORMATION_CLASS
  TokenPrimaryGroupInfo*            = 5.TOKEN_INFORMATION_CLASS
  TokenDefaultDaclClass*            = 6.TOKEN_INFORMATION_CLASS
  TokenSourceClass*                 = 7.TOKEN_INFORMATION_CLASS
  TokenTypeInfo*                    = 8.TOKEN_INFORMATION_CLASS
  TokenImpersonationLevel*          = 9.TOKEN_INFORMATION_CLASS
  TokenStatisticsClass*             = 10.TOKEN_INFORMATION_CLASS
  TokenRestrictedSids*              = 11.TOKEN_INFORMATION_CLASS
  TokenSessionId*                   = 12.TOKEN_INFORMATION_CLASS
  TokenGroupsAndPrivileges*         = 13.TOKEN_INFORMATION_CLASS
  TokenSandBoxInert*                = 15.TOKEN_INFORMATION_CLASS
  TokenAuditPolicy*                 = 16.TOKEN_INFORMATION_CLASS
  TokenOrigin*                      = 17.TOKEN_INFORMATION_CLASS
  TokenElevationTypeClass*          = 18.TOKEN_INFORMATION_CLASS
  TokenLinkedTokenClass*            = 19.TOKEN_INFORMATION_CLASS
  TokenElevationClass*              = 20.TOKEN_INFORMATION_CLASS
  TokenHasRestrictions*             = 21.TOKEN_INFORMATION_CLASS
  TokenAccessInformation*           = 22.TOKEN_INFORMATION_CLASS
  TokenVirtualizationAllowed*       = 23.TOKEN_INFORMATION_CLASS
  TokenVirtualizationEnabled*       = 24.TOKEN_INFORMATION_CLASS
  TokenIntegrityLevel*              = 25.TOKEN_INFORMATION_CLASS
  TokenUIAccess*                    = 26.TOKEN_INFORMATION_CLASS
  TokenMandatoryPolicyClass*        = 27.TOKEN_INFORMATION_CLASS
  TokenLogonSid*                    = 28.TOKEN_INFORMATION_CLASS
  TokenIsAppContainer*              = 29.TOKEN_INFORMATION_CLASS
  TokenCapabilities*                = 30.TOKEN_INFORMATION_CLASS
  TokenAppContainerSid*             = 31.TOKEN_INFORMATION_CLASS
  TokenAppContainerNumber*          = 32.TOKEN_INFORMATION_CLASS ]#

  # Права доступа к токену
  TOKEN_ASSIGN_PRIMARY*    = 0x0001.DWORD
  TOKEN_DUPLICATE*         = 0x0002.DWORD
  TOKEN_IMPERSONATE*       = 0x0004.DWORD
  TOKEN_QUERY*             = 0x0008.DWORD
  TOKEN_QUERY_SOURCE*      = 0x0010.DWORD
  TOKEN_ADJUST_PRIVILEGES* = 0x0020.DWORD
  TOKEN_ADJUST_GROUPS*     = 0x0040.DWORD
  TOKEN_ADJUST_DEFAULT*    = 0x0080.DWORD
  TOKEN_ADJUST_SESSIONID*  = 0x0100.DWORD
  TOKEN_ALL_ACCESS*        = 0x000F01FF.DWORD
  TOKEN_READ*              = 0x00020008.DWORD
  TOKEN_WRITE*             = 0x000200E0.DWORD
  TOKEN_EXECUTE*           = 0x00020000.DWORD

  # TOKEN Привилегии — атрибуты
  SE_PRIVILEGE_ENABLED_BY_DEFAULT* = 0x00000001.DWORD
  SE_PRIVILEGE_ENABLED*            = 0x00000002.DWORD
  SE_PRIVILEGE_REMOVED*            = 0x00000004.DWORD
  SE_PRIVILEGE_USED_FOR_ACCESS*    = 0x80000000.DWORD

  # TOKEN_MANDATORY_POLICY значения
  TOKEN_MANDATORY_POLICY_OFF*             = 0x0.DWORD
  TOKEN_MANDATORY_POLICY_NO_WRITE_UP*     = 0x1.DWORD
  TOKEN_MANDATORY_POLICY_NEW_PROCESS_MIN* = 0x2.DWORD
  TOKEN_MANDATORY_POLICY_VALID_MASK*      = 0x3.DWORD

  # PRIVILEGE_SET.Control
  PRIVILEGE_SET_ALL_NECESSARY* = 1.DWORD

  # CreateRestrictedToken Flags
  DISABLE_MAX_PRIVILEGE*   = 0x1.DWORD
  SANDBOX_INERT*           = 0x2.DWORD
  LUA_TOKEN*               = 0x4.DWORD
  WRITE_RESTRICTED*        = 0x8.DWORD


# ============================================================
# РАЗДЕЛ: Константы — Integrity Levels
# ============================================================
const
  SECURITY_MANDATORY_UNTRUSTED_RID*         = 0x00000000.DWORD
  SECURITY_MANDATORY_LOW_RID*               = 0x00001000.DWORD
  SECURITY_MANDATORY_MEDIUM_RID*            = 0x00002000.DWORD
  SECURITY_MANDATORY_MEDIUM_PLUS_RID*       = 0x00002100.DWORD
  SECURITY_MANDATORY_HIGH_RID*              = 0x00003000.DWORD
  SECURITY_MANDATORY_SYSTEM_RID*            = 0x00004000.DWORD
  SECURITY_MANDATORY_PROTECTED_PROCESS_RID* = 0x00005000.DWORD
  SYSTEM_MANDATORY_LABEL_NO_WRITE_UP*       = 0x1.DWORD
  SYSTEM_MANDATORY_LABEL_NO_READ_UP*        = 0x2.DWORD
  SYSTEM_MANDATORY_LABEL_NO_EXECUTE_UP*     = 0x4.DWORD


# ============================================================
# РАЗДЕЛ: Константы — SID Well-Known (WellKnownSidType)
# ============================================================
const
  WinNullSid*                         = 0.DWORD
  WinWorldSid*                        = 1.DWORD
  WinLocalSid*                        = 2.DWORD
  WinCreatorOwnerSid*                 = 3.DWORD
  WinCreatorGroupSid*                 = 4.DWORD
  WinCreatorOwnerServerSid*           = 5.DWORD
  WinCreatorGroupServerSid*           = 6.DWORD
  WinNtAuthoritySid*                  = 7.DWORD
  WinDialupSid*                       = 8.DWORD
  WinNetworkSid*                      = 9.DWORD
  WinBatchSid*                        = 10.DWORD
  WinInteractiveSid*                  = 11.DWORD
  WinServiceSid*                      = 12.DWORD
  WinAnonymousSid*                    = 13.DWORD
  WinProxySid*                        = 14.DWORD
  WinEnterpriseControllersSid*        = 15.DWORD
  WinSelfSid*                         = 16.DWORD
  WinAuthenticatedUserSid*            = 17.DWORD
  WinRestrictedCodeSid*               = 18.DWORD
  WinTerminalServerSid*               = 19.DWORD
  WinLocalSystemSid*                  = 22.DWORD
  WinLocalServiceSid*                 = 23.DWORD
  WinNetworkServiceSid*               = 24.DWORD
  WinBuiltinDomainSid*                = 25.DWORD
  WinBuiltinAdministratorsSid*        = 26.DWORD
  WinBuiltinUsersSid*                 = 27.DWORD
  WinBuiltinGuestsSid*                = 28.DWORD
  WinBuiltinPowerUsersSid*            = 29.DWORD
  WinBuiltinAccountOperatorsSid*      = 30.DWORD
  WinBuiltinSystemOperatorsSid*       = 31.DWORD
  WinBuiltinPrintOperatorsSid*        = 32.DWORD
  WinBuiltinBackupOperatorsSid*       = 33.DWORD
  WinBuiltinReplicatorSid*            = 34.DWORD
  WinBuiltinRemoteDesktopUsersSid*    = 40.DWORD
  WinBuiltinNetworkConfigurationOperatorsSid* = 41.DWORD
  WinLowLabelSid*                     = 65.DWORD
  WinMediumLabelSid*                  = 66.DWORD
  WinHighLabelSid*                    = 67.DWORD
  WinSystemLabelSid*                  = 68.DWORD
  WinWriteRestrictedCodeSid*          = 69.DWORD
  WinCreatorOwnerRightsSid*           = 70.DWORD
  WinCacheablePrincipalsGroupSid*     = 71.DWORD
  WinNonCacheablePrincipalsGroupSid*  = 72.DWORD
  WinEnterpriseReadonlyControllersSid* = 73.DWORD
  WinAccountReadonlyControllersSid*   = 74.DWORD
  WinBuiltinEventLogReadersGroup*     = 75.DWORD
  WinNewEnterpriseReadonlyControllersSid* = 76.DWORD
  WinBuiltinCertSvcDComAccessGroup*   = 77.DWORD
  WinMediumPlusLabelSid*              = 78.DWORD
  WinLocalLogonSid*                   = 79.DWORD
  WinConsoleLogonSid*                 = 80.DWORD
  WinThisOrganizationCertificateSid*  = 81.DWORD
  WinApplicationPackageAuthoritySid*  = 83.DWORD
  WinBuiltinAnyPackageSid*            = 84.DWORD
  WinCapabilityInternetClientSid*     = 85.DWORD
  WinCapabilityInternetClientServerSid* = 86.DWORD
  WinCapabilityPrivateNetworkClientServerSid* = 87.DWORD


# ============================================================
# РАЗДЕЛ: Константы — SID Authority RID
# ============================================================
const
  SECURITY_NULL_RID*                = 0.DWORD
  SECURITY_WORLD_RID*               = 0.DWORD
  SECURITY_LOCAL_RID*               = 0.DWORD
  SECURITY_CREATOR_OWNER_RID*       = 0.DWORD
  SECURITY_CREATOR_GROUP_RID*       = 1.DWORD
  SECURITY_DIALUP_RID*              = 1.DWORD
  SECURITY_NETWORK_RID*             = 2.DWORD
  SECURITY_BATCH_RID*               = 3.DWORD
  SECURITY_INTERACTIVE_RID*         = 4.DWORD
  SECURITY_SERVICE_RID*             = 6.DWORD
  SECURITY_ANONYMOUS_LOGON_RID*     = 7.DWORD
  SECURITY_AUTHENTICATED_USER_RID*  = 11.DWORD
  SECURITY_RESTRICTED_CODE_RID*     = 12.DWORD
  SECURITY_LOCAL_SYSTEM_RID*        = 18.DWORD
  SECURITY_LOCAL_SERVICE_RID*       = 19.DWORD
  SECURITY_NETWORK_SERVICE_RID*     = 20.DWORD
  SECURITY_BUILTIN_DOMAIN_RID*      = 32.DWORD
  DOMAIN_ALIAS_RID_ADMINS*          = 544.DWORD
  DOMAIN_ALIAS_RID_USERS*           = 545.DWORD
  DOMAIN_ALIAS_RID_GUESTS*          = 546.DWORD
  DOMAIN_ALIAS_RID_POWER_USERS*     = 547.DWORD
  DOMAIN_ALIAS_RID_BACKUP_OPS*      = 551.DWORD


# ============================================================
# РАЗДЕЛ: Константы — ACE типы и флаги
# ============================================================
const
  ACCESS_ALLOWED_ACE_TYPE*          = 0x0.BYTE
  ACCESS_DENIED_ACE_TYPE*           = 0x1.BYTE
  SYSTEM_AUDIT_ACE_TYPE*            = 0x2.BYTE
  ACCESS_ALLOWED_OBJECT_ACE_TYPE*   = 0x5.BYTE
  ACCESS_DENIED_OBJECT_ACE_TYPE*    = 0x6.BYTE
  SYSTEM_AUDIT_OBJECT_ACE_TYPE*     = 0x7.BYTE
  SYSTEM_MANDATORY_LABEL_ACE_TYPE*  = 0x11.BYTE
  SYSTEM_RESOURCE_ATTRIBUTE_ACE_TYPE* = 0x12.BYTE
  ACCESS_ALLOWED_CALLBACK_ACE_TYPE* = 0x9.BYTE
  ACCESS_DENIED_CALLBACK_ACE_TYPE*  = 0xA.BYTE

  OBJECT_INHERIT_ACE*           = 0x01.BYTE
  CONTAINER_INHERIT_ACE*        = 0x02.BYTE
  NO_PROPAGATE_INHERIT_ACE*     = 0x04.BYTE
  INHERIT_ONLY_ACE*             = 0x08.BYTE
  INHERITED_ACE*                = 0x10.BYTE
  SUCCESSFUL_ACCESS_ACE_FLAG*   = 0x40.BYTE
  FAILED_ACCESS_ACE_FLAG*       = 0x80.BYTE

  # AclInformationClass
  AclRevisionInformationClass* = 1.DWORD
  AclSizeInformationClass*     = 2.DWORD


# ============================================================
# РАЗДЕЛ: Константы — Службы Windows (SCM)
# ============================================================
const
  # dwServiceType
  SERVICE_KERNEL_DRIVER*       = 0x00000001.DWORD
  SERVICE_FILE_SYSTEM_DRIVER*  = 0x00000002.DWORD
  SERVICE_WIN32_OWN_PROCESS*   = 0x00000010.DWORD
  SERVICE_WIN32_SHARE_PROCESS* = 0x00000020.DWORD
  SERVICE_WIN32*               = SERVICE_WIN32_OWN_PROCESS or SERVICE_WIN32_SHARE_PROCESS
  SERVICE_USER_SERVICE*        = 0x00000040.DWORD
  SERVICE_INTERACTIVE_PROCESS* = 0x00000100.DWORD

  # dwStartType
  SERVICE_BOOT_START*   = 0x00000000.DWORD
  SERVICE_SYSTEM_START* = 0x00000001.DWORD
  SERVICE_AUTO_START*   = 0x00000002.DWORD
  SERVICE_DEMAND_START* = 0x00000003.DWORD
  SERVICE_DISABLED*     = 0x00000004.DWORD

  # dwErrorControl
  SERVICE_ERROR_IGNORE*   = 0x00000000.DWORD
  SERVICE_ERROR_NORMAL*   = 0x00000001.DWORD
  SERVICE_ERROR_SEVERE*   = 0x00000002.DWORD
  SERVICE_ERROR_CRITICAL* = 0x00000003.DWORD

  # dwCurrentState
  SERVICE_STOPPED*          = 0x00000001.DWORD
  SERVICE_START_PENDING*    = 0x00000002.DWORD
  SERVICE_STOP_PENDING*     = 0x00000003.DWORD
  SERVICE_RUNNING*          = 0x00000004.DWORD
  SERVICE_CONTINUE_PENDING* = 0x00000005.DWORD
  SERVICE_PAUSE_PENDING*    = 0x00000006.DWORD
  SERVICE_PAUSED*           = 0x00000007.DWORD

  # dwControlsAccepted
  SERVICE_ACCEPT_STOP*           = 0x00000001.DWORD
  SERVICE_ACCEPT_PAUSE_CONTINUE* = 0x00000002.DWORD
  SERVICE_ACCEPT_SHUTDOWN*       = 0x00000004.DWORD
  SERVICE_ACCEPT_PRESHUTDOWN*    = 0x00000100.DWORD
  SERVICE_ACCEPT_TRIGGEREVENT*   = 0x00000400.DWORD

  # Управляющие коды
  SERVICE_CONTROL_STOP*        = 0x00000001.DWORD
  SERVICE_CONTROL_PAUSE*       = 0x00000002.DWORD
  SERVICE_CONTROL_CONTINUE*    = 0x00000003.DWORD
  SERVICE_CONTROL_INTERROGATE* = 0x00000004.DWORD
  SERVICE_CONTROL_SHUTDOWN*    = 0x00000005.DWORD
  SERVICE_CONTROL_PRESHUTDOWN* = 0x0000000F.DWORD

  # SC_MANAGER права
  SC_MANAGER_CONNECT*           = 0x0001.DWORD
  SC_MANAGER_CREATE_SERVICE*    = 0x0002.DWORD
  SC_MANAGER_ENUMERATE_SERVICE* = 0x0004.DWORD
  SC_MANAGER_ALL_ACCESS*        = 0xF003F.DWORD

  # SERVICE права
  SERVICE_QUERY_CONFIG*          = 0x0001.DWORD
  SERVICE_CHANGE_CONFIG*         = 0x0002.DWORD
  SERVICE_QUERY_STATUS*          = 0x0004.DWORD
  SERVICE_ENUMERATE_DEPENDENTS*  = 0x0008.DWORD
  SERVICE_START*                 = 0x0010.DWORD
  SERVICE_STOP*                  = 0x0020.DWORD
  SERVICE_PAUSE_CONTINUE*        = 0x0040.DWORD
  SERVICE_INTERROGATE*           = 0x0080.DWORD
  SERVICE_ALL_ACCESS*            = 0xF01FF.DWORD

  # EnumServicesStatus dwServiceState
  SERVICE_ACTIVE*    = 0x00000001.DWORD
  SERVICE_INACTIVE*  = 0x00000002.DWORD
  SERVICE_STATE_ALL* = SERVICE_ACTIVE or SERVICE_INACTIVE

  # ChangeServiceConfig2 dwInfoLevel
  SERVICE_CONFIG_DESCRIPTION*              = 1.DWORD
  SERVICE_CONFIG_FAILURE_ACTIONS*          = 2.DWORD
  SERVICE_CONFIG_DELAYED_AUTO_START_INFO*  = 3.DWORD
  SERVICE_CONFIG_FAILURE_ACTIONS_FLAG*     = 4.DWORD
  SERVICE_CONFIG_SERVICE_SID_INFO*         = 5.DWORD
  SERVICE_CONFIG_REQUIRED_PRIVILEGES_INFO* = 6.DWORD
  SERVICE_CONFIG_PRESHUTDOWN_INFO*         = 7.DWORD
  SERVICE_CONFIG_TRIGGER_INFO*             = 8.DWORD
  SERVICE_CONFIG_LAUNCH_PROTECTED*         = 12.DWORD

  # SC_ACTION_TYPE
  SC_ACTION_NONE*        = 0.DWORD
  SC_ACTION_RESTART*     = 1.DWORD
  SC_ACTION_REBOOT*      = 2.DWORD
  SC_ACTION_RUN_COMMAND* = 3.DWORD

  SERVICE_NO_CHANGE* = 0xFFFFFFFF.DWORD

  # QueryServiceStatusEx InfoLevel
  SC_STATUS_PROCESS_INFO* = 0.DWORD

  # EnumServicesStatusEx InfoLevel
  SC_ENUM_PROCESS_INFO* = 0.DWORD


# ============================================================
# РАЗДЕЛ: Константы — EventLog
# ============================================================
const
  EVENTLOG_SUCCESS*          = 0x0000.WORD
  EVENTLOG_ERROR_TYPE*       = 0x0001.WORD
  EVENTLOG_WARNING_TYPE*     = 0x0002.WORD
  EVENTLOG_INFORMATION_TYPE* = 0x0004.WORD
  EVENTLOG_AUDIT_SUCCESS*    = 0x0008.WORD
  EVENTLOG_AUDIT_FAILURE*    = 0x0010.WORD

  EVENTLOG_SEQUENTIAL_READ*  = 0x00000001.DWORD
  EVENTLOG_SEEK_READ*        = 0x00000002.DWORD
  EVENTLOG_FORWARDS_READ*    = 0x00000004.DWORD
  EVENTLOG_BACKWARDS_READ*   = 0x00000008.DWORD
  EVENTLOG_FULL_INFO*        = 0.DWORD


# ============================================================
# РАЗДЕЛ: Константы — DPAPI
# ============================================================
const
  CRYPTPROTECT_UI_FORBIDDEN*          = 0x1.DWORD
  CRYPTPROTECT_LOCAL_MACHINE*         = 0x4.DWORD
  CRYPTPROTECT_CRED_SYNC*             = 0x8.DWORD
  CRYPTPROTECT_AUDIT*                 = 0x10.DWORD
  CRYPTPROTECT_NO_RECOVERY*           = 0x20.DWORD
  CRYPTPROTECT_VERIFY_PROTECTION*     = 0x40.DWORD
  CRYPTPROTECT_CRED_REGENERATE*       = 0x80.DWORD
  CRYPTPROTECT_PROMPT_ON_UNPROTECT*   = 0x1.DWORD
  CRYPTPROTECT_PROMPT_ON_PROTECT*     = 0x2.DWORD
  CRYPTPROTECT_PROMPT_STRONG*         = 0x8.DWORD
  CRYPTPROTECT_PROMPT_REQUIRE_STRONG* = 0x10.DWORD
  CRYPTPROTECT_MEMORY_SAME_PROCESS*   = 0x00.DWORD
  CRYPTPROTECT_MEMORY_CROSS_PROCESS*  = 0x01.DWORD
  CRYPTPROTECT_MEMORY_SAME_LOGON*     = 0x02.DWORD
  CRYPTPROTECT_MEMORY_BLOCK_SIZE*     = 16.DWORD


# ============================================================
# РАЗДЕЛ: Константы — CryptoAPI (провайдеры, алгоритмы)
# ============================================================
const
  # Типы провайдеров
  PROV_RSA_FULL*    = 1.DWORD
  PROV_RSA_SIG*     = 2.DWORD
  PROV_DSS*         = 3.DWORD
  PROV_RSA_SCHANNEL* = 12.DWORD
  PROV_DSS_DH*      = 13.DWORD
  PROV_DH_SCHANNEL* = 18.DWORD
  PROV_RSA_AES*     = 24.DWORD

  # Флаги CryptAcquireContext
  CRYPT_VERIFYCONTEXT*   = 0xF0000000.DWORD
  CRYPT_NEWKEYSET*       = 0x00000008.DWORD
  CRYPT_DELETEKEYSET*    = 0x00000010.DWORD
  CRYPT_MACHINE_KEYSET*  = 0x00000020.DWORD
  CRYPT_SILENT*          = 0x00000040.DWORD
  CRYPT_USER_KEYSET*     = 0x00001000.DWORD

  # Хэш-алгоритмы
  CALG_MD5*        = 0x00008003.DWORD
  CALG_SHA1*       = 0x00008004.DWORD
  CALG_SHA_256*    = 0x0000800C.DWORD
  CALG_SHA_384*    = 0x0000800D.DWORD
  CALG_SHA_512*    = 0x0000800E.DWORD
  CALG_HMAC*       = 0x00008009.DWORD
  CALG_MD2*        = 0x00008001.DWORD
  CALG_MD4*        = 0x00008002.DWORD

  # Симметричное шифрование
  CALG_DES*        = 0x00006601.DWORD
  CALG_3DES*       = 0x00006603.DWORD
  CALG_RC2*        = 0x00006602.DWORD
  CALG_RC4*        = 0x00006801.DWORD
  CALG_AES_128*    = 0x0000660E.DWORD
  CALG_AES_192*    = 0x0000660F.DWORD
  CALG_AES_256*    = 0x00006610.DWORD
  CALG_AES*        = 0x00006611.DWORD

  # Асимметричное шифрование
  CALG_RSA_SIGN*   = 0x00002400.DWORD
  CALG_RSA_KEYX*   = 0x0000A400.DWORD
  CALG_DSS_SIGN*   = 0x00002200.DWORD
  CALG_ECDH*       = 0x0000AA05.DWORD
  CALG_ECDSA*      = 0x00002203.DWORD

  # HP параметры хэша
  HP_ALGID*      = 0x0001.DWORD
  HP_HASHVAL*    = 0x0002.DWORD
  HP_HASHSIZE*   = 0x0004.DWORD
  HP_HMAC_INFO*  = 0x0005.DWORD

  # KP параметры ключа
  KP_IV*             = 1.DWORD
  KP_SALT*           = 2.DWORD
  KP_PADDING*        = 3.DWORD
  KP_MODE*           = 4.DWORD
  KP_MODE_BITS*      = 5.DWORD
  KP_PERMISSIONS*    = 6.DWORD
  KP_ALGID*          = 7.DWORD
  KP_BLOCKLEN*       = 8.DWORD
  KP_KEYLEN*         = 9.DWORD
  KP_EFFECTIVE_KEYLEN* = 19.DWORD

  # Режимы шифрования
  CRYPT_MODE_CBC*    = 1.DWORD
  CRYPT_MODE_ECB*    = 2.DWORD
  CRYPT_MODE_OFB*    = 3.DWORD
  CRYPT_MODE_CFB*    = 4.DWORD
  CRYPT_MODE_CTS*    = 5.DWORD

  # Флаги ключей
  CRYPT_EXPORTABLE*  = 0x00000001.DWORD
  CRYPT_OAEP*        = 0x00000040.DWORD

  # Типы BLOB для экспорта/импорта ключей
  SIMPLEBLOB*        = 0x1.DWORD
  PUBLICKEYBLOB*     = 0x6.DWORD
  PRIVATEKEYBLOB*    = 0x7.DWORD
  PLAINTEXTKEYBLOB*  = 0x8.DWORD
  OPAQUEKEYBLOB*     = 0x9.DWORD

  # dwKeySpec
  AT_KEYEXCHANGE*    = 1.DWORD
  AT_SIGNATURE*      = 2.DWORD


# ============================================================
# РАЗДЕЛ: Константы — Вход в систему (LogonUser)
# ============================================================
const
  LOGON32_LOGON_INTERACTIVE*       = 2.DWORD
  LOGON32_LOGON_NETWORK*           = 3.DWORD
  LOGON32_LOGON_BATCH*             = 4.DWORD
  LOGON32_LOGON_SERVICE*           = 5.DWORD
  LOGON32_LOGON_UNLOCK*            = 7.DWORD
  LOGON32_LOGON_NETWORK_CLEARTEXT* = 8.DWORD
  LOGON32_LOGON_NEW_CREDENTIALS*   = 9.DWORD

  LOGON32_PROVIDER_DEFAULT*        = 0.DWORD
  LOGON32_PROVIDER_WINNT50*        = 3.DWORD
  LOGON32_PROVIDER_VIRTUAL*        = 4.DWORD

  LOGON_WITH_PROFILE*              = 0x00000001.DWORD
  LOGON_NETCREDENTIALS_ONLY*       = 0x00000002.DWORD


# ============================================================
# РАЗДЕЛ: Константы — LSA Policy
# ============================================================
const
  POLICY_VIEW_LOCAL_INFORMATION*   = 0x00000001.DWORD
  POLICY_VIEW_AUDIT_INFORMATION*   = 0x00000002.DWORD
  POLICY_GET_PRIVATE_INFORMATION*  = 0x00000004.DWORD
  POLICY_TRUST_ADMIN*              = 0x00000008.DWORD
  POLICY_CREATE_ACCOUNT*           = 0x00000010.DWORD
  POLICY_CREATE_SECRET*            = 0x00000020.DWORD
  POLICY_CREATE_PRIVILEGE*         = 0x00000040.DWORD
  POLICY_SET_DEFAULT_QUOTA_LIMITS* = 0x00000080.DWORD
  POLICY_SET_AUDIT_REQUIREMENTS*   = 0x00000100.DWORD
  POLICY_AUDIT_LOG_ADMIN*          = 0x00000200.DWORD
  POLICY_SERVER_ADMIN*             = 0x00000400.DWORD
  POLICY_LOOKUP_NAMES*             = 0x00000800.DWORD
  POLICY_NOTIFICATION*             = 0x00001000.DWORD
  POLICY_ALL_ACCESS*               = 0x00F0FFF.DWORD
  POLICY_READ*                     = 0x00020006.DWORD
  POLICY_WRITE*                    = 0x000207F8.DWORD
  POLICY_EXECUTE*                  = 0x00020801.DWORD

  # POLICY_INFORMATION_CLASS значения
  PolicyAuditLogInformation*           = 1.POLICY_INFORMATION_CLASS
  PolicyAuditEventsInformation*        = 2.POLICY_INFORMATION_CLASS
  PolicyPrimaryDomainInformation*      = 3.POLICY_INFORMATION_CLASS
  PolicyPdAccountInformation*          = 4.POLICY_INFORMATION_CLASS
  PolicyAccountDomainInformation*      = 5.POLICY_INFORMATION_CLASS
  PolicyLsaServerRoleInformation*      = 6.POLICY_INFORMATION_CLASS
  PolicyReplicaSourceInformation*      = 7.POLICY_INFORMATION_CLASS
  PolicyDefaultQuotaInformation*       = 8.POLICY_INFORMATION_CLASS
  PolicyModificationInformation*       = 9.POLICY_INFORMATION_CLASS
  PolicyAuditFullSetInformation*       = 10.POLICY_INFORMATION_CLASS
  PolicyAuditFullQueryInformation*     = 11.POLICY_INFORMATION_CLASS
  PolicyDnsDomainInformation*          = 12.POLICY_INFORMATION_CLASS
  PolicyDnsDomainInformationInt*       = 13.POLICY_INFORMATION_CLASS
  PolicyLocalAccountDomainInformation* = 14.POLICY_INFORMATION_CLASS
  PolicyMachineAccountInformation*     = 15.POLICY_INFORMATION_CLASS


# ============================================================
# РАЗДЕЛ: Константы — SE_OBJECT_TYPE
# ============================================================
const
  SE_UNKNOWN_OBJECT_TYPE*     = 0.DWORD
  SE_FILE_OBJECT*             = 1.DWORD
  SE_SERVICE*                 = 2.DWORD
  SE_PRINTER*                 = 3.DWORD
  SE_REGISTRY_KEY*            = 4.DWORD
  SE_LMSHARE*                 = 5.DWORD
  SE_KERNEL_OBJECT*           = 6.DWORD
  SE_WINDOW_OBJECT*           = 7.DWORD
  SE_DS_OBJECT*               = 8.DWORD
  SE_DS_OBJECT_ALL*           = 9.DWORD
  SE_PROVIDER_DEFINED_OBJECT* = 10.DWORD
  SE_WMIGUID_OBJECT*          = 11.DWORD
  SE_REGISTRY_WOW64_32KEY*    = 12.DWORD
  SE_REGISTRY_WOW64_64KEY*    = 13.DWORD


# ============================================================
# РАЗДЕЛ: Константы — TRUSTEE
# ============================================================
const
  TRUSTEE_IS_SID*              = 0.TRUSTEE_FORM
  TRUSTEE_IS_NAME*             = 1.TRUSTEE_FORM
  TRUSTEE_BAD_FORM*            = 2.TRUSTEE_FORM
  TRUSTEE_IS_OBJECTS_AND_SID*  = 3.TRUSTEE_FORM
  TRUSTEE_IS_OBJECTS_AND_NAME* = 4.TRUSTEE_FORM

  TRUSTEE_IS_UNKNOWN*          = 0.TRUSTEE_TYPE
  TRUSTEE_IS_USER*             = 1.TRUSTEE_TYPE
  TRUSTEE_IS_GROUP*            = 2.TRUSTEE_TYPE
  TRUSTEE_IS_DOMAIN*           = 3.TRUSTEE_TYPE
  TRUSTEE_IS_ALIAS*            = 4.TRUSTEE_TYPE
  TRUSTEE_IS_WELL_KNOWN_GROUP* = 5.TRUSTEE_TYPE
  TRUSTEE_IS_DELETED*          = 6.TRUSTEE_TYPE
  TRUSTEE_IS_INVALID*          = 7.TRUSTEE_TYPE
  TRUSTEE_IS_COMPUTER*         = 8.TRUSTEE_TYPE

  NOT_USED_ACCESS*   = 0.ACCESS_MODE
  GRANT_ACCESS*      = 1.ACCESS_MODE
  SET_ACCESS*        = 2.ACCESS_MODE
  DENY_ACCESS*       = 3.ACCESS_MODE
  REVOKE_ACCESS*     = 4.ACCESS_MODE
  SET_AUDIT_SUCCESS* = 5.ACCESS_MODE
  SET_AUDIT_FAILURE* = 6.ACCESS_MODE

  NO_INHERITANCE*                     = 0x0.DWORD
  SUB_OBJECTS_ONLY_INHERIT*           = 0x1.DWORD
  SUB_CONTAINERS_ONLY_INHERIT*        = 0x2.DWORD
  SUB_CONTAINERS_AND_OBJECTS_INHERIT* = 0x3.DWORD
  INHERIT_NO_PROPAGATE*               = 0x4.DWORD
  INHERIT_ONLY*                       = 0x8.DWORD
  INHERITED_ACCESS_ENTRY*             = 0x10.DWORD


# ============================================================
# РАЗДЕЛ: Константы — Credential Manager (CRED_TYPE_xxx)
# ============================================================
const
  CRED_TYPE_GENERIC*                = 1.DWORD
  CRED_TYPE_DOMAIN_PASSWORD*        = 2.DWORD
  CRED_TYPE_DOMAIN_CERTIFICATE*     = 3.DWORD
  CRED_TYPE_DOMAIN_VISIBLE_PASSWORD* = 4.DWORD
  CRED_TYPE_GENERIC_CERTIFICATE*    = 5.DWORD
  CRED_TYPE_DOMAIN_EXTENDED*        = 6.DWORD
  CRED_TYPE_MAXIMUM*                = 7.DWORD

  CRED_PERSIST_NONE*           = 0.DWORD
  CRED_PERSIST_SESSION*        = 1.DWORD
  CRED_PERSIST_LOCAL_MACHINE*  = 2.DWORD
  CRED_PERSIST_ENTERPRISE*     = 3.DWORD

  CRED_FLAGS_PROMPT_NOW*       = 0x2.DWORD
  CRED_FLAGS_USERNAME_TARGET*  = 0x4.DWORD

  CRED_PROTECTION_UNPROTECTED*            = 0.DWORD
  CRED_PROTECTION_USER_PROTECTION*        = 1.DWORD
  CRED_PROTECTION_TA_PROTECTION*          = 2.DWORD
  CRED_PROTECTION_SYSTEM_PROTECTION*      = 3.DWORD







# =============================================================================
#  winTypes_NT_addendum.nim
# =============================================================================

# -----------------------------------------------------------------------------
#  Базовые NT-типы
# -----------------------------------------------------------------------------
type
  # [dup] NTSTATUS*    = int32
  ACCESS_MASK* = DWORD
  KPRIORITY*   = LONG
  KAFFINITY*   = ULONG_PTR
  KWAIT_REASON* = int32
  KPROCESSOR_MODE* = uint8
  NOTIFICATION_MASK* = ULONG

# -----------------------------------------------------------------------------
#  UNICODE_STRING / ANSI_STRING / OEM_STRING
# -----------------------------------------------------------------------------
type
  UNICODE_STRING* {.pure.} = object
    Length*:        USHORT        ## Длина в байтах (без нуль-терминатора)
    MaximumLength*: USHORT        ## Вместимость буфера в байтах
    Buffer*:        LPWSTR        ## Указатель на символы UTF-16LE

  PUNICODE_STRING* = ptr UNICODE_STRING

  LIST_ENTRY* {.pure.} = object   ## Двусвязный список NT
    Flink*: ptr LIST_ENTRY
    Blink*: ptr LIST_ENTRY

  PLIST_ENTRY* = ptr LIST_ENTRY

  ANSI_STRING* {.pure.} = object
    Length*:        USHORT
    MaximumLength*: USHORT
    Buffer*:        LPSTR

  PANSI_STRING* = ptr ANSI_STRING

  OEM_STRING* = ANSI_STRING
  POEM_STRING* = ptr OEM_STRING

  RTL_UNICODE_STRING_BUFFER* {.pure.} = object
    String*:      UNICODE_STRING
    ByteBuffer*:  array[264, BYTE]

# -----------------------------------------------------------------------------
#  OBJECT_ATTRIBUTES
# -----------------------------------------------------------------------------
const
  OBJ_INHERIT*            = 0x00000002'u32
  OBJ_PERMANENT*          = 0x00000010'u32
  OBJ_EXCLUSIVE*          = 0x00000020'u32
  OBJ_CASE_INSENSITIVE*   = 0x00000040'u32
  OBJ_OPENIF*             = 0x00000080'u32
  OBJ_OPENLINK*           = 0x00000100'u32
  OBJ_KERNEL_HANDLE*      = 0x00000200'u32
  OBJ_FORCE_ACCESS_CHECK* = 0x00000400'u32
  OBJ_IGNORE_IMPERSONATED_DEVICEMAP* = 0x00000800'u32
  OBJ_DONT_REPARSE*       = 0x00001000'u32
  OBJ_VALID_ATTRIBUTES*   = 0x00001FF2'u32

type
  OBJECT_ATTRIBUTES* {.pure.} = object
    Length*:                   ULONG
    RootDirectory*:            HANDLE
    ObjectName*:               PUNICODE_STRING
    Attributes*:               ULONG
    SecurityDescriptor*:       pointer   ## PSECURITY_DESCRIPTOR
    SecurityQualityOfService*: pointer   ## PSECURITY_QUALITY_OF_SERVICE

  POBJECT_ATTRIBUTES* = ptr OBJECT_ATTRIBUTES

template InitializeObjectAttributes*(p: ptr OBJECT_ATTRIBUTES,
                                      n: PUNICODE_STRING,
                                      a: ULONG,
                                      r: HANDLE,
                                      s: pointer) =
  ## Инициализирует структуру OBJECT_ATTRIBUTES (аналог макроса из WDK).
  p.Length                   = ULONG(sizeof(OBJECT_ATTRIBUTES))
  p.RootDirectory            = r
  p.Attributes               = a
  p.ObjectName               = n
  p.SecurityDescriptor       = s
  p.SecurityQualityOfService = nil

# -----------------------------------------------------------------------------
#  CLIENT_ID
# -----------------------------------------------------------------------------
type
  CLIENT_ID* {.pure.} = object
    UniqueProcess*: HANDLE
    UniqueThread*:  HANDLE

  PCLIENT_ID* = ptr CLIENT_ID

# -----------------------------------------------------------------------------
#  IO_STATUS_BLOCK
# -----------------------------------------------------------------------------
type
  IO_STATUS_BLOCK_Union* {.union.} = object
    Status*:   NTSTATUS
    Pointer*:  pointer

  IO_STATUS_BLOCK* {.pure.} = object
    u*:           IO_STATUS_BLOCK_Union
    Information*: ULONG_PTR

  PIO_STATUS_BLOCK* = ptr IO_STATUS_BLOCK



  # # -----------------------------------------------------------------------------
  # #  SECTION_INHERIT
  # # -----------------------------------------------------------------------------
type
  SECTION_INHERIT* = enum
    ViewShare   = 1
    ViewUnmap   = 2

# -----------------------------------------------------------------------------
#  MEMORY_INFORMATION_CLASS
# -----------------------------------------------------------------------------
type
  MEMORY_INFORMATION_CLASS* = enum
    MemBasicInformation            = 0  ## MEMORY_BASIC_INFORMATION
    MemWorkingSetInformation       = 1
    MemMappedFilenameInformation   = 2
    MemRegionInformation           = 3
    MemWorkingSetExInformation     = 4
    MemSharedCommitInformation     = 5
    MemImageInformation            = 6
    MemRegionInformationEx         = 7
    MemPrivilegedBasicInformation  = 8
    MemEnclaveImageInformation     = 9
    MemBasicInformationCapped      = 10
    MemPhysicalContiguityInformation = 11

# -----------------------------------------------------------------------------
#  SECTION_INFORMATION_CLASS
# -----------------------------------------------------------------------------
type
  SECTION_INFORMATION_CLASS* = enum
    SectionBasicInformation   = 0
    SectionImageInformation   = 1
    SectionRelocationInformation = 2
    SectionOriginalBaseInformation = 3
    SectionInternalImageInformation = 4

# -----------------------------------------------------------------------------
#  FILE_INFORMATION_CLASS
# -----------------------------------------------------------------------------
type
  FILE_INFORMATION_CLASS* = enum
    FileDirectoryInformation                 = 1
    FileFullDirectoryInformation             = 2
    FileBothDirectoryInformation             = 3
    FileBasicInformation                     = 4
    FileStandardInformation                  = 5
    FileInternalInformation                  = 6
    FileEaInformation                        = 7
    FileAccessInformation                    = 8
    FileNameInformation                      = 9
    FileRenameInformation                    = 10
    FileLinkInformation                      = 11
    FileNamesInformation                     = 12
    FileDispositionInformation               = 13
    FilePositionInformation                  = 14
    FileFullEaInformation                    = 15
    FileModeInformation                      = 16
    FileAlignmentInformation                 = 17
    FileAllInformation                       = 18
    FileAllocationInformation                = 19
    FileEndOfFileInformation                 = 20
    FileAlternateNameInformation             = 21
    FileStreamInformation                    = 22
    FilePipeInformation                      = 23
    FilePipeLocalInformation                 = 24
    FilePipeRemoteInformation                = 25
    FileMailslotQueryInformation             = 26
    FileMailslotSetInformation               = 27
    FileCompressionInformation               = 28
    FileObjectIdInformation                  = 29
    FileCompletionInformation                = 30
    FileMoveClusterInformation               = 31
    FileQuotaInformation                     = 32
    FileReparsePointInformation              = 33
    FileNetworkOpenInformation               = 34
    FileAttributeTagInformation              = 35
    FileTrackingInformation                  = 36
    FileIdBothDirectoryInformation           = 37
    FileIdFullDirectoryInformation           = 38
    FileValidDataLengthInformation           = 39
    FileShortNameInformation                 = 40
    FileIoCompletionNotificationInformation  = 41
    FileIoStatusBlockRangeInformation        = 42
    FileIoPriorityHintInformation            = 43
    FileSfioReserveInformation               = 44
    FileSfioVolumeInformation                = 45
    FileHardLinkInformation                  = 46
    FileProcessIdsUsingFileInformation       = 47
    FileNormalizedNameInformation            = 48
    FileNetworkPhysicalNameInformation       = 49
    FileIdGlobalTxDirectoryInformation       = 50
    FileIsRemoteDeviceInformation            = 51
    FileUnusedInformation                    = 52
    FileNumaNodeInformation                  = 53
    FileStandardLinkInformation              = 54
    FileRemoteProtocolInformation            = 55
    FileRenameInformationBypassAccessCheck   = 56
    FileLinkInformationBypassAccessCheck     = 57
    FileVolumeNameInformation                = 58
    FileIdInformation                        = 59
    FileIdExtdDirectoryInformation           = 60
    FileReplaceCompletionInformation         = 61
    FileHardLinkFullIdInformation            = 62
    FileIdExtdBothDirectoryInformation       = 63
    FileDispositionInformationEx             = 64
    FileRenameInformationEx                  = 65
    FileRenameInformationExBypassAccessCheck = 66
    FileDesiredStorageClassInformation       = 67
    FileStatInformation                      = 68
    FileMemoryPartitionInformation           = 69
    FileStatLxInformation                    = 70
    FileCaseSensitiveInformation             = 71
    FileLinkInformationEx                    = 72
    FileLinkInformationExBypassAccessCheck   = 73
    FileStorageReserveIdInformation          = 74
    FileCaseSensitiveInformationForceAccessCheck = 75
    FileKnownFolderInformation               = 76
    FileMaximumInformation                   = 77

# -----------------------------------------------------------------------------
#  FS_INFORMATION_CLASS
# -----------------------------------------------------------------------------
type
  FS_INFORMATION_CLASS* = enum
    FileFsVolumeInformation       = 1
    FileFsLabelInformation        = 2
    FileFsSizeInformation         = 3
    FileFsDeviceInformation       = 4
    FileFsAttributeInformation    = 5
    FileFsControlInformation      = 6
    FileFsFullSizeInformation     = 7
    FileFsObjectIdInformation     = 8
    FileFsDriverPathInformation   = 9
    FileFsVolumeFlagsInformation  = 10
    FileFsSectorSizeInformation   = 11
    FileFsDataCopyInformation     = 12
    FileFsMetadataSizeInformation = 13
    FileFsFullSizeInformationEx   = 14
    FileFsMaximumInformation      = 15

# -----------------------------------------------------------------------------
#  KEY_INFORMATION_CLASS / KEY_VALUE_INFORMATION_CLASS
# -----------------------------------------------------------------------------
type
  KEY_INFORMATION_CLASS* = enum
    KeyBasicInfo           = 0
    KeyNodeInformation            = 1
    KeyFullInformation            = 2
    KeyNameInformation            = 3
    KeyCachedInformation          = 4
    KeyFlagsInformation           = 5
    KeyVirtualizationInformation  = 6
    KeyHandleTagsInformation      = 7
    KeyTrustInformation           = 8
    KeyLayerInformation           = 9
    MaxKeyInfoClass               = 10

  KEY_VALUE_INFORMATION_CLASS* = enum
    KeyValueBasicInfo          = 0
    KeyValueFullInfo           = 1
    KeyValuePartialInfo        = 2
    KeyValueFullInformationAlign64    = 3
    KeyValuePartialInformationAlign64 = 4
    KeyValueLayerInformation          = 5
    MaxKeyValueInfoClass              = 6

# -----------------------------------------------------------------------------
#  OBJECT_INFORMATION_CLASS
# -----------------------------------------------------------------------------
type
  OBJECT_INFORMATION_CLASS* = enum
    ObjectBasicInformation    = 0
    ObjectNameInformation     = 1
    ObjectTypeInformation     = 2
    ObjectTypesInformation    = 3
    ObjectHandleFlagInformation = 4
    ObjectSessionInformation  = 5
    ObjectSessionObjectInformation = 6
    MaxObjectInfoClass        = 7

# -----------------------------------------------------------------------------
#  EVENT_TYPE / TIMER_TYPE
# -----------------------------------------------------------------------------
type
  EVENT_TYPE* = enum
    NotificationEvent   = 0
    SynchronizationEvent = 1

  TIMER_TYPE* = enum
    NotificationTimer   = 0
    SynchronizationTimer = 1

# -----------------------------------------------------------------------------
#  EVENT_INFORMATION_CLASS / MUTANT_INFORMATION_CLASS / SEMAPHORE_INFORMATION_CLASS
#  TIMER_INFORMATION_CLASS / IO_COMPLETION_INFORMATION_CLASS
# -----------------------------------------------------------------------------
type
  EVENT_INFORMATION_CLASS* = enum
    EventBasicInformation = 0

  MUTANT_INFORMATION_CLASS* = enum
    MutantBasicInformation    = 0
    MutantOwnerInformation    = 1

  SEMAPHORE_INFORMATION_CLASS* = enum
    SemaphoreBasicInformation = 0

  TIMER_INFORMATION_CLASS* = enum
    TimerBasicInformation = 0

  IO_COMPLETION_INFORMATION_CLASS* = enum
    IoCompletionBasicInformation = 0

# -----------------------------------------------------------------------------
#  WAIT_TYPE
# -----------------------------------------------------------------------------
type
  WAIT_TYPE* = enum
    WaitAll       = 0
    WaitAny       = 1
    WaitNotification = 2

# -----------------------------------------------------------------------------
#  SHUTDOWN_ACTION
# -----------------------------------------------------------------------------
type
  SHUTDOWN_ACTION* = enum
    ShutdownNoReboot  = 0
    ShutdownReboot    = 1
    ShutdownPowerOff  = 2

# -----------------------------------------------------------------------------
#  POWER_ACTION / SYSTEM_POWER_STATE / POWER_INFORMATION_LEVEL
# -----------------------------------------------------------------------------
type
  POWER_ACTION* = enum
    PowerActionNone            = 0
    PowerActionReserved        = 1
    PowerActionSleep           = 2
    PowerActionHibernate       = 3
    PowerActionShutdown        = 4
    PowerActionShutdownReset   = 5
    PowerActionShutdownOff     = 6
    PowerActionWarmEject       = 7
    PowerActionDisplayOff      = 8

  SYSTEM_POWER_STATE* = enum
    PowerSystemUnspecified = 0
    PowerSystemWorking     = 1
    PowerSystemSleeping1   = 2
    PowerSystemSleeping2   = 3
    PowerSystemSleeping3   = 4
    PowerSystemHibernate   = 5
    PowerSystemShutdown    = 6
    PowerSystemMaximum     = 7

  POWER_INFORMATION_LEVEL* = enum
    SystemPowerPolicyAc                   = 0
    SystemPowerPolicyDc                   = 1
    VerifySystemPolicyAc                  = 2
    VerifySystemPolicyDc                  = 3
    SystemPowerCapabilities               = 4
    SystemBatteryState                    = 5
    SystemPowerStateHandler               = 6
    ProcessorStateHandler                 = 7
    SystemPowerPolicyCurrent              = 8
    AdministratorPowerPolicy              = 9
    SystemReserveHiberFile                = 10
    ProcessorInformation                  = 11
    SystemPowerInformation                = 12
    ProcessorStateHandler2                = 13
    LastWakeTime                          = 14
    LastSleepTime                         = 15
    SystemExecutionState                  = 16
    SystemPowerStateNotifyHandler         = 17
    ProcessorPowerPolicyAc                = 18
    ProcessorPowerPolicyDc                = 19
    VerifyProcessorPowerPolicyAc          = 20
    VerifyProcessorPowerPolicyDc          = 21
    ProcessorPowerPolicyCurrent           = 22
    SystemPowerStateLogging               = 23
    SystemPowerLoggingEntry               = 24
    SetPowerSettingValue                  = 25
    NotifyUserPowerSetting                = 26
    PowerInformationLevelUnused0          = 27
    SystemMonitorHiberBootPowerOff        = 28
    SystemVideoState                      = 29
    TraceApplicationPowerMessage          = 30
    TraceApplicationPowerMessageEnd       = 31
    ProcessorPerfStates                   = 32
    ProcessorIdleStates                   = 33
    ProcessorCap                          = 34
    SystemWakeSource                      = 35
    SystemHiberFileInformation            = 36
    TraceServicePowerMessage              = 37
    ProcessorLoad                         = 38
    PowerShutdownNotification             = 39
    MonitorCapabilities                   = 40
    SessionPowerInit                      = 41
    SessionDisplayState                   = 42
    PowerRequestCreate                    = 43
    PowerRequestAction                    = 44
    GetPowerRequestList                   = 45
    ProcessorInformationEx                = 46
    NotifyUserModeLegacyPowerEvent        = 47
    GroupPark                             = 48
    ProcessorIdleDomains                  = 49
    WakeTimerList                         = 50
    SystemHiberFileSize                   = 51
    ProcessorIdleStatesHv                 = 52
    ProcessorPerfStatesHv                 = 53
    ProcessorPerfCapHv                    = 54
    ProcessorSetIdle                      = 55
    LogicalProcessorIdling                = 56
    UserPresence                          = 57
    PowerSettingNotificationName          = 58
    GetPowerSettingValue                  = 59
    IdleResiliency                        = 60
    SessionRITState                       = 61
    SessionConnectNotification            = 62
    SessionPowerCleanup                   = 63
    SessionLockState                      = 64
    SystemHiberbootState                  = 65
    PlatformInformation                   = 66
    PdcInvocation                         = 67
    MonitorInvocation                     = 68
    FirmwareTableInformationRegistered    = 69
    SetShutdownSelectedTime               = 70
    SuspendResumeInvocation               = 71
    PlmPowerRequestCreate                 = 72
    ScreenOff                             = 73
    CsDeviceNotification                  = 74
    PlatformRole                          = 75
    LastResumePerformance                 = 76
    DisplayBurst                          = 77
    ExitLatencySamplingPercentage         = 78
    RegisterSpmPowerSettings              = 79
    PlatformIdleStates                    = 80
    ProcessorIdleVeto                     = 81
    PlatformIdleVeto                      = 82
    SystemBatteryStatePrecise             = 83
    ThermalEvent                          = 84
    PowerRequestActionInternal            = 85
    BatteryDeviceState                    = 86
    PowerInformationInternal              = 87
    ThermalStandby                        = 88
    SystemHiberFileType                   = 89
    PhysicalPowerButtonPress              = 90
    QueryPotentialDripsConstraint         = 91
    EnergyTrackerCreate                   = 92
    EnergyTrackerQuery                    = 93
    UpdateBlackBoxRecorder                = 94
    SessionAllowExternalDmaDevices        = 95
    PowerInformationLevelMaximum          = 96

# -----------------------------------------------------------------------------
#  TRANSACTION_INFORMATION_CLASS
# -----------------------------------------------------------------------------
type
  TRANSACTION_INFORMATION_CLASS* = enum
    TransactionBasicInformation         = 0
    TransactionPropertiesInformation    = 1
    TransactionEnlistmentInformation    = 2
    TransactionSuperiorEnlistmentInformation = 3
    TransactionBindInformation          = 4
    TransactionDTCPrivateInformation    = 5

# -----------------------------------------------------------------------------
#  VIRTUAL_MEMORY_INFORMATION_CLASS
# -----------------------------------------------------------------------------
type
  VIRTUAL_MEMORY_INFORMATION_CLASS* = enum
    VmPrefetchInformation       = 0
    VmPagePriorityInformation   = 1
    VmCfgCallTargetInformation  = 2
    VmPageDirtyStateInformation = 3
    VmImageHotPatchInformation  = 4
    VmPhysicalContiguityInformation = 5
    VmVirtualLoggingInformation = 6
    VmAddressSpaceRandomization = 7
    MaxVmInfoClass              = 8

# -----------------------------------------------------------------------------
#  SYSDBG_COMMAND (для NtSystemDebugControl)
# -----------------------------------------------------------------------------
type
  SYSDBG_COMMAND* = enum
    SysDbgQueryModuleInformation  = 0
    SysDbgQueryTraceInformation   = 1
    SysDbgSetTracepoint           = 2
    SysDbgSetSpecialCall          = 3
    SysDbgClearSpecialCalls       = 4
    SysDbgQuerySpecialCalls       = 5
    SysDbgBreakPoint              = 6
    SysDbgQueryVersion            = 7
    SysDbgReadVirtual             = 8
    SysDbgWriteVirtual            = 9
    SysDbgReadPhysical            = 10
    SysDbgWritePhysical           = 11
    SysDbgReadControlSpace        = 12
    SysDbgWriteControlSpace       = 13
    SysDbgReadIoSpace             = 14
    SysDbgWriteIoSpace            = 15
    SysDbgReadMsr                 = 16
    SysDbgWriteMsr                = 17
    SysDbgReadBusData             = 18
    SysDbgWriteBusData            = 19
    SysDbgCheckLowMemory          = 20
    SysDbgEnableKernelDebugger    = 21
    SysDbgDisableKernelDebugger   = 22
    SysDbgGetAutoKdEnable         = 23
    SysDbgSetAutoKdEnable         = 24
    SysDbgGetPrintBufferSize      = 25
    SysDbgSetPrintBufferSize      = 26
    SysDbgGetKdUmExceptionEnable  = 27
    SysDbgSetKdUmExceptionEnable  = 28
    SysDbgGetTriageDump           = 29
    SysDbgGetKdBlockEnable        = 30
    SysDbgSetKdBlockEnable        = 31
    SysDbgRegisterForUmBreakInfo  = 32
    SysDbgGetUmBreakPid           = 33
    SysDbgClearUmBreakPid         = 34
    SysDbgGetUmAttachPid          = 35
    SysDbgClearUmAttachPid        = 36
    SysDbgGetLiveKernelDump       = 37

# -----------------------------------------------------------------------------
#  ALPC — порты
# -----------------------------------------------------------------------------
type
  ALPC_PORT_INFORMATION_CLASS* = enum
    AlpcBasicInformation              = 0
    AlpcPortInformation               = 1
    AlpcAssociateCompletionPortInformation = 2
    AlpcConnectedSIDInformation       = 3
    AlpcServerInformation             = 4
    AlpcMessageZoneInformation        = 5
    AlpcRegisterCompletionListInformation = 6
    AlpcUnregisterCompletionListInformation = 7
    AlpcAdjustCompletionListConcurrencyCountInformation = 8
    AlpcRegisterCallbackInformation   = 9
    AlpcCompletionListRundownInformation = 10
    AlpcWaitForPortReferences         = 11

  ALPC_PORT_ATTRIBUTES* {.pure.} = object
    Flags*:                ULONG
    SecurityQos*:          SECURITY_QUALITY_OF_SERVICE
    MaxMessageLength*:     SIZE_T
    MemoryBandwidth*:      SIZE_T
    MaxPoolUsage*:         SIZE_T
    MaxSectionSize*:       SIZE_T
    MaxViewSize*:          SIZE_T
    MaxTotalSectionSize*:  SIZE_T
    DupObjectTypes*:       ULONG
    when defined(cpu64):
      Reserved*: ULONG

  # LPC (Legacy Ports) — объявлены выше ALPC_MESSAGE, который на них ссылается
  PORT_MESSAGE_UNION1* {.union.} = object
    DataLength*:    SHORT
    ShortData*:     SHORT

  PORT_MESSAGE_UNION2* {.union.} = object
    s2*: PORT_MESSAGE_UNION1
    ZeroInit*: ULONG

  PORT_MESSAGE* {.pure.} = object
    u1*:          PORT_MESSAGE_UNION2
    u2*:          PORT_MESSAGE_UNION2
    ClientId*:    CLIENT_ID
    MessageId*:   ULONG
    ClientViewSize*: ULONG_PTR

  ALPC_MESSAGE* {.pure.} = object
    PortHeader*: PORT_MESSAGE
    Data*:       array[1, BYTE]

  ALPC_MESSAGE_ATTRIBUTES* {.pure.} = object
    AllocatedAttributes*: ULONG
    ValidAttributes*:     ULONG

  PORT_VIEW* {.pure.} = object
    Length*:         ULONG
    SectionHandle*:  HANDLE
    SectionOffset*:  ULONG
    ViewSize*:       SIZE_T
    ViewBase*:       pointer
    ViewRemoteBase*: pointer

  REMOTE_PORT_VIEW* {.pure.} = object
    Length*:    ULONG
    ViewSize*:  SIZE_T
    ViewBase*:  pointer

# -----------------------------------------------------------------------------
#  RTL — разное
# -----------------------------------------------------------------------------
type
  TIME_FIELDS* {.pure.} = object
    Year*:         SHORT
    Month*:        SHORT   ## 1-12
    Day*:          SHORT   ## 1-31
    Hour*:         SHORT   ## 0-23
    Minute*:       SHORT   ## 0-59
    Second*:       SHORT   ## 0-59
    Milliseconds*: SHORT   ## 0-999
    Weekday*:      SHORT   ## 0=Sunday

  RTL_BITMAP* {.pure.} = object
    SizeOfBitMap*: ULONG
    Buffer*:       ptr ULONG

  RTL_HEAP_PARAMETERS* {.pure.} = object
    Length*:                   ULONG
    SegmentReserve*:           SIZE_T
    SegmentCommit*:            SIZE_T
    DeCommitFreeBlockThreshold*: SIZE_T
    DeCommitTotalFreeThreshold*: SIZE_T
    MaximumAllocationSize*:    SIZE_T
    VirtualMemoryThreshold*:   SIZE_T
    InitialCommit*:            SIZE_T
    InitialReserve*:           SIZE_T
    CommitRoutine*:            pointer
    Reserved*:                 array[2, SIZE_T]

  RTL_OSVERSIONINFOW* {.pure.} = object
    dwOSVersionInfoSize*: ULONG
    dwMajorVersion*:      ULONG
    dwMinorVersion*:      ULONG
    dwBuildNumber*:       ULONG
    dwPlatformId*:        ULONG
    szCSDVersion*:        array[128, WCHAR]

  RTL_OSVERSIONINFOEXW* {.pure.} = object
    dwOSVersionInfoSize*: ULONG
    dwMajorVersion*:      ULONG
    dwMinorVersion*:      ULONG
    dwBuildNumber*:       ULONG
    dwPlatformId*:        ULONG
    szCSDVersion*:        array[128, WCHAR]
    wServicePackMajor*:   USHORT
    wServicePackMinor*:   USHORT
    wSuiteMask*:          USHORT
    wProductType*:        UCHAR
    wReserved*:           UCHAR

# -----------------------------------------------------------------------------
#  INITIAL_TEB (для NtCreateThread)
# -----------------------------------------------------------------------------
type
  INITIAL_TEB_OLD_TEB* {.pure.} = object
    OldStackBase*:  pointer
    OldStackLimit*: pointer

  INITIAL_TEB* {.pure.} = object
    OldInitialTeb*:       INITIAL_TEB_OLD_TEB
    StackBase*:           pointer
    StackLimit*:          pointer
    StackAllocationBase*: pointer

# -----------------------------------------------------------------------------
#  UNWIND_HISTORY_TABLE (для RtlUnwindEx)
# -----------------------------------------------------------------------------
const UNWIND_HISTORY_TABLE_SIZE* = 12

type
  UNWIND_HISTORY_TABLE_ENTRY* {.pure.} = object
    ImageBase*:       ULONG_PTR
    FunctionEntry*:   pointer

  UNWIND_HISTORY_TABLE* {.pure.} = object
    Count*:      ULONG
    LocalHint*:  UCHAR
    GlobalHint*: UCHAR
    Search*:     UCHAR
    Once*:       UCHAR
    LowAddress*: ULONG_PTR
    HighAddress*: ULONG_PTR
    Entry*:      array[UNWIND_HISTORY_TABLE_SIZE, UNWIND_HISTORY_TABLE_ENTRY]

# -----------------------------------------------------------------------------
#  T2_SET_PARAMETERS (для NtSetTimer2, Windows 10+)
# -----------------------------------------------------------------------------
type
  T2_SET_PARAMETERS* {.pure.} = object
    Version*:        ULONG
    Reserved*:       ULONG
    NoWakeTolerance*: LONGLONG

# -----------------------------------------------------------------------------
#  MEMORY_RANGE_ENTRY (для NtSetInformationVirtualMemory)
# -----------------------------------------------------------------------------
type
  MEMORY_RANGE_ENTRY* {.pure.} = object
    VirtualAddress*: pointer
    NumberOfBytes*:  SIZE_T

# -----------------------------------------------------------------------------
#  FILE_IO_COMPLETION_INFORMATION (для NtRemoveIoCompletionEx)
# -----------------------------------------------------------------------------
type
  FILE_IO_COMPLETION_INFORMATION* {.pure.} = object
    KeyContext*:    pointer
    ApcContext*:    pointer
    IoStatusBlock*: IO_STATUS_BLOCK

# -----------------------------------------------------------------------------
#  DBGUI_WAIT_STATE_CHANGE (для NtWaitForDebugEvent)
# -----------------------------------------------------------------------------
type
  DBGKM_EXCEPTION* {.pure.} = object
    ExceptionRecord*: EXCEPTION_RECORD
    FirstChance*:     ULONG

  DBGKM_CREATE_THREAD* {.pure.} = object
    SubSystemKey*: ULONG
    StartAddress*: pointer

  DBGKM_CREATE_PROCESS* {.pure.} = object
    SubSystemKey*:     ULONG
    FileHandle*:       HANDLE
    BaseOfImage*:      pointer
    DebugInfoFileOffset*: ULONG
    DebugInfoSize*:    ULONG
    InitialThread*:    DBGKM_CREATE_THREAD

  DBGKM_EXIT_THREAD* {.pure.} = object
    ExitStatus*: NTSTATUS

  DBGKM_EXIT_PROCESS* {.pure.} = object
    ExitStatus*: NTSTATUS

  DBGKM_LOAD_DLL* {.pure.} = object
    FileHandle*:       HANDLE
    BaseOfDll*:        pointer
    DebugInfoFileOffset*: ULONG
    DebugInfoSize*:    ULONG
    NamePointer*:      pointer

  DBGKM_UNLOAD_DLL* {.pure.} = object
    BaseAddress*: pointer

  DBGUI_WAIT_STATE_CHANGE_UNION* {.union.} = object
    Exception*:      DBGKM_EXCEPTION
    CreateThread*:   DBGKM_CREATE_THREAD
    CreateProcessInfo*: DBGKM_CREATE_PROCESS
    ExitThread*:     DBGKM_EXIT_THREAD
    ExitProcess*:    DBGKM_EXIT_PROCESS
    LoadDll*:        DBGKM_LOAD_DLL
    UnloadDll*:      DBGKM_UNLOAD_DLL

  DBGUI_WAIT_STATE_CHANGE* {.pure.} = object
    NewState*:  ULONG          ## DBG_STATE enum value
    AppClientId*: CLIENT_ID
    StateInfo*: DBGUI_WAIT_STATE_CHANGE_UNION

  RTL_BALANCED_NODE* {.pure.} = object
    Left*:     pointer
    Right*:    pointer
    ParentValue*: ULONG_PTR

# -----------------------------------------------------------------------------
#  LDR_DATA_TABLE_ENTRY (загрузчик образов)
# -----------------------------------------------------------------------------
type
  LDR_DATA_TABLE_ENTRY* {.pure.} = object
    InLoadOrderLinks*:        LIST_ENTRY
    InMemoryOrderLinks*:      LIST_ENTRY
    InInitializationOrderLinks*: LIST_ENTRY
    DllBase*:                 pointer
    EntryPoint*:              pointer
    SizeOfImage*:             ULONG
    FullDllName*:             UNICODE_STRING
    BaseDllName*:             UNICODE_STRING
    Flags*:                   ULONG
    LoadCount*:               SHORT
    TlsIndex*:                SHORT
    HashLinks*:               LIST_ENTRY
    TimeDateStamp*:           ULONG
    EntryPointActivationContext*: pointer
    Lock*:                    pointer
    DdagNode*:                pointer
    NodeModuleLink*:          LIST_ENTRY
    LoadContext*:             pointer
    ParentDllBase*:           pointer
    SwitchBackContext*:       pointer
    BaseAddressIndexNode*:    RTL_BALANCED_NODE
    MappingInfoIndexNode*:    RTL_BALANCED_NODE
    OriginalBase*:            ULONG_PTR
    LoadTime*:                LARGE_INTEGER
    BaseNameHashValue*:       ULONG
    LoadReason*:              ULONG
    ImplicitPathOptions*:     ULONG
    ReferenceCount*:          ULONG
    DependentLoadFlags*:      ULONG
    SigningLevel*:            UCHAR

# -----------------------------------------------------------------------------
#  PEB / TEB — минимальные определения для пользовательского режима
# -----------------------------------------------------------------------------
type
  PEB_LDR_DATA* {.pure.} = object
    Length*:                   ULONG
    Initialized*:              BOOL
    SsHandle*:                 pointer
    InLoadOrderModuleList*:    LIST_ENTRY
    InMemoryOrderModuleList*:  LIST_ENTRY
    InInitializationOrderModuleList*: LIST_ENTRY
    EntryInProgress*:          pointer
    ShutdownInProgress*:       BOOL
    ShutdownThreadId*:         HANDLE

  PEB* {.pure.} = object
    InheritedAddressSpace*:    BOOL
    ReadImageFileExecOptions*: BOOL
    BeingDebugged*:            BOOL
    BitField*:                 UCHAR
    Mutant*:                   HANDLE
    ImageBaseAddress*:         pointer
    Ldr*:                      ptr PEB_LDR_DATA
    ProcessParameters*:        pointer   ## RTL_USER_PROCESS_PARAMETERS*
    SubSystemData*:            pointer
    ProcessHeap*:              pointer
    FastPebLock*:              pointer
    AtlThunkSListPtr*:         pointer
    IFEOKey*:                  pointer
    CrossProcessFlags*:        ULONG
    KernelCallbackTable*:      pointer
    SystemReserved*:           ULONG
    AtlThunkSListPtr32*:       ULONG
    ApiSetMap*:                pointer
    TlsExpansionCounter*:      ULONG
    TlsBitmap*:                pointer
    TlsBitmapBits*:            array[2, ULONG]
    ReadOnlySharedMemoryBase*: pointer
    SharedData*:               pointer
    ReadOnlyStaticServerData*: ptr pointer
    AnsiCodePageData*:         pointer
    OemCodePageData*:          pointer
    UnicodeCaseTableData*:     pointer
    NumberOfProcessors*:       ULONG
    NtGlobalFlag*:             ULONG
    CriticalSectionTimeout*:   LARGE_INTEGER
    HeapSegmentReserve*:       SIZE_T
    HeapSegmentCommit*:        SIZE_T
    HeapDeCommitTotalFreeThreshold*: SIZE_T
    HeapDeCommitFreeBlockThreshold*: SIZE_T
    NumberOfHeaps*:            ULONG
    MaximumNumberOfHeaps*:     ULONG
    ProcessHeaps*:             ptr pointer
    GdiSharedHandleTable*:     pointer
    ProcessStarterHelper*:     pointer
    GdiDCAttributeList*:       ULONG
    LoaderLock*:               pointer
    OSMajorVersion*:           ULONG
    OSMinorVersion*:           ULONG
    OSBuildNumber*:            USHORT
    OSCSDVersion*:             USHORT
    OSPlatformId*:             ULONG
    ImageSubsystem*:           ULONG
    ImageSubsystemMajorVersion*: ULONG
    ImageSubsystemMinorVersion*: ULONG
    ActiveProcessAffinityMask*: KAFFINITY
    GdiHandleBuffer*:          array[60, ULONG]   ## 34 on 32-bit, 60 on 64-bit
    PostProcessInitRoutine*:   pointer
    TlsExpansionBitmap*:       pointer
    TlsExpansionBitmapBits*:   array[32, ULONG]
    SessionId*:                ULONG

  NT_TIB* {.pure.} = object
    ExceptionList*:  pointer
    StackBase*:      pointer
    StackLimit*:     pointer
    SubSystemTib*:   pointer
    FiberData*:      pointer
    ArbitraryUserPointer*: pointer
    Self*:           ptr NT_TIB

  TEB* {.pure.} = object
    NtTib*:                    NT_TIB
    EnvironmentPointer*:       pointer
    ClientId*:                 CLIENT_ID
    ActiveRpcHandle*:          pointer
    ThreadLocalStoragePointer*: pointer
    ProcessEnvironmentBlock*:  ptr PEB
    LastErrorValue*:           ULONG
    CountOfOwnedCriticalSections*: ULONG
    CsrClientThread*:          pointer
    Win32ThreadInfo*:          pointer
    User32Reserved*:           array[26, ULONG]
    UserReserved*:             array[5, ULONG]
    WOW32Reserved*:            pointer
    CurrentLocale*:            ULONG
    FpSoftwareStatusRegister*: ULONG
    ReservedForDebuggerInstrumentation*: array[16, pointer]
    SystemReserved1*:          array[38, pointer]
    ExceptionCode*:            LONG
    ActivationContextStackPointer*: pointer
    InstrumentationCallbackSp*: ULONG_PTR
    InstrumentationCallbackPreviousPc*: ULONG_PTR
    InstrumentationCallbackPreviousSp*: ULONG_PTR
    TxFsContext*:              ULONG
    InstrumentationCallbackDisabled*: BOOL
    UnalignedLoadStoreExceptions*: BOOL
    GdiTebBatch*:              array[1248, BYTE]  ## GDI_TEB_BATCH
    RealClientId*:             CLIENT_ID
    GdiCachedProcessHandle*:   HANDLE
    GdiClientPID*:             ULONG
    GdiClientTID*:             ULONG
    GdiThreadLocalInfo*:       pointer
    Win32ClientInfo*:          array[62, ULONG_PTR]
    glDispatchTable*:          array[233, pointer]
    glReserved1*:              array[29, ULONG_PTR]
    glReserved2*:              pointer
    glSectionInfo*:            pointer
    glSection*:                pointer
    glTable*:                  pointer
    glCurrentRC*:              pointer
    glContext*:                pointer
    LastStatusValue*:          NTSTATUS
    StaticUnicodeString*:      UNICODE_STRING
    StaticUnicodeBuffer*:      array[261, WCHAR]

# -----------------------------------------------------------------------------
#  WNF (Windows Notification Facility) — Windows 8+
# -----------------------------------------------------------------------------
type
  WNF_STATE_NAME* {.pure.} = object
    Data*: array[2, ULONG]

  WNF_TYPE_ID* {.pure.} = object
    TypeId*: GUID

  WNF_CHANGE_STAMP* = ULONG

  WNF_STATE_NAME_LIFETIME* = enum
    WnfWellKnownStateName   = 0
    WnfPermanentStateName   = 1
    WnfPersistentStateName  = 2
    WnfTemporaryStateName   = 3

  WNF_DATA_SCOPE* = enum
    WnfDataScopeSystem          = 0
    WnfDataScopeSession         = 1
    WnfDataScopeUser            = 2
    WnfDataScopeProcess         = 3
    WnfDataScopeMachine         = 4
    WnfDataScopePhysicalMachine = 5

# -----------------------------------------------------------------------------
#  NTSTATUS — наиболее употребительные коды
# -----------------------------------------------------------------------------
const
  # Успешные статусы
  STATUS_WAIT_63*                   = NTSTATUS(0x0000003F)
  STATUS_ABANDONED_WAIT_63*         = NTSTATUS(0x000000BF)
  STATUS_ALERTED*                   = NTSTATUS(0x00000101)
  STATUS_REPARSE*                   = NTSTATUS(0x00000104)
  STATUS_MORE_ENTRIES*              = NTSTATUS(0x00000105)
  STATUS_NOT_ALL_ASSIGNED*          = NTSTATUS(0x00000106)
  STATUS_NO_MORE_ENTRIES*           = NTSTATUS(0x8000001A)
  STATUS_NO_MORE_FILES*             = NTSTATUS(0x80000006)

  # Информационные статусы
  STATUS_OBJECT_NAME_EXISTS*        = NTSTATUS(0x40000000)
  STATUS_THREAD_WAS_SUSPENDED*      = NTSTATUS(0x40000001)

  # Ошибки
  STATUS_UNSUCCESSFUL*              = NTSTATUS(0xC0000001)
  STATUS_NOT_IMPLEMENTED*           = NTSTATUS(0xC0000002)
  STATUS_INVALID_INFO_CLASS*        = NTSTATUS(0xC0000003)
  STATUS_INFO_LENGTH_MISMATCH*      = NTSTATUS(0xC0000004)
  STATUS_PAGEFILE_QUOTA*            = NTSTATUS(0xC0000007)
  STATUS_BAD_INITIAL_STACK*         = NTSTATUS(0xC0000009)
  STATUS_BAD_INITIAL_PC*            = NTSTATUS(0xC000000A)
  STATUS_INVALID_CID*               = NTSTATUS(0xC000000B)
  STATUS_TIMER_NOT_CANCELED*        = NTSTATUS(0xC000000C)
  STATUS_INVALID_PARAMETER*         = NTSTATUS(0xC000000D)
  STATUS_NO_SUCH_DEVICE*            = NTSTATUS(0xC000000E)
  STATUS_NO_SUCH_FILE*              = NTSTATUS(0xC000000F)
  STATUS_INVALID_DEVICE_REQUEST*    = NTSTATUS(0xC0000010)
  STATUS_END_OF_FILE*               = NTSTATUS(0xC0000011)
  STATUS_WRONG_VOLUME*              = NTSTATUS(0xC0000012)
  STATUS_NO_MEDIA_IN_DEVICE*        = NTSTATUS(0xC0000013)
  STATUS_UNRECOGNIZED_MEDIA*        = NTSTATUS(0xC0000014)
  STATUS_NONEXISTENT_SECTOR*        = NTSTATUS(0xC0000015)
  STATUS_MORE_PROCESSING_REQUIRED*  = NTSTATUS(0xC0000016)
  STATUS_CONFLICTING_ADDRESSES*     = NTSTATUS(0xC0000018)
  STATUS_NOT_MAPPED_VIEW*           = NTSTATUS(0xC0000019)
  STATUS_UNABLE_TO_FREE_VM*         = NTSTATUS(0xC000001A)
  STATUS_UNABLE_TO_DELETE_SECTION*  = NTSTATUS(0xC000001B)
  STATUS_INVALID_SYSTEM_SERVICE*    = NTSTATUS(0xC000001C)
  STATUS_INVALID_LOCK_SEQUENCE*     = NTSTATUS(0xC000001E)
  STATUS_INVALID_VIEW_SIZE*         = NTSTATUS(0xC000001F)
  STATUS_INVALID_FILE_FOR_SECTION*  = NTSTATUS(0xC0000020)
  STATUS_ALREADY_COMMITTED*         = NTSTATUS(0xC0000021)
  STATUS_ACCESS_DENIED*             = NTSTATUS(0xC0000022)
  STATUS_OBJECT_TYPE_MISMATCH*      = NTSTATUS(0xC0000024)
  STATUS_UNWIND*                    = NTSTATUS(0xC0000027)
  STATUS_BAD_STACK*                 = NTSTATUS(0xC0000028)
  STATUS_INVALID_UNWIND_TARGET*     = NTSTATUS(0xC0000029)
  STATUS_NOT_LOCKED*                = NTSTATUS(0xC000002A)
  STATUS_PARITY_ERROR*              = NTSTATUS(0xC000002B)
  STATUS_UNABLE_TO_DECOMMIT_VM*     = NTSTATUS(0xC000002C)
  STATUS_NOT_COMMITTED*             = NTSTATUS(0xC000002D)
  STATUS_INVALID_PORT_ATTRIBUTES*   = NTSTATUS(0xC000002E)
  STATUS_PORT_MESSAGE_TOO_LONG*     = NTSTATUS(0xC000002F)
  STATUS_INVALID_PARAMETER_MIX*     = NTSTATUS(0xC0000030)
  STATUS_INVALID_QUOTA_LOWER*       = NTSTATUS(0xC0000031)
  STATUS_DISK_CORRUPT_ERROR*        = NTSTATUS(0xC0000032)
  STATUS_OBJECT_NAME_INVALID*       = NTSTATUS(0xC0000033)
  STATUS_OBJECT_NAME_NOT_FOUND*     = NTSTATUS(0xC0000034)
  STATUS_OBJECT_NAME_COLLISION*     = NTSTATUS(0xC0000035)
  STATUS_PORT_DO_NOT_DISTURB*       = NTSTATUS(0xC0000036)
  STATUS_PORT_DISCONNECTED*         = NTSTATUS(0xC0000037)
  STATUS_DEVICE_ALREADY_ATTACHED*   = NTSTATUS(0xC0000038)
  STATUS_OBJECT_PATH_INVALID*       = NTSTATUS(0xC0000039)
  STATUS_OBJECT_PATH_NOT_FOUND*     = NTSTATUS(0xC000003A)
  STATUS_OBJECT_PATH_SYNTAX_BAD*    = NTSTATUS(0xC000003B)
  STATUS_DATA_OVERRUN*              = NTSTATUS(0xC000003C)
  STATUS_DATA_LATE_ERROR*           = NTSTATUS(0xC000003D)
  STATUS_DATA_ERROR*                = NTSTATUS(0xC000003E)
  STATUS_CRC_ERROR*                 = NTSTATUS(0xC000003F)
  STATUS_SECTION_TOO_BIG*           = NTSTATUS(0xC0000040)
  STATUS_PORT_CONNECTION_REFUSED*   = NTSTATUS(0xC0000041)
  STATUS_INVALID_PORT_HANDLE*       = NTSTATUS(0xC0000042)
  STATUS_SHARING_VIOLATION*         = NTSTATUS(0xC0000043)
  STATUS_QUOTA_EXCEEDED*            = NTSTATUS(0xC0000044)
  STATUS_INVALID_PAGE_PROTECTION*   = NTSTATUS(0xC0000045)
  STATUS_MUTANT_NOT_OWNED*          = NTSTATUS(0xC0000046)
  STATUS_SEMAPHORE_LIMIT_EXCEEDED*  = NTSTATUS(0xC0000047)
  STATUS_PORT_ALREADY_SET*          = NTSTATUS(0xC0000048)
  STATUS_SECTION_NOT_IMAGE*         = NTSTATUS(0xC0000049)
  STATUS_SUSPEND_COUNT_EXCEEDED*    = NTSTATUS(0xC000004A)
  STATUS_THREAD_IS_TERMINATING*     = NTSTATUS(0xC000004B)
  STATUS_BAD_WORKING_SET_LIMIT*     = NTSTATUS(0xC000004C)
  STATUS_INCOMPATIBLE_FILE_MAP*     = NTSTATUS(0xC000004D)
  STATUS_SECTION_PROTECTION*        = NTSTATUS(0xC000004E)
  STATUS_EAS_NOT_SUPPORTED*         = NTSTATUS(0xC000004F)
  STATUS_EA_TOO_LARGE*              = NTSTATUS(0xC0000050)
  STATUS_NONEXISTENT_EA_ENTRY*      = NTSTATUS(0xC0000051)
  STATUS_NO_EAS_ON_FILE*            = NTSTATUS(0xC0000052)
  STATUS_EA_CORRUPT_ERROR*          = NTSTATUS(0xC0000053)
  STATUS_FILE_LOCK_CONFLICT*        = NTSTATUS(0xC0000054)
  STATUS_LOCK_NOT_GRANTED*          = NTSTATUS(0xC0000055)
  STATUS_DELETE_PENDING*            = NTSTATUS(0xC0000056)
  STATUS_CTL_FILE_NOT_SUPPORTED*    = NTSTATUS(0xC0000057)
  STATUS_UNKNOWN_REVISION*          = NTSTATUS(0xC0000058)
  STATUS_REVISION_MISMATCH*         = NTSTATUS(0xC0000059)
  STATUS_INVALID_OWNER*             = NTSTATUS(0xC000005A)
  STATUS_INVALID_PRIMARY_GROUP*     = NTSTATUS(0xC000005B)
  STATUS_NO_IMPERSONATION_TOKEN*    = NTSTATUS(0xC000005C)
  STATUS_CANT_DISABLE_MANDATORY*    = NTSTATUS(0xC000005D)
  STATUS_NO_LOGON_SERVERS*          = NTSTATUS(0xC000005E)
  STATUS_NO_SUCH_LOGON_SESSION*     = NTSTATUS(0xC000005F)
  STATUS_NO_SUCH_PRIVILEGE*         = NTSTATUS(0xC0000060)
  STATUS_PRIVILEGE_NOT_HELD*        = NTSTATUS(0xC0000061)
  STATUS_INVALID_ACCOUNT_NAME*      = NTSTATUS(0xC0000062)
  STATUS_USER_EXISTS*               = NTSTATUS(0xC0000063)
  STATUS_NO_SUCH_USER*              = NTSTATUS(0xC0000064)
  STATUS_GROUP_EXISTS*              = NTSTATUS(0xC0000065)
  STATUS_NO_SUCH_GROUP*             = NTSTATUS(0xC0000066)
  STATUS_MEMBER_IN_GROUP*           = NTSTATUS(0xC0000067)
  STATUS_MEMBER_NOT_IN_GROUP*       = NTSTATUS(0xC0000068)
  STATUS_LAST_ADMIN*                = NTSTATUS(0xC0000069)
  STATUS_WRONG_PASSWORD*            = NTSTATUS(0xC000006A)
  STATUS_ILL_FORMED_PASSWORD*       = NTSTATUS(0xC000006B)
  STATUS_PASSWORD_RESTRICTION*      = NTSTATUS(0xC000006C)
  STATUS_LOGON_FAILURE*             = NTSTATUS(0xC000006D)
  STATUS_ACCOUNT_RESTRICTION*       = NTSTATUS(0xC000006E)
  STATUS_INVALID_LOGON_HOURS*       = NTSTATUS(0xC000006F)
  STATUS_INVALID_WORKSTATION*       = NTSTATUS(0xC0000070)
  STATUS_PASSWORD_EXPIRED*          = NTSTATUS(0xC0000071)
  STATUS_ACCOUNT_DISABLED*          = NTSTATUS(0xC0000072)
  STATUS_NONE_MAPPED*               = NTSTATUS(0xC0000073)
  STATUS_TOO_MANY_LUIDS_REQUESTED*  = NTSTATUS(0xC0000074)
  STATUS_LUIDS_EXHAUSTED*           = NTSTATUS(0xC0000075)
  STATUS_INVALID_SUB_AUTHORITY*     = NTSTATUS(0xC0000076)
  STATUS_INVALID_ACL*               = NTSTATUS(0xC0000077)
  STATUS_INVALID_SID*               = NTSTATUS(0xC0000078)
  STATUS_INVALID_SECURITY_DESCR*    = NTSTATUS(0xC0000079)
  STATUS_PROCEDURE_NOT_FOUND*       = NTSTATUS(0xC000007A)
  STATUS_INVALID_IMAGE_FORMAT*      = NTSTATUS(0xC000007B)
  STATUS_NO_TOKEN*                  = NTSTATUS(0xC000007C)
  STATUS_BAD_INHERITANCE_ACL*       = NTSTATUS(0xC000007D)
  STATUS_RANGE_NOT_LOCKED*          = NTSTATUS(0xC000007E)
  STATUS_DISK_FULL*                 = NTSTATUS(0xC000007F)
  STATUS_SERVER_DISABLED*           = NTSTATUS(0xC0000080)
  STATUS_SERVER_NOT_DISABLED*       = NTSTATUS(0xC0000081)
  STATUS_TOO_MANY_GUIDS_REQUESTED*  = NTSTATUS(0xC0000082)
  STATUS_GUIDS_EXHAUSTED*           = NTSTATUS(0xC0000083)
  STATUS_INVALID_ID_AUTHORITY*      = NTSTATUS(0xC0000084)
  STATUS_AGENTS_EXHAUSTED*          = NTSTATUS(0xC0000085)
  STATUS_INVALID_VOLUME_LABEL*      = NTSTATUS(0xC0000086)
  STATUS_SECTION_NOT_EXTENDED*      = NTSTATUS(0xC0000087)
  STATUS_NOT_MAPPED_DATA*           = NTSTATUS(0xC0000088)
  STATUS_RESOURCE_DATA_NOT_FOUND*   = NTSTATUS(0xC0000089)
  STATUS_RESOURCE_TYPE_NOT_FOUND*   = NTSTATUS(0xC000008A)
  STATUS_RESOURCE_NAME_NOT_FOUND*   = NTSTATUS(0xC000008B)
  STATUS_FLOAT_INEXACT_RESULT*      = NTSTATUS(0xC000008F)
  STATUS_FLOAT_INVALID_OPERATION*   = NTSTATUS(0xC0000090)
  STATUS_FLOAT_OVERFLOW*            = NTSTATUS(0xC0000091)
  STATUS_FLOAT_STACK_CHECK*         = NTSTATUS(0xC0000092)
  STATUS_FLOAT_UNDERFLOW*           = NTSTATUS(0xC0000093)
  STATUS_TOO_MANY_PAGING_FILES*     = NTSTATUS(0xC0000097)
  STATUS_FILE_INVALID*              = NTSTATUS(0xC0000098)
  STATUS_ALLOTTED_SPACE_EXCEEDED*   = NTSTATUS(0xC0000099)
  STATUS_INSUFFICIENT_RESOURCES*    = NTSTATUS(0xC000009A)
  STATUS_DFS_EXIT_PATH_FOUND*       = NTSTATUS(0xC000009B)
  STATUS_DEVICE_DATA_ERROR*         = NTSTATUS(0xC000009C)
  STATUS_DEVICE_NOT_CONNECTED*      = NTSTATUS(0xC000009D)
  STATUS_DEVICE_POWER_FAILURE*      = NTSTATUS(0xC000009E)
  STATUS_FREE_VM_NOT_AT_BASE*       = NTSTATUS(0xC000009F)
  STATUS_MEMORY_NOT_ALLOCATED*      = NTSTATUS(0xC00000A0)
  STATUS_WORKING_SET_QUOTA*         = NTSTATUS(0xC00000A1)
  STATUS_MEDIA_WRITE_PROTECTED*     = NTSTATUS(0xC00000A2)
  STATUS_DEVICE_NOT_READY*          = NTSTATUS(0xC00000A3)
  STATUS_INVALID_GROUP_ATTRIBUTES*  = NTSTATUS(0xC00000A4)
  STATUS_BAD_IMPERSONATION_LEVEL*   = NTSTATUS(0xC00000A5)
  STATUS_CANT_OPEN_ANONYMOUS*       = NTSTATUS(0xC00000A6)
  STATUS_BAD_VALIDATION_CLASS*      = NTSTATUS(0xC00000A7)
  STATUS_BAD_TOKEN_TYPE*            = NTSTATUS(0xC00000A8)
  STATUS_BAD_MASTER_BOOT_RECORD*    = NTSTATUS(0xC00000A9)
  STATUS_INSTRUCTION_MISALIGNMENT*  = NTSTATUS(0xC00000AA)
  STATUS_INSTANCE_NOT_AVAILABLE*    = NTSTATUS(0xC00000AB)
  STATUS_PIPE_NOT_AVAILABLE*        = NTSTATUS(0xC00000AC)
  STATUS_INVALID_PIPE_STATE*        = NTSTATUS(0xC00000AD)
  STATUS_PIPE_BUSY*                 = NTSTATUS(0xC00000AE)
  STATUS_ILLEGAL_FUNCTION*          = NTSTATUS(0xC00000AF)
  STATUS_PIPE_DISCONNECTED*         = NTSTATUS(0xC00000B0)
  STATUS_PIPE_CLOSING*              = NTSTATUS(0xC00000B1)
  STATUS_PIPE_CONNECTED*            = NTSTATUS(0xC00000B2)
  STATUS_PIPE_LISTENING*            = NTSTATUS(0xC00000B3)
  STATUS_INVALID_READ_MODE*         = NTSTATUS(0xC00000B4)
  STATUS_IO_TIMEOUT*                = NTSTATUS(0xC00000B5)
  STATUS_FILE_FORCED_CLOSED*        = NTSTATUS(0xC00000B6)
  STATUS_PROFILING_NOT_STARTED*     = NTSTATUS(0xC00000B7)
  STATUS_PROFILING_NOT_STOPPED*     = NTSTATUS(0xC00000B8)
  STATUS_NOT_SAME_DEVICE*           = NTSTATUS(0xC00000D4)
  STATUS_FILE_RENAMED*              = NTSTATUS(0xC00000D5)
  STATUS_DRIVER_BLOCKED_CRITICAL*   = NTSTATUS(0xC00000D6)
  # [dup] STATUS_NONE_MAPPED*               = NTSTATUS(0xC0000073)
  STATUS_TRANSACTION_INVALID_ID*    = NTSTATUS(0xC0190001)
  STATUS_TRANSACTION_INVALID_TYPE*  = NTSTATUS(0xC0190002)
  STATUS_NOT_OWN_TRANSACTION*       = NTSTATUS(0xC019003E)
  STATUS_TRANSACTION_ALREADY_COMMITTED* = NTSTATUS(0xC0190040)
  STATUS_TRANSACTION_ALREADY_ABORTED*   = NTSTATUS(0xC0190041)

  # Специальные коды для ожидания
  STATUS_WAIT_TIMEOUT* = NTSTATUS(0x00000102)

  # Коды для NT_ASSERT / отладки
  STATUS_ASSERTION_FAILURE* = NTSTATUS(0xC0000420)









# =============================================================================
#  winTypes_DWM_addon.nim
#  ДОПОЛНЕНИЕ к winTypes.nim — типы, структуры и константы для DWM API
# =============================================================================





# =============================================================================
#  MARGINS — поля расширения рамки (используются в DwmExtendFrameIntoClientArea)
#  Также используются в UxTheme и некоторых других API.
# =============================================================================
type
  PMARGINS* = ptr MARGINS


# =============================================================================
#  DWM_BLURBEHIND — параметры эффекта «Blur Behind»
# =============================================================================
const
  DWM_BB_ENABLE*          = 0x00000001'u32  ## включить/выключить эффект
  DWM_BB_BLURREGION*      = 0x00000002'u32  ## задать регион размытия
  DWM_BB_TRANSITIONONMAXIMIZED* = 0x00000004'u32  ## анимация при максимизации

type
  PDWM_BLURBEHIND* = ptr DWM_BLURBEHIND


# =============================================================================
#  DWMWINDOWATTRIBUTE — атрибуты окна DWM (DwmGet/SetWindowAttribute)
# =============================================================================
const
  DWMWA_PASSIVE_UPDATE_MODE*           = 16'u32
  DWMWA_USE_HOSTBACKDROPBRUSH*         = 17'u32  ## Windows 10 1803+
  DWMWA_USE_IMMERSIVE_DARK_MODE_BEFORE_20H1* = 19'u32  ## pre-20H1 alias
  DWMWA_LAST*                          = 39'u32


# =============================================================================
#  DWM_WINDOW_CORNER_PREFERENCE (DWMWA_WINDOW_CORNER_PREFERENCE, Windows 11)
# =============================================================================
type
  DWM_WINDOW_CORNER_PREFERENCE* = distinct DWORD



# =============================================================================
#  DWM_SYSTEMBACKDROP_TYPE (DWMWA_SYSTEMBACKDROP_TYPE, Windows 11 22H2+)
# =============================================================================
type
  DWM_SYSTEMBACKDROP_TYPE* = distinct DWORD




# =============================================================================
#  DWMNCRENDERINGPOLICY — политика отрисовки не-клиентской области
# =============================================================================
type
  DWMNCRENDERINGPOLICY* = distinct DWORD

const
  DWMNCRP_USEWINDOWSTYLE* = DWMNCRENDERINGPOLICY(0)
  DWMNCRP_DISABLED*       = DWMNCRENDERINGPOLICY(1)
  DWMNCRP_ENABLED*        = DWMNCRENDERINGPOLICY(2)
  DWMNCRP_LAST*           = DWMNCRENDERINGPOLICY(3)


# =============================================================================
#  DWMFLIP3DWINDOWPOLICY — политика участия в Flip3D
# =============================================================================
type
  DWMFLIP3DWINDOWPOLICY* = distinct DWORD

const
  DWMFLIP3D_DEFAULT*        = DWMFLIP3DWINDOWPOLICY(0)
  DWMFLIP3D_EXCLUDEBELOW*   = DWMFLIP3DWINDOWPOLICY(1)
  DWMFLIP3D_EXCLUDEABOVE*   = DWMFLIP3DWINDOWPOLICY(2)
  DWMFLIP3D_LAST*           = DWMFLIP3DWINDOWPOLICY(3)


# =============================================================================
#  DWMTRANSITION_OWNEDWINDOW_TARGET — тип перехода для DwmTransitionOwnedWindow
# =============================================================================
type
  DWMTRANSITION_OWNEDWINDOW_TARGET* = distinct int32

const
  DWMTOWT_NONE*         = DWMTRANSITION_OWNEDWINDOW_TARGET(0)
  DWMTOWT_SORTascending* = DWMTRANSITION_OWNEDWINDOW_TARGET(1)
  DWMTOWT_SORTDESCENDING* = DWMTRANSITION_OWNEDWINDOW_TARGET(2)


# =============================================================================
#  DWM_SHOWCONTACT — флаги визуальной обратной связи касания
# =============================================================================
type
  DWM_SHOWCONTACT* = distinct DWORD

const
  DWMSC_DOWN*     = DWM_SHOWCONTACT(0x00000001'u32)
  DWMSC_UP*       = DWM_SHOWCONTACT(0x00000002'u32)
  DWMSC_DRAG*     = DWM_SHOWCONTACT(0x00000004'u32)
  DWMSC_HOLD*     = DWM_SHOWCONTACT(0x00000008'u32)
  DWMSC_PENBARREL* = DWM_SHOWCONTACT(0x00000010'u32)
  DWMSC_NONE*     = DWM_SHOWCONTACT(0x00000000'u32)
  DWMSC_ALL*      = DWM_SHOWCONTACT(0xFFFFFFFF'u32)


# =============================================================================
#  GESTURE_TYPE — тип жеста (DwmRenderGesture)
# =============================================================================
type
  GESTURE_TYPE* = distinct UINT

const
  GT_PEN_TAP*                    = GESTURE_TYPE(0)
  GT_PEN_DOUBLETAP*              = GESTURE_TYPE(1)
  GT_PEN_RIGHTTAP*               = GESTURE_TYPE(2)
  GT_PEN_PRESSANDHOLD*           = GESTURE_TYPE(3)
  GT_PEN_PRESSANDHOLDABORT*      = GESTURE_TYPE(4)
  GT_TOUCH_TAP*                  = GESTURE_TYPE(5)
  GT_TOUCH_DOUBLETAP*            = GESTURE_TYPE(6)
  GT_TOUCH_RIGHTTAP*             = GESTURE_TYPE(7)
  GT_TOUCH_PRESSANDHOLD*         = GESTURE_TYPE(8)
  GT_TOUCH_PRESSANDHOLDABORT*    = GESTURE_TYPE(9)
  GT_TOUCH_PRESSANDTAP*          = GESTURE_TYPE(10)


# =============================================================================
#  DWM_THUMBNAIL_PROPERTIES и связанные флаги
# =============================================================================
const
  DWM_TNP_RECTDESTINATION*      = 0x00000001'u32
  DWM_TNP_RECTSOURCE*           = 0x00000002'u32
  DWM_TNP_OPACITY*              = 0x00000004'u32
  DWM_TNP_VISIBLE*              = 0x00000008'u32
  DWM_TNP_SOURCECLIENTAREAONLY* = 0x00000010'u32

type
  PDWM_THUMBNAIL_PROPERTIES* = ptr DWM_THUMBNAIL_PROPERTIES


# =============================================================================
#  DWM_TIMING_INFO — информация о тайминге кадра DWM
# =============================================================================
type
  PDWM_TIMING_INFO* = ptr DWM_TIMING_INFO


# =============================================================================
#  Вспомогательные типы для DWM — объявлены до DWM_PRESENT_PARAMETERS
# =============================================================================
type
  QPC_TIME*                   = uint64
  DWM_FRAME_COUNT*            = uint64
  DWM_SOURCE_FRAME_SAMPLING*  = distinct DWORD

const
  DWM_SOURCE_FRAME_SAMPLING_POINT*    = DWM_SOURCE_FRAME_SAMPLING(0)
  DWM_SOURCE_FRAME_SAMPLING_COVERAGE* = DWM_SOURCE_FRAME_SAMPLING(1)
  DWM_SOURCE_FRAME_SAMPLING_LAST*     = DWM_SOURCE_FRAME_SAMPLING(2)

# =============================================================================
#  DWM_PRESENT_PARAMETERS — параметры представления кадра (устарело с Win8)
# =============================================================================
type
  DWM_PRESENT_PARAMETERS* {.final, pure.} = object
    cbSize*             : UINT
    fQueue*             : BOOL
    cRefreshStart*      : DWM_FRAME_COUNT
    cBuffer*            : UINT
    fUseSourceRate*     : BOOL
    rateSource*         : UNSIGNED_RATIO
    cRefreshesPerFrame* : UINT
    eSampling*          : DWM_SOURCE_FRAME_SAMPLING

  PDWM_PRESENT_PARAMETERS* = ptr DWM_PRESENT_PARAMETERS


# =============================================================================
#  DWM_SOURCE_FRAME_SAMPLING и вспомогательные — перенесены выше
# =============================================================================


  # # =============================================================================
  # #  MilMatrix3x2D — матрица трансформации 3x2 (DwmGetGraphicsStreamTransformHint)
  # # =============================================================================
type
  MilMatrix3x2D* {.final, pure.} = object
    S_11*, S_12*: float64
    S_21*, S_22*: float64
    DX*,   DY*  : float64


# =============================================================================
#  LUID — локально уникальный идентификатор (DwmGetAdapterLuid и др.)
#  Уже может быть объявлен в winTypes.nim — проверьте перед вставкой.
# =============================================================================
when not declared(LUID):
  type PLUID* = ptr LUID


# =============================================================================
#  GUID — глобально уникальный идентификатор
#  Уже может быть объявлен в winTypes.nim — проверьте перед вставкой.
# =============================================================================
when not declared(GUID):
  type PGUID* = ptr GUID


# =============================================================================
#  Константы DwmEnableComposition
# =============================================================================
const
  DWM_EC_DISABLECOMPOSITION* = 0'u32
  DWM_EC_ENABLECOMPOSITION*  = 1'u32


# =============================================================================
#  Константы DwmSetIconicThumbnail / DwmSetIconicLivePreviewBitmap
# =============================================================================
const
  DWM_SIT_DISPLAYFRAME* = 0x00000001'u32  ## отобразить рамку вокруг бит-карты


# =============================================================================
#  Служебные константы HRESULT, используемые в DWM (если ещё не определены)
# =============================================================================
when not declared(S_OK):
  const S_OK*      = HRESULT(0)
  const S_FALSE*   = HRESULT(1)
  const E_FAIL*    = HRESULT(-2147467259)  # 0x80004005
  const E_INVALIDARG* = HRESULT(-2147024809) # 0x80070057








# =============================================================================
# winTypes.nim — ДОПОЛНЕНИЕ: типы и константы для libWinMM.nim
# Windows Multimedia API (winmm.dll / mmsystem.h)
# =============================================================================

# ---------------------------------------------------------------------------
# Базовые мультимедийные типы
# ---------------------------------------------------------------------------
type
  MMRESULT*     = UINT
  HWAVE*        = HANDLE
  HWAVEIN*      = HANDLE
  HWAVEOUT*     = HANDLE
  HMIDI*        = HANDLE
  HMIDIIN*      = HANDLE
  HMIDIOUT*     = HANDLE
  HMIDISTRM*    = HANDLE
  HMIXER*       = HANDLE
  HMIXEROBJ*    = HANDLE
  HMMIO*        = HANDLE
  HTIMEREVENT*  = HANDLE
  MCIERROR*     = DWORD
  MCIDEVICEID*  = UINT
  FOURCC*       = DWORD
  MMVERSION*    = UINT

  LPMMRESULT*   = ptr MMRESULT
  LPHWAVE*      = ptr HWAVE
  LPHWAVEIN*    = ptr HWAVEIN
  LPHWAVEOUT*   = ptr HWAVEOUT
  LPHMIDI*      = ptr HMIDI
  LPHMIDIIN*    = ptr HMIDIIN
  LPHMIDIOUT*   = ptr HMIDIOUT
  LPHMIDISTRM*  = ptr HMIDISTRM
  LPHMIXER*     = ptr HMIXER
  LPHMIXEROBJ*  = ptr HMIXEROBJ
  LPHMMIO*      = ptr HMMIO

# ---------------------------------------------------------------------------
# MMRESULT — коды возврата
# ---------------------------------------------------------------------------
const
  MMSYSERR_NOERROR*       = MMRESULT(0)
  MMSYSERR_ERROR*         = MMRESULT(1)
  MMSYSERR_BADDEVICEID*   = MMRESULT(2)
  MMSYSERR_NOTENABLED*    = MMRESULT(3)
  MMSYSERR_ALLOCATED*     = MMRESULT(4)
  MMSYSERR_INVALHANDLE*   = MMRESULT(5)
  MMSYSERR_NODRIVER*      = MMRESULT(6)
  MMSYSERR_NOMEM*         = MMRESULT(7)
  MMSYSERR_NOTSUPPORTED*  = MMRESULT(8)
  MMSYSERR_BADERRNUM*     = MMRESULT(9)
  MMSYSERR_INVALFLAG*     = MMRESULT(10)
  MMSYSERR_INVALPARAM*    = MMRESULT(11)
  MMSYSERR_HANDLEBUSY*    = MMRESULT(12)
  MMSYSERR_INVALIDALIAS*  = MMRESULT(13)
  MMSYSERR_BADDB*         = MMRESULT(14)
  MMSYSERR_KEYNOTFOUND*   = MMRESULT(15)
  MMSYSERR_READERROR*     = MMRESULT(16)
  MMSYSERR_WRITEERROR*    = MMRESULT(17)
  MMSYSERR_DELETEERROR*   = MMRESULT(18)
  MMSYSERR_VALNOTFOUND*   = MMRESULT(19)
  MMSYSERR_NODRIVERCB*    = MMRESULT(20)
  MMSYSERR_MOREDATA*      = MMRESULT(21)
  MMSYSERR_LASTERROR*     = MMRESULT(21)
  MAXERRORLENGTH*         = 256

# ---------------------------------------------------------------------------
# WAVEFORMATEX и родственные структуры
# ---------------------------------------------------------------------------
const
  WAVE_FORMAT_PCM*        = 0x0001
  WAVE_FORMAT_IEEE_FLOAT* = 0x0003
  WAVE_FORMAT_ALAW*       = 0x0006
  WAVE_FORMAT_MULAW*      = 0x0007
  WAVE_FORMAT_EXTENSIBLE_TAG* = 0xFFFE'u32

type
  WAVEFORMATEX* {.pure.} = object
    wFormatTag*:      WORD
    nChannels*:       WORD
    nSamplesPerSec*:  DWORD
    nAvgBytesPerSec*: DWORD
    nBlockAlign*:     WORD
    wBitsPerSample*:  WORD
    cbSize*:          WORD

  LPWAVEFORMATEX*  = ptr WAVEFORMATEX
  LPCWAVEFORMATEX* = ptr WAVEFORMATEX

  WAVEFORMATEXTENSIBLE* {.pure.} = object
    Format*:          WAVEFORMATEX
    wValidBitsPerSample*: WORD   # union: wValidBitsPerSample / wSamplesPerBlock / wReserved
    dwChannelMask*:   DWORD
    SubFormat*:       array[16, BYTE]  # GUID

  LPWAVEFORMATEXTENSIBLE* = ptr WAVEFORMATEXTENSIBLE

# Маски каналов для WAVEFORMATEXTENSIBLE
const
  SPEAKER_FRONT_LEFT*            = 0x00000001'u32
  SPEAKER_FRONT_RIGHT*           = 0x00000002'u32
  SPEAKER_FRONT_CENTER*          = 0x00000004'u32
  SPEAKER_LOW_FREQUENCY*         = 0x00000008'u32
  SPEAKER_BACK_LEFT*             = 0x00000010'u32
  SPEAKER_BACK_RIGHT*            = 0x00000020'u32
  SPEAKER_FRONT_LEFT_OF_CENTER*  = 0x00000040'u32
  SPEAKER_FRONT_RIGHT_OF_CENTER* = 0x00000080'u32
  SPEAKER_BACK_CENTER*           = 0x00000100'u32
  SPEAKER_SIDE_LEFT*             = 0x00000200'u32
  SPEAKER_SIDE_RIGHT*            = 0x00000400'u32
  SPEAKER_TOP_CENTER*            = 0x00000800'u32
  SPEAKER_TOP_FRONT_LEFT*        = 0x00001000'u32
  SPEAKER_TOP_FRONT_CENTER*      = 0x00002000'u32
  SPEAKER_TOP_FRONT_RIGHT*       = 0x00004000'u32
  SPEAKER_TOP_BACK_LEFT*         = 0x00008000'u32
  SPEAKER_TOP_BACK_CENTER*       = 0x00010000'u32
  SPEAKER_TOP_BACK_RIGHT*        = 0x00020000'u32

# ---------------------------------------------------------------------------
# WAVEHDR — заголовок буфера волны
# ---------------------------------------------------------------------------
type
  WAVEHDR* {.pure.} = object
    lpData*:          LPSTR
    dwBufferLength*:  DWORD
    dwBytesRecorded*: DWORD
    dwUser*:          DWORD_PTR
    dwFlags*:         DWORD
    dwLoops*:         DWORD
    lpNext*:          ptr WAVEHDR
    reserved*:        DWORD_PTR

  LPWAVEHDR* = ptr WAVEHDR

const
  WHDR_DONE*      = 0x00000001'u32
  WHDR_PREPARED*  = 0x00000002'u32
  WHDR_BEGINLOOP* = 0x00000004'u32
  WHDR_ENDLOOP*   = 0x00000008'u32
  WHDR_INQUEUE*   = 0x00000010'u32

# ---------------------------------------------------------------------------
# Wave device capabilities
# ---------------------------------------------------------------------------
const
  MAXPNAMELEN* = 32

type
  WAVEOUTCAPSW* {.pure.} = object
    wMid*:           WORD
    wPid*:           WORD
    vDriverVersion*: MMVERSION
    szPname*:        array[MAXPNAMELEN, WCHAR]
    dwFormats*:      DWORD
    wChannels*:      WORD
    wReserved1*:     WORD
    dwSupport*:      DWORD

  LPWAVEOUTCAPSW* = ptr WAVEOUTCAPSW

  WAVEINCAPSW* {.pure.} = object
    wMid*:           WORD
    wPid*:           WORD
    vDriverVersion*: MMVERSION
    szPname*:        array[MAXPNAMELEN, WCHAR]
    dwFormats*:      DWORD
    wChannels*:      WORD
    wReserved1*:     WORD

  LPWAVEINCAPSW* = ptr WAVEINCAPSW

# dwFormats — поддерживаемые форматы
const
  WAVE_FORMAT_1M08*  = 0x00000001'u32
  WAVE_FORMAT_1S08*  = 0x00000002'u32
  WAVE_FORMAT_1M16*  = 0x00000004'u32
  WAVE_FORMAT_1S16*  = 0x00000008'u32
  WAVE_FORMAT_2M08*  = 0x00000010'u32
  WAVE_FORMAT_2S08*  = 0x00000020'u32
  WAVE_FORMAT_2M16*  = 0x00000040'u32
  WAVE_FORMAT_2S16*  = 0x00000080'u32
  WAVE_FORMAT_4M08*  = 0x00000100'u32
  WAVE_FORMAT_4S08*  = 0x00000200'u32
  WAVE_FORMAT_4M16*  = 0x00000400'u32
  WAVE_FORMAT_4S16*  = 0x00000800'u32
  WAVE_FORMAT_44M08* = 0x00000100'u32
  WAVE_FORMAT_44S08* = 0x00000200'u32
  WAVE_FORMAT_44M16* = 0x00000400'u32
  WAVE_FORMAT_44S16* = 0x00000800'u32
  WAVE_FORMAT_48M08* = 0x00001000'u32
  WAVE_FORMAT_48S08* = 0x00002000'u32
  WAVE_FORMAT_48M16* = 0x00004000'u32
  WAVE_FORMAT_48S16* = 0x00008000'u32
  WAVE_FORMAT_96M08* = 0x00010000'u32
  WAVE_FORMAT_96S08* = 0x00020000'u32
  WAVE_FORMAT_96M16* = 0x00040000'u32
  WAVE_FORMAT_96S16* = 0x00080000'u32

# dwSupport
const
  WAVECAPS_PITCH*          = 0x0001'u32
  WAVECAPS_PLAYBACKRATE*   = 0x0002'u32
  WAVECAPS_VOLUME*         = 0x0004'u32
  WAVECAPS_LRVOLUME*       = 0x0008'u32
  WAVECAPS_SYNC*           = 0x0010'u32
  WAVECAPS_SAMPLEACCURATE* = 0x0020'u32

# Специальные ID устройств
const
  WAVE_MAPPER*    = UINT(cast[int](-1))
  WAVE_INVALIDID* = UINT(cast[int](-2))

# Флаги открытия wave-устройства
const
  WAVE_FORMAT_QUERY*      = 0x00000001'u32
  WAVE_ALLOWSYNC*         = 0x00000002'u32
  WAVE_MAPPED*            = 0x00000004'u32
  WAVE_FORMAT_DIRECT*     = 0x00000008'u32
  WAVE_FORMAT_DIRECT_QUERY* = (WAVE_FORMAT_QUERY or WAVE_FORMAT_DIRECT)

# Callback-флаги (общие для wave, midi и т.д.)
const
  CALLBACK_NULL*     = 0x00000000'u32
  CALLBACK_WINDOW*   = 0x00010000'u32
  CALLBACK_TASK*     = 0x00020000'u32
  CALLBACK_FUNCTION* = 0x00030000'u32
  CALLBACK_THREAD*   = CALLBACK_TASK
  CALLBACK_EVENT*    = 0x00050000'u32

# Сообщения wave-устройств (WOM / WIM)
const
  WOM_OPEN*  = 0x3BB
  WOM_CLOSE* = 0x3BC
  WOM_DONE*  = 0x3BD
  WIM_OPEN*  = 0x3BE
  WIM_CLOSE* = 0x3BF
  WIM_DATA*  = 0x3C0

# Коды ошибок waveOut/waveIn
const
  WAVERR_BADFORMAT*    = MMRESULT(32)
  WAVERR_STILLPLAYING* = MMRESULT(33)
  WAVERR_UNPREPARED*   = MMRESULT(34)
  WAVERR_SYNC*         = MMRESULT(35)
  WAVERR_LASTERROR*    = MMRESULT(35)

# ---------------------------------------------------------------------------
# MIDI — структуры и константы
# ---------------------------------------------------------------------------
type
  MIDIHDR* {.pure.} = object
    lpData*:          LPSTR
    dwBufferLength*:  DWORD
    dwBytesRecorded*: DWORD
    dwUser*:          DWORD_PTR
    dwFlags*:         DWORD
    lpNext*:          ptr MIDIHDR
    reserved*:        DWORD_PTR
    dwOffset*:        DWORD
    dwReserved*:      array[8, DWORD_PTR]

  LPMIDIHDR* = ptr MIDIHDR

const
  MHDR_DONE*     = 0x00000001'u32
  MHDR_PREPARED* = 0x00000002'u32
  MHDR_INQUEUE*  = 0x00000004'u32
  MHDR_ISSTRM*   = 0x00000008'u32

type
  MIDIOUTCAPSW* {.pure.} = object
    wMid*:           WORD
    wPid*:           WORD
    vDriverVersion*: MMVERSION
    szPname*:        array[MAXPNAMELEN, WCHAR]
    wTechnology*:    WORD
    wVoices*:        WORD
    wNotes*:         WORD
    wChannelMask*:   WORD
    dwSupport*:      DWORD

  LPMIDIOUTCAPSW* = ptr MIDIOUTCAPSW

  MIDIINCAPSW* {.pure.} = object
    wMid*:           WORD
    wPid*:           WORD
    vDriverVersion*: MMVERSION
    szPname*:        array[MAXPNAMELEN, WCHAR]
    dwSupport*:      DWORD

  LPMIDIINCAPSW* = ptr MIDIINCAPSW

# wTechnology
const
  MOD_MIDIPORT*  = WORD(1)
  MOD_SYNTH*     = WORD(2)
  MOD_SQSYNTH*   = WORD(3)
  MOD_FMSYNTH*   = WORD(4)
  MOD_MAPPER*    = WORD(5)
  MOD_WAVETABLE* = WORD(6)
  MOD_SWSYNTH*   = WORD(7)

# dwSupport (MIDI)
const
  MIDICAPS_VOLUME*   = 0x0001'u32
  MIDICAPS_LRVOLUME* = 0x0002'u32
  MIDICAPS_CACHE*    = 0x0004'u32
  MIDICAPS_STREAM*   = 0x0008'u32

# Специальные ID MIDI
const
  MIDI_MAPPER*    = UINT(cast[int](-1))
  MIDI_INVALIDID* = UINT(cast[int](-2))

# MIDI сообщения (WOM/WIM аналоги)
const
  MOM_OPEN*       = 0x3C7
  MOM_CLOSE*      = 0x3C8
  MOM_DONE*       = 0x3C9
  MOM_POSITIONCB* = 0x3CA
  MIM_OPEN*       = 0x3C1
  MIM_CLOSE*      = 0x3C2
  MIM_DATA*       = 0x3C3
  MIM_LONGDATA*   = 0x3C4
  MIM_ERROR*      = 0x3C5
  MIM_LONGERROR*  = 0x3C6
  MIM_MOREDATA*   = 0x3CC

# Коды ошибок MIDI
const
  MIDIERR_UNPREPARED*  = MMRESULT(64)
  MIDIERR_STILLPLAYING* = MMRESULT(65)
  MIDIERR_NOMAP*       = MMRESULT(66)
  MIDIERR_NOTREADY*    = MMRESULT(67)
  MIDIERR_NODEVICE*    = MMRESULT(68)
  MIDIERR_INVALIDSETUP* = MMRESULT(69)
  MIDIERR_BADOPENMODE* = MMRESULT(70)
  MIDIERR_DONT_CONTINUE* = MMRESULT(71)
  MIDIERR_LASTERROR*   = MMRESULT(71)

# MIDI stream — MIDIEVENT, MIDIPROPTIMEDIV, MIDIPROPTEMPO
type
  MIDIEVENT* {.pure.} = object
    dwDeltaTime*: DWORD
    dwStreamID*:  DWORD
    dwEvent*:     DWORD
    dwParms*:     array[1, DWORD]

  LPMIDIEVENT* = ptr MIDIEVENT

  MIDIPROPTIMEDIV* {.pure.} = object
    cbStruct*:  DWORD
    dwTimeDiv*: DWORD

  LPMIDIPROPTIMEDIV* = ptr MIDIPROPTIMEDIV

  MIDIPROPTEMPO* {.pure.} = object
    cbStruct*: DWORD
    dwTempo*:  DWORD

  LPMIDIPROPTEMPO* = ptr MIDIPROPTEMPO

const
  MIDISTRM_ERROR*         = cast[DWORD](-2)
  MEVT_SHORTMSG*          = BYTE(0x00)
  MEVT_TEMPO*             = BYTE(0x01)
  MEVT_NOP*               = BYTE(0x02)
  MEVT_LONGMSG*           = BYTE(0x80)
  MEVT_COMMENT*           = BYTE(0x82)
  MEVT_VERSION*           = BYTE(0x84)
  MEVT_F_SHORT*           = 0x00000000'u32
  MEVT_F_LONG*            = 0x80000000'u32
  MEVT_F_CALLBACK*        = 0x40000000'u32
  MIDIPROP_SET*           = 0x80000000'u32
  MIDIPROP_GET*           = 0x40000000'u32
  MIDIPROP_TIMEDIV_VAL*       = 0x00000001'u32
  MIDIPROP_TEMPO_VAL*         = 0x00000002'u32
  MIXER_SHORT_NAME_CHARS*     = 16
  MIXER_LONG_NAME_CHARS*      = 64

# ---------------------------------------------------------------------------
# Mixer — MIXERCAPS, MIXERLINE, MIXERCONTROL, MIXERLINECONTROLS, MIXERCONTROLDETAILS
# ---------------------------------------------------------------------------
type
  MIXERCAPSW* {.pure.} = object
    wMid*:           WORD
    wPid*:           WORD
    vDriverVersion*: MMVERSION
    szPname*:        array[MAXPNAMELEN, WCHAR]
    fdwSupport*:     DWORD
    cDestinations*:  DWORD

  LPMIXERCAPSW* = ptr MIXERCAPSW

  MIXERLINE_TARGET* {.pure.} = object
    dwType*:         DWORD
    dwDeviceID*:     DWORD
    wMid*:           WORD
    wPid*:           WORD
    vDriverVersion*: MMVERSION
    szPname*:        array[MAXPNAMELEN, WCHAR]

  MIXERLINEW* {.pure.} = object
    cbStruct*:       DWORD
    dwDestination*:  DWORD
    dwSource*:       DWORD
    dwLineID*:       DWORD
    fdwLine*:        DWORD
    dwUser*:         DWORD_PTR
    dwComponentType*: DWORD
    cChannels*:      DWORD
    cConnections*:   DWORD
    cControls*:      DWORD
    szShortName*:    array[MIXER_SHORT_NAME_CHARS, WCHAR]
    szName*:         array[MIXER_LONG_NAME_CHARS, WCHAR]
    Target*:         MIXERLINE_TARGET

  LPMIXERLINEW* = ptr MIXERLINEW

const
  MIXERLINE_LINEF_ACTIVE*        = 0x00000001'u32
  MIXERLINE_LINEF_DISCONNECTED*  = 0x00008000'u32
  MIXERLINE_LINEF_SOURCE*        = 0x80000000'u32

  # dwComponentType — destination
  MIXERLINE_COMPONENTTYPE_DST_FIRST*      = 0x00000000'u32
  MIXERLINE_COMPONENTTYPE_DST_UNDEFINED*  = 0x00000000'u32
  MIXERLINE_COMPONENTTYPE_DST_DIGITAL*    = 0x00000001'u32
  MIXERLINE_COMPONENTTYPE_DST_LINE*       = 0x00000002'u32
  MIXERLINE_COMPONENTTYPE_DST_MONITOR*    = 0x00000003'u32
  MIXERLINE_COMPONENTTYPE_DST_SPEAKERS*   = 0x00000004'u32
  MIXERLINE_COMPONENTTYPE_DST_HEADPHONES* = 0x00000005'u32
  MIXERLINE_COMPONENTTYPE_DST_TELEPHONE*  = 0x00000006'u32
  MIXERLINE_COMPONENTTYPE_DST_WAVEIN*     = 0x00000007'u32
  MIXERLINE_COMPONENTTYPE_DST_VOICEIN*    = 0x00000008'u32
  MIXERLINE_COMPONENTTYPE_DST_LAST*       = 0x00000008'u32

  # dwComponentType — source
  MIXERLINE_COMPONENTTYPE_SRC_FIRST*      = 0x00001000'u32
  MIXERLINE_COMPONENTTYPE_SRC_UNDEFINED*  = 0x00001000'u32
  MIXERLINE_COMPONENTTYPE_SRC_DIGITAL*    = 0x00001001'u32
  MIXERLINE_COMPONENTTYPE_SRC_LINE*       = 0x00001002'u32
  MIXERLINE_COMPONENTTYPE_SRC_MICROPHONE* = 0x00001003'u32
  MIXERLINE_COMPONENTTYPE_SRC_SYNTHESIZER* = 0x00001004'u32
  MIXERLINE_COMPONENTTYPE_SRC_COMPACTDISC* = 0x00001005'u32
  MIXERLINE_COMPONENTTYPE_SRC_TELEPHONE*  = 0x00001006'u32
  MIXERLINE_COMPONENTTYPE_SRC_PCSPEAKER*  = 0x00001007'u32
  MIXERLINE_COMPONENTTYPE_SRC_WAVEOUT*    = 0x00001008'u32
  MIXERLINE_COMPONENTTYPE_SRC_AUXILIARY*  = 0x00001009'u32
  MIXERLINE_COMPONENTTYPE_SRC_ANALOG*     = 0x0000100A'u32
  MIXERLINE_COMPONENTTYPE_SRC_LAST*       = 0x0000100A'u32

  # dwType (target)
  MIXERLINE_TARGETTYPE_UNDEFINED* = 0'u32
  MIXERLINE_TARGETTYPE_WAVEOUT*   = 1'u32
  MIXERLINE_TARGETTYPE_WAVEIN*    = 2'u32
  MIXERLINE_TARGETTYPE_MIDIOUT*   = 3'u32
  MIXERLINE_TARGETTYPE_MIDIIN*    = 4'u32
  MIXERLINE_TARGETTYPE_AUX*       = 5'u32

  # Флаги mixerGetLineInfo
  MIXER_GETLINEINFOF_DESTINATION*  = 0x00000000'u32
  MIXER_GETLINEINFOF_SOURCE*       = 0x00000001'u32
  MIXER_GETLINEINFOF_LINEID*       = 0x00000002'u32
  MIXER_GETLINEINFOF_COMPONENTTYPE* = 0x00000003'u32
  MIXER_GETLINEINFOF_TARGETTYPE*   = 0x00000004'u32
  MIXER_GETLINEINFOF_QUERYMASK*    = 0x0000000F'u32

type
  MIXERCONTROL_BOUNDS* {.pure, union.} = object
    lMinimum*: LONG
    dwMinimum*: DWORD
    # + reserved[6]

  MIXERCONTROL_METRICS* {.pure, union.} = object
    cSteps*:    DWORD
    cbCustomData*: DWORD
    # + reserved[6]

  MIXERCONTROLW* {.pure.} = object
    cbStruct*:       DWORD
    dwControlID*:    DWORD
    dwControlType*:  DWORD
    fdwControl*:     DWORD
    cMultipleItems*: DWORD
    szShortName*:    array[MIXER_SHORT_NAME_CHARS, WCHAR]
    szName*:         array[MIXER_LONG_NAME_CHARS, WCHAR]
    Bounds*:         array[6, DWORD]   # MIXERCONTROL_BOUNDS (упрощённо)
    Metrics*:        array[6, DWORD]   # MIXERCONTROL_METRICS (упрощённо)

  LPMIXERCONTROLW* = ptr MIXERCONTROLW

const
  # fdwControl
  MIXERCONTROL_CONTROLF_UNIFORM*   = 0x00000001'u32
  MIXERCONTROL_CONTROLF_MULTIPLE*  = 0x00000002'u32
  MIXERCONTROL_CONTROLF_DISABLED*  = 0x80000000'u32

  # dwControlType — класс
  MIXERCONTROL_CT_CLASS_MASK*    = 0xF0000000'u32
  MIXERCONTROL_CT_CLASS_CUSTOM*  = 0x00000000'u32
  MIXERCONTROL_CT_CLASS_METER*   = 0x10000000'u32
  MIXERCONTROL_CT_CLASS_SWITCH*  = 0x20000000'u32
  MIXERCONTROL_CT_CLASS_NUMBER*  = 0x30000000'u32
  MIXERCONTROL_CT_CLASS_SLIDER*  = 0x40000000'u32
  MIXERCONTROL_CT_CLASS_FADER*   = 0x50000000'u32
  MIXERCONTROL_CT_CLASS_TIME*    = 0x60000000'u32
  MIXERCONTROL_CT_CLASS_LIST*    = 0x70000000'u32

  MIXERCONTROL_CONTROLTYPE_CUSTOM*          = 0x00000000'u32
  MIXERCONTROL_CONTROLTYPE_BOOLEANMETER*    = 0x10010000'u32
  MIXERCONTROL_CONTROLTYPE_SIGNEDMETER*     = 0x10020000'u32
  MIXERCONTROL_CONTROLTYPE_PEAKMETER*       = 0x10020001'u32
  MIXERCONTROL_CONTROLTYPE_UNSIGNEDMETER*   = 0x10030000'u32
  MIXERCONTROL_CONTROLTYPE_BOOLEAN*         = 0x20010000'u32
  MIXERCONTROL_CONTROLTYPE_ONOFF*           = 0x20010001'u32
  MIXERCONTROL_CONTROLTYPE_MUTE*            = 0x20010002'u32
  MIXERCONTROL_CONTROLTYPE_MONO*            = 0x20010003'u32
  MIXERCONTROL_CONTROLTYPE_LOUDNESS*        = 0x20010004'u32
  MIXERCONTROL_CONTROLTYPE_STEREOENH*       = 0x20010005'u32
  MIXERCONTROL_CONTROLTYPE_BASS_BOOST*      = 0x20010006'u32
  MIXERCONTROL_CONTROLTYPE_BUTTON*          = 0x21010000'u32
  MIXERCONTROL_CONTROLTYPE_DECIBELS*        = 0x30040000'u32
  MIXERCONTROL_CONTROLTYPE_SIGNED*          = 0x30020000'u32
  MIXERCONTROL_CONTROLTYPE_UNSIGNED*        = 0x30030000'u32
  MIXERCONTROL_CONTROLTYPE_PERCENT*         = 0x30050000'u32
  MIXERCONTROL_CONTROLTYPE_SLIDER*          = 0x40020000'u32
  MIXERCONTROL_CONTROLTYPE_PAN*             = 0x40020001'u32
  MIXERCONTROL_CONTROLTYPE_QSOUNDPAN*       = 0x40020002'u32
  MIXERCONTROL_CONTROLTYPE_FADER*           = 0x50030000'u32
  MIXERCONTROL_CONTROLTYPE_VOLUME*          = 0x50030001'u32
  MIXERCONTROL_CONTROLTYPE_BASS*            = 0x50030002'u32
  MIXERCONTROL_CONTROLTYPE_TREBLE*          = 0x50030003'u32
  MIXERCONTROL_CONTROLTYPE_EQUALIZER*       = 0x50030004'u32
  MIXERCONTROL_CONTROLTYPE_SINGLESELECT*    = 0x70010000'u32
  MIXERCONTROL_CONTROLTYPE_MUX*             = 0x70010001'u32
  MIXERCONTROL_CONTROLTYPE_MULTIPLESELECT*  = 0x71010000'u32
  MIXERCONTROL_CONTROLTYPE_MIXER*           = 0x71010001'u32
  MIXERCONTROL_CONTROLTYPE_MICROTIME*       = 0x60030000'u32
  MIXERCONTROL_CONTROLTYPE_MILLITIME*       = 0x60050000'u32

type
  MIXERLINECONTROLSW* {.pure.} = object
    cbStruct*:      DWORD
    dwLineID*:      DWORD
    dwControlID*:   DWORD   # union: dwControlID / dwControlType
    cControls*:     DWORD
    cbmxctrl*:      DWORD
    pamxctrl*:      LPMIXERCONTROLW

  LPMIXERLINECONTROLSW* = ptr MIXERLINECONTROLSW

const
  MIXER_GETLINECONTROLSF_ALL*         = 0x00000000'u32
  MIXER_GETLINECONTROLSF_ONEBYID*     = 0x00000001'u32
  MIXER_GETLINECONTROLSF_ONEBYTYPE*   = 0x00000002'u32
  MIXER_GETLINECONTROLSF_QUERYMASK*   = 0x0000000F'u32
  MIXER_SETCONTROLDETAILSF_VALUE*     = 0x00000000'u32
  MIXER_SETCONTROLDETAILSF_CUSTOM*    = 0x00000001'u32
  MIXER_SETCONTROLDETAILSF_QUERYMASK* = 0x0000000F'u32
  MIXER_GETCONTROLDETAILSF_VALUE*     = 0x00000000'u32
  MIXER_GETCONTROLDETAILSF_LISTTEXT*  = 0x00000001'u32
  MIXER_GETCONTROLDETAILSF_QUERYMASK* = 0x0000000F'u32

type
  MIXERCONTROLDETAILS* {.pure.} = object
    cbStruct*:      DWORD
    dwControlID*:   DWORD
    cChannels*:     DWORD
    hwndOwner*:     HWND       # union: hwndOwner / cMultipleItems
    cbDetails*:     DWORD
    paDetails*:     LPVOID

  LPMIXERCONTROLDETAILS* = ptr MIXERCONTROLDETAILS

  MIXERCONTROLDETAILS_BOOLEAN* {.pure.} = object
    fValue*: LONG

  MIXERCONTROLDETAILS_SIGNED* {.pure.} = object
    lValue*: LONG

  MIXERCONTROLDETAILS_UNSIGNED* {.pure.} = object
    dwValue*: DWORD

  MIXERCONTROLDETAILS_LISTTEXTW* {.pure.} = object
    dwParam1*: DWORD
    dwParam2*: DWORD
    szName*:   array[MIXER_LONG_NAME_CHARS, WCHAR]

  LPMIXERCONTROLDETAILS_LISTTEXTW* = ptr MIXERCONTROLDETAILS_LISTTEXTW

# Ошибки mixer
const
  MIXERR_INVALLINE*    = MMRESULT(1024)
  MIXERR_INVALCONTROL* = MMRESULT(1025)
  MIXERR_INVALVALUE*   = MMRESULT(1026)
  MIXERR_LASTERROR*    = MMRESULT(1026)

  # Флаги открытия mixer
  MIXER_OBJECTF_HANDLE*   = 0x80000000'u32
  MIXER_OBJECTF_MIXER*    = 0x00000000'u32
  MIXER_OBJECTF_HMIXER*   = (MIXER_OBJECTF_HANDLE or MIXER_OBJECTF_MIXER)
  MIXER_OBJECTF_LINEOUT*  = 0x10000000'u32
  MIXER_OBJECTF_HWAVEOUT* = (MIXER_OBJECTF_HANDLE or MIXER_OBJECTF_LINEOUT)
  MIXER_OBJECTF_WAVEIN*   = 0x20000000'u32
  MIXER_OBJECTF_HWAVEIN*  = (MIXER_OBJECTF_HANDLE or MIXER_OBJECTF_WAVEIN)
  MIXER_OBJECTF_MIDIOUT*  = 0x30000000'u32
  MIXER_OBJECTF_HMIDIOUT* = (MIXER_OBJECTF_HANDLE or MIXER_OBJECTF_MIDIOUT)
  MIXER_OBJECTF_MIDIIN*   = 0x40000000'u32
  MIXER_OBJECTF_HMIDIIN*  = (MIXER_OBJECTF_HANDLE or MIXER_OBJECTF_MIDIIN)
  MIXER_OBJECTF_AUX*      = 0x50000000'u32

# Mixer сообщения
const
  MM_MIXM_LINE_CHANGE*    = 0x3D0
  MM_MIXM_CONTROL_CHANGE* = 0x3D1

# ---------------------------------------------------------------------------
# Auxiliary Audio
# ---------------------------------------------------------------------------
type
  AUXCAPSW* {.pure.} = object
    wMid*:           WORD
    wPid*:           WORD
    vDriverVersion*: MMVERSION
    szPname*:        array[MAXPNAMELEN, WCHAR]
    wTechnology*:    WORD
    wReserved1*:     WORD
    dwSupport*:      DWORD

  LPAUXCAPSW* = ptr AUXCAPSW

const
  AUXCAPS_CDAUDIO*   = WORD(1)
  AUXCAPS_AUXIN*     = WORD(2)
  AUXCAPS_VOLUME*    = 0x0001'u32
  AUXCAPS_LRVOLUME*  = 0x0002'u32
  AUX_MAPPER*        = UINT(cast[int](-1))

# ---------------------------------------------------------------------------
# Таймер (Multimedia Timer)
# ---------------------------------------------------------------------------
type
  TIMECAPS* {.pure.} = object
    wPeriodMin*: UINT
    wPeriodMax*: UINT

  LPTIMECAPS* = ptr TIMECAPS

  LPTIMECALLBACK* = proc(uTimerID, uMsg: UINT,
                         dwUser, dw1, dw2: DWORD_PTR) {.stdcall.}

const
  TIMERR_NOERROR*  = MMRESULT(0)
  TIMERR_NOCANDO*  = MMRESULT(97)
  TIMERR_STRUCT*   = MMRESULT(129)

  TIME_ONESHOT*    = 0x00000000'u32
  TIME_PERIODIC*   = 0x00000001'u32
  TIME_CALLBACK_FUNCTION*  = 0x00000000'u32
  TIME_CALLBACK_EVENT_SET* = 0x00000010'u32
  TIME_CALLBACK_EVENT_PULSE* = 0x00000020'u32
  TIME_KILL_SYNCHRONOUS*   = 0x00000100'u32

# ---------------------------------------------------------------------------
# Joystick
# ---------------------------------------------------------------------------
const
  MAXJOYSTICKOEMVXDNAME* = 260
  JOY_POVCENTERED*     = cast[WORD](-1)
  JOY_POVFORWARD*      = WORD(0)
  JOY_POVRIGHT*        = WORD(9000)
  JOY_POVBACKWARD*     = WORD(18000)
  JOY_POVLEFT*         = WORD(27000)

  # Флаги joyGetPos / joyGetPosEx
  JOY_RETURNX*         = 0x00000001'u32
  JOY_RETURNY*         = 0x00000002'u32
  JOY_RETURNZ*         = 0x00000004'u32
  JOY_RETURNR*         = 0x00000008'u32
  JOY_RETURNU*         = 0x00000010'u32
  JOY_RETURNV*         = 0x00000020'u32
  JOY_RETURNPOV*       = 0x00000040'u32
  JOY_RETURNBUTTONS*   = 0x00000080'u32
  JOY_RETURNRAWDATA*   = 0x00000100'u32
  JOY_RETURNPOVCTS*    = 0x00000200'u32
  JOY_RETURNCENTERED*  = 0x00000400'u32
  JOY_USEDEADZONE*     = 0x00000800'u32
  JOY_RETURNALL*       = (JOY_RETURNX or JOY_RETURNY or JOY_RETURNZ or
                          JOY_RETURNR or JOY_RETURNU or JOY_RETURNV or
                          JOY_RETURNPOV or JOY_RETURNBUTTONS)
  JOY_CAL_READALWAYS*  = 0x00010000'u32
  JOY_CAL_READXYONLY*  = 0x00020000'u32
  JOY_CAL_READ3*       = 0x00040000'u32
  JOY_CAL_READ4*       = 0x00080000'u32
  JOY_CAL_READXONLY*   = 0x00100000'u32
  JOY_CAL_READYONLY*   = 0x00200000'u32
  JOY_CAL_READ5*       = 0x00400000'u32
  JOY_CAL_READ6*       = 0x00800000'u32
  JOY_CAL_READZONLY*   = 0x01000000'u32
  JOY_CAL_READRONLY*   = 0x02000000'u32
  JOY_CAL_READUONLY*   = 0x04000000'u32
  JOY_CAL_READVONLY*   = 0x08000000'u32

  # Кнопки джойстика
  JOY_BUTTON1*  = 0x0001'u32
  JOY_BUTTON2*  = 0x0002'u32
  JOY_BUTTON3*  = 0x0004'u32
  JOY_BUTTON4*  = 0x0008'u32
  JOY_BUTTON1CHG*  = 0x0100'u32
  JOY_BUTTON2CHG*  = 0x0200'u32
  JOY_BUTTON3CHG*  = 0x0400'u32
  JOY_BUTTON4CHG*  = 0x0800'u32

  # Ошибки joystick
  JOYERR_NOERROR*    = MMRESULT(0)
  JOYERR_PARMS*      = MMRESULT(165)
  JOYERR_NOCANDO*    = MMRESULT(166)
  JOYERR_UNPLUGGED*  = MMRESULT(167)
  JOYERR_INVALIDID*  = MMRESULT(168)
  JOYERR_NODRIVER*   = MMRESULT(169)
  JOYERR_NOTCONNECTED* = MMRESULT(JOYERR_UNPLUGGED)
  JOYSTICKID1*       = 0
  JOYSTICKID2*       = 1

type
  JOYINFO* {.pure.} = object
    wXpos*:    UINT
    wYpos*:    UINT
    wZpos*:    UINT
    wButtons*: UINT

  LPJOYINFO* = ptr JOYINFO

  JOYINFOEX* {.pure.} = object
    dwSize*:    DWORD
    dwFlags*:   DWORD
    dwXpos*:    DWORD
    dwYpos*:    DWORD
    dwZpos*:    DWORD
    dwRpos*:    DWORD
    dwUpos*:    DWORD
    dwVpos*:    DWORD
    dwButtons*: DWORD
    dwButtonNumber*: DWORD
    dwPOV*:     DWORD
    dwReserved1*: DWORD
    dwReserved2*: DWORD

  LPJOYINFOEX* = ptr JOYINFOEX

  JOYCAPSW* {.pure.} = object
    wMid*:         WORD
    wPid*:         WORD
    szPname*:      array[MAXPNAMELEN, WCHAR]
    wXmin*:        UINT
    wXmax*:        UINT
    wYmin*:        UINT
    wYmax*:        UINT
    wZmin*:        UINT
    wZmax*:        UINT
    wNumButtons*:  UINT
    wPeriodMin*:   UINT
    wPeriodMax*:   UINT
    wRmin*:        UINT
    wRmax*:        UINT
    wUmin*:        UINT
    wUmax*:        UINT
    wVmin*:        UINT
    wVmax*:        UINT
    wCaps*:        UINT
    wMaxAxes*:     UINT
    wNumAxes*:     UINT
    wMaxButtons*:  UINT
    szRegKey*:     array[MAXPNAMELEN, WCHAR]
    szOEMVxD*:     array[MAX_JOYSTICKOEMVXDNAME, WCHAR]

  LPJOYCAPSW* = ptr JOYCAPSW

const
  JOYCAPS_HASZ*     = 0x0001
  JOYCAPS_HASR*     = 0x0002
  JOYCAPS_HASU*     = 0x0004
  JOYCAPS_HASV*     = 0x0008
  JOYCAPS_HASPOV*   = 0x0010
  JOYCAPS_POV4DIR*  = 0x0020
  JOYCAPS_POVCTS*   = 0x0040

# ---------------------------------------------------------------------------
# MMTIME — структура времени
# ---------------------------------------------------------------------------
type
  MMTIME_SMPTE* {.pure.} = object
    hour*:  BYTE
    min*:   BYTE
    sec*:   BYTE
    frame*: BYTE
    fps*:   BYTE
    dummy*: BYTE
    pad*:   array[2, BYTE]

  MMTIME_MIDI* {.pure.} = object
    songptrpos*: DWORD

  MMTIME_U* {.pure, union.} = object
    ms*:    DWORD
    sample*:DWORD
    cb*:    DWORD
    ticks*: DWORD
    smpte*: MMTIME_SMPTE
    midi*:  MMTIME_MIDI

  MMTIME* {.pure.} = object
    wType*: UINT
    u*:     MMTIME_U

  LPMMTIME* = ptr MMTIME

const
  TIME_MS*      = 0x0001
  TIME_SAMPLES* = 0x0002
  TIME_BYTES*   = 0x0004
  TIME_SMPTE*   = 0x0008
  TIME_MIDI*    = 0x0010
  TIME_TICKS*   = 0x0020

# ---------------------------------------------------------------------------
# MMIO — мультимедийный файловый ввод/вывод
# ---------------------------------------------------------------------------
const
  MMIO_NULLPROC*         = 0x00000000'u32
  MMIO_FINDCHUNK*        = 0x0010'u32
  MMIO_FINDRIFF*         = 0x0020'u32
  MMIO_FINDLIST*         = 0x0040'u32
  MMIO_CREATERIFF*       = 0x0020'u32
  MMIO_CREATELIST*       = 0x0040'u32

  # Флаги открытия MMIO
  MMIO_READ*             = 0x00000000'u32
  MMIO_WRITE*            = 0x00000001'u32
  MMIO_READWRITE*        = 0x00000002'u32
  MMIO_CREATE*           = 0x00001000'u32
  MMIO_PARSE*            = 0x00000100'u32
  MMIO_DELETE*           = 0x00000200'u32
  MMIO_EXIST*            = 0x00004000'u32
  MMIO_ALLOCBUF*         = 0x00010000'u32
  MMIO_GETTEMP*          = 0x00020000'u32
  MMIO_DIRTY*            = 0x10000000'u32
  MMIO_OPEN_VALID*       = 0x0000FFFF'u32

  # Происхождение поиска
  MMIO_SEEK_SET*  = 0
  MMIO_SEEK_CUR*  = 1
  MMIO_SEEK_END*  = 2

  # Флаги mmioSetBuffer
  MMIO_EMPTY*    = 0'u32

  # Коды сообщений IOProc
  MMIOM_READ*    = LRESULT(0)
  MMIOM_WRITE*   = LRESULT(1)
  MMIOM_SEEK*    = LRESULT(2)
  MMIOM_OPEN*    = LRESULT(3)
  MMIOM_CLOSE*   = LRESULT(4)
  MMIOM_WRITEFLUSH* = LRESULT(5)
  MMIOM_RENAME*  = LRESULT(6)
  MMIOM_USER*    = LRESULT(0x8000)

  MMIOERR_BASE*           = MMRESULT(256)
  MMIOERR_FILENOTFOUND*   = MMRESULT(MMIOERR_BASE + 1)
  MMIOERR_OUTOFMEMORY*    = MMRESULT(MMIOERR_BASE + 2)
  MMIOERR_CANNOTOPEN*     = MMRESULT(MMIOERR_BASE + 3)
  MMIOERR_CANNOTCLOSE*    = MMRESULT(MMIOERR_BASE + 4)
  MMIOERR_CANNOTREAD*     = MMRESULT(MMIOERR_BASE + 5)
  MMIOERR_CANNOTWRITE*    = MMRESULT(MMIOERR_BASE + 6)
  MMIOERR_CANNOTSEEK*     = MMRESULT(MMIOERR_BASE + 7)
  MMIOERR_CANNOTEXPAND*   = MMRESULT(MMIOERR_BASE + 8)
  MMIOERR_CHUNKNOTFOUND*  = MMRESULT(MMIOERR_BASE + 9)
  MMIOERR_UNBUFFERED*     = MMRESULT(MMIOERR_BASE + 10)
  MMIOERR_PATHNOTFOUND*   = MMRESULT(MMIOERR_BASE + 11)
  MMIOERR_ACCESSDENIED*   = MMRESULT(MMIOERR_BASE + 12)
  MMIOERR_SHARINGVIOLATION* = MMRESULT(MMIOERR_BASE + 13)
  MMIOERR_NETWORKERROR*   = MMRESULT(MMIOERR_BASE + 14)
  MMIOERR_TOOMANYOPENFILES* = MMRESULT(MMIOERR_BASE + 15)
  MMIOERR_INVALIDFILE*    = MMRESULT(MMIOERR_BASE + 16)

  MMIO_DEFAULTBUFFER* = 8192

type
  MMIOINFO* {.pure.} = object
    dwFlags*:    DWORD
    fccIOProc*:  FOURCC
    pIOProc*:    pointer   # LPMMIOPROC
    wErrorRet*:  UINT
    htask*:      HANDLE    # HTASK
    cchBuffer*:  LONG
    pchBuffer*:  LPSTR
    pchNext*:    LPSTR
    pchEndRead*: LPSTR
    pchEndWrite*:LPSTR
    lBufOffset*: LONG
    lDiskOffset*:LONG
    adwInfo*:    array[3, DWORD]
    dwReserved1*:DWORD
    dwReserved2*:DWORD
    hmmio*:      HMMIO

  LPMMIOINFO*  = ptr MMIOINFO
  LPCMMIOINFO* = ptr MMIOINFO

  MMCKINFO* {.pure.} = object
    ckid*:    FOURCC
    cksize*:  DWORD
    fccType*: FOURCC
    dwDataOffset*: DWORD
    dwFlags*: DWORD

  LPMMCKINFO*  = ptr MMCKINFO
  LPCMMCKINFO* = ptr MMCKINFO

  LPMMIOPROC* = proc(lpmmioinfo: LPSTR, uMsg: UINT,
                     lParam1, lParam2: LPARAM): LRESULT {.stdcall.}

# FOURCC-хелпер (уже может быть в winTypes, дублируем для MM)
template mmioFOURCC*(c0, c1, c2, c3: char): FOURCC =
  FOURCC(ord(c0) or (ord(c1) shl 8) or (ord(c2) shl 16) or (ord(c3) shl 24))

# Стандартные FOURCC
const
  FOURCC_RIFF* = mmioFOURCC('R','I','F','F')
  FOURCC_LIST* = mmioFOURCC('L','I','S','T')
  FOURCC_DOS*  = mmioFOURCC(' ',' ',' ',' ')
  FOURCC_MEM*  = mmioFOURCC(' ',' ',' ',' ')

# ---------------------------------------------------------------------------
# MCI — Media Control Interface
# ---------------------------------------------------------------------------
const
  MCI_DEVTYPE_VCR*               = 513
  MCI_DEVTYPE_VIDEODISC*         = 514
  MCI_DEVTYPE_OVERLAY*           = 515
  MCI_DEVTYPE_CD_AUDIO*          = 516
  MCI_DEVTYPE_DAT*               = 517
  MCI_DEVTYPE_SCANNER*           = 518
  MCI_DEVTYPE_ANIMATION*         = 519
  MCI_DEVTYPE_DIGITAL_VIDEO*     = 520
  MCI_DEVTYPE_OTHER*             = 521
  MCI_DEVTYPE_WAVEFORM_AUDIO*    = 522
  MCI_DEVTYPE_SEQUENCER*         = 523
  MCI_DEVTYPE_FIRST*             = MCI_DEVTYPE_VCR
  MCI_DEVTYPE_LAST*              = MCI_DEVTYPE_SEQUENCER
  MCI_DEVTYPE_FIRST_USER*        = 0x1000
  MCI_ALL_DEVICE_ID*             = UINT(cast[int](-1))

  MCI_MODE_NOT_READY* = 524
  MCI_MODE_STOP*      = 525
  MCI_MODE_PLAY*      = 526
  MCI_MODE_RECORD*    = 527
  MCI_MODE_SEEK*      = 528
  MCI_MODE_PAUSE*     = 529
  MCI_MODE_OPEN*      = 530

  # MCI time formats
  MCI_FORMAT_MILLISECONDS* = 0
  MCI_FORMAT_HMS*          = 1
  MCI_FORMAT_MSF*          = 2
  MCI_FORMAT_FRAMES*       = 3
  MCI_FORMAT_SMPTE_24*     = 4
  MCI_FORMAT_SMPTE_25*     = 5
  MCI_FORMAT_SMPTE_30*     = 6
  MCI_FORMAT_SMPTE_30DROP* = 7
  MCI_FORMAT_BYTES*        = 8
  MCI_FORMAT_SAMPLES*      = 9
  MCI_FORMAT_TMSF*         = 10

  # Флаги MCI-команд (общие)
  MCI_NOTIFY*          = 0x00000001'u32
  MCI_WAIT*            = 0x00000002'u32
  MCI_FROM*            = 0x00000004'u32
  MCI_TO*              = 0x00000008'u32
  MCI_TRACK*           = 0x00000010'u32

  # Команды MCI
  MCI_OPEN*            = 0x0803'u32
  MCI_CLOSE*           = 0x0804'u32
  MCI_ESCAPE*          = 0x0805'u32
  MCI_PLAY*            = 0x0806'u32
  MCI_SEEK*            = 0x0807'u32
  MCI_STOP*            = 0x0808'u32
  MCI_PAUSE*           = 0x0809'u32
  MCI_INFO*            = 0x080A'u32
  MCI_GETDEVCAPS*      = 0x080B'u32
  MCI_SPIN*            = 0x080C'u32
  MCI_SET*             = 0x080D'u32
  MCI_STEP*            = 0x080E'u32
  MCI_RECORD*          = 0x080F'u32
  MCI_SYSINFO*         = 0x0810'u32
  MCI_BREAK*           = 0x0811'u32
  MCI_SAVE*            = 0x0813'u32
  MCI_STATUS*          = 0x0814'u32
  MCI_CUE*             = 0x0830'u32
  MCI_REALIZE*         = 0x0840'u32
  MCI_WINDOW*          = 0x0841'u32
  MCI_PUT*             = 0x0842'u32
  MCI_WHERE*           = 0x0843'u32
  MCI_FREEZE*          = 0x0844'u32
  MCI_UNFREEZE*        = 0x0845'u32
  MCI_LOAD*            = 0x0850'u32
  MCI_CUT*             = 0x0851'u32
  MCI_COPY*            = 0x0852'u32
  MCI_PASTE*           = 0x0853'u32
  MCI_UPDATE*          = 0x0854'u32
  MCI_RESUME*          = 0x0855'u32
  MCI_DELETE*          = 0x0856'u32
  MCI_USER_MESSAGES*   = 0x0C00'u32
  MCI_LAST_COMMAND*    = 0x0FFF'u32

  # Флаги MCI_OPEN
  MCI_OPEN_SHAREABLE*  = 0x00000100'u32
  MCI_OPEN_ELEMENT*    = 0x00000200'u32
  MCI_OPEN_ALIAS*      = 0x00000400'u32
  MCI_OPEN_ELEMENT_ID* = 0x00000800'u32
  MCI_OPEN_TYPE_ID*    = 0x00001000'u32
  MCI_OPEN_TYPE*       = 0x00002000'u32

  # Флаги MCI_SEEK
  MCI_SEEK_TO_START*   = 0x00000100'u32
  MCI_SEEK_TO_END*     = 0x00000200'u32

  # Флаги MCI_STATUS
  MCI_STATUS_ITEM*     = 0x00000100'u32
  MCI_STATUS_START*    = 0x00000200'u32
  MCI_STATUS_LENGTH*   = 0x00000001'u32
  MCI_STATUS_POSITION* = 0x00000002'u32
  MCI_STATUS_NUMBER_OF_TRACKS* = 0x00000003'u32
  MCI_STATUS_MODE*     = 0x00000004'u32
  MCI_STATUS_MEDIA_PRESENT*    = 0x00000005'u32
  MCI_STATUS_TIME_FORMAT*      = 0x00000006'u32
  MCI_STATUS_READY*    = 0x00000007'u32
  MCI_STATUS_CURRENT_TRACK*    = 0x00000008'u32

  # Флаги MCI_INFO
  MCI_INFO_PRODUCT*    = 0x00000100'u32
  MCI_INFO_FILE*       = 0x00000200'u32
  MCI_INFO_MEDIA_UPC*  = 0x00000400'u32
  MCI_INFO_MEDIA_IDENTITY* = 0x00000800'u32
  MCI_INFO_NAME*       = 0x00001000'u32
  MCI_INFO_COPYRIGHT*  = 0x00002000'u32

  # Флаги MCI_GETDEVCAPS
  MCI_GETDEVCAPS_ITEM*         = 0x00000100'u32
  MCI_GETDEVCAPS_CAN_RECORD*   = 0x00000001'u32
  MCI_GETDEVCAPS_HAS_AUDIO*    = 0x00000002'u32
  MCI_GETDEVCAPS_HAS_VIDEO*    = 0x00000003'u32
  MCI_GETDEVCAPS_DEVICE_TYPE*  = 0x00000004'u32
  MCI_GETDEVCAPS_USES_FILES*   = 0x00000005'u32
  MCI_GETDEVCAPS_COMPOUND_DEVICE* = 0x00000006'u32
  MCI_GETDEVCAPS_CAN_EJECT*    = 0x00000007'u32
  MCI_GETDEVCAPS_CAN_PLAY*     = 0x00000008'u32
  MCI_GETDEVCAPS_CAN_SAVE*     = 0x00000009'u32

  # Флаги MCI_SET
  MCI_SET_DOOR_OPEN*   = 0x00000100'u32
  MCI_SET_DOOR_CLOSED* = 0x00000200'u32
  MCI_SET_AUDIO*       = 0x00000400'u32
  MCI_SET_VIDEO*       = 0x00000800'u32
  MCI_SET_ON*          = 0x00001000'u32
  MCI_SET_OFF*         = 0x00002000'u32
  MCI_SET_TIME_FORMAT* = 0x00004000'u32
  MCI_SET_SPEED*       = 0x00010000'u32

  # MCI notify-флаги (WM_MCINOTIFY)
  MCI_NOTIFY_SUCCESSFUL* = 0x0001
  MCI_NOTIFY_SUPERSEDED* = 0x0002
  MCI_NOTIFY_ABORTED*    = 0x0004
  MCI_NOTIFY_FAILURE*    = 0x0008

  # MCI ошибки
  MCIERR_INVALID_DEVICE_ID*   = MCIERROR(257)
  MCIERR_UNRECOGNIZED_KEYWORD* = MCIERROR(259)
  MCIERR_UNRECOGNIZED_COMMAND* = MCIERROR(261)
  MCIERR_HARDWARE*            = MCIERROR(262)
  MCIERR_INVALID_DEVICE_NAME* = MCIERROR(263)
  MCIERR_OUT_OF_MEMORY*       = MCIERROR(264)
  MCIERR_DEVICE_OPEN*         = MCIERROR(265)
  MCIERR_CANNOT_LOAD_DRIVER*  = MCIERROR(266)
  MCIERR_MISSING_COMMAND_STRING* = MCIERROR(267)
  MCIERR_PARAM_OVERFLOW*      = MCIERROR(268)
  MCIERR_MISSING_STRING_ARGUMENT* = MCIERROR(269)
  MCIERR_BAD_INTEGER*         = MCIERROR(270)
  MCIERR_PARSER_INTERNAL*     = MCIERROR(271)
  MCIERR_DRIVER_INTERNAL*     = MCIERROR(272)
  MCIERR_MISSING_PARAMETER*   = MCIERROR(273)
  MCIERR_UNSUPPORTED_FUNCTION* = MCIERROR(274)
  MCIERR_FILE_NOT_FOUND*      = MCIERROR(275)
  MCIERR_DEVICE_NOT_READY*    = MCIERROR(276)
  MCIERR_INTERNAL*            = MCIERROR(277)
  MCIERR_DRIVER*              = MCIERROR(278)
  MCIERR_CANNOT_USE_ALL*      = MCIERROR(279)
  MCIERR_MULTIPLE*            = MCIERROR(280)
  MCIERR_EXTENSION_NOT_FOUND* = MCIERROR(281)
  MCIERR_OUTOFRANGE*          = MCIERROR(282)
  MCIERR_FLAGS_NOT_COMPATIBLE* = MCIERROR(283)
  MCIERR_FILE_NOT_SAVED*      = MCIERROR(286)
  MCIERR_DEVICE_TYPE_REQUIRED* = MCIERROR(287)
  MCIERR_DEVICE_LOCKED*       = MCIERROR(288)
  MCIERR_DUPLICATE_ALIAS*     = MCIERROR(289)
  MCIERR_BAD_CONSTANT*        = MCIERROR(290)
  MCIERR_MUST_USE_SHAREABLE*  = MCIERROR(291)
  MCIERR_MISSING_DEVICE_NAME* = MCIERROR(292)
  MCIERR_BAD_TIME_FORMAT*     = MCIERROR(293)
  MCIERR_NO_CLOSING_QUOTE*    = MCIERROR(294)
  MCIERR_DUPLICATE_FLAGS*     = MCIERROR(295)
  MCIERR_INVALID_FILE*        = MCIERROR(296)
  MCIERR_NULL_PARAMETER_BLOCK* = MCIERROR(297)
  MCIERR_UNNAMED_RESOURCE*    = MCIERROR(298)
  MCIERR_NEW_REQUIRES_ALIAS*  = MCIERROR(299)
  MCIERR_NOTIFY_ON_AUTO_OPEN* = MCIERROR(300)
  MCIERR_NO_ELEMENT_ALLOWED*  = MCIERROR(301)
  MCIERR_NONAPPLICABLE_FUNCTION* = MCIERROR(302)
  MCIERR_ILLEGAL_FOR_AUTO_OPEN* = MCIERROR(303)
  MCIERR_FILENAME_REQUIRED*   = MCIERROR(304)
  MCIERR_EXTRA_CHARACTERS*    = MCIERROR(305)
  MCIERR_DEVICE_NOT_INSTALLED* = MCIERROR(306)
  MCIERR_GET_CD*              = MCIERROR(307)
  MCIERR_SET_CD*              = MCIERROR(308)
  MCIERR_SET_DRIVE*           = MCIERROR(309)
  MCIERR_DEVICE_LENGTH*       = MCIERROR(310)
  MCIERR_DEVICE_ORD_LENGTH*   = MCIERROR(311)
  MCIERR_NO_INTEGER*          = MCIERROR(312)
  MCIERR_WAVE_OUTPUTSINUSE*   = MCIERROR(320)
  MCIERR_WAVE_SETOUTPUTINUSE* = MCIERROR(321)
  MCIERR_WAVE_INPUTSINUSE*    = MCIERROR(322)
  MCIERR_WAVE_SETINPUTINUSE*  = MCIERROR(323)
  MCIERR_WAVE_OUTPUTUNSPECIFIED* = MCIERROR(324)
  MCIERR_WAVE_INPUTUNSPECIFIED* = MCIERROR(325)
  MCIERR_WAVE_OUTPUTSUNSUITABLE* = MCIERROR(326)
  MCIERR_WAVE_SETOUTPUTUNSUITABLE* = MCIERROR(327)
  MCIERR_WAVE_INPUTSUNSUITABLE* = MCIERROR(328)
  MCIERR_WAVE_SETINPUTUNSUITABLE* = MCIERROR(329)
  MCIERR_SEQ_DIV_INCOMPATIBLE* = MCIERROR(336)
  MCIERR_SEQ_PORT_INUSE*      = MCIERROR(337)
  MCIERR_SEQ_PORT_NONEXISTENT* = MCIERROR(338)
  MCIERR_SEQ_PORT_MAPNODEVICE* = MCIERROR(339)
  MCIERR_SEQ_PORT_MISCERROR*  = MCIERROR(340)
  MCIERR_SEQ_TIMER*           = MCIERROR(341)
  MCIERR_SEQ_PORTUNSPECIFIED* = MCIERROR(342)
  MCIERR_SEQ_NOMIDIPRESENT*   = MCIERROR(343)
  MCIERR_NO_WINDOW*           = MCIERROR(346)
  MCIERR_CREATEWINDOW*        = MCIERROR(347)
  MCIERR_FILE_READ*           = MCIERROR(348)
  MCIERR_FILE_WRITE*          = MCIERROR(349)
  MCIERR_NO_IDENTITY*         = MCIERROR(350)
  MCIERR_LASTERROR*           = MCIERROR(350)

type
  MCI_GENERIC_PARMS* {.pure.} = object
    dwCallback*: DWORD_PTR

  LPMCI_GENERIC_PARMS* = ptr MCI_GENERIC_PARMS

  MCI_OPEN_PARMSW* {.pure.} = object
    dwCallback*:    DWORD_PTR
    wDeviceID*:     MCIDEVICEID
    lpstrDeviceType*: LPCWSTR
    lpstrElementName*: LPCWSTR
    lpstrAlias*:    LPCWSTR

  LPMCI_OPEN_PARMSW* = ptr MCI_OPEN_PARMSW

  MCI_PLAY_PARMS* {.pure.} = object
    dwCallback*: DWORD_PTR
    dwFrom*:     DWORD
    dwTo*:       DWORD

  LPMCI_PLAY_PARMS* = ptr MCI_PLAY_PARMS

  MCI_SEEK_PARMS* {.pure.} = object
    dwCallback*: DWORD_PTR
    dwTo*:       DWORD

  LPMCI_SEEK_PARMS* = ptr MCI_SEEK_PARMS

  MCI_STATUS_PARMS* {.pure.} = object
    dwCallback*: DWORD_PTR
    dwReturn*:   DWORD_PTR
    dwItem*:     DWORD
    dwTrack*:    DWORD

  LPMCI_STATUS_PARMS* = ptr MCI_STATUS_PARMS

  MCI_INFO_PARMSW* {.pure.} = object
    dwCallback*: DWORD_PTR
    lpstrReturn*: LPWSTR
    dwRetSize*:  DWORD

  LPMCI_INFO_PARMSW* = ptr MCI_INFO_PARMSW

  MCI_GETDEVCAPS_PARMS* {.pure.} = object
    dwCallback*: DWORD_PTR
    dwReturn*:   DWORD
    dwItem*:     DWORD

  LPMCI_GETDEVCAPS_PARMS* = ptr MCI_GETDEVCAPS_PARMS

  MCI_SET_PARMS* {.pure.} = object
    dwCallback*: DWORD_PTR
    dwTimeFormat*: DWORD
    dwAudio*:    DWORD

  LPMCI_SET_PARMS* = ptr MCI_SET_PARMS

  MCI_WAVE_OPEN_PARMSW* {.pure.} = object
    dwCallback*:   DWORD_PTR
    wDeviceID*:    MCIDEVICEID
    lpstrDeviceType*: LPCWSTR
    lpstrElementName*: LPCWSTR
    lpstrAlias*:   LPCWSTR
    dwBufferSeconds*: DWORD

  LPMCI_WAVE_OPEN_PARMSW* = ptr MCI_WAVE_OPEN_PARMSW

  MCI_WAVE_SET_PARMS* {.pure.} = object
    dwCallback*:      DWORD_PTR
    dwTimeFormat*:    DWORD
    dwAudio*:         DWORD
    wInput*:          UINT
    wOutput*:         UINT
    wFormatTag*:      WORD
    wReserved2*:      WORD
    nChannels*:       WORD
    wReserved3*:      WORD
    nSamplesPerSec*:  DWORD
    nAvgBytesPerSec*: DWORD
    nBlockAlign*:     WORD
    wReserved4*:      WORD
    wBitsPerSample*:  WORD
    wReserved5*:      WORD

  LPMCI_WAVE_SET_PARMS* = ptr MCI_WAVE_SET_PARMS

  MCI_SEQ_SET_PARMS* {.pure.} = object
    dwCallback*:  DWORD_PTR
    dwTimeFormat*:DWORD
    dwAudio*:     DWORD
    dwTempo*:     DWORD
    dwPort*:      DWORD
    dwSlave*:     DWORD
    dwMaster*:    DWORD
    dwOffset*:    DWORD

  LPMCI_SEQ_SET_PARMS* = ptr MCI_SEQ_SET_PARMS

# MCI_SEQ константы
const
  MCI_SEQ_DIV_PPQN*     = 0
  MCI_SEQ_DIV_SMPTE_24* = 1
  MCI_SEQ_DIV_SMPTE_25* = 2
  MCI_SEQ_DIV_SMPTE_30DROP* = 3
  MCI_SEQ_DIV_SMPTE_30* = 4
  MCI_SEQ_FORMAT_SONGPTR* = 0x4001
  MCI_SEQ_FILE*          = 0x4002
  MCI_SEQ_MIDI*          = 0x4003
  MCI_SEQ_SMPTE*         = 0x4004
  MCI_SEQ_NONE*          = UINT(65533)
  MCI_SEQ_MAPPER*        = UINT(65535)

# WM_MM сообщения
const
  MM_JOY1MOVE*         = 0x03A0
  MM_JOY2MOVE*         = 0x03A1
  MM_JOY1ZMOVE*        = 0x03A2
  MM_JOY2ZMOVE*        = 0x03A3
  MM_JOY1BUTTONDOWN*   = 0x03B5
  MM_JOY2BUTTONDOWN*   = 0x03B6
  MM_JOY1BUTTONUP*     = 0x03B7
  MM_JOY2BUTTONUP*     = 0x03B8
  MM_MCINOTIFY*        = 0x03B9
  MM_WOM_OPEN*         = WOM_OPEN
  MM_WOM_CLOSE*        = WOM_CLOSE
  MM_WOM_DONE*         = WOM_DONE
  MM_WIM_OPEN*         = WIM_OPEN
  MM_WIM_CLOSE*        = WIM_CLOSE
  MM_WIM_DATA*         = WIM_DATA
  MM_MIM_OPEN*         = MIM_OPEN
  MM_MIM_CLOSE*        = MIM_CLOSE
  MM_MIM_DATA*         = MIM_DATA
  MM_MIM_LONGDATA*     = MIM_LONGDATA
  MM_MIM_ERROR*        = MIM_ERROR
  MM_MIM_LONGERROR*    = MIM_LONGERROR
  MM_MOM_OPEN*         = MOM_OPEN
  MM_MOM_CLOSE*        = MOM_CLOSE
  MM_MOM_DONE*         = MOM_DONE
  MM_MIXM_LINE_CHANGE_MSG*    = MM_MIXM_LINE_CHANGE
  MM_MIXM_CONTROL_CHANGE_MSG* = MM_MIXM_CONTROL_CHANGE

# ---------------------------------------------------------------------------
# Callback-типы
# ---------------------------------------------------------------------------
type
  WAVECALLBACK* = proc(hwo: HWAVEOUT, uMsg: UINT,
                       dwInstance, dwParam1, dwParam2: DWORD_PTR) {.stdcall.}
  WAVEIN_CALLBACK* = proc(hwi: HWAVEIN, uMsg: UINT,
                          dwInstance, dwParam1, dwParam2: DWORD_PTR) {.stdcall.}
  MIDICALLBACK*  = proc(hmo: HMIDIOUT, uMsg: UINT,
                        dwInstance, dwParam1, dwParam2: DWORD_PTR) {.stdcall.}
  MIDIIN_CALLBACK* = proc(hmi: HMIDIIN, wMsg: UINT,
                          dwInstance, dwParam1, dwParam2: DWORD_PTR) {.stdcall.}
  MIXERCALLBACK* = proc(hmxobj: HMIXEROBJ, uMsg, dwInstance: UINT) {.stdcall.}









# =============================================================================
#  winTypes_UxTheme_addon.nim
#  ДОПОЛНЕНИЕ к winTypes.nim — типы, структуры и константы для UxTheme API
# =============================================================================


# =============================================================================
#  БАЗОВЫЕ ДЕСКРИПТОРЫ
# =============================================================================
type
  # [dup] HTHEME*        = int   ## непрозрачный дескриптор темы
  HPAINTBUFFER*  = int   ## дескриптор буфера буферизованного рисования
  HANIMATIONBUFFER* = int ## дескриптор буфера анимации


# =============================================================================
#  THEMESIZE — запрашиваемый вид размера элемента
# =============================================================================
type
  THEMESIZE* = distinct int32

const
  TS_MIN*  = THEMESIZE(0)   ## минимальный размер
  TS_TRUE* = THEMESIZE(1)   ## истинный (native) размер
  TS_DRAW* = THEMESIZE(2)   ## размер, пригодный для отрисовки


# =============================================================================
#  PROPERTYORIGIN — источник свойства темы (GetThemePropertyOrigin)
# =============================================================================
type
  PROPERTYORIGIN* = distinct int32

const
  PO_STATE*   = PROPERTYORIGIN(0)   ## из состояния части
  PO_PART*    = PROPERTYORIGIN(1)   ## из части
  PO_CLASS*   = PROPERTYORIGIN(2)   ## из класса
  PO_GLOBAL*  = PROPERTYORIGIN(3)   ## из глобальных настроек
  PO_NOTFOUND* = PROPERTYORIGIN(4)   ## не найдено


# =============================================================================
#  WINDOWTHEMEATTRIBUTETYPE — тип атрибута окна (SetWindowThemeAttribute)
# =============================================================================
type
  WINDOWTHEMEATTRIBUTETYPE* = distinct int32

const
  WTA_NONCLIENT* = WINDOWTHEMEATTRIBUTETYPE(1)

# Структура атрибута NC-области (передаётся в SetWindowThemeAttribute)
type
  WTA_OPTIONS* {.final, pure.} = object
    dwFlags* : DWORD   ## комбинация WTNCA_* флагов
    dwMask*  : DWORD   ## маска применяемых флагов

  PWTA_OPTIONS* = ptr WTA_OPTIONS

const
  WTNCA_NODRAWCAPTION* = 0x00000001'u32  ## не рисовать заголовок
  WTNCA_NODRAWICON*    = 0x00000002'u32  ## не рисовать иконку
  WTNCA_NOSYSMENU*     = 0x00000004'u32  ## не рисовать системное меню
  WTNCA_NOMIRRORHELP*  = 0x00000008'u32  ## не зеркалить кнопку помощи
  WTNCA_VALIDBITS*     = WTNCA_NODRAWCAPTION or WTNCA_NODRAWICON or
                          WTNCA_NOSYSMENU or WTNCA_NOMIRRORHELP


# =============================================================================
#  Флаги OpenThemeDataEx (OTD_*)
# =============================================================================
const
  OTD_FORCE_RECT_SIZING* = 0x00000001'u32  ## принудительно масштабировать
  OTD_NONCLIENT*         = 0x00000002'u32  ## открыть тему NC-области


# =============================================================================
#  Флаги SetThemeAppProperties / GetThemeAppProperties (STAP_*)
# =============================================================================
const
  STAP_ALLOW_NONCLIENT*  = 1'u32 shl 0   ## применять тему к NC-области
  STAP_ALLOW_CONTROLS*   = 1'u32 shl 1   ## применять тему к элементам управления
  STAP_ALLOW_WEBCONTENT* = 1'u32 shl 2   ## применять тему к веб-содержимому


# =============================================================================
#  Флаги DrawThemeParentBackgroundEx (DTPB_*)
# =============================================================================
const
  DTPB_WINDOWDC*          = 0x00000001'u32
  DTPB_USECTLCOLORSTATIC* = 0x00000002'u32
  DTPB_USEERASEBKGND*     = 0x00000004'u32


# =============================================================================
#  Флаги EnableThemeDialogTexture (ETDT_*)
# =============================================================================
const
  ETDT_DISABLE*        = 0x00000001'u32
  ETDT_ENABLE*         = 0x00000002'u32
  ETDT_USETABTEXTURE*  = 0x00000004'u32
  ETDT_USEAEROWIZARDTABTEXTURE* = 0x00000008'u32
  ETDT_ENABLETAB*      = ETDT_ENABLE or ETDT_USETABTEXTURE
  ETDT_ENABLEAEROWIZARDTAB* = ETDT_ENABLE or ETDT_USEAEROWIZARDTABTEXTURE
  ETDT_VALIDBITS*      = ETDT_DISABLE or ETDT_ENABLE or
                          ETDT_USETABTEXTURE or ETDT_USEAEROWIZARDTABTEXTURE


# =============================================================================
#  DTBGOPTS — расширенные опции DrawThemeBackgroundEx
# =============================================================================
const
  DTBG_CLIPRECT*       = 0x00000001'u32  ## использовать rcClip
  DTBG_DRAWSOLID*      = 0x00000002'u32  ## рисовать без прозрачности
  DTBG_OMITBORDER*     = 0x00000004'u32  ## не рисовать рамку
  DTBG_OMITCONTENT*    = 0x00000008'u32  ## не рисовать содержимое
  DTBG_COMPUTINGREGION* = 0x00000010'u32  ## внутренний флаг
  DTBG_MIRRORDC*       = 0x00000020'u32  ## зеркальный DC
  DTBG_NOMIRROR*       = 0x00000040'u32  ## запретить зеркалирование

type
  DTBGOPTS* {.final, pure.} = object
    dwSize*  : DWORD   ## sizeof(DTBGOPTS)
    dwFlags* : DWORD   ## комбинация DTBG_* флагов
    rcClip*  : RECT    ## прямоугольник отсечения (если DTBG_CLIPRECT)

  PDTBGOPTS* = ptr DTBGOPTS


# =============================================================================
#  DTTOPTS — расширенные опции DrawThemeTextEx
# =============================================================================
const
  DTT_TEXTCOLOR*     = 1'u32 shl 0   ## использовать crText
  DTT_BORDERCOLOR*   = 1'u32 shl 1   ## использовать crBorder
  DTT_SHADOWCOLOR*   = 1'u32 shl 2   ## использовать crShadow
  DTT_SHADOWTYPE*    = 1'u32 shl 3   ## использовать iTextShadowType
  DTT_SHADOWOFFSET*  = 1'u32 shl 4   ## использовать ptShadowOffset
  DTT_BORDERSIZE*    = 1'u32 shl 5   ## использовать iBorderSize
  DTT_FONTPROP*      = 1'u32 shl 6   ## использовать iFontPropId
  DTT_COLORPROP*     = 1'u32 shl 7   ## использовать iColorPropId
  DTT_STATEID*       = 1'u32 shl 8   ## использовать iStateId
  DTT_CALCRECT*      = 1'u32 shl 9   ## только вычислить размер (не рисовать)
  DTT_APPLYOVERLAY*  = 1'u32 shl 10  ## применить наложение
  DTT_GLOWSIZE*      = 1'u32 shl 11  ## использовать iGlowSize
  DTT_CALLBACK*      = 1'u32 shl 12  ## использовать pfnDrawTextCallback
  DTT_COMPOSITED*    = 1'u32 shl 13  ## рисовать через GDI+ (стекло)
  DTT_VALIDBITS*     = DTT_TEXTCOLOR or DTT_BORDERCOLOR or DTT_SHADOWCOLOR or
                        DTT_SHADOWTYPE or DTT_SHADOWOFFSET or DTT_BORDERSIZE or
                        DTT_FONTPROP or DTT_COLORPROP or DTT_STATEID or
                        DTT_CALCRECT or DTT_APPLYOVERLAY or DTT_GLOWSIZE or
                        DTT_COMPOSITED

# Тип теневого эффекта текста
const
  TST_NONE*      = 0'i32
  TST_SINGLE*    = 1'i32
  TST_CONTINUOUS* = 2'i32

# Прототип callback для DrawThemeTextEx
type
  DTT_CALLBACK_PROC* = proc(
    hdc    : HDC,
    pszText: LPWSTR,
    cchText: int32,
    prc    : ptr RECT,
    dwFlags: DWORD,
    lParam : LPARAM
  ): int32 {.stdcall.}

type
  DTTOPTS* {.final, pure.} = object
    dwSize*              : DWORD             ## sizeof(DTTOPTS)
    dwFlags*             : DWORD             ## комбинация DTT_* флагов
    crText*              : COLORREF          ## цвет текста
    crBorder*            : COLORREF          ## цвет рамки текста
    crShadow*            : COLORREF          ## цвет тени
    iTextShadowType*     : int32             ## TST_*
    ptShadowOffset*      : POINT             ## смещение тени
    iBorderSize*         : int32             ## толщина рамки текста
    iFontPropId*         : int32             ## свойство шрифта
    iColorPropId*        : int32             ## свойство цвета
    iStateId*            : int32             ## ID состояния
    fApplyOverlay*       : BOOL              ## применить наложение
    iGlowSize*           : int32             ## радиус свечения
    pfnDrawTextCallback* : DTT_CALLBACK_PROC ## callback
    lParam*              : LPARAM            ## параметр callback

  PDTTOPTS* = ptr DTTOPTS


# =============================================================================
#  INTLIST — массив целых чисел для GetThemeIntList
# =============================================================================
const
  MAX_INTLIST_COUNT* = 402

type
  INTLIST* {.final, pure.} = object
    iValueCount*: int32
    iValues*    : array[MAX_INTLIST_COUNT, int32]

  PINTLIST* = ptr INTLIST


# =============================================================================
#  Буферизованное рисование: форматы буфера (BP_BUFFERFORMAT)
# =============================================================================
type
  BP_BUFFERFORMAT* = distinct int32

const
  BPBF_COMPATIBLEBITMAP* = BP_BUFFERFORMAT(0)  ## совместимый битмап
  BPBF_DIB*              = BP_BUFFERFORMAT(1)  ## DIB (top-down)
  BPBF_TOPDOWNDIB*       = BP_BUFFERFORMAT(2)  ## DIB top-down
  BPBF_TOPDOWNMONODIB*   = BP_BUFFERFORMAT(3)  ## монохромный DIB


# =============================================================================
#  BP_PAINTPARAMS — параметры BeginBufferedPaint
# =============================================================================
const
  BPPF_ERASE*          = 0x0001'u32  ## очистить буфер перед рисованием
  BPPF_NOCLIP*         = 0x0002'u32  ## не применять отсечение
  BPPF_NONCLIENT*      = 0x0004'u32  ## рисовать в NC-области

type
  BP_PAINTPARAMS* {.final, pure.} = object
    cbSize*    : DWORD    ## sizeof(BP_PAINTPARAMS)
    dwFlags*   : DWORD    ## комбинация BPPF_* флагов
    prcExclude*: ptr RECT ## прямоугольник исключения (или nil)
    pBlendFunction*: ptr BLENDFUNCTION ## параметры смешивания (или nil)

  PBP_PAINTPARAMS* = ptr BP_PAINTPARAMS


# =============================================================================
#  BP_ANIMATIONPARAMS — параметры BeginBufferedAnimation
# =============================================================================
type
  BP_ANIMATIONSTYLE* = distinct int32

const
  BPAS_NONE*   = BP_ANIMATIONSTYLE(0)
  BPAS_LINEAR* = BP_ANIMATIONSTYLE(1)
  BPAS_CUBIC*  = BP_ANIMATIONSTYLE(2)
  BPAS_SINE*   = BP_ANIMATIONSTYLE(3)

type
  BP_ANIMATIONPARAMS* {.final, pure.} = object
    cbSize*    : DWORD            ## sizeof(BP_ANIMATIONPARAMS)
    dwFlags*   : DWORD            ## зарезервировано, 0
    style*     : BP_ANIMATIONSTYLE
    dwDuration*: DWORD            ## длительность анимации в мс

  PBP_ANIMATIONPARAMS* = ptr BP_ANIMATIONPARAMS



# =============================================================================
#  RGBQUAD — пиксель DIB (GetBufferedPaintBits)
#  (может уже быть в winTypes.nim — проверьте перед вставкой)
# =============================================================================
when not declared(RGBQUAD):
  type PRGBQUAD* = ptr RGBQUAD


# =============================================================================
#  Идентификаторы свойств темы (TMT_* — Theme Metric/Type)
#  Наиболее используемые; полный список см. vssym32.h из Windows SDK
# =============================================================================
const
  # Системные цвета
  TMT_SCROLLBAR*           = 1
  TMT_BACKGROUND*          = 2
  TMT_ACTIVECAPTION*       = 3
  TMT_INACTIVECAPTION*     = 4
  TMT_MENU*                = 5
  TMT_WINDOW*              = 6
  TMT_WINDOWFRAME*         = 7
  TMT_MENUTEXT*            = 8
  TMT_WINDOWTEXT*          = 9
  TMT_CAPTIONTEXT*         = 10
  TMT_ACTIVEBORDER*        = 11
  TMT_INACTIVEBORDER*      = 12
  TMT_APPWORKSPACE*        = 13
  TMT_HIGHLIGHT*           = 14
  TMT_HIGHLIGHTTEXT*       = 15
  TMT_BTNFACE*             = 16
  TMT_BTNSHADOW*           = 17
  TMT_GRAYTEXT*            = 18
  TMT_BTNTEXT*             = 19
  TMT_INACTIVECAPTIONTEXT* = 20
  TMT_BTNHIGHLIGHT*        = 21
  TMT_DKSHADOW3D*          = 22
  TMT_LIGHT3D*             = 23
  TMT_INFOTEXT*            = 24
  TMT_INFOBK*              = 25
  TMT_BUTTONALTERNATEFACE* = 26
  TMT_HOTTRACKING*         = 27
  TMT_GRADIENTACTIVECAPTION*   = 28
  TMT_GRADIENTINACTIVECAPTION* = 29
  TMT_MENUHILIGHT*         = 30
  TMT_MENUBAR*             = 31

  # Системные размеры
  TMT_SCROLLBARWIDTH*  = 176
  TMT_SCROLLBARHEIGHT* = 177
  TMT_CAPTIONBARWIDTH* = 178
  TMT_CAPTIONBARHEIGHT* = 179
  TMT_SMCAPTIONBARWIDTH*  = 180
  TMT_SMCAPTIONBARHEIGHT* = 181
  TMT_MENUBARWIDTH*    = 182
  TMT_MENUBARHEIGHT*   = 183
  TMT_PADDEDBORDERWIDTH* = 184

  # Системные булевы
  TMT_FLATMENUS*       = 1001

  # Системные строки
  TMT_CSSNAME*         = 1401
  TMT_XMLNAME*         = 1402
  TMT_LASTUPDATED*     = 1403
  TMT_ALIAS*           = 1404

  # Системные шрифты
  TMT_CAPTIONFONT*     = 801
  TMT_SMALLCAPTIONFONT* = 802
  TMT_MENUFONT*        = 803
  TMT_STATUSFONT*      = 804
  TMT_MSGBOXFONT*      = 805
  TMT_ICONTITLEFONT*   = 806
  TMT_HEADING1FONT*    = 807
  TMT_HEADING2FONT*    = 808
  TMT_BODYFONT*        = 809

  # Часто используемые свойства частей/состояний
  TMT_BORDERCOLOR*     = 3801
  TMT_FILLCOLOR*       = 3802
  TMT_TEXTCOLOR*       = 3803
  TMT_EDGELIGHTCOLOR*  = 3804
  TMT_EDGEHIGHLIGHTCOLOR* = 3805
  TMT_EDGESHADOWCOLOR* = 3806
  TMT_EDGEDKSHADOWCOLOR* = 3807
  TMT_EDGEFILLCOLOR*   = 3808
  TMT_TRANSPARENTCOLOR* = 3809
  TMT_GRADIENTCOLOR1*  = 3810
  TMT_GRADIENTCOLOR2*  = 3811
  TMT_GRADIENTCOLOR3*  = 3812
  TMT_GRADIENTCOLOR4*  = 3813
  TMT_GRADIENTCOLOR5*  = 3814
  TMT_SHADOWCOLOR*     = 3815
  TMT_GLOWCOLOR*       = 3816
  TMT_TEXTBORDERCOLOR* = 3817
  TMT_TEXTSHADOWCOLOR* = 3818
  TMT_GLYPHTEXTCOLOR*  = 3819
  TMT_GLYPHTRANSPARENTCOLOR* = 3820
  TMT_FILLCOLORHINT*   = 3821
  TMT_BORDERCOLORHINT* = 3822
  TMT_ACCENTCOLORHINT* = 3823
  TMT_TEXTCOLORHINT*   = 3824
  TMT_HEADING1TEXTCOLOR* = 3825
  TMT_HEADING2TEXTCOLOR* = 3826
  TMT_BODYTEXTCOLOR*   = 3827

  # Метрики рисования
  TMT_BORDERSIZE*      = 4601
  TMT_ROUNDCORNERWIDTH*  = 4602
  TMT_ROUNDCORNERHEIGHT* = 4603
  TMT_GRADIENTRATIO1*  = 4604
  TMT_GRADIENTRATIO2*  = 4605
  TMT_GRADIENTRATIO3*  = 4606
  TMT_GRADIENTRATIO4*  = 4607
  TMT_GRADIENTRATIO5*  = 4608
  TMT_PROGRESSCHUNKSIZE* = 4609
  TMT_PROGRESSSPACESIZE* = 4610
  TMT_SATURATION*      = 4611
  TMT_TEXTBORDERSIZE*  = 4612
  TMT_ALPHATHRESHOLD*  = 4613
  TMT_WIDTH*           = 4614
  TMT_HEIGHT*          = 4615
  TMT_GLYPHINDEX*      = 4616
  TMT_TRUESIZESTRETCHMARK* = 4617
  TMT_NONCLIENTSIZEVALUE*  = 4618
  TMT_SCALEDBACKGROUNDDUETODPI* = 4619

  # Поля и прямоугольники
  TMT_SIZINGMARGINS*   = 3601
  TMT_CONTENTMARGINS*  = 3602
  TMT_CAPTIONMARGINS*  = 3603

  # Шрифт элемента
  TMT_FONT*            = 4401

  # Булевы свойства элементов
  TMT_TRANSPARENT*     = 2201
  TMT_AUTOSIZE*        = 2202
  TMT_BORDERONLY*      = 2203
  TMT_COMPOSITED*      = 2204
  TMT_BGFILL*          = 2205
  TMT_GLYPHONLY*       = 2206
  TMT_ALWAYSSHOWSIZINGBAR* = 2207
  TMT_MIRRORIMAGE*     = 2208
  TMT_UNIFORMSIZING*   = 2209
  TMT_INTEGRALSIZING*  = 2210
  TMT_SOURCESHRINK*    = 2211
  TMT_DRAWBORDERS*     = 2212
  TMT_NOETCHEDEFFECT*  = 2213
  TMT_TEXTAPPLYOVERLAY* = 2214
  TMT_TEXTGLOW*        = 2215
  TMT_TEXTITALIC*      = 2216
  TMT_COMPOSITEDOPAQUE* = 2217
  TMT_LOCALIZEDMIRRORIMAGE* = 2218

  # Перечисления свойств рисования
  TMT_BGTYPE*          = 4001   # BGTYPE enum
  TMT_BORDERTYPE*      = 4002   # BORDERTYPE enum
  TMT_FILLTYPE*        = 4003   # FILLTYPE enum
  TMT_SIZINGTYPE*      = 4004   # SIZINGTYPE enum
  TMT_HALIGN*          = 4005   # HALIGN enum
  TMT_CONTENTALIGNMENT* = 4006   # CONTENTALIGNMENT enum
  TMT_VALIGN*          = 4007   # VALIGN enum
  TMT_OFFSETTYPE*      = 4008   # OFFSETTYPE enum
  TMT_ICONEFFECT*      = 4009   # ICONEFFECT enum
  TMT_TEXTSHADOWTYPE*  = 4010   # TEXTSHADOWTYPE enum
  TMT_IMAGELAYOUT*     = 4011   # IMAGELAYOUT enum
  TMT_GLYPHTYPE*       = 4012   # GLYPHTYPE enum
  TMT_IMAGESELECTTYPE* = 4013   # IMAGESELECTTYPE enum
  TMT_GLYPHFONTSIZINGTYPE* = 4014
  TMT_TRUESIZESCALINGTYPE* = 4015

  # Строки
  TMT_TEXT*            = 3001

  # Имена файлов
  TMT_IMAGEFILE*       = 3001  # совпадает по историческим причинам
  TMT_IMAGEFILE1*      = 3002
  TMT_IMAGEFILE2*      = 3003
  TMT_IMAGEFILE3*      = 3004
  TMT_IMAGEFILE4*      = 3005
  TMT_IMAGEFILE5*      = 3006
  TMT_STOCKIMAGEFILE*  = 3007
  TMT_GLYPHIMAGEFILE*  = 3008

  # Длительности анимации
  TMT_TRANSITIONDURATIONS* = 6000


# =============================================================================
#  Перечисления свойств фона (BGTYPE, BORDERTYPE, SIZINGTYPE и др.)
# =============================================================================
const
  # BGTYPE
  BT_IMAGEFILE*    = 0
  BT_BORDERFILL*   = 1
  BT_NONE*         = 2

  # BORDERTYPE
  BDR_RECT*        = 0
  BDR_ROUNDRECT*   = 1
  BDR_ELLIPSE*     = 2

  # FILLTYPE
  FT_SOLID*        = 0
  FT_VERTGRADIENT* = 1
  FT_HORZGRADIENT* = 2
  FT_RADIALGRADIENT* = 3
  FT_TILEIMAGE*    = 4

  # SIZINGTYPE
  ST_TRUESIZE*     = 0
  ST_STRETCH*      = 1
  ST_TILE*         = 2

  # HALIGN
  HA_LEFT*         = 0
  HA_CENTER*       = 1
  HA_RIGHT*        = 2

  # VALIGN
  VA_TOP*          = 0
  VA_CENTER*       = 1
  VA_BOTTOM*       = 2

  # OFFSETTYPE
  OT_TOPLEFT*      = 0
  OT_TOPRIGHT*     = 1
  OT_TOPMIDDLE*    = 2
  OT_BOTTOMLEFT*   = 3
  OT_BOTTOMRIGHT*  = 4
  OT_BOTTOMMIDDLE* = 5
  OT_MIDDLELEFT*   = 6
  OT_MIDDLERIGHT*  = 7
  OT_LEFTOFCAPTION* = 8
  OT_RIGHTOFCAPTION* = 9
  OT_LEFTOFLASTBUTTON* = 10
  OT_RIGHTOFLASTBUTTON* = 11
  OT_ABOVELASTBUTTON* = 12
  OT_BELOWLASTBUTTON* = 13

  # GLYPHTYPE
  GT_NONE*         = 0
  GT_IMAGEGLYPH*   = 1
  GT_FONTGLYPH*    = 2

  # IMAGELAYOUT
  IL_VERTICAL*     = 0
  IL_HORIZONTAL*   = 1

  # ICONEFFECT
  ICE_NONE*        = 0
  ICE_GLOW*        = 1
  ICE_SHADOW*      = 2
  ICE_PULSE*       = 3
  ICE_ALPHA*       = 4


  # IMAGESELECTTYPE
  IST_NONE*        = 0
  IST_SIZE*        = 1
  IST_DPI*         = 2


# =============================================================================
#  Константы для HitTestThemeBackground (опции)
# =============================================================================
const
  HTTB_BACKGROUNDSEG*          = 0x0000'u32
  HTTB_FIXEDBORDER*            = 0x0002'u32
  HTTB_CAPTION*                = 0x0004'u32
  HTTB_RESIZINGBORDER_LEFT*    = 0x0010'u32
  HTTB_RESIZINGBORDER_TOP*     = 0x0020'u32
  HTTB_RESIZINGBORDER_RIGHT*   = 0x0040'u32
  HTTB_RESIZINGBORDER_BOTTOM*  = 0x0080'u32
  HTTB_RESIZINGBORDER*         = HTTB_RESIZINGBORDER_LEFT or
                                   HTTB_RESIZINGBORDER_TOP or
                                   HTTB_RESIZINGBORDER_RIGHT or
                                   HTTB_RESIZINGBORDER_BOTTOM
  HTTB_SIZINGTEMPLATE*         = 0x0100'u32
  HTTB_SYSTEMSIZINGMARGINS*    = 0x0200'u32


# =============================================================================
#  GetThemeBitmap — флаги (GBF_*)
# =============================================================================
const
  GBF_DIRECT*    = 0x00000001'u32  ## прямая ссылка на битмап темы
  GBF_COPY*      = 0x00000002'u32  ## вернуть копию
  GBF_VALIDBITS* = GBF_DIRECT or GBF_COPY


# =============================================================================
#  Часто используемые идентификаторы документации тем (GetThemeDocumentationProperty)
# =============================================================================
const
  SZ_THDOCPROP_DISPLAYNAME*   = "DisplayName"
  SZ_THDOCPROP_TOOLTIP*       = "ToolTip"
  SZ_THDOCPROP_AUTHOR*        = "Author"
  SZ_THDOCPROP_CANONICALNAME* = "CanonicalName"










# =============================================================================
# winTypes_sock_addon.nim
# ДОПОЛНЕНИЕ к winTypes.nim — типы, структуры и константы для Winsock2
# Покрывает: winsock2.h, ws2def.h, ws2tcpip.h, mswsock.h, qos.h
# =============================================================================

# -----------------------------------------------------------------------------
# Базовые типы сокетов
# -----------------------------------------------------------------------------
type
  SOCKLEN_T*     = cint
  SAFamily_t*    = cushort



# -----------------------------------------------------------------------------
# Семейства адресов (Address Families / Protocol Families)
# -----------------------------------------------------------------------------
const
  AF_UNIX*        = 1
  AF_IMPLINK*     = 3
  AF_PUP*         = 4
  AF_CHAOS*       = 5
  AF_NS*          = 6
  AF_IPX*         = AF_NS
  AF_ISO*         = 7
  AF_OSI*         = AF_ISO
  AF_ECMA*        = 8
  AF_DATAKIT*     = 9
  AF_CCITT*       = 10
  AF_SNA*         = 11
  AF_DECnet*      = 12
  AF_DLI*         = 13
  AF_LAT*         = 14
  AF_HYLINK*      = 15
  AF_APPLETALK*   = 16
  AF_NETBIOS*     = 17
  AF_VOICEVIEW*   = 18
  AF_FIREFOX*     = 19
  AF_UNKNOWN1*    = 20
  AF_BAN*         = 21
  AF_ATM*         = 22
  AF_CLUSTER*     = 24
  AF_12844*       = 25
  AF_IRDA*        = 26
  AF_NETDES*      = 28
  AF_TCNPROCESS*  = 29
  AF_TCNMESSAGE*  = 30
  AF_ICLFXBM*     = 31
  AF_LINK*        = 33
  AF_HYPERV*      = 34
  AF_MAX*         = 35

  PF_UNSPEC*      = AF_UNSPEC
  PF_UNIX*        = AF_UNIX
  PF_INET*        = AF_INET
  PF_IPX*         = AF_IPX
  PF_APPLETALK*   = AF_APPLETALK
  PF_INET6*       = AF_INET6
  PF_BTH*         = AF_BTH

# -----------------------------------------------------------------------------
# Типы сокетов (Socket Types)
# -----------------------------------------------------------------------------
const
  SOCK_RDM*       = 4   ## Надёжная доставка датаграмм


# -----------------------------------------------------------------------------
# Протоколы (IPPROTO_*)
# -----------------------------------------------------------------------------
const
  IPPROTO_HOPOPTS*  = 0    ## IPv6 Hop-by-Hop options
  # [dup] IPPROTO_ICMP*     = 1
  IPPROTO_IGMP*     = 2
  IPPROTO_GGP*      = 3
  IPPROTO_IPV4*     = 4
  IPPROTO_ST*       = 5
  IPPROTO_CBT*      = 7
  IPPROTO_EGP*      = 8
  IPPROTO_IGP*      = 9
  IPPROTO_PUP*      = 12
  IPPROTO_IDP*      = 22
  IPPROTO_RDP*      = 27
  IPPROTO_ROUTING*  = 43   ## IPv6 Routing header
  IPPROTO_FRAGMENT* = 44   ## IPv6 fragmentation header
  IPPROTO_ESP*      = 50   ## Encapsulating security payload
  IPPROTO_AH*       = 51   ## Authentication header
  IPPROTO_NONE*     = 59   ## IPv6 no next header
  IPPROTO_DSTOPTS*  = 60   ## IPv6 Destination options
  IPPROTO_ND*       = 77
  IPPROTO_ICLFXBM*  = 78
  IPPROTO_PIM*      = 103
  IPPROTO_PGM*      = 113
  IPPROTO_L2TP*     = 115
  IPPROTO_SCTP*     = 132
  IPPROTO_RAW*      = 255
  IPPROTO_MAX*      = 256
  IPPROTO_RESERVED_RAW*  = 257
  IPPROTO_RESERVED_IPSEC*     = 258
  IPPROTO_RESERVED_IPSECOFFLOAD* = 259
  IPPROTO_RESERVED_WNV*  = 260
  IPPROTO_RESERVED_MAX*  = 261

# -----------------------------------------------------------------------------
# Флаги опций сокета (SOL_SOCKET / SO_*)
# -----------------------------------------------------------------------------
const
  SO_DEBUG*            = 0x0001
  SO_ACCEPTCONN*       = 0x0002
  SO_DONTROUTE*        = 0x0010
  SO_BROADCAST*        = 0x0020
  SO_USELOOPBACK*      = 0x0040
  SO_OOBINLINE*        = 0x0100
  SO_SNDLOWAT*         = 0x1003
  SO_RCVLOWAT*         = 0x1004
  SO_BSP_STATE*        = 0x1009
  SO_GROUP_ID*         = 0x2001
  SO_GROUP_PRIORITY*   = 0x2002
  SO_MAX_MSG_SIZE*     = 0x2003
  SO_CONDITIONAL_ACCEPT* = 0x3002
  SO_PAUSE_ACCEPT*     = 0x3003
  SO_COMPARTMENT_ID*   = 0x3004
  SO_RANDOMIZE_PORT*   = 0x3005
  SO_PORT_SCALABILITY* = 0x3006
  SO_REUSE_UNICASTPORT* = 0x3007
  SO_REUSE_MULTICASTPORT* = 0x3008
  SO_ORIGINAL_DST*     = 0x300F

# -----------------------------------------------------------------------------
# Опции TCP (IPPROTO_TCP)
# -----------------------------------------------------------------------------
const
  TCP_NODELAY*           = 0x0001
  TCP_EXPEDITED_1122*    = 0x0002
  TCP_KEEPALIVE_OPT*         = 3
  TCP_MAXSEG*            = 4
  TCP_MAXRT*             = 5
  TCP_STDURG*            = 6
  TCP_NOURG*             = 7
  TCP_ATMARK*            = 8
  TCP_NOSYNRETRIES*      = 9
  TCP_TIMESTAMPS*        = 10
  TCP_OFFLOAD_PREFERENCE* = 11
  TCP_CONGESTION_ALGORITHM* = 12
  TCP_DELAY_FIN_ACK*     = 13
  TCP_MAXRTMS*           = 14
  TCP_FASTOPEN*          = 15
  TCP_KEEPCNT*           = 16
  TCP_KEEPINTVL*         = 17
  TCP_FAIL_CONNECT_ON_ICMP_ERROR* = 18
  TCP_ICMP_ERROR_INFO*   = 19

# -----------------------------------------------------------------------------
# Опции UDP (IPPROTO_UDP)
# -----------------------------------------------------------------------------
const
  UDP_NOCHECKSUM*        = 1
  UDP_CHECKSUM_COVERAGE* = 20
  UDP_SEND_MSG_SIZE*     = 2
  UDP_RECV_MAX_COALESCED_SIZE* = 3
  UDP_COALESCED_INFO*    = 3

# -----------------------------------------------------------------------------
# Опции IPv4 (IPPROTO_IP)
# -----------------------------------------------------------------------------
const
  IP_OPTIONS*            = 1
  IP_HDRINCL*            = 2
  IP_TOS*                = 3
  IP_TTL*                = 4
  IP_MULTICAST_IF*       = 9
  IP_MULTICAST_TTL*      = 10
  IP_MULTICAST_LOOP*     = 11
  IP_ADD_MEMBERSHIP*     = 12
  IP_DROP_MEMBERSHIP*    = 13
  IP_DONTFRAGMENT*       = 14
  IP_ADD_SOURCE_MEMBERSHIP*  = 15
  IP_DROP_SOURCE_MEMBERSHIP* = 16
  IP_BLOCK_SOURCE*       = 17
  IP_UNBLOCK_SOURCE*     = 18
  IP_PKTINFO*            = 19
  IP_HOPLIMIT*           = 21
  IP_RECVTTL*            = 21
  IP_RECEIVE_BROADCAST*  = 22
  IP_RECVIF*             = 24
  IP_RECVDSTADDR*        = 25
  IP_IFLIST*             = 28
  IP_ADD_IFLIST*         = 29
  IP_DEL_IFLIST*         = 30
  IP_UNICAST_IF*         = 31
  IP_RTHDR*              = 32
  IP_RECVRTHDR*          = 38
  IP_TCLASS*             = 39
  IP_RECVTCLASS*         = 40
  IP_RECVTOS*            = 40
  IP_ORIGINAL_ARRIVAL_IF* = 47
  IP_ECN*                = 50
  IP_PKTINFO_EX*         = 51
  IP_WFP_REDIRECT_RECORDS* = 60
  IP_WFP_REDIRECT_CONTEXT* = 70
  IP_MTU_DISCOVER*       = 71
  IP_MTU*                = 73
  IP_NRT_INTERFACE*      = 74
  IP_RECVERR*            = 75
  IP_USER_MTU*           = 76

# IPv4 MTU Discovery
const
  IP_PMTUDISC_NOT_SET*   = 0
  IP_PMTUDISC_DO*        = 1
  IP_PMTUDISC_DONT*      = 2
  IP_PMTUDISC_PROBE*     = 3
  IP_PMTUDISC_MAX*       = 4

# -----------------------------------------------------------------------------
# Опции IPv6 (IPPROTO_IPV6)
# -----------------------------------------------------------------------------
const
  IPV6_HOPOPTS*          = 1
  IPV6_HDRINCL*          = 2
  IPV6_UNICAST_HOPS*     = 4
  IPV6_MULTICAST_IF*     = 9
  IPV6_MULTICAST_HOPS*   = 10
  IPV6_MULTICAST_LOOP*   = 11
  IPV6_ADD_MEMBERSHIP*   = 12
  IPV6_DROP_MEMBERSHIP*  = 13
  IPV6_JOIN_GROUP*        = IPV6_ADD_MEMBERSHIP
  IPV6_LEAVE_GROUP*       = IPV6_DROP_MEMBERSHIP
  IPV6_DONTFRAG*         = 14
  IPV6_PKTINFO*          = 19
  IPV6_HOPLIMIT*         = 21
  IPV6_PROTECTION_LEVEL* = 23
  IPV6_RECVIF*           = 24
  IPV6_RECVDSTADDR*      = 25
  IPV6_CHECKSUM*         = 26
  IPV6_V6ONLY*           = 27
  IPV6_IFLIST*           = 28
  IPV6_ADD_IFLIST*       = 29
  IPV6_DEL_IFLIST*       = 30
  IPV6_UNICAST_IF*       = 31
  IPV6_RTHDR*            = 32
  IPV6_RECVRTHDR*        = 38
  IPV6_TCLASS*           = 39
  IPV6_RECVTCLASS*       = 40
  IPV6_ECN*              = 50
  IPV6_PKTINFO_EX*       = 51
  IPV6_WFP_REDIRECT_RECORDS* = 60
  IPV6_WFP_REDIRECT_CONTEXT* = 70
  IPV6_MTU_DISCOVER*     = 71
  IPV6_MTU*              = 72
  IPV6_NRT_INTERFACE*    = 74
  IPV6_RECVERR*          = 75
  IPV6_USER_MTU*         = 76

  IPV6_PROTECTION_LEVEL_UNRESTRICTED* = 10
  IPV6_PROTECTION_LEVEL_EDGERESTRICTED* = 20
  IPV6_PROTECTION_LEVEL_RESTRICTED* = 30

# -----------------------------------------------------------------------------
# Флаги send/recv
# -----------------------------------------------------------------------------
const
  MSG_OOB*          = 0x0001  ## Out-of-band данные
  MSG_PEEK*         = 0x0002  ## Не убирать из очереди
  MSG_DONTROUTE*    = 0x0004  ## Не маршрутизировать
  MSG_WAITALL*      = 0x0008  ## Ждать полного буфера
  MSG_PUSH_IMMEDIATE* = 0x0020
  MSG_PARTIAL*      = 0x8000  ## Частичный recv
  MSG_INTERRUPT*    = 0x10    ## Прерывание
  MSG_MAXIOVLEN*    = 16

# -----------------------------------------------------------------------------
# Коды ошибок Winsock (WSA*)
# -----------------------------------------------------------------------------
const
  WSABASEERR*              = 10000
  WSAEINTR*                = WSABASEERR + 4
  WSAEBADF*                = WSABASEERR + 9
  WSAEACCES*               = WSABASEERR + 13
  WSAEFAULT*               = WSABASEERR + 14
  WSAEINVAL*               = WSABASEERR + 22
  WSAEMFILE*               = WSABASEERR + 24
  WSAEPROTOTYPE*           = WSABASEERR + 41
  WSAENOPROTOOPT*          = WSABASEERR + 42
  WSAEPROTONOSUPPORT*      = WSABASEERR + 43
  WSAESOCKTNOSUPPORT*      = WSABASEERR + 44
  WSAEOPNOTSUPP*           = WSABASEERR + 45
  WSAEPFNOSUPPORT*         = WSABASEERR + 46
  WSAEAFNOSUPPORT*         = WSABASEERR + 47
  WSAENETDOWN*             = WSABASEERR + 50
  WSAENETRESET*            = WSABASEERR + 52
  WSAENOBUFS*              = WSABASEERR + 55
  WSAEISCONN*              = WSABASEERR + 56
  WSAETOOMANYREFS*         = WSABASEERR + 59
  WSAELOOP*                = WSABASEERR + 62
  WSAENAMETOOLONG*         = WSABASEERR + 63
  WSAEHOSTDOWN*            = WSABASEERR + 64
  WSAENOTEMPTY*            = WSABASEERR + 66
  WSAEPROCLIM*             = WSABASEERR + 67
  WSAEUSERS*               = WSABASEERR + 68
  WSAEDQUOT*               = WSABASEERR + 69
  WSAESTALE*               = WSABASEERR + 70
  WSAEREMOTE*              = WSABASEERR + 71
  WSASYSNOTREADY*          = WSABASEERR + 91
  WSAVERNOTSUPPORTED*      = WSABASEERR + 92
  WSANOTINITIALISED*       = WSABASEERR + 93
  WSAEDISCON*              = WSABASEERR + 101
  WSAENOMORE*              = WSABASEERR + 102
  WSAECANCELLED*           = WSABASEERR + 103
  WSAEINVALIDPROCTABLE*    = WSABASEERR + 104
  WSAEINVALIDPROVIDER*     = WSABASEERR + 105
  WSAEPROVIDERFAILEDINIT*  = WSABASEERR + 106
  WSASYSCALLFAILURE*       = WSABASEERR + 107
  WSASERVICE_NOT_FOUND*    = WSABASEERR + 108
  WSATYPE_NOT_FOUND*       = WSABASEERR + 109
  WSAEREFUSED*             = WSABASEERR + 112
  WSAHOST_NOT_FOUND*       = WSABASEERR + 1001
  WSATRY_AGAIN*            = WSABASEERR + 1002
  WSANO_RECOVERY*          = WSABASEERR + 1003
  WSANO_DATA*              = WSABASEERR + 1004
  WSA_QOS_RECEIVERS*       = WSABASEERR + 1005
  WSA_QOS_SENDERS*         = WSABASEERR + 1006
  WSA_QOS_NO_SENDERS*      = WSABASEERR + 1007
  WSA_QOS_NO_RECEIVERS*    = WSABASEERR + 1008
  WSA_QOS_REQUEST_CONFIRMED* = WSABASEERR + 1009
  WSA_QOS_ADMISSION_FAILURE* = WSABASEERR + 1010
  WSA_QOS_POLICY_FAILURE*  = WSABASEERR + 1011
  WSA_QOS_BAD_STYLE*       = WSABASEERR + 1012
  WSA_QOS_BAD_OBJECT*      = WSABASEERR + 1013
  WSA_QOS_TRAFFIC_CTRL_ERROR* = WSABASEERR + 1014
  WSA_QOS_GENERIC_ERROR*   = WSABASEERR + 1015
  WSA_QOS_ESERVICETYPE*    = WSABASEERR + 1016
  WSA_QOS_EFLOWSPEC*       = WSABASEERR + 1017
  WSA_QOS_EPROVSPECBUF*    = WSABASEERR + 1018
  WSA_QOS_EFILTERSTYLE*    = WSABASEERR + 1019
  WSA_QOS_EFILTERTYPE*     = WSABASEERR + 1020
  WSA_QOS_EFILTERCOUNT*    = WSABASEERR + 1021
  WSA_QOS_EOBJLENGTH*      = WSABASEERR + 1022
  WSA_QOS_EFLOWCOUNT*      = WSABASEERR + 1023
  WSA_QOS_EUNKOWNPSOBJ*    = WSABASEERR + 1024
  WSA_QOS_EPOLICYOBJ*      = WSABASEERR + 1025
  WSA_QOS_EFLOWDESC*       = WSABASEERR + 1026
  WSA_QOS_EPSFLOWSPEC*     = WSABASEERR + 1027
  WSA_QOS_EPSFILTERSPEC*   = WSABASEERR + 1028
  WSA_QOS_ESDMODEOBJ*      = WSABASEERR + 1029
  WSA_QOS_ESHAPERATEOBJ*   = WSABASEERR + 1030
  WSA_QOS_RESERVED_PETYPE* = WSABASEERR + 1031
  WSA_SECURE_HOST_NOT_FOUND* = WSABASEERR + 1032
  WSA_IPSEC_NAME_POLICY_ERROR* = WSABASEERR + 1033

# Специальные значения WSA
const
  WSA_IO_PENDING*       = 997   ## ERROR_IO_PENDING
  WSA_IO_INCOMPLETE*    = 996
  WSA_INVALID_HANDLE*   = 6
  WSA_INVALID_PARAMETER* = 87
  WSA_NOT_ENOUGH_MEMORY* = 8
  WSA_OPERATION_ABORTED* = 995
  WSA_WAIT_EVENT_0*     = 0'u32
  WSA_WAIT_IO_COMPLETION* = 0xC0'u32
  WSA_WAIT_TIMEOUT*     = 0x102'u32
  WSA_INFINITE*         = 0xFFFFFFFF'u32



# -----------------------------------------------------------------------------
# select() константы
# -----------------------------------------------------------------------------
const
  FD_SETSIZE* = 64

# -----------------------------------------------------------------------------
# WSAAsyncSelect / WSAEventSelect события
# -----------------------------------------------------------------------------
const
  FD_READ*         = 1'i32
  FD_WRITE*        = 2'i32
  FD_OOB*          = 4'i32
  FD_ACCEPT*       = 8'i32
  FD_CONNECT*      = 16'i32
  FD_CLOSE*        = 32'i32
  FD_QOS*          = 64'i32
  FD_GROUP_QOS*    = 128'i32
  FD_ROUTING_INTERFACE_CHANGE* = 256'i32
  FD_ADDRESS_LIST_CHANGE* = 512'i32
  FD_MAX_EVENTS*   = 10
  FD_ALL_EVENTS*   = 1023'i32

# -----------------------------------------------------------------------------
# WSAEVENT / WSAOVERLAPPED
# -----------------------------------------------------------------------------
const
  WSA_FLAG_OVERLAPPED*           = 0x01
  WSA_FLAG_MULTIPOINT_C_ROOT*    = 0x02
  WSA_FLAG_MULTIPOINT_C_LEAF*    = 0x04
  WSA_FLAG_MULTIPOINT_D_ROOT*    = 0x08
  WSA_FLAG_MULTIPOINT_D_LEAF*    = 0x10
  WSA_FLAG_ACCESS_SYSTEM_SECURITY* = 0x40
  WSA_FLAG_NO_HANDLE_INHERIT*    = 0x80
  WSA_FLAG_REGISTERED_IO*        = 0x100

# -----------------------------------------------------------------------------
# Типы и структуры
# -----------------------------------------------------------------------------
type
  SockaddrUn* {.pure.} = object  ## AF_UNIX
    sun_family*: int16
    sun_path*:   array[108, char]

  ## Устаревший — используется в старых API
  SockaddrAtm* {.pure.} = object
    satm_family*: uint16
    satm_number*: array[20, uint8]
    satm_blli*:   array[8, uint8]
    satm_bhli*:   array[8, uint8]

  Linger* {.pure.} = object
    l_onoff*:  uint16
    l_linger*: uint16

  Hostent* {.pure.} = object
    h_name*:      cstring
    h_aliases*:   cstringArray
    h_addrtype*:  int16
    h_length*:    int16
    h_addr_list*: ptr ptr uint8

  Servent* {.pure.} = object
    s_name*:    cstring
    s_aliases*: cstringArray
    s_port*:    int16
    s_proto*:   cstring

  Protoent* {.pure.} = object
    p_name*:    cstring
    p_aliases*: cstringArray
    p_proto*:   int16

  ## addrinfo / getaddrinfo
  AddrInfo* {.pure.} = object
    ai_flags*:     cint
    ai_family*:    cint
    ai_socktype*:  cint
    ai_protocol*:  cint
    ai_addrlen*:   uint32
    ai_canonname*: cstring
    ai_addr*:      ptr SOCKADDR
    ai_next*:      ptr AddrInfo

  ## Overlapped I/O
  WsaOverlapped* {.pure.} = object
    Internal*:     uint
    InternalHigh*: uint
    Offset*:       uint32
    OffsetHigh*:   uint32
    hEvent*:       HANDLE

  ## Событие (WSAEVENT = HANDLE)
  WsaEvent* = HANDLE

  ## Сетевые события
  WsaNetworkEvents* {.pure.} = object
    lNetworkEvents*: int32
    iErrorCode*:     array[FD_MAX_EVENTS, cint]

  ## WSAProtocolInfo
  WsaProtocolChain* {.pure.} = object
    ChainLen*:    cint
    ChainEntries*: array[7, uint32]

  WsaProtocolInfo* {.pure.} = object
    dwServiceFlags1*:   uint32
    dwServiceFlags2*:   uint32
    dwServiceFlags3*:   uint32
    dwServiceFlags4*:   uint32
    dwProviderFlags*:   uint32
    ProviderId*:        GUID
    dwCatalogEntryId*:  uint32
    ProtocolChain*:     WsaProtocolChain
    iVersion*:          cint
    iAddressFamily*:    cint
    iMaxSockAddr*:      cint
    iMinSockAddr*:      cint
    iSocketType*:       cint
    iProtocol*:         cint
    iProtocolMaxOffset*: cint
    iNetworkByteOrder*: cint
    iSecurityScheme*:   cint
    dwMessageSize*:     uint32
    dwProviderReserved*: uint32
    szProtocol*:        array[256, WCHAR]

  ## QOS FlowSpec
  FlowSpec* {.pure.} = object
    TokenRate*:          uint32
    TokenBucketSize*:    uint32
    PeakBandwidth*:      uint32
    Latency*:            uint32
    DelayVariation*:     uint32
    ServiceType*:        uint32
    MaxSduSize*:         uint32
    MinimumPolicedSize*: uint32

  QosStruct* {.pure.} = object
    SendingFlowspec*:   FlowSpec
    ReceivingFlowspec*: FlowSpec
    ProviderSpecific*:  WSABUF

  ## IpMreq — multicast IPv4
  IpMreq* {.pure.} = object
    imr_multiaddr*: IN_ADDR
    imr_interface*: IN_ADDR

  IpMreqSource* {.pure.} = object
    imr_multiaddr*:  IN_ADDR
    imr_sourceaddr*: IN_ADDR
    imr_interface*:  IN_ADDR

  ## IPv6 multicast
  Ipv6Mreq* {.pure.} = object
    ipv6mr_multiaddr*: IN6_ADDR
    ipv6mr_interface*: uint32

  ## In_pktinfo / In6_pktinfo
  InPktinfo* {.pure.} = object
    ipi_addr*:    IN_ADDR
    ipi_ifindex*: uint32

  In6Pktinfo* {.pure.} = object
    ipi6_addr*:    IN6_ADDR
    ipi6_ifindex*: uint32

  ## Completion routine callback
  WsaCompletionRoutine* = proc(
    dwError: uint32, cbTransferred: uint32,
    lpOverlapped: ptr WsaOverlapped, dwFlags: uint32) {.stdcall.}

  ## TransmitFile буфер
  TransmitFileBuffers* {.pure.} = object
    Head*:       pointer
    HeadLength*: uint32
    Tail*:       pointer
    TailLength*: uint32

  CsaddrInfo* {.pure.} = object
    LocalAddr*:  SOCKET_ADDRESS
    RemoteAddr*: SOCKET_ADDRESS
    iSocketType*: cint
    iProtocol*:   cint

  ## WSAQuerySet (для службы имён)
  WsaQuerySetA* {.pure.} = object
    dwSize*:                uint32
    lpszServiceInstanceName*: cstring
    lpServiceClassId*:      ptr GUID
    lpVersion*:             pointer
    lpszComment*:           cstring
    dwNameSpace*:           uint32
    lpNSProviderId*:        ptr GUID
    lpszContext*:           cstring
    dwNumberOfProtocols*:   uint32
    lpafpProtocols*:        pointer
    lpszQueryString*:       cstring
    dwNumberOfCsAddrs*:     uint32
    lpcsaBuffer*:           ptr CsaddrInfo
    dwOutputFlags*:         uint32
    lpBlob*:                pointer

  ## Зарегистрированный I/O (RIO) — Windows 8+
  RioBufferId*   = pointer
  RioCompletionQueue* = pointer
  RioRequestQueue*    = pointer
  RioExtensionFunctionTable* {.pure.} = object
    cbSize*: uint32
    ## Указатели на RIO функции заполняются через WSAIoctl(SIO_GET_MULTIPLE_EXTENSION_FUNCTION_POINTER)

# -----------------------------------------------------------------------------
# Константы addrinfo ai_flags
# -----------------------------------------------------------------------------
const
  AI_PASSIVE*      = 0x01
  AI_CANONNAME*    = 0x02
  AI_NUMERICHOST*  = 0x04
  AI_NUMERICSERV*  = 0x08
  AI_ALL*          = 0x0100
  AI_ADDRCONFIG*   = 0x0400
  AI_V4MAPPED*     = 0x0800
  AI_NON_AUTHORITATIVE* = 0x04000
  AI_SECURE*       = 0x08000
  AI_RETURN_PREFERRED_NAMES* = 0x010000
  AI_FQDN*         = 0x00020000
  AI_FILESERVER*   = 0x00040000
  AI_DISABLE_IDN_ENCODING* = 0x00080000
  AI_EXTENDED*     = 0x80000000'u32
  AI_RESOLUTION_HANDLE* = 0x40000000

# -----------------------------------------------------------------------------
# Специальные адреса
# -----------------------------------------------------------------------------
const
  INADDR_NONE*      = 0xFFFFFFFF'u32

  IN6ADDR_ANY_INIT*       = IN6_ADDR(Byte: [0u8,0,0,0, 0,0,0,0, 0,0,0,0, 0,0,0,0])
  IN6ADDR_LOOPBACK_INIT*  = IN6_ADDR(Byte: [0u8,0,0,0, 0,0,0,0, 0,0,0,0, 0,0,0,1])

  IPPORT_ECHO*       = 7'u16
  IPPORT_DISCARD*    = 9'u16
  IPPORT_SYSTAT*     = 11'u16
  IPPORT_DAYTIME*    = 13'u16
  IPPORT_NETSTAT*    = 15'u16
  IPPORT_FTP*        = 21'u16
  IPPORT_TELNET*     = 23'u16
  IPPORT_SMTP*       = 25'u16
  IPPORT_TIMESERVER* = 37'u16
  IPPORT_NAMESERVER* = 42'u16
  IPPORT_WHOIS*      = 43'u16
  IPPORT_MTP*        = 57'u16
  IPPORT_TFTP*       = 69'u16
  IPPORT_RJE*        = 77'u16
  IPPORT_FINGER*     = 79'u16
  IPPORT_TTYLINK*    = 87'u16
  IPPORT_SUPDUP*     = 95'u16
  IPPORT_EXECSERVER* = 512'u16
  IPPORT_LOGINSERVER* = 513'u16
  IPPORT_CMDSERVER*  = 514'u16
  IPPORT_EFSSERVER*  = 520'u16
  IPPORT_BIFFUDP*    = 512'u16
  IPPORT_WHOSERVER*  = 513'u16
  IPPORT_ROUTESERVER* = 520'u16
  IPPORT_RESERVED*   = 1024'u16
  IPPORT_HTTP*       = 80'u16
  IPPORT_HTTPS*      = 443'u16
  IPPORT_DNS*        = 53'u16

# -----------------------------------------------------------------------------
# WSAIoctl коды (SIO_*)
# -----------------------------------------------------------------------------
const
  IOC_UNIX*                = 0x00000000'u32
  IOC_WS2*                 = 0x08000000'u32
  IOC_PROTOCOL*            = 0x10000000'u32
  IOC_VENDOR*              = 0x18000000'u32

  SIO_ASSOCIATE_HANDLE*    = 0x88000001'u32
  SIO_ENABLE_CIRCULAR_QUEUEING* = 0x28000002'u32
  SIO_FIND_ROUTE*          = 0x48000003'u32
  SIO_FLUSH*               = 0x28000004'u32
  SIO_GET_BROADCAST_ADDRESS* = 0x48000005'u32
  SIO_GET_EXTENSION_FUNCTION_POINTER* = 0xC8000006'u32
  SIO_GET_QOS*             = 0xC8000007'u32
  SIO_GET_GROUP_QOS*       = 0xC8000008'u32
  SIO_MULTIPOINT_LOOPBACK* = 0x88000009'u32
  SIO_MULTICAST_SCOPE*     = 0x8800000A'u32
  SIO_SET_QOS*             = 0x8800000B'u32
  SIO_SET_GROUP_QOS*       = 0x8800000C'u32
  SIO_TRANSLATE_HANDLE*    = 0xC800000D'u32
  SIO_ROUTING_INTERFACE_QUERY* = 0xC8000014'u32
  SIO_ROUTING_INTERFACE_CHANGE* = 0x88000015'u32
  SIO_ADDRESS_LIST_QUERY*  = 0x48000016'u32
  SIO_ADDRESS_LIST_CHANGE* = 0x28000017'u32
  SIO_QUERY_TARGET_PNP_HANDLE* = 0x48000018'u32
  SIO_NSP_NOTIFY_CHANGE*   = 0x88000019'u32
  SIO_UDP_CONNRESET*       = 0x9800000C'u32
  SIO_UDP_NETRESET*        = 0x9800000F'u32
  SIO_SOCKET_CLOSE_NOTIFY* = 0x28000013'u32
  SIO_GET_MULTIPLE_EXTENSION_FUNCTION_POINTER* = 0xC800001C'u32
  SIO_TCP_INFO*            = 0xD8000027'u32
  SIO_KEEPALIVE_VALS*      = 0x98000004'u32
  SIO_BSP_HANDLE*          = 0x4800001B'u32
  SIO_BSP_HANDLE_SELECT*   = 0x4800001C'u32
  SIO_BSP_HANDLE_POLL*     = 0x4800001D'u32
  SIO_EXT_SELECT*          = 0xC8000026'u32
  SIO_EXT_POLL*            = 0xC8000028'u32
  SIO_EXT_SENDMSG*         = 0xC8000029'u32
  SIO_IDEAL_SEND_BACKLOG_QUERY* = 0x4800002B'u32
  SIO_IDEAL_SEND_BACKLOG_CHANGE* = 0x2800002C'u32
  SIO_QUERY_RSS_SCALABILITY_INFO* = 0x48000030'u32
  SIO_QUERY_WFP_CONNECTION_REDIRECT_RECORDS* = 0xC8000032'u32
  SIO_QUERY_WFP_CONNECTION_REDIRECT_CONTEXT* = 0xC8000033'u32
  SIO_SET_WFP_CONNECTION_REDIRECT_RECORDS*  = 0x88000034'u32
  SIO_TCP_SET_ICW*         = 0x88000035'u32
  SIO_TCP_SET_ACK_FREQUENCY* = 0x88000023'u32

# Специальные GUID для расширенных функций (WSAID_*)
# (используются с SIO_GET_EXTENSION_FUNCTION_POINTER)
# Нужны для AcceptEx, ConnectEx, DisconnectEx, TransmitFile, GetAcceptExSockaddrs, etc.

# WSAID_ACCEPTEX        = {b5367df1-cbac-11cf-95ca-00805f48a192}
# WSAID_CONNECTEX       = {25a207b9-ddf3-4660-8ee9-76e58c74063e}
# WSAID_DISCONNECTEX    = {7fda2e11-8630-436f-a031-f536a6eec157}
# WSAID_GETACCEPTEXSOCKADDRS = {b5367df2-cbac-11cf-95ca-00805f48a192}
# WSAID_TRANSMITFILE    = {b5367df0-cbac-11cf-95ca-00805f48a192}
# WSAID_TRANSMITPACKETS = {d9689da0-1f90-11d3-9971-00c04f68c876}
# WSAID_WSARECVMSG      = {f689d7c8-6f1f-436b-8a53-e54fe351c322}
# WSAID_WSASENDMSG      = {a441e712-754f-43ca-84a7-0dee44cf606d}
# WSAID_MULTIPLE_RIO    = {8509e081-96dd-4005-b165-9e2ee8c79e3f}

# -----------------------------------------------------------------------------
# TCP_INFO (Windows 10 1703+, через SIO_TCP_INFO)
# -----------------------------------------------------------------------------
type
  TcpInfoV0* {.pure.} = object
    State*:               uint32
    Mss*:                 uint32
    ConnectionTimeMs*:    uint64
    TimestampsEnabled*:   bool
    RttUs*:               uint32
    MinRttUs*:            uint32
    BytesInFlight*:       uint32
    Cwnd*:                uint32
    SndWnd*:              uint32
    RcvWnd*:              uint32
    RcvBuf*:              uint32
    BytesOut*:            uint64
    BytesIn*:             uint64
    BytesReordered*:      uint32
    BytesRetrans*:        uint32
    FastRetrans*:         uint32
    DupAcksIn*:           uint32
    TimeoutEpisodes*:     uint32
    SynRetrans*:          uint8

  TcpInfoV1* {.pure.} = object
    ## Все поля V0 плюс:
    State*:               uint32
    Mss*:                 uint32
    ConnectionTimeMs*:    uint64
    TimestampsEnabled*:   bool
    RttUs*:               uint32
    MinRttUs*:            uint32
    BytesInFlight*:       uint32
    Cwnd*:                uint32
    SndWnd*:              uint32
    RcvWnd*:              uint32
    RcvBuf*:              uint32
    BytesOut*:            uint64
    BytesIn*:             uint64
    BytesReordered*:      uint32
    BytesRetrans*:        uint32
    FastRetrans*:         uint32
    DupAcksIn*:           uint32
    TimeoutEpisodes*:     uint32
    SynRetrans*:          uint8
    ## Поля V1:
    SndLimTransRwin*:     uint32
    SndLimTimeRwin*:      uint32
    SndLimBytesRwin*:     uint64
    SndLimTransCwnd*:     uint32
    SndLimTimeCwnd*:      uint32
    SndLimBytesCwnd*:     uint64
    SndLimTransSnd*:      uint32
    SndLimTimeSnd*:       uint32
    SndLimBytesSnd*:      uint64

# -----------------------------------------------------------------------------
# TCP состояния (TcpInfoV0.State)
# -----------------------------------------------------------------------------
const
  TCPSTATE_CLOSED*      = 0
  TCPSTATE_LISTEN*      = 1
  TCPSTATE_SYN_SENT*    = 2
  TCPSTATE_SYN_RCVD*    = 3
  TCPSTATE_ESTABLISHED* = 4
  TCPSTATE_FIN_WAIT_1*  = 5
  TCPSTATE_FIN_WAIT_2*  = 6
  TCPSTATE_CLOSE_WAIT*  = 7
  TCPSTATE_CLOSING*     = 8
  TCPSTATE_LAST_ACK*    = 9
  TCPSTATE_TIME_WAIT*   = 10
  TCPSTATE_MAX*         = 11

# -----------------------------------------------------------------------------
# WSAKeepAlive (SIO_KEEPALIVE_VALS)
# -----------------------------------------------------------------------------
type
  TcpKeepalive* {.pure.} = object
    onoff*:    uint32
    keepalivetime*:     uint32
    keepaliveinterval*: uint32

# -----------------------------------------------------------------------------
# WSAProtocolInfo флаги
# -----------------------------------------------------------------------------
const
  XP1_CONNECTIONLESS*             = 0x00000001
  XP1_GUARANTEED_DELIVERY*        = 0x00000002
  XP1_GUARANTEED_ORDER*           = 0x00000004
  XP1_MESSAGE_ORIENTED*           = 0x00000008
  XP1_PSEUDO_STREAM*              = 0x00000010
  XP1_GRACEFUL_CLOSE*             = 0x00000020
  XP1_EXPEDITED_DATA*             = 0x00000040
  XP1_CONNECT_DATA*               = 0x00000080
  XP1_DISCONNECT_DATA*            = 0x00000100
  XP1_SUPPORT_BROADCAST*          = 0x00000200
  XP1_SUPPORT_MULTIPOINT*         = 0x00000400
  XP1_MULTIPOINT_CONTROL_PLANE*   = 0x00000800
  XP1_MULTIPOINT_DATA_PLANE*      = 0x00001000
  XP1_QOS_SUPPORTED*              = 0x00002000
  XP1_INTERRUPT*                  = 0x00004000
  XP1_UNI_SEND*                   = 0x00008000
  XP1_UNI_RECV*                   = 0x00010000
  XP1_IFS_HANDLES*                = 0x00020000
  XP1_PARTIAL_MESSAGE*            = 0x00040000
  XP1_SAN_SUPPORT_SDP*            = 0x00080000

  PFL_MULTIPLE_PROTO_ENTRIES*     = 0x00000001
  PFL_RECOMMENDED_PROTO_ENTRY*    = 0x00000002
  PFL_HIDDEN*                     = 0x00000004
  PFL_MATCHES_PROTOCOL_ZERO*      = 0x00000008
  PFL_NETWORKDIRECT_PROVIDER*     = 0x00000010
































# ============================================================
# Конвертеры: WideCString / WideCStringObj <-> LPCWSTR / LPWSTR
# ============================================================
converter wideCStringToLPCWSTR*(s: WideCString): LPCWSTR =
  if s == nil: nil else: cast[LPCWSTR](addr s[0])

converter wideCStringToLPWSTR*(s: WideCString): LPWSTR =
  if s == nil: nil else: cast[LPWSTR](addr s[0])

converter wideCStringObjToLPCWSTR*(s: WideCStringObj): LPCWSTR =
  cast[LPCWSTR](s[0].unsafeAddr)

converter wideCStringObjToLPWSTR*(s: WideCStringObj): LPWSTR =
  cast[LPWSTR](s[0].unsafeAddr)
