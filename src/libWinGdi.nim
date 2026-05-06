## libWinGdi.nim
## Полная обёртка gdi32.dll / msimg32.dll для Windows 10 / Windows 11
## Часть проекта WinAPI wrapper на Nim
##
## Исправления:
##   - Убраны дублирующиеся importc в прагмах (pragma уже содержит importc)
##   - ScriptString_pSize перенесён в libWinUsp10 (usp10.dll / Uniscribe)
##   - FillRect, FrameRect, InvertRect, DrawFocusRect, DrawEdge,
##     DrawFrameControl, CopyImage — оставлены здесь как псевдонимы
##     user32, поскольку исторически применяются в GDI-контексте
##   - Добавлены функции OpenGL (ChoosePixelFormat, SetPixelFormat и др.)
##   - Добавлены функции EnumDisplaySettings, EnumDisplayDevices
##   - Добавлены GetTextExtentPoint, GetCharWidthFloat, GetCharABCWidthsI
##   - Добавлены wglCreateContext / wglMakeCurrent (opengl32)

import winTypes

# ============================================================
# Прагмы — динамические библиотеки
# ============================================================

{.pragma: gdi,    stdcall, dynlib: "gdi32".}
{.pragma: msimg,  stdcall, dynlib: "msimg32".}
{.pragma: winapi, stdcall, dynlib: "user32".}
{.pragma: ogl,    stdcall, dynlib: "opengl32".}


# ============================================================
# Контекст устройства (DC)
# ============================================================

proc CreateDCA*(lpszDriver, lpszDevice, lpszPort: cstring,
  pdm: pointer): HDC
  {.gdi, importc: "CreateDCA".}

proc CreateDCW*(lpszDriver, lpszDevice, lpszPort: LPCWSTR,
  pdm: ptr DEVMODEW): HDC
  {.gdi, importc: "CreateDCW".}

proc CreateCompatibleDC*(hDC: HDC): HDC
  {.gdi, importc: "CreateCompatibleDC".}

proc DeleteDC*(hDC: HDC): BOOL
  {.gdi, importc: "DeleteDC".}

proc SaveDC*(hDC: HDC): INT
  {.gdi, importc: "SaveDC".}

proc RestoreDC*(hDC: HDC, nSavedDC: INT): BOOL
  {.gdi, importc: "RestoreDC".}

proc CancelDC*(hDC: HDC): BOOL
  {.gdi, importc: "CancelDC".}

proc ResetDCW*(hDC: HDC, lpDM: ptr DEVMODEW): HDC
  {.gdi, importc: "ResetDCW".}

proc GetDCOrgEx*(hDC: HDC, lppt: ptr POINT): BOOL
  {.gdi, importc: "GetDCOrgEx".}

proc SetDCBrushColor*(hDC: HDC, color: COLORREF): COLORREF
  {.gdi, importc: "SetDCBrushColor".}

proc GetDCBrushColor*(hDC: HDC): COLORREF
  {.gdi, importc: "GetDCBrushColor".}

proc SetDCPenColor*(hDC: HDC, color: COLORREF): COLORREF
  {.gdi, importc: "SetDCPenColor".}

proc GetDCPenColor*(hDC: HDC): COLORREF
  {.gdi, importc: "GetDCPenColor".}

proc GetDeviceCaps*(hDC: HDC, nIndex: INT): INT
  {.gdi, importc: "GetDeviceCaps".}

proc GetLayout*(hDC: HDC): DWORD
  {.gdi, importc: "GetLayout".}

proc SetLayout*(hDC: HDC, l: DWORD): DWORD
  {.gdi, importc: "SetLayout".}

# Перечисление устройств отображения и настроек дисплея
proc EnumDisplayDevicesW*(lpDevice: LPCWSTR, iDevNum: DWORD,
  lpDisplayDevice: pointer, dwFlags: DWORD): BOOL
  {.gdi, importc: "EnumDisplayDevicesW".}

proc EnumDisplaySettingsW*(lpszDeviceName: LPCWSTR,
  iModeNum: DWORD, lpDevMode: ptr DEVMODEW): BOOL
  {.gdi, importc: "EnumDisplaySettingsW".}

proc EnumDisplaySettingsExW*(lpszDeviceName: LPCWSTR,
  iModeNum: DWORD, lpDevMode: ptr DEVMODEW, dwFlags: DWORD): BOOL
  {.gdi, importc: "EnumDisplaySettingsExW".}

proc ChangeDisplaySettingsW*(lpDevMode: ptr DEVMODEW,
  dwFlags: DWORD): LONG
  {.gdi, importc: "ChangeDisplaySettingsW".}

proc ChangeDisplaySettingsExW*(lpszDeviceName: LPCWSTR,
  lpDevMode: ptr DEVMODEW, hwnd: HWND,
  dwFlags: DWORD, lParam: LPVOID): LONG
  {.gdi, importc: "ChangeDisplaySettingsExW".}


# ============================================================
# GDI-объекты
# ============================================================

proc SelectObject*(hDC: HDC, h: HGDIOBJ): HGDIOBJ
  {.gdi, importc: "SelectObject".}

proc DeleteObject*(ho: HGDIOBJ): BOOL
  {.gdi, importc: "DeleteObject".}

proc GetObjectW*(h: HGDIOBJ, c: INT, pv: LPVOID): INT
  {.gdi, importc: "GetObjectW".}

proc GetObjectType*(h: HGDIOBJ): DWORD
  {.gdi, importc: "GetObjectType".}

proc GetStockObject*(i: INT): HGDIOBJ
  {.gdi, importc: "GetStockObject".}

proc UnrealizeObject*(h: HGDIOBJ): BOOL
  {.gdi, importc: "UnrealizeObject".}


# ============================================================
# Перо (Pen)
# ============================================================

proc CreatePen*(iStyle, cWidth: INT, color: COLORREF): HPEN
  {.gdi, importc: "CreatePen".}

proc CreatePenIndirect*(plpen: ptr LOGPEN): HPEN
  {.gdi, importc: "CreatePenIndirect".}

proc ExtCreatePen*(iPenStyle, cWidth: DWORD, plbrush: ptr LOGBRUSH,
  cStyle: DWORD, pstyle: ptr DWORD): HPEN
  {.gdi, importc: "ExtCreatePen".}

proc GetCurrentPositionEx*(hDC: HDC, lppt: ptr POINT): BOOL
  {.gdi, importc: "GetCurrentPositionEx".}

proc MoveToEx*(hDC: HDC, x, y: INT, lppt: ptr POINT): BOOL
  {.gdi, importc: "MoveToEx".}

proc LineTo*(hDC: HDC, x, y: INT): BOOL
  {.gdi, importc: "LineTo".}

proc Polyline*(hDC: HDC, apt: ptr POINT, cpt: INT): BOOL
  {.gdi, importc: "Polyline".}

proc PolylineTo*(hDC: HDC, apt: ptr POINT, cpt: DWORD): BOOL
  {.gdi, importc: "PolylineTo".}

proc PolyPolyline*(hDC: HDC, apt: ptr POINT,
  asz: ptr DWORD, csz: DWORD): BOOL
  {.gdi, importc: "PolyPolyline".}

proc Arc*(hDC: HDC, x1, y1, x2, y2, x3, y3, x4, y4: INT): BOOL
  {.gdi, importc: "Arc".}

proc ArcTo*(hDC: HDC, left, top, right, bottom,
  xr1, yr1, xr2, yr2: INT): BOOL
  {.gdi, importc: "ArcTo".}

proc AngleArc*(hDC: HDC, x, y: INT, r: DWORD,
  StartAngle, SweepAngle: FLOAT): BOOL
  {.gdi, importc: "AngleArc".}

proc SetArcDirection*(hDC: HDC, dir: INT): INT
  {.gdi, importc: "SetArcDirection".}

proc GetArcDirection*(hDC: HDC): INT
  {.gdi, importc: "GetArcDirection".}


# ============================================================
# Кисть (Brush)
# ============================================================

proc CreateSolidBrush*(color: COLORREF): HBRUSH
  {.gdi, importc: "CreateSolidBrush".}

proc CreateHatchBrush*(iHatch: INT, color: COLORREF): HBRUSH
  {.gdi, importc: "CreateHatchBrush".}

proc CreatePatternBrush*(hBm: HBITMAP): HBRUSH
  {.gdi, importc: "CreatePatternBrush".}

proc CreateBrushIndirect*(plbrush: ptr LOGBRUSH): HBRUSH
  {.gdi, importc: "CreateBrushIndirect".}

proc CreateDIBPatternBrushPt*(lpPackedDIB: pointer,
  iUsage: UINT): HBRUSH
  {.gdi, importc: "CreateDIBPatternBrushPt".}

proc CreateDIBPatternBrush*(hPackedDIB: HGLOBAL,
  iUsage: UINT): HBRUSH
  {.gdi, importc: "CreateDIBPatternBrush".}

proc GetBrushOrgEx*(hDC: HDC, lppt: ptr POINT): BOOL
  {.gdi, importc: "GetBrushOrgEx".}

proc SetBrushOrgEx*(hDC: HDC, x, y: INT, lppt: ptr POINT): BOOL
  {.gdi, importc: "SetBrushOrgEx".}


# ============================================================
# Рисование фигур
# ============================================================

proc Rectangle*(hDC: HDC, left, top, right, bottom: INT): BOOL
  {.gdi, importc: "Rectangle".}

proc RoundRect*(hDC: HDC, left, top, right, bottom,
  width, height: INT): BOOL
  {.gdi, importc: "RoundRect".}

proc Ellipse*(hDC: HDC, left, top, right, bottom: INT): BOOL
  {.gdi, importc: "Ellipse".}

proc Chord*(hDC: HDC, x1, y1, x2, y2, x3, y3, x4, y4: INT): BOOL
  {.gdi, importc: "Chord".}

proc Pie*(hDC: HDC, left, top, right, bottom,
  xr1, yr1, xr2, yr2: INT): BOOL
  {.gdi, importc: "Pie".}

proc Polygon*(hDC: HDC, apt: ptr POINT, cpt: INT): BOOL
  {.gdi, importc: "Polygon".}

proc PolyPolygon*(hDC: HDC, apt: ptr POINT,
  asz: ptr INT, csz: INT): BOOL
  {.gdi, importc: "PolyPolygon".}

proc PolyBezier*(hDC: HDC, apt: ptr POINT, cpt: DWORD): BOOL
  {.gdi, importc: "PolyBezier".}

proc PolyBezierTo*(hDC: HDC, apt: ptr POINT, cpt: DWORD): BOOL
  {.gdi, importc: "PolyBezierTo".}

proc PolyDraw*(hDC: HDC, apt: ptr POINT,
  aj: ptr BYTE, cpt: INT): BOOL
  {.gdi, importc: "PolyDraw".}

# Следующие процедуры — user32.dll (рисование в контексте окна)
proc FillRect*(hDC: HDC, lprc: ptr RECT, hbr: HBRUSH): INT
  {.winapi, importc: "FillRect".}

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

proc FillRgn*(hDC: HDC, hRgn: HRGN, hbr: HBRUSH): BOOL
  {.gdi, importc: "FillRgn".}

proc FrameRgn*(hDC: HDC, hRgn: HRGN, hbr: HBRUSH,
  w, h: INT): BOOL
  {.gdi, importc: "FrameRgn".}

proc InvertRgn*(hDC: HDC, hRgn: HRGN): BOOL
  {.gdi, importc: "InvertRgn".}

proc PaintRgn*(hDC: HDC, hRgn: HRGN): BOOL
  {.gdi, importc: "PaintRgn".}

proc PatBlt*(hDC: HDC, x, y, w, h: INT, rop: DWORD): BOOL
  {.gdi, importc: "PatBlt".}


# ============================================================
# Пиксели
# ============================================================

proc SetPixel*(hDC: HDC, x, y: INT, color: COLORREF): COLORREF
  {.gdi, importc: "SetPixel".}

proc GetPixel*(hDC: HDC, x, y: INT): COLORREF
  {.gdi, importc: "GetPixel".}

proc SetPixelV*(hDC: HDC, x, y: INT, color: COLORREF): BOOL
  {.gdi, importc: "SetPixelV".}


# ============================================================
# Текст
# ============================================================

proc TextOutW*(hDC: HDC, x, y: INT, lpString: LPCWSTR,
  c: INT): BOOL
  {.gdi, importc: "TextOutW".}

proc ExtTextOutW*(hDC: HDC, x, y: INT, options: UINT,
  lprect: ptr RECT, lpString: LPCWSTR, c: UINT,
  lpDx: ptr INT): BOOL
  {.gdi, importc: "ExtTextOutW".}

proc GetTextExtentPoint32W*(hDC: HDC, lpString: LPCWSTR,
  c: INT, psizl: ptr SIZE): BOOL
  {.gdi, importc: "GetTextExtentPoint32W".}

proc GetTextExtentExPointW*(hDC: HDC, lpszString: LPCWSTR,
  cchString, nMaxExtent: INT, lpnFit: ptr INT,
  lpnDx: ptr INT, lpSize: ptr SIZE): BOOL
  {.gdi, importc: "GetTextExtentExPointW".}

proc GetTextExtentPointW*(hDC: HDC, lpString: LPCWSTR,
  c: INT, lpsz: ptr SIZE): BOOL
  {.gdi, importc: "GetTextExtentPointW".}

proc GetTextFaceW*(hDC: HDC, c: INT, lpName: LPWSTR): INT
  {.gdi, importc: "GetTextFaceW".}

proc GetTextMetricsW*(hDC: HDC, lptm: ptr TEXTMETRICW): BOOL
  {.gdi, importc: "GetTextMetricsW".}

proc SetTextColor*(hDC: HDC, color: COLORREF): COLORREF
  {.gdi, importc: "SetTextColor".}

proc GetTextColor*(hDC: HDC): COLORREF
  {.gdi, importc: "GetTextColor".}

proc SetBkColor*(hDC: HDC, color: COLORREF): COLORREF
  {.gdi, importc: "SetBkColor".}

proc GetBkColor*(hDC: HDC): COLORREF
  {.gdi, importc: "GetBkColor".}

proc SetBkMode*(hDC: HDC, mode: INT): INT
  {.gdi, importc: "SetBkMode".}

proc GetBkMode*(hDC: HDC): INT
  {.gdi, importc: "GetBkMode".}

proc SetTextAlign*(hDC: HDC, align: UINT): UINT
  {.gdi, importc: "SetTextAlign".}

proc GetTextAlign*(hDC: HDC): UINT
  {.gdi, importc: "GetTextAlign".}

proc SetTextJustification*(hDC: HDC,
  nBreakExtra, nBreakCount: INT): BOOL
  {.gdi, importc: "SetTextJustification".}

proc SetTextCharacterExtra*(hDC: HDC, iCharExtra: INT): INT
  {.gdi, importc: "SetTextCharacterExtra".}

proc GetTextCharacterExtra*(hDC: HDC): INT
  {.gdi, importc: "GetTextCharacterExtra".}

proc GetCharWidth32W*(hDC: HDC, iFirst, iLast: UINT,
  lpBuffer: ptr INT): BOOL
  {.gdi, importc: "GetCharWidth32W".}

proc GetCharWidthW*(hDC: HDC, iFirstChar, iLastChar: UINT,
  lpBuffer: ptr INT): BOOL
  {.gdi, importc: "GetCharWidthW".}

proc GetCharWidthFloatW*(hDC: HDC, iFirstChar, iLastChar: UINT,
  lpBuffer: ptr FLOAT): BOOL
  {.gdi, importc: "GetCharWidthFloatW".}

proc GetCharABCWidthsW*(hDC: HDC, wFirst, wLast: UINT,
  lpABC: ptr ABC): BOOL
  {.gdi, importc: "GetCharABCWidthsW".}

proc GetCharABCWidthsFloatW*(hDC: HDC, iFirst, iLast: UINT,
  lpABC: ptr ABCFLOAT): BOOL
  {.gdi, importc: "GetCharABCWidthsFloatW".}

proc GetCharABCWidthsI*(hDC: HDC, giFirst, cgi: UINT,
  pgi: ptr WORD, pabc: ptr ABC): BOOL
  {.gdi, importc: "GetCharABCWidthsI".}

proc GetCharWidthI*(hDC: HDC, giFirst, cgi: UINT,
  pgi: ptr WORD, piWidths: ptr INT): BOOL
  {.gdi, importc: "GetCharWidthI".}

proc GetKerningPairsW*(hDC: HDC, nPairs: DWORD,
  lpKernPair: ptr KERNINGPAIR): DWORD
  {.gdi, importc: "GetKerningPairsW".}

proc GetGlyphOutlineW*(hDC: HDC, uChar: UINT, fuFormat: UINT,
  lpgm: ptr GLYPHMETRICS, cjBuffer: DWORD,
  pvBuffer: LPVOID, lpmat2: ptr MAT2PROPER): DWORD
  {.gdi, importc: "GetGlyphOutlineW".}

proc GetGlyphIndicesW*(hDC: HDC, lpstr: LPCWSTR, c: INT,
  pgi: ptr WORD, fl: DWORD): DWORD
  {.gdi, importc: "GetGlyphIndicesW".}

proc GetOutlineTextMetricsW*(hDC: HDC, cjCopy: UINT,
  potm: ptr OUTLINETEXTMETRICW): UINT
  {.gdi, importc: "GetOutlineTextMetricsW".}

proc DrawTextExW*(hDC: HDC, lpchText: LPWSTR, cchText: INT,
  lprc: ptr RECT, format: UINT,
  lpdtp: ptr DRAWTEXTPARAMS): INT
  {.winapi, importc: "DrawTextExW".}

proc GrayStringW*(hDC: HDC, hBrush: HBRUSH,
  lpOutputFunc: GRAYSTRINGPROC, lpData: LPARAM,
  nCount, X, Y, nWidth, nHeight: INT): BOOL
  {.winapi, importc: "GrayStringW".}

proc TabbedTextOutW*(hDC: HDC, x, y: INT,
  lpString: LPCWSTR, chCount: INT,
  nTabPositions: INT, lpnTabStopPositions: ptr INT,
  nTabOrigin: INT): LONG
  {.winapi, importc: "TabbedTextOutW".}

proc GetTabbedTextExtentW*(hDC: HDC, lpString: LPCWSTR,
  chCount: INT, nTabPositions: INT,
  lpnTabStopPositions: ptr INT): DWORD
  {.winapi, importc: "GetTabbedTextExtentW".}


# ============================================================
# Шрифты
# ============================================================

proc CreateFontW*(cHeight, cWidth, cEscapement, cOrientation,
  cWeight: INT, bItalic, bUnderline, bStrikeOut, iCharSet,
  iOutPrecision, iClipPrecision, iQuality,
  iPitchAndFamily: DWORD, pszFaceName: LPCWSTR): HFONT
  {.gdi, importc: "CreateFontW".}

proc CreateFontIndirectW*(lplf: ptr LOGFONTW): HFONT
  {.gdi, importc: "CreateFontIndirectW".}

proc CreateFontIndirectExW*(lpelfw: ptr ENUMLOGFONTEXW): HFONT
  {.gdi, importc: "CreateFontIndirectExW".}

proc AddFontResourceW*(lpFileName: LPCWSTR): INT
  {.gdi, importc: "AddFontResourceW".}

proc AddFontResourceExW*(name: LPCWSTR, fl: DWORD,
  pdv: PVOID): INT
  {.gdi, importc: "AddFontResourceExW".}

proc RemoveFontResourceW*(lpFileName: LPCWSTR): BOOL
  {.gdi, importc: "RemoveFontResourceW".}

proc RemoveFontResourceExW*(name: LPCWSTR, fl: DWORD,
  pdv: PVOID): BOOL
  {.gdi, importc: "RemoveFontResourceExW".}

proc AddFontMemResourceEx*(pFileView: PVOID, cjSize: DWORD,
  pvReserved: PVOID, pNumFonts: ptr DWORD): HANDLE
  {.gdi, importc: "AddFontMemResourceEx".}

proc RemoveFontMemResourceEx*(h: HANDLE): BOOL
  {.gdi, importc: "RemoveFontMemResourceEx".}

proc EnumFontFamiliesExW*(hDC: HDC, lpLogFont: ptr LOGFONTW,
  lpProc: FONTENUMPROCW, lParam: LPARAM, dwFlags: DWORD): INT
  {.gdi, importc: "EnumFontFamiliesExW".}

proc EnumFontFamiliesW*(hDC: HDC, lpLogFont: LPCWSTR,
  lpProc: FONTENUMPROCW, lParam: LPARAM): INT
  {.gdi, importc: "EnumFontFamiliesW".}

proc EnumFontsW*(hDC: HDC, lpLogFont: LPCWSTR,
  lpProc: FONTENUMPROCW, lParam: LPARAM): INT
  {.gdi, importc: "EnumFontsW".}

proc GetFontData*(hDC: HDC, dwTable, dwOffset: DWORD,
  pvBuffer: PVOID, cjBuffer: DWORD): DWORD
  {.gdi, importc: "GetFontData".}

proc GetFontUnicodeRanges*(hDC: HDC, lpgs: pointer): DWORD
  {.gdi, importc: "GetFontUnicodeRanges".}

proc GetFontLanguageInfo*(hDC: HDC): DWORD
  {.gdi, importc: "GetFontLanguageInfo".}

proc GetStringBitmapW*(hDC: HDC, pwsz: LPCWSTR, cwc: INT,
  cjBuf: UINT, lpSB: ptr BYTE): UINT
  {.gdi, importc: "GetStringBitmapW".}


# ============================================================
# Битовые карты (Bitmap)
# ============================================================

proc CreateBitmap*(nWidth, nHeight: INT, nPlanes,
  nBitCount: UINT, lpBits: pointer): HBITMAP
  {.gdi, importc: "CreateBitmap".}

proc CreateBitmapIndirect*(pbm: ptr BITMAP): HBITMAP
  {.gdi, importc: "CreateBitmapIndirect".}

proc CreateCompatibleBitmap*(hDC: HDC, cx, cy: INT): HBITMAP
  {.gdi, importc: "CreateCompatibleBitmap".}

proc CreateDIBitmap*(hDC: HDC, pbmih: ptr BITMAPINFOHEADER,
  flInit: DWORD, pjBits: pointer, pbmi: ptr BITMAPINFO,
  iUsage: UINT): HBITMAP
  {.gdi, importc: "CreateDIBitmap".}

proc CreateDIBSection*(hDC: HDC, pbmi: ptr BITMAPINFO,
  usage: UINT, ppvBits: ptr pointer, hSection: HANDLE,
  offset: DWORD): HBITMAP
  {.gdi, importc: "CreateDIBSection".}

proc CreateDiscardableBitmap*(hDC: HDC, cx, cy: INT): HBITMAP
  {.gdi, importc: "CreateDiscardableBitmap".}

proc BitBlt*(hDC: HDC, x, y, cx, cy: INT,
  hdcSrc: HDC, x1, y1: INT, rop: DWORD): BOOL
  {.gdi, importc: "BitBlt".}

proc StretchBlt*(hdcDest: HDC, xDest, yDest, wDest, hDest: INT,
  hdcSrc: HDC, xSrc, ySrc, wSrc, hSrc: INT, rop: DWORD): BOOL
  {.gdi, importc: "StretchBlt".}

proc MaskBlt*(hdcDest: HDC, xDest, yDest, width, height: INT,
  hdcSrc: HDC, xSrc, ySrc: INT, hbmMask: HBITMAP,
  xMask, yMask: INT, rop: DWORD): BOOL
  {.gdi, importc: "MaskBlt".}

proc PlgBlt*(hdcDest: HDC, lpPoint: ptr POINT, hdcSrc: HDC,
  xSrc, ySrc, width, height: INT, hbmMask: HBITMAP,
  xMask, yMask: INT): BOOL
  {.gdi, importc: "PlgBlt".}

proc SetStretchBltMode*(hDC: HDC, mode: INT): INT
  {.gdi, importc: "SetStretchBltMode".}

proc GetStretchBltMode*(hDC: HDC): INT
  {.gdi, importc: "GetStretchBltMode".}

proc SetDIBits*(hDC: HDC, hBm: HBITMAP, start, cLines: UINT,
  lpBits: pointer, lpBmi: ptr BITMAPINFO, ColorUse: UINT): INT
  {.gdi, importc: "SetDIBits".}

proc GetDIBits*(hDC: HDC, hBm: HBITMAP, start, cLines: UINT,
  lpvBits: pointer, lpBmi: ptr BITMAPINFO,
  ColorUse: UINT): INT
  {.gdi, importc: "GetDIBits".}

proc SetDIBitsToDevice*(hDC: HDC, xDest, yDest: INT,
  w, h: DWORD, xSrc, ySrc: INT, StartScan, cLines: UINT,
  lpvBits: pointer, lpBmi: ptr BITMAPINFO,
  ColorUse: UINT): INT
  {.gdi, importc: "SetDIBitsToDevice".}

proc StretchDIBits*(hDC: HDC, xDest, yDest, DestWidth,
  DestHeight, xSrc, ySrc, SrcWidth, SrcHeight: INT,
  lpBits: pointer, lpBmi: ptr BITMAPINFO,
  iUsage: UINT, rop: DWORD): INT
  {.gdi, importc: "StretchDIBits".}

proc GetBitmapBits*(hBitmap: HBITMAP, cb: LONG,
  lpvBits: LPVOID): LONG
  {.gdi, importc: "GetBitmapBits".}

proc SetBitmapBits*(hBitmap: HBITMAP, cb: DWORD,
  pvBits: pointer): LONG
  {.gdi, importc: "SetBitmapBits".}

proc GetBitmapDimensionEx*(hBitmap: HBITMAP,
  lpSize: ptr SIZE): BOOL
  {.gdi, importc: "GetBitmapDimensionEx".}

proc SetBitmapDimensionEx*(hBitmap: HBITMAP, w, h: INT,
  lpsz: ptr SIZE): BOOL
  {.gdi, importc: "SetBitmapDimensionEx".}

proc CopyImage*(h: HANDLE, `type`, cx, cy: UINT,
  flags: UINT): HANDLE
  {.winapi, importc: "CopyImage".}

# msimg32.dll
proc AlphaBlend*(hdcDest: HDC, xoriginDest, yoriginDest,
  wDest, hDest: INT, hdcSrc: HDC, xoriginSrc, yoriginSrc,
  wSrc, hSrc: INT, ftn: BLENDFUNCTION): BOOL
  {.msimg, importc: "AlphaBlend".}

proc TransparentBlt*(hdcDest: HDC, xoriginDest, yoriginDest,
  wDest, hDest: INT, hdcSrc: HDC, xoriginSrc, yoriginSrc,
  wSrc, hSrc: INT, crTransparent: UINT): BOOL
  {.msimg, importc: "TransparentBlt".}

proc GradientFill*(hDC: HDC, pVertex: ptr TRIVERTEX,
  nVertex: ULONG, pMesh: pointer,
  nMesh: ULONG, ulMode: ULONG): BOOL
  {.msimg, importc: "GradientFill".}


# ============================================================
# Регионы (Region)
# ============================================================

proc CreateRectRgn*(x1, y1, x2, y2: INT): HRGN
  {.gdi, importc: "CreateRectRgn".}

proc CreateRectRgnIndirect*(lprect: ptr RECT): HRGN
  {.gdi, importc: "CreateRectRgnIndirect".}

proc CreateRoundRectRgn*(x1, y1, x2, y2, w, h: INT): HRGN
  {.gdi, importc: "CreateRoundRectRgn".}

proc CreateEllipticRgn*(x1, y1, x2, y2: INT): HRGN
  {.gdi, importc: "CreateEllipticRgn".}

proc CreateEllipticRgnIndirect*(lprect: ptr RECT): HRGN
  {.gdi, importc: "CreateEllipticRgnIndirect".}

proc CreatePolygonRgn*(pptl: ptr POINT, cPoint: INT,
  iMode: INT): HRGN
  {.gdi, importc: "CreatePolygonRgn".}

proc CreatePolyPolygonRgn*(pptl: ptr POINT, pc: ptr INT,
  cPoly, iMode: INT): HRGN
  {.gdi, importc: "CreatePolyPolygonRgn".}

proc CombineRgn*(hrgnDst, hrgnSrc1, hrgnSrc2: HRGN,
  fnCombineMode: INT): INT
  {.gdi, importc: "CombineRgn".}

proc CopyRgn*(hrgnDst, hrgnSrc: HRGN): INT
  {.gdi, importc: "CopyRgn".}

proc EqualRgn*(hrgnSrc1, hrgnSrc2: HRGN): BOOL
  {.gdi, importc: "EqualRgn".}

proc OffsetRgn*(hRgn: HRGN, x, y: INT): INT
  {.gdi, importc: "OffsetRgn".}

proc GetRgnBox*(hRgn: HRGN, lprc: ptr RECT): INT
  {.gdi, importc: "GetRgnBox".}

proc SetRectRgn*(hRgn: HRGN, left, top, right, bottom: INT): BOOL
  {.gdi, importc: "SetRectRgn".}

proc PtInRegion*(hRgn: HRGN, x, y: INT): BOOL
  {.gdi, importc: "PtInRegion".}

proc RectInRegion*(hRgn: HRGN, lprc: ptr RECT): BOOL
  {.gdi, importc: "RectInRegion".}

proc GetRegionData*(hRgn: HRGN, nCount: DWORD,
  lpRgnData: ptr RGNDATA): DWORD
  {.gdi, importc: "GetRegionData".}

proc ExtCreateRegion*(lpXForm: ptr XFORM, nCount: DWORD,
  lpRgnData: ptr RGNDATA): HRGN
  {.gdi, importc: "ExtCreateRegion".}

proc SelectClipRgn*(hDC: HDC, hRgn: HRGN): INT
  {.gdi, importc: "SelectClipRgn".}

proc ExtSelectClipRgn*(hDC: HDC, hRgn: HRGN, mode: INT): INT
  {.gdi, importc: "ExtSelectClipRgn".}

proc GetClipRgn*(hDC: HDC, hRgn: HRGN): INT
  {.gdi, importc: "GetClipRgn".}

proc GetMetaRgn*(hDC: HDC, hRgn: HRGN): INT
  {.gdi, importc: "GetMetaRgn".}

proc SetMetaRgn*(hDC: HDC): INT
  {.gdi, importc: "SetMetaRgn".}

proc IntersectClipRect*(hDC: HDC, left, top, right,
  bottom: INT): INT
  {.gdi, importc: "IntersectClipRect".}

proc ExcludeClipRect*(hDC: HDC, left, top, right,
  bottom: INT): INT
  {.gdi, importc: "ExcludeClipRect".}

proc OffsetClipRgn*(hDC: HDC, x, y: INT): INT
  {.gdi, importc: "OffsetClipRgn".}

proc PtVisible*(hDC: HDC, x, y: INT): BOOL
  {.gdi, importc: "PtVisible".}

proc RectVisible*(hDC: HDC, lprect: ptr RECT): BOOL
  {.gdi, importc: "RectVisible".}

proc GetClipBox*(hDC: HDC, lprc: ptr RECT): INT
  {.gdi, importc: "GetClipBox".}


# ============================================================
# Координаты и трансформации
# ============================================================

proc SetMapMode*(hDC: HDC, iMode: INT): INT
  {.gdi, importc: "SetMapMode".}

proc GetMapMode*(hDC: HDC): INT
  {.gdi, importc: "GetMapMode".}

proc SetViewportOrgEx*(hDC: HDC, x, y: INT,
  lppt: ptr POINT): BOOL
  {.gdi, importc: "SetViewportOrgEx".}

proc GetViewportOrgEx*(hDC: HDC, lppoint: ptr POINT): BOOL
  {.gdi, importc: "GetViewportOrgEx".}

proc SetViewportExtEx*(hDC: HDC, x, y: INT,
  lpsz: ptr SIZE): BOOL
  {.gdi, importc: "SetViewportExtEx".}

proc GetViewportExtEx*(hDC: HDC, lpsize: ptr SIZE): BOOL
  {.gdi, importc: "GetViewportExtEx".}

proc SetWindowOrgEx*(hDC: HDC, x, y: INT,
  lppt: ptr POINT): BOOL
  {.gdi, importc: "SetWindowOrgEx".}

proc GetWindowOrgEx*(hDC: HDC, lppoint: ptr POINT): BOOL
  {.gdi, importc: "GetWindowOrgEx".}

proc SetWindowExtEx*(hDC: HDC, x, y: INT,
  lpsz: ptr SIZE): BOOL
  {.gdi, importc: "SetWindowExtEx".}

proc GetWindowExtEx*(hDC: HDC, lpsize: ptr SIZE): BOOL
  {.gdi, importc: "GetWindowExtEx".}

proc ScaleViewportExtEx*(hDC: HDC, xn, xd, yn, yd: INT,
  lpsz: ptr SIZE): BOOL
  {.gdi, importc: "ScaleViewportExtEx".}

proc ScaleWindowExtEx*(hDC: HDC, xn, xd, yn, yd: INT,
  lpsz: ptr SIZE): BOOL
  {.gdi, importc: "ScaleWindowExtEx".}

proc OffsetViewportOrgEx*(hDC: HDC, x, y: INT,
  lppt: ptr POINT): BOOL
  {.gdi, importc: "OffsetViewportOrgEx".}

proc OffsetWindowOrgEx*(hDC: HDC, x, y: INT,
  lppt: ptr POINT): BOOL
  {.gdi, importc: "OffsetWindowOrgEx".}

proc DPtoLP*(hDC: HDC, lppt: ptr POINT, c: INT): BOOL
  {.gdi, importc: "DPtoLP".}

proc LPtoDP*(hDC: HDC, lppt: ptr POINT, c: INT): BOOL
  {.gdi, importc: "LPtoDP".}

proc SetWorldTransform*(hDC: HDC, lpXform: ptr XFORM): BOOL
  {.gdi, importc: "SetWorldTransform".}

proc GetWorldTransform*(hDC: HDC, lpXform: ptr XFORM): BOOL
  {.gdi, importc: "GetWorldTransform".}

proc ModifyWorldTransform*(hDC: HDC, lpXform: ptr XFORM,
  mode: DWORD): BOOL
  {.gdi, importc: "ModifyWorldTransform".}

proc CombineTransform*(lpxformResult, lpxform1,
  lpxform2: ptr XFORM): BOOL
  {.gdi, importc: "CombineTransform".}

proc SetGraphicsMode*(hDC: HDC, iMode: INT): INT
  {.gdi, importc: "SetGraphicsMode".}

proc GetGraphicsMode*(hDC: HDC): INT
  {.gdi, importc: "GetGraphicsMode".}


# ============================================================
# Палитра
# ============================================================

proc CreatePalette*(plpal: ptr LOGPALETTE): HPALETTE
  {.gdi, importc: "CreatePalette".}

proc SelectPalette*(hDC: HDC, hPal: HPALETTE,
  bForceBkgd: BOOL): HPALETTE
  {.gdi, importc: "SelectPalette".}

proc RealizePalette*(hDC: HDC): UINT
  {.gdi, importc: "RealizePalette".}

proc UpdateColors*(hDC: HDC): BOOL
  {.gdi, importc: "UpdateColors".}

proc GetPaletteEntries*(hpal: HPALETTE, iStart, cEntries: UINT,
  pPalEntries: ptr PALETTEENTRY): UINT
  {.gdi, importc: "GetPaletteEntries".}

proc SetPaletteEntries*(hpal: HPALETTE, iStart, cEntries: UINT,
  pPalEntries: ptr PALETTEENTRY): UINT
  {.gdi, importc: "SetPaletteEntries".}

proc AnimatePalette*(hPal: HPALETTE, iStartIndex,
  cEntries: UINT, ppe: ptr PALETTEENTRY)
  {.gdi, importc: "AnimatePalette".}

proc ResizePalette*(hpal: HPALETTE, n: UINT): BOOL
  {.gdi, importc: "ResizePalette".}

proc GetNearestColor*(hDC: HDC, color: COLORREF): COLORREF
  {.gdi, importc: "GetNearestColor".}

proc GetNearestPaletteIndex*(hpal: HPALETTE,
  color: COLORREF): UINT
  {.gdi, importc: "GetNearestPaletteIndex".}

proc GetSystemPaletteEntries*(hDC: HDC, iStart, cEntries: UINT,
  pPalEntries: ptr PALETTEENTRY): UINT
  {.gdi, importc: "GetSystemPaletteEntries".}

proc GetSystemPaletteUse*(hDC: HDC): UINT
  {.gdi, importc: "GetSystemPaletteUse".}

proc SetSystemPaletteUse*(hDC: HDC, use: UINT): UINT
  {.gdi, importc: "SetSystemPaletteUse".}


# ============================================================
# Печать / документы
# ============================================================

proc StartDocW*(hDC: HDC, lpdi: ptr DOCINFOW): INT
  {.gdi, importc: "StartDocW".}

proc EndDoc*(hDC: HDC): INT
  {.gdi, importc: "EndDoc".}

proc StartPage*(hDC: HDC): INT
  {.gdi, importc: "StartPage".}

proc EndPage*(hDC: HDC): INT
  {.gdi, importc: "EndPage".}

proc AbortDoc*(hDC: HDC): INT
  {.gdi, importc: "AbortDoc".}

proc SetAbortProc*(hDC: HDC, lpProc: ABORTPROC): INT
  {.gdi, importc: "SetAbortProc".}


# ============================================================
# Расширенные метафайлы (EMF)
# ============================================================

proc GetEnhMetaFileW*(lpName: LPCWSTR): HENHMETAFILE
  {.gdi, importc: "GetEnhMetaFileW".}

proc DeleteEnhMetaFile*(hmf: HENHMETAFILE): BOOL
  {.gdi, importc: "DeleteEnhMetaFile".}

proc CopyEnhMetaFileW*(hEnh: HENHMETAFILE,
  lpFileName: LPCWSTR): HENHMETAFILE
  {.gdi, importc: "CopyEnhMetaFileW".}

proc CreateEnhMetaFileW*(hdcRef: HDC, lpFilename: LPCWSTR,
  lpRect: ptr RECT, lpDescription: LPCWSTR): HDC
  {.gdi, importc: "CreateEnhMetaFileW".}

proc CloseEnhMetaFile*(hDC: HDC): HENHMETAFILE
  {.gdi, importc: "CloseEnhMetaFile".}

proc PlayEnhMetaFile*(hDC: HDC, hmf: HENHMETAFILE,
  lprect: ptr RECT): BOOL
  {.gdi, importc: "PlayEnhMetaFile".}

proc GetEnhMetaFileHeader*(hmf: HENHMETAFILE, nSize: UINT,
  lpEnhMetaHeader: ptr ENHMETAHEADER): UINT
  {.gdi, importc: "GetEnhMetaFileHeader".}

proc GetEnhMetaFileBits*(hEMF: HENHMETAFILE, nSize: UINT,
  lpData: LPBYTE): UINT
  {.gdi, importc: "GetEnhMetaFileBits".}

proc SetEnhMetaFileBits*(nSize: UINT,
  pb: ptr BYTE): HENHMETAFILE
  {.gdi, importc: "SetEnhMetaFileBits".}

proc GetEnhMetaFileDescriptionW*(hemf: HENHMETAFILE,
  cchBuffer: UINT, lpDescription: LPWSTR): UINT
  {.gdi, importc: "GetEnhMetaFileDescriptionW".}

proc GetEnhMetaFilePaletteEntries*(hemf: HENHMETAFILE,
  nNumEntries: UINT, lpPaletteEntries: ptr PALETTEENTRY): UINT
  {.gdi, importc: "GetEnhMetaFilePaletteEntries".}

proc GdiComment*(hDC: HDC, nSize: UINT,
  lpData: ptr BYTE): BOOL
  {.gdi, importc: "GdiComment".}

# Устаревший WMF (Windows MetaFile) — для обратной совместимости
proc GetMetaFileW*(lpName: LPCWSTR): HMETAFILE
  {.gdi, importc: "GetMetaFileW".}

proc DeleteMetaFile*(hmf: HMETAFILE): BOOL
  {.gdi, importc: "DeleteMetaFile".}

proc CopyMetaFileW*(hMF: HMETAFILE,
  lpFileName: LPCWSTR): HMETAFILE
  {.gdi, importc: "CopyMetaFileW".}

proc CreateMetaFileW*(pszFile: LPCWSTR): HDC
  {.gdi, importc: "CreateMetaFileW".}

proc CloseMetaFile*(hDC: HDC): HMETAFILE
  {.gdi, importc: "CloseMetaFile".}

proc PlayMetaFile*(hDC: HDC, hmf: HMETAFILE): BOOL
  {.gdi, importc: "PlayMetaFile".}

proc GetMetaFileBitsEx*(hmf: HMETAFILE, cbBuffer: UINT,
  lpData: LPVOID): UINT
  {.gdi, importc: "GetMetaFileBitsEx".}

proc SetMetaFileBitsEx*(nSize: UINT,
  lpData: ptr BYTE): HMETAFILE
  {.gdi, importc: "SetMetaFileBitsEx".}

proc SetWinMetaFileBits*(nSize: UINT, lpMeta16Data: ptr BYTE,
  hdcRef: HDC, lpMFP: pointer): HENHMETAFILE
  {.gdi, importc: "SetWinMetaFileBits".}

proc GetWinMetaFileBits*(hemf: HENHMETAFILE, cbData16: UINT,
  pData16: LPBYTE, iMapMode: INT, hdcRef: HDC): UINT
  {.gdi, importc: "GetWinMetaFileBits".}


# ============================================================
# Путь (Path)
# ============================================================

proc BeginPath*(hDC: HDC): BOOL
  {.gdi, importc: "BeginPath".}

proc EndPath*(hDC: HDC): BOOL
  {.gdi, importc: "EndPath".}

proc AbortPath*(hDC: HDC): BOOL
  {.gdi, importc: "AbortPath".}

proc CloseFigure*(hDC: HDC): BOOL
  {.gdi, importc: "CloseFigure".}

proc FillPath*(hDC: HDC): BOOL
  {.gdi, importc: "FillPath".}

proc StrokePath*(hDC: HDC): BOOL
  {.gdi, importc: "StrokePath".}

proc StrokeAndFillPath*(hDC: HDC): BOOL
  {.gdi, importc: "StrokeAndFillPath".}

proc SelectClipPath*(hDC: HDC, mode: INT): BOOL
  {.gdi, importc: "SelectClipPath".}

proc PathToRegion*(hDC: HDC): HRGN
  {.gdi, importc: "PathToRegion".}

proc FlattenPath*(hDC: HDC): BOOL
  {.gdi, importc: "FlattenPath".}

proc WidenPath*(hDC: HDC): BOOL
  {.gdi, importc: "WidenPath".}

proc GetPath*(hDC: HDC, apt: ptr POINT, aj: ptr BYTE,
  cpt: INT): INT
  {.gdi, importc: "GetPath".}


# ============================================================
# Прочее GDI
# ============================================================

proc SetPolyFillMode*(hDC: HDC, mode: INT): INT
  {.gdi, importc: "SetPolyFillMode".}

proc GetPolyFillMode*(hDC: HDC): INT
  {.gdi, importc: "GetPolyFillMode".}

proc SetROP2*(hDC: HDC, rop2: INT): INT
  {.gdi, importc: "SetROP2".}

proc GetROP2*(hDC: HDC): INT
  {.gdi, importc: "GetROP2".}

proc SetMiterLimit*(hDC: HDC, limit: FLOAT,
  old: ptr FLOAT): BOOL
  {.gdi, importc: "SetMiterLimit".}

proc GetMiterLimit*(hDC: HDC, plimit: ptr FLOAT): BOOL
  {.gdi, importc: "GetMiterLimit".}

proc GdiFlush*(): BOOL
  {.gdi, importc: "GdiFlush".}

proc GdiGetBatchLimit*(): DWORD
  {.gdi, importc: "GdiGetBatchLimit".}

proc GdiSetBatchLimit*(dw: DWORD): DWORD
  {.gdi, importc: "GdiSetBatchLimit".}

proc SetColorAdjustment*(hDC: HDC,
  lpca: ptr COLORADJUSTMENT): BOOL
  {.gdi, importc: "SetColorAdjustment".}

proc GetColorAdjustment*(hDC: HDC,
  lpca: ptr COLORADJUSTMENT): BOOL
  {.gdi, importc: "GetColorAdjustment".}

proc CreateColorSpaceW*(lplcs: pointer): HANDLE
  {.gdi, importc: "CreateColorSpaceW".}

proc SetColorSpace*(hDC: HDC, hcs: HANDLE): HANDLE
  {.gdi, importc: "SetColorSpace".}

proc GetColorSpace*(hDC: HDC): HANDLE
  {.gdi, importc: "GetColorSpace".}

proc DeleteColorSpace*(hcs: HANDLE): BOOL
  {.gdi, importc: "DeleteColorSpace".}

proc GetICMProfileW*(hDC: HDC, pBufSize: ptr DWORD,
  pszFilename: LPWSTR): BOOL
  {.gdi, importc: "GetICMProfileW".}

proc SetICMProfileW*(hDC: HDC, lpFileName: LPWSTR): BOOL
  {.gdi, importc: "SetICMProfileW".}

proc SetICMMode*(hDC: HDC, mode: INT): INT
  {.gdi, importc: "SetICMMode".}

proc CheckColorsInGamut*(hDC: HDC, lpRGBTriple: pointer,
  dlpBuffer: pointer, nCount: DWORD): BOOL
  {.gdi, importc: "CheckColorsInGamut".}

proc ColorMatchToTarget*(hDC: HDC, hdcTarget: HDC,
  action: DWORD): BOOL
  {.gdi, importc: "ColorMatchToTarget".}

proc GetDeviceGammaRamp*(hDC: HDC, lpRamp: pointer): BOOL
  {.gdi, importc: "GetDeviceGammaRamp".}

proc SetDeviceGammaRamp*(hDC: HDC, lpRamp: pointer): BOOL
  {.gdi, importc: "SetDeviceGammaRamp".}


# ============================================================
# OpenGL — PixelFormat, контекст рендеринга (opengl32 + gdi32)
# ============================================================

proc ChoosePixelFormat*(hDC: HDC,
  ppfd: ptr PIXELFORMATDESCRIPTOR): INT
  {.gdi, importc: "ChoosePixelFormat".}

proc DescribePixelFormat*(hDC: HDC, iPixelFormat: INT,
  nBytes: UINT, ppfd: ptr PIXELFORMATDESCRIPTOR): INT
  {.gdi, importc: "DescribePixelFormat".}

proc GetPixelFormat*(hDC: HDC): INT
  {.gdi, importc: "GetPixelFormat".}

proc SetPixelFormat*(hDC: HDC, format: INT,
  ppfd: ptr PIXELFORMATDESCRIPTOR): BOOL
  {.gdi, importc: "SetPixelFormat".}

proc SwapBuffers*(hDC: HDC): BOOL
  {.gdi, importc: "SwapBuffers".}

# opengl32.dll — базовые функции контекста OpenGL
proc wglCreateContext*(hDC: HDC): HGLRC
  {.ogl, importc: "wglCreateContext".}

proc wglDeleteContext*(hglrc: HGLRC): BOOL
  {.ogl, importc: "wglDeleteContext".}

proc wglMakeCurrent*(hDC: HDC, hglrc: HGLRC): BOOL
  {.ogl, importc: "wglMakeCurrent".}

proc wglGetCurrentContext*(): HGLRC
  {.ogl, importc: "wglGetCurrentContext".}

proc wglGetCurrentDC*(): HDC
  {.ogl, importc: "wglGetCurrentDC".}

proc wglGetProcAddress*(lpszProc: cstring): pointer
  {.ogl, importc: "wglGetProcAddress".}

proc wglCopyContext*(hglrcSrc, hglrcDst: HGLRC,
  mask: UINT): BOOL
  {.ogl, importc: "wglCopyContext".}

proc wglShareLists*(hglrc1, hglrc2: HGLRC): BOOL
  {.ogl, importc: "wglShareLists".}

proc wglUseFontBitmapsW*(hDC: HDC, first, count,
  listBase: DWORD): BOOL
  {.ogl, importc: "wglUseFontBitmapsW".}

proc wglUseFontOutlinesW*(hDC: HDC, first, count,
  listBase: DWORD, deviation, extrusion: FLOAT,
  format: INT, lpgmf: pointer): BOOL
  {.ogl, importc: "wglUseFontOutlinesW".}
