## libWinComDlg.nim
## Максимально полная обёртка Windows Common Dialogs API
## (comdlg32.dll) для Windows 10 / Windows 11
## Часть проекта WinAPI wrapper на Nim
##
## Покрывает:
##   GetOpenFileName / GetSaveFileName   — диалоги открытия/сохранения файлов
##   ChooseColor                         — диалог выбора цвета
##   ChooseFont                          — диалог выбора шрифта
##   PrintDlg / PrintDlgEx               — диалоги печати
##   PageSetupDlg                        — параметры страницы
##   FindText / ReplaceText              — диалоги поиска и замены
##   CommDlgExtendedError                — расширенный код ошибки
##
## Зависимости: winTypes.nim (все базовые типы)

{.pragma: comdlg, dynlib: "comdlg32.dll", stdcall.}

import winTypes
import std/strutils

# ============================================================
# Типы — callback-процедуры диалогов
# ============================================================
type
  LPOFNHOOKPROC*    = proc(hwnd: HWND; uMsg: UINT; wParam: WPARAM; lParam: LPARAM): UINT_PTR {.stdcall.}
  LPCCHOOKPROC*     = proc(hwnd: HWND; uMsg: UINT; wParam: WPARAM; lParam: LPARAM): UINT_PTR {.stdcall.}
  LPCFHOOKPROC*     = proc(hwnd: HWND; uMsg: UINT; wParam: WPARAM; lParam: LPARAM): UINT_PTR {.stdcall.}
  LPPRINTHOOKPROC*  = proc(hwnd: HWND; uMsg: UINT; wParam: WPARAM; lParam: LPARAM): UINT_PTR {.stdcall.}
  LPSETUPHOOKPROC*  = proc(hwnd: HWND; uMsg: UINT; wParam: WPARAM; lParam: LPARAM): UINT_PTR {.stdcall.}
  LPPAGESETUPHOOK*  = proc(hwnd: HWND; uMsg: UINT; wParam: WPARAM; lParam: LPARAM): UINT_PTR {.stdcall.}
  LPPAGEPAINTHOOK*  = proc(hwnd: HWND; uMsg: UINT; wParam: WPARAM; lParam: LPARAM): UINT_PTR {.stdcall.}
  LPFRHOOKPROC*     = proc(hwnd: HWND; uMsg: UINT; wParam: WPARAM; lParam: LPARAM): UINT_PTR {.stdcall.}

# ============================================================
# Структура OPENFILENAMEW — GetOpenFileName / GetSaveFileName
# ============================================================
type
  OPENFILENAMEW* {.pure.} = object
    lStructSize*:       DWORD          ## sizeof(OPENFILENAMEW)
    hwndOwner*:         HWND           ## родительское окно
    hInstance*:         HINSTANCE      ## handle модуля с шаблоном диалога
    lpstrFilter*:       LPCWSTR        ## фильтры вида "Text\0*.txt\0\0"
    lpstrCustomFilter*: LPWSTR         ## буфер для пользовательского фильтра
    nMaxCustFilter*:    DWORD          ## размер lpstrCustomFilter
    nFilterIndex*:      DWORD          ## 1-based индекс активного фильтра
    lpstrFile*:         LPWSTR         ## буфер с именем файла (in/out)
    nMaxFile*:          DWORD          ## размер lpstrFile в WCHAR
    lpstrFileTitle*:    LPWSTR         ## только имя файла без пути (out)
    nMaxFileTitle*:     DWORD          ## размер lpstrFileTitle
    lpstrInitialDir*:   LPCWSTR        ## начальная папка
    lpstrTitle*:        LPCWSTR        ## заголовок диалога
    Flags*:             DWORD          ## OFN_xxx
    nFileOffset*:       WORD           ## смещение имени файла в lpstrFile
    nFileExtension*:    WORD           ## смещение расширения в lpstrFile
    lpstrDefExt*:       LPCWSTR        ## расширение по умолчанию
    lCustData*:         LPARAM         ## данные для hook-процедуры
    lpfnHook*:          LPOFNHOOKPROC  ## hook-процедура
    lpTemplateName*:    LPCWSTR        ## имя шаблона диалога
    pvReserved*:        pointer        ## зарезервировано
    dwReserved*:        DWORD          ## зарезервировано
    FlagsEx*:           DWORD          ## OFN_EX_xxx

  LPOPENFILENAMEW* = ptr OPENFILENAMEW

# ============================================================
# Структура CHOOSECOLORW_T — ChooseColor
# ============================================================
type
  CHOOSECOLORW_T* {.pure.} = object
    lStructSize*:    DWORD         ## sizeof(CHOOSECOLORW_T)
    hwndOwner*:      HWND          ## родительское окно
    hInstance*:      HWND          ## handle окна-владельца шаблона
    rgbResult*:      COLORREF      ## выбранный цвет (in/out)
    lpCustColors*:   ptr COLORREF  ## массив 16 COLORREF для заказных цветов
    Flags*:          DWORD         ## CC_xxx
    lCustData*:      LPARAM        ## данные для hook
    lpfnHook*:       LPCCHOOKPROC  ## hook-процедура
    lpTemplateName*: LPCWSTR       ## имя шаблона

  LPCHOOSECOLORW* = ptr CHOOSECOLORW_T

# ============================================================
# Структура CHOOSEFONTW_T — ChooseFont
# ============================================================
type
  CHOOSEFONTW_T* {.pure.} = object
    lStructSize*:      DWORD        ## sizeof(CHOOSEFONTW_T)
    hwndOwner*:        HWND         ## родительское окно
    hDC*:              HDC          ## контекст устройства для принтера
    lpLogFont*:        ptr LOGFONTW ## логический шрифт (in/out)
    iPointSize*:       INT          ## размер в десятых долях пункта (out)
    Flags*:            DWORD        ## CF_xxx
    rgbColors*:        COLORREF     ## цвет текста (in/out при CF_EFFECTS)
    lCustData*:        LPARAM       ## данные для hook
    lpfnHook*:         LPCFHOOKPROC ## hook-процедура
    lpTemplateName*:   LPCWSTR      ## имя шаблона
    hInstance*:        HINSTANCE    ## модуль с шаблоном
    lpszStyle*:        LPWSTR       ## стиль (in/out при CF_USESTYLE)
    nFontType*:        WORD         ## тип шрифта (out): SCREEN_FONTTYPE и т. д.
    MISSING_ALIGNMENT*: WORD        ## выравнивание
    nSizeMin*:         INT          ## минимальный размер (CF_LIMITSIZE)
    nSizeMax*:         INT          ## максимальный размер (CF_LIMITSIZE)

  LPCHOOSEFONTW* = ptr CHOOSEFONTW_T

# ============================================================
# Структуры PRINTDLGW_T / PRINTDLGEXW_T / DEVNAMES — печать
# ============================================================
type
  PRINTDLGW_T* {.pure.} = object
    lStructSize*:         DWORD           ## sizeof(PRINTDLGW_T)
    hwndOwner*:           HWND
    hDevMode*:            HGLOBAL         ## DEVMODEW (in/out)
    hDevNames*:           HGLOBAL         ## DEVNAMES  (in/out)
    hDC*:                 HDC             ## контекст принтера (out)
    Flags*:               DWORD           ## PD_xxx
    nFromPage*:           WORD            ## начальная страница
    nToPage*:             WORD            ## конечная страница
    nMinPage*:            WORD            ## минимальный номер страницы
    nMaxPage*:            WORD            ## максимальный номер страницы
    nCopies*:             WORD            ## число копий
    hInstance*:           HINSTANCE
    lCustData*:           LPARAM
    lpfnPrintHook*:       LPPRINTHOOKPROC
    lpfnSetupHook*:       LPSETUPHOOKPROC
    lpPrintTemplateName*: LPCWSTR
    lpSetupTemplateName*: LPCWSTR
    hPrintTemplate*:      HGLOBAL
    hSetupTemplate*:      HGLOBAL

  LPPRINTDLGW* = ptr PRINTDLGW_T

  DEVNAMES* {.pure.} = object
    wDriverOffset*: WORD   ## смещение имени драйвера
    wDeviceOffset*: WORD   ## смещение имени устройства
    wOutputOffset*: WORD   ## смещение имени порта вывода
    wDefault*:      WORD   ## DN_DEFAULTPRN если принтер по умолчанию

  LPDEVNAMES* = ptr DEVNAMES

  ## Диапазон страниц для PrintDlgEx
  PRINTPAGERANGE* {.pure.} = object
    nFromPage*: DWORD
    nToPage*:   DWORD

  LPPRINTPAGERANGE* = ptr PRINTPAGERANGE

  PRINTDLGEXW_T* {.pure.} = object
    lStructSize*:         DWORD
    hwndOwner*:           HWND
    hDevMode*:            HGLOBAL
    hDevNames*:           HGLOBAL
    hDC*:                 HDC
    Flags*:               DWORD           ## PD_xxx
    Flags2*:              DWORD
    ExclusionFlags*:      DWORD
    nPageRanges*:         DWORD
    nMaxPageRanges*:      DWORD
    lpPageRanges*:        LPPRINTPAGERANGE
    nMinPage*:            DWORD
    nMaxPage*:            DWORD
    nCopies*:             DWORD
    hInstance*:           HINSTANCE
    lpPrintTemplateName*: LPCWSTR
    lpCallback*:          pointer         ## IUnknown*
    nPropertyPages*:      DWORD
    lphPropertyPages*:    ptr HANDLE
    nStartPage*:          DWORD
    dwResultAction*:      DWORD           ## PD_RESULT_xxx (out)

  LPPRINTDLGEXW* = ptr PRINTDLGEXW_T

# ============================================================
# Структура PAGESETUPDLGW_T — PageSetupDlg
# ============================================================
type
  PAGESETUPDLGW_T* {.pure.} = object
    lStructSize*:        DWORD
    hwndOwner*:          HWND
    hDevMode*:           HGLOBAL
    hDevNames*:          HGLOBAL
    Flags*:              DWORD           ## PSD_xxx
    ptPaperSize*:        POINT           ## размер бумаги в 0.001 дюйма
    rtMinMargin*:        RECT            ## минимальные поля
    rtMargin*:           RECT            ## поля (in/out)
    hInstance*:          HINSTANCE
    lCustData*:          LPARAM
    lpfnPageSetupHook*:  LPPAGESETUPHOOK
    lpfnPagePaintHook*:  LPPAGEPAINTHOOK
    lpPageSetupTemplateName*: LPCWSTR
    hPageSetupTemplate*: HGLOBAL

  LPPAGESETUPDLGW* = ptr PAGESETUPDLGW_T

# ============================================================
# Структура FINDREPLACEW — FindText / ReplaceText
# ============================================================
type
  FINDREPLACEW* {.pure.} = object
    lStructSize*:      DWORD        ## sizeof(FINDREPLACEW)
    hwndOwner*:        HWND         ## родительское окно
    hInstance*:        HINSTANCE
    Flags*:            DWORD        ## FR_xxx
    lpstrFindWhat*:    LPWSTR       ## строка поиска (in/out)
    lpstrReplaceWith*: LPWSTR       ## строка замены (in/out)
    wFindWhatLen*:     WORD         ## размер буфера lpstrFindWhat
    wReplaceWithLen*:  WORD         ## размер буфера lpstrReplaceWith
    lCustData*:        LPARAM
    lpfnHook*:         LPFRHOOKPROC
    lpTemplateName*:   LPCWSTR

  LPFINDREPLACEW* = ptr FINDREPLACEW

# ============================================================
# Константы — OFN флаги (OPENFILENAMEW.Flags)
# ============================================================
const
  OFN_READONLY*                 = 0x00000001.DWORD
  OFN_OVERWRITEPROMPT*          = 0x00000002.DWORD
  OFN_HIDEREADONLY*             = 0x00000004.DWORD
  OFN_NOCHANGEDIR*              = 0x00000008.DWORD
  OFN_SHOWHELP*                 = 0x00000010.DWORD
  OFN_ENABLEHOOK*               = 0x00000020.DWORD
  OFN_ENABLETEMPLATE*           = 0x00000040.DWORD
  OFN_ENABLETEMPLATEHANDLE*     = 0x00000080.DWORD
  OFN_NOVALIDATE*               = 0x00000100.DWORD
  OFN_ALLOWMULTISELECT*         = 0x00000200.DWORD
  OFN_EXTENSIONDIFFERENT*       = 0x00000400.DWORD
  OFN_PATHMUSTEXIST*            = 0x00000800.DWORD
  OFN_FILEMUSTEXIST*            = 0x00001000.DWORD
  OFN_CREATEPROMPT*             = 0x00002000.DWORD
  OFN_SHAREAWARE*               = 0x00004000.DWORD
  OFN_NOREADONLYRETURN*         = 0x00008000.DWORD
  OFN_NOTESTFILECREATE*         = 0x00010000.DWORD
  OFN_NONETWORKBUTTON*          = 0x00020000.DWORD
  OFN_NOLONGNAMES*              = 0x00040000.DWORD
  OFN_EXPLORER*                 = 0x00080000.DWORD
  OFN_NODEREFERENCELINKS*       = 0x00100000.DWORD
  OFN_LONGNAMES*                = 0x00200000.DWORD
  OFN_ENABLEINCLUDENOTIFY*      = 0x00400000.DWORD
  OFN_ENABLESIZING*             = 0x00800000.DWORD
  OFN_DONTADDTORECENT*          = 0x02000000.DWORD
  OFN_FORCESHOWHIDDEN*          = 0x10000000.DWORD

# Расширенные флаги OFN_EX (OPENFILENAMEW.FlagsEx)
const
  OFN_EX_NOPLACESBAR*           = 0x00000001.DWORD

# Уведомления CDN (OFN Explorer hook messages)
const
  CDN_FIRST*                    = cast[UINT](-601'i32)
  CDN_LAST*                     = cast[UINT](-699'i32)
  CDN_INITDONE*                 = CDN_FIRST - 0
  CDN_SELCHANGE*                = CDN_FIRST - 1
  CDN_FOLDERCHANGE*             = CDN_FIRST - 2
  CDN_SHAREVIOLATION*           = CDN_FIRST - 3
  CDN_HELP*                     = CDN_FIRST - 4
  CDN_FILEOK*                   = CDN_FIRST - 5
  CDN_TYPECHANGE*               = CDN_FIRST - 6
  CDN_INCLUDEITEM*              = CDN_FIRST - 7

# Сообщения CDM (отправляются в диалог)
const
  CDM_FIRST*                    = WM_USER + 100
  CDM_GETSPEC*                  = CDM_FIRST + 0  ## получить имя файла без пути
  CDM_GETFILEPATH*              = CDM_FIRST + 1  ## получить полный путь
  CDM_GETFOLDERPATH*            = CDM_FIRST + 2  ## получить путь к папке
  CDM_GETFOLDERIDLIST*          = CDM_FIRST + 3  ## получить PIDL папки
  CDM_SETCONTROLTEXT*           = CDM_FIRST + 4  ## задать текст элемента
  CDM_HIDECONTROL*              = CDM_FIRST + 5  ## скрыть элемент
  CDM_SETDEFEXT*                = CDM_FIRST + 6  ## задать расширение по умолчанию

# OFN_SHAREFALLTHROUGH и коды OFN_SHARENOWARN
const
  OFN_SHAREFALLTHROUGH*         = 2.INT
  OFN_SHARENOWARN*              = 1.INT
  OFN_SHAREWARN*                = 0.INT

# ============================================================
# Константы — CC флаги (CHOOSECOLORW_T.Flags)
# ============================================================
const
  CC_RGBINIT*                   = 0x00000001.DWORD
  CC_FULLOPEN*                  = 0x00000002.DWORD
  CC_PREVENTFULLOPEN*           = 0x00000004.DWORD
  CC_SHOWHELP*                  = 0x00000008.DWORD
  CC_ENABLEHOOK*                = 0x00000010.DWORD
  CC_ENABLETEMPLATE*            = 0x00000020.DWORD
  CC_ENABLETEMPLATEHANDLE*      = 0x00000040.DWORD
  CC_SOLIDCOLOR*                = 0x00000080.DWORD
  CC_ANYCOLOR*                  = 0x00000100.DWORD

# ============================================================
# Константы — CF флаги (CHOOSEFONTW_T.Flags)
# ============================================================
const
  CF_SCREENFONTS*               = 0x00000001.DWORD
  CF_PRINTERFONTS*              = 0x00000002.DWORD
  CF_BOTH*                      = CF_SCREENFONTS or CF_PRINTERFONTS
  CF_SHOWHELP*                  = 0x00000004.DWORD
  CF_ENABLEHOOK*                = 0x00000008.DWORD
  CF_ENABLETEMPLATE*            = 0x00000010.DWORD
  CF_ENABLETEMPLATEHANDLE*      = 0x00000020.DWORD
  CF_INITTOLOGFONTSTRUCT*       = 0x00000040.DWORD
  CF_USESTYLE*                  = 0x00000080.DWORD
  CF_EFFECTS*                   = 0x00000100.DWORD
  CF_APPLY*                     = 0x00000200.DWORD
  CF_ANSIONLY*                  = 0x00000400.DWORD
  CF_SCRIPTSONLY*               = CF_ANSIONLY
  CF_NOVECTORFONTS*             = 0x00000800.DWORD
  CF_NOOEMFONTS*                = CF_NOVECTORFONTS
  CF_NOSIMULATIONS*             = 0x00001000.DWORD
  CF_LIMITSIZE*                 = 0x00002000.DWORD
  CF_FIXEDPITCHONLY*            = 0x00004000.DWORD
  CF_WYSIWYG*                   = 0x00008000.DWORD
  CF_FORCEFONTEXIST*            = 0x00010000.DWORD
  CF_SCALABLEONLY*              = 0x00020000.DWORD
  CF_TTONLY*                    = 0x00040000.DWORD
  CF_NOFACESEL*                 = 0x00080000.DWORD
  CF_NOSTYLESEL*                = 0x00100000.DWORD
  CF_NOSIZESEL*                 = 0x00200000.DWORD
  CF_SELECTSCRIPT*              = 0x00400000.DWORD
  CF_NOSCRIPTSEL*               = 0x00800000.DWORD
  CF_NOVERTFONTS*               = 0x01000000.DWORD
  CF_INACTIVEFONTS*             = 0x02000000.DWORD

# Типы шрифтов (CHOOSEFONTW_T.nFontType)
const
  SIMULATED_FONTTYPE*           = 0x8000.WORD
  PRINTER_FONTTYPE*             = 0x4000.WORD
  SCREEN_FONTTYPE*              = 0x2000.WORD
  BOLD_FONTTYPE*                = 0x0100.WORD
  ITALIC_FONTTYPE*              = 0x0200.WORD
  REGULAR_FONTTYPE*             = 0x0400.WORD
  OPENTYPE_FONTTYPE*            = 0x10000.DWORD
  TYPE1_FONTTYPE*               = 0x20000.DWORD
  DSIG_FONTTYPE*                = 0x80000.DWORD

# ============================================================
# Константы — PD флаги (PRINTDLGW_T.Flags / PRINTDLGEXW_T.Flags)
# ============================================================
const
  PD_ALLPAGES*                  = 0x00000000.DWORD
  PD_SELECTION*                 = 0x00000001.DWORD
  PD_PAGENUMS*                  = 0x00000002.DWORD
  PD_NOSELECTION*               = 0x00000004.DWORD
  PD_NOPAGENUMS*                = 0x00000008.DWORD
  PD_COLLATE*                   = 0x00000010.DWORD
  PD_PRINTTOFILE*               = 0x00000020.DWORD
  PD_PRINTSETUP*                = 0x00000040.DWORD
  PD_NOWARNING*                 = 0x00000080.DWORD
  PD_RETURNDC*                  = 0x00000100.DWORD
  PD_RETURNIC*                  = 0x00000200.DWORD
  PD_RETURNDEFAULT*             = 0x00000400.DWORD
  PD_SHOWHELP*                  = 0x00000800.DWORD
  PD_ENABLEPRINTHOOK*           = 0x00001000.DWORD
  PD_ENABLESETUPHOOK*           = 0x00002000.DWORD
  PD_ENABLEPRINTTEMPLATE*       = 0x00004000.DWORD
  PD_ENABLESETUPTEMPLATE*       = 0x00008000.DWORD
  PD_ENABLEPRINTTEMPLATEHANDLE* = 0x00010000.DWORD
  PD_ENABLESETUPTEMPLATEHANDLE* = 0x00020000.DWORD
  PD_USEDEVMODECOPIES*          = 0x00040000.DWORD
  PD_USEDEVMODECOPIESANDCOLLATE* = 0x00040000.DWORD
  PD_DISABLEPRINTTOFILE*        = 0x00080000.DWORD
  PD_HIDEPRINTTOFILE*           = 0x00100000.DWORD
  PD_NONETWORKBUTTON*           = 0x00200000.DWORD
  PD_CURRENTPAGE*               = 0x00400000.DWORD
  PD_NOCURRENTPAGE*             = 0x00800000.DWORD
  PD_EXCLUSIONFLAGS*            = 0x01000000.DWORD
  PD_USELARGETEMPLATE*          = 0x10000000.DWORD

# Результаты PrintDlgEx (dwResultAction)
const
  PD_RESULT_CANCEL*             = 0.DWORD
  PD_RESULT_PRINT*              = 1.DWORD
  PD_RESULT_APPLY*              = 2.DWORD

# Флаги исключения для PrintDlgEx (ExclusionFlags)
const
  PD_EXCL_COPIESANDCOLLATE*     = (PD_USEDEVMODECOPIESANDCOLLATE or PD_NOPAGENUMS)

# DEVNAMES.wDefault
const
  DN_DEFAULTPRN*                = 0x0001.WORD

# ============================================================
# Константы — PSD флаги (PAGESETUPDLGW_T.Flags)
# ============================================================
const
  PSD_DEFAULTMINMARGINS*        = 0x00000000.DWORD
  PSD_INWININIINTLMEASURE*      = 0x00000000.DWORD
  PSD_MINMARGINS*               = 0x00000001.DWORD
  PSD_MARGINS*                  = 0x00000002.DWORD
  PSD_INTHOUSANDTHSOFINCHES*    = 0x00000004.DWORD
  PSD_INHUNDREDTHSOFMILLIMETERS* = 0x00000008.DWORD
  PSD_DISABLEMARGINS*           = 0x00000010.DWORD
  PSD_DISABLEPRINTER*           = 0x00000020.DWORD
  PSD_NOWARNING*                = 0x00000080.DWORD
  PSD_DISABLEORIENTATION*       = 0x00000100.DWORD
  PSD_RETURNDEFAULT*            = 0x00000400.DWORD
  PSD_DISABLEPAPER*             = 0x00000200.DWORD
  PSD_SHOWHELP*                 = 0x00000800.DWORD
  PSD_ENABLEPAGESETUPHOOK*      = 0x00002000.DWORD
  PSD_ENABLEPAGESETUPTEMPLATE*  = 0x00008000.DWORD
  PSD_ENABLEPAGESETUPTEMPLATEHANDLE* = 0x00020000.DWORD
  PSD_ENABLEPAGEPAINTHOOK*      = 0x00040000.DWORD
  PSD_DISABLEPAGEPAINTING*      = 0x00080000.DWORD
  PSD_NONETWORKBUTTON*          = 0x00200000.DWORD

# Сообщения WM_PSD — уведомления hook процедуры PageSetupDlg
const
  WM_PSD_PAGESETUPDLG*          = WM_USER
  WM_PSD_FULLPAGERECT*          = WM_USER + 1
  WM_PSD_MINMARGINRECT*         = WM_USER + 2
  WM_PSD_MARGINRECT*            = WM_USER + 3
  WM_PSD_GREEKTEXTRECT*         = WM_USER + 4
  WM_PSD_ENVSTAMPRECT*          = WM_USER + 5
  WM_PSD_YAFULLPAGERECT*        = WM_USER + 6

# ============================================================
# Константы — FR флаги (FINDREPLACEW.Flags)
# ============================================================
const
  FR_DOWN*                      = 0x00000001.DWORD
  FR_WHOLEWORD*                 = 0x00000002.DWORD
  FR_MATCHCASE*                 = 0x00000004.DWORD
  FR_FINDNEXT*                  = 0x00000008.DWORD
  FR_REPLACE*                   = 0x00000010.DWORD
  FR_REPLACEALL*                = 0x00000020.DWORD
  FR_DIALOGTERM*                = 0x00000040.DWORD
  FR_SHOWHELP*                  = 0x00000080.DWORD
  FR_ENABLEHOOK*                = 0x00000100.DWORD
  FR_ENABLETEMPLATE*            = 0x00000200.DWORD
  FR_NOUPDOWN*                  = 0x00000400.DWORD
  FR_NOMATCHCASE*               = 0x00000800.DWORD
  FR_NOWHOLEWORD*               = 0x00001000.DWORD
  FR_ENABLETEMPLATEHANDLE*      = 0x00002000.DWORD
  FR_HIDEUPDOWN*                = 0x00004000.DWORD
  FR_HIDEMATCHCASE*             = 0x00008000.DWORD
  FR_HIDEWHOLEWORD*             = 0x00010000.DWORD
  FR_RAW*                       = 0x00020000.DWORD
  FR_MATCHDIAC*                 = 0x20000000.DWORD
  FR_MATCHKASHIDA*              = 0x40000000.DWORD
  FR_MATCHALEFHAMZA*            = 0x80000000.DWORD

# Зарегистрированное сообщение FINDMSGSTRING
# Используйте RegisterWindowMessageW("commdlg_FindReplace") для получения значения
# В Nim константу нельзя инициализировать вызовом API, поэтому используйте переменную:
#   let FINDMSGSTRING = RegisterWindowMessageW("commdlg_FindReplace")

# ============================================================
# Коды расширенных ошибок CommDlgExtendedError
# ============================================================
const
  CDERR_DIALOGFAILURE*          = 0xFFFF.DWORD
  CDERR_GENERALCODES*           = 0x0000.DWORD
  CDERR_STRUCTSIZE*             = 0x0001.DWORD
  CDERR_INITIALIZATION*         = 0x0002.DWORD
  CDERR_NOTEMPLATE*             = 0x0003.DWORD
  CDERR_NOHINSTANCE*            = 0x0004.DWORD
  CDERR_LOADSTRFAILURE*         = 0x0005.DWORD
  CDERR_FINDRESFAILURE*         = 0x0006.DWORD
  CDERR_LOADRESFAILURE*         = 0x0007.DWORD
  CDERR_LOCKRESFAILURE*         = 0x0008.DWORD
  CDERR_MEMALLOCFAILURE*        = 0x0009.DWORD
  CDERR_MEMLOCKFAILURE*         = 0x000A.DWORD
  CDERR_NOHOOK*                 = 0x000B.DWORD
  CDERR_REGISTERMSGFAIL*        = 0x000C.DWORD

  PDERR_PRINTERCODES*           = 0x1000.DWORD
  PDERR_SETUPFAILURE*           = 0x1001.DWORD
  PDERR_PARSEFAILURE*           = 0x1002.DWORD
  PDERR_RETDEFFAILURE*          = 0x1003.DWORD
  PDERR_LOADDRVFAILURE*         = 0x1004.DWORD
  PDERR_GETDEVMODEFAIL*         = 0x1005.DWORD
  PDERR_INITFAILURE*            = 0x1006.DWORD
  PDERR_NODEVICES*              = 0x1007.DWORD
  PDERR_NODEFAULTPRN*           = 0x1008.DWORD
  PDERR_DNDMMISMATCH*           = 0x1009.DWORD
  PDERR_CREATEICFAILURE*        = 0x100A.DWORD
  PDERR_PRINTERNOTFOUND*        = 0x100B.DWORD
  PDERR_DEFAULTDIFFERENT*       = 0x100C.DWORD

  CFERR_CHOOSEFONTCODES*        = 0x2000.DWORD
  CFERR_NOFONTS*                = 0x2001.DWORD
  CFERR_MAXLESSTHANMIN*         = 0x2002.DWORD

  FNERR_FILENAMECODES*          = 0x3000.DWORD
  FNERR_SUBCLASSFAILURE*        = 0x3001.DWORD
  FNERR_INVALIDFILENAME*        = 0x3002.DWORD
  FNERR_BUFFERTOOSMALL*         = 0x3003.DWORD

  FRERR_FINDREPLACECODES*       = 0x4000.DWORD
  FRERR_BUFFERLENGTHZERO*       = 0x4001.DWORD

  CCERR_CHOOSECOLORCODES*       = 0x5000.DWORD

# ============================================================
# Вспомогательная константа WM_USER (если не определена ранее)
# ============================================================
when not declared(WM_USER):
  const WM_USER* = 0x0400.UINT

# ============================================================
# Импорт функций comdlg32.dll
# ============================================================

proc GetOpenFileNameW*(lpofn: LPOPENFILENAMEW): BOOL
  {.comdlg, importc: "GetOpenFileNameW".}
  ## Открывает стандартный диалог открытия файла.
  ## Возвращает TRUE при выборе файла, FALSE при отмене или ошибке.

proc GetSaveFileNameW*(lpofn: LPOPENFILENAMEW): BOOL
  {.comdlg, importc: "GetSaveFileNameW".}
  ## Открывает стандартный диалог сохранения файла.

proc GetFileTitleW*(lpszFile: LPCWSTR; lpszTitle: LPWSTR; cbBuf: WORD): INT16
  {.comdlg, importc: "GetFileTitleW".}
  ## Извлекает имя файла из полного пути (без пути и расширения).

proc ChooseColorW*(lpcc: LPCHOOSECOLORW): BOOL
  {.comdlg, importc: "ChooseColorW".}
  ## Открывает диалог выбора цвета.

proc ChooseFontW*(lpcf: LPCHOOSEFONTW): BOOL
  {.comdlg, importc: "ChooseFontW".}
  ## Открывает диалог выбора шрифта.

proc PrintDlgW*(lppd: LPPRINTDLGW): BOOL
  {.comdlg, importc: "PrintDlgW".}
  ## Открывает стандартный диалог печати (устаревший, используйте PrintDlgExW).

proc PrintDlgExW*(lppd: LPPRINTDLGEXW): HRESULT
  {.comdlg, importc: "PrintDlgExW".}
  ## Открывает расширенный диалог печати (рекомендуемый).
  ## Возвращает S_OK при успехе, проверяйте dwResultAction.

proc PageSetupDlgW*(lppsd: LPPAGESETUPDLGW): BOOL
  {.comdlg, importc: "PageSetupDlgW".}
  ## Открывает диалог настройки параметров страницы.

proc FindTextW*(lpfr: LPFINDREPLACEW): HWND
  {.comdlg, importc: "FindTextW".}
  ## Создаёт немодальный диалог поиска.
  ## Возвращает HWND диалога или NULL при ошибке.

proc ReplaceTextW*(lpfr: LPFINDREPLACEW): HWND
  {.comdlg, importc: "ReplaceTextW".}
  ## Создаёт немодальный диалог замены.

proc CommDlgExtendedError*(): DWORD
  {.comdlg, importc: "CommDlgExtendedError".}
  ## Возвращает расширенный код ошибки последнего вызова Common Dialog.
  ## Код из группы CDERR_xxx / PDERR_xxx / CFERR_xxx / FNERR_xxx / FRERR_xxx.

# ============================================================
# Вспомогательные шаблоны и процедуры высокого уровня
# ============================================================

proc newOpenFileName*(hwndOwner: HWND = nil;
                      filter: LPCWSTR = nil;
                      title:  LPCWSTR = nil;
                      initialDir: LPCWSTR = nil;
                      flags: DWORD = OFN_EXPLORER or OFN_FILEMUSTEXIST or OFN_HIDEREADONLY
                     ): OPENFILENAMEW =
  ## Создаёт инициализированную структуру OPENFILENAMEW с удобными значениями по умолчанию.
  result = OPENFILENAMEW()
  result.lStructSize  = DWORD(sizeof(OPENFILENAMEW))
  result.hwndOwner    = hwndOwner
  result.lpstrFilter  = filter
  result.lpstrTitle   = title
  result.lpstrInitialDir = initialDir
  result.Flags        = flags

proc newSaveFileName*(hwndOwner: HWND = nil;
                      filter: LPCWSTR = nil;
                      title:  LPCWSTR = nil;
                      initialDir: LPCWSTR = nil;
                      defExt: LPCWSTR = nil;
                      flags: DWORD = OFN_EXPLORER or OFN_OVERWRITEPROMPT or OFN_HIDEREADONLY
                     ): OPENFILENAMEW =
  ## Создаёт инициализированную структуру OPENFILENAMEW для диалога сохранения.
  result = OPENFILENAMEW()
  result.lStructSize  = DWORD(sizeof(OPENFILENAMEW))
  result.hwndOwner    = hwndOwner
  result.lpstrFilter  = filter
  result.lpstrTitle   = title
  result.lpstrInitialDir = initialDir
  result.lpstrDefExt  = defExt
  result.Flags        = flags

proc newChooseColor*(hwndOwner: HWND = nil;
                     initColor: COLORREF = 0;
                     custColors: ptr COLORREF = nil;
                     flags: DWORD = CC_RGBINIT or CC_FULLOPEN
                    ): CHOOSECOLORW_T =
  ## Создаёт инициализированную структуру CHOOSECOLORW_T.
  result = CHOOSECOLORW_T()
  result.lStructSize  = DWORD(sizeof(CHOOSECOLORW_T))
  result.hwndOwner    = hwndOwner
  result.rgbResult    = initColor
  result.lpCustColors = custColors
  result.Flags        = flags

proc newChooseFont*(hwndOwner: HWND = nil;
                    hdc: HDC = nil;
                    logFont: ptr LOGFONTW = nil;
                    flags: DWORD = CF_SCREENFONTS or CF_EFFECTS or CF_INITTOLOGFONTSTRUCT
                   ): CHOOSEFONTW_T =
  ## Создаёт инициализированную структуру CHOOSEFONTW_T.
  result = CHOOSEFONTW_T()
  result.lStructSize  = DWORD(sizeof(CHOOSEFONTW_T))
  result.hwndOwner    = hwndOwner
  result.hDC          = hdc
  result.lpLogFont    = logFont
  result.Flags        = flags

proc newPrintDlg*(hwndOwner: HWND = nil;
                  flags: DWORD = PD_RETURNDC or PD_ALLPAGES
                 ): PRINTDLGW_T =
  ## Создаёт инициализированную структуру PRINTDLGW_T.
  result = PRINTDLGW_T()
  result.lStructSize  = DWORD(sizeof(PRINTDLGW_T))
  result.hwndOwner    = hwndOwner
  result.Flags        = flags

proc newPageSetupDlg*(hwndOwner: HWND = nil;
                      flags: DWORD = PSD_MARGINS or PSD_INHUNDREDTHSOFMILLIMETERS
                     ): PAGESETUPDLGW_T =
  ## Создаёт инициализированную структуру PAGESETUPDLGW_T.
  result = PAGESETUPDLGW_T()
  result.lStructSize  = DWORD(sizeof(PAGESETUPDLGW_T))
  result.hwndOwner    = hwndOwner
  result.Flags        = flags

proc newFindReplace*(hwndOwner: HWND;
                     findBuf: LPWSTR; findBufLen: WORD;
                     replaceBuf: LPWSTR = nil; replaceBufLen: WORD = 0;
                     flags: DWORD = FR_DOWN
                    ): FINDREPLACEW =
  ## Создаёт инициализированную структуру FINDREPLACEW.
  result = FINDREPLACEW()
  result.lStructSize     = DWORD(sizeof(FINDREPLACEW))
  result.hwndOwner       = hwndOwner
  result.lpstrFindWhat   = findBuf
  result.wFindWhatLen    = findBufLen
  result.lpstrReplaceWith = replaceBuf
  result.wReplaceWithLen = replaceBufLen
  result.Flags           = flags

template openFileDialog*(hwndOwner: HWND; fileBuf: LPWSTR; fileBufLen: DWORD;
                         filter: LPCWSTR = nil; title: LPCWSTR = nil;
                         initialDir: LPCWSTR = nil;
                         flags: DWORD = OFN_EXPLORER or OFN_FILEMUSTEXIST or OFN_HIDEREADONLY;
                         body: untyped): bool =
  ## Высокоуровневый шаблон для диалога открытия файла.
  ## fileBuf должен быть буфером WCHAR размером fileBufLen.
  ## В body доступны результаты: ofn структура с данными.
  ## Возвращает true если пользователь выбрал файл.
  var ofn = newOpenFileName(hwndOwner, filter, title, initialDir, flags)
  ofn.lpstrFile = fileBuf
  ofn.nMaxFile  = fileBufLen
  let ok = GetOpenFileNameW(addr ofn) != 0
  if ok:
    let `ofn` {.inject.} = ofn
    body
  ok

template saveFileDialog*(hwndOwner: HWND; fileBuf: LPWSTR; fileBufLen: DWORD;
                         filter: LPCWSTR = nil; title: LPCWSTR = nil;
                         initialDir: LPCWSTR = nil; defExt: LPCWSTR = nil;
                         flags: DWORD = OFN_EXPLORER or OFN_OVERWRITEPROMPT or OFN_HIDEREADONLY;
                         body: untyped): bool =
  ## Высокоуровневый шаблон для диалога сохранения файла.
  var ofn = newSaveFileName(hwndOwner, filter, title, initialDir, defExt, flags)
  ofn.lpstrFile = fileBuf
  ofn.nMaxFile  = fileBufLen
  let ok = GetSaveFileNameW(addr ofn) != 0
  if ok:
    let `ofn` {.inject.} = ofn
    body
  ok

template colorDialog*(hwndOwner: HWND; outColor: var COLORREF;
                      custColors: ptr COLORREF = nil;
                      initColor: COLORREF = 0;
                      flags: DWORD = CC_RGBINIT or CC_FULLOPEN): bool =
  ## Высокоуровневый шаблон для диалога выбора цвета.
  ## Записывает выбранный цвет в outColor.
  var cc = newChooseColor(hwndOwner, initColor, custColors, flags)
  let ok = ChooseColorW(addr cc) != 0
  if ok:
    outColor = cc.rgbResult
  ok

template fontDialog*(hwndOwner: HWND; logFont: var LOGFONTW;
                     outColor: var COLORREF;
                     hdc: HDC = nil;
                     flags: DWORD = CF_SCREENFONTS or CF_EFFECTS or CF_INITTOLOGFONTSTRUCT): bool =
  ## Высокоуровневый шаблон для диалога выбора шрифта.
  ## Записывает выбранный шрифт в logFont и цвет в outColor.
  var cf = newChooseFont(hwndOwner, hdc, addr logFont, flags)
  cf.rgbColors = outColor
  let ok = ChooseFontW(addr cf) != 0
  if ok:
    outColor = cf.rgbColors
  ok

proc getCommDlgErrorStr*(code: DWORD): string =
  ## Возвращает строковое описание кода ошибки CommDlgExtendedError.
  case code
  of CDERR_DIALOGFAILURE:      "CDERR_DIALOGFAILURE: не удалось создать диалог"
  of CDERR_STRUCTSIZE:         "CDERR_STRUCTSIZE: неверный lStructSize"
  of CDERR_INITIALIZATION:     "CDERR_INITIALIZATION: ошибка инициализации"
  of CDERR_NOTEMPLATE:         "CDERR_NOTEMPLATE: шаблон не найден"
  of CDERR_NOHINSTANCE:        "CDERR_NOHINSTANCE: hInstance не задан"
  of CDERR_LOADSTRFAILURE:     "CDERR_LOADSTRFAILURE: ошибка загрузки строки"
  of CDERR_FINDRESFAILURE:     "CDERR_FINDRESFAILURE: ресурс не найден"
  of CDERR_LOADRESFAILURE:     "CDERR_LOADRESFAILURE: ошибка загрузки ресурса"
  of CDERR_LOCKRESFAILURE:     "CDERR_LOCKRESFAILURE: ошибка блокировки ресурса"
  of CDERR_MEMALLOCFAILURE:    "CDERR_MEMALLOCFAILURE: ошибка выделения памяти"
  of CDERR_MEMLOCKFAILURE:     "CDERR_MEMLOCKFAILURE: ошибка блокировки памяти"
  of CDERR_NOHOOK:             "CDERR_NOHOOK: hook-процедура не задана"
  of CDERR_REGISTERMSGFAIL:    "CDERR_REGISTERMSGFAIL: ошибка регистрации сообщения"
  of PDERR_SETUPFAILURE:       "PDERR_SETUPFAILURE: ошибка диалога настройки принтера"
  of PDERR_PARSEFAILURE:       "PDERR_PARSEFAILURE: ошибка разбора WIN.INI"
  of PDERR_RETDEFFAILURE:      "PDERR_RETDEFFAILURE: ошибка PD_RETURNDEFAULT"
  of PDERR_LOADDRVFAILURE:     "PDERR_LOADDRVFAILURE: не удалось загрузить драйвер принтера"
  of PDERR_GETDEVMODEFAIL:     "PDERR_GETDEVMODEFAIL: DEVMODE недоступен"
  of PDERR_INITFAILURE:        "PDERR_INITFAILURE: ошибка инициализации диалога печати"
  of PDERR_NODEVICES:          "PDERR_NODEVICES: принтеры не установлены"
  of PDERR_NODEFAULTPRN:       "PDERR_NODEFAULTPRN: принтер по умолчанию не задан"
  of PDERR_DNDMMISMATCH:       "PDERR_DNDMMISMATCH: DEVMODE и DEVNAMES не совпадают"
  of PDERR_CREATEICFAILURE:    "PDERR_CREATEICFAILURE: не удалось создать IC"
  of PDERR_PRINTERNOTFOUND:    "PDERR_PRINTERNOTFOUND: принтер не найден"
  of PDERR_DEFAULTDIFFERENT:   "PDERR_DEFAULTDIFFERENT: принтер по умолчанию изменился"
  of CFERR_NOFONTS:            "CFERR_NOFONTS: шрифты отсутствуют"
  of CFERR_MAXLESSTHANMIN:     "CFERR_MAXLESSTHANMIN: nSizeMax < nSizeMin"
  of FNERR_SUBCLASSFAILURE:    "FNERR_SUBCLASSFAILURE: не удалось создать подкласс"
  of FNERR_INVALIDFILENAME:    "FNERR_INVALIDFILENAME: недопустимое имя файла"
  of FNERR_BUFFERTOOSMALL:     "FNERR_BUFFERTOOSMALL: буфер слишком мал"
  of FRERR_BUFFERLENGTHZERO:   "FRERR_BUFFERLENGTHZERO: буфер поиска нулевой длины"
  of 0:                        "Нет ошибки"
  else:                        "Неизвестная ошибка 0x" & toHex(code, 8)
