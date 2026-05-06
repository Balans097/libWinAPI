## libWinComCtl.nim
## Максимально полная обёртка Windows Common Controls API (comctl32.dll)
## для Windows 10 / Windows 11
## Часть проекта WinAPI wrapper на Nim
##
## Зависимости: winTypes.nim
## DLL: comctl32.dll
##
## Покрывает:
##   - InitCommonControls / InitCommonControlsEx
##   - ListView (SysListView32)
##   - TreeView (SysTreeView32)
##   - TabControl (SysTabControl32)
##   - Toolbar (ToolbarWindow32)
##   - ReBar (ReBarWindow32)
##   - StatusBar (msctls_statusbar32)
##   - ProgressBar (msctls_progress32)
##   - TrackBar (msctls_trackbar32)
##   - UpDown (msctls_updown32)
##   - Header (SysHeader32)
##   - Tooltip (tooltips_class32)
##   - HotKey (msctls_hotkey32)
##   - Month Calendar (SysMonthCal32)
##   - DateTime Picker (SysDateTimePick32)
##   - IP Address (SysIPAddress32)
##   - Pager (SysPager)
##   - Link (SysLink)
##   - Button subclassing helpers
##   - ImageList
##   - PropertySheet
##   - TaskDialog
##   - SetWindowSubclass / DefSubclassProc
##   - DrawThemeText helpers
##   - Flat ScrollBar

import winTypes, libWinUser

# user32.dll функции нужные для inline-обёрток Common Controls
{.pragma: user32api, stdcall, dynlib: "user32.dll".}

proc GetClientRect*(hWnd: HWND; lpRect: ptr RECT): BOOL
  {.user32api, importc: "GetClientRect".}

{.pragma: comctl, stdcall, dynlib: "comctl32.dll".}

# ============================================================
# InitCommonControls / InitCommonControlsEx
# ============================================================

proc InitCommonControls*()
  {.comctl, importc: "InitCommonControls".}

# Со строчной буквы дабы не было конфликта со структурой INITCOMMONCONTROLSEX
proc initCommonControlsEx*(lpInitCtrls: ptr INITCOMMONCONTROLSEX): BOOL
  {.comctl, importc: "InitCommonControlsEx".}

# ============================================================
# ImageList
# ============================================================

proc ImageList_Create*(cx, cy: INT; flags: UINT; cInitial, cGrow: INT): HIMAGELIST
  {.comctl, importc: "ImageList_Create".}

proc ImageList_Destroy*(himl: HIMAGELIST): BOOL
  {.comctl, importc: "ImageList_Destroy".}

proc ImageList_Add*(himl: HIMAGELIST; hbmImage, hbmMask: HBITMAP): INT
  {.comctl, importc: "ImageList_Add".}

proc ImageList_AddIcon*(himl: HIMAGELIST; hicon: HICON): INT
  {.comctl, importc: "ImageList_AddIcon".}

proc ImageList_AddMasked*(himl: HIMAGELIST; hbmImage: HBITMAP;
                           crMask: COLORREF): INT
  {.comctl, importc: "ImageList_AddMasked".}

proc ImageList_Remove*(himl: HIMAGELIST; i: INT): BOOL
  {.comctl, importc: "ImageList_Remove".}

proc ImageList_Draw*(himl: HIMAGELIST; i: INT; hdcDst: HDC;
                     x, y: INT; fStyle: UINT): BOOL
  {.comctl, importc: "ImageList_Draw".}

proc ImageList_DrawEx*(himl: HIMAGELIST; i: INT; hdcDst: HDC;
                        x, y, dx, dy: INT; rgbBk, rgbFg: COLORREF;
                        fStyle: UINT): BOOL
  {.comctl, importc: "ImageList_DrawEx".}

proc ImageList_DrawIndirect*(pimldp: ptr IMAGELISTDRAWPARAMS): BOOL
  {.comctl, importc: "ImageList_DrawIndirect".}

proc ImageList_Replace*(himl: HIMAGELIST; i: INT;
                         hbmImage, hbmMask: HBITMAP): BOOL
  {.comctl, importc: "ImageList_Replace".}

proc ImageList_ReplaceIcon*(himl: HIMAGELIST; i: INT; hicon: HICON): INT
  {.comctl, importc: "ImageList_ReplaceIcon".}

proc ImageList_GetIcon*(himl: HIMAGELIST; i: INT; flags: UINT): HICON
  {.comctl, importc: "ImageList_GetIcon".}

proc ImageList_GetImageCount*(himl: HIMAGELIST): INT
  {.comctl, importc: "ImageList_GetImageCount".}

proc ImageList_SetImageCount*(himl: HIMAGELIST; uNewCount: UINT): BOOL
  {.comctl, importc: "ImageList_SetImageCount".}

proc ImageList_GetIconSize*(himl: HIMAGELIST; cx, cy: ptr INT): BOOL
  {.comctl, importc: "ImageList_GetIconSize".}

proc ImageList_SetIconSize*(himl: HIMAGELIST; cx, cy: INT): BOOL
  {.comctl, importc: "ImageList_SetIconSize".}

proc ImageList_GetImageInfo*(himl: HIMAGELIST; i: INT;
                              pImageInfo: ptr IMAGEINFO): BOOL
  {.comctl, importc: "ImageList_GetImageInfo".}

proc ImageList_Merge*(himl1: HIMAGELIST; i1: INT;
                       himl2: HIMAGELIST; i2: INT;
                       dx, dy: INT): HIMAGELIST
  {.comctl, importc: "ImageList_Merge".}

proc ImageList_Duplicate*(himl: HIMAGELIST): HIMAGELIST
  {.comctl, importc: "ImageList_Duplicate".}

proc ImageList_Copy*(himlDst: HIMAGELIST; iDst: INT;
                      himlSrc: HIMAGELIST; iSrc: INT; uFlags: UINT): BOOL
  {.comctl, importc: "ImageList_Copy".}

proc ImageList_BeginDrag*(himlTrack: HIMAGELIST; iTrack: INT;
                           dxHotspot, dyHotspot: INT): BOOL
  {.comctl, importc: "ImageList_BeginDrag".}

proc ImageList_EndDrag*()
  {.comctl, importc: "ImageList_EndDrag".}

proc ImageList_DragEnter*(hwndLock: HWND; x, y: INT): BOOL
  {.comctl, importc: "ImageList_DragEnter".}

proc ImageList_DragLeave*(hwndLock: HWND): BOOL
  {.comctl, importc: "ImageList_DragLeave".}

proc ImageList_DragMove*(x, y: INT): BOOL
  {.comctl, importc: "ImageList_DragMove".}

proc ImageList_DragShowNolock*(fShow: BOOL): BOOL
  {.comctl, importc: "ImageList_DragShowNolock".}

proc ImageList_GetDragImage*(ppt, pptHotspot: ptr POINT): HIMAGELIST
  {.comctl, importc: "ImageList_GetDragImage".}

proc ImageList_SetDragCursorImage*(himlDrag: HIMAGELIST; iDrag: INT;
                                    dxHotspot, dyHotspot: INT): BOOL
  {.comctl, importc: "ImageList_SetDragCursorImage".}

proc ImageList_SetBkColor*(himl: HIMAGELIST; clrBk: COLORREF): COLORREF
  {.comctl, importc: "ImageList_SetBkColor".}

proc ImageList_GetBkColor*(himl: HIMAGELIST): COLORREF
  {.comctl, importc: "ImageList_GetBkColor".}

proc ImageList_SetOverlayImage*(himl: HIMAGELIST; iImage: INT;
                                  iOverlay: INT): BOOL
  {.comctl, importc: "ImageList_SetOverlayImage".}

proc ImageList_LoadImageW*(hi: HINSTANCE; lpbmp: LPCWSTR; cx: INT;
                            cGrow: INT; crMask: COLORREF;
                            uType, uFlags: UINT): HIMAGELIST
  {.comctl, importc: "ImageList_LoadImageW".}

proc ImageList_Read*(pstm: pointer): HIMAGELIST
  {.comctl, importc: "ImageList_Read".}

proc ImageList_Write*(himl: HIMAGELIST; pstm: pointer): BOOL
  {.comctl, importc: "ImageList_Write".}

proc ImageList_ReadEx*(dwFlags: DWORD; pstm: pointer;
                        riid: pointer; ppv: ptr pointer): HRESULT
  {.comctl, importc: "ImageList_ReadEx".}

proc ImageList_WriteEx*(himl: HIMAGELIST; dwFlags: DWORD;
                         pstm: pointer): HRESULT
  {.comctl, importc: "ImageList_WriteEx".}

proc ImageList_CoCreateInstance*(rclsid: pointer; punkOuter: pointer;
                                  riid: pointer; ppv: ptr pointer): HRESULT
  {.comctl, importc: "ImageList_CoCreateInstance".}

# ============================================================
# Header Control
# ============================================================

proc Header_InsertItem*(hwnd: HWND; iItem: INT;
                         phdi: ptr HDITEMW): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, HDM_INSERTITEMW, cast[WPARAM](iItem),
                          cast[LPARAM](phdi)))

proc Header_DeleteItem*(hwnd: HWND; iItem: INT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, HDM_DELETEITEM, cast[WPARAM](iItem), 0))

proc Header_GetItem*(hwnd: HWND; iItem: INT;
                      phdi: ptr HDITEMW): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, HDM_GETITEMW, cast[WPARAM](iItem),
                           cast[LPARAM](phdi)))

proc Header_SetItem*(hwnd: HWND; iItem: INT;
                      phdi: ptr HDITEMW): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, HDM_SETITEMW, cast[WPARAM](iItem),
                           cast[LPARAM](phdi)))

proc Header_GetItemCount*(hwnd: HWND): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, HDM_GETITEMCOUNT, 0, 0))

proc Header_Layout*(hwnd: HWND; playout: ptr HDLAYOUT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, HDM_LAYOUT, 0, cast[LPARAM](playout)))

proc Header_OrderToIndex*(hwnd: HWND; i: INT): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, HDM_ORDERTOINDEX, cast[WPARAM](i), 0))

proc Header_GetOrderArray*(hwnd: HWND; iCount: INT;
                            lpi: ptr INT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, HDM_GETORDERARRAY,
    cast[WPARAM](iCount), cast[LPARAM](lpi)))

proc Header_SetOrderArray*(hwnd: HWND; iCount: INT;
                            lpi: ptr INT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, HDM_SETORDERARRAY,
    cast[WPARAM](iCount), cast[LPARAM](lpi)))

proc Header_GetItemRect*(hwnd: HWND; iItem: INT;
                          lprc: ptr RECT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, HDM_GETITEMRECT,
    cast[WPARAM](iItem), cast[LPARAM](lprc)))

proc Header_SetHotDivider*(hwnd: HWND; fPos: BOOL; dw: DWORD): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, HDM_SETHOTDIVIDER,
    cast[WPARAM](fPos), cast[LPARAM](dw)))

proc Header_GetBitmapMargin*(hwnd: HWND): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, HDM_GETBITMAPMARGIN, 0, 0))

proc Header_SetBitmapMargin*(hwnd: HWND; iWidth: INT): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, HDM_SETBITMAPMARGIN, cast[WPARAM](iWidth), 0))

proc Header_SetFilterChangeTimeout*(hwnd: HWND; i: INT): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, HDM_SETFILTERCHANGETIMEOUT,
    0, cast[LPARAM](i)))

# ============================================================
# ListView
# ============================================================

proc ListView_InsertColumn*(hwnd: HWND; iCol: INT;
                             pcol: ptr LVCOLUMNW): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, LVM_INSERTCOLUMNW,
    cast[WPARAM](iCol), cast[LPARAM](pcol)))

proc ListView_DeleteColumn*(hwnd: HWND; iCol: INT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, LVM_DELETECOLUMN, cast[WPARAM](iCol), 0))

proc ListView_GetColumn*(hwnd: HWND; iCol: INT;
                          pcol: ptr LVCOLUMNW): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, LVM_GETCOLUMNW,
    cast[WPARAM](iCol), cast[LPARAM](pcol)))

proc ListView_SetColumn*(hwnd: HWND; iCol: INT;
                          pcol: ptr LVCOLUMNW): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, LVM_SETCOLUMNW,
    cast[WPARAM](iCol), cast[LPARAM](pcol)))

proc ListView_GetColumnWidth*(hwnd: HWND; iCol: INT): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, LVM_GETCOLUMNWIDTH, cast[WPARAM](iCol), 0))

proc ListView_SetColumnWidth*(hwnd: HWND; iCol: INT; cx: INT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, LVM_SETCOLUMNWIDTH,
    cast[WPARAM](iCol), cast[LPARAM](cx)))

proc ListView_InsertItem*(hwnd: HWND; pitem: ptr LVITEMW): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, LVM_INSERTITEMW, 0, cast[LPARAM](pitem)))

proc ListView_DeleteItem*(hwnd: HWND; iItem: INT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, LVM_DELETEITEM, cast[WPARAM](iItem), 0))

proc ListView_DeleteAllItems*(hwnd: HWND): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, LVM_DELETEALLITEMS, 0, 0))

proc ListView_GetItem*(hwnd: HWND; pitem: ptr LVITEMW): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, LVM_GETITEMW, 0, cast[LPARAM](pitem)))

proc ListView_SetItem*(hwnd: HWND; pitem: ptr LVITEMW): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, LVM_SETITEMW, 0, cast[LPARAM](pitem)))

proc ListView_GetItemCount*(hwnd: HWND): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, LVM_GETITEMCOUNT, 0, 0))

proc ListView_GetSelectedCount*(hwnd: HWND): UINT {.inline.} =
  cast[UINT](SendMessageW(hwnd, LVM_GETSELECTEDCOUNT, 0, 0))

proc ListView_GetNextItem*(hwnd: HWND; iStart: INT; flags: UINT): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, LVM_GETNEXTITEM,
    cast[WPARAM](iStart), cast[LPARAM](flags)))

proc ListView_GetItemState*(hwnd: HWND; i: INT; mask: UINT): UINT {.inline.} =
  cast[UINT](SendMessageW(hwnd, LVM_GETITEMSTATE,
    cast[WPARAM](i), cast[LPARAM](mask)))

proc ListView_SetItemState*(hwnd: HWND; i: INT;
                             data, mask: UINT) {.inline.} =
  var lvi = LVITEMW()
  lvi.stateMask = mask
  lvi.state = data
  discard SendMessageW(hwnd, LVM_SETITEMSTATE,
    cast[WPARAM](i), cast[LPARAM](addr lvi))

proc ListView_GetItemText*(hwnd: HWND; iItem, iSubItem: INT;
                            pszText: LPWSTR; cchTextMax: INT) {.inline.} =
  var lvi = LVITEMW()
  lvi.iSubItem   = iSubItem
  lvi.pszText    = pszText
  lvi.cchTextMax = cchTextMax
  discard SendMessageW(hwnd, LVM_GETITEMTEXTW,
    cast[WPARAM](iItem), cast[LPARAM](addr lvi))

proc ListView_SetItemText*(hwnd: HWND; iItem, iSubItem: INT;
                            pszText: LPWSTR) {.inline.} =
  var lvi = LVITEMW()
  lvi.iSubItem = iSubItem
  lvi.pszText  = pszText
  discard SendMessageW(hwnd, LVM_SETITEMTEXTW,
    cast[WPARAM](iItem), cast[LPARAM](addr lvi))

proc ListView_GetView*(hwnd: HWND): DWORD {.inline.} =
  cast[DWORD](SendMessageW(hwnd, LVM_GETVIEW, 0, 0))

proc ListView_SetView*(hwnd: HWND; iView: DWORD): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, LVM_SETVIEW, cast[WPARAM](iView), 0))

proc ListView_SetImageList*(hwnd: HWND; himl: HIMAGELIST;
                             iImageList: INT): HIMAGELIST {.inline.} =
  cast[HIMAGELIST](SendMessageW(hwnd, LVM_SETIMAGELIST,
    cast[WPARAM](iImageList), cast[LPARAM](himl)))

proc ListView_GetImageList*(hwnd: HWND; iImageList: INT): HIMAGELIST {.inline.} =
  cast[HIMAGELIST](SendMessageW(hwnd, LVM_GETIMAGELIST,
    cast[WPARAM](iImageList), 0))

proc ListView_Arrange*(hwnd: HWND; code: UINT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, LVM_ARRANGE, cast[WPARAM](code), 0))

proc ListView_SortItems*(hwnd: HWND; pfnCompare: PFNLVCOMPARE;
                          lParamSort: LPARAM): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, LVM_SORTITEMS,
    cast[WPARAM](lParamSort), cast[LPARAM](pfnCompare)))

proc ListView_SortItemsEx*(hwnd: HWND; pfnCompare: PFNLVCOMPARE;
                             lParamSort: LPARAM): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, LVM_SORTITEMSEX,
    cast[WPARAM](lParamSort), cast[LPARAM](pfnCompare)))

proc ListView_EnsureVisible*(hwnd: HWND; i: INT;
                               fPartialOK: BOOL): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, LVM_ENSUREVISIBLE,
    cast[WPARAM](i), cast[LPARAM](fPartialOK)))

proc ListView_Scroll*(hwnd: HWND; dx, dy: INT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, LVM_SCROLL,
    cast[WPARAM](dx), cast[LPARAM](dy)))

proc ListView_RedrawItems*(hwnd: HWND;
                            iFirst, iLast: INT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, LVM_REDRAWITEMS,
    cast[WPARAM](iFirst), cast[LPARAM](iLast)))

proc ListView_SetBkColor*(hwnd: HWND; clrBk: COLORREF): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, LVM_SETBKCOLOR,
    0, cast[LPARAM](clrBk)))

proc ListView_GetBkColor*(hwnd: HWND): COLORREF {.inline.} =
  cast[COLORREF](SendMessageW(hwnd, LVM_GETBKCOLOR, 0, 0))

proc ListView_SetTextColor*(hwnd: HWND; clr: COLORREF): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, LVM_SETTEXTCOLOR,
    0, cast[LPARAM](clr)))

proc ListView_GetTextColor*(hwnd: HWND): COLORREF {.inline.} =
  cast[COLORREF](SendMessageW(hwnd, LVM_GETTEXTCOLOR, 0, 0))

proc ListView_SetTextBkColor*(hwnd: HWND; clr: COLORREF): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, LVM_SETTEXTBKCOLOR,
    0, cast[LPARAM](clr)))

proc ListView_GetTextBkColor*(hwnd: HWND): COLORREF {.inline.} =
  cast[COLORREF](SendMessageW(hwnd, LVM_GETTEXTBKCOLOR, 0, 0))

proc ListView_SetExtendedListViewStyle*(hwnd: HWND; dwExStyle: DWORD) {.inline.} =
  discard SendMessageW(hwnd, LVM_SETEXTENDEDLISTVIEWSTYLE,
    0, cast[LPARAM](dwExStyle))

proc ListView_GetExtendedListViewStyle*(hwnd: HWND): DWORD {.inline.} =
  cast[DWORD](SendMessageW(hwnd, LVM_GETEXTENDEDLISTVIEWSTYLE, 0, 0))

proc ListView_GetItemRect*(hwnd: HWND; i: INT;
                            prc: ptr RECT; code: INT): BOOL {.inline.} =
  if prc != nil: prc.left = code
  cast[BOOL](SendMessageW(hwnd, LVM_GETITEMRECT,
    cast[WPARAM](i), cast[LPARAM](prc)))

proc ListView_GetSubItemRect*(hwnd: HWND; iItem, iSubItem: INT;
                               code: INT; prc: ptr RECT): BOOL {.inline.} =
  if prc != nil:
    prc.top  = iSubItem
    prc.left = code
  cast[BOOL](SendMessageW(hwnd, LVM_GETSUBITEMRECT,
    cast[WPARAM](iItem), cast[LPARAM](prc)))

proc ListView_HitTest*(hwnd: HWND; pinfo: ptr LVHITTESTINFO): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, LVM_HITTEST, 0, cast[LPARAM](pinfo)))

proc ListView_SubItemHitTest*(hwnd: HWND;
                               pinfo: ptr LVHITTESTINFO): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, LVM_SUBITEMHITTEST, 0, cast[LPARAM](pinfo)))

proc ListView_GetColumnOrderArray*(hwnd: HWND; iCount: INT;
                                    pi: ptr INT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, LVM_GETCOLUMNORDERARRAY,
    cast[WPARAM](iCount), cast[LPARAM](pi)))

proc ListView_SetColumnOrderArray*(hwnd: HWND; iCount: INT;
                                    pi: ptr INT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, LVM_SETCOLUMNORDERARRAY,
    cast[WPARAM](iCount), cast[LPARAM](pi)))

proc ListView_GetHeader*(hwnd: HWND): HWND {.inline.} =
  cast[HWND](SendMessageW(hwnd, LVM_GETHEADER, 0, 0))

proc ListView_SetHotItem*(hwnd: HWND; i: INT): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, LVM_SETHOTITEM, cast[WPARAM](i), 0))

proc ListView_GetHotItem*(hwnd: HWND): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, LVM_GETHOTITEM, 0, 0))

proc ListView_GetCountPerPage*(hwnd: HWND): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, LVM_GETCOUNTPERPAGE, 0, 0))

proc ListView_GetTopIndex*(hwnd: HWND): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, LVM_GETTOPINDEX, 0, 0))

proc ListView_SetGroupInfo*(hwnd: HWND; iGroupId: INT;
                             pgrp: ptr LVGROUP): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, LVM_SETGROUPINFO,
    cast[WPARAM](iGroupId), cast[LPARAM](pgrp)))

proc ListView_InsertGroup*(hwnd: HWND; index: INT;
                            pgrp: ptr LVGROUP): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, LVM_INSERTGROUP,
    cast[WPARAM](index), cast[LPARAM](pgrp)))

proc ListView_RemoveGroup*(hwnd: HWND; iGroupId: INT): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, LVM_REMOVEGROUP,
    cast[WPARAM](iGroupId), 0))

proc ListView_RemoveAllGroups*(hwnd: HWND) {.inline.} =
  discard SendMessageW(hwnd, LVM_REMOVEALLGROUPS, 0, 0)

proc ListView_EnableGroupView*(hwnd: HWND; fEnable: BOOL): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, LVM_ENABLEGROUPVIEW,
    cast[WPARAM](fEnable), 0))

proc ListView_SetTileViewInfo*(hwnd: HWND;
                                ptvi: ptr LVTILEVIEWINFO): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, LVM_SETTILEVIEWINFO,
    0, cast[LPARAM](ptvi)))

proc ListView_GetTileViewInfo*(hwnd: HWND;
                                ptvi: ptr LVTILEVIEWINFO): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, LVM_GETTILEVIEWINFO,
    0, cast[LPARAM](ptvi)))

proc ListView_SetTileInfo*(hwnd: HWND; pti: ptr LVTILEINFO): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, LVM_SETTILEINFO,
    0, cast[LPARAM](pti)))

proc ListView_GetTileInfo*(hwnd: HWND; pti: ptr LVTILEINFO): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, LVM_GETTILEINFO,
    0, cast[LPARAM](pti)))

proc ListView_FindItem*(hwnd: HWND; iStart: INT;
                         plvfi: ptr LVFINDINFOW): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, LVM_FINDITEMW,
    cast[WPARAM](iStart), cast[LPARAM](plvfi)))

proc ListView_SetItemPosition*(hwnd: HWND;
                                i, x, y: INT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, LVM_SETITEMPOSITION,
    cast[WPARAM](i), cast[LPARAM](MAKELONG(x.WORD, y.WORD))))

proc ListView_GetItemPosition*(hwnd: HWND; i: INT;
                                ppt: ptr POINT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, LVM_GETITEMPOSITION,
    cast[WPARAM](i), cast[LPARAM](ppt)))

proc ListView_GetOrigin*(hwnd: HWND; ppt: ptr POINT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, LVM_GETORIGIN, 0, cast[LPARAM](ppt)))

proc ListView_GetViewRect*(hwnd: HWND; prc: ptr RECT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, LVM_GETVIEWRECT, 0, cast[LPARAM](prc)))

proc ListView_SetItemCount*(hwnd: HWND; cItems: INT) {.inline.} =
  discard SendMessageW(hwnd, LVM_SETITEMCOUNT, cast[WPARAM](cItems), 0)

proc ListView_SetItemCountEx*(hwnd: HWND; cItems: INT;
                               dwFlags: DWORD) {.inline.} =
  discard SendMessageW(hwnd, LVM_SETITEMCOUNT,
    cast[WPARAM](cItems), cast[LPARAM](dwFlags))

proc ListView_Update*(hwnd: HWND; i: INT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, LVM_UPDATE, cast[WPARAM](i), 0))

proc ListView_GetSelectedItem*(hwnd: HWND): INT {.inline.} =
  ListView_GetNextItem(hwnd, -1, LVNI_SELECTED)

# ============================================================
# TreeView
# ============================================================

proc TreeView_InsertItem*(hwnd: HWND;
                           lpis: ptr TVINSERTSTRUCTW): HTREEITEM {.inline.} =
  cast[HTREEITEM](SendMessageW(hwnd, TVM_INSERTITEMW,
    0, cast[LPARAM](lpis)))

proc TreeView_DeleteItem*(hwnd: HWND; hitem: HTREEITEM): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TVM_DELETEITEM,
    0, cast[LPARAM](hitem)))

proc TreeView_DeleteAllItems*(hwnd: HWND): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TVM_DELETEITEM,
    0, cast[LPARAM](TVI_ROOT)))

proc TreeView_Expand*(hwnd: HWND; hitem: HTREEITEM;
                       code: UINT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TVM_EXPAND,
    cast[WPARAM](code), cast[LPARAM](hitem)))

proc TreeView_GetItemRect*(hwnd: HWND; hitem: HTREEITEM;
                            prc: ptr RECT; fItemRect: BOOL): BOOL {.inline.} =
  cast[ptr HTREEITEM](prc)[] = hitem
  cast[BOOL](SendMessageW(hwnd, TVM_GETITEMRECT,
    cast[WPARAM](fItemRect), cast[LPARAM](prc)))

proc TreeView_GetCount*(hwnd: HWND): UINT {.inline.} =
  cast[UINT](SendMessageW(hwnd, TVM_GETCOUNT, 0, 0))

proc TreeView_GetIndent*(hwnd: HWND): UINT {.inline.} =
  cast[UINT](SendMessageW(hwnd, TVM_GETINDENT, 0, 0))

proc TreeView_SetIndent*(hwnd: HWND; i: INT) {.inline.} =
  discard SendMessageW(hwnd, TVM_SETINDENT, cast[WPARAM](i), 0)

proc TreeView_GetImageList*(hwnd: HWND; iImage: INT): HIMAGELIST {.inline.} =
  cast[HIMAGELIST](SendMessageW(hwnd, TVM_GETIMAGELIST,
    cast[WPARAM](iImage), 0))

proc TreeView_SetImageList*(hwnd: HWND; himl: HIMAGELIST;
                             iImage: INT): HIMAGELIST {.inline.} =
  cast[HIMAGELIST](SendMessageW(hwnd, TVM_SETIMAGELIST,
    cast[WPARAM](iImage), cast[LPARAM](himl)))

proc TreeView_GetNextItem*(hwnd: HWND; hitem: HTREEITEM;
                            code: UINT): HTREEITEM {.inline.} =
  cast[HTREEITEM](SendMessageW(hwnd, TVM_GETNEXTITEM,
    cast[WPARAM](code), cast[LPARAM](hitem)))

proc TreeView_GetChild*(hwnd: HWND; hitem: HTREEITEM): HTREEITEM {.inline.} =
  TreeView_GetNextItem(hwnd, hitem, TVGN_CHILD)

proc TreeView_GetNextSibling*(hwnd: HWND; hitem: HTREEITEM): HTREEITEM {.inline.} =
  TreeView_GetNextItem(hwnd, hitem, TVGN_NEXT)

proc TreeView_GetPrevSibling*(hwnd: HWND; hitem: HTREEITEM): HTREEITEM {.inline.} =
  TreeView_GetNextItem(hwnd, hitem, TVGN_PREVIOUS)

proc TreeView_GetParent*(hwnd: HWND; hitem: HTREEITEM): HTREEITEM {.inline.} =
  TreeView_GetNextItem(hwnd, hitem, TVGN_PARENT)

proc TreeView_GetRoot*(hwnd: HWND): HTREEITEM {.inline.} =
  TreeView_GetNextItem(hwnd, nil, TVGN_ROOT)

proc TreeView_GetSelection*(hwnd: HWND): HTREEITEM {.inline.} =
  TreeView_GetNextItem(hwnd, nil, TVGN_CARET)

proc TreeView_Select*(hwnd: HWND; hitem: HTREEITEM;
                       code: UINT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TVM_SELECTITEM,
    cast[WPARAM](code), cast[LPARAM](hitem)))

proc TreeView_SelectItem*(hwnd: HWND; hitem: HTREEITEM): BOOL {.inline.} =
  TreeView_Select(hwnd, hitem, TVGN_CARET)

proc TreeView_GetItem*(hwnd: HWND; pitem: ptr TVITEMEXW): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TVM_GETITEMW,
    0, cast[LPARAM](pitem)))

proc TreeView_SetItem*(hwnd: HWND; pitem: ptr TVITEMEXW): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TVM_SETITEMW,
    0, cast[LPARAM](pitem)))

proc TreeView_EditLabel*(hwnd: HWND; hitem: HTREEITEM): HWND {.inline.} =
  cast[HWND](SendMessageW(hwnd, TVM_EDITLABELW,
    0, cast[LPARAM](hitem)))

proc TreeView_GetEditControl*(hwnd: HWND): HWND {.inline.} =
  cast[HWND](SendMessageW(hwnd, TVM_GETEDITCONTROL, 0, 0))

proc TreeView_EndEditLabelNow*(hwnd: HWND; fCancel: BOOL): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TVM_ENDEDITLABELNOW,
    cast[WPARAM](fCancel), 0))

proc TreeView_GetVisibleCount*(hwnd: HWND): UINT {.inline.} =
  cast[UINT](SendMessageW(hwnd, TVM_GETVISIBLECOUNT, 0, 0))

proc TreeView_HitTest*(hwnd: HWND;
                        lpht: ptr TVHITTESTINFO): HTREEITEM {.inline.} =
  cast[HTREEITEM](SendMessageW(hwnd, TVM_HITTEST,
    0, cast[LPARAM](lpht)))

proc TreeView_CreateDragImage*(hwnd: HWND;
                                hitem: HTREEITEM): HIMAGELIST {.inline.} =
  cast[HIMAGELIST](SendMessageW(hwnd, TVM_CREATEDRAGIMAGE,
    0, cast[LPARAM](hitem)))

proc TreeView_SortChildren*(hwnd: HWND; hitem: HTREEITEM;
                             fRecurse: BOOL): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TVM_SORTCHILDREN,
    cast[WPARAM](fRecurse), cast[LPARAM](hitem)))

proc TreeView_SortChildrenCB*(hwnd: HWND; psort: ptr TVSORTCB;
                               fRecurse: BOOL): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TVM_SORTCHILDRENCB,
    cast[WPARAM](fRecurse), cast[LPARAM](psort)))

proc TreeView_EnsureVisible*(hwnd: HWND;
                              hitem: HTREEITEM): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TVM_ENSUREVISIBLE,
    0, cast[LPARAM](hitem)))

proc TreeView_GetItemState*(hwnd: HWND; hitem: HTREEITEM;
                             stateMask: UINT): UINT {.inline.} =
  cast[UINT](SendMessageW(hwnd, TVM_GETITEMSTATE,
    cast[WPARAM](hitem), cast[LPARAM](stateMask)))

proc TreeView_SetBkColor*(hwnd: HWND; clr: COLORREF): COLORREF {.inline.} =
  cast[COLORREF](SendMessageW(hwnd, TVM_SETBKCOLOR,
    0, cast[LPARAM](clr)))

proc TreeView_SetTextColor*(hwnd: HWND; clr: COLORREF): COLORREF {.inline.} =
  cast[COLORREF](SendMessageW(hwnd, TVM_SETTEXTCOLOR,
    0, cast[LPARAM](clr)))

proc TreeView_GetBkColor*(hwnd: HWND): COLORREF {.inline.} =
  cast[COLORREF](SendMessageW(hwnd, TVM_GETBKCOLOR, 0, 0))

proc TreeView_GetTextColor*(hwnd: HWND): COLORREF {.inline.} =
  cast[COLORREF](SendMessageW(hwnd, TVM_GETTEXTCOLOR, 0, 0))

proc TreeView_SetScrollTime*(hwnd: HWND; uTime: UINT): UINT {.inline.} =
  cast[UINT](SendMessageW(hwnd, TVM_SETSCROLLTIME,
    cast[WPARAM](uTime), 0))

proc TreeView_GetScrollTime*(hwnd: HWND): UINT {.inline.} =
  cast[UINT](SendMessageW(hwnd, TVM_GETSCROLLTIME, 0, 0))

proc TreeView_SetInsertMark*(hwnd: HWND; hitem: HTREEITEM;
                              fAfter: BOOL): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TVM_SETINSERTMARK,
    cast[WPARAM](fAfter), cast[LPARAM](hitem)))

proc TreeView_SetInsertMarkColor*(hwnd: HWND;
                                   clr: COLORREF): COLORREF {.inline.} =
  cast[COLORREF](SendMessageW(hwnd, TVM_SETINSERTMARKCOLOR,
    0, cast[LPARAM](clr)))

proc TreeView_GetInsertMarkColor*(hwnd: HWND): COLORREF {.inline.} =
  cast[COLORREF](SendMessageW(hwnd, TVM_GETINSERTMARKCOLOR, 0, 0))

proc TreeView_SetExtendedStyle*(hwnd: HWND; dw, dwMask: DWORD): DWORD {.inline.} =
  cast[DWORD](SendMessageW(hwnd, TVM_SETEXTENDEDSTYLE,
    cast[WPARAM](dwMask), cast[LPARAM](dw)))

proc TreeView_GetExtendedStyle*(hwnd: HWND): DWORD {.inline.} =
  cast[DWORD](SendMessageW(hwnd, TVM_GETEXTENDEDSTYLE, 0, 0))

# ============================================================
# Tab Control
# ============================================================

proc TabCtrl_InsertItem*(hwnd: HWND; iItem: INT;
                          pitem: ptr TCITEMW): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, TCM_INSERTITEMW,
    cast[WPARAM](iItem), cast[LPARAM](pitem)))

proc TabCtrl_DeleteItem*(hwnd: HWND; i: INT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TCM_DELETEITEM, cast[WPARAM](i), 0))

proc TabCtrl_DeleteAllItems*(hwnd: HWND): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TCM_DELETEALLITEMS, 0, 0))

proc TabCtrl_GetItem*(hwnd: HWND; iItem: INT;
                       pitem: ptr TCITEMW): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TCM_GETITEMW,
    cast[WPARAM](iItem), cast[LPARAM](pitem)))

proc TabCtrl_SetItem*(hwnd: HWND; iItem: INT;
                       pitem: ptr TCITEMW): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TCM_SETITEMW,
    cast[WPARAM](iItem), cast[LPARAM](pitem)))

proc TabCtrl_GetItemCount*(hwnd: HWND): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, TCM_GETITEMCOUNT, 0, 0))

proc TabCtrl_GetCurSel*(hwnd: HWND): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, TCM_GETCURSEL, 0, 0))

proc TabCtrl_SetCurSel*(hwnd: HWND; i: INT): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, TCM_SETCURSEL, cast[WPARAM](i), 0))

proc TabCtrl_GetItemRect*(hwnd: HWND; i: INT;
                           prc: ptr RECT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TCM_GETITEMRECT,
    cast[WPARAM](i), cast[LPARAM](prc)))

proc TabCtrl_AdjustRect*(hwnd: HWND; fLarger: BOOL;
                          prc: ptr RECT) {.inline.} =
  discard SendMessageW(hwnd, TCM_ADJUSTRECT,
    cast[WPARAM](fLarger), cast[LPARAM](prc))

proc TabCtrl_SetImageList*(hwnd: HWND;
                            himl: HIMAGELIST): HIMAGELIST {.inline.} =
  cast[HIMAGELIST](SendMessageW(hwnd, TCM_SETIMAGELIST,
    0, cast[LPARAM](himl)))

proc TabCtrl_GetImageList*(hwnd: HWND): HIMAGELIST {.inline.} =
  cast[HIMAGELIST](SendMessageW(hwnd, TCM_GETIMAGELIST, 0, 0))

proc TabCtrl_RemoveImage*(hwnd: HWND; i: INT) {.inline.} =
  discard SendMessageW(hwnd, TCM_REMOVEIMAGE, cast[WPARAM](i), 0)

proc TabCtrl_SetItemSize*(hwnd: HWND; cx, cy: INT): DWORD {.inline.} =
  cast[DWORD](SendMessageW(hwnd, TCM_SETITEMSIZE,
    0, cast[LPARAM](MAKELONG(cx.WORD, cy.WORD))))

proc TabCtrl_SetMinTabWidth*(hwnd: HWND; x: INT): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, TCM_SETMINTABWIDTH,
    0, cast[LPARAM](x)))

proc TabCtrl_SetPadding*(hwnd: HWND; cx, cy: INT) {.inline.} =
  discard SendMessageW(hwnd, TCM_SETPADDING,
    0, cast[LPARAM](MAKELONG(cx.WORD, cy.WORD)))

proc TabCtrl_GetRowCount*(hwnd: HWND): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, TCM_GETROWCOUNT, 0, 0))

proc TabCtrl_GetToolTips*(hwnd: HWND): HWND {.inline.} =
  cast[HWND](SendMessageW(hwnd, TCM_GETTOOLTIPS, 0, 0))

proc TabCtrl_SetToolTips*(hwnd: HWND; hwndTT: HWND) {.inline.} =
  discard SendMessageW(hwnd, TCM_SETTOOLTIPS,
    cast[WPARAM](hwndTT), 0)

proc TabCtrl_HighlightItem*(hwnd: HWND; i: INT;
                             fHighlight: BOOL): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TCM_HIGHLIGHTITEM,
    cast[WPARAM](i), cast[LPARAM](MAKELONG(fHighlight.WORD, 0))))

proc TabCtrl_HitTest*(hwnd: HWND;
                       pinfo: ptr TCHITTESTINFO): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, TCM_HITTEST,
    0, cast[LPARAM](pinfo)))

proc TabCtrl_DeselectAll*(hwnd: HWND; fExcludeFocus: BOOL) {.inline.} =
  discard SendMessageW(hwnd, TCM_DESELECTALL,
    cast[WPARAM](fExcludeFocus), 0)

proc TabCtrl_GetCurFocus*(hwnd: HWND): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, TCM_GETCURFOCUS, 0, 0))

proc TabCtrl_SetCurFocus*(hwnd: HWND; i: INT) {.inline.} =
  discard SendMessageW(hwnd, TCM_SETCURFOCUS, cast[WPARAM](i), 0)

# ============================================================
# Toolbar
# ============================================================

proc Toolbar_ButtonCount*(hwnd: HWND): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, TB_BUTTONCOUNT, 0, 0))

proc Toolbar_AddButtons*(hwnd: HWND; uNumButtons: UINT;
                          lpButtons: ptr TBBUTTON): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TB_ADDBUTTONS,
    cast[WPARAM](uNumButtons), cast[LPARAM](lpButtons)))

proc Toolbar_InsertButton*(hwnd: HWND; iButton: INT;
                            lpButton: ptr TBBUTTON): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TB_INSERTBUTTON,
    cast[WPARAM](iButton), cast[LPARAM](lpButton)))

proc Toolbar_DeleteButton*(hwnd: HWND; iButton: INT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TB_DELETEBUTTON,
    cast[WPARAM](iButton), 0))

proc Toolbar_GetButton*(hwnd: HWND; iButton: INT;
                         lpButton: ptr TBBUTTON): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TB_GETBUTTON,
    cast[WPARAM](iButton), cast[LPARAM](lpButton)))

proc Toolbar_GetButtonInfo*(hwnd: HWND; idCommand: INT;
                             lptbbi: ptr TBBUTTONINFOW): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, TB_GETBUTTONINFOW,
    cast[WPARAM](idCommand), cast[LPARAM](lptbbi)))

proc Toolbar_SetButtonInfo*(hwnd: HWND; idCommand: INT;
                             lptbbi: ptr TBBUTTONINFOW): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TB_SETBUTTONINFOW,
    cast[WPARAM](idCommand), cast[LPARAM](lptbbi)))

proc Toolbar_GetButtonText*(hwnd: HWND; idCommand: INT;
                             lpszText: LPWSTR): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, TB_GETBUTTONTEXTW,
    cast[WPARAM](idCommand), cast[LPARAM](lpszText)))

proc Toolbar_GetItemRect*(hwnd: HWND; iButton: INT;
                           lpRect: ptr RECT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TB_GETITEMRECT,
    cast[WPARAM](iButton), cast[LPARAM](lpRect)))

proc Toolbar_GetRect*(hwnd: HWND; idCommand: INT;
                       lpRect: ptr RECT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TB_GETRECT,
    cast[WPARAM](idCommand), cast[LPARAM](lpRect)))

proc Toolbar_EnableButton*(hwnd: HWND; idCommand: INT;
                            fEnable: BOOL): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TB_ENABLEBUTTON,
    cast[WPARAM](idCommand), cast[LPARAM](MAKELONG(fEnable.WORD, 0))))

proc Toolbar_CheckButton*(hwnd: HWND; idCommand: INT;
                           fCheck: BOOL): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TB_CHECKBUTTON,
    cast[WPARAM](idCommand), cast[LPARAM](MAKELONG(fCheck.WORD, 0))))

proc Toolbar_PressButton*(hwnd: HWND; idCommand: INT;
                           fPress: BOOL): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TB_PRESSBUTTON,
    cast[WPARAM](idCommand), cast[LPARAM](MAKELONG(fPress.WORD, 0))))

proc Toolbar_IsButtonEnabled*(hwnd: HWND; idCommand: INT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TB_ISBUTTONENABLED,
    cast[WPARAM](idCommand), 0))

proc Toolbar_IsButtonChecked*(hwnd: HWND; idCommand: INT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TB_ISBUTTONCHECKED,
    cast[WPARAM](idCommand), 0))

proc Toolbar_IsButtonPressed*(hwnd: HWND; idCommand: INT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TB_ISBUTTONPRESSED,
    cast[WPARAM](idCommand), 0))

proc Toolbar_IsButtonHidden*(hwnd: HWND; idCommand: INT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TB_ISBUTTONHIDDEN,
    cast[WPARAM](idCommand), 0))

proc Toolbar_HideButton*(hwnd: HWND; idCommand: INT;
                          fHide: BOOL): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TB_HIDEBUTTON,
    cast[WPARAM](idCommand), cast[LPARAM](MAKELONG(fHide.WORD, 0))))

proc Toolbar_SetState*(hwnd: HWND; idCommand: INT;
                        lState: DWORD): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TB_SETSTATE,
    cast[WPARAM](idCommand), cast[LPARAM](MAKELONG(lState.WORD, 0))))

proc Toolbar_GetState*(hwnd: HWND; idCommand: INT): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, TB_GETSTATE,
    cast[WPARAM](idCommand), 0))

proc Toolbar_SetImageList*(hwnd: HWND; iImageList: INT;
                            himl: HIMAGELIST): HIMAGELIST {.inline.} =
  cast[HIMAGELIST](SendMessageW(hwnd, TB_SETIMAGELIST,
    cast[WPARAM](iImageList), cast[LPARAM](himl)))

proc Toolbar_GetImageList*(hwnd: HWND): HIMAGELIST {.inline.} =
  cast[HIMAGELIST](SendMessageW(hwnd, TB_GETIMAGELIST, 0, 0))

proc Toolbar_SetDisabledImageList*(hwnd: HWND;
                                    himl: HIMAGELIST): HIMAGELIST {.inline.} =
  cast[HIMAGELIST](SendMessageW(hwnd, TB_SETDISABLEDIMAGELIST,
    0, cast[LPARAM](himl)))

proc Toolbar_SetHotImageList*(hwnd: HWND;
                               himl: HIMAGELIST): HIMAGELIST {.inline.} =
  cast[HIMAGELIST](SendMessageW(hwnd, TB_SETHOTIMAGELIST,
    0, cast[LPARAM](himl)))

proc Toolbar_AutoSize*(hwnd: HWND) {.inline.} =
  discard SendMessageW(hwnd, TB_AUTOSIZE, 0, 0)

proc Toolbar_SetButtonSize*(hwnd: HWND; cx, cy: INT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TB_SETBUTTONSIZE,
    0, cast[LPARAM](MAKELONG(cx.WORD, cy.WORD))))

proc Toolbar_SetBitmapSize*(hwnd: HWND; cx, cy: INT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TB_SETBITMAPSIZE,
    0, cast[LPARAM](MAKELONG(cx.WORD, cy.WORD))))

proc Toolbar_GetMaxSize*(hwnd: HWND; pSize: ptr SIZE): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TB_GETMAXSIZE,
    0, cast[LPARAM](pSize)))

proc Toolbar_GetPadding*(hwnd: HWND): DWORD {.inline.} =
  cast[DWORD](SendMessageW(hwnd, TB_GETPADDING, 0, 0))

proc Toolbar_SetPadding*(hwnd: HWND; cx, cy: INT): DWORD {.inline.} =
  cast[DWORD](SendMessageW(hwnd, TB_SETPADDING,
    0, cast[LPARAM](MAKELONG(cx.WORD, cy.WORD))))

proc Toolbar_SetTooltips*(hwnd, hwndTT: HWND) {.inline.} =
  discard SendMessageW(hwnd, TB_SETTOOLTIPS,
    cast[WPARAM](hwndTT), 0)

proc Toolbar_GetTooltips*(hwnd: HWND): HWND {.inline.} =
  cast[HWND](SendMessageW(hwnd, TB_GETTOOLTIPS, 0, 0))

proc Toolbar_SetRows*(hwnd: HWND; nRows: INT; fLarger: BOOL;
                       lprc: ptr RECT) {.inline.} =
  discard SendMessageW(hwnd, TB_SETROWS,
    cast[WPARAM](MAKELONG(nRows.WORD, fLarger.WORD)),
    cast[LPARAM](lprc))

proc Toolbar_GetRows*(hwnd: HWND): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, TB_GETROWS, 0, 0))

proc Toolbar_CommandToIndex*(hwnd: HWND; idCommand: INT): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, TB_COMMANDTOINDEX,
    cast[WPARAM](idCommand), 0))

proc Toolbar_LoadImages*(hwnd: HWND; wBitmapID: INT;
                          hInst: HINSTANCE): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, TB_LOADIMAGES,
    cast[WPARAM](wBitmapID), cast[LPARAM](hInst)))

# ============================================================
# StatusBar
# ============================================================

proc StatusBar_SetText*(hwnd: HWND; iPart: INT;
                         pszText: LPCWSTR): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, SB_SETTEXTW,
    cast[WPARAM](iPart), cast[LPARAM](pszText)))

proc StatusBar_GetText*(hwnd: HWND; iPart: INT;
                         pszText: LPWSTR): DWORD {.inline.} =
  cast[DWORD](SendMessageW(hwnd, SB_GETTEXTW,
    cast[WPARAM](iPart), cast[LPARAM](pszText)))

proc StatusBar_GetTextLength*(hwnd: HWND; iPart: INT): DWORD {.inline.} =
  cast[DWORD](SendMessageW(hwnd, SB_GETTEXTLENGTHW,
    cast[WPARAM](iPart), 0))

proc StatusBar_SetParts*(hwnd: HWND; nParts: INT;
                          aWidths: ptr INT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, SB_SETPARTS,
    cast[WPARAM](nParts), cast[LPARAM](aWidths)))

proc StatusBar_GetParts*(hwnd: HWND; nParts: INT;
                          aWidths: ptr INT): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, SB_GETPARTS,
    cast[WPARAM](nParts), cast[LPARAM](aWidths)))

proc StatusBar_GetBorders*(hwnd: HWND; aBorders: ptr INT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, SB_GETBORDERS,
    0, cast[LPARAM](aBorders)))

proc StatusBar_SetMinHeight*(hwnd: HWND; nMin: INT) {.inline.} =
  discard SendMessageW(hwnd, SB_SETMINHEIGHT, cast[WPARAM](nMin), 0)

proc StatusBar_Simple*(hwnd: HWND; fSimple: BOOL): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, SB_SIMPLE, cast[WPARAM](fSimple), 0))

proc StatusBar_GetRect*(hwnd: HWND; iPart: INT;
                         lprc: ptr RECT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, SB_GETRECT,
    cast[WPARAM](iPart), cast[LPARAM](lprc)))

proc StatusBar_SetIcon*(hwnd: HWND; iPart: INT;
                         hIcon: HICON): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, SB_SETICON,
    cast[WPARAM](iPart), cast[LPARAM](hIcon)))

proc StatusBar_GetIcon*(hwnd: HWND; iPart: INT): HICON {.inline.} =
  cast[HICON](SendMessageW(hwnd, SB_GETICON,
    cast[WPARAM](iPart), 0))

proc StatusBar_SetTipText*(hwnd: HWND; iPart: INT;
                            pszTipText: LPCWSTR) {.inline.} =
  discard SendMessageW(hwnd, SB_SETTIPTEXTW,
    cast[WPARAM](iPart), cast[LPARAM](pszTipText))

proc StatusBar_GetTipText*(hwnd: HWND; iPart: INT;
                            pszTipText: LPWSTR; cchTipText: INT) {.inline.} =
  discard SendMessageW(hwnd, SB_GETTIPTEXTW,
    cast[WPARAM](MAKELONG(iPart.WORD, cchTipText.WORD)),
    cast[LPARAM](pszTipText))

# ============================================================
# ProgressBar
# ============================================================

proc ProgressBar_SetRange*(hwnd: HWND; nMinRange, nMaxRange: INT) {.inline.} =
  discard SendMessageW(hwnd, PBM_SETRANGE,
    0, cast[LPARAM](MAKELONG(nMinRange.WORD, nMaxRange.WORD)))

proc ProgressBar_SetRange32*(hwnd: HWND; nMinRange, nMaxRange: INT) {.inline.} =
  discard SendMessageW(hwnd, PBM_SETRANGE32,
    cast[WPARAM](nMinRange), cast[LPARAM](nMaxRange))

proc ProgressBar_GetRange*(hwnd: HWND; fWhichLimit: BOOL;
                            ppbrange: ptr PBRANGE): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, PBM_GETRANGE,
    cast[WPARAM](fWhichLimit), cast[LPARAM](ppbrange)))

proc ProgressBar_SetPos*(hwnd: HWND; nNewPos: INT): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, PBM_SETPOS, cast[WPARAM](nNewPos), 0))

proc ProgressBar_DeltaPos*(hwnd: HWND; nIncrement: INT): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, PBM_DELTAPOS,
    cast[WPARAM](nIncrement), 0))

proc ProgressBar_GetPos*(hwnd: HWND): UINT {.inline.} =
  cast[UINT](SendMessageW(hwnd, PBM_GETPOS, 0, 0))

proc ProgressBar_SetStep*(hwnd: HWND; nStepInc: INT): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, PBM_SETSTEP,
    cast[WPARAM](nStepInc), 0))

proc ProgressBar_StepIt*(hwnd: HWND): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, PBM_STEPIT, 0, 0))

proc ProgressBar_SetBarColor*(hwnd: HWND; clrBar: COLORREF): COLORREF {.inline.} =
  cast[COLORREF](SendMessageW(hwnd, PBM_SETBARCOLOR,
    0, cast[LPARAM](clrBar)))

proc ProgressBar_SetBkColor*(hwnd: HWND; clrBk: COLORREF): COLORREF {.inline.} =
  cast[COLORREF](SendMessageW(hwnd, PBM_SETBKCOLOR,
    0, cast[LPARAM](clrBk)))

proc ProgressBar_SetState*(hwnd: HWND; iState: INT): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, PBM_SETSTATE,
    cast[WPARAM](iState), 0))

proc ProgressBar_GetState*(hwnd: HWND): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, PBM_GETSTATE, 0, 0))

proc ProgressBar_SetMarquee*(hwnd: HWND; fMarquee: BOOL;
                              uTime: UINT) {.inline.} =
  discard SendMessageW(hwnd, PBM_SETMARQUEE,
    cast[WPARAM](fMarquee), cast[LPARAM](uTime))

# ============================================================
# TrackBar (Slider)
# ============================================================

proc TrackBar_GetPos*(hwnd: HWND): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, TBM_GETPOS, 0, 0))

proc TrackBar_SetPos*(hwnd: HWND; fRedraw: BOOL; lPos: INT) {.inline.} =
  discard SendMessageW(hwnd, TBM_SETPOS,
    cast[WPARAM](fRedraw), cast[LPARAM](lPos))

proc TrackBar_SetRange*(hwnd: HWND; fRedraw: BOOL;
                         lMin, lMax: INT) {.inline.} =
  discard SendMessageW(hwnd, TBM_SETRANGE,
    cast[WPARAM](fRedraw),
    cast[LPARAM](MAKELONG(lMin.WORD, lMax.WORD)))

proc TrackBar_SetRangeMin*(hwnd: HWND; fRedraw: BOOL;
                            lMin: INT) {.inline.} =
  discard SendMessageW(hwnd, TBM_SETRANGEMIN,
    cast[WPARAM](fRedraw), cast[LPARAM](lMin))

proc TrackBar_SetRangeMax*(hwnd: HWND; fRedraw: BOOL;
                            lMax: INT) {.inline.} =
  discard SendMessageW(hwnd, TBM_SETRANGEMAX,
    cast[WPARAM](fRedraw), cast[LPARAM](lMax))

proc TrackBar_GetRangeMin*(hwnd: HWND): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, TBM_GETRANGEMIN, 0, 0))

proc TrackBar_GetRangeMax*(hwnd: HWND): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, TBM_GETRANGEMAX, 0, 0))

proc TrackBar_SetTic*(hwnd: HWND; lPos: INT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TBM_SETTIC,
    0, cast[LPARAM](lPos)))

proc TrackBar_GetTic*(hwnd: HWND; iTic: INT): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, TBM_GETTIC, cast[WPARAM](iTic), 0))

proc TrackBar_GetTicPos*(hwnd: HWND; iTic: INT): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, TBM_GETTICPOS,
    cast[WPARAM](iTic), 0))

proc TrackBar_GetNumTics*(hwnd: HWND): DWORD {.inline.} =
  cast[DWORD](SendMessageW(hwnd, TBM_GETNUMTICS, 0, 0))

proc TrackBar_ClearTics*(hwnd: HWND; fRedraw: BOOL) {.inline.} =
  discard SendMessageW(hwnd, TBM_CLEARTICS,
    cast[WPARAM](fRedraw), 0)

proc TrackBar_SetSel*(hwnd: HWND; fRedraw: BOOL;
                       lStart, lEnd: INT) {.inline.} =
  discard SendMessageW(hwnd, TBM_SETSEL,
    cast[WPARAM](fRedraw),
    cast[LPARAM](MAKELONG(lStart.WORD, lEnd.WORD)))

proc TrackBar_SetSelStart*(hwnd: HWND; fRedraw: BOOL;
                            l: INT) {.inline.} =
  discard SendMessageW(hwnd, TBM_SETSELSTART,
    cast[WPARAM](fRedraw), cast[LPARAM](l))

proc TrackBar_SetSelEnd*(hwnd: HWND; fRedraw: BOOL;
                          l: INT) {.inline.} =
  discard SendMessageW(hwnd, TBM_SETSELEND,
    cast[WPARAM](fRedraw), cast[LPARAM](l))

proc TrackBar_GetSelStart*(hwnd: HWND): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, TBM_GETSELSTART, 0, 0))

proc TrackBar_GetSelEnd*(hwnd: HWND): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, TBM_GETSELEND, 0, 0))

proc TrackBar_ClearSel*(hwnd: HWND; fRedraw: BOOL) {.inline.} =
  discard SendMessageW(hwnd, TBM_CLEARSEL,
    cast[WPARAM](fRedraw), 0)

proc TrackBar_SetThumbLength*(hwnd: HWND; iLength: UINT) {.inline.} =
  discard SendMessageW(hwnd, TBM_SETTHUMBLENGTH,
    cast[WPARAM](iLength), 0)

proc TrackBar_GetThumbLength*(hwnd: HWND): UINT {.inline.} =
  cast[UINT](SendMessageW(hwnd, TBM_GETTHUMBLENGTH, 0, 0))

proc TrackBar_GetThumbRect*(hwnd: HWND; prc: ptr RECT) {.inline.} =
  discard SendMessageW(hwnd, TBM_GETTHUMBRECT, 0, cast[LPARAM](prc))

proc TrackBar_GetChannelRect*(hwnd: HWND; prc: ptr RECT) {.inline.} =
  discard SendMessageW(hwnd, TBM_GETCHANNELRECT, 0, cast[LPARAM](prc))

proc TrackBar_SetLineSize*(hwnd: HWND; lLineSize: INT): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, TBM_SETLINESIZE,
    0, cast[LPARAM](lLineSize)))

proc TrackBar_GetLineSize*(hwnd: HWND): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, TBM_GETLINESIZE, 0, 0))

proc TrackBar_SetPageSize*(hwnd: HWND; lPageSize: INT): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, TBM_SETPAGESIZE,
    0, cast[LPARAM](lPageSize)))

proc TrackBar_GetPageSize*(hwnd: HWND): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, TBM_GETPAGESIZE, 0, 0))

proc TrackBar_SetTicFreq*(hwnd: HWND; wFreq: INT) {.inline.} =
  discard SendMessageW(hwnd, TBM_SETTICFREQ, cast[WPARAM](wFreq), 0)

proc TrackBar_SetTooltips*(hwnd, hwndTT: HWND) {.inline.} =
  discard SendMessageW(hwnd, TBM_SETTOOLTIPS,
    cast[WPARAM](hwndTT), 0)

proc TrackBar_GetTooltips*(hwnd: HWND): HWND {.inline.} =
  cast[HWND](SendMessageW(hwnd, TBM_GETTOOLTIPS, 0, 0))

# ============================================================
# UpDown Control
# ============================================================

proc UpDown_SetPos*(hwnd: HWND; nPos: INT): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, UDM_SETPOS, 0,
    cast[LPARAM](MAKELONG(nPos.WORD, 0))))

proc UpDown_GetPos*(hwnd: HWND): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, UDM_GETPOS, 0, 0))

proc UpDown_SetPos32*(hwnd: HWND; nPos: INT): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, UDM_SETPOS32, 0, cast[LPARAM](nPos)))

proc UpDown_GetPos32*(hwnd: HWND; pnPos: ptr INT): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, UDM_GETPOS32, 0, cast[LPARAM](pnPos)))

proc UpDown_SetRange*(hwnd: HWND; nLower, nUpper: INT) {.inline.} =
  discard SendMessageW(hwnd, UDM_SETRANGE, 0,
    cast[LPARAM](MAKELONG(nUpper.WORD, nLower.WORD)))

proc UpDown_GetRange*(hwnd: HWND; pLower, pUpper: ptr INT) {.inline.} =
  discard SendMessageW(hwnd, UDM_GETRANGE, 0,
    cast[LPARAM](MAKELONG(cast[WORD](pUpper), cast[WORD](pLower))))

proc UpDown_SetRange32*(hwnd: HWND; nLower, nUpper: INT) {.inline.} =
  discard SendMessageW(hwnd, UDM_SETRANGE32,
    cast[WPARAM](nLower), cast[LPARAM](nUpper))

proc UpDown_GetRange32*(hwnd: HWND; pLow, pHigh: ptr INT) {.inline.} =
  discard SendMessageW(hwnd, UDM_GETRANGE32,
    cast[WPARAM](pLow), cast[LPARAM](pHigh))

proc UpDown_SetAccel*(hwnd: HWND; nAccels: UINT;
                       aAccels: ptr UDACCEL): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, UDM_SETACCEL,
    cast[WPARAM](nAccels), cast[LPARAM](aAccels)))

proc UpDown_GetAccel*(hwnd: HWND; nAccels: UINT;
                       aAccels: ptr UDACCEL): UINT {.inline.} =
  cast[UINT](SendMessageW(hwnd, UDM_GETACCEL,
    cast[WPARAM](nAccels), cast[LPARAM](aAccels)))

proc UpDown_SetBase*(hwnd: HWND; nBase: INT): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, UDM_SETBASE, cast[WPARAM](nBase), 0))

proc UpDown_GetBase*(hwnd: HWND): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, UDM_GETBASE, 0, 0))

proc UpDown_SetBuddy*(hwnd: HWND; hwndBuddy: HWND): HWND {.inline.} =
  cast[HWND](SendMessageW(hwnd, UDM_SETBUDDY,
    cast[WPARAM](hwndBuddy), 0))

proc UpDown_GetBuddy*(hwnd: HWND): HWND {.inline.} =
  cast[HWND](SendMessageW(hwnd, UDM_GETBUDDY, 0, 0))

# ============================================================
# Tooltip
# ============================================================

proc Tooltip_AddTool*(hwnd: HWND; lpti: ptr TOOLINFOW): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TTM_ADDTOOLW,
    0, cast[LPARAM](lpti)))

proc Tooltip_DelTool*(hwnd: HWND; lpti: ptr TOOLINFOW) {.inline.} =
  discard SendMessageW(hwnd, TTM_DELTOOLW,
    0, cast[LPARAM](lpti))

proc Tooltip_UpdateTipText*(hwnd: HWND; lpti: ptr TOOLINFOW) {.inline.} =
  discard SendMessageW(hwnd, TTM_UPDATETIPTEXTW,
    0, cast[LPARAM](lpti))

proc Tooltip_GetToolInfo*(hwnd: HWND; lpti: ptr TOOLINFOW): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TTM_GETTOOLINFOW,
    0, cast[LPARAM](lpti)))

proc Tooltip_SetToolInfo*(hwnd: HWND; lpti: ptr TOOLINFOW) {.inline.} =
  discard SendMessageW(hwnd, TTM_SETTOOLINFOW,
    0, cast[LPARAM](lpti))

proc Tooltip_HitTest*(hwnd: HWND; lpht: ptr TTHITTESTINFOW): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, TTM_HITTESTW,
    0, cast[LPARAM](lpht)))

proc Tooltip_GetText*(hwnd: HWND; lpti: ptr TOOLINFOW) {.inline.} =
  discard SendMessageW(hwnd, TTM_GETTEXTW,
    0, cast[LPARAM](lpti))

proc Tooltip_GetToolCount*(hwnd: HWND): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, TTM_GETTOOLCOUNT, 0, 0))

proc Tooltip_Activate*(hwnd: HWND; fActivate: BOOL) {.inline.} =
  discard SendMessageW(hwnd, TTM_ACTIVATE, cast[WPARAM](fActivate), 0)

proc Tooltip_SetDelayTime*(hwnd: HWND; iDelay: INT; iTime: INT) {.inline.} =
  discard SendMessageW(hwnd, TTM_SETDELAYTIME,
    cast[WPARAM](iDelay), cast[LPARAM](MAKELONG(iTime.WORD, 0)))

proc Tooltip_GetDelayTime*(hwnd: HWND; iDelay: INT): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, TTM_GETDELAYTIME,
    cast[WPARAM](iDelay), 0))

proc Tooltip_SetMaxTipWidth*(hwnd: HWND; iWidth: INT): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, TTM_SETMAXTIPWIDTH,
    0, cast[LPARAM](iWidth)))

proc Tooltip_GetMaxTipWidth*(hwnd: HWND): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, TTM_GETMAXTIPWIDTH, 0, 0))

proc Tooltip_SetTipBkColor*(hwnd: HWND; clr: COLORREF) {.inline.} =
  discard SendMessageW(hwnd, TTM_SETTIPBKCOLOR,
    cast[WPARAM](clr), 0)

proc Tooltip_SetTipTextColor*(hwnd: HWND; clr: COLORREF) {.inline.} =
  discard SendMessageW(hwnd, TTM_SETTIPTEXTCOLOR,
    cast[WPARAM](clr), 0)

proc Tooltip_Pop*(hwnd: HWND) {.inline.} =
  discard SendMessageW(hwnd, TTM_POP, 0, 0)

proc Tooltip_Popup*(hwnd: HWND) {.inline.} =
  discard SendMessageW(hwnd, TTM_POPUP, 0, 0)

proc Tooltip_Update*(hwnd: HWND) {.inline.} =
  discard SendMessageW(hwnd, TTM_UPDATE, 0, 0)

proc Tooltip_SetWindowTheme*(hwnd: HWND; pszSubAppName: LPCWSTR) {.inline.} =
  discard SendMessageW(hwnd, TTM_SETWINDOWTHEME,
    0, cast[LPARAM](pszSubAppName))

proc Tooltip_SetMargin*(hwnd: HWND; lptrc: ptr RECT) {.inline.} =
  discard SendMessageW(hwnd, TTM_SETMARGIN,
    0, cast[LPARAM](lptrc))

proc Tooltip_GetMargin*(hwnd: HWND; lptrc: ptr RECT) {.inline.} =
  discard SendMessageW(hwnd, TTM_GETMARGIN,
    0, cast[LPARAM](lptrc))

# ============================================================
# Month Calendar
# ============================================================

proc MonthCal_GetCurSel*(hwnd: HWND; pst: ptr SYSTEMTIME): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, MCM_GETCURSEL,
    0, cast[LPARAM](pst)))

proc MonthCal_SetCurSel*(hwnd: HWND; pst: ptr SYSTEMTIME): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, MCM_SETCURSEL,
    0, cast[LPARAM](pst)))

proc MonthCal_GetMaxSelCount*(hwnd: HWND): DWORD {.inline.} =
  cast[DWORD](SendMessageW(hwnd, MCM_GETMAXSELCOUNT, 0, 0))

proc MonthCal_SetMaxSelCount*(hwnd: HWND; n: UINT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, MCM_SETMAXSELCOUNT,
    cast[WPARAM](n), 0))

proc MonthCal_GetSelRange*(hwnd: HWND; rgst: ptr SYSTEMTIME): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, MCM_GETSELRANGE,
    0, cast[LPARAM](rgst)))

proc MonthCal_SetSelRange*(hwnd: HWND; rgst: ptr SYSTEMTIME): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, MCM_SETSELRANGE,
    0, cast[LPARAM](rgst)))

proc MonthCal_GetMonthRange*(hwnd: HWND; gmr: DWORD;
                              rgst: ptr SYSTEMTIME): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, MCM_GETMONTHRANGE,
    cast[WPARAM](gmr), cast[LPARAM](rgst)))

proc MonthCal_SetDayState*(hwnd: HWND; cbds: INT;
                            rgds: ptr MONTHDAYSTATE): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, MCM_SETDAYSTATE,
    cast[WPARAM](cbds), cast[LPARAM](rgds)))

proc MonthCal_GetMinReqRect*(hwnd: HWND; prc: ptr RECT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, MCM_GETMINREQRECT,
    0, cast[LPARAM](prc)))

proc MonthCal_SetColor*(hwnd: HWND; iColor: INT;
                         clr: COLORREF): COLORREF {.inline.} =
  cast[COLORREF](SendMessageW(hwnd, MCM_SETCOLOR,
    cast[WPARAM](iColor), cast[LPARAM](clr)))

proc MonthCal_GetColor*(hwnd: HWND; iColor: INT): COLORREF {.inline.} =
  cast[COLORREF](SendMessageW(hwnd, MCM_GETCOLOR,
    cast[WPARAM](iColor), 0))

proc MonthCal_GetRange*(hwnd: HWND; rgst: ptr SYSTEMTIME): DWORD {.inline.} =
  cast[DWORD](SendMessageW(hwnd, MCM_GETRANGE,
    0, cast[LPARAM](rgst)))

proc MonthCal_SetRange*(hwnd: HWND; gdtr: DWORD;
                         rgst: ptr SYSTEMTIME): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, MCM_SETRANGE,
    cast[WPARAM](gdtr), cast[LPARAM](rgst)))

proc MonthCal_GetFirstDayOfWeek*(hwnd: HWND): DWORD {.inline.} =
  cast[DWORD](SendMessageW(hwnd, MCM_GETFIRSTDAYOFWEEK, 0, 0))

proc MonthCal_SetFirstDayOfWeek*(hwnd: HWND;
                                   iDay: INT): DWORD {.inline.} =
  cast[DWORD](SendMessageW(hwnd, MCM_SETFIRSTDAYOFWEEK,
    0, cast[LPARAM](iDay)))

proc MonthCal_GetToday*(hwnd: HWND; pst: ptr SYSTEMTIME): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, MCM_GETTODAY,
    0, cast[LPARAM](pst)))

proc MonthCal_SetToday*(hwnd: HWND; pst: ptr SYSTEMTIME) {.inline.} =
  discard SendMessageW(hwnd, MCM_SETTODAY,
    0, cast[LPARAM](pst))

proc MonthCal_HitTest*(hwnd: HWND; pmchit: ptr MCHITTESTINFO): DWORD {.inline.} =
  cast[DWORD](SendMessageW(hwnd, MCM_HITTEST,
    0, cast[LPARAM](pmchit)))

# ============================================================
# DateTime Picker
# ============================================================

proc DateTimePick_GetSystemtime*(hwnd: HWND;
                                  lpSysTime: ptr SYSTEMTIME): DWORD {.inline.} =
  cast[DWORD](SendMessageW(hwnd, DTM_GETSYSTEMTIME,
    0, cast[LPARAM](lpSysTime)))

proc DateTimePick_SetSystemtime*(hwnd: HWND; gd: DWORD;
                                  lpSysTime: ptr SYSTEMTIME): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, DTM_SETSYSTEMTIME,
    cast[WPARAM](gd), cast[LPARAM](lpSysTime)))

proc DateTimePick_GetRange*(hwnd: HWND;
                             lpSysTimeArray: ptr SYSTEMTIME): DWORD {.inline.} =
  cast[DWORD](SendMessageW(hwnd, DTM_GETRANGE,
    0, cast[LPARAM](lpSysTimeArray)))

proc DateTimePick_SetRange*(hwnd: HWND; gdtr: DWORD;
                             lpSysTimeArray: ptr SYSTEMTIME): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, DTM_SETRANGE,
    cast[WPARAM](gdtr), cast[LPARAM](lpSysTimeArray)))

proc DateTimePick_SetFormat*(hwnd: HWND;
                              sz: LPCWSTR): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, DTM_SETFORMATW,
    0, cast[LPARAM](sz)))

proc DateTimePick_SetMonthCalColor*(hwnd: HWND; iColor: INT;
                                     clr: COLORREF): COLORREF {.inline.} =
  cast[COLORREF](SendMessageW(hwnd, DTM_SETMCCOLOR,
    cast[WPARAM](iColor), cast[LPARAM](clr)))

proc DateTimePick_GetMonthCalColor*(hwnd: HWND;
                                     iColor: INT): COLORREF {.inline.} =
  cast[COLORREF](SendMessageW(hwnd, DTM_GETMCCOLOR,
    cast[WPARAM](iColor), 0))

proc DateTimePick_GetMonthCal*(hwnd: HWND): HWND {.inline.} =
  cast[HWND](SendMessageW(hwnd, DTM_GETMONTHCAL, 0, 0))

proc DateTimePick_SetMonthCalFont*(hwnd: HWND; hfont: HFONT;
                                    fRedraw: BOOL) {.inline.} =
  discard SendMessageW(hwnd, DTM_SETMCFONT,
    cast[WPARAM](hfont), cast[LPARAM](fRedraw))

proc DateTimePick_GetMonthCalFont*(hwnd: HWND): HFONT {.inline.} =
  cast[HFONT](SendMessageW(hwnd, DTM_GETMCFONT, 0, 0))

proc DateTimePick_SetMonthCalStyle*(hwnd: HWND;
                                     dwStyle: DWORD): DWORD {.inline.} =
  cast[DWORD](SendMessageW(hwnd, DTM_SETMCSTYLE,
    0, cast[LPARAM](dwStyle)))

proc DateTimePick_GetMonthCalStyle*(hwnd: HWND): DWORD {.inline.} =
  cast[DWORD](SendMessageW(hwnd, DTM_GETMCSTYLE, 0, 0))

proc DateTimePick_CloseMonthCal*(hwnd: HWND) {.inline.} =
  discard SendMessageW(hwnd, DTM_CLOSEMONTHCAL, 0, 0)

# ============================================================
# IP Address control
# ============================================================

proc IPAddress_ClearAddress*(hwnd: HWND) {.inline.} =
  discard SendMessageW(hwnd, IPM_CLEARADDRESS, 0, 0)

proc IPAddress_SetAddress*(hwnd: HWND; dwAddr: DWORD) {.inline.} =
  discard SendMessageW(hwnd, IPM_SETADDRESS,
    0, cast[LPARAM](dwAddr))

proc IPAddress_GetAddress*(hwnd: HWND;
                            pdwAddr: ptr DWORD): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, IPM_GETADDRESS,
    0, cast[LPARAM](pdwAddr)))

proc IPAddress_SetRange*(hwnd: HWND; nField: INT;
                          wRange: WORD) {.inline.} =
  discard SendMessageW(hwnd, IPM_SETRANGE,
    cast[WPARAM](nField), cast[LPARAM](wRange))

proc IPAddress_SetFocus*(hwnd: HWND; nField: INT) {.inline.} =
  discard SendMessageW(hwnd, IPM_SETFOCUS,
    cast[WPARAM](nField), 0)

proc IPAddress_IsBlank*(hwnd: HWND): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, IPM_ISBLANK, 0, 0))

# ============================================================
# ReBar
# ============================================================

proc ReBar_InsertBand*(hwnd: HWND; uIndex: UINT;
                        lprbbi: ptr REBARBANDINFOW): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, RB_INSERTBANDW,
    cast[WPARAM](uIndex), cast[LPARAM](lprbbi)))

proc ReBar_DeleteBand*(hwnd: HWND; uBand: UINT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, RB_DELETEBAND,
    cast[WPARAM](uBand), 0))

proc ReBar_GetBandCount*(hwnd: HWND): UINT {.inline.} =
  cast[UINT](SendMessageW(hwnd, RB_GETBANDCOUNT, 0, 0))

proc ReBar_GetBandInfo*(hwnd: HWND; uBand: UINT;
                         lprbbi: ptr REBARBANDINFOW): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, RB_GETBANDINFOW,
    cast[WPARAM](uBand), cast[LPARAM](lprbbi)))

proc ReBar_SetBandInfo*(hwnd: HWND; uBand: UINT;
                         lprbbi: ptr REBARBANDINFOW): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, RB_SETBANDINFOW,
    cast[WPARAM](uBand), cast[LPARAM](lprbbi)))

proc ReBar_SetBarInfo*(hwnd: HWND;
                        lprbi: ptr REBARINFO): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, RB_SETBARINFO,
    0, cast[LPARAM](lprbi)))

proc ReBar_GetBarHeight*(hwnd: HWND): UINT {.inline.} =
  cast[UINT](SendMessageW(hwnd, RB_GETBARHEIGHT, 0, 0))

proc ReBar_GetRect*(hwnd: HWND; uBand: UINT;
                    lprc: ptr RECT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, RB_GETRECT,
    cast[WPARAM](uBand), cast[LPARAM](lprc)))

proc ReBar_HitTest*(hwnd: HWND; lprbht: ptr RBHITTESTINFO): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, RB_HITTEST,
    0, cast[LPARAM](lprbht)))

proc ReBar_IdToIndex*(hwnd: HWND; uBandID: UINT): UINT {.inline.} =
  cast[UINT](SendMessageW(hwnd, RB_IDTOINDEX,
    cast[WPARAM](uBandID), 0))

proc ReBar_GetRowCount*(hwnd: HWND): UINT {.inline.} =
  cast[UINT](SendMessageW(hwnd, RB_GETROWCOUNT, 0, 0))

proc ReBar_GetRowHeight*(hwnd: HWND; uRow: UINT): UINT {.inline.} =
  cast[UINT](SendMessageW(hwnd, RB_GETROWHEIGHT,
    cast[WPARAM](uRow), 0))

proc ReBar_MinimizeBand*(hwnd: HWND; uBand: UINT) {.inline.} =
  discard SendMessageW(hwnd, RB_MINIMIZEBAND,
    cast[WPARAM](uBand), 0)

proc ReBar_MaximizeBand*(hwnd: HWND; uBand: UINT;
                          fIdeal: BOOL) {.inline.} =
  discard SendMessageW(hwnd, RB_MAXIMIZEBAND,
    cast[WPARAM](uBand), cast[LPARAM](fIdeal))

proc ReBar_MoveBand*(hwnd: HWND; iFrom, iTo: UINT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, RB_MOVEBAND,
    cast[WPARAM](iFrom), cast[LPARAM](iTo)))

proc ReBar_ShowBand*(hwnd: HWND; uBand: UINT;
                     fShow: BOOL): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, RB_SHOWBAND,
    cast[WPARAM](uBand), cast[LPARAM](fShow)))

proc ReBar_SizeToRect*(hwnd: HWND; lprc: ptr RECT): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, RB_SIZETORECT,
    0, cast[LPARAM](lprc)))

# ============================================================
# HotKey control
# ============================================================

proc HotKey_SetHotKey*(hwnd: HWND; wVirtKey: WORD;
                        wModifiers: WORD) {.inline.} =
  discard SendMessageW(hwnd, HKM_SETHOTKEY,
    cast[WPARAM](MAKELONG(wVirtKey, wModifiers)), 0)

proc HotKey_GetHotKey*(hwnd: HWND): DWORD {.inline.} =
  cast[DWORD](SendMessageW(hwnd, HKM_GETHOTKEY, 0, 0))

proc HotKey_SetRules*(hwnd: HWND; wInvalidComb: UINT;
                       wModifiers: UINT) {.inline.} =
  discard SendMessageW(hwnd, HKM_SETRULES,
    cast[WPARAM](wInvalidComb), cast[LPARAM](MAKELONG(wModifiers.WORD, 0)))

# ============================================================
# Pager Control
# ============================================================

proc Pager_SetChild*(hwnd: HWND; hwndChild: HWND) {.inline.} =
  discard SendMessageW(hwnd, PGM_SETCHILD,
    0, cast[LPARAM](hwndChild))

proc Pager_RecalcSize*(hwnd: HWND) {.inline.} =
  discard SendMessageW(hwnd, PGM_RECALCSIZE, 0, 0)

proc Pager_ForwardMouse*(hwnd: HWND; bForward: BOOL) {.inline.} =
  discard SendMessageW(hwnd, PGM_FORWARDMOUSE,
    cast[WPARAM](bForward), 0)

proc Pager_SetBkColor*(hwnd: HWND; clr: COLORREF): COLORREF {.inline.} =
  cast[COLORREF](SendMessageW(hwnd, PGM_SETBKCOLOR,
    0, cast[LPARAM](clr)))

proc Pager_GetBkColor*(hwnd: HWND): COLORREF {.inline.} =
  cast[COLORREF](SendMessageW(hwnd, PGM_GETBKCOLOR, 0, 0))

proc Pager_SetBorder*(hwnd: HWND; iBorder: INT): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, PGM_SETBORDER,
    0, cast[LPARAM](iBorder)))

proc Pager_GetBorder*(hwnd: HWND): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, PGM_GETBORDER, 0, 0))

proc Pager_SetPos*(hwnd: HWND; iPos: INT): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, PGM_SETPOS,
    0, cast[LPARAM](iPos)))

proc Pager_GetPos*(hwnd: HWND): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, PGM_GETPOS, 0, 0))

proc Pager_SetButtonSize*(hwnd: HWND; iSize: INT): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, PGM_SETBUTTONSIZE,
    0, cast[LPARAM](iSize)))

proc Pager_GetButtonSize*(hwnd: HWND): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, PGM_GETBUTTONSIZE, 0, 0))

proc Pager_GetButtonState*(hwnd: HWND; iButton: INT): DWORD {.inline.} =
  cast[DWORD](SendMessageW(hwnd, PGM_GETBUTTONSTATE,
    0, cast[LPARAM](iButton)))

proc Pager_GetDropTarget*(hwnd: HWND; ppdt: ptr pointer) {.inline.} =
  discard SendMessageW(hwnd, PGM_GETDROPTARGET,
    0, cast[LPARAM](ppdt))

# ============================================================
# SysLink control
# ============================================================

proc Link_SetItem*(hwnd: HWND; plitem: ptr LITEM): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, LM_SETITEM,
    0, cast[LPARAM](plitem)))

proc Link_GetItem*(hwnd: HWND; plitem: ptr LITEM): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, LM_GETITEM,
    0, cast[LPARAM](plitem)))

proc Link_HitTest*(hwnd: HWND; plhit: ptr LHITTESTINFO): BOOL {.inline.} =
  cast[BOOL](SendMessageW(hwnd, LM_HITTEST,
    0, cast[LPARAM](plhit)))

proc Link_GetIdealSize*(hwnd: HWND; cx: INT;
                         pSize: ptr SIZE): LRESULT {.inline.} =
  cast[LRESULT](SendMessageW(hwnd, LM_GETIDEALSIZE,
    cast[WPARAM](cx), cast[LPARAM](pSize)))

proc Link_GetIdealHeight*(hwnd: HWND): INT {.inline.} =
  cast[INT](SendMessageW(hwnd, LM_GETIDEALHEIGHT, 0, 0))

# ============================================================
# Window Subclassing
# ============================================================

proc SetWindowSubclass*(hwnd: HWND; pfnSubclass: SUBCLASSPROC;
                         uIdSubclass: UINT_PTR;
                         dwRefData: DWORD_PTR): BOOL
  {.comctl, importc: "SetWindowSubclass".}

proc GetWindowSubclass*(hwnd: HWND; pfnSubclass: SUBCLASSPROC;
                         uIdSubclass: UINT_PTR;
                         pdwRefData: ptr DWORD_PTR): BOOL
  {.comctl, importc: "GetWindowSubclass".}

proc RemoveWindowSubclass*(hwnd: HWND; pfnSubclass: SUBCLASSPROC;
                            uIdSubclass: UINT_PTR): BOOL
  {.comctl, importc: "RemoveWindowSubclass".}

proc DefSubclassProc*(hwnd: HWND; uMsg: UINT;
                       wParam: WPARAM; lParam: LPARAM): LRESULT
  {.comctl, importc: "DefSubclassProc".}

# ============================================================
# PropertySheet
# ============================================================

proc PropertySheetW*(lppsph: ptr PROPSHEETHEADERW): INT_PTR
  {.comctl, importc: "PropertySheetW".}

proc CreatePropertySheetPageW*(lppsp: ptr PROPSHEETPAGEW): HPROPSHEETPAGE
  {.comctl, importc: "CreatePropertySheetPageW".}

proc DestroyPropertySheetPage*(hPSPage: HPROPSHEETPAGE): BOOL
  {.comctl, importc: "DestroyPropertySheetPage".}

# ============================================================
# TaskDialog
# ============================================================

proc TaskDialog*(hwndOwner: HWND; hInstance: HINSTANCE;
                  pszWindowTitle, pszMainInstruction,
                  pszContent: LPCWSTR;
                  dwCommonButtons: TASKDIALOG_COMMON_BUTTON_FLAGS;
                  pszIcon: LPCWSTR;
                  pnButton: ptr INT): HRESULT
  {.comctl, importc: "TaskDialog".}

proc TaskDialogIndirect*(pTaskConfig: ptr TASKDIALOGCONFIG;
                          pnButton, pnRadioButton: ptr INT;
                          pfVerificationFlagChecked: ptr BOOL): HRESULT
  {.comctl, importc: "TaskDialogIndirect".}

# ============================================================
# Misc comctl32 exports
# ============================================================

proc DrawInsert*(hwndParent: HWND; hwndLB: HWND; nItem: INT)
  {.comctl, importc: "DrawInsert".}

proc LBItemFromPt*(hwndLB: HWND; pt: POINT; bAutoScroll: BOOL): INT
  {.comctl, importc: "LBItemFromPt".}

proc MakeDragList*(hwndLB: HWND): BOOL
  {.comctl, importc: "MakeDragList".}

proc CreateUpDownControl*(dwStyle: DWORD; x, y, cx, cy: INT;
                           hParent: HWND; nID: INT; hInst: HINSTANCE;
                           hBuddy: HWND; nUpper, nLower, nPos: INT): HWND
  {.comctl, importc: "CreateUpDownControl".}

proc CreateToolbarEx*(hwnd: HWND; ws: DWORD; wID: UINT;
                       nBitmaps: INT; hBMInst: HINSTANCE;
                       wBMID: UINT_PTR; lpButtons: ptr TBBUTTON;
                       iNumButtons, dxButton, dyButton,
                       dxBitmap, dyBitmap: INT;
                       uStructSize: UINT): HWND
  {.comctl, importc: "CreateToolbarEx".}

proc CreateMappedBitmap*(hInstance: HINSTANCE; idBitmap: INT_PTR;
                          wFlags: UINT; lpColorMap: ptr COLORMAP;
                          iNumMaps: INT): HBITMAP
  {.comctl, importc: "CreateMappedBitmap".}

proc DrawStatusTextW*(hDC: HDC; lprc: ptr RECT;
                       pszText: LPCWSTR; uFlags: UINT)
  {.comctl, importc: "DrawStatusTextW".}

proc CreateStatusWindowW*(style: LONG; lpszText: LPCWSTR;
                            hwndParent: HWND; wID: UINT): HWND
  {.comctl, importc: "CreateStatusWindowW".}

proc MenuHelp*(uMsg: UINT; wParam: WPARAM; lParam: LPARAM;
               hMainMenu: HMENU; hInst: HINSTANCE;
               hwndStatus: HWND; lpwIDs: ptr UINT)
  {.comctl, importc: "MenuHelp".}

proc ShowHideMenuCtl*(hWnd: HWND; uFlags: UINT_PTR; lpInfo: ptr INT): BOOL
  {.comctl, importc: "ShowHideMenuCtl".}

proc GetEffectiveClientRect*(hWnd: HWND; lprc: ptr RECT; lpInfo: ptr INT)
  {.comctl, importc: "GetEffectiveClientRect".}

proc FlatSB_EnableScrollBar*(hwnd: HWND; wSBflags, wArrows: UINT): BOOL
  {.comctl, importc: "FlatSB_EnableScrollBar".}

proc FlatSB_ShowScrollBar*(hwnd: HWND; wBar: INT; bShow: BOOL): BOOL
  {.comctl, importc: "FlatSB_ShowScrollBar".}

proc FlatSB_GetScrollRange*(hwnd: HWND; nBar: INT;
                              lpMinPos, lpMaxPos: ptr INT): BOOL
  {.comctl, importc: "FlatSB_GetScrollRange".}

proc FlatSB_GetScrollInfo*(hwnd: HWND; wBar: INT;
                             lpsi: ptr SCROLLINFO): BOOL
  {.comctl, importc: "FlatSB_GetScrollInfo".}

proc FlatSB_GetScrollPos*(hwnd: HWND; wBar: INT): INT
  {.comctl, importc: "FlatSB_GetScrollPos".}

proc FlatSB_SetScrollPos*(hwnd: HWND; wBar, nPos: INT;
                            bRedraw: BOOL): INT
  {.comctl, importc: "FlatSB_SetScrollPos".}

proc FlatSB_SetScrollRange*(hwnd: HWND; wBar, nMinPos,
                              nMaxPos: INT; bRedraw: BOOL): INT
  {.comctl, importc: "FlatSB_SetScrollRange".}

proc FlatSB_SetScrollInfo*(hwnd: HWND; wBar: INT;
                             lpsi: ptr SCROLLINFO; bRedraw: BOOL): INT
  {.comctl, importc: "FlatSB_SetScrollInfo".}

proc FlatSB_GetScrollPropPtr*(hwnd: HWND; propIndex: UINT;
                                pValue: ptr INT_PTR): BOOL
  {.comctl, importc: "FlatSB_GetScrollPropPtr".}

proc FlatSB_SetScrollProp*(hwnd: HWND; index: UINT;
                             newValue: INT_PTR; bRedraw: BOOL): BOOL
  {.comctl, importc: "FlatSB_SetScrollProp".}

proc InitializeFlatSB*(hwnd: HWND): BOOL
  {.comctl, importc: "InitializeFlatSB".}

proc UninitializeFlatSB*(hwnd: HWND): HRESULT
  {.comctl, importc: "UninitializeFlatSB".}

proc SetPathWordBreakProc*(hwndEdit: HWND; fSet: BOOL): BOOL
  {.comctl, importc: "SetPathWordBreakProc".}

proc DPA_Create*(c: INT): HDPA
  {.comctl, importc: "DPA_Create".}

proc DPA_Destroy*(hdpa: HDPA): BOOL
  {.comctl, importc: "DPA_Destroy".}

proc DPA_DeleteAllPtrs*(hdpa: HDPA): BOOL
  {.comctl, importc: "DPA_DeleteAllPtrs".}

proc DPA_GetPtrCount*(hdpa: HDPA): INT
  {.comctl, importc: "DPA_GetPtrCount".}

proc DPA_GetPtr*(hdpa: HDPA; i: INT): pointer
  {.comctl, importc: "DPA_GetPtr".}

proc DPA_InsertPtr*(hdpa: HDPA; i: INT; p: pointer): INT
  {.comctl, importc: "DPA_InsertPtr".}

proc DPA_DeletePtr*(hdpa: HDPA; i: INT): pointer
  {.comctl, importc: "DPA_DeletePtr".}

proc DPA_SetPtr*(hdpa: HDPA; i: INT; p: pointer): BOOL
  {.comctl, importc: "DPA_SetPtr".}

proc DPA_Sort*(hdpa: HDPA; pfnCmp: PFNDPACOMPARE;
               lParam: LPARAM): BOOL
  {.comctl, importc: "DPA_Sort".}

proc DPA_Search*(hdpa: HDPA; pFind: pointer; iStart: INT;
                  pfnCmp: PFNDPACOMPARE; lParam: LPARAM;
                  options: UINT): INT
  {.comctl, importc: "DPA_Search".}

proc DPA_Clone*(hdpa: HDPA; hdpaNew: HDPA): HDPA
  {.comctl, importc: "DPA_Clone".}

proc DPA_Merge*(hdpaDest: HDPA; hdpaSrc: HDPA; dwFlags: DWORD;
                pfnCmp: PFNDPACOMPARE; pfnMerge: PFNDPAMERGE;
                lParam: LPARAM): BOOL
  {.comctl, importc: "DPA_Merge".}

proc DSA_Create*(cbItem, cItemGrow: INT): HDSA
  {.comctl, importc: "DSA_Create".}

proc DSA_Destroy*(hdsa: HDSA): BOOL
  {.comctl, importc: "DSA_Destroy".}

proc DSA_GetItemCount*(hdsa: HDSA): INT
  {.comctl, importc: "DSA_GetItemCount".}

proc DSA_GetItemPtr*(hdsa: HDSA; i: INT): pointer
  {.comctl, importc: "DSA_GetItemPtr".}

proc DSA_InsertItem*(hdsa: HDSA; i: INT; pitem: pointer): INT
  {.comctl, importc: "DSA_InsertItem".}

proc DSA_DeleteItem*(hdsa: HDSA; i: INT): BOOL
  {.comctl, importc: "DSA_DeleteItem".}

proc DSA_DeleteAllItems*(hdsa: HDSA): BOOL
  {.comctl, importc: "DSA_DeleteAllItems".}

proc DSA_SetItem*(hdsa: HDSA; i: INT; pitem: pointer): BOOL
  {.comctl, importc: "DSA_SetItem".}

proc DSA_Clone*(hdsa: HDSA): HDSA
  {.comctl, importc: "DSA_Clone".}

proc Str_SetPtrW*(ppsz: ptr LPWSTR; psz: LPCWSTR): BOOL
  {.comctl, importc: "Str_SetPtrW".}

# ============================================================
# ============================================================
# Высокоуровневые вспомогательные функции
# ============================================================

proc newImageList*(cx, cy: INT; flags: UINT = ILC_COLOR32 or ILC_MASK;
                   initial: INT = 16; grow: INT = 16): HIMAGELIST =
  ## Создаёт ImageList с цветовой глубиной 32 бит и маской.
  result = ImageList_Create(cx, cy, flags, initial, grow)

proc imageListAddIcon*(himl: HIMAGELIST; hIcon: HICON): INT {.discardable.} =
  result = ImageList_ReplaceIcon(himl, -1, hIcon)

proc listViewAddColumn*(hwnd: HWND; col: INT; text: string;
                         width: INT = 100; fmt: INT = LVCFMT_LEFT): INT {.discardable.} =
  ## Добавляет колонку в ListView.
  var col2 = LVCOLUMNW()
  col2.mask    = LVCF_FMT or LVCF_WIDTH or LVCF_TEXT
  col2.fmt     = fmt
  col2.cx      = width
  var wtext    = newWideCString(text)
  col2.pszText = cast[LPWSTR](wtext[0].unsafeAddr)
  result = ListView_InsertColumn(hwnd, col, addr col2)

proc listViewAddItem*(hwnd: HWND; text: string; iItem: INT = -1;
                      iImage: INT = -1): INT {.discardable.} =
  ## Добавляет строку в ListView (возвращает индекс).
  var lvi    = LVITEMW()
  lvi.mask   = LVIF_TEXT
  lvi.iItem  = if iItem < 0: ListView_GetItemCount(hwnd) else: iItem
  var wtext  = newWideCString(text)
  lvi.pszText = cast[LPWSTR](wtext[0].unsafeAddr)
  if iImage >= 0:
    lvi.mask = lvi.mask or LVIF_IMAGE
    lvi.iImage = iImage
  result = ListView_InsertItem(hwnd, addr lvi)

proc listViewSetSubItem*(hwnd: HWND; iItem, iSubItem: INT;
                          text: string) {.discardable.} =
  ## Задаёт текст ячейки подстолбца.
  var wtext = newWideCString(text)
  ListView_SetItemText(hwnd, iItem, iSubItem, cast[LPWSTR](wtext[0].unsafeAddr))

proc listViewGetSelectedIndex*(hwnd: HWND): INT =
  ## Возвращает индекс первого выделенного элемента.
  result = ListView_GetSelectedItem(hwnd)

proc treeViewAddItem*(hwnd: HWND; parent, insertAfter: HTREEITEM;
                      text: string; iImage: INT = -1;
                      lParam: LPARAM = 0): HTREEITEM {.discardable.} =
  ## Добавляет узел в TreeView.
  var wtext = newWideCString(text)
  var tvi   = TVINSERTSTRUCTW()
  tvi.hParent      = parent
  tvi.hInsertAfter = insertAfter
  tvi.item.mask  = TVIF_TEXT or TVIF_PARAM
  tvi.item.pszText = cast[LPWSTR](wtext[0].unsafeAddr)
  tvi.item.lParam  = lParam
  if iImage >= 0:
    tvi.item.mask    = tvi.item.mask or TVIF_IMAGE or TVIF_SELECTEDIMAGE
    tvi.item.iImage  = iImage
    tvi.item.iSelectedImage = iImage
  result = TreeView_InsertItem(hwnd, addr tvi)

proc tabAddItem*(hwnd: HWND; iItem: INT; text: string;
                 lParam: LPARAM = 0): INT {.discardable.} =
  ## Добавляет вкладку в TabControl.
  var wtext   = newWideCString(text)
  var item    = TCITEMW()
  item.mask   = TCIF_TEXT or TCIF_PARAM
  item.pszText = cast[LPWSTR](wtext[0].unsafeAddr)
  item.lParam  = lParam
  result = TabCtrl_InsertItem(hwnd, iItem, addr item)

proc statusBarSetParts*(hwnd: HWND; widths: openArray[INT]) =
  ## Задаёт части статусной строки по массиву правых границ.
  var w = @widths
  discard StatusBar_SetParts(hwnd, w.len.INT, addr w[0])

proc statusBarsetText*(hwnd: HWND; part: INT; text: string) =
  ## Устанавливает текст в часть статусной строки.
  discard StatusBar_SetText(hwnd, part, newWideCString(text))

proc progressBarSet*(hwnd: HWND; pos, minVal, maxVal: INT) =
  ## Устанавливает диапазон и позицию ProgressBar за один вызов.
  ProgressBar_SetRange32(hwnd, minVal, maxVal)
  discard ProgressBar_SetPos(hwnd, pos)

proc trackBarConfigure*(hwnd: HWND; minVal, maxVal, pos: INT;
                         lineSize: INT = 1; pageSize: INT = 10) =
  ## Настраивает TrackBar.
  TrackBar_SetRange(hwnd, FALSE, minVal, maxVal)
  TrackBar_SetPos(hwnd, TRUE, pos)
  discard TrackBar_SetLineSize(hwnd, lineSize)
  discard TrackBar_SetPageSize(hwnd, pageSize)

proc tooltipAddForWindow*(hwndTT, hwnd: HWND; text: string) =
  ## Регистрирует подсказку для всего окна.
  var wtext  = newWideCString(text)
  var ti     = TOOLINFOW()
  ti.cbSize  = UINT(sizeof(TOOLINFOW))
  ti.uFlags  = TTF_SUBCLASS
  ti.hwnd    = hwnd
  ti.hinst   = nil
  ti.lpszText = cast[LPWSTR](wtext[0].unsafeAddr)
  discard GetClientRect(hwnd, addr ti.rect)
  discard Tooltip_AddTool(hwndTT, addr ti)

proc tooltipCreate*(hwndParent: HWND): HWND =
  ## Создаёт окно подсказок.
  result = CreateWindowExW(WS_EX_TOPMOST,
    newWideCString(TOOLTIPS_CLASSW), nil,
    WS_POPUP or TTS_NOPREFIX or TTS_ALWAYSTIP,
    CW_USEDEFAULT, CW_USEDEFAULT, CW_USEDEFAULT, CW_USEDEFAULT,
    hwndParent, nil, nil, nil)
  Tooltip_Activate(result, TRUE)

proc taskDialogSimple*(hwnd: HWND; title, heading, content: string;
                        buttons = TDCBF_OK_BUTTON): INT =
  ## Показывает простой TaskDialog; возвращает нажатую кнопку.
  var btn: INT
  discard TaskDialog(hwnd, nil,
    newWideCString(title),
    newWideCString(heading),
    newWideCString(content),
    buttons.TASKDIALOG_COMMON_BUTTON_FLAGS,
    nil, addr btn)
  result = btn

proc initCommonCtls*(icc: DWORD = ICC_ALL_CLASSES): bool =
  ## Инициализирует Common Controls (должна вызываться в начале программы).
  var ic = INITCOMMONCONTROLSEX(
    dwSize: DWORD(sizeof(INITCOMMONCONTROLSEX)),
    dwICC:  icc)
  result = initCommonControlsEx(addr ic) != 0




