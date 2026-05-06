## =============================================================================
## libWin.nim
## Высокоуровневая библиотека вспомогательных функций и шаблонов для
## построения GUI на Windows 10 / Windows 11
##
## Соглашения по стилю:
##   - Всегда functionName(arg1, arg2) — точка только для полей структур
##   - Unicode (W-версии API) везде
##   - Все публичные символы помечены *
##
## Зависимости (низкоуровневые обёртки):
##   winTypes, libWinUser, libWinGdi, libWinKernel,
##   libWinShell, libWinComDlg, libWinComCtl,
##   libWinDwm, libWinUxTheme
## =============================================================================

import
  winTypes,
  libWinUser,
  libWinGdi,
  libWinKernel,
  libWinShell,
  libWinComDlg,
  libWinDwm,
  libWinUxTheme,
  libWinAdvApi

import strutils  # toHex, intToStr
import macros    # macro W


# =============================================================================
# Дополнительные константы и типы (не вошедшие в низкоуровневые обёртки)
# =============================================================================

const
  # GetSystemMetrics — индексы
  SM_CXSCREEN* = 0.INT   ## Ширина экрана в пикселях
  SM_CYSCREEN* = 1.INT   ## Высота экрана в пикселях

  # CW_USEDEFAULT — позиция/размер окна по умолчанию
  CW_USEDEFAULT* = 0x80000000'i32

  # Строковые имена классов стандартных элементов управления
  PROGRESS_CLASS*  = "msctls_progress32"
  TRACKBAR_CLASS*  = "msctls_trackbar32"
  STATUSCLASSNAME* = "msctls_statusbar32"
  TOOLTIPS_CLASS*  = "tooltips_class32"

  # DWM/DWMWCP — уже в winTypes.nim (строки 3988-4000, 10523-10544)
  # DWMWA_USE_IMMERSIVE_DARK_MODE, DWMWA_WINDOW_CORNER_PREFERENCE,
  # DWMWA_BORDER_COLOR, DWMWA_CAPTION_COLOR, DWMWA_TEXT_COLOR,
  # DWMWCP_DEFAULT, DWMWCP_DONOTROUND, DWMWCP_ROUND, DWMWCP_ROUNDSMALL
  # — не дублируем здесь

  # SystemParametersInfo
  SPI_GETNONCLIENTMETRICS* = 0x0029.UINT

  # Button check states
  BST_UNCHECKED* = 0.WPARAM
  BST_CHECKED*   = 1.WPARAM

  # WM_USER base (резерв на случай отсутствия в окружении)
  WM_USER_BASE* = 0x0400.UINT

when not declared(WM_USER):
  const WM_USER* = 0x0400.UINT

# NONCLIENTMETRICSW — структура для SystemParametersInfo(SPI_GETNONCLIENTMETRICS)
type
  NONCLIENTMETRICSW* {.pure.} = object
    cbSize*:             UINT
    iBorderWidth*:       INT
    iScrollWidth*:       INT
    iScrollHeight*:      INT
    iCaptionWidth*:      INT
    iCaptionHeight*:     INT
    lfCaptionFont*:      LOGFONTW
    iSmCaptionWidth*:    INT
    iSmCaptionHeight*:   INT
    lfSmCaptionFont*:    LOGFONTW
    iMenuWidth*:         INT
    iMenuHeight*:        INT
    lfMenuFont*:         LOGFONTW
    lfStatusFont*:       LOGFONTW
    lfMessageFont*:      LOGFONTW
    iPaddedBorderWidth*: INT


# =============================================================================
# Константы стандартных элементов управления
# (отсутствуют в низкоуровневых обёртках winTypes / libWin*)
# =============================================================================
const
  # ---- Button styles (BS_) --------------------------------------------------
  BS_PUSHBUTTON*      = 0x00000000.DWORD
  BS_DEFPUSHBUTTON*   = 0x00000001.DWORD
  BS_CHECKBOX*        = 0x00000002.DWORD
  BS_AUTOCHECKBOX*    = 0x00000003.DWORD
  BS_RADIOBUTTON*     = 0x00000004.DWORD
  BS_AUTORADIOBUTTON* = 0x00000009.DWORD
  BS_GROUPBOX*        = 0x00000007.DWORD
  BS_FLAT*            = 0x00008000.DWORD

  # ---- Button messages (BM_) ------------------------------------------------
  BM_GETCHECK*  = 0x00F0.UINT
  BM_SETCHECK*  = 0x00F1.UINT
  BM_GETSTATE*  = 0x00F2.UINT
  BM_SETSTATE*  = 0x00F3.UINT
  BM_SETSTYLE*  = 0x00F4.UINT
  BM_CLICK*     = 0x00F5.UINT

  # ---- Button check states (BST_) — объявлены выше в секции дополнений ------

  # ---- Edit styles (ES_) ----------------------------------------------------
  ES_LEFT*        = 0x00000000.DWORD
  ES_CENTER*      = 0x00000001.DWORD
  ES_RIGHT*       = 0x00000002.DWORD
  ES_MULTILINE*   = 0x00000004.DWORD
  ES_UPPERCASE*   = 0x00000008.DWORD
  ES_LOWERCASE*   = 0x00000010.DWORD
  ES_PASSWORD*    = 0x00000020.DWORD
  ES_AUTOVSCROLL* = 0x00000040.DWORD
  ES_AUTOHSCROLL* = 0x00000080.DWORD
  ES_NOHIDESEL*   = 0x00000100.DWORD
  ES_READONLY*    = 0x00000800.DWORD
  ES_WANTRETURN*  = 0x00001000.DWORD
  ES_NUMBER*      = 0x00002000.DWORD

  # ---- Edit messages (EM_) --------------------------------------------------
  EM_SETSEL*      = 0x00B1.UINT
  EM_REPLACESEL*  = 0x00C2.UINT
  EM_SETREADONLY* = 0x00CF.UINT
  EM_LIMITTEXT*   = 0x00C5.UINT
  EM_GETLINECOUNT* = 0x00BA.UINT
  EM_LINESCROLL*  = 0x00B6.UINT
  EM_SCROLLCARET* = 0x00B7.UINT

  # ---- Static (label) styles (SS_) ------------------------------------------
  SS_LEFT*          = 0x00000000.DWORD
  SS_CENTER*        = 0x00000001.DWORD
  SS_RIGHT*         = 0x00000002.DWORD
  SS_SIMPLE*        = 0x00000008.DWORD
  SS_LEFTNOWORDWRAP* = 0x0000000C.DWORD
  SS_NOPREFIX*      = 0x00000080.DWORD
  SS_ENDELLIPSIS*   = 0x00004000.DWORD

  # ---- ListBox styles (LBS_) ------------------------------------------------
  LBS_NOTIFY*           = 0x00000001.DWORD
  LBS_SORT*             = 0x00000002.DWORD
  LBS_NOREDRAW*         = 0x00000004.DWORD
  LBS_MULTIPLESEL*      = 0x00000008.DWORD
  LBS_EXTENDEDSEL*      = 0x00000800.DWORD
  LBS_NOINTEGRALHEIGHT* = 0x00000100.DWORD
  LBS_WANTKEYBOARDINPUT* = 0x00000400.DWORD

  # ---- ListBox messages (LB_) -----------------------------------------------
  LB_ADDSTRING*    = 0x0180.UINT
  LB_INSERTSTRING* = 0x0181.UINT
  LB_DELETESTRING* = 0x0182.UINT
  LB_RESETCONTENT* = 0x0184.UINT
  LB_GETCOUNT*     = 0x018B.UINT
  LB_GETCURSEL*    = 0x0188.UINT
  LB_SETCURSEL*    = 0x0186.UINT
  LB_GETTEXTLEN*   = 0x018A.UINT
  LB_GETTEXT*      = 0x0189.UINT
  LB_SETITEMDATA*  = 0x019A.UINT
  LB_GETITEMDATA*  = 0x0199.UINT
  LB_FINDSTRING*   = 0x018F.UINT
  LB_FINDSTRINGEXACT* = 0x01A2.UINT
  LB_GETSELCOUNT*  = 0x0190.UINT
  LB_GETSELITEMS*  = 0x0191.UINT

  # ---- ListBox notifications (LBN_) -----------------------------------------
  LBN_ERRSPACE*   = -2.INT
  LBN_SELCHANGE*  =  1.INT
  LBN_DBLCLK*     =  2.INT
  LBN_SELCANCEL*  =  3.INT
  LBN_SETFOCUS*   =  4.INT
  LBN_KILLFOCUS*  =  5.INT

  # ---- ComboBox styles (CBS_) ------------------------------------------------
  CBS_SIMPLE*       = 0x00000001.DWORD
  CBS_DROPDOWN*     = 0x00000002.DWORD
  CBS_DROPDOWNLIST* = 0x00000003.DWORD
  CBS_AUTOHSCROLL*  = 0x00000040.DWORD
  CBS_SORT*         = 0x00000100.DWORD
  CBS_HASSTRINGS*   = 0x00000200.DWORD
  CBS_NOINTEGRALHEIGHT* = 0x00000400.DWORD

  # ---- ComboBox messages (CB_) -----------------------------------------------
  CB_ADDSTRING*    = 0x0143.UINT
  CB_DELETESTRING* = 0x0144.UINT
  CB_RESETCONTENT* = 0x014B.UINT
  CB_GETCURSEL*    = 0x0147.UINT
  CB_SETCURSEL*    = 0x014E.UINT
  CB_GETLBTEXTLEN* = 0x0149.UINT
  CB_GETLBTEXT*    = 0x0148.UINT
  CB_GETCOUNT*     = 0x0146.UINT
  CB_FINDSTRING*   = 0x014C.UINT
  CB_FINDSTRINGEXACT* = 0x0158.UINT
  CB_INSERTSTRING* = 0x014A.UINT

  # ---- ComboBox notifications (CBN_) ----------------------------------------
  CBN_SELCHANGE*  = 1.INT
  CBN_DBLCLK*     = 2.INT
  CBN_SETFOCUS*   = 3.INT
  CBN_KILLFOCUS*  = 4.INT
  CBN_EDITCHANGE* = 5.INT
  CBN_EDITUPDATE* = 6.INT
  CBN_DROPDOWN*   = 7.INT
  CBN_CLOSEUP*    = 8.INT
  CBN_SELENDOK*   = 9.INT
  CBN_SELENDCANCEL* = 10.INT

  # ---- ScrollBar styles (SBS_) ----------------------------------------------
  SBS_HORZ*                    = 0x00000000.DWORD
  SBS_VERT*                    = 0x00000001.DWORD
  SBS_TOPALIGN*                = 0x00000002.DWORD
  SBS_BOTTOMALIGN*             = 0x00000004.DWORD
  SBS_SIZEGRIP*                = 0x00000010.DWORD

  # ---- Button/Edit/Static notifications ------------------------------------
  BN_CLICKED*     = 0.INT
  BN_DBLCLK*      = 5.INT
  EN_CHANGE*      = 0x0300.INT
  EN_UPDATE*      = 0x0400.INT
  EN_SETFOCUS*    = 0x0100.INT
  EN_KILLFOCUS*   = 0x0200.INT
  EN_MAXTEXT*     = 0x0501.INT
  STN_CLICKED*    = 0.INT
  STN_DBLCLK*     = 1.INT

  # ---- MessageBox extra buttons — уже в winTypes.nim, не дублируем ----------

  # ---- Common Dialog / BIF flags — уже в libWinComDlg.nim и winTypes.nim ----
  # OFN_*, CC_*, CF_*, BIF_* — объявлены в соответствующих модулях

  # WM_SETFONT / WM_GETFONT — уже в winTypes.nim, здесь не дублируем


# =============================================================================
# РАЗДЕЛ 1. Перекодирование строк  (UTF-8 ↔ UTF-16)
# Реализовано через WinAPI MultiByteToWideChar / WideCharToMultiByte,
# без зависимости от std/unicode.
# =============================================================================

# CP_UTF8 = 65001 объявлен в winTypes.nim

proc toWide*(s: string): seq[Utf16Char] =
  ## Конвертирует Nim-строку (UTF-8) в UTF-16 с завершающим нулём.
  if s.len == 0:
    return @[Utf16Char(0)]
  let needed = MultiByteToWideChar(CP_UTF8, 0,
    cast[cstring](unsafeAddr s[0]), INT(s.len), nil, 0)
  result = newSeq[Utf16Char](needed + 1)
  discard MultiByteToWideChar(CP_UTF8, 0,
    cast[cstring](unsafeAddr s[0]), INT(s.len),
    cast[LPWSTR](addr result[0]), needed)
  result[needed] = Utf16Char(0)

proc wideToStr*(p: LPCWSTR): string =
  ## Конвертирует указатель на WCHAR-строку в Nim-строку (UTF-8).
  if p == nil: return ""
  let needed = WideCharToMultiByte(CP_UTF8, 0,
    p, -1, nil, 0, nil, nil)
  if needed <= 1: return ""
  result = newString(needed - 1)
  discard WideCharToMultiByte(CP_UTF8, 0,
    p, -1, cast[cstring](addr result[0]), needed, nil, nil)


proc wideLen*(p: LPCWSTR): int =
  ## Возвращает длину WCHAR-строки (без нулевого терминатора).
  if p == nil:
    return 0
  var addrInt = cast[int](p)
  while cast[ptr uint16](addrInt)[] != 0'u16:
    inc result
    addrInt += 2      # sizeof(WCHAR)






proc widePtr*(buf: var seq[Utf16Char]): LPCWSTR {.inline.} =
  ## Возвращает LPCWSTR из var seq[Utf16Char].
  ## Указатель действителен пока жив seq.
  cast[LPCWSTR](addr buf[0])

macro W*(s: static[string]): untyped =
  ## Конвертирует строковый литерал в LPCWSTR (только как аргумент функции).
  ## Каждый вызов порождает уникальную gensym-переменную.
  ## Пример: CreateWindowExW(0, W("BUTTON"), W("OK"), ...)
  let sym = genSym(nskVar, "wbuf")
  result = quote do:
    (var `sym` = toWide(`s`); cast[LPCWSTR](addr `sym`[0]))


# =============================================================================
# РАЗДЕЛ 2. Цвета и COLORREF
# =============================================================================

func rgb*(r, g, b: uint8): COLORREF {.inline.} =
  ## Собирает COLORREF из компонент R, G, B.
  result = COLORREF(r) or (COLORREF(g) shl 8) or (COLORREF(b) shl 16)

func rgbR*(c: COLORREF): uint8 {.inline.} = uint8(c and 0xFF)
func rgbG*(c: COLORREF): uint8 {.inline.} = uint8((c shr 8) and 0xFF)
func rgbB*(c: COLORREF): uint8 {.inline.} = uint8((c shr 16) and 0xFF)

# Стандартные цвета
const
  clBlack*   = rgb(0,   0,   0)
  clWhite*   = rgb(255, 255, 255)
  clRed*     = rgb(255, 0,   0)
  clGreen*   = rgb(0,   255, 0)
  clBlue*    = rgb(0,   0,   255)
  clGray*    = rgb(128, 128, 128)
  clSilver*  = rgb(192, 192, 192)
  clYellow*  = rgb(255, 255, 0)
  clCyan*    = rgb(0,   255, 255)
  clMagenta* = rgb(255, 0,   255)
  clOrange*  = rgb(255, 165, 0)
  clDarkGray* = rgb(64,  64,  64)
  # Windows 11 accent-подобные
  clAccentBlue*  = rgb(0,  120, 212)
  clAccentLight* = rgb(96, 165, 250)


# =============================================================================
# РАЗДЕЛ 3. Геометрия — RECT, POINT, SIZE
# =============================================================================

func makeRect*(left, top, right, bottom: int32): RECT {.inline.} =
  RECT(left: left, top: top, right: right, bottom: bottom)

func makePoint*(x, y: int32): POINT {.inline.} =
  POINT(x: x, y: y)

func makeSize*(cx, cy: int32): SIZE {.inline.} =
  SIZE(cx: cx, cy: cy)

func rectWidth*(r: RECT): int32 {.inline.}  = r.right - r.left
func rectHeight*(r: RECT): int32 {.inline.} = r.bottom - r.top

func rectCenter*(r: RECT): POINT {.inline.} =
  makePoint((r.left + r.right) div 2, (r.top + r.bottom) div 2)

func inflateRect*(r: RECT, dx, dy: int32): RECT {.inline.} =
  makeRect(r.left - dx, r.top - dy, r.right + dx, r.bottom + dy)

func offsetRect*(r: RECT, dx, dy: int32): RECT {.inline.} =
  makeRect(r.left + dx, r.top + dy, r.right + dx, r.bottom + dy)

func containsPoint*(r: RECT, p: POINT): bool {.inline.} =
  p.x >= r.left and p.x < r.right and p.y >= r.top and p.y < r.bottom


# =============================================================================
# РАЗДЕЛ 4. Регистрация класса окна
# =============================================================================

type
  WindowClassConfig* = object
    ## Описание класса окна в удобном виде.
    name*:        string       ## Имя класса
    wndProc*:     WNDPROC      ## Оконная процедура
    hInstance*:   HINSTANCE    ## Экземпляр приложения
    icon*:        HICON        ## Иконка (nil = стандартная)
    iconSm*:      HICON        ## Малая иконка
    cursor*:      HCURSOR      ## Курсор (nil = стрелка)
    background*:  HBRUSH       ## Кисть фона (nil = COLOR_WINDOW+1)
    style*:       UINT         ## CS_* флаги
    extraBytes*:  int          ## cbWndExtra

proc registerWindowClass*(cfg: WindowClassConfig): ATOM =
  ## Регистрирует класс окна, возвращает ATOM или 0 при ошибке.
  var nameW = toWide(cfg.name)
  var wc: WNDCLASSEXW
  wc.cbSize        = UINT(sizeof(WNDCLASSEXW))
  wc.style         = cfg.style
  wc.lpfnWndProc   = cfg.wndProc
  wc.cbClsExtra    = 0
  wc.cbWndExtra    = INT(cfg.extraBytes)
  wc.hInstance     = cfg.hInstance
  wc.hIcon         = if cfg.icon   != nil: cfg.icon   else:
                       LoadIconW(nil, cast[LPCWSTR](32512))  # IDI_APPLICATION
  wc.hIconSm       = if cfg.iconSm != nil: cfg.iconSm else: wc.hIcon
  wc.hCursor       = if cfg.cursor != nil: cfg.cursor else:
                       LoadCursorW(nil, cast[LPCWSTR](32512))  # IDC_ARROW
  wc.hbrBackground = if cfg.background != nil: cfg.background else:
                       cast[HBRUSH](cast[int](COLOR_WINDOW) + 1)
  wc.lpszMenuName  = nil
  wc.lpszClassName = cast[LPCWSTR](addr nameW[0])
  result = RegisterClassExW(addr wc)


# =============================================================================
# РАЗДЕЛ 5. Создание окон
# =============================================================================

type
  WindowConfig* = object
    ## Параметры создаваемого окна.
    className*:  string       ## Класс (зарегистрированный или системный)
    title*:      string       ## Заголовок
    hInstance*:  HINSTANCE
    parent*:     HWND         ## Родительское окно (nil = рабочий стол)
    menu*:       HMENU        ## Меню или ID дочернего элемента
    x*, y*:      int          ## Позиция (CW_USEDEFAULT если не задано)
    width*, height*: int      ## Размер
    style*:      DWORD        ## WS_* стили
    exStyle*:    DWORD        ## WS_EX_* расширенные стили
    param*:      pointer      ## lpCreateParams

proc createWindow*(cfg: WindowConfig): HWND =
  ## Создаёт окно по описанию WindowConfig.
  var classW = toWide(cfg.className)
  var titleW = toWide(cfg.title)
  let x = if cfg.x == 0: int(CW_USEDEFAULT) else: cfg.x
  let y = if cfg.y == 0: int(CW_USEDEFAULT) else: cfg.y
  let w = if cfg.width  == 0: int(CW_USEDEFAULT) else: cfg.width
  let h = if cfg.height == 0: int(CW_USEDEFAULT) else: cfg.height
  result = CreateWindowExW(
    cfg.exStyle,
    cast[LPCWSTR](addr classW[0]),
    cast[LPCWSTR](addr titleW[0]),
    cfg.style,
    INT(x), INT(y), INT(w), INT(h),
    cfg.parent, cfg.menu, cfg.hInstance, cfg.param)

proc createMainWindow*(className, title: string; hInst: HINSTANCE;
                       width = 800; height = 600;
                       style = WS_OVERLAPPEDWINDOW): HWND =
  ## Быстрое создание главного окна с типичными параметрами.
  var cfg: WindowConfig
  cfg.className = className
  cfg.title     = title
  cfg.hInstance = hInst
  cfg.width     = width
  cfg.height    = height
  cfg.style     = style
  result = createWindow(cfg)

proc centerWindow*(hwnd: HWND) =
  ## Центрирует окно на экране (или в родительском окне).
  var rc: RECT
  discard GetWindowRect(hwnd, addr rc)
  let sw = GetSystemMetrics(SM_CXSCREEN)
  let sh = GetSystemMetrics(SM_CYSCREEN)
  let w  = rectWidth(rc)
  let h  = rectHeight(rc)
  discard SetWindowPos(hwnd, nil,
    (sw - w) div 2, (sh - h) div 2, 0, 0,
    SWP_NOSIZE or SWP_NOZORDER)

proc showAndUpdate*(hwnd: HWND; cmd = SW_SHOW) =
  ## Показывает окно и немедленно обновляет его.
  discard ShowWindow(hwnd, cmd)
  discard UpdateWindow(hwnd)


# =============================================================================
# РАЗДЕЛ 6. Цикл сообщений
# =============================================================================

proc runMessageLoop*(): int =
  ## Стандартный цикл сообщений. Возвращает код выхода.
  var msg: MSG
  while GetMessageW(addr msg, nil, 0, 0) != 0:
    discard TranslateMessage(addr msg)
    discard DispatchMessageW(addr msg)
  result = int(msg.wParam)

proc runMessageLoopEx*(accel: HACCEL = nil): int =
  ## Цикл сообщений с поддержкой акселераторов.
  var msg: MSG
  while GetMessageW(addr msg, nil, 0, 0) != 0:
    if accel == nil or TranslateAcceleratorW(msg.hwnd, accel, addr msg) == 0:
      discard TranslateMessage(addr msg)
      discard DispatchMessageW(addr msg)
  result = int(msg.wParam)


proc postQuit*(exitCode = 0) =
  ## Посылает WM_QUIT в очередь сообщений.
  PostQuitMessage(INT(exitCode))



template defWindowProc*(hwnd, msg, wp, lp: untyped): LRESULT =
  ## Удобный псевдоним DefWindowProcW.
  DefWindowProcW(hwnd, msg, wp, lp)


# =============================================================================
# РАЗДЕЛ 7. Дочерние элементы управления
# =============================================================================

# ---- Общий хелпер ---------------------------------------------------------

proc createControl*(parent: HWND; className, text: string;
                    id: int; x, y, w, h: int;
                    style: DWORD = WS_CHILD or WS_VISIBLE;
                    exStyle: DWORD = 0;
                    hInst: HINSTANCE = nil): HWND =
  ## Создаёт дочерний элемент управления.
  ## hInst = nil → берётся из родительского окна.
  var classW = toWide(className)
  var textW  = toWide(text)
  let inst = if hInst != nil: hInst else:
    cast[HINSTANCE](GetWindowLongPtrW(parent, GWLP_HINSTANCE))
  result = CreateWindowExW(
    exStyle,
    cast[LPCWSTR](addr classW[0]),
    cast[LPCWSTR](addr textW[0]),
    style,
    INT(x), INT(y), INT(w), INT(h),
    parent,
    cast[HMENU](cast[INT_PTR](id)),
    inst, nil)

# ---- Кнопки ---------------------------------------------------------------

proc createButton*(parent: HWND; text: string; id, x, y, w, h: int;
                   style: DWORD = WS_CHILD or WS_VISIBLE or BS_PUSHBUTTON): HWND =
  result = createControl(parent, "BUTTON", text, id, x, y, w, h, style)
  #[ discard SetWindowTheme(result,
                         newWideCString("Explorer"),
                         newWideCString("")) ]#


proc createCheckBox*(parent: HWND; text: string; id, x, y, w, h: int;
                     checked = false): HWND =
  let s = WS_CHILD or WS_VISIBLE or BS_AUTOCHECKBOX
  result = createControl(parent, "BUTTON", text, id, x, y, w, h, s)
  if checked:
    discard SendMessageW(result, BM_SETCHECK, BST_CHECKED, 0)

proc createRadioButton*(parent: HWND; text: string; id, x, y, w, h: int;
                        first = false): HWND =
  var s = WS_CHILD or WS_VISIBLE or BS_AUTORADIOBUTTON
  if first: s = s or WS_GROUP
  result = createControl(parent, "BUTTON", text, id, x, y, w, h, s)

proc isChecked*(hwnd: HWND): bool =
  let r = SendMessageW(hwnd, BM_GETCHECK, WPARAM(0), LPARAM(0))
  result = int(r) == BST_CHECKED.int


proc setChecked*(hwnd: HWND; checked: bool) =
  discard SendMessageW(hwnd, BM_SETCHECK,
    if checked: BST_CHECKED else: BST_UNCHECKED, 0)

# ---- Edit -----------------------------------------------------------------

proc createEdit*(parent: HWND; id, x, y, w, h: int;
                 text = ""; multiline = false;
                 readOnly = false; password = false): HWND =
  var s = WS_CHILD or WS_VISIBLE or WS_BORDER or ES_AUTOHSCROLL
  if multiline: s = s or ES_MULTILINE or ES_AUTOVSCROLL or WS_VSCROLL
  if readOnly:  s = s or ES_READONLY
  if password:  s = s or ES_PASSWORD
  result = createControl(parent, "EDIT", text, id, x, y, w, h, s)

proc getText*(hwnd: HWND): string =
  ## Получает текст любого элемента управления.
  let len = GetWindowTextLengthW(hwnd)
  if len == 0: return ""
  var buf = newSeq[Utf16Char](len + 1)
  discard GetWindowTextW(hwnd, cast[LPWSTR](addr buf[0]), INT(len + 1))
  result = wideToStr(cast[LPCWSTR](addr buf[0]))

proc setText*(hwnd: HWND; text: string) =
  ## Устанавливает текст любого элемента управления.
  var w = toWide(text)
  discard SetWindowTextW(hwnd, cast[LPCWSTR](addr w[0]))

proc setEditReadOnly*(hwnd: HWND; readOnly: bool) =
  discard SendMessageW(hwnd, EM_SETREADONLY, WPARAM(ord(readOnly)), 0)

proc appendText*(hwnd: HWND; text: string) =
  ## Добавляет текст в конец Edit-поля.
  let len = GetWindowTextLengthW(hwnd)
  discard SendMessageW(hwnd, EM_SETSEL, WPARAM(len), LPARAM(len))
  var w = toWide(text)
  discard SendMessageW(hwnd, EM_REPLACESEL, 0,
    cast[LPARAM](addr w[0]))

# ---- Label / Static -------------------------------------------------------

proc createLabel*(parent: HWND; text: string; id, x, y, w, h: int;
                  style: DWORD = WS_CHILD or WS_VISIBLE or SS_LEFT): HWND =
  createControl(parent, "STATIC", text, id, x, y, w, h, style)

# ---- ListBox --------------------------------------------------------------

proc createListBox*(parent: HWND; id, x, y, w, h: int;
                    multi = false; sort = true): HWND =
  var s = WS_CHILD or WS_VISIBLE or WS_BORDER or WS_VSCROLL or LBS_NOTIFY
  if sort:  s = s or LBS_SORT
  if multi: s = s or LBS_MULTIPLESEL
  result = createControl(parent, "LISTBOX", "", id, x, y, w, h, s)

proc listBoxAdd*(hwnd: HWND; text: string): int =
  var w = toWide(text)
  result = int(SendMessageW(hwnd, LB_ADDSTRING, 0, cast[LPARAM](addr w[0])))

proc listBoxInsert*(hwnd: HWND; idx: int; text: string): int =
  var w = toWide(text)
  result = int(SendMessageW(hwnd, LB_INSERTSTRING,
    WPARAM(idx), cast[LPARAM](addr w[0])))

proc listBoxDelete*(hwnd: HWND; idx: int) =
  discard SendMessageW(hwnd, LB_DELETESTRING, WPARAM(idx), 0)

proc listBoxClear*(hwnd: HWND) =
  discard SendMessageW(hwnd, LB_RESETCONTENT, 0, 0)

proc listBoxCount*(hwnd: HWND): int =
  int(SendMessageW(hwnd, LB_GETCOUNT, 0, 0))

proc listBoxSelected*(hwnd: HWND): int =
  int(SendMessageW(hwnd, LB_GETCURSEL, 0, 0))

proc listBoxGetText*(hwnd: HWND; idx: int): string =
  let len = int(SendMessageW(hwnd, LB_GETTEXTLEN, WPARAM(idx), 0))
  if len <= 0: return ""
  var buf = newSeq[Utf16Char](len + 1)
  discard SendMessageW(hwnd, LB_GETTEXT,
    WPARAM(idx), cast[LPARAM](addr buf[0]))
  result = wideToStr(cast[LPCWSTR](addr buf[0]))

proc listBoxSetData*(hwnd: HWND; idx: int; data: LPARAM) =
  discard SendMessageW(hwnd, LB_SETITEMDATA, WPARAM(idx), data)

proc listBoxGetData*(hwnd: HWND; idx: int): LPARAM =
  SendMessageW(hwnd, LB_GETITEMDATA, WPARAM(idx), 0)

# ---- ComboBox -------------------------------------------------------------

proc createComboBox*(parent: HWND; id, x, y, w, h: int;
                     dropDown = true; sort = false): HWND =
  var s = WS_CHILD or WS_VISIBLE
  s = s or (if dropDown: CBS_DROPDOWNLIST else: CBS_DROPDOWN)
  if sort: s = s or CBS_SORT
  result = createControl(parent, "COMBOBOX", "", id, x, y, w, h, s)

proc comboAdd*(hwnd: HWND; text: string): int =
  var w = toWide(text)
  result = int(SendMessageW(hwnd, CB_ADDSTRING, 0, cast[LPARAM](addr w[0])))

proc comboClear*(hwnd: HWND) =
  discard SendMessageW(hwnd, CB_RESETCONTENT, 0, 0)

proc comboSelected*(hwnd: HWND): int =
  int(SendMessageW(hwnd, CB_GETCURSEL, 0, 0))

proc comboSelect*(hwnd: HWND; idx: int) =
  discard SendMessageW(hwnd, CB_SETCURSEL, WPARAM(idx), 0)

proc comboGetText*(hwnd: HWND; idx: int): string =
  let len = int(SendMessageW(hwnd, CB_GETLBTEXTLEN, WPARAM(idx), 0))
  if len <= 0: return ""
  var buf = newSeq[Utf16Char](len + 1)
  discard SendMessageW(hwnd, CB_GETLBTEXT,
    WPARAM(idx), cast[LPARAM](addr buf[0]))
  result = wideToStr(cast[LPCWSTR](addr buf[0]))

proc comboCount*(hwnd: HWND): int =
  int(SendMessageW(hwnd, CB_GETCOUNT, 0, 0))

# ---- ScrollBar ------------------------------------------------------------

proc createScrollBar*(parent: HWND; id, x, y, w, h: int;
                      vertical = true): HWND =
  let s = WS_CHILD or WS_VISIBLE or
          (if vertical: SBS_VERT else: SBS_HORZ)
  createControl(parent, "SCROLLBAR", "", id, x, y, w, h, s)

proc setScrollRange*(hwnd: HWND; minVal, maxVal, page: int;
                     vertical = true) =
  var si: SCROLLINFO
  si.cbSize = UINT(sizeof(SCROLLINFO))
  si.fMask  = SIF_RANGE or SIF_PAGE
  si.nMin   = INT(minVal)
  si.nMax   = INT(maxVal)
  si.nPage  = UINT(page)
  let bar = if vertical: SB_VERT else: SB_HORZ
  discard SetScrollInfo(hwnd, bar, addr si, TRUE)

proc getScrollPos*(hwnd: HWND; vertical = true): int =
  var si: SCROLLINFO
  si.cbSize = UINT(sizeof(SCROLLINFO))
  si.fMask  = SIF_POS
  let bar = if vertical: SB_VERT else: SB_HORZ
  discard GetScrollInfo(hwnd, bar, addr si)
  result = int(si.nPos)

# ---- ProgressBar ----------------------------------------------------------

proc createProgressBar*(parent: HWND; id, x, y, w, h: int;
                        vertical = false): HWND =
  var s = WS_CHILD or WS_VISIBLE
  if vertical: s = s or PBS_VERTICAL
  createControl(parent, PROGRESS_CLASS, "", id, x, y, w, h, s)

proc setProgress*(hwnd: HWND; pos: int) =
  discard SendMessageW(hwnd, PBM_SETPOS, WPARAM(pos), 0)

proc setProgressRange*(hwnd: HWND; minVal, maxVal: int) =
  discard SendMessageW(hwnd, PBM_SETRANGE32,
    WPARAM(minVal), LPARAM(maxVal))

proc setProgressMarquee*(hwnd: HWND; on: bool; interval = 30) =
  ## Включает/выключает режим «бегущей строки» (PBS_MARQUEE).
  discard SendMessageW(hwnd, PBM_SETMARQUEE,
    WPARAM(ord(on)), LPARAM(interval))

# ---- TrackBar (Slider) ----------------------------------------------------

proc createTrackBar*(parent: HWND; id, x, y, w, h: int;
                     minVal = 0; maxVal = 100;
                     vertical = false): HWND =
  var s = WS_CHILD or WS_VISIBLE or TBS_AUTOTICKS
  if vertical: s = s or TBS_VERT

  result = createControl(parent, TRACKBAR_CLASS, "", id, x, y, w, h, s)

  discard SendMessageW(result, TBM_SETRANGEMIN, WPARAM(FALSE), LPARAM(minVal))
  discard SendMessageW(result, TBM_SETRANGEMAX, WPARAM(TRUE),  LPARAM(maxVal))


proc getTrackPos*(hwnd: HWND): int =
  int(SendMessageW(hwnd, TBM_GETPOS, 0, 0))

proc setTrackPos*(hwnd: HWND; pos: int) =
  discard SendMessageW(hwnd, TBM_SETPOS, WPARAM(TRUE), LPARAM(pos))


# ---- StatusBar ------------------------------------------------------------

proc createStatusBar*(parent: HWND; id: int;
                      parts: openArray[int] = []): HWND =
  let s = WS_CHILD or WS_VISIBLE or SBARS_SIZEGRIP
  result = createControl(parent, STATUSCLASSNAME, "", id, 0, 0, 0, 0, s)
  if parts.len > 0:
    var widths = newSeq[INT](parts.len)
    for i, p in parts: widths[i] = INT(p)
    discard SendMessageW(result, SB_SETPARTS,
      WPARAM(parts.len), cast[LPARAM](addr widths[0]))

proc setStatusText*(hwnd: HWND; part: int; text: string) =
  ## Устанавливает текст секции статусной строки (Unicode).
  var w = toWide(text)
  discard SendMessageW(hwnd, SB_SETTEXTW,
    WPARAM(part), cast[LPARAM](addr w[0]))

# ---- ToolTip --------------------------------------------------------------

proc createToolTip*(parent: HWND): HWND =
  ## Создаёт невидимое окно всплывающей подсказки.
  let s = WS_POPUP or TTS_ALWAYSTIP or TTS_BALLOON
  var clsW = toWide(TOOLTIPS_CLASS)
  result = CreateWindowExW(
    WS_EX_TOPMOST,
    cast[LPCWSTR](addr clsW[0]), nil,
    s,
    CW_USEDEFAULT, CW_USEDEFAULT,
    CW_USEDEFAULT, CW_USEDEFAULT,
    parent, nil,
    cast[HINSTANCE](GetWindowLongPtrW(parent, GWLP_HINSTANCE)),
    nil)

proc addToolTip*(tipWnd: HWND; target: HWND; text: string) =
  ## Привязывает текст подсказки к элементу управления.
  var w = toWide(text)
  var ti: TOOLINFOW
  ti.cbSize   = UINT(sizeof(TOOLINFOW))
  ti.uFlags   = TTF_IDISHWND or TTF_SUBCLASS
  ti.hwnd     = GetParent(target)
  ti.uId      = cast[UINT_PTR](target)
  ti.lpszText = cast[LPWSTR](addr w[0])
  discard SendMessageW(tipWnd, TTM_ADDTOOLW, 0,
    cast[LPARAM](addr ti))


# =============================================================================
# РАЗДЕЛ 8. Меню
# =============================================================================

type MenuItemKind* = enum
  miString, miSeparator, miSubMenu

type MenuItem* = object
  ## Описание пункта меню (используется в buildMenu).
  id*:      int
  text*:    string
  kind*:    MenuItemKind
  checked*: bool
  grayed*:  bool
  subMenu*: HMENU

proc createMenu*(): HMENU =
  ## Создаёт пустое меню верхнего уровня.
  result = CreateMenu()

proc createPopupMenu*(): HMENU =
  ## Создаёт пустое всплывающее меню.
  result = CreatePopupMenu()

proc appendMenuString*(hmenu: HMENU; id: int; text: string;
                       grayed = false; checked = false) =
  var w = toWide(text)
  var flags = MF_STRING
  if grayed:  flags = flags or MF_GRAYED
  if checked: flags = flags or MF_CHECKED
  discard AppendMenuW(hmenu, UINT(flags),
    UINT_PTR(id), cast[LPCWSTR](addr w[0]))

proc appendMenuSeparator*(hmenu: HMENU) =
  discard AppendMenuW(hmenu, MF_SEPARATOR, 0, nil)

proc appendSubMenu*(hmenu, sub: HMENU; text: string) =
  var w = toWide(text)
  discard AppendMenuW(hmenu, MF_POPUP,
    cast[UINT_PTR](sub), cast[LPCWSTR](addr w[0]))

proc buildMenu*(items: openArray[MenuItem]): HMENU =
  ## Собирает HMENU из массива MenuItem.
  result = createMenu()
  for it in items:
    case it.kind
    of miSeparator: appendMenuSeparator(result)
    of miSubMenu:   appendSubMenu(result, it.subMenu, it.text)
    of miString:
      appendMenuString(result, it.id, it.text, it.grayed, it.checked)

proc checkMenuItem*(hmenu: HMENU; id: int; check: bool) =
  discard CheckMenuItem(hmenu, UINT(id),
    if check: MF_BYCOMMAND or MF_CHECKED
    else:      MF_BYCOMMAND or MF_UNCHECKED)

proc enableMenuItem*(hmenu: HMENU; id: int; enable: bool) =
  discard EnableMenuItem(hmenu, UINT(id),
    if enable: MF_BYCOMMAND or MF_ENABLED
    else:      MF_BYCOMMAND or MF_GRAYED)


proc trackPopupMenu*(hmenu: HMENU; x, y: int; owner: HWND) =
  ## Показывает контекстное меню в точке (x, y).
  discard TrackPopupMenu(
    hmenu,
    UINT(TPM_LEFTALIGN or TPM_RIGHTBUTTON),
    INT(x),
    INT(y),
    INT(0),
    owner,
    cast[ptr RECT](nil)
  )



# =============================================================================
# РАЗДЕЛ 9. GDI — рисование
# =============================================================================

type PaintContext* = object
  ## Объект контекста рисования, возвращаемый beginPaint.
  hwnd*: HWND
  hdc*:  HDC
  ps*:   PAINTSTRUCT

proc beginPaint*(hwnd: HWND): PaintContext =
  result.hwnd = hwnd
  result.hdc  = BeginPaint(hwnd, addr result.ps)

proc endPaint*(ctx: var PaintContext) =
  discard EndPaint(ctx.hwnd, addr ctx.ps)

template withPaint*(hwnd: HWND; ctx: untyped; body: untyped) =
  ## Шаблон: автоматически вызывает beginPaint/endPaint.
  ## endPaint гарантированно вызывается через defer.
  var ctx = beginPaint(hwnd)
  defer: endPaint(ctx)
  body

proc clearDC*(hdc: HDC; rc: RECT; color: COLORREF) =
  ## Заполняет прямоугольник сплошным цветом.
  let brush = CreateSolidBrush(color)
  var r = rc
  discard FillRect(hdc, addr r, brush)
  discard DeleteObject(brush)

proc fillRect*(hdc: HDC; rc: RECT; color: COLORREF) =
  ## Алиас для clearDC — заполняет прямоугольник сплошным цветом.
  clearDC(hdc, rc, color)

proc drawText*(hdc: HDC; text: string; rc: RECT;
               flags: UINT = DT_LEFT or DT_VCENTER or DT_SINGLELINE) =
  ## Рисует текст в прямоугольнике (UTF-8 → UTF-16).
  var w = toWide(text)
  var r = rc
  discard DrawTextW(hdc, cast[LPCWSTR](addr w[0]), -1, addr r, flags)

proc drawLine*(hdc: HDC; x1, y1, x2, y2: int; color: COLORREF;
               width = 1; style = PS_SOLID) =
  ## Рисует линию
  let pen = CreatePen(style, INT(width), color)
  let old = SelectObject(hdc, pen)
  discard MoveToEx(hdc, INT(x1), INT(y1), cast[ptr POINT](nil))
  discard LineTo(hdc, INT(x2), INT(y2))
  discard SelectObject(hdc, old)
  discard DeleteObject(pen)



proc drawRect*(hdc: HDC; rc: RECT; color: COLORREF; width = 1) =
  ## Рисует прямоугольник (только контур).
  let pen   = CreatePen(PS_SOLID, INT(width), color)
  let brush = GetStockObject(NULL_BRUSH)
  let op = SelectObject(hdc, pen)
  let ob = SelectObject(hdc, brush)
  discard Rectangle(hdc, INT(rc.left), INT(rc.top), INT(rc.right), INT(rc.bottom))
  discard SelectObject(hdc, op)
  discard SelectObject(hdc, ob)
  discard DeleteObject(pen)



proc drawEllipse*(hdc: HDC; rc: RECT; borderColor: COLORREF;
                  fillColor = COLORREF(0xFFFFFFFF'u32)) =
  ## Рисует эллипс с заливкой.
  let pen   = CreatePen(PS_SOLID, 1, borderColor)
  let brush = if fillColor != COLORREF(0xFFFFFFFF'u32):
                CreateSolidBrush(fillColor)
              else:
                cast[HBRUSH](GetStockObject(NULL_BRUSH))
  let op = SelectObject(hdc, pen)
  let ob = SelectObject(hdc, brush)
  discard Ellipse(hdc, rc.left, rc.top, rc.right, rc.bottom)
  discard SelectObject(hdc, op)
  discard SelectObject(hdc, ob)
  discard DeleteObject(pen)
  if fillColor != COLORREF(0xFFFFFFFF'u32): discard DeleteObject(brush)

proc setTextColor*(hdc: HDC; color: COLORREF): COLORREF =
  result = SetTextColor(hdc, color)

proc setBkColor*(hdc: HDC; color: COLORREF): COLORREF =
  result = SetBkColor(hdc, color)

proc setBkTransparent*(hdc: HDC) =
  discard SetBkMode(hdc, TRANSPARENT)


# =============================================================================
# РАЗДЕЛ 10. Шрифты
# =============================================================================

type FontConfig* = object
  ## Удобный способ описать шрифт.
  name*:      string   ## Имя гарнитуры
  size*:      int      ## Размер в пунктах (>0) или пикселях (<0)
  bold*:      bool
  italic*:    bool
  underline*: bool
  strikeOut*: bool
  charset*:   BYTE     ## DEFAULT_CHARSET по умолчанию

proc createFont*(cfg: FontConfig): HFONT =
  ## Создаёт шрифт по описанию FontConfig.
  var lf: LOGFONTW
  lf.lfHeight = INT(cfg.size)
  lf.lfWeight = if cfg.bold: FW_BOLD else: FW_NORMAL
  lf.lfItalic   = if cfg.italic:    1 else: 0
  lf.lfUnderline= if cfg.underline: 1 else: 0
  lf.lfStrikeOut= if cfg.strikeOut: 1 else: 0
  lf.lfCharSet  = if cfg.charset != 0: cfg.charset else: DEFAULT_CHARSET
  lf.lfQuality  = CLEARTYPE_QUALITY
  # Копируем имя
  var nameW = toWide(cfg.name)
  let copyLen = min(nameW.len - 1, 31)
  copyMem(addr lf.lfFaceName[0], addr nameW[0], copyLen * 2)
  result = CreateFontIndirectW(addr lf)

proc createFont*(name: string; size: int;
                 bold = false; italic = false): HFONT =
  ## Краткий вариант createFont.
  var cfg: FontConfig
  cfg.name   = name
  cfg.size   = size
  cfg.bold   = bold
  cfg.italic = italic
  result = createFont(cfg)

proc setFont*(hwnd: HWND; hfont: HFONT; redraw = true) =
  ## Применяет шрифт к элементу управления.
  discard SendMessageW(hwnd, WM_SETFONT,
    cast[WPARAM](hfont), LPARAM(ord(redraw)))

proc getDefaultGuiFont*(): HFONT =
  ## Возвращает системный GUI-шрифт (Segoe UI / NONCLIENTMETRICS).
  var ncm: NONCLIENTMETRICSW
  ncm.cbSize = UINT(sizeof(NONCLIENTMETRICSW))
  discard SystemParametersInfoW(SPI_GETNONCLIENTMETRICS,
    ncm.cbSize, addr ncm, 0)
  result = CreateFontIndirectW(addr ncm.lfMessageFont)

proc pointsToPixels*(points: int; hdc: HDC = nil): int =
  ## Конвертирует пункты в пиксели (учитывает DPI экрана).
  let dc = if hdc != nil: hdc else: GetDC(nil)
  let dpi = GetDeviceCaps(dc, LOGPIXELSY)
  result = -(points * dpi) div 72
  if hdc == nil: discard ReleaseDC(nil, dc)


# =============================================================================
# РАЗДЕЛ 11. Диалоговые окна
# =============================================================================

# ---- Простые диалоги ------------------------------------------------------

type MsgBoxIcon* = enum
  mbNone, mbInfo, mbWarning, mbError, mbQuestion

type MsgBoxButtons* = enum
  mbOK, mbOKCancel, mbYesNo, mbYesNoCancel, mbRetryCancel, mbAbortRetryIgnore

proc msgBox*(parent: HWND; text, title: string;
             buttons = mbOK; icon = mbInfo): int =
  ## Показывает диалоговое окно сообщения.
  ## Возвращает IDOK, IDCANCEL, IDYES, IDNO и т.д.
  var w = toWide(text)
  var t = toWide(title)
  let btnFlag: UINT = case buttons
    of mbOK:               MB_OK
    of mbOKCancel:         MB_OKCANCEL
    of mbYesNo:            MB_YESNO
    of mbYesNoCancel:      MB_YESNOCANCEL
    of mbRetryCancel:      MB_RETRYCANCEL
    of mbAbortRetryIgnore: MB_ABORTRETRYIGNORE
  let iconFlag: UINT = case icon
    of mbNone:     0
    of mbInfo:     MB_ICONINFORMATION
    of mbWarning:  MB_ICONWARNING
    of mbError:    MB_ICONERROR
    of mbQuestion: MB_ICONQUESTION
  result = int(MessageBoxW(parent,
    cast[LPCWSTR](addr w[0]),
    cast[LPCWSTR](addr t[0]),
    btnFlag or iconFlag))

proc infoBox*(parent: HWND; text: string; title = "Информация") =
  discard msgBox(parent, text, title, mbOK, mbInfo)

proc errorBox*(parent: HWND; text: string; title = "Ошибка") =
  discard msgBox(parent, text, title, mbOK, mbError)

proc warnBox*(parent: HWND; text: string; title = "Предупреждение") =
  discard msgBox(parent, text, title, mbOK, mbWarning)

proc confirm*(parent: HWND; text: string; title = "Подтверждение"): bool =
  ## Показывает Yes/No диалог, возвращает true если Yes.
  msgBox(parent, text, title, mbYesNo, mbQuestion) == IDYES

# ---- Диалог открытия файла ------------------------------------------------

type FileDialogConfig* = object
  ## Параметры диалога открытия/сохранения файла.
  title*:       string
  filter*:      string   ## "Текстовые файлы\0*.txt\0Все файлы\0*.*\0\0"
  defExt*:      string   ## Расширение по умолчанию
  initDir*:     string   ## Начальная папка
  multiselect*: bool

proc buildFilter*(pairs: openArray[(string, string)]): string =
  ## Собирает строку фильтра из пар ("Описание", "*.ext").
  ## Пример: buildFilter([("Текст", "*.txt"), ("Все", "*.*")])
  for (desc, mask) in pairs:
    result.add(desc)
    result.add('\0')
    result.add(mask)
    result.add('\0')
  result.add('\0')

proc openFileDialog*(parent: HWND; cfg: FileDialogConfig): string =
  ## Показывает диалог открытия файла.
  ## Возвращает путь или "" если отменено.
  const BufSize = 32768
  var fileBuf = newSeq[Utf16Char](BufSize)

  # Конвертируем фильтр (содержит \0-разделители)
  var filterW: seq[Utf16Char]
  for ch in cfg.filter:
    filterW.add(Utf16Char(ord(ch)))
  filterW.add(Utf16Char(0))

  var titleW  = toWide(cfg.title)
  var dirW    = toWide(cfg.initDir)
  var extW    = toWide(cfg.defExt)

  var ofn: OPENFILENAMEW
  ofn.lStructSize     = DWORD(sizeof(OPENFILENAMEW))
  ofn.hwndOwner       = parent
  ofn.lpstrFilter     = if filterW.len > 1:
                          cast[LPCWSTR](addr filterW[0]) else: nil
  ofn.lpstrFile       = cast[LPWSTR](addr fileBuf[0])
  ofn.nMaxFile        = DWORD(BufSize)
  ofn.lpstrTitle      = if cfg.title.len > 0:
                          cast[LPCWSTR](addr titleW[0]) else: nil
  ofn.lpstrInitialDir = if cfg.initDir.len > 0:
                          cast[LPCWSTR](addr dirW[0]) else: nil
  ofn.lpstrDefExt     = if cfg.defExt.len > 0:
                          cast[LPCWSTR](addr extW[0]) else: nil
  ofn.Flags = OFN_PATHMUSTEXIST or OFN_FILEMUSTEXIST or OFN_HIDEREADONLY
  if cfg.multiselect: ofn.Flags = ofn.Flags or OFN_ALLOWMULTISELECT

  if GetOpenFileNameW(addr ofn) != 0:
    result = wideToStr(cast[LPCWSTR](addr fileBuf[0]))

proc saveFileDialog*(parent: HWND; cfg: FileDialogConfig): string =
  ## Показывает диалог сохранения файла.
  const BufSize = 4096
  var fileBuf = newSeq[Utf16Char](BufSize)

  var filterW: seq[Utf16Char]
  for ch in cfg.filter:
    filterW.add(Utf16Char(ord(ch)))
  filterW.add(Utf16Char(0))

  var titleW = toWide(cfg.title)
  var extW   = toWide(cfg.defExt)
  var dirW   = toWide(cfg.initDir)

  var ofn: OPENFILENAMEW
  ofn.lStructSize     = DWORD(sizeof(OPENFILENAMEW))
  ofn.hwndOwner       = parent
  ofn.lpstrFilter     = if filterW.len > 1:
                          cast[LPCWSTR](addr filterW[0]) else: nil
  ofn.lpstrFile       = cast[LPWSTR](addr fileBuf[0])
  ofn.nMaxFile        = DWORD(BufSize)
  ofn.lpstrTitle      = if cfg.title.len > 0:
                          cast[LPCWSTR](addr titleW[0]) else: nil
  ofn.lpstrDefExt     = if cfg.defExt.len > 0:
                          cast[LPCWSTR](addr extW[0]) else: nil
  ofn.lpstrInitialDir = if cfg.initDir.len > 0:
                          cast[LPCWSTR](addr dirW[0]) else: nil
  ofn.Flags = OFN_PATHMUSTEXIST or OFN_OVERWRITEPROMPT or OFN_HIDEREADONLY

  if GetSaveFileNameW(addr ofn) != 0:
    result = wideToStr(cast[LPCWSTR](addr fileBuf[0]))

# ---- Диалог выбора цвета --------------------------------------------------

proc colorDialog*(parent: HWND; initial = clBlack): COLORREF =
  ## Показывает стандартный диалог выбора цвета.
  ## Возвращает выбранный цвет или initial при отмене.
  var custColors: array[16, COLORREF]
  var cc:  CHOOSECOLORW_T
  cc.lStructSize  = DWORD(sizeof(CHOOSECOLORW_T))
  cc.hwndOwner    = parent
  cc.rgbResult    = initial
  cc.lpCustColors = addr custColors[0]
  cc.Flags        = CC_FULLOPEN or CC_RGBINIT
  if ChooseColorW(addr cc) != 0:
    result = cc.rgbResult
  else:
    result = initial

# ---- Диалог выбора шрифта -------------------------------------------------

proc fontDialog*(parent: HWND; hdc: HDC; font: var LOGFONTW): bool =
  ## Показывает диалог выбора шрифта.
  ## Возвращает true если подтверждён; font изменяется.
  var cf: CHOOSEFONTW_T
  cf.lStructSize = DWORD(sizeof(CHOOSEFONTW_T))
  cf.hwndOwner   = parent
  cf.hDC         = hdc
  cf.lpLogFont   = addr font
  cf.Flags       = CF_SCREENFONTS or CF_INITTOLOGFONTSTRUCT or CF_EFFECTS
  result = ChooseFontW(addr cf) != 0

# ---- Диалог выбора папки --------------------------------------------------

proc browseForFolder*(parent: HWND; title: string): string =
  ## Показывает диалог выбора папки (классический).
  var buf: array[MAX_PATH, Utf16Char]
  var titleW = toWide(title)
  var bi: BROWSEINFOW
  bi.hwndOwner = parent
  bi.lpszTitle = cast[LPCWSTR](addr titleW[0])
  bi.pszDisplayName = cast[LPWSTR](addr buf[0])
  bi.ulFlags = BIF_RETURNONLYFSDIRS or BIF_NEWDIALOGSTYLE
  let pidl = SHBrowseForFolderW(addr bi)
  if pidl != nil:
    var pathBuf: array[MAX_PATH, Utf16Char]
    if SHGetPathFromIDListW(pidl, cast[LPWSTR](addr pathBuf[0])) != 0:
      result = wideToStr(cast[LPCWSTR](addr pathBuf[0]))
    CoTaskMemFree(pidl)


# =============================================================================
# РАЗДЕЛ 12. Таймеры
# =============================================================================

proc setTimer*(hwnd: HWND; id, intervalMs: int;
               callback: TIMERPROC = nil): bool =
  ## Устанавливает таймер. Сообщения WM_TIMER → hwnd.
  result = SetTimer(hwnd, UINT_PTR(id),
    UINT(intervalMs), callback) != 0

proc killTimer*(hwnd: HWND; id: int) =
  discard KillTimer(hwnd, UINT_PTR(id))


# =============================================================================
# РАЗДЕЛ 13. Буфер обмена
# =============================================================================

proc clipboardSetText*(hwnd: HWND; text: string): bool =
  ## Помещает текст в буфер обмена (Unicode).
  if OpenClipboard(hwnd) == 0: return false
  discard EmptyClipboard()
  var w = toWide(text)
  let bytes = DWORD(w.len * 2)
  let hMem = GlobalAlloc(GMEM_MOVEABLE, SIZE_T(bytes))
  if hMem == nil:
    discard CloseClipboard()
    return false
  let p = GlobalLock(hMem)
  copyMem(p, addr w[0], int(bytes))
  discard GlobalUnlock(hMem)
  discard SetClipboardData(CF_UNICODETEXT, hMem)
  result = CloseClipboard() != 0

proc clipboardGetText*(hwnd: HWND): string =
  ## Читает текст из буфера обмена.
  if OpenClipboard(hwnd) == 0: return ""
  let hMem = GetClipboardData(CF_UNICODETEXT)
  if hMem != nil:
    let p = GlobalLock(hMem)
    if p != nil:
      result = wideToStr(cast[LPCWSTR](p))
      discard GlobalUnlock(hMem)
  discard CloseClipboard()

proc clipboardHasText*(): bool =
  IsClipboardFormatAvailable(CF_UNICODETEXT) != 0


# =============================================================================
# РАЗДЕЛ 14. Shell и файловая система
# =============================================================================

proc openURL*(url: string) =
  ## Открывает URL в браузере по умолчанию.
  var urlW  = toWide(url)
  var verbW = toWide("open")
  discard ShellExecuteW(nil,
    cast[LPCWSTR](addr verbW[0]),
    cast[LPCWSTR](addr urlW[0]),
    nil, nil, SW_SHOW)

proc openFile*(path: string) =
  ## Открывает файл ассоциированным приложением.
  var pathW = toWide(path)
  var verbW = toWide("open")
  discard ShellExecuteW(nil,
    cast[LPCWSTR](addr verbW[0]),
    cast[LPCWSTR](addr pathW[0]),
    nil, nil, SW_SHOW)

proc shellExecute*(verb, file, params: string;
                   showCmd = SW_SHOW): bool =
  ## Обёртка ShellExecuteW общего назначения.
  var fW = toWide(file)
  var pW = toWide(params)
  var vW = toWide(verb)
  let res = ShellExecuteW(nil,
    cast[LPCWSTR](addr vW[0]),
    cast[LPCWSTR](addr fW[0]),
    if params.len > 0: cast[LPCWSTR](addr pW[0]) else: nil,
    nil, showCmd)
  result = cast[int](res) > 32

proc getSpecialFolder*(csidl: int): string =
  ## Возвращает путь к специальной папке (CSIDL_DESKTOP и т.д.).
  var buf: array[MAX_PATH, Utf16Char]
  if SHGetSpecialFolderPathW(nil, cast[LPWSTR](addr buf[0]),
                              INT(csidl), FALSE) != 0:
    result = wideToStr(cast[LPCWSTR](addr buf[0]))

proc getDesktopPath*(): string = getSpecialFolder(CSIDL_DESKTOP)
proc getDocumentsPath*(): string = getSpecialFolder(CSIDL_PERSONAL)
proc getAppDataPath*(): string   = getSpecialFolder(CSIDL_APPDATA)
proc getTempPath*(): string =
  var buf: array[MAX_PATH, Utf16Char]
  discard GetTempPathW(DWORD(MAX_PATH), cast[LPWSTR](addr buf[0]))
  result = wideToStr(cast[LPCWSTR](addr buf[0]))


# =============================================================================
# РАЗДЕЛ 15. DWM — современный вид Windows 10/11
# =============================================================================

proc isDwmEnabled*(): bool =
  ## Проверяет, включена ли композиция DWM.
  var enabled: BOOL
  discard DwmIsCompositionEnabled(addr enabled)
  result = enabled != 0

proc extendFrameIntoClient*(hwnd: HWND;
                              left, right, top, bottom: int) =
  ## Расширяет стеклянную рамку в клиентскую область.
  var m: MARGINS
  m.cxLeftWidth    = INT(left)
  m.cxRightWidth   = INT(right)
  m.cyTopHeight    = INT(top)
  m.cyBottomHeight = INT(bottom)
  discard DwmExtendFrameIntoClientArea(hwnd, addr m)

proc setWindowRoundedCorners*(hwnd: HWND; kind: int = 2) =
  ## Устанавливает скруглённые углы окна (Windows 11).
  ## kind: 0=DWMWCP_DEFAULT, 1=DONOTROUND, 2=ROUND, 3=ROUNDSMALL
  var v = DWORD(kind)
  discard DwmSetWindowAttribute(hwnd,
    DWORD(DWMWA_WINDOW_CORNER_PREFERENCE),
    addr v, DWORD(sizeof(DWORD)))

proc setWindowBorderColor*(hwnd: HWND; color: COLORREF) =
  ## Устанавливает цвет рамки окна (Windows 11).
  var c = color
  discard DwmSetWindowAttribute(hwnd,
    DWORD(DWMWA_BORDER_COLOR), addr c, DWORD(sizeof(COLORREF)))

proc setWindowCaptionColor*(hwnd: HWND; color: COLORREF) =
  ## Устанавливает цвет строки заголовка (Windows 11).
  var c = color
  discard DwmSetWindowAttribute(hwnd,
    DWORD(DWMWA_CAPTION_COLOR), addr c, DWORD(sizeof(COLORREF)))

proc setWindowTextColor*(hwnd: HWND; color: COLORREF) =
  ## Устанавливает цвет текста в строке заголовка (Windows 11).
  var c = color
  discard DwmSetWindowAttribute(hwnd,
    DWORD(DWMWA_TEXT_COLOR), addr c, DWORD(sizeof(COLORREF)))

proc enableDarkMode*(hwnd: HWND; enable: bool) =
  ## Включает/выключает тёмный режим рамки (Windows 10 build 18985+).
  var v = DWORD(ord(enable))
  discard DwmSetWindowAttribute(hwnd,
    DWORD(DWMWA_USE_IMMERSIVE_DARK_MODE),
    addr v, DWORD(sizeof(DWORD)))

proc getDwmAccentColor*(): COLORREF =
  ## Возвращает текущий акцентный цвет Windows.
  var color: DWORD
  var opaque: BOOL
  discard DwmGetColorizationColor(addr color, addr opaque)
  result = COLORREF(color and 0x00FFFFFF)  # убираем alpha


# =============================================================================
# РАЗДЕЛ 16. UxTheme — визуальные стили
# =============================================================================

proc isThemeActive*(): bool =
  IsThemeActive() != 0

proc enableVisualStyles*() =
  ## Активирует визуальные стили для текущего процесса
  ## (обычно вызывается через манифест, но можно и так).
  var empty = toWide("")
  discard SetWindowTheme(nil,
    cast[LPCWSTR](addr empty[0]),
    cast[LPCWSTR](addr empty[0]))

proc setWindowTheme*(hwnd: HWND; appName, subList: string) =
  ## Переключает тему элемента (например, "Explorer" для ListView).
  var a = toWide(appName)
  var s = toWide(subList)
  discard SetWindowTheme(hwnd,
    cast[LPCWSTR](addr a[0]),
    cast[LPCWSTR](addr s[0]))

proc applyExplorerTheme*(hwnd: HWND) =
  ## Применяет стиль Explorer (современный вид ListView, TreeView).
  setWindowTheme(hwnd, "Explorer", "")


# =============================================================================
# РАЗДЕЛ 17. Трей (System Tray / Notification Area)
# =============================================================================

const
  WM_TRAYICON* = WM_USER + 1  ## Пользовательское сообщение трея

type TrayIcon* = object
  ## Дескриптор иконки в трее.
  hwnd*:  HWND
  id*:    UINT
  hIcon*: HICON

proc trayAdd*(hwnd: HWND; id: int; hIcon: HICON;
              tooltip: string): TrayIcon =
  ## Добавляет иконку в область уведомлений.
  result = TrayIcon(hwnd: hwnd, id: UINT(id), hIcon: hIcon)
  var nid: NOTIFYICONDATAW
  nid.cbSize = DWORD(sizeof(NOTIFYICONDATAW))
  nid.hWnd   = hwnd
  nid.uID    = UINT(id)
  nid.uFlags = NIF_ICON or NIF_MESSAGE or NIF_TIP
  nid.uCallbackMessage = WM_TRAYICON
  nid.hIcon  = hIcon
  var tipW = toWide(tooltip)
  let copyLen = min(tipW.len - 1, 127)
  copyMem(addr nid.szTip[0], addr tipW[0], copyLen * 2)
  discard Shell_NotifyIconW(NIM_ADD, addr nid)

proc trayRemove*(ti: TrayIcon) =
  ## Убирает иконку из трея.
  var nid: NOTIFYICONDATAW
  nid.cbSize = DWORD(sizeof(NOTIFYICONDATAW))
  nid.hWnd   = ti.hwnd
  nid.uID    = ti.id
  discard Shell_NotifyIconW(NIM_DELETE, addr nid)

proc trayBalloon*(ti: TrayIcon; title, text: string;
                  icon = NIIF_INFO; timeoutMs = 5000) =
  ## Показывает всплывающую подсказку (balloon tip) трея.
  var nid: NOTIFYICONDATAW
  nid.cbSize      = DWORD(sizeof(NOTIFYICONDATAW))
  nid.hWnd        = ti.hwnd
  nid.uID         = ti.id
  nid.uFlags      = NIF_INFO
  nid.uVersion    = UINT(timeoutMs)   # uTimeout в старом API = uVersion
  nid.dwInfoFlags = UINT(icon)
  var titleW = toWide(title)
  var textW  = toWide(text)
  let tl = min(titleW.len - 1, 63)
  let il = min(textW.len  - 1, 255)
  copyMem(addr nid.szInfoTitle[0], addr titleW[0], tl * 2)
  copyMem(addr nid.szInfo[0],      addr textW[0],  il * 2)
  discard Shell_NotifyIconW(NIM_MODIFY, addr nid)


# =============================================================================
# РАЗДЕЛ 18. Реестр Windows
# =============================================================================

const
  HKLM* = cast[HKEY](0x80000002'u)
  HKCU* = cast[HKEY](0x80000001'u)
  HKCR* = cast[HKEY](0x80000000'u)
  HKUS* = cast[HKEY](0x80000003'u)


proc regReadString*(root: HKEY; subKey, name: string): string =
  var subW  = toWide(subKey)
  var nameW = toWide(name)
  var hk: HKEY
  if RegOpenKeyExW(root,
                   cast[LPCWSTR](addr subW[0]),
                   0,
                   winTypes.REGSAM(winTypes.KEY_READ),
                   addr hk) != LSTATUS(ERROR_SUCCESS):
    return ""
  var size: DWORD = 4096
  var buf = newSeq[Utf16Char](size div 2)
  var kind: DWORD
  if RegQueryValueExW(hk,
                      cast[LPCWSTR](addr nameW[0]),
                      nil,
                      addr kind,
                      cast[LPBYTE](addr buf[0]),
                      addr size) == LSTATUS(ERROR_SUCCESS):
    result = wideToStr(cast[LPCWSTR](addr buf[0]))
  discard RegCloseKey(hk)




proc regWriteString*(root: HKEY; subKey, name, value: string): bool =
  ## Записывает строковое значение в реестр.
  var subW   = toWide(subKey)
  var nameW  = toWide(name)
  var valueW = toWide(value)
  var hk: HKEY
  if RegCreateKeyExW(root, cast[LPCWSTR](addr subW[0]),
                     0, nil, 0, libWinAdvApi.KEY_WRITE, nil,
                     addr hk, nil) != LSTATUS(ERROR_SUCCESS):
    return false
  let bytes = DWORD((valueW.len) * 2)
  result = RegSetValueExW(hk, cast[LPCWSTR](addr nameW[0]),
      0, winTypes.REG_SZ, cast[LPBYTE](addr valueW[0]),
      bytes) == LSTATUS(ERROR_SUCCESS)
  discard RegCloseKey(hk)



proc regReadDword*(root: HKEY; subKey, name: string): uint32 =
  var subW  = toWide(subKey)
  var nameW = toWide(name)
  var hk: HKEY
  if RegOpenKeyExW(root, cast[LPCWSTR](addr subW[0]),
                   0, libWinAdvApi.KEY_READ, addr hk) != LSTATUS(ERROR_SUCCESS):
    return 0
  var val:  DWORD
  var size: DWORD = 4
  var kind: DWORD
  if RegQueryValueExW(hk, cast[LPCWSTR](addr nameW[0]),
                      nil, addr kind,
                      cast[LPBYTE](addr val), addr size) == LSTATUS(ERROR_SUCCESS):
    result = uint32(val)
  discard RegCloseKey(hk)


proc regWriteDword*(root: HKEY; subKey, name: string; value: uint32): bool =
  var subW  = toWide(subKey)
  var nameW = toWide(name)
  var hk: HKEY
  if RegCreateKeyExW(root, cast[LPCWSTR](addr subW[0]),
                     0, nil, 0, libWinAdvApi.KEY_WRITE, nil,
                     addr hk, nil) != LSTATUS(ERROR_SUCCESS):
    return false
  var v = DWORD(value)
  result = RegSetValueExW(hk, cast[LPCWSTR](addr nameW[0]),
    0, winTypes.REG_DWORD, cast[LPBYTE](addr v),
    DWORD(4)) == LSTATUS(ERROR_SUCCESS)
  discard RegCloseKey(hk)




# =============================================================================
# РАЗДЕЛ 19. Вспомогательные шаблоны для WndProc
# =============================================================================

template LOWORD*(lp: LPARAM): int16 = int16(cast[uint](lp) and 0xFFFF)
template HIWORD*(lp: LPARAM): int16 = int16((cast[uint](lp) shr 16) and 0xFFFF)
template LOWORDU*(wp: WPARAM): uint16 = uint16(cast[uint](wp) and 0xFFFF)
template HIWORDU*(wp: WPARAM): uint16 = uint16((cast[uint](wp) shr 16) and 0xFFFF)

template GET_X_LPARAM*(lp: LPARAM): int16 = LOWORD(lp)
template GET_Y_LPARAM*(lp: LPARAM): int16 = HIWORD(lp)

template MAKEWPARAM*(lo, hi: int): WPARAM =
  WPARAM((cast[uint](lo) and 0xFFFF) or (cast[uint](hi) shl 16))

template notifyCode*(wp: WPARAM): int =
  int(HIWORDU(wp))

template notifyId*(wp: WPARAM): int =
  int(LOWORDU(wp))

template notifyHwnd*(lp: LPARAM): HWND =
  cast[HWND](lp)

template scrollCode*(wp: WPARAM): int =
  int(LOWORDU(wp))

template scrollPos*(wp: WPARAM): int =
  int(HIWORDU(wp))


# =============================================================================
# РАЗДЕЛ 20. Утилиты — размер/DPI, инициализация общих элементов
# =============================================================================

proc initCommonControls*(flags: DWORD = ICC_WIN95_CLASSES or
                                        ICC_STANDARD_CLASSES or
                                        ICC_LISTVIEW_CLASSES or
                                        ICC_TREEVIEW_CLASSES or
                                        ICC_BAR_CLASSES or
                                        ICC_TAB_CLASSES or
                                        ICC_PROGRESS_CLASS or
                                        ICC_DATE_CLASSES) =
  ## Инициализирует все стандартные элементы управления.
  var ic: INITCOMMONCONTROLSEX
  ic.dwSize = DWORD(sizeof(INITCOMMONCONTROLSEX))
  ic.dwICC  = flags
  discard InitCommonControlsEx(ic)



proc getScreenSize*(): SIZE =
  result.cx = LONG(GetSystemMetrics(SM_CXSCREEN))
  result.cy = LONG(GetSystemMetrics(SM_CYSCREEN))

proc getClientSize*(hwnd: HWND): SIZE =
  var rc: RECT
  discard GetClientRect(hwnd, addr rc)
  result.cx = LONG(rectWidth(rc))
  result.cy = LONG(rectHeight(rc))

proc getWindowSize*(hwnd: HWND): SIZE =
  var rc: RECT
  discard GetWindowRect(hwnd, addr rc)
  result.cx = LONG(rectWidth(rc))
  result.cy = LONG(rectHeight(rc))

proc getWindowPos*(hwnd: HWND): POINT =
  var rc: RECT
  discard GetWindowRect(hwnd, addr rc)
  result = makePoint(rc.left, rc.top)

proc moveWindow*(hwnd: HWND; x, y, w, h: int; repaint = true) =
  discard MoveWindow(hwnd, INT(x), INT(y), INT(w), INT(h),
    BOOL(ord(repaint)))

proc enableWindow*(hwnd: HWND; enable: bool) =
  discard EnableWindow(hwnd, BOOL(ord(enable)))

proc isWindowEnabled*(hwnd: HWND): bool =
  IsWindowEnabled(hwnd) != 0

proc invalidate*(hwnd: HWND; erase = false) =
  ## Помечает всё окно как требующее перерисовки.
  discard InvalidateRect(hwnd, nil, BOOL(ord(erase)))

proc flashWindow*(hwnd: HWND; count = 3; intervalMs = 0.UINT) =
  ## Мигает иконкой в панели задач.
  var fi: FLASHWINFO
  fi.cbSize    = UINT(sizeof(FLASHWINFO))
  fi.hwnd      = hwnd
  fi.dwFlags   = FLASHW_TRAY or FLASHW_TIMERNOFG
  fi.uCount    = UINT(count)
  fi.dwTimeout = intervalMs
  discard FlashWindowEx(addr fi)

proc getModuleHandle*(): HINSTANCE =
  ## Возвращает HINSTANCE текущего модуля.
  result = GetModuleHandleW(nil)

proc getLastErrorMsg*(): string =
  ## Возвращает текстовое описание последней ошибки WinAPI.
  var buf: array[512, Utf16Char]
  let code = libWinKernel.GetLastError()
  discard FormatMessageW(
    FORMAT_MESSAGE_FROM_SYSTEM or FORMAT_MESSAGE_IGNORE_INSERTS,
    nil, code, 0,
    cast[LPWSTR](addr buf[0]), DWORD(512), nil)
  result = wideToStr(cast[LPCWSTR](addr buf[0]))


proc checkResult*(res: BOOL; op = "WinAPI"): bool {.discardable.} =
  ## Проверяет результат BOOL-функции WinAPI.
  ## При ошибке выводит сообщение и возвращает false.
  if res == 0:
    let fullMsg = op & ": " & getLastErrorMsg()
    var msgW   = toWide(fullMsg)
    var titleW = toWide("Ошибка")
    discard MessageBoxW(nil,
      cast[LPCWSTR](addr msgW[0]),
      cast[LPCWSTR](addr titleW[0]),
      MB_ICONERROR)
    return false
  result = true


# =============================================================================
# РАЗДЕЛ 21. Полезные шаблоны для объявления WndProc
# =============================================================================

template wndProcBody*(hwnd, msg, wp, lp: untyped; body: untyped): LRESULT =
  ## Удобная обёртка для тела оконной процедуры.
  ## Пример:
  ##   proc wndProc(hwnd: HWND, msg: UINT, wp: WPARAM, lp: LPARAM): LRESULT
  ##     {.stdcall.} =
  ##     wndProcBody(hwnd, msg, wp, lp):
  ##       case msg
  ##       of WM_DESTROY: postQuit()
  ##       else: discard
  block:
    var result {.inject.}: LRESULT = 0
    body
    result

## onMessage — шаблон для case-ветки WndProc.
## Использование внутри case msg:
##   of WM_CREATE:
##     createControls(hwnd)
##     return 0
## Шаблон onMessage не определяется отдельно, так как ключевое слово
## 'of' не может быть первым выражением тела шаблона в Nim.
## Используйте обычный синтаксис case..of напрямую.
