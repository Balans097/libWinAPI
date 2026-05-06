# =============================================================================
#  libWinDwm.nim
#  Полная обёртка Desktop Window Manager (DWM) API
#  dwmapi.dll  —  Windows 10 / Windows 11
#
#  Зависимости: winTypes.nim  (подключается через главный модуль libWin.nim)
#  Компилятор : Nim 2.x,  target: i386-windows / amd64-windows
#
#  Документация MSDN:
#    https://learn.microsoft.com/en-us/windows/win32/api/_dwm/
# =============================================================================

{.pragma: dwmApi, stdcall, dynlib: "dwmapi.dll".}

import winTypes   # HWND, HRESULT, BOOL, COLORREF, RECT, MARGINS, …


# =============================================================================
#  1. DwmIsCompositionEnabled
#     Проверяет, включена ли композиция DWM (Desktop Composition).
#     Начиная с Windows 8 всегда включена; на Windows 7 может быть отключена.
# =============================================================================
proc DwmIsCompositionEnabled*(
  pfEnabled: ptr BOOL
): HRESULT {.dwmApi, importc: "DwmIsCompositionEnabled".}


# =============================================================================
#  2. DwmEnableComposition  (устарело начиная с Windows 8, оставлено для совместимости)
#     uCompositionAction: DWM_EC_DISABLECOMPOSITION | DWM_EC_ENABLECOMPOSITION
# =============================================================================
proc DwmEnableComposition*(
  uCompositionAction: UINT
): HRESULT {.dwmApi, importc: "DwmEnableComposition".}


# =============================================================================
#  3. DwmExtendFrameIntoClientArea
#     Расширяет рамку окна (стеклянный эффект Aero) в клиентскую область.
#     pMarInset: отрицательные значения — полное покрытие окна стеклом.
# =============================================================================
proc DwmExtendFrameIntoClientArea*(
  hWnd    : HWND,
  pMarInset: ptr MARGINS
): HRESULT {.dwmApi, importc: "DwmExtendFrameIntoClientArea".}


# =============================================================================
#  4. DwmEnableBlurBehindWindow
#     Включает / настраивает эффект «Blur Behind» для окна.
# =============================================================================
proc DwmEnableBlurBehindWindow*(
  hWnd   : HWND,
  pBlurBehind: ptr DWM_BLURBEHIND
): HRESULT {.dwmApi, importc: "DwmEnableBlurBehindWindow".}


# =============================================================================
#  5. DwmGetWindowAttribute  /  DwmSetWindowAttribute
#     Чтение и запись атрибутов окна DWM.
#     dwAttribute : DWMWINDOWATTRIBUTE
# =============================================================================
proc DwmGetWindowAttribute*(
  hwnd       : HWND,
  dwAttribute: DWORD,
  pvAttribute: pointer,
  cbAttribute: DWORD
): HRESULT {.dwmApi, importc: "DwmGetWindowAttribute".}

proc DwmSetWindowAttribute*(
  hwnd       : HWND,
  dwAttribute: DWORD,
  pvAttribute: pointer,
  cbAttribute: DWORD
): HRESULT {.dwmApi, importc: "DwmSetWindowAttribute".}


# =============================================================================
#  6. DwmGetColorizationColor
#     Возвращает текущий цвет акцента DWM (ARGB) и флаг непрозрачности.
# =============================================================================
proc DwmGetColorizationColor*(
  pcrColorization: ptr DWORD,
  pfOpaqueBlend  : ptr BOOL
): HRESULT {.dwmApi, importc: "DwmGetColorizationColor".}


# =============================================================================
#  7. DwmSetIconicThumbnail
#     Устанавливает растровое изображение, используемое в качестве
#     миниатюры окна на панели задач.
# =============================================================================
proc DwmSetIconicThumbnail*(
  hwnd      : HWND,
  hbmp      : HBITMAP,
  dwSITFlags: DWORD
): HRESULT {.dwmApi, importc: "DwmSetIconicThumbnail".}


# =============================================================================
#  8. DwmSetIconicLivePreviewBitmap
#     Устанавливает растровое изображение для Live Preview окна.
# =============================================================================
proc DwmSetIconicLivePreviewBitmap*(
  hwnd      : HWND,
  hbmp      : HBITMAP,
  pptClient : ptr POINT,
  dwSITFlags: DWORD
): HRESULT {.dwmApi, importc: "DwmSetIconicLivePreviewBitmap".}


# =============================================================================
#  9. DwmInvalidateIconicBitmaps
#     Сигнализирует DWM об устаревании миниатюры / Live Preview.
# =============================================================================
proc DwmInvalidateIconicBitmaps*(
  hwnd: HWND
): HRESULT {.dwmApi, importc: "DwmInvalidateIconicBitmaps".}


# =============================================================================
# 10. DwmFlush
#     Ожидает завершения текущего кадра DWM-композиции.
# =============================================================================
proc DwmFlush*(): HRESULT {.dwmApi, importc: "DwmFlush".}


# =============================================================================
# 11. DwmGetCompositionTimingInfo
#     Возвращает информацию о тайминге DWM-кадра.
# =============================================================================
proc DwmGetCompositionTimingInfo*(
  hwnd   : HWND,
  pTimingInfo: ptr DWM_TIMING_INFO
): HRESULT {.dwmApi, importc: "DwmGetCompositionTimingInfo".}


# =============================================================================
# 12. DwmQueryThumbnailSourceSize
#     Возвращает размер исходного окна миниатюры DWM.
# =============================================================================
proc DwmQueryThumbnailSourceSize*(
  hThumbnail: HTHUMBNAIL,
  pSize     : ptr SIZE
): HRESULT {.dwmApi, importc: "DwmQueryThumbnailSourceSize".}


# =============================================================================
# 13. DwmRegisterThumbnail  /  DwmUnregisterThumbnail
#     Регистрация / отмена регистрации миниатюры DWM между двумя окнами.
# =============================================================================
proc DwmRegisterThumbnail*(
  hwndDestination: HWND,
  hwndSource     : HWND,
  phThumbnailId  : ptr HTHUMBNAIL
): HRESULT {.dwmApi, importc: "DwmRegisterThumbnail".}

proc DwmUnregisterThumbnail*(
  hThumbnailId: HTHUMBNAIL
): HRESULT {.dwmApi, importc: "DwmUnregisterThumbnail".}


# =============================================================================
# 14. DwmUpdateThumbnailProperties
#     Обновляет свойства (размер, позиция, непрозрачность и др.) миниатюры.
# =============================================================================
proc DwmUpdateThumbnailProperties*(
  hThumbnailId: HTHUMBNAIL,
  ptnProperties: ptr DWM_THUMBNAIL_PROPERTIES
): HRESULT {.dwmApi, importc: "DwmUpdateThumbnailProperties".}


# =============================================================================
# 15. DwmAttachMilContent  /  DwmDetachMilContent
#     (Внутренние / недокументированные, но экспортируются dll)
#     Используются средами DirectComposition / WPF.
# =============================================================================
proc DwmAttachMilContent*(
  hwnd: HWND
): HRESULT {.dwmApi, importc: "DwmAttachMilContent".}

proc DwmDetachMilContent*(
  hwnd: HWND
): HRESULT {.dwmApi, importc: "DwmDetachMilContent".}


# =============================================================================
# 16. DwmGetGraphicsStreamClient  (устарело, Windows Vista/7)
# =============================================================================
proc DwmGetGraphicsStreamClient*(
  uStreamId: UINT,
  pClientUuid: ptr GUID
): HRESULT {.dwmApi, importc: "DwmGetGraphicsStreamClient".}


# =============================================================================
# 17. DwmGetGraphicsStreamTransformHint  (устарело, Windows Vista/7)
# =============================================================================
proc DwmGetGraphicsStreamTransformHint*(
  uStreamId: UINT,
  pTransform: ptr MilMatrix3x2D
): HRESULT {.dwmApi, importc: "DwmGetGraphicsStreamTransformHint".}


# =============================================================================
# 18. DwmRenderGesture  (Windows 8+)
#     Инициирует жестовое взаимодействие, используемое оболочкой Windows.
# =============================================================================
proc DwmRenderGesture*(
  gt       : GESTURE_TYPE,
  cContacts: UINT,
  pdwPointerID: ptr DWORD,
  pPoints  : ptr POINT
): HRESULT {.dwmApi, importc: "DwmRenderGesture".}


# =============================================================================
# 19. DwmTetherContact  (Windows 8+)
#     Фиксирует контакт касания к точке окна.
# =============================================================================
proc DwmTetherContact*(
  dwPointerID: DWORD,
  fEnable    : BOOL,
  ptTether   : POINT
): HRESULT {.dwmApi, importc: "DwmTetherContact".}


# =============================================================================
# 20. DwmShowContact  (Windows 8+)
#     Управляет визуальной обратной связью для контакта касания.
# =============================================================================
proc DwmShowContact*(
  dwPointerID: DWORD,
  eShowContact: DWM_SHOWCONTACT
): HRESULT {.dwmApi, importc: "DwmShowContact".}


# =============================================================================
# 21. DwmTransitionOwnedWindow  (Windows 8+)
#     Инициирует анимацию перехода для «владеющего» окна.
# =============================================================================
proc DwmTransitionOwnedWindow*(
  hwnd      : HWND,
  target    : DWMTRANSITION_OWNEDWINDOW_TARGET
): HRESULT {.dwmApi, importc: "DwmTransitionOwnedWindow".}


# =============================================================================
# 22. DwmGetAdapterLuid  (Windows 10 1803+)
#     Возвращает LUID графического адаптера, используемого DWM.
# =============================================================================
proc DwmGetAdapterLuid*(
  pAdapterLuid: ptr LUID
): HRESULT {.dwmApi, importc: "DwmGetAdapterLuid".}


# =============================================================================
# 23. DwmSetPresentParameters  (устарело с Windows 8)
#     Устанавливает параметры представления кадра DWM.
# =============================================================================
proc DwmSetPresentParameters*(
  hwnd             : HWND,
  pPresentParams   : ptr DWM_PRESENT_PARAMETERS
): HRESULT {.dwmApi, importc: "DwmSetPresentParameters".}


# =============================================================================
# 24. DwmEnableMMCSS
#     Включает/отключает MMCSS (Multimedia Class Scheduler) для потоков DWM.
# =============================================================================
proc DwmEnableMMCSS*(
  fEnableMMCSS: BOOL
): HRESULT {.dwmApi, importc: "DwmEnableMMCSS".}


# =============================================================================
# 25. DwmDefWindowProc
#     Обработчик сообщений по умолчанию для окон с нестандартными рамками DWM.
#     Должен вызываться ДО DefWindowProc при обработке WM_NCHITTEST,
#     WM_NCCALCSIZE, WM_ACTIVATE и связанных сообщений.
# =============================================================================
proc DwmDefWindowProc*(
  hWnd  : HWND,
  msg   : UINT,
  wParam: WPARAM,
  lParam: LPARAM,
  plResult: ptr LRESULT
): BOOL {.dwmApi, importc: "DwmDefWindowProc".}


# =============================================================================
#
#  ВЫСОКОУРОВНЕВЫЕ ВСПОМОГАТЕЛЬНЫЕ ФУНКЦИИ (Nim-обёртки)
#
# =============================================================================

# -----------------------------------------------------------------------------
#  dwmIsEnabled — проверка состояния DWM-композиции
# -----------------------------------------------------------------------------
proc dwmIsEnabled*(): bool =
  var enabled: BOOL = 0
  discard DwmIsCompositionEnabled(addr enabled)
  result = enabled != 0


# -----------------------------------------------------------------------------
#  dwmExtendFrame — расширить стеклянную рамку в клиентскую область
#  Параметры: отступы в пикселях (left, right, top, bottom).
#  Передача -1 во все параметры даёт «полное стекло».
# -----------------------------------------------------------------------------
proc dwmExtendFrame*(hwnd: HWND; left, right, top, bottom: int32) =
  var m = MARGINS(
    cxLeftWidth   : left,
    cxRightWidth  : right,
    cyTopHeight   : top,
    cyBottomHeight: bottom
  )
  discard DwmExtendFrameIntoClientArea(hwnd, addr m)


# -----------------------------------------------------------------------------
#  dwmFullGlass — покрыть всё окно стеклом (full sheet of glass)
# -----------------------------------------------------------------------------
proc dwmFullGlass*(hwnd: HWND) =
  dwmExtendFrame(hwnd, -1, -1, -1, -1)


# -----------------------------------------------------------------------------
#  dwmEnableBlur — включить/выключить Aero Blur Behind для окна.
#  hRgn = 0 означает размытие всей клиентской области.
# -----------------------------------------------------------------------------
proc dwmEnableBlur*(hwnd: HWND; enable: bool; hRgn: HRGN = nil) =
  var bb = DWM_BLURBEHIND(
    dwFlags               : DWM_BB_ENABLE or (if hRgn != nil: DWM_BB_BLURREGION else: 0),
    fEnable               : if enable: 1 else: 0,
    hRgnBlur              : hRgn,
    fTransitionOnMaximized: 0
  )
  discard DwmEnableBlurBehindWindow(hwnd, addr bb)


# -----------------------------------------------------------------------------
#  dwmGetAccentColor — получить текущий цвет акцента Windows (COLORREF)
# -----------------------------------------------------------------------------
proc dwmGetAccentColor*(opaque: ptr bool = nil): COLORREF =
  var color: DWORD = 0
  var opaqueBlend: BOOL = 0
  discard DwmGetColorizationColor(addr color, addr opaqueBlend)
  if opaque != nil: opaque[] = opaqueBlend != 0
  # DWM возвращает ARGB — конвертируем в COLORREF (0x00BBGGRR)
  let r = (color shr 16) and 0xFF'u32
  let g = (color shr  8) and 0xFF'u32
  let b =  color         and 0xFF'u32
  result = COLORREF(b shl 16 or g shl 8 or r)


# -----------------------------------------------------------------------------
#  dwmSetWindowCornerPreference — скруглённые/острые углы окна (Windows 11)
#  value: DWM_WINDOW_CORNER_PREFERENCE
# -----------------------------------------------------------------------------
proc dwmSetWindowCornerPreference*(hwnd: HWND; value: DWM_WINDOW_CORNER_PREFERENCE) =
  var v = DWORD(value)
  discard DwmSetWindowAttribute(hwnd, DWMWA_WINDOW_CORNER_PREFERENCE,
                                 addr v, sizeof(v).DWORD)


# -----------------------------------------------------------------------------
#  dwmSetCaptionColor — цвет заголовка окна (Windows 11, сборка 22000+)
# -----------------------------------------------------------------------------
proc dwmSetCaptionColor*(hwnd: HWND; color: COLORREF) =
  var c = DWORD(color)
  discard DwmSetWindowAttribute(hwnd, DWMWA_CAPTION_COLOR,
                                 addr c, sizeof(c).DWORD)


# -----------------------------------------------------------------------------
#  dwmSetBorderColor — цвет рамки окна (Windows 11)
# -----------------------------------------------------------------------------
proc dwmSetBorderColor*(hwnd: HWND; color: COLORREF) =
  var c = DWORD(color)
  discard DwmSetWindowAttribute(hwnd, DWMWA_BORDER_COLOR,
                                 addr c, sizeof(c).DWORD)


# -----------------------------------------------------------------------------
#  dwmSetTextColor — цвет текста заголовка (Windows 11)
# -----------------------------------------------------------------------------
proc dwmSetTextColor*(hwnd: HWND; color: COLORREF) =
  var c = DWORD(color)
  discard DwmSetWindowAttribute(hwnd, DWMWA_TEXT_COLOR,
                                 addr c, sizeof(c).DWORD)


# -----------------------------------------------------------------------------
#  dwmUseImmersiveDarkMode — тёмный режим заголовка (Windows 10 19041+ / Win11)
# -----------------------------------------------------------------------------
proc dwmUseImmersiveDarkMode*(hwnd: HWND; dark: bool) =
  var v = BOOL(if dark: 1 else: 0)
  # Сначала пробуем актуальный атрибут (20H1+), при отказе — старый (pre-20H1)
  let hr = DwmSetWindowAttribute(hwnd, DWMWA_USE_IMMERSIVE_DARK_MODE,
                                   addr v, sizeof(v).DWORD)
  if hr != S_OK:
    discard DwmSetWindowAttribute(hwnd, DWMWA_USE_IMMERSIVE_DARK_MODE_BEFORE_20H1,
                                   addr v, sizeof(v).DWORD)


# -----------------------------------------------------------------------------
#  dwmSetMicaBackdrop — эффект фона Mica / Acrylic / Tabbed (Windows 11 22H2+)
#  backdropType: DWMSBT_NONE | DWMSBT_MAINWINDOW | DWMSBT_TRANSIENTWINDOW |
#                DWMSBT_TABBEDWINDOW
# -----------------------------------------------------------------------------
proc dwmSetMicaBackdrop*(hwnd: HWND; backdropType: DWM_SYSTEMBACKDROP_TYPE) =
  var v = DWORD(backdropType)
  discard DwmSetWindowAttribute(hwnd, DWMWA_SYSTEMBACKDROP_TYPE,
                                 addr v, sizeof(v).DWORD)


# -----------------------------------------------------------------------------
#  dwmSetCloaked — скрыть/показать окно через атрибут Cloaked (без DestroyWindow)
# -----------------------------------------------------------------------------
proc dwmSetCloaked*(hwnd: HWND; cloaked: bool) =
  var v = BOOL(if cloaked: 1 else: 0)
  discard DwmSetWindowAttribute(hwnd, DWMWA_CLOAK,
                                 addr v, sizeof(v).DWORD)


# -----------------------------------------------------------------------------
#  dwmIsCloaked — проверить, скрыто ли окно через Cloaked
# -----------------------------------------------------------------------------
proc dwmIsCloaked*(hwnd: HWND): bool =
  var v: DWORD = 0
  discard DwmGetWindowAttribute(hwnd, DWMWA_CLOAKED,
                                 addr v, sizeof(v).DWORD)
  result = v != 0


# -----------------------------------------------------------------------------
#  dwmGetExtendedFrameBounds — получить фактические границы окна с тенью/рамкой
# -----------------------------------------------------------------------------
proc dwmGetExtendedFrameBounds*(hwnd: HWND): RECT =
  var r: RECT
  discard DwmGetWindowAttribute(hwnd, DWMWA_EXTENDED_FRAME_BOUNDS,
                                 addr r, sizeof(r).DWORD)
  result = r


# -----------------------------------------------------------------------------
#  dwmSetForceIconicRepresentation — форсировать иконное представление окна
#  (нужно для окон с собственными миниатюрами на панели задач)
# -----------------------------------------------------------------------------
proc dwmSetForceIconicRepresentation*(hwnd: HWND; force: bool) =
  var v = BOOL(if force: 1 else: 0)
  discard DwmSetWindowAttribute(hwnd, DWMWA_FORCE_ICONIC_REPRESENTATION,
                                 addr v, sizeof(v).DWORD)


# -----------------------------------------------------------------------------
#  dwmSetDisallowPeek — запретить Aero Peek для окна
# -----------------------------------------------------------------------------
proc dwmSetDisallowPeek*(hwnd: HWND; disallow: bool) =
  var v = BOOL(if disallow: 1 else: 0)
  discard DwmSetWindowAttribute(hwnd, DWMWA_DISALLOW_PEEK,
                                 addr v, sizeof(v).DWORD)


# -----------------------------------------------------------------------------
#  dwmSetExcludedFromPeek — исключить окно из Peek (остаётся видимым)
# -----------------------------------------------------------------------------
proc dwmSetExcludedFromPeek*(hwnd: HWND; excluded: bool) =
  var v = BOOL(if excluded: 1 else: 0)
  discard DwmSetWindowAttribute(hwnd, DWMWA_EXCLUDED_FROM_PEEK,
                                 addr v, sizeof(v).DWORD)


# -----------------------------------------------------------------------------
#  dwmSetFlip3DPolicy — задать политику Flip3D для окна
# -----------------------------------------------------------------------------
proc dwmSetFlip3DPolicy*(hwnd: HWND; policy: DWMFLIP3DWINDOWPOLICY) =
  var v = DWORD(policy)
  discard DwmSetWindowAttribute(hwnd, DWMWA_FLIP3D_POLICY,
                                 addr v, sizeof(v).DWORD)


# -----------------------------------------------------------------------------
#  dwmRegisterThumbnail — удобная обёртка регистрации миниатюры
# -----------------------------------------------------------------------------
proc dwmRegisterThumbnail*(hwndDest, hwndSrc: HWND): HTHUMBNAIL =
  var thumb: HTHUMBNAIL = nil
  discard DwmRegisterThumbnail(hwndDest, hwndSrc, addr thumb)
  result = thumb


# -----------------------------------------------------------------------------
#  dwmUpdateThumbnail — обновить свойства уже зарегистрированной миниатюры
# -----------------------------------------------------------------------------
proc dwmUpdateThumbnail*(
  thumb  : HTHUMBNAIL;
  rcDest : RECT;
  opacity: uint8  = 255;
  visible: bool   = true;
  rcSrc  : ptr RECT = nil;
  srcClientOnly: bool = true
) =
  var props = DWM_THUMBNAIL_PROPERTIES(
    dwFlags        : DWM_TNP_RECTDESTINATION or DWM_TNP_OPACITY or
                     DWM_TNP_VISIBLE or DWM_TNP_SOURCECLIENTAREAONLY,
    rcDestination  : rcDest,
    opacity        : opacity,
    fVisible       : if visible: 1 else: 0,
    fSourceClientAreaOnly: if srcClientOnly: 1 else: 0
  )
  if rcSrc != nil:
    props.dwFlags = props.dwFlags or DWM_TNP_RECTSOURCE
    props.rcSource = rcSrc[]
  discard DwmUpdateThumbnailProperties(thumb, addr props)


# -----------------------------------------------------------------------------
#  dwmGetTimingInfo — удобная обёртка для получения тайминга кадра
# -----------------------------------------------------------------------------
proc dwmGetTimingInfo*(hwnd: HWND = nil): DWM_TIMING_INFO =
  result = DWM_TIMING_INFO(cbSize: sizeof(DWM_TIMING_INFO).UINT)
  discard DwmGetCompositionTimingInfo(hwnd, addr result)


# -----------------------------------------------------------------------------
#  dwmDefWindowProc — вспомогательная обёртка, возвращает (handled, lResult)
# -----------------------------------------------------------------------------
proc dwmHandleMessage*(
  hwnd: HWND; msg: UINT; wParam: WPARAM; lParam: LPARAM;
  lResult: var LRESULT
): bool =
  result = DwmDefWindowProc(hwnd, msg, wParam, lParam, addr lResult) != 0
