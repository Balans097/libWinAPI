## libWinShell.nim
## Максимально полная обёртка Windows Shell API (shell32.dll, shlwapi.dll)
## для Windows 10 / Windows 11
## Часть проекта WinAPI wrapper на Nim
##
## Зависимости: winTypes.nim
## DLL: shell32.dll, shlwapi.dll, ole32.dll
##
## Покрывает:
##   - ShellExecute / ShellExecuteEx
##   - SHGetSpecialFolderPath / SHGetKnownFolderPath / SHGetFolderPath
##   - IShellLink (создание ярлыков)
##   - SHBrowseForFolder / SHGetPathFromIDList
##   - DragAcceptFiles / DragQueryFile / DragFinish
##   - Shell_NotifyIcon (трей)
##   - SHFileOperation
##   - SHGetFileInfo
##   - ExtractIcon / ExtractIconEx
##   - AssocQueryString / FindExecutable
##   - SHAppBarMessage
##   - SHGetDiskFreeSpaceEx
##   - PathXxx (shlwapi)
##   - UrlXxx (shlwapi)
##   - SHCreateDirectoryEx
##   - SHEmptyRecycleBin / SHQueryRecycleBin
##   - ShellAbout
##   - SHGetStockIconInfo
##   - SHOpenWithDialog
##   - SHObjectProperties

import winTypes

# ============================================================
# Прагма: все proc Windows-API через stdcall
# ============================================================
{.pragma: winapi, stdcall, dynlib: "shell32.dll".}
{.pragma: shlwapi, stdcall, dynlib: "shlwapi.dll".}

# ============================================================
# ShellExecute / ShellExecuteEx
# ============================================================

proc ShellExecuteW*(hwnd: HWND; lpOperation, lpFile, lpParameters,
                    lpDirectory: LPCWSTR; nShowCmd: INT): HINSTANCE
  {.winapi, importc: "ShellExecuteW".}

proc ShellExecuteExW*(pExecInfo: ptr SHELLEXECUTEINFOW): BOOL
  {.winapi, importc: "ShellExecuteExW".}

# ============================================================
# Special Folders / Known Folders
# ============================================================

proc SHGetSpecialFolderPathW*(hwnd: HWND; pszPath: LPWSTR;
                               csidl: INT; fCreate: BOOL): BOOL
  {.winapi, importc: "SHGetSpecialFolderPathW".}

proc SHGetSpecialFolderLocation*(hwnd: HWND; csidl: INT;
                                  ppidl: ptr PIDLIST_ABSOLUTE): HRESULT
  {.winapi, importc: "SHGetSpecialFolderLocation".}

proc SHGetFolderPathW*(hwnd: HWND; csidl: INT; hToken: HANDLE;
                        dwFlags: DWORD; pszPath: LPWSTR): HRESULT
  {.winapi, importc: "SHGetFolderPathW".}

proc SHGetKnownFolderPath*(rfid: ptr KNOWNFOLDERID; dwFlags: DWORD;
                            hToken: HANDLE; ppszPath: ptr LPWSTR): HRESULT
  {.winapi, importc: "SHGetKnownFolderPath".}

proc SHGetKnownFolderIDList*(rfid: ptr KNOWNFOLDERID; dwFlags: DWORD;
                              hToken: HANDLE; ppidl: ptr PIDLIST_ABSOLUTE): HRESULT
  {.winapi, importc: "SHGetKnownFolderIDList".}

proc SHSetKnownFolderPath*(rfid: ptr KNOWNFOLDERID; dwFlags: DWORD;
                            hToken: HANDLE; pszPath: LPCWSTR): HRESULT
  {.winapi, importc: "SHSetKnownFolderPath".}

# ============================================================
# PIDL (Item Identifier List)
# ============================================================

proc ILCreateFromPathW*(pszPath: LPCWSTR): PIDLIST_ABSOLUTE
  {.winapi, importc: "ILCreateFromPathW".}

proc ILFree*(pidl: PIDLIST_ABSOLUTE)
  {.winapi, importc: "ILFree".}

proc ILClone*(pidl: PCIDLIST_ABSOLUTE): PIDLIST_ABSOLUTE
  {.winapi, importc: "ILClone".}

proc ILCombine*(pidl1: PCIDLIST_ABSOLUTE;
                pidl2: PCUIDLIST_RELATIVE): PIDLIST_ABSOLUTE
  {.winapi, importc: "ILCombine".}

proc ILIsEqual*(pidl1, pidl2: PCIDLIST_ABSOLUTE): BOOL
  {.winapi, importc: "ILIsEqual".}

proc ILIsParent*(pidlParent: PCIDLIST_ABSOLUTE;
                 pidlBelow: PCIDLIST_ABSOLUTE; fImmediate: BOOL): BOOL
  {.winapi, importc: "ILIsParent".}

proc ILGetNext*(pidl: PCUIDLIST_RELATIVE): PUIDLIST_RELATIVE
  {.winapi, importc: "ILGetNext".}

proc ILGetSize*(pidl: PCUIDLIST_RELATIVE): UINT
  {.winapi, importc: "ILGetSize".}

proc ILFindLastID*(pidl: PCUIDLIST_RELATIVE): PUIDLIST_RELATIVE
  {.winapi, importc: "ILFindLastID".}

proc ILRemoveLastID*(pidl: PUIDLIST_RELATIVE): BOOL
  {.winapi, importc: "ILRemoveLastID".}

proc SHGetPathFromIDListW*(pidl: PCIDLIST_ABSOLUTE; pszPath: LPWSTR): BOOL
  {.winapi, importc: "SHGetPathFromIDListW".}

proc SHParseDisplayName*(pszName: LPCWSTR; pbc: pointer;
                          ppidl: ptr PIDLIST_ABSOLUTE;
                          sfgaoIn: SFGAOF; psfgaoOut: ptr SFGAOF): HRESULT
  {.winapi, importc: "SHParseDisplayName".}

# ============================================================
# Browse For Folder
# ============================================================

proc SHBrowseForFolderW*(lpbi: ptr BROWSEINFOW): PIDLIST_ABSOLUTE
  {.winapi, importc: "SHBrowseForFolderW".}

# ============================================================
# Shell_NotifyIcon (System Tray)
# ============================================================

proc Shell_NotifyIconW*(dwMessage: DWORD; lpData: ptr NOTIFYICONDATAW): BOOL
  {.winapi, importc: "Shell_NotifyIconW".}

proc Shell_NotifyIconGetRect*(identifier: ptr NOTIFYICONIDENTIFIER;
                               iconLocation: ptr RECT): HRESULT
  {.winapi, importc: "Shell_NotifyIconGetRect".}

# ============================================================
# SHFileOperation
# ============================================================

proc SHFileOperationW*(lpFileOp: ptr SHFILEOPSTRUCTW): INT
  {.winapi, importc: "SHFileOperationW".}

proc SHFreeNameMappings*(hNameMappings: HANDLE)
  {.winapi, importc: "SHFreeNameMappings".}

# ============================================================
# SHGetFileInfo
# ============================================================

proc SHGetFileInfoW*(pszPath: LPCWSTR; dwFileAttributes: DWORD;
                     psfi: ptr SHFILEINFOW; cbFileInfo: UINT;
                     uFlags: UINT): DWORD_PTR
  {.winapi, importc: "SHGetFileInfoW".}

proc SHGetStockIconInfo*(siid: SHSTOCKICONID; uFlags: UINT;
                          psii: ptr SHSTOCKICONINFO): HRESULT
  {.winapi, importc: "SHGetStockIconInfo".}

# ============================================================
# Icons
# ============================================================

proc ExtractIconW*(hInst: HINSTANCE; pszExeFileName: LPCWSTR;
                   nIconIndex: UINT): HICON
  {.winapi, importc: "ExtractIconW".}

proc ExtractIconExW*(lpszFile: LPCWSTR; nIconIndex: INT;
                     phiconLarge, phiconSmall: ptr HICON; nIcons: UINT): UINT
  {.winapi, importc: "ExtractIconExW".}

proc SHDefExtractIconW*(pszIconFile: LPCWSTR; iIndex: INT; uFlags: UINT;
                         phiconLarge, phiconSmall: ptr HICON;
                         nIconSize: UINT): HRESULT
  {.winapi, importc: "SHDefExtractIconW".}

# ============================================================
# Drag & Drop (shell)
# ============================================================

proc DragAcceptFiles*(hwnd: HWND; fAccept: BOOL)
  {.winapi, importc: "DragAcceptFiles".}

proc DragQueryFileW*(hDrop: HDROP; iFile: UINT;
                     lpszFile: LPWSTR; cch: UINT): UINT
  {.winapi, importc: "DragQueryFileW".}

proc DragQueryPoint*(hDrop: HDROP; lppt: ptr POINT): BOOL
  {.winapi, importc: "DragQueryPoint".}

proc DragFinish*(hDrop: HDROP)
  {.winapi, importc: "DragFinish".}

# ============================================================
# Recycle Bin
# ============================================================

proc SHEmptyRecycleBinW*(hwnd: HWND; pszRootPath: LPCWSTR;
                          dwFlags: DWORD): HRESULT
  {.winapi, importc: "SHEmptyRecycleBinW".}

proc SHQueryRecycleBinW*(pszRootPath: LPCWSTR;
                          pSHQueryRBInfo: ptr SHQUERYRBINFO): HRESULT
  {.winapi, importc: "SHQueryRecycleBinW".}

# ============================================================
# Disk Space
# ============================================================

proc SHGetDiskFreeSpaceExW*(pszDirectoryName: LPCWSTR;
                             pulFreeBytesAvailableToCaller: ptr ULARGE_INTEGER;
                             pulTotalNumberOfBytes: ptr ULARGE_INTEGER;
                             pulTotalNumberOfFreeBytes: ptr ULARGE_INTEGER): BOOL
  {.winapi, importc: "SHGetDiskFreeSpaceExW".}

# ============================================================
# Directory creation
# ============================================================

proc SHCreateDirectoryExW*(hwnd: HWND; pszPath: LPCWSTR;
                            psa: ptr SECURITY_ATTRIBUTES): INT
  {.winapi, importc: "SHCreateDirectoryExW".}

# ============================================================
# App Bar
# ============================================================

proc SHAppBarMessage*(dwMessage: DWORD;
                      pData: ptr APPBARDATA): UINT_PTR
  {.winapi, importc: "SHAppBarMessage".}

# ============================================================
# File Association / FindExecutable
# ============================================================

proc FindExecutableW*(lpFile, lpDirectory: LPCWSTR;
                      lpResult: LPWSTR): HINSTANCE
  {.winapi, importc: "FindExecutableW".}

proc AssocQueryStringW*(flags: ASSOCF; str: ASSOCSTR;
                         pszAssoc, pszExtra: LPCWSTR;
                         pszOut: LPWSTR; pcchOut: ptr DWORD): HRESULT
  {.winapi, importc: "AssocQueryStringW".}

proc AssocQueryStringByKeyW*(flags: ASSOCF; str: ASSOCSTR;
                              hkAssoc: HKEY; pszExtra: LPCWSTR;
                              pszOut: LPWSTR; pcchOut: ptr DWORD): HRESULT
  {.winapi, importc: "AssocQueryStringByKeyW".}

proc AssocIsDangerous*(pszAssoc: LPCWSTR): BOOL
  {.winapi, importc: "AssocIsDangerous".}

# ============================================================
# Open With / Properties
# ============================================================

proc SHOpenWithDialog*(hwndParent: HWND;
                        poainfo: ptr OPENASINFO): HRESULT
  {.winapi, importc: "SHOpenWithDialog".}

proc SHObjectProperties*(hwnd: HWND; shopObjectType: DWORD;
                          pszObjectName, pszPropertyPage: LPCWSTR): BOOL
  {.winapi, importc: "SHObjectProperties".}

# ============================================================
# Shell About
# ============================================================

proc ShellAboutW*(hWnd: HWND; szApp, szOtherStuff: LPCWSTR;
                  hIcon: HICON): INT
  {.winapi, importc: "ShellAboutW".}

# ============================================================
# SHChangeNotify
# ============================================================

proc SHChangeNotify*(wEventId: LONG; uFlags: UINT;
                     dwItem1, dwItem2: LPCVOID)
  {.winapi, importc: "SHChangeNotify".}

proc SHChangeNotifyRegister*(hwnd: HWND; fSources: INT; fEvents: LONG;
                              wMsg: UINT; cEntries: INT;
                              pshcne: ptr SHChangeNotifyEntry): ULONG
  {.winapi, importc: "SHChangeNotifyRegister".}

proc SHChangeNotifyDeregister*(ulID: ULONG): BOOL
  {.winapi, importc: "SHChangeNotifyDeregister".}

# ============================================================
# Shell Windows / Taskbar
# ============================================================

proc SHGetDesktopFolder*(ppshf: ptr ptr IShellFolder): HRESULT
  {.winapi, importc: "SHGetDesktopFolder".}

proc SHCreateItemFromParsingName*(pszPath: LPCWSTR; pbc: pointer;
                                   riid: ptr IID; ppv: ptr pointer): HRESULT
  {.winapi, importc: "SHCreateItemFromParsingName".}

proc SHCreateItemFromIDList*(pidl: PCIDLIST_ABSOLUTE;
                              riid: ptr IID; ppv: ptr pointer): HRESULT
  {.winapi, importc: "SHCreateItemFromIDList".}

proc SHGetIDListFromObject*(punk: pointer;
                             ppidl: ptr PIDLIST_ABSOLUTE): HRESULT
  {.winapi, importc: "SHGetIDListFromObject".}

proc SHOpenFolderAndSelectItems*(pidlFolder: PCIDLIST_ABSOLUTE;
                                  cidl: UINT;
                                  apidl: ptr PCUITEMID_CHILD;
                                  dwFlags: DWORD): HRESULT
  {.winapi, importc: "SHOpenFolderAndSelectItems".}

proc SHInvokePrinterCommandW*(hwnd: HWND; uAction: UINT;
                               lpBuf1, lpBuf2: LPCWSTR;
                               fModal: BOOL): BOOL
  {.winapi, importc: "SHInvokePrinterCommandW".}

# ============================================================
# AutoRun / AutoPlay
# ============================================================

proc SHQueryUserNotificationState*(pquns: ptr QUERY_USER_NOTIFICATION_STATE): HRESULT
  {.winapi, importc: "SHQueryUserNotificationState".}

# ============================================================
# CoTaskMemFree для PIDL / KnownFolder путей (ole32.dll)
# ============================================================

proc CoTaskMemFree*(pv: pointer)
  {.stdcall, dynlib: "ole32.dll", importc: "CoTaskMemFree".}

proc CoTaskMemAlloc*(cb: SIZE_T): pointer
  {.stdcall, dynlib: "ole32.dll", importc: "CoTaskMemAlloc".}

proc CoTaskMemRealloc*(pv: pointer; cb: SIZE_T): pointer
  {.stdcall, dynlib: "ole32.dll", importc: "CoTaskMemRealloc".}

# ============================================================
# COM initialisation (ole32.dll)
# ============================================================

proc CoInitializeEx*(pvReserved: pointer; dwCoInit: DWORD): HRESULT
  {.stdcall, dynlib: "ole32.dll", importc: "CoInitializeEx".}

proc CoUninitialize*()
  {.stdcall, dynlib: "ole32.dll", importc: "CoUninitialize".}

proc CoCreateInstance*(rclsid: ptr CLSID; pUnkOuter: pointer;
                        dwClsContext: DWORD; riid: ptr IID;
                        ppv: ptr pointer): HRESULT
  {.stdcall, dynlib: "ole32.dll", importc: "CoCreateInstance".}

# ============================================================
# shlwapi — Path functions
# ============================================================

proc PathAddBackslashW*(pszPath: LPWSTR): LPWSTR
  {.shlwapi, importc: "PathAddBackslashW".}

proc PathAddExtensionW*(pszPath: LPWSTR; pszExt: LPCWSTR): BOOL
  {.shlwapi, importc: "PathAddExtensionW".}

proc PathAppendW*(pszPath: LPWSTR; pMore: LPCWSTR): BOOL
  {.shlwapi, importc: "PathAppendW".}

proc PathBuildRootW*(pszRoot: LPWSTR; iDrive: INT): LPWSTR
  {.shlwapi, importc: "PathBuildRootW".}

proc PathCanonicalizeW*(pszBuf: LPWSTR; pszPath: LPCWSTR): BOOL
  {.shlwapi, importc: "PathCanonicalizeW".}

proc PathCombineW*(pszDest: LPWSTR; pszDir, pszFile: LPCWSTR): LPWSTR
  {.shlwapi, importc: "PathCombineW".}

proc PathCommonPrefixW*(pszFile1, pszFile2: LPCWSTR;
                         pszPath: LPWSTR): INT
  {.shlwapi, importc: "PathCommonPrefixW".}

proc PathCompactPathW*(hDC: HDC; pszPath: LPWSTR; dx: UINT): BOOL
  {.shlwapi, importc: "PathCompactPathW".}

proc PathCompactPathExW*(pszOut: LPWSTR; pszSrc: LPCWSTR;
                          cchMax: UINT; dwFlags: DWORD): BOOL
  {.shlwapi, importc: "PathCompactPathExW".}

proc PathFileExistsW*(pszPath: LPCWSTR): BOOL
  {.shlwapi, importc: "PathFileExistsW".}

proc PathFindExtensionW*(pszPath: LPCWSTR): LPWSTR
  {.shlwapi, importc: "PathFindExtensionW".}

proc PathFindFileNameW*(pszPath: LPCWSTR): LPWSTR
  {.shlwapi, importc: "PathFindFileNameW".}

proc PathFindNextComponentW*(pszPath: LPCWSTR): LPWSTR
  {.shlwapi, importc: "PathFindNextComponentW".}

proc PathFindOnPathW*(pszPath: LPWSTR; ppszOtherDirs: ptr LPCWSTR): BOOL
  {.shlwapi, importc: "PathFindOnPathW".}

proc PathGetArgsW*(pszPath: LPCWSTR): LPWSTR
  {.shlwapi, importc: "PathGetArgsW".}

proc PathGetDriveNumberW*(pszPath: LPCWSTR): INT
  {.shlwapi, importc: "PathGetDriveNumberW".}

proc PathIsContentTypeW*(pszPath, pszContentType: LPCWSTR): BOOL
  {.shlwapi, importc: "PathIsContentTypeW".}

proc PathIsDirectoryW*(pszPath: LPCWSTR): BOOL
  {.shlwapi, importc: "PathIsDirectoryW".}

proc PathIsDirectoryEmptyW*(pszPath: LPCWSTR): BOOL
  {.shlwapi, importc: "PathIsDirectoryEmptyW".}

proc PathIsFileSpecW*(pszPath: LPCWSTR): BOOL
  {.shlwapi, importc: "PathIsFileSpecW".}

proc PathIsLFNFileSpecW*(lpName: LPCWSTR): BOOL
  {.shlwapi, importc: "PathIsLFNFileSpecW".}

proc PathIsNetworkPathW*(pszPath: LPCWSTR): BOOL
  {.shlwapi, importc: "PathIsNetworkPathW".}

proc PathIsRelativeW*(pszPath: LPCWSTR): BOOL
  {.shlwapi, importc: "PathIsRelativeW".}

proc PathIsRootW*(pszPath: LPCWSTR): BOOL
  {.shlwapi, importc: "PathIsRootW".}

proc PathIsSameRootW*(pszPath1, pszPath2: LPCWSTR): BOOL
  {.shlwapi, importc: "PathIsSameRootW".}

proc PathIsUNCW*(pszPath: LPCWSTR): BOOL
  {.shlwapi, importc: "PathIsUNCW".}

proc PathIsUNCServerW*(pszPath: LPCWSTR): BOOL
  {.shlwapi, importc: "PathIsUNCServerW".}

proc PathIsUNCServerShareW*(pszPath: LPCWSTR): BOOL
  {.shlwapi, importc: "PathIsUNCServerShareW".}

proc PathIsURLW*(pszPath: LPCWSTR): BOOL
  {.shlwapi, importc: "PathIsURLW".}

proc PathMakePrettyW*(pszPath: LPWSTR): BOOL
  {.shlwapi, importc: "PathMakePrettyW".}

proc PathMakeSystemFolderW*(pszPath: LPCWSTR): BOOL
  {.shlwapi, importc: "PathMakeSystemFolderW".}

proc PathMatchSpecW*(pszFile, pszSpec: LPCWSTR): BOOL
  {.shlwapi, importc: "PathMatchSpecW".}

proc PathMatchSpecExW*(pszFile, pszSpec: LPCWSTR; dwFlags: DWORD): HRESULT
  {.shlwapi, importc: "PathMatchSpecExW".}

proc PathParseIconLocationW*(pszIconFile: LPWSTR): INT
  {.shlwapi, importc: "PathParseIconLocationW".}

proc PathQuoteSpacesW*(lpsz: LPWSTR)
  {.shlwapi, importc: "PathQuoteSpacesW".}

proc PathRelativePathToW*(pszPath: LPWSTR;
                           pszFrom: LPCWSTR; dwAttrFrom: DWORD;
                           pszTo: LPCWSTR; dwAttrTo: DWORD): BOOL
  {.shlwapi, importc: "PathRelativePathToW".}

proc PathRemoveArgsW*(pszPath: LPWSTR)
  {.shlwapi, importc: "PathRemoveArgsW".}

proc PathRemoveBackslashW*(pszPath: LPWSTR): LPWSTR
  {.shlwapi, importc: "PathRemoveBackslashW".}

proc PathRemoveBlanksW*(pszPath: LPWSTR)
  {.shlwapi, importc: "PathRemoveBlanksW".}

proc PathRemoveExtensionW*(pszPath: LPWSTR)
  {.shlwapi, importc: "PathRemoveExtensionW".}

proc PathRemoveFileSpecW*(pszPath: LPWSTR): BOOL
  {.shlwapi, importc: "PathRemoveFileSpecW".}

proc PathRenameExtensionW*(pszPath: LPWSTR; pszExt: LPCWSTR): BOOL
  {.shlwapi, importc: "PathRenameExtensionW".}

proc PathSearchAndQualifyW*(pszPath: LPCWSTR;
                             pszBuf: LPWSTR; cchBuf: UINT): BOOL
  {.shlwapi, importc: "PathSearchAndQualifyW".}

proc PathSetDlgItemPathW*(hDlg: HWND; id: INT; pszPath: LPCWSTR)
  {.shlwapi, importc: "PathSetDlgItemPathW".}

proc PathSkipRootW*(pszPath: LPCWSTR): LPWSTR
  {.shlwapi, importc: "PathSkipRootW".}

proc PathStripPathW*(pszPath: LPWSTR)
  {.shlwapi, importc: "PathStripPathW".}

proc PathStripToRootW*(pszPath: LPWSTR): BOOL
  {.shlwapi, importc: "PathStripToRootW".}

proc PathUnExpandEnvStringsW*(pszPath: LPCWSTR;
                               pszBuf: LPWSTR; cchBuf: UINT): BOOL
  {.shlwapi, importc: "PathUnExpandEnvStringsW".}

proc PathUnmakeSystemFolderW*(pszPath: LPCWSTR): BOOL
  {.shlwapi, importc: "PathUnmakeSystemFolderW".}

proc PathUnquoteSpacesW*(lpsz: LPWSTR)
  {.shlwapi, importc: "PathUnquoteSpacesW".}

proc PathGetShortPathW*(pszLongPath: LPWSTR)
  {.shlwapi, importc: "PathGetShortPathW".}

# ============================================================
# shlwapi — URL functions
# ============================================================

proc UrlCanonicalizeW*(pszUrl: LPCWSTR; pszCanonicalized: LPWSTR;
                        pcchCanonicalized: ptr DWORD; dwFlags: DWORD): HRESULT
  {.shlwapi, importc: "UrlCanonicalizeW".}

proc UrlCombineW*(pszBase, pszRelative: LPCWSTR;
                   pszCombined: LPWSTR; pcchCombined: ptr DWORD;
                   dwFlags: DWORD): HRESULT
  {.shlwapi, importc: "UrlCombineW".}

proc UrlCompareW*(psz1, psz2: LPCWSTR; fIgnoreSlash: BOOL): INT
  {.shlwapi, importc: "UrlCompareW".}

proc UrlCreateFromPathW*(pszPath: LPCWSTR; pszUrl: LPWSTR;
                          pcchUrl: ptr DWORD; dwFlags: DWORD): HRESULT
  {.shlwapi, importc: "UrlCreateFromPathW".}

proc UrlEscapeW*(pszUrl: LPCWSTR; pszEscaped: LPWSTR;
                  pcchEscaped: ptr DWORD; dwFlags: DWORD): HRESULT
  {.shlwapi, importc: "UrlEscapeW".}

proc UrlGetLocationW*(pszUrl: LPCWSTR): LPCWSTR
  {.shlwapi, importc: "UrlGetLocationW".}

proc UrlGetPartW*(pszIn: LPCWSTR; pszOut: LPWSTR;
                   pcchOut: ptr DWORD; dwPart, dwFlags: DWORD): HRESULT
  {.shlwapi, importc: "UrlGetPartW".}

proc UrlHashW*(pszUrl: LPCWSTR; pbHash: ptr BYTE; cbHash: DWORD): HRESULT
  {.shlwapi, importc: "UrlHashW".}

proc UrlIsW*(pszUrl: LPCWSTR; dwUrlIs: URLIS): BOOL
  {.shlwapi, importc: "UrlIsW".}

proc UrlIsNoHistoryW*(pszUrl: LPCWSTR): BOOL
  {.shlwapi, importc: "UrlIsNoHistoryW".}

proc UrlIsOpaqueW*(pszUrl: LPCWSTR): BOOL
  {.shlwapi, importc: "UrlIsOpaqueW".}

proc UrlUnescapeW*(pszUrl: LPWSTR; pszUnescaped: LPWSTR;
                    pcchUnescaped: ptr DWORD; dwFlags: DWORD): HRESULT
  {.shlwapi, importc: "UrlUnescapeW".}

proc PathCreateFromUrlW*(pszUrl: LPCWSTR; pszPath: LPWSTR;
                          pcchPath: ptr DWORD; dwFlags: DWORD): HRESULT
  {.shlwapi, importc: "PathCreateFromUrlW".}

proc PathCreateFromUrlAlloc*(pszIn: LPCWSTR; ppszOut: ptr LPWSTR;
                              dwFlags: DWORD): HRESULT
  {.shlwapi, importc: "PathCreateFromUrlAlloc".}

# ============================================================
# shlwapi — Registry helpers
# ============================================================

proc SHRegCreateUSKeyW*(pszPath: LPCWSTR; samDesired: REGSAM;
                         hRelativeUSKey: HUSKEY;
                         phNewUSKey: ptr HUSKEY; dwFlags: DWORD): LONG
  {.shlwapi, importc: "SHRegCreateUSKeyW".}

proc SHRegOpenUSKeyW*(pszPath: LPCWSTR; samDesired: REGSAM;
                       hRelativeUSKey: HUSKEY;
                       phNewUSKey: ptr HUSKEY; fIgnoreHKCU: BOOL): LONG
  {.shlwapi, importc: "SHRegOpenUSKeyW".}

proc SHRegQueryUSValueW*(hUSkey: HUSKEY; pszValue: LPCWSTR;
                          pdwType: ptr DWORD; pvData: pointer;
                          pcbData: ptr DWORD; fIgnoreHKCU: BOOL;
                          pvDefaultData: pointer;
                          dwDefaultDataSize: DWORD): LONG
  {.shlwapi, importc: "SHRegQueryUSValueW".}

proc SHRegWriteUSValueW*(hUSkey: HUSKEY; pszValue: LPCWSTR;
                          dwType: DWORD; pvData: pointer;
                          cbData: DWORD; dwFlags: DWORD): LONG
  {.shlwapi, importc: "SHRegWriteUSValueW".}

proc SHRegDeleteUSValueW*(hUSkey: HUSKEY; pszValue: LPCWSTR;
                           delRegFlags: SHREGDEL_FLAGS): LONG
  {.shlwapi, importc: "SHRegDeleteUSValueW".}

proc SHRegCloseUSKey*(hUSkey: HUSKEY): LONG
  {.shlwapi, importc: "SHRegCloseUSKey".}

proc SHGetValueW*(hkey: HKEY; pszSubKey, pszValue: LPCWSTR;
                   pdwType: ptr DWORD; pvData: pointer;
                   pcbData: ptr DWORD): DWORD
  {.shlwapi, importc: "SHGetValueW".}

proc SHSetValueW*(hkey: HKEY; pszSubKey, pszValue: LPCWSTR;
                   dwType: DWORD; pvData: pointer; cbData: DWORD): DWORD
  {.shlwapi, importc: "SHSetValueW".}

proc SHDeleteValueW*(hkey: HKEY; pszSubKey, pszValue: LPCWSTR): DWORD
  {.shlwapi, importc: "SHDeleteValueW".}

proc SHDeleteKeyW*(hkey: HKEY; pszSubKey: LPCWSTR): DWORD
  {.shlwapi, importc: "SHDeleteKeyW".}

proc SHCopyKeyW*(hkeySrc: HKEY; szSrcSubKey: LPCWSTR;
                  hkeyDest: HKEY; fReserved: DWORD): DWORD
  {.shlwapi, importc: "SHCopyKeyW".}

proc SHRegGetBoolUSValueW*(pszSubKey, pszValue: LPCWSTR;
                            fIgnoreHKCU, fDefault: BOOL): BOOL
  {.shlwapi, importc: "SHRegGetBoolUSValueW".}

proc SHRegGetIntW*(hk: HKEY; pszValue: LPCWSTR; iDefault: INT): INT
  {.shlwapi, importc: "SHRegGetIntW".}

# ============================================================
# shlwapi — String helpers
# ============================================================

proc StrCatW*(psz1: LPWSTR; psz2: LPCWSTR): LPWSTR
  {.shlwapi, importc: "StrCatW".}

proc StrCatBuffW*(pszDest: LPWSTR; pszSrc: LPCWSTR; cchDestBuffSize: INT): LPWSTR
  {.shlwapi, importc: "StrCatBuffW".}

proc StrChrW*(pszStart: LPCWSTR; wMatch: WCHAR): LPWSTR
  {.shlwapi, importc: "StrChrW".}

proc StrChrIW*(pszStart: LPCWSTR; wMatch: WCHAR): LPWSTR
  {.shlwapi, importc: "StrChrIW".}

proc StrCmpW*(psz1, psz2: LPCWSTR): INT
  {.shlwapi, importc: "StrCmpW".}

proc StrCmpIW*(psz1, psz2: LPCWSTR): INT
  {.shlwapi, importc: "StrCmpIW".}

proc StrCmpNW*(psz1, psz2: LPCWSTR; nChar: INT): INT
  {.shlwapi, importc: "StrCmpNW".}

proc StrCmpNIW*(psz1, psz2: LPCWSTR; nChar: INT): INT
  {.shlwapi, importc: "StrCmpNIW".}

proc StrCpyW*(psz1: LPWSTR; psz2: LPCWSTR): LPWSTR
  {.shlwapi, importc: "StrCpyW".}

proc StrCpyNW*(pszDst: LPWSTR; pszSrc: LPCWSTR; cchMax: INT): LPWSTR
  {.shlwapi, importc: "StrCpyNW".}

proc StrDupW*(pszSrch: LPCWSTR): LPWSTR
  {.shlwapi, importc: "StrDupW".}

proc StrFormatByteSizeW*(qdw: LONGLONG; pszBuf: LPWSTR; uiBufSize: UINT): LPWSTR
  {.shlwapi, importc: "StrFormatByteSizeW".}

proc StrFormatByteSize64W*(qdw: LONGLONG; pszBuf: LPWSTR; uiBufSize: UINT): LPWSTR
  {.shlwapi, importc: "StrFormatByteSize64W".}

proc StrFormatKBSizeW*(qdw: LONGLONG; pszBuf: LPWSTR; uiBufSize: UINT): LPWSTR
  {.shlwapi, importc: "StrFormatKBSizeW".}

proc StrIsIntlEqualW*(fCaseSens: BOOL; lpString1, lpString2: LPCWSTR;
                       nChar: INT): BOOL
  {.shlwapi, importc: "StrIsIntlEqualW".}

proc StrNCatW*(psz1: LPWSTR; psz2: LPCWSTR; cchMax: INT): LPWSTR
  {.shlwapi, importc: "StrNCatW".}

proc StrRChrW*(pszStart, pszEnd: LPCWSTR; wMatch: WCHAR): LPWSTR
  {.shlwapi, importc: "StrRChrW".}

proc StrRChrIW*(pszStart, pszEnd: LPCWSTR; wMatch: WCHAR): LPWSTR
  {.shlwapi, importc: "StrRChrIW".}

proc StrRStrIW*(pszSource, pszLast, pszSrch: LPCWSTR): LPWSTR
  {.shlwapi, importc: "StrRStrIW".}

proc StrSpnW*(psz, pszSet: LPCWSTR): INT
  {.shlwapi, importc: "StrSpnW".}

proc StrCSpnW*(psz, pszSet: LPCWSTR): INT
  {.shlwapi, importc: "StrCSpnW".}

proc StrCSpnIW*(psz, pszSet: LPCWSTR): INT
  {.shlwapi, importc: "StrCSpnIW".}

proc StrStrW*(pszFirst, pszSrch: LPCWSTR): LPWSTR
  {.shlwapi, importc: "StrStrW".}

proc StrStrIW*(pszFirst, pszSrch: LPCWSTR): LPWSTR
  {.shlwapi, importc: "StrStrIW".}

proc StrStrNW*(pszFirst, pszSrch: LPCWSTR; uMaxCount: UINT): LPWSTR
  {.shlwapi, importc: "StrStrNW".}

proc StrStrNIW*(pszFirst, pszSrch: LPCWSTR; uMaxCount: UINT): LPWSTR
  {.shlwapi, importc: "StrStrNIW".}

proc StrToIntW*(pszSrc: LPCWSTR): INT
  {.shlwapi, importc: "StrToIntW".}

proc StrToIntExW*(pszString: LPCWSTR; dwFlags: DWORD;
                   piRet: ptr INT): BOOL
  {.shlwapi, importc: "StrToIntExW".}

proc StrToInt64ExW*(pszString: LPCWSTR; dwFlags: DWORD;
                     pllRet: ptr LONGLONG): BOOL
  {.shlwapi, importc: "StrToInt64ExW".}

proc StrTrimW*(psz: LPWSTR; pszTrimChars: LPCWSTR): BOOL
  {.shlwapi, importc: "StrTrimW".}

proc StrFromTimeIntervalW*(pszOut: LPWSTR; cchMax: UINT;
                            dwTimeMS: DWORD; digits: INT): INT
  {.shlwapi, importc: "StrFromTimeIntervalW".}

proc StrPBrkW*(psz, pszSet: LPCWSTR): LPWSTR
  {.shlwapi, importc: "StrPBrkW".}

proc StrRetToStrW*(pstr: ptr STRRET; pidl: PCUITEMID_CHILD;
                    ppsz: ptr LPWSTR): HRESULT
  {.shlwapi, importc: "StrRetToStrW".}

proc StrRetToBufW*(pstr: ptr STRRET; pidl: PCUITEMID_CHILD;
                    pszBuf: LPWSTR; cchBuf: UINT): HRESULT
  {.shlwapi, importc: "StrRetToBufW".}

# ============================================================
# shlwapi — Misc
# ============================================================

proc SHAutoComplete*(hwndEdit: HWND; dwFlags: DWORD): HRESULT
  {.shlwapi, importc: "SHAutoComplete".}

proc SHLoadIndirectString*(pszSource: LPCWSTR; pszOutBuf: LPWSTR;
                            cchOutBuf: UINT; ppvReserved: ptr pointer): HRESULT
  {.shlwapi, importc: "SHLoadIndirectString".}

proc ColorHLSToRGB*(wHue, wLuminance, wSaturation: WORD): COLORREF
  {.shlwapi, importc: "ColorHLSToRGB".}

proc ColorRGBToHLS*(clrRGB: COLORREF;
                     pwHue, pwLuminance, pwSaturation: ptr WORD)
  {.shlwapi, importc: "ColorRGBToHLS".}

proc ColorAdjustLuma*(clrRGB: COLORREF; n: INT; fScale: BOOL): COLORREF
  {.shlwapi, importc: "ColorAdjustLuma".}

proc SHIsLowMemoryMachine*(dwType: DWORD): BOOL
  {.shlwapi, importc: "SHIsLowMemoryMachine".}

proc GetMenuPosFromID*(hmenu: HMENU; id: UINT): INT
  {.shlwapi, importc: "GetMenuPosFromID".}

# ============================================================
# IShellLink helpers (via COM — CoCreateInstance)
# ============================================================
## Используется для создания/чтения ярлыков (.lnk).
## CLSID_ShellLink  = {00021401-0000-0000-C000-000000000046}
## IID_IShellLinkW  = {000214F9-0000-0000-C000-000000000046}
## IID_IPersistFile = {0000010B-0000-0000-C000-000000000046}

# ============================================================
# Высокоуровневые вспомогательные процедуры (Nim-обёртки)
# ============================================================

proc shellOpen*(path: string) =
  ## Открывает файл/папку/URL стандартным способом (аналог двойного клика).
  let wpath = newWideCString(path)
  let wverb_open = newWideCString("open")
  discard ShellExecuteW(nil, cast[LPCWSTR](wverb_open[0].unsafeAddr), cast[LPCWSTR](wpath[0].unsafeAddr), nil, nil, SW_SHOWNORMAL)

proc shellExplore*(path: string) =
  ## Открывает папку в Проводнике.
  let wpath = newWideCString(path)
  let wverb_explore = newWideCString("explore")
  discard ShellExecuteW(nil, cast[LPCWSTR](wverb_explore[0].unsafeAddr), cast[LPCWSTR](wpath[0].unsafeAddr), nil, nil, SW_SHOWNORMAL)

proc shellPrint*(path: string) =
  ## Печатает файл.
  let wpath = newWideCString(path)
  let wverb_print = newWideCString("print")
  discard ShellExecuteW(nil, cast[LPCWSTR](wverb_print[0].unsafeAddr), cast[LPCWSTR](wpath[0].unsafeAddr), nil, nil, SW_HIDE)

proc shellRun*(exe, params: string; show = SW_SHOWNORMAL; runas = false) =
  ## Запускает исполняемый файл с параметрами.
  ## runas=true  — запуск от имени администратора.
  let verb = if runas: newWideCString("runas") else: newWideCString("open")
  discard ShellExecuteW(nil, verb,
    newWideCString(exe),
    newWideCString(params),
    nil, show.INT)
proc getKnownFolderPath*(rfid: ptr KNOWNFOLDERID): string =
  ## Возвращает путь к известной папке Windows (Documents, Desktop и т.д.).
  ## Память освобождается автоматически.
  var pszPath: LPWSTR
  let hr = SHGetKnownFolderPath(rfid, 0, nil, addr pszPath)
  if hr == S_OK and pszPath != nil:
    result = $cast[ptr UncheckedArray[Utf16Char]](pszPath)
    CoTaskMemFree(pszPath)

proc getSpecialFolderPath*(csidl: INT): string =
  ## Возвращает путь к специальной папке по CSIDL.
  var buf: array[MAX_PATH, Utf16Char]
  if SHGetSpecialFolderPathW(nil, cast[LPWSTR](addr buf[0]), csidl, 0) != 0:
    result = $cast[ptr UncheckedArray[Utf16Char]](addr buf[0])

proc browseForFolder*(title: string; hwnd: HWND = nil;
                      rootCsidl: INT = CSIDL_DESKTOP): string =
  ## Открывает диалог выбора папки; возвращает выбранный путь.
  var wTitle = newWideCString(title)
  var bi     = BROWSEINFOW()
  bi.hwndOwner  = hwnd
  bi.lpszTitle  = cast[LPCWSTR](wTitle[0].unsafeAddr)
  bi.ulFlags    = BIF_RETURNONLYFSDIRS or BIF_NEWDIALOGSTYLE
  let pidl = SHBrowseForFolderW(addr bi)
  if pidl != nil:
    var buf: array[MAX_PATH, Utf16Char]
    if SHGetPathFromIDListW(pidl, cast[LPWSTR](addr buf[0])) != 0:
      result = $cast[ptr UncheckedArray[Utf16Char]](addr buf[0])
    CoTaskMemFree(pidl)

proc getFileIcon*(path: string; large = false): HICON =
  ## Возвращает иконку файла (большую или маленькую).
  var sfi  = SHFILEINFOW()
  let flags = SHGFI_ICON or (if large: SHGFI_LARGEICON else: SHGFI_SMALLICON)
  discard SHGetFileInfoW(newWideCString(path), 0, addr sfi,
    UINT(sizeof(sfi)), flags)
  result = sfi.hIcon

proc getFileTypeName*(path: string): string =
  ## Возвращает описание типа файла ("PNG Image", "Text Document" и т.д.).
  var sfi = SHFILEINFOW()
  discard SHGetFileInfoW(newWideCString(path), 0, addr sfi,
    UINT(sizeof(sfi)), SHGFI_TYPENAME)
  result = $cast[ptr UncheckedArray[Utf16Char]](addr sfi.szTypeName[0])

proc deleteToRecycleBin*(path: string; confirm = true): bool =
  ## Перемещает файл/папку в корзину.
  ## confirm=false — без диалога подтверждения.
  var wpath = newWideCString(path & "\0\0")   # двойной NUL
  var op    = SHFILEOPSTRUCTW()
  op.wFunc  = FO_DELETE
  op.pFrom  = cast[LPCWSTR](wpath[0].unsafeAddr)
  op.fFlags = FOF_ALLOWUNDO
  if not confirm: op.fFlags = op.fFlags or FOF_NOCONFIRMATION
  result = SHFileOperationW(addr op) == 0

proc copyFiles*(src, dst: string; confirm = true): bool =
  ## Копирует файл/папку (src → dst) через Shell (с прогресс-баром).
  var wsrc = newWideCString(src & "\0\0")
  var wdst = newWideCString(dst & "\0\0")
  var op   = SHFILEOPSTRUCTW()
  op.wFunc = FO_COPY
  op.pFrom = cast[LPCWSTR](wsrc[0].unsafeAddr)
  op.pTo   = cast[LPCWSTR](wdst[0].unsafeAddr)
  op.fFlags = FOF_ALLOWUNDO
  if not confirm: op.fFlags = op.fFlags or FOF_NOCONFIRMATION
  result = SHFileOperationW(addr op) == 0

proc moveFiles*(src, dst: string; confirm = true): bool =
  ## Перемещает файл/папку (src → dst) через Shell.
  var wsrc = newWideCString(src & "\0\0")
  var wdst = newWideCString(dst & "\0\0")
  var op   = SHFILEOPSTRUCTW()
  op.wFunc = FO_MOVE
  op.pFrom = cast[LPCWSTR](wsrc[0].unsafeAddr)
  op.pTo   = cast[LPCWSTR](wdst[0].unsafeAddr)
  op.fFlags = FOF_ALLOWUNDO
  if not confirm: op.fFlags = op.fFlags or FOF_NOCONFIRMATION
  result = SHFileOperationW(addr op) == 0

proc pathExists*(path: string): bool =
  ## Проверяет существование файла или папки (shlwapi).
  PathFileExistsW(newWideCString(path)) != 0

proc pathIsDir*(path: string): bool =
  PathIsDirectoryW(newWideCString(path)) != 0

proc pathGetExt*(path: string): string =
  ## Возвращает расширение файла (".txt", ".exe" и т.д.).
  let p = PathFindExtensionW(newWideCString(path))
  if p != nil: result = $cast[ptr UncheckedArray[Utf16Char]](p)

proc pathGetFileName*(path: string): string =
  ## Возвращает имя файла без каталога.
  let p = PathFindFileNameW(newWideCString(path))
  if p != nil: result = $cast[ptr UncheckedArray[Utf16Char]](p)

proc pathCombine*(dir, file: string): string =
  ## Объединяет каталог и имя файла.
  var buf: array[MAX_PATH, Utf16Char]
  let p = PathCombineW(cast[LPWSTR](addr buf[0]),
    newWideCString(dir), newWideCString(file))
  if p != nil: result = $cast[ptr UncheckedArray[Utf16Char]](addr buf[0])

proc pathGetDir*(path: string): string =
  ## Возвращает каталог файла (удаляет имя файла).
  var wpath = newWideCString(path)
  discard PathRemoveFileSpecW(cast[LPWSTR](wpath[0].unsafeAddr))
  result = $cast[ptr UncheckedArray[Utf16Char]](wpath[0].unsafeAddr)

proc getFreeDiskSpace*(path: string): int64 =
  ## Возвращает свободное место на диске в байтах (доступно текущему пользователю).
  var free, total, totalFree: ULARGE_INTEGER
  if SHGetDiskFreeSpaceExW(newWideCString(path),
    addr free, addr total, addr totalFree) != 0:
    result = cast[int64](free.QuadPart)

proc recycleBinSize*(drive = ""): int64 =
  ## Возвращает суммарный размер содержимого корзины (в байтах).
  var info = SHQUERYRBINFO(cbSize: DWORD(sizeof(SHQUERYRBINFO)))
  var wdriveObj = if drive.len > 0: newWideCString(drive) else: newWideCString("")
  let wdrive: LPCWSTR = if drive.len > 0: cast[LPCWSTR](wdriveObj[0].unsafeAddr) else: nil
  if SHQueryRecycleBinW(wdrive, addr info) == S_OK:
    result = info.i64Size

proc emptyRecycleBin*(hwnd: HWND = nil; drive = ""; confirm = true) =
  ## Очищает корзину. confirm=false — без подтверждения.
  var flags: DWORD = 0
  if not confirm: flags = flags or SHERB_NOCONFIRMATION
  var wdriveObj = if drive.len > 0: newWideCString(drive) else: newWideCString("")
  let wdrive: LPCWSTR = if drive.len > 0: cast[LPCWSTR](wdriveObj[0].unsafeAddr) else: nil
  discard SHEmptyRecycleBinW(hwnd, wdrive, flags)

proc createDirTree*(path: string): bool =
  ## Создаёт дерево каталогов (аналог mkdir -p).
  result = SHCreateDirectoryExW(nil, newWideCString(path), nil) == ERROR_SUCCESS.INT

proc getAssocApp*(ext: string): string =
  ## Возвращает путь к приложению, ассоциированному с расширением.
  var buf: array[MAX_PATH, Utf16Char]
  var sz = DWORD(MAX_PATH)
  let hr = AssocQueryStringW(0, ASSOCSTR_EXECUTABLE,
    newWideCString(ext), nil, cast[LPWSTR](addr buf[0]), addr sz)
  if hr == S_OK:
    result = $cast[ptr UncheckedArray[Utf16Char]](addr buf[0])

proc shellNotifyAdd*(hwnd: HWND; uid: UINT; hIcon: HICON;
                     tip: string; callbackMsg: UINT = WM_USER + 1): bool =
  ## Добавляет иконку в системный трей.
  var nid = NOTIFYICONDATAW()
  nid.cbSize           = DWORD(sizeof(nid))
  nid.hWnd             = hwnd
  nid.uID              = uid
  nid.uFlags           = NIF_ICON or NIF_MESSAGE or NIF_TIP
  nid.uCallbackMessage = callbackMsg
  nid.hIcon            = hIcon
  let wtip = newWideCString(tip)
  var i = 0
  while i < min(tip.len, 127):
    nid.szTip[i] = wtip[i]; inc i
  result = Shell_NotifyIconW(NIM_ADD, addr nid) != 0

proc shellNotifyRemove*(hwnd: HWND; uid: UINT): bool =
  ## Удаляет иконку из системного трея.
  var nid = NOTIFYICONDATAW()
  nid.cbSize = DWORD(sizeof(nid))
  nid.hWnd   = hwnd
  nid.uID    = uid
  result = Shell_NotifyIconW(NIM_DELETE, addr nid) != 0

proc shellNotifyBalloon*(hwnd: HWND; uid: UINT;
                          title, text: string;
                          iconType: DWORD = NIIF_INFO) =
  ## Показывает всплывающую подсказку (balloon) из трея.
  var nid = NOTIFYICONDATAW()
  nid.cbSize     = DWORD(sizeof(nid))
  nid.hWnd       = hwnd
  nid.uID        = uid
  nid.uFlags     = NIF_INFO
  nid.dwInfoFlags = iconType
  let wtitle = newWideCString(title)
  let wtext  = newWideCString(text)
  var i = 0
  while i < min(title.len, 63):  nid.szInfoTitle[i] = wtitle[i]; inc i
  i = 0
  while i < min(text.len, 255):  nid.szInfo[i] = wtext[i];  inc i
  discard Shell_NotifyIconW(NIM_MODIFY, addr nid)

proc urlEscape*(url: string): string =
  ## URL-кодирует строку.
  var buf: array[2048, Utf16Char]
  var sz = DWORD(2048)
  let hr = UrlEscapeW(newWideCString(url),
    cast[LPWSTR](addr buf[0]), addr sz, URL_ESCAPE_SPACES_ONLY)
  if hr == S_OK or hr == E_POINTER:
    result = $cast[ptr UncheckedArray[Utf16Char]](addr buf[0])

proc urlUnescape*(url: string): string =
  ## URL-декодирует строку.
  var buf = newWideCString(url)
  var sz  = DWORD(url.len + 1)
  discard UrlUnescapeW(buf, nil, addr sz, URL_UNESCAPE_INPLACE)
  result = $cast[ptr UncheckedArray[Utf16Char]](buf[0].unsafeAddr)

proc formatFileSize*(bytes: int64): string =
  ## Форматирует размер файла в человекочитаемый вид ("1.23 MB" и т.д.).
  var buf: array[32, Utf16Char]
  discard StrFormatByteSize64W(bytes, cast[LPWSTR](addr buf[0]), 32)
  result = $cast[ptr UncheckedArray[Utf16Char]](addr buf[0])

proc openWithDialog*(hwnd: HWND; path: string) =
  ## Открывает диалог «Открыть с помощью...».
  var info = OPENASINFO()
  info.pcszFile    = newWideCString(path)
  info.oaifInFlags = OAIF_ALLOW_REGISTRATION or OAIF_REGISTER_EXT or OAIF_EXEC
  discard SHOpenWithDialog(hwnd, addr info)

proc showProperties*(hwnd: HWND; path: string) =
  ## Показывает диалог свойств файла/папки.
  let wp = newWideCString(path)
  discard SHObjectProperties(hwnd, SHOP_FILEPATH,
    cast[LPCWSTR](wp[0].unsafeAddr), nil)

proc notifyShellFileChanged*(path: string) =
  ## Уведомляет Проводник об изменении файла.
  let wp = newWideCString(path)
  SHChangeNotify(SHCNE_UPDATEITEM, SHCNF_PATHW,
    cast[LPCVOID](wp[0].unsafeAddr), nil)

proc notifyShellDirChanged*(path: string) =
  ## Уведомляет Проводник об изменении содержимого каталога.
  let wp = newWideCString(path)
  SHChangeNotify(SHCNE_UPDATEDIR, SHCNF_PATHW,
    cast[LPCVOID](wp[0].unsafeAddr), nil)

proc openInExplorer*(path: string) =
  ## Открывает Проводник с выделенным файлом/папкой.
  let pidl = ILCreateFromPathW(newWideCString(path))
  if pidl != nil:
    discard SHOpenFolderAndSelectItems(pidl, 0, nil, 0)
    ILFree(pidl)
















