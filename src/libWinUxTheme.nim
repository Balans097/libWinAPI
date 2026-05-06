# =============================================================================
#  libWinUxTheme.nim
#  Полная обёртка Visual Styles / UxTheme API
#  uxtheme.dll  —  Windows 10 / Windows 11
#
#  Зависимости: winTypes.nim  (подключается через главный модуль libWin.nim)
#  Компилятор : Nim 2.x,  target: i386-windows / amd64-windows
#
#  Документация MSDN:
#    https://learn.microsoft.com/en-us/windows/win32/controls/visual-styles-reference
#    https://learn.microsoft.com/en-us/windows/win32/api/uxtheme/
# =============================================================================

{.pragma: uxApi, stdcall, dynlib: "uxtheme.dll".}

import winTypes


# =============================================================================
#  ОТКРЫТИЕ / ЗАКРЫТИЕ ТЕМЫ
# =============================================================================

# Открыть дескриптор темы для указанного класса элементов.
# pszClassList: например "Button", "Edit", "ListView::Header"
proc OpenThemeData*(
  hwnd        : HWND,
  pszClassList: LPCWSTR
): HTHEME {.uxApi, importc: "OpenThemeData".}

# OpenThemeData с расширенными флагами (OTD_*)
proc OpenThemeDataEx*(
  hwnd        : HWND,
  pszClassList: LPCWSTR,
  dwFlags     : DWORD
): HTHEME {.uxApi, importc: "OpenThemeDataEx".}

# Открыть тему для произвольного окна, не связанного с классом
proc OpenThemeDataForDpi*(
  hwnd        : HWND,
  pszClassList: LPCWSTR,
  dpi         : UINT
): HTHEME {.uxApi, importc: "OpenThemeDataForDpi".}

# Закрыть дескриптор темы
proc CloseThemeData*(
  hTheme: HTHEME
): HRESULT {.uxApi, importc: "CloseThemeData".}


# =============================================================================
#  ОТРИСОВКА ФОНА И РАМКИ
# =============================================================================

# Нарисовать фон элемента темы
proc DrawThemeBackground*(
  hTheme    : HTHEME,
  hdc       : HDC,
  iPartId   : int32,
  iStateId  : int32,
  pRect     : ptr RECT,
  pClipRect : ptr RECT
): HRESULT {.uxApi, importc: "DrawThemeBackground".}

# Нарисовать фон с расширенными параметрами (DTB_*)
proc DrawThemeBackgroundEx*(
  hTheme    : HTHEME,
  hdc       : HDC,
  iPartId   : int32,
  iStateId  : int32,
  pRect     : ptr RECT,
  pOptions  : ptr DTBGOPTS
): HRESULT {.uxApi, importc: "DrawThemeBackgroundEx".}

# Нарисовать рамку (edge) в стиле темы
proc DrawThemeEdge*(
  hTheme    : HTHEME,
  hdc       : HDC,
  iPartId   : int32,
  iStateId  : int32,
  pDestRect : ptr RECT,
  uEdge     : UINT,
  uFlags    : UINT,
  pContentRect: ptr RECT
): HRESULT {.uxApi, importc: "DrawThemeEdge".}

# Нарисовать иконку в стиле темы
proc DrawThemeIcon*(
  hTheme    : HTHEME,
  hdc       : HDC,
  iPartId   : int32,
  iStateId  : int32,
  pRect     : ptr RECT,
  himl      : HIMAGELIST,
  iImageIndex: int32
): HRESULT {.uxApi, importc: "DrawThemeIcon".}

# Нарисовать линию-разделитель
proc DrawThemeParentBackground*(
  hwnd  : HWND,
  hdc   : HDC,
  prc   : ptr RECT
): HRESULT {.uxApi, importc: "DrawThemeParentBackground".}

# DrawThemeParentBackground с расширенными флагами
proc DrawThemeParentBackgroundEx*(
  hwnd  : HWND,
  hdc   : HDC,
  dwFlags: DWORD,
  prc   : ptr RECT
): HRESULT {.uxApi, importc: "DrawThemeParentBackgroundEx".}


# =============================================================================
#  ОТРИСОВКА ТЕКСТА
# =============================================================================

# Нарисовать текст в стиле темы
proc DrawThemeText*(
  hTheme   : HTHEME,
  hdc      : HDC,
  iPartId  : int32,
  iStateId : int32,
  pszText  : LPCWSTR,
  cchText  : int32,
  dwTextFlags : DWORD,
  dwTextFlags2: DWORD,
  pRect    : ptr RECT
): HRESULT {.uxApi, importc: "DrawThemeText".}

# Нарисовать текст с расширенными параметрами (DTTOPTS)
proc DrawThemeTextEx*(
  hTheme   : HTHEME,
  hdc      : HDC,
  iPartId  : int32,
  iStateId : int32,
  pszText  : LPCWSTR,
  cchText  : int32,
  dwTextFlags: DWORD,
  pRect    : ptr RECT,
  pOptions : ptr DTTOPTS
): HRESULT {.uxApi, importc: "DrawThemeTextEx".}


# =============================================================================
#  ПОЛУЧЕНИЕ МЕТРИК И СВОЙСТВ ТЕМЫ
# =============================================================================

# Получить прямоугольник содержимого элемента (вычесть поля из bounding rect)
proc GetThemeBackgroundContentRect*(
  hTheme      : HTHEME,
  hdc         : HDC,
  iPartId     : int32,
  iStateId    : int32,
  pBoundingRect: ptr RECT,
  pContentRect: ptr RECT
): HRESULT {.uxApi, importc: "GetThemeBackgroundContentRect".}

# Получить ограничивающий прямоугольник по прямоугольнику содержимого
proc GetThemeBackgroundExtent*(
  hTheme      : HTHEME,
  hdc         : HDC,
  iPartId     : int32,
  iStateId    : int32,
  pContentRect: ptr RECT,
  pExtentRect : ptr RECT
): HRESULT {.uxApi, importc: "GetThemeBackgroundExtent".}

# Получить регион фона элемента темы
proc GetThemeBackgroundRegion*(
  hTheme  : HTHEME,
  hdc     : HDC,
  iPartId : int32,
  iStateId: int32,
  pRect   : ptr RECT,
  pRegion : ptr HRGN
): HRESULT {.uxApi, importc: "GetThemeBackgroundRegion".}

# Получить размер элемента темы (THEMESIZE)
proc GetThemePartSize*(
  hTheme  : HTHEME,
  hdc     : HDC,
  iPartId : int32,
  iStateId: int32,
  prc     : ptr RECT,
  eSize   : THEMESIZE,
  psz     : ptr SIZE
): HRESULT {.uxApi, importc: "GetThemePartSize".}

# Получить метрики текста темы
proc GetThemeTextExtent*(
  hTheme      : HTHEME,
  hdc         : HDC,
  iPartId     : int32,
  iStateId    : int32,
  pszText     : LPCWSTR,
  cchCharCount: int32,
  dwTextFlags : DWORD,
  pBoundingRect: ptr RECT,
  pExtentRect : ptr RECT
): HRESULT {.uxApi, importc: "GetThemeTextExtent".}

# Получить метрики шрифта темы
proc GetThemeTextMetrics*(
  hTheme  : HTHEME,
  hdc     : HDC,
  iPartId : int32,
  iStateId: int32,
  ptm     : ptr TEXTMETRICW
): HRESULT {.uxApi, importc: "GetThemeTextMetrics".}

# Получить bool-свойство темы
proc GetThemeBool*(
  hTheme   : HTHEME,
  iPartId  : int32,
  iStateId : int32,
  iPropId  : int32,
  pfVal    : ptr BOOL
): HRESULT {.uxApi, importc: "GetThemeBool".}

# Получить цветовое свойство темы
proc GetThemeColor*(
  hTheme   : HTHEME,
  iPartId  : int32,
  iStateId : int32,
  iPropId  : int32,
  pColor   : ptr COLORREF
): HRESULT {.uxApi, importc: "GetThemeColor".}

# Получить enum-свойство темы
proc GetThemeEnumValue*(
  hTheme   : HTHEME,
  iPartId  : int32,
  iStateId : int32,
  iPropId  : int32,
  piVal    : ptr int32
): HRESULT {.uxApi, importc: "GetThemeEnumValue".}

# Получить свойство-шрифт темы
proc GetThemeFont*(
  hTheme   : HTHEME,
  hdc      : HDC,
  iPartId  : int32,
  iStateId : int32,
  iPropId  : int32,
  pFont    : ptr LOGFONTW
): HRESULT {.uxApi, importc: "GetThemeFont".}

# Получить целочисленное свойство темы
proc GetThemeInt*(
  hTheme   : HTHEME,
  iPartId  : int32,
  iStateId : int32,
  iPropId  : int32,
  piVal    : ptr int32
): HRESULT {.uxApi, importc: "GetThemeInt".}

# Получить массив целых чисел из темы
proc GetThemeIntList*(
  hTheme   : HTHEME,
  iPartId  : int32,
  iStateId : int32,
  iPropId  : int32,
  pIntList : ptr INTLIST
): HRESULT {.uxApi, importc: "GetThemeIntList".}

# Получить поля (MARGINS) из темы
proc GetThemeMargins*(
  hTheme   : HTHEME,
  hdc      : HDC,
  iPartId  : int32,
  iStateId : int32,
  iPropId  : int32,
  prc      : ptr RECT,
  pMargins : ptr MARGINS
): HRESULT {.uxApi, importc: "GetThemeMargins".}

# Получить метрику (число) из темы
proc GetThemeMetric*(
  hTheme   : HTHEME,
  hdc      : HDC,
  iPartId  : int32,
  iStateId : int32,
  iPropId  : int32,
  piVal    : ptr int32
): HRESULT {.uxApi, importc: "GetThemeMetric".}

# Получить позицию (POINT) из темы
proc GetThemePosition*(
  hTheme   : HTHEME,
  iPartId  : int32,
  iStateId : int32,
  iPropId  : int32,
  pPoint   : ptr POINT
): HRESULT {.uxApi, importc: "GetThemePosition".}

# Получить прямоугольник из темы
proc GetThemeRect*(
  hTheme   : HTHEME,
  iPartId  : int32,
  iStateId : int32,
  iPropId  : int32,
  pRect    : ptr RECT
): HRESULT {.uxApi, importc: "GetThemeRect".}

# Получить строковое свойство темы
proc GetThemeString*(
  hTheme      : HTHEME,
  iPartId     : int32,
  iStateId    : int32,
  iPropId     : int32,
  pszBuff     : LPWSTR,
  cchMaxBuffChars: int32
): HRESULT {.uxApi, importc: "GetThemeString".}

# Получить данные потока (stream) из темы
proc GetThemeStream*(
  hTheme     : HTHEME,
  iPartId    : int32,
  iStateId   : int32,
  iPropId    : int32,
  ppvStream  : ptr pointer,
  pcbStream  : ptr DWORD,
  hInst      : HINSTANCE
): HRESULT {.uxApi, importc: "GetThemeStream".}

# Получить системный bool темы
proc GetThemeSysBool*(
  hTheme  : HTHEME,
  iBoolId : int32
): BOOL {.uxApi, importc: "GetThemeSysBool".}

# Получить системный цвет темы
proc GetThemeSysColor*(
  hTheme    : HTHEME,
  iColorId  : int32
): COLORREF {.uxApi, importc: "GetThemeSysColor".}

# Получить системный цветовой brush темы
proc GetThemeSysColorBrush*(
  hTheme  : HTHEME,
  iColorId: int32
): HBRUSH {.uxApi, importc: "GetThemeSysColorBrush".}

# Получить системный шрифт темы
proc GetThemeSysFont*(
  hTheme  : HTHEME,
  iFontId : int32,
  plf     : ptr LOGFONTW
): HRESULT {.uxApi, importc: "GetThemeSysFont".}

# Получить системный int темы
proc GetThemeSysInt*(
  hTheme : HTHEME,
  iIntId : int32,
  piVal  : ptr int32
): HRESULT {.uxApi, importc: "GetThemeSysInt".}

# Получить системный размер темы
proc GetThemeSysSize*(
  hTheme  : HTHEME,
  iSizeId : int32
): int32 {.uxApi, importc: "GetThemeSysSize".}

# Получить системную строку темы
proc GetThemeSysString*(
  hTheme        : HTHEME,
  iStringId     : int32,
  pszStringBuff : LPWSTR,
  cchMaxStringChars: int32
): HRESULT {.uxApi, importc: "GetThemeSysString".}

# Получить имя цветовой схемы (Color, Size, CanonicalName)
proc GetCurrentThemeName*(
  pszThemeFileName: LPWSTR,
  cchMaxNameChars : int32,
  pszColorBuff    : LPWSTR,
  cchMaxColorChars: int32,
  pszSizeBuff     : LPWSTR,
  cchMaxSizeChars : int32
): HRESULT {.uxApi, importc: "GetCurrentThemeName".}

# Получить имя файла темы по умолчанию
proc GetThemeDocumentationProperty*(
  pszThemeName : LPCWSTR,
  pszPropertyName: LPCWSTR,
  pszValueBuff : LPWSTR,
  cchMaxValChars: int32
): HRESULT {.uxApi, importc: "GetThemeDocumentationProperty".}

# Получить описание состояния части/элемента темы (для диагностики)
proc GetThemePropertyOrigin*(
  hTheme   : HTHEME,
  iPartId  : int32,
  iStateId : int32,
  iPropId  : int32,
  pOrigin  : ptr PROPERTYORIGIN
): HRESULT {.uxApi, importc: "GetThemePropertyOrigin".}

# Получить имя темы (для отображения)
proc GetThemeName*(
  hTheme        : HTHEME,
  pszNameBuff   : LPWSTR,
  cchMaxNameChars: int32
): HRESULT {.uxApi, importc: "GetThemeName".}

# Получить имя класса из дескриптора темы
proc GetThemeClass*(
  hTheme        : HTHEME,
  pszClassBuff  : LPWSTR,
  cchMaxClassChars: int32
): HRESULT {.uxApi, importc: "GetThemeClass".}

# Получить прозрачность темы
proc GetThemeTransitionDuration*(
  hTheme          : HTHEME,
  iPartId         : int32,
  iStateIdFrom    : int32,
  iStateIdTo      : int32,
  iPropId         : int32,
  pdwDuration     : ptr DWORD
): HRESULT {.uxApi, importc: "GetThemeTransitionDuration".}

# Получить bitmap-свойство темы
proc GetThemeBitmap*(
  hTheme   : HTHEME,
  iPartId  : int32,
  iStateId : int32,
  iPropId  : int32,
  dwFlags  : ULONG,
  phBitmap : ptr HBITMAP
): HRESULT {.uxApi, importc: "GetThemeBitmap".}

# Получить данные изображения темы
proc GetThemeFilename*(
  hTheme      : HTHEME,
  iPartId     : int32,
  iStateId    : int32,
  iPropId     : int32,
  pszThemeFilename: LPWSTR,
  cchMaxBuffChars: int32
): HRESULT {.uxApi, importc: "GetThemeFilename".}


# =============================================================================
#  HIT-TEST
# =============================================================================

# Проверить, попадает ли точка в прозрачный или непрозрачный регион элемента
proc HitTestThemeBackground*(
  hTheme      : HTHEME,
  hdc         : HDC,
  iPartId     : int32,
  iStateId    : int32,
  dwOptions   : DWORD,
  pRect       : ptr RECT,
  hrgn        : HRGN,
  ptTest      : POINT,
  pwHitTestCode: ptr WORD
): HRESULT {.uxApi, importc: "HitTestThemeBackground".}


# =============================================================================
#  СОСТОЯНИЕ ВИЗУАЛЬНЫХ СТИЛЕЙ
# =============================================================================

# Проверить, включены ли визуальные стили для приложения
proc IsThemeActive*(): BOOL {.uxApi, importc: "IsThemeActive".}

# Проверить, включено ли применение темы для данного окна
proc IsAppThemed*(): BOOL {.uxApi, importc: "IsAppThemed".}

# Проверить, является ли элемент темы определённым (non-null) фоном
proc IsThemeBackgroundPartiallyTransparent*(
  hTheme  : HTHEME,
  iPartId : int32,
  iStateId: int32
): BOOL {.uxApi, importc: "IsThemeBackgroundPartiallyTransparent".}

# Проверить, определена ли часть/состояние в теме
proc IsThemePartDefined*(
  hTheme  : HTHEME,
  iPartId : int32,
  iStateId: int32
): BOOL {.uxApi, importc: "IsThemePartDefined".}

# Проверить, поддерживает ли DWM стеклянный эффект (устарело — всегда TRUE в Win8+)
proc IsCompositionActive*(): BOOL {.uxApi, importc: "IsCompositionActive".}


# =============================================================================
#  УПРАВЛЕНИЕ ТЕМАМИ ОКНА
# =============================================================================

# Задать/снять тему для окна
proc SetWindowTheme*(
  hwnd         : HWND,
  pszSubAppName: LPCWSTR,
  pszSubIdList : LPCWSTR
): HRESULT {.uxApi, importc: "SetWindowTheme".}

# Задать тему с расширенными флагами (SWTF_*)
proc SetWindowThemeAttribute*(
  hwnd       : HWND,
  eAttribute : WINDOWTHEMEATTRIBUTETYPE,
  pvAttribute: pointer,
  cbAttribute: DWORD
): HRESULT {.uxApi, importc: "SetWindowThemeAttribute".}

# Разрешить/запретить переходы (анимацию) для окна
proc SetThemeAppProperties*(
  dwFlags: DWORD
): void {.uxApi, importc: "SetThemeAppProperties".}

# Получить текущие флаги свойств приложения
proc GetThemeAppProperties*(): DWORD {.uxApi, importc: "GetThemeAppProperties".}


# =============================================================================
#  БУФЕРИЗОВАННОЕ РИСОВАНИЕ (Buffered Paint API — Vista+)
# =============================================================================

# Инициализировать API буферизованного рисования (один раз на поток)
proc BufferedPaintInit*(): HRESULT {.uxApi, importc: "BufferedPaintInit".}

# Завершить использование API (парно с BufferedPaintInit)
proc BufferedPaintUnInit*(): HRESULT {.uxApi, importc: "BufferedPaintUnInit".}

# Начать операцию буферизованного рисования
proc BeginBufferedPaint*(
  hdcTarget : HDC,
  prcTarget : ptr RECT,
  dwFormat  : BP_BUFFERFORMAT,
  pPaintParams: ptr BP_PAINTPARAMS,
  phdc      : ptr HDC
): HPAINTBUFFER {.uxApi, importc: "BeginBufferedPaint".}

# Завершить операцию буферизованного рисования
proc EndBufferedPaint*(
  hBufferedPaint: HPAINTBUFFER,
  fUpdateTarget : BOOL
): HRESULT {.uxApi, importc: "EndBufferedPaint".}

# Получить DC буфера рисования
proc GetBufferedPaintDC*(
  hBufferedPaint: HPAINTBUFFER
): HDC {.uxApi, importc: "GetBufferedPaintDC".}

# Получить целевой DC из дескриптора буфера
proc GetBufferedPaintTargetDC*(
  hBufferedPaint: HPAINTBUFFER
): HDC {.uxApi, importc: "GetBufferedPaintTargetDC".}

# Получить целевой RECT буфера рисования
proc GetBufferedPaintTargetRect*(
  hBufferedPaint: HPAINTBUFFER,
  prc           : ptr RECT
): HRESULT {.uxApi, importc: "GetBufferedPaintTargetRect".}

# Установить прозрачность (alpha) всего буфера или его части
proc BufferedPaintSetAlpha*(
  hBufferedPaint: HPAINTBUFFER,
  prc           : ptr RECT,
  alpha         : BYTE
): HRESULT {.uxApi, importc: "BufferedPaintSetAlpha".}

# Очистить буфер рисования (заполнить нулями)
proc BufferedPaintClear*(
  hBufferedPaint: HPAINTBUFFER,
  prc           : ptr RECT
): HRESULT {.uxApi, importc: "BufferedPaintClear".}

# Получить информацию о битах буфера (для прямого доступа к пикселям)
proc GetBufferedPaintBits*(
  hBufferedPaint: HPAINTBUFFER,
  ppbBuffer     : ptr ptr RGBQUAD,
  pcxRow        : ptr int32
): HRESULT {.uxApi, importc: "GetBufferedPaintBits".}


# =============================================================================
#  БУФЕРИЗОВАННАЯ АНИМАЦИЯ (Buffered Animation — Vista+)
# =============================================================================

# Начать анимационный переход между двумя состояниями
proc BeginBufferedAnimation*(
  hwnd        : HWND,
  hdcTarget   : HDC,
  prcTarget   : ptr RECT,
  dwFormat    : BP_BUFFERFORMAT,
  pPaintParams: ptr BP_PAINTPARAMS,
  pAnimationParams: ptr BP_ANIMATIONPARAMS,
  phdcFrom    : ptr HDC,
  phdcTo      : ptr HDC
): HANIMATIONBUFFER {.uxApi, importc: "BeginBufferedAnimation".}

# Завершить анимационный переход
proc EndBufferedAnimation*(
  hbpAnimation: HANIMATIONBUFFER,
  fUpdateTarget: BOOL
): HRESULT {.uxApi, importc: "EndBufferedAnimation".}

# Нарисовать текущий кадр анимации (вызывается при WM_PAINT)
proc BufferedPaintRenderAnimation*(
  hwnd     : HWND,
  hdcTarget: HDC
): BOOL {.uxApi, importc: "BufferedPaintRenderAnimation".}

# Остановить анимацию для окна
proc BufferedPaintStopAllAnimations*(
  hwnd: HWND
): HRESULT {.uxApi, importc: "BufferedPaintStopAllAnimations".}


# =============================================================================
#  ПРОЧЕЕ
# =============================================================================

# Включить / выключить тему для всего приложения (устарело, но экспортируется)
proc EnableThemeDialogTexture*(
  hwnd  : HWND,
  dwFlags: DWORD
): HRESULT {.uxApi, importc: "EnableThemeDialogTexture".}

# Проверить, включена ли текстура диалога
proc IsThemeDialogTextureEnabled*(
  hwnd: HWND
): BOOL {.uxApi, importc: "IsThemeDialogTextureEnabled".}


# =============================================================================
#
#  ВЫСОКОУРОВНЕВЫЕ ВСПОМОГАТЕЛЬНЫЕ ФУНКЦИИ (Nim-обёртки)
#
# =============================================================================

# -----------------------------------------------------------------------------
#  uxIsThemeActive — проверить, активны ли визуальные стили
# -----------------------------------------------------------------------------
proc uxIsThemeActive*(): bool =
  IsThemeActive() != 0

# -----------------------------------------------------------------------------
#  uxIsAppThemed — проверить, применена ли тема к текущему приложению
# -----------------------------------------------------------------------------
proc uxIsAppThemed*(): bool =
  IsAppThemed() != 0

# -----------------------------------------------------------------------------
#  uxOpenTheme — открыть тему для класса элемента (возвращает HTHEME или 0)
# -----------------------------------------------------------------------------
proc uxOpenTheme*(hwnd: HWND; className: string): HTHEME =
  let wname = newWideCString(className)
  result = OpenThemeData(hwnd, wname)

# -----------------------------------------------------------------------------
#  uxOpenThemeEx — открыть тему с флагами OTD_*
# -----------------------------------------------------------------------------
proc uxOpenThemeEx*(hwnd: HWND; className: string; flags: DWORD): HTHEME =
  let wname = newWideCString(className)
  result = OpenThemeDataEx(hwnd, wname, flags)

# -----------------------------------------------------------------------------
#  uxCloseTheme — закрыть тему (безопасно при HTHEME = 0)
# -----------------------------------------------------------------------------
proc uxCloseTheme*(hTheme: var HTHEME) =
  if hTheme != nil:
    discard CloseThemeData(hTheme)
    hTheme = nil

# -----------------------------------------------------------------------------
#  uxDrawBackground — нарисовать фон элемента темы
# -----------------------------------------------------------------------------
proc uxDrawBackground*(
  hTheme : HTHEME; hdc: HDC;
  part, state: int32;
  rc: RECT; clip: ptr RECT = nil
) =
  var r = rc
  discard DrawThemeBackground(hTheme, hdc, part, state, addr r, clip)

# -----------------------------------------------------------------------------
#  uxDrawText — нарисовать текст в стиле темы
# -----------------------------------------------------------------------------
proc uxDrawText*(
  hTheme  : HTHEME; hdc: HDC;
  part, state: int32;
  text    : string;
  flags   : DWORD;
  rc      : var RECT
) =
  let wtext = newWideCString(text)
  discard DrawThemeText(hTheme, hdc, part, state,
                        wtext, -1, flags, 0, addr rc)


# -----------------------------------------------------------------------------
#  uxGetColor — получить цвет свойства темы (возвращает COLORREF)
# -----------------------------------------------------------------------------
proc uxGetColor*(
  hTheme: HTHEME; part, state, propId: int32
): COLORREF =
  var c: COLORREF = 0
  discard GetThemeColor(hTheme, part, state, propId, addr c)
  result = c

# -----------------------------------------------------------------------------
#  uxGetInt — получить целочисленное свойство темы
# -----------------------------------------------------------------------------
proc uxGetInt*(
  hTheme: HTHEME; part, state, propId: int32
): int32 =
  var v: int32 = 0
  discard GetThemeInt(hTheme, part, state, propId, addr v)
  result = v

# -----------------------------------------------------------------------------
#  uxGetMetric — получить системный размер темы (например TMT_BORDERSIZE)
# -----------------------------------------------------------------------------
proc uxGetMetric*(
  hTheme: HTHEME; hdc: HDC; part, state, propId: int32
): int32 =
  var v: int32 = 0
  discard GetThemeMetric(hTheme, hdc, part, state, propId, addr v)
  result = v

# -----------------------------------------------------------------------------
#  uxGetMargins — получить поля элемента темы
# -----------------------------------------------------------------------------
proc uxGetMargins*(
  hTheme: HTHEME; hdc: HDC; part, state, propId: int32
): MARGINS =
  var m: MARGINS
  discard GetThemeMargins(hTheme, hdc, part, state, propId, nil, addr m)
  result = m

# -----------------------------------------------------------------------------
#  uxGetPartSize — получить размер элемента темы
# -----------------------------------------------------------------------------
proc uxGetPartSize*(
  hTheme: HTHEME; hdc: HDC; part, state: int32;
  sz: THEMESIZE = TS_DRAW
): SIZE =
  var s: SIZE
  discard GetThemePartSize(hTheme, hdc, part, state, nil, sz, addr s)
  result = s

# -----------------------------------------------------------------------------
#  uxGetContentRect — вычислить прямоугольник содержимого
# -----------------------------------------------------------------------------
proc uxGetContentRect*(
  hTheme: HTHEME; hdc: HDC; part, state: int32; bounding: RECT
): RECT =
  var b = bounding
  var r: RECT
  discard GetThemeBackgroundContentRect(hTheme, hdc, part, state, addr b, addr r)
  result = r

# -----------------------------------------------------------------------------
#  uxIsTransparent — частично ли прозрачен фон элемента
# -----------------------------------------------------------------------------
proc uxIsTransparent*(hTheme: HTHEME; part, state: int32): bool =
  IsThemeBackgroundPartiallyTransparent(hTheme, part, state) != 0

# -----------------------------------------------------------------------------
#  uxIsPartDefined — определена ли часть/состояние в теме
# -----------------------------------------------------------------------------
proc uxIsPartDefined*(hTheme: HTHEME; part, state: int32): bool =
  IsThemePartDefined(hTheme, part, state) != 0

# -----------------------------------------------------------------------------
#  uxSetWindowTheme — применить/снять тему к окну
#  subApp  = "" → сбросить к стандартному поведению
#  subApp  = " " → отключить тему для окна
# -----------------------------------------------------------------------------
proc uxSetWindowTheme*(hwnd: HWND; subApp: string; subIdList: string = "") =
  var wApp: LPCWSTR = nil
  if subApp.len > 0:
    wApp = newWideCString(subApp)
  var wIds: LPCWSTR = nil
  if subIdList.len > 0:
    wIds = newWideCString(subIdList)
  discard SetWindowTheme(hwnd, wApp, wIds)


# -----------------------------------------------------------------------------
#  uxDisableTheme — полностью отключить тему для конкретного окна
# -----------------------------------------------------------------------------
proc uxDisableTheme*(hwnd: HWND) =
  discard SetWindowTheme(hwnd, newWideCString(" "), nil)

# -----------------------------------------------------------------------------
#  uxGetCurrentThemeName — получить имя текущей темы, цветовой схемы и размера
# -----------------------------------------------------------------------------
proc uxGetCurrentThemeName*(): tuple[theme, color, size: string] =
  var
    theme : array[512, Utf16Char]
    color : array[256, Utf16Char]
    sz    : array[256, Utf16Char]
  discard GetCurrentThemeName(
    cast[LPWSTR](addr theme[0]), 512,
    cast[LPWSTR](addr color[0]), 256,
    cast[LPWSTR](addr sz[0]),    256
  )
  result = (
    theme: $cast[WideCString](addr theme[0]),
    color: $cast[WideCString](addr color[0]),
    size : $cast[WideCString](addr sz[0])
  )

# -----------------------------------------------------------------------------
#  uxGetSysColor — получить системный цвет из темы
# -----------------------------------------------------------------------------
proc uxGetSysColor*(hTheme: HTHEME; colorId: int32): COLORREF =
  GetThemeSysColor(hTheme, colorId)

# -----------------------------------------------------------------------------
#  uxGetSysSize — получить системный размер из темы (DPI-зависимый)
# -----------------------------------------------------------------------------
proc uxGetSysSize*(hTheme: HTHEME; sizeId: int32): int32 =
  GetThemeSysSize(hTheme, sizeId)

# -----------------------------------------------------------------------------
#  uxGetTransitionDuration — длительность анимации перехода (мс)
# -----------------------------------------------------------------------------
proc uxGetTransitionDuration*(
  hTheme: HTHEME; part, stateFrom, stateTo, propId: int32
): DWORD =
  var d: DWORD = 0
  discard GetThemeTransitionDuration(hTheme, part, stateFrom, stateTo,
                                      propId, addr d)
  result = d

# -----------------------------------------------------------------------------
#  uxEnableDialogTexture — включить текстуру фона диалога
# -----------------------------------------------------------------------------
proc uxEnableDialogTexture*(hwnd: HWND; enable: bool) =
  let flags: DWORD = if enable: ETDT_ENABLETAB else: ETDT_DISABLE
  discard EnableThemeDialogTexture(hwnd, flags)

# -----------------------------------------------------------------------------
#  Буферизованная отрисовка: простой RAII-хелпер
#  Использование:
#    var dc: HDC
#    let buf = uxBeginPaint(hdc, rc, dc)
#    # рисуем в dc...
#    uxEndPaint(buf)
# -----------------------------------------------------------------------------
proc uxBeginPaint*(
  hdcTarget: HDC; rc: var RECT;
  hdcOut: var HDC;
  alpha: bool = false
): HPAINTBUFFER =
  discard BufferedPaintInit()
  var params = BP_PAINTPARAMS(cbSize: sizeof(BP_PAINTPARAMS).DWORD)
  if alpha:
    params.dwFlags = BPPF_ERASE
  result = BeginBufferedPaint(hdcTarget, addr rc,
                               BPBF_DIB, addr params, addr hdcOut)

proc uxEndPaint*(buf: HPAINTBUFFER; commit: bool = true) =
  discard EndBufferedPaint(buf, if commit: 1 else: 0)
  discard BufferedPaintUnInit()

# -----------------------------------------------------------------------------
#  uxSetAlpha — установить альфа-канал всего буфера (255 = полностью непрозрачно)
# -----------------------------------------------------------------------------
proc uxSetAlpha*(buf: HPAINTBUFFER; alpha: uint8; rc: ptr RECT = nil) =
  discard BufferedPaintSetAlpha(buf, rc, BYTE(alpha))
