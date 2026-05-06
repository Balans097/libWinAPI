## libWinAdvApi.nim
## Максимально полная обёртка Windows Advanced API
## (advapi32.dll) для Windows 10 / Windows 11
## Часть проекта WinAPI wrapper на Nim
##
## Покрывает:
##   Реестр Windows              — RegXxx
##   Безопасность / ACL / SID    — Security, ACL, SID, SD, Privileges
##   Токены доступа              — OpenProcessToken, AdjustTokenPrivileges и др.
##   Шифрование данных           — CryptProtectData / CryptUnprotectData (DPAPI)
##   Криптография (Legacy CryptoAPI) — CryptAcquireContext, CryptHashData и др.
##   Службы Windows (SCM)        — OpenSCManager, CreateService и др.
##   EventLog                    — RegisterEventSource, ReportEvent и др.
##   LSA Policy                  — LsaOpenPolicy, LsaAddAccountRights и др.
##   Мониторинг производительности — RegNotifyChangeKeyValue
##   Шифрование файлов (EFS)     — EncryptFile, DecryptFile и др.
##   Вход в систему              — LogonUser, ImpersonateLoggedOnUser и др.
##
## Зависимости: winTypes.nim




{.pragma: advapi, dynlib: "advapi32.dll", stdcall.}

import winTypes, libWinKernel





# ============================================================
# Вспомогательные типы
# ============================================================
type
  REGSAM*         = DWORD     ## маска доступа к разделу реестра
  LSTATUS*        = LONG      ## код возврата функций Reg (0 = ERROR_SUCCESS)

  SC_HANDLE*      = HANDLE    ## handle SCM или службы
  SERVICE_STATUS_HANDLE* = HANDLE

  LSA_HANDLE*     = HANDLE
  PLSA_HANDLE*    = ptr LSA_HANDLE

  HCRYPTPROV*     = ULONG_PTR
  HCRYPTKEY*      = ULONG_PTR
  HCRYPTHASH*     = ULONG_PTR
  HCRYPTMSG*      = ULONG_PTR

  ACL* {.pure.} = object
    AclRevision*: BYTE
    Sbz1*:        BYTE
    AclSize*:     WORD
    AceCount*:    WORD
    Sbz2*:        WORD

  PSID*           = PVOID     ## указатель на SID
  PACL*           = ptr ACL   ## указатель на ACL

# ============================================================
# Структуры — SID (Security Identifier)
# ============================================================
type
  SID_IDENTIFIER_AUTHORITY* {.pure.} = object
    Value*: array[6, BYTE]

  SID* {.pure.} = object
    Revision*:            BYTE
    SubAuthorityCount*:   BYTE
    IdentifierAuthority*: SID_IDENTIFIER_AUTHORITY
    SubAuthority*:        array[1, DWORD]   ## ANYSIZE_ARRAY

  SID_AND_ATTRIBUTES* {.pure.} = object
    Sid*:        PSID
    Attributes*: DWORD

  SID_AND_ATTRIBUTES_HASH* {.pure.} = object
    SidCount*:  DWORD
    SidAttr*:   ptr SID_AND_ATTRIBUTES
    Hash*:      array[32, ULONG_PTR]   ## SID_HASH_SIZE = 32

# ============================================================
# Структуры — ACL и ACE
# ============================================================
type
  ACL_REVISION_INFORMATION* {.pure.} = object
    AclRevision*: DWORD

  ACL_SIZE_INFORMATION* {.pure.} = object
    AceCount*:         DWORD
    AclBytesInUse*:    DWORD
    AclBytesFree*:     DWORD

  ACE_HEADER* {.pure.} = object
    AceType*:  BYTE
    AceFlags*: BYTE
    AceSize*:  WORD

  ACCESS_ALLOWED_ACE* {.pure.} = object
    Header*:   ACE_HEADER
    Mask*:     DWORD        ## ACCESS_MASK
    SidStart*: DWORD        ## начало SID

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

  SYSTEM_RESOURCE_ATTRIBUTE_ACE* {.pure.} = object
    Header*:   ACE_HEADER
    Mask*:     DWORD
    SidStart*: DWORD

  ACCESS_ALLOWED_OBJECT_ACE* {.pure.} = object
    Header*:          ACE_HEADER
    Mask*:            DWORD
    Flags*:           DWORD
    ObjectType*:      array[16, BYTE]   ## GUID
    InheritedObjectType*: array[16, BYTE]
    SidStart*:        DWORD

  ACCESS_DENIED_OBJECT_ACE* {.pure.} = object
    Header*:          ACE_HEADER
    Mask*:            DWORD
    Flags*:           DWORD
    ObjectType*:      array[16, BYTE]
    InheritedObjectType*: array[16, BYTE]
    SidStart*:        DWORD

# ============================================================
# Структуры — SECURITY_DESCRIPTOR (расширенный)
# ============================================================
type
  SECURITY_DESCRIPTOR_CONTROL* = WORD

  ## EXPLICIT_ACCESS — для SetEntriesInAcl / BuildExplicitAccessWithName
  TRUSTEE_FORM* = DWORD
  TRUSTEE_TYPE* = DWORD
  ACCESS_MODE*  = DWORD

  TRUSTEE_W* {.pure.} = object
    pMultipleTrustee*:          pointer  ## ptr TRUSTEE_W
    MultipleTrusteeOperation*:  DWORD    ## MULTIPLE_TRUSTEE_OPERATION
    TrusteeForm*:               TRUSTEE_FORM
    TrusteeType*:               TRUSTEE_TYPE
    ptstrName*:                 LPWSTR

  EXPLICIT_ACCESS_W* {.pure.} = object
    grfAccessPermissions*: DWORD
    grfAccessMode*:        ACCESS_MODE
    grfInheritance*:       DWORD
    Trustee*:              TRUSTEE_W

  OBJECTS_AND_SID* {.pure.} = object
    ObjectsPresent*:       DWORD
    ObjectTypeGuid*:       array[16, BYTE]
    InheritedObjectTypeGuid*: array[16, BYTE]
    pSid*:                 PSID

  OBJECTS_AND_NAME_W* {.pure.} = object
    ObjectsPresent*:       DWORD
    ObjectType*:           DWORD    ## SE_OBJECT_TYPE
    ObjectTypeName*:       LPWSTR
    InheritedObjectTypeName*: LPWSTR
    ptstrName*:            LPWSTR




# ============================================================
# Структуры — Привилегии (Privilege Names)
# ============================================================
type
  PRIVILEGE_SET* {.pure.} = object
    PrivilegeCount*: DWORD
    Control*:        DWORD
    Privilege*:      array[1, LUID_AND_ATTRIBUTES]

# ============================================================
# Структуры — Реестр Windows
# ============================================================
type
  VALENT_W* {.pure.} = object
    ## Используется в RegQueryMultipleValuesW
    ve_valuename*: LPWSTR
    ve_valuelen*:  DWORD
    ve_valueptr*:  DWORD_PTR
    ve_type*:      DWORD

  ## Уведомления реестра
  REG_NOTIFY_FILTER* = DWORD

# ============================================================
# Структуры — Service Control Manager (SCM)
# ============================================================
type
  SERVICE_STATUS* {.pure.} = object
    dwServiceType*:             DWORD
    dwCurrentState*:            DWORD
    dwControlsAccepted*:        DWORD
    dwWin32ExitCode*:           DWORD
    dwServiceSpecificExitCode*: DWORD
    dwCheckPoint*:              DWORD
    dwWaitHint*:                DWORD

  SERVICE_STATUS_PROCESS* {.pure.} = object
    dwServiceType*:             DWORD
    dwCurrentState*:            DWORD
    dwControlsAccepted*:        DWORD
    dwWin32ExitCode*:           DWORD
    dwServiceSpecificExitCode*: DWORD
    dwCheckPoint*:              DWORD
    dwWaitHint*:                DWORD
    dwProcessId*:               DWORD
    dwServiceFlags*:            DWORD

  ENUM_SERVICE_STATUSW* {.pure.} = object
    lpServiceName*:   LPWSTR
    lpDisplayName*:   LPWSTR
    ServiceStatus*:   SERVICE_STATUS

  ENUM_SERVICE_STATUS_PROCESSW* {.pure.} = object
    lpServiceName*:    LPWSTR
    lpDisplayName*:    LPWSTR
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
    fIsLocked*:       DWORD
    lpLockOwner*:     LPWSTR
    dwLockDuration*:  DWORD

  SERVICE_DESCRIPTION_W* {.pure.} = object
    lpDescription*: LPWSTR

  SERVICE_FAILURE_ACTIONSW* {.pure.} = object
    dwResetPeriod*: DWORD
    lpRebootMsg*:   LPWSTR
    lpCommand*:     LPWSTR
    cActions*:      DWORD
    lpsaActions*:   ptr SC_ACTION

  SC_ACTION* {.pure.} = object
    Type*:  DWORD    ## SC_ACTION_TYPE
    Delay*: DWORD    ## задержка в миллисекундах

  SERVICE_DELAYED_AUTO_START_INFO* {.pure.} = object
    fDelayedAutostart*: BOOL

  SERVICE_TRIGGER_SPECIFIC_DATA_ITEM* {.pure.} = object
    dwDataType*: DWORD
    cbData*:     DWORD
    pData*:      LPBYTE

  SERVICE_TRIGGER* {.pure.} = object
    dwTriggerType*:    DWORD
    dwAction*:         DWORD
    pTriggerSubtype*:  pointer   ## ptr GUID
    cDataItems*:       DWORD
    pDataItems*:       ptr SERVICE_TRIGGER_SPECIFIC_DATA_ITEM

  SERVICE_TRIGGER_INFO* {.pure.} = object
    cTriggers*: DWORD
    pTriggers*: ptr SERVICE_TRIGGER
    pReserved*: LPBYTE

  ## callback для ServiceMain и Handler
  LPSERVICE_MAIN_FUNCTIONW* = proc(dwArgc: DWORD; lpszArgv: ptr LPWSTR) {.stdcall.}
  LPHANDLER_FUNCTION*       = proc(dwControl: DWORD) {.stdcall.}
  LPHANDLER_FUNCTION_EX*    = proc(dwControl: DWORD; dwEventType: DWORD;
                                   lpEventData: LPVOID; lpContext: LPVOID): DWORD {.stdcall.}

  SERVICE_TABLE_ENTRYW* {.pure.} = object
    lpServiceName*: LPWSTR
    lpServiceProc*: LPSERVICE_MAIN_FUNCTIONW

# ============================================================
# Структуры — LSA Policy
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

  POLICY_AUDIT_EVENTS_INFO* {.pure.} = object
    AuditingMode*:       BOOL
    EventAuditingOptions*: ptr DWORD
    MaximumAuditEventCount*: ULONG

  POLICY_PRIMARY_DOMAIN_INFO* {.pure.} = object
    Name*: LSA_UNICODE_STRING
    Sid*:  PSID

  POLICY_DNS_DOMAIN_INFO* {.pure.} = object
    Name*:           LSA_UNICODE_STRING
    DnsDomainName*:  LSA_UNICODE_STRING
    DnsForestName*:  LSA_UNICODE_STRING
    DomainGuid*:     array[16, BYTE]
    Sid*:            PSID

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
# Структуры — EventLog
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
    ## После этой структуры в буфере следуют: имя источника, имя компьютера,
    ## SID пользователя, строки, двоичные данные

  EVENTLOG_FULL_INFORMATION* {.pure.} = object
    dwFull*: DWORD

# ============================================================
# Структуры — DPAPI (CryptProtectData)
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
# Структуры — CryptoAPI (Legacy)
# ============================================================
type
  CRYPT_INTEGER_BLOB* {.pure.} = object
    cbData*: DWORD
    pbData*: LPBYTE

  CRYPT_UINT_BLOB*    = CRYPT_INTEGER_BLOB
  CRYPT_OBJID_BLOB*   = CRYPT_INTEGER_BLOB
  CRYPT_DER_BLOB*     = CRYPT_INTEGER_BLOB
  CRYPT_ATTR_BLOB*    = CRYPT_INTEGER_BLOB
  CRYPT_DIGEST_BLOB*  = CRYPT_INTEGER_BLOB
  CRYPT_HASH_BLOB*    = CRYPT_INTEGER_BLOB
  CRYPT_DATA_BLOB*    = CRYPT_INTEGER_BLOB
  CERT_NAME_BLOB*     = CRYPT_INTEGER_BLOB
  CERT_RDN_VALUE_BLOB* = CRYPT_INTEGER_BLOB

  CRYPT_ALGORITHM_IDENTIFIER* {.pure.} = object
    pszObjId*:  LPSTR
    Parameters*: CRYPT_INTEGER_BLOB

  CRYPT_BIT_BLOB* {.pure.} = object
    cbData*:       DWORD
    pbData*:       LPBYTE
    cUnusedBits*:  DWORD

  CRYPT_PROVIDER_INFO* {.pure.} = object
    pwszContainerName*: LPWSTR
    pwszProvName*:      LPWSTR
    dwProvType*:        DWORD
    dwFlags*:           DWORD
    cProvParam*:        DWORD
    rgProvParam*:       pointer
    dwKeySpec*:         DWORD

# ============================================================
# Структуры — вход в систему (Logon)
# ============================================================
type
  QUOTA_LIMITS* {.pure.} = object
    PagedPoolLimit*:        SIZE_T
    NonPagedPoolLimit*:     SIZE_T
    MinimumWorkingSetSize*: SIZE_T
    MaximumWorkingSetSize*: SIZE_T
    PagefileLimit*:         SIZE_T
    TimeLimit*:             LARGE_INTEGER

  LOGON_HOURS* {.pure.} = object
    UnitsPerWeek*: USHORT
    LogonHours*:   LPBYTE

# ============================================================
# Константы — реестр: корневые разделы (HKEY)
# ============================================================
const
  HKEY_CLASSES_ROOT*        = cast[HKEY](0x80000000'u)
  HKEY_CURRENT_USER*        = cast[HKEY](0x80000001'u)
  HKEY_LOCAL_MACHINE*       = cast[HKEY](0x80000002'u)
  HKEY_USERS*               = cast[HKEY](0x80000003'u)
  HKEY_PERFORMANCE_DATA*    = cast[HKEY](0x80000004'u)
  HKEY_PERFORMANCE_TEXT*    = cast[HKEY](0x80000050'u)
  HKEY_PERFORMANCE_NLSTEXT* = cast[HKEY](0x80000060'u)
  HKEY_CURRENT_CONFIG*      = cast[HKEY](0x80000005'u)
  HKEY_DYN_DATA*            = cast[HKEY](0x80000006'u)
  HKEY_CURRENT_USER_LOCAL_SETTINGS* = cast[HKEY](0x80000007'u)

# ============================================================
# Константы — реестр: типы значений
# ============================================================
const
  REG_NONE*                       = 0.DWORD
  REG_SZ*                         = 1.DWORD  ## Unicode строка с нулём на конце
  REG_EXPAND_SZ*                  = 2.DWORD  ## Расширяемая строка (%PATH%)
  REG_BINARY*                     = 3.DWORD  ## Произвольные двоичные данные
  REG_DWORD*                      = 4.DWORD  ## 32-бит little-endian
  REG_DWORD_LITTLE_ENDIAN*        = 4.DWORD
  REG_DWORD_BIG_ENDIAN*           = 5.DWORD
  REG_LINK*                       = 6.DWORD  ## Символическая ссылка
  REG_MULTI_SZ*                   = 7.DWORD  ## Список строк
  REG_RESOURCE_LIST*              = 8.DWORD
  REG_FULL_RESOURCE_DESCRIPTOR*   = 9.DWORD
  REG_RESOURCE_REQUIREMENTS_LIST* = 10.DWORD
  REG_QWORD*                      = 11.DWORD ## 64-бит little-endian
  REG_QWORD_LITTLE_ENDIAN*        = 11.DWORD

# ============================================================
# Константы — реестр: права доступа (REGSAM)
# ============================================================
const
  KEY_QUERY_VALUE*         = 0x0001.REGSAM
  KEY_SET_VALUE*           = 0x0002.REGSAM
  KEY_CREATE_SUB_KEY*      = 0x0004.REGSAM
  KEY_ENUMERATE_SUB_KEYS*  = 0x0008.REGSAM
  KEY_NOTIFY*              = 0x0010.REGSAM
  KEY_CREATE_LINK*         = 0x0020.REGSAM
  KEY_WOW64_32KEY*         = 0x0200.REGSAM
  KEY_WOW64_64KEY*         = 0x0100.REGSAM
  KEY_WOW64_RES*           = 0x0300.REGSAM
  KEY_READ*                = 0x20019.REGSAM
  KEY_WRITE*               = 0x20006.REGSAM
  KEY_EXECUTE*             = KEY_READ
  KEY_ALL_ACCESS*          = 0xF003F.REGSAM

# ============================================================
# Константы — реестр: флаги RegCreateKeyEx
# ============================================================
const
  REG_OPTION_RESERVED*        = 0x00000000.DWORD
  REG_OPTION_NON_VOLATILE*    = 0x00000000.DWORD
  REG_OPTION_VOLATILE*        = 0x00000001.DWORD
  REG_OPTION_CREATE_LINK*     = 0x00000002.DWORD
  REG_OPTION_BACKUP_RESTORE*  = 0x00000004.DWORD
  REG_OPTION_OPEN_LINK*       = 0x00000008.DWORD

  REG_CREATED_NEW_KEY*        = 0x00000001.DWORD
  REG_OPENED_EXISTING_KEY*    = 0x00000002.DWORD

# ============================================================
# Константы — реестр: флаги RegNotifyChangeKeyValue
# ============================================================
const
  REG_NOTIFY_CHANGE_NAME*       = 0x00000001.DWORD
  REG_NOTIFY_CHANGE_ATTRIBUTES* = 0x00000002.DWORD
  REG_NOTIFY_CHANGE_LAST_SET*   = 0x00000004.DWORD
  REG_NOTIFY_CHANGE_SECURITY*   = 0x00000008.DWORD
  REG_NOTIFY_THREAD_AGNOSTIC*   = 0x10000000.DWORD

# ============================================================
# Константы — реестр: флаги RegLoadAppKey / RegSaveKey
# ============================================================
const
  REG_FORCE_RESTORE*           = 0x00000008.DWORD
  REG_WHOLE_HIVE_VOLATILE*     = 0x00000001.DWORD
  REG_REFRESH_HIVE*            = 0x00000002.DWORD
  REG_NO_LAZY_FLUSH*           = 0x00000004.DWORD
  REG_LATEST_FORMAT*           = 0x00000010.DWORD
  REG_STANDARD_FORMAT*         = 0x00000001.DWORD
  REG_SAVE_FORMAT_DEFAULT*     = 0x00000000.DWORD

# ============================================================
# Константы — ACE типы
# ============================================================
const
  ACCESS_MIN_MS_ACE_TYPE*               = 0x0.BYTE
  ACCESS_ALLOWED_ACE_TYPE*              = 0x0.BYTE
  ACCESS_DENIED_ACE_TYPE*               = 0x1.BYTE
  SYSTEM_AUDIT_ACE_TYPE*                = 0x2.BYTE
  SYSTEM_ALARM_ACE_TYPE*                = 0x3.BYTE
  ACCESS_MAX_MS_V2_ACE_TYPE*            = 0x3.BYTE
  ACCESS_ALLOWED_COMPOUND_ACE_TYPE*     = 0x4.BYTE
  ACCESS_MAX_MS_V3_ACE_TYPE*            = 0x4.BYTE
  ACCESS_MIN_MS_OBJECT_ACE_TYPE*        = 0x5.BYTE
  ACCESS_ALLOWED_OBJECT_ACE_TYPE*       = 0x5.BYTE
  ACCESS_DENIED_OBJECT_ACE_TYPE*        = 0x6.BYTE
  SYSTEM_AUDIT_OBJECT_ACE_TYPE*         = 0x7.BYTE
  SYSTEM_ALARM_OBJECT_ACE_TYPE*         = 0x8.BYTE
  ACCESS_MAX_MS_OBJECT_ACE_TYPE*        = 0x8.BYTE
  ACCESS_MAX_MS_V4_ACE_TYPE*            = 0x8.BYTE
  ACCESS_MAX_MS_ACE_TYPE*               = 0x8.BYTE
  ACCESS_ALLOWED_CALLBACK_ACE_TYPE*     = 0x9.BYTE
  ACCESS_DENIED_CALLBACK_ACE_TYPE*      = 0xA.BYTE
  ACCESS_ALLOWED_CALLBACK_OBJECT_ACE_TYPE*  = 0xB.BYTE
  ACCESS_DENIED_CALLBACK_OBJECT_ACE_TYPE*   = 0xC.BYTE
  SYSTEM_AUDIT_CALLBACK_ACE_TYPE*       = 0xD.BYTE
  SYSTEM_ALARM_CALLBACK_ACE_TYPE*       = 0xE.BYTE
  SYSTEM_AUDIT_CALLBACK_OBJECT_ACE_TYPE*    = 0xF.BYTE
  SYSTEM_ALARM_CALLBACK_OBJECT_ACE_TYPE*    = 0x10.BYTE
  SYSTEM_MANDATORY_LABEL_ACE_TYPE*      = 0x11.BYTE
  SYSTEM_RESOURCE_ATTRIBUTE_ACE_TYPE*   = 0x12.BYTE
  SYSTEM_SCOPED_POLICY_ID_ACE_TYPE*     = 0x13.BYTE
  SYSTEM_PROCESS_TRUST_LABEL_ACE_TYPE*  = 0x14.BYTE
  SYSTEM_ACCESS_FILTER_ACE_TYPE*        = 0x15.BYTE

# ============================================================
# Константы — ACE флаги
# ============================================================
const
  OBJECT_INHERIT_ACE*           = 0x01.BYTE
  CONTAINER_INHERIT_ACE*        = 0x02.BYTE
  NO_PROPAGATE_INHERIT_ACE*     = 0x04.BYTE
  INHERIT_ONLY_ACE*             = 0x08.BYTE
  INHERITED_ACE*                = 0x10.BYTE
  VALID_INHERIT_FLAGS*          = 0x1F.BYTE
  SUCCESSFUL_ACCESS_ACE_FLAG*   = 0x40.BYTE
  FAILED_ACCESS_ACE_FLAG*       = 0x80.BYTE

# ============================================================
# Константы — Security Descriptor Control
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

# ============================================================
# Константы — Security Information (SECURITY_INFORMATION)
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
# Константы — Token Type
# ============================================================
const
  TokenPrimary*       = 1.TOKEN_TYPE_T
  TokenImpersonation* = 2.TOKEN_TYPE_T

# ============================================================
# Константы — Уровни олицетворения
# ============================================================
const
  SecurityAnonymous*      = 0.DWORD
  SecurityIdentification* = 1.DWORD
  SecurityImpersonation*  = 2.DWORD
  SecurityDelegation*     = 3.DWORD



# ============================================================
# Константы — Привилегии SID_AND_ATTRIBUTES.Attributes
# ============================================================
const
  SE_PRIVILEGE_ENABLED_BY_DEFAULT* = 0x00000001.DWORD
  SE_PRIVILEGE_ENABLED*            = 0x00000002.DWORD
  SE_PRIVILEGE_REMOVED*            = 0x00000004.DWORD
  SE_PRIVILEGE_USED_FOR_ACCESS*    = 0x80000000.DWORD
  SE_PRIVILEGE_VALID_ATTRIBUTES*   = SE_PRIVILEGE_ENABLED_BY_DEFAULT or
                                      SE_PRIVILEGE_ENABLED or
                                      SE_PRIVILEGE_REMOVED or
                                      SE_PRIVILEGE_USED_FOR_ACCESS

# Флаги AdjustTokenPrivileges
const
  SE_PRIVILEGE_ALL_VALID* = SE_PRIVILEGE_VALID_ATTRIBUTES

# ============================================================
# Константы — имена привилегий (SE_xxx_NAME)
# ============================================================
const
  SE_CREATE_TOKEN_NAME*             = "SeCreateTokenPrivilege"
  SE_ASSIGNPRIMARYTOKEN_NAME*       = "SeAssignPrimaryTokenPrivilege"
  SE_LOCK_MEMORY_NAME*              = "SeLockMemoryPrivilege"
  SE_INCREASE_QUOTA_NAME*           = "SeIncreaseQuotaPrivilege"
  SE_UNSOLICITED_INPUT_NAME*        = "SeUnsolicitedInputPrivilege"
  SE_MACHINE_ACCOUNT_NAME*          = "SeMachineAccountPrivilege"
  SE_TCB_NAME*                      = "SeTcbPrivilege"
  SE_SECURITY_NAME*                 = "SeSecurityPrivilege"
  SE_TAKE_OWNERSHIP_NAME*           = "SeTakeOwnershipPrivilege"
  SE_LOAD_DRIVER_NAME*              = "SeLoadDriverPrivilege"
  SE_SYSTEM_PROFILE_NAME*           = "SeSystemProfilePrivilege"
  SE_SYSTEMTIME_NAME*               = "SeSystemtimePrivilege"
  SE_PROF_SINGLE_PROCESS_NAME*      = "SeProfileSingleProcessPrivilege"
  SE_INC_BASE_PRIORITY_NAME*        = "SeIncreaseBasePriorityPrivilege"
  SE_CREATE_PAGEFILE_NAME*          = "SeCreatePagefilePrivilege"
  SE_CREATE_PERMANENT_NAME*         = "SeCreatePermanentPrivilege"
  SE_BACKUP_NAME*                   = "SeBackupPrivilege"
  SE_RESTORE_NAME*                  = "SeRestorePrivilege"
  SE_SHUTDOWN_NAME*                 = "SeShutdownPrivilege"
  SE_DEBUG_NAME*                    = "SeDebugPrivilege"
  SE_AUDIT_NAME*                    = "SeAuditPrivilege"
  SE_SYSTEM_ENVIRONMENT_NAME*       = "SeSystemEnvironmentPrivilege"
  SE_CHANGE_NOTIFY_NAME*            = "SeChangeNotifyPrivilege"
  SE_REMOTE_SHUTDOWN_NAME*          = "SeRemoteShutdownPrivilege"
  SE_UNDOCK_NAME*                   = "SeUndockPrivilege"
  SE_SYNC_AGENT_NAME*               = "SeSyncAgentPrivilege"
  SE_ENABLE_DELEGATION_NAME*        = "SeEnableDelegationPrivilege"
  SE_MANAGE_VOLUME_NAME*            = "SeManageVolumePrivilege"
  SE_IMPERSONATE_NAME*              = "SeImpersonatePrivilege"
  SE_CREATE_GLOBAL_NAME*            = "SeCreateGlobalPrivilege"
  SE_TRUSTED_CREDMAN_ACCESS_NAME*   = "SeTrustedCredManAccessPrivilege"
  SE_RELABEL_NAME*                  = "SeRelabelPrivilege"
  SE_INC_WORKING_SET_NAME*          = "SeIncreaseWorkingSetPrivilege"
  SE_TIME_ZONE_NAME*                = "SeTimeZonePrivilege"
  SE_CREATE_SYMBOLIC_LINK_NAME*     = "SeCreateSymbolicLinkPrivilege"
  SE_DELEGATE_SESSION_USER_IMPERSONATE_NAME* = "SeDelegateSessionUserImpersonatePrivilege"

# ============================================================
# Константы — SID_AND_ATTRIBUTES.Attributes (группы)
# ============================================================
const
  SE_GROUP_MANDATORY*           = 0x00000001.DWORD
  SE_GROUP_ENABLED_BY_DEFAULT*  = 0x00000002.DWORD
  SE_GROUP_ENABLED*             = 0x00000004.DWORD
  SE_GROUP_OWNER*               = 0x00000008.DWORD
  SE_GROUP_USE_FOR_DENY_ONLY*   = 0x00000010.DWORD
  SE_GROUP_INTEGRITY*           = 0x00000020.DWORD
  SE_GROUP_INTEGRITY_ENABLED*   = 0x00000040.DWORD
  SE_GROUP_LOGON_ID*            = 0xC0000000.DWORD
  SE_GROUP_RESOURCE*            = 0x20000000.DWORD

# ============================================================
# Константы — права доступа к токену
# ============================================================
const
  TOKEN_ASSIGN_PRIMARY*    = 0x0001.DWORD
  TOKEN_DUPLICATE*         = 0x0002.DWORD
  TOKEN_IMPERSONATE*       = 0x0004.DWORD
  TOKEN_QUERY*             = 0x0008.DWORD
  TOKEN_QUERY_SOURCE*      = 0x0010.DWORD
  TOKEN_ADJUST_PRIVILEGES* = 0x0020.DWORD
  TOKEN_ADJUST_GROUPS*     = 0x0040.DWORD
  TOKEN_ADJUST_DEFAULT*    = 0x0080.DWORD
  TOKEN_ADJUST_SESSIONID*  = 0x0100.DWORD
  TOKEN_ALL_ACCESS_P*      = 0x000F00FF.DWORD
  TOKEN_ALL_ACCESS*        = 0x000F01FF.DWORD
  TOKEN_READ*              = 0x00020008.DWORD
  TOKEN_WRITE*             = 0x000200E0.DWORD
  TOKEN_EXECUTE*           = 0x00020000.DWORD
  TOKEN_TRUST_CONSTRAINT_MASK* = 0x00000001.DWORD

# ============================================================
# Константы — Integrity Levels (метки целостности)
# ============================================================
const
  SECURITY_MANDATORY_UNTRUSTED_RID*       = 0x00000000.DWORD
  SECURITY_MANDATORY_LOW_RID*             = 0x00001000.DWORD
  SECURITY_MANDATORY_MEDIUM_RID*          = 0x00002000.DWORD
  SECURITY_MANDATORY_MEDIUM_PLUS_RID*     = 0x00002100.DWORD
  SECURITY_MANDATORY_HIGH_RID*            = 0x00003000.DWORD
  SECURITY_MANDATORY_SYSTEM_RID*          = 0x00004000.DWORD
  SECURITY_MANDATORY_PROTECTED_PROCESS_RID* = 0x00005000.DWORD

# ============================================================
# Константы — SID Authority
# ============================================================
const
  SECURITY_NULL_SID_AUTHORITY*:     array[6, BYTE] = [0'u8, 0, 0, 0, 0, 0]
  SECURITY_WORLD_SID_AUTHORITY*:    array[6, BYTE] = [0'u8, 0, 0, 0, 0, 1]
  SECURITY_LOCAL_SID_AUTHORITY*:    array[6, BYTE] = [0'u8, 0, 0, 0, 0, 2]
  SECURITY_CREATOR_SID_AUTHORITY*:  array[6, BYTE] = [0'u8, 0, 0, 0, 0, 3]
  SECURITY_NT_AUTHORITY*:           array[6, BYTE] = [0'u8, 0, 0, 0, 0, 5]
  SECURITY_APP_PACKAGE_AUTHORITY*:  array[6, BYTE] = [0'u8, 0, 0, 0, 0, 15]
  SECURITY_MANDATORY_LABEL_AUTHORITY*: array[6, BYTE] = [0'u8, 0, 0, 0, 0, 16]

# Часто используемые RID
const
  SECURITY_NULL_RID*                = 0.DWORD
  SECURITY_WORLD_RID*               = 0.DWORD  ## Everyone
  SECURITY_LOCAL_RID*               = 0.DWORD
  SECURITY_CREATOR_OWNER_RID*       = 0.DWORD
  SECURITY_CREATOR_GROUP_RID*       = 1.DWORD
  SECURITY_DIALUP_RID*              = 1.DWORD
  SECURITY_NETWORK_RID*             = 2.DWORD
  SECURITY_BATCH_RID*               = 3.DWORD
  SECURITY_INTERACTIVE_RID*         = 4.DWORD
  SECURITY_LOGON_IDS_RID*           = 5.DWORD
  SECURITY_SERVICE_RID*             = 6.DWORD
  SECURITY_ANONYMOUS_LOGON_RID*     = 7.DWORD
  SECURITY_PROXY_RID*               = 8.DWORD
  SECURITY_ENTERPRISE_CONTROLLERS_RID* = 9.DWORD
  SECURITY_PRINCIPAL_SELF_RID*      = 10.DWORD
  SECURITY_AUTHENTICATED_USER_RID*  = 11.DWORD
  SECURITY_RESTRICTED_CODE_RID*     = 12.DWORD
  SECURITY_TERMINAL_SERVER_RID*     = 13.DWORD
  SECURITY_LOCAL_SYSTEM_RID*        = 18.DWORD
  SECURITY_LOCAL_SERVICE_RID*       = 19.DWORD
  SECURITY_NETWORK_SERVICE_RID*     = 20.DWORD
  SECURITY_BUILTIN_DOMAIN_RID*      = 32.DWORD
  DOMAIN_ALIAS_RID_ADMINS*          = 544.DWORD
  DOMAIN_ALIAS_RID_USERS*           = 545.DWORD
  DOMAIN_ALIAS_RID_GUESTS*          = 546.DWORD
  DOMAIN_ALIAS_RID_POWER_USERS*     = 547.DWORD
  DOMAIN_ALIAS_RID_ACCOUNT_OPS*     = 548.DWORD
  DOMAIN_ALIAS_RID_SYSTEM_OPS*      = 549.DWORD
  DOMAIN_ALIAS_RID_PRINT_OPS*       = 550.DWORD
  DOMAIN_ALIAS_RID_BACKUP_OPS*      = 551.DWORD

# ============================================================
# Константы — Службы Windows (SCM)
# ============================================================
const
  # dwServiceType
  SERVICE_KERNEL_DRIVER*       = 0x00000001.DWORD
  SERVICE_FILE_SYSTEM_DRIVER*  = 0x00000002.DWORD
  SERVICE_ADAPTER*             = 0x00000004.DWORD
  SERVICE_RECOGNIZER_DRIVER*   = 0x00000008.DWORD
  SERVICE_DRIVER*              = SERVICE_KERNEL_DRIVER or
                                  SERVICE_FILE_SYSTEM_DRIVER or
                                  SERVICE_RECOGNIZER_DRIVER
  SERVICE_WIN32_OWN_PROCESS*   = 0x00000010.DWORD
  SERVICE_WIN32_SHARE_PROCESS* = 0x00000020.DWORD
  SERVICE_WIN32*               = SERVICE_WIN32_OWN_PROCESS or
                                  SERVICE_WIN32_SHARE_PROCESS
  SERVICE_USER_SERVICE*        = 0x00000040.DWORD
  SERVICE_USERSERVICE_INSTANCE* = 0x00000080.DWORD
  SERVICE_INTERACTIVE_PROCESS* = 0x00000100.DWORD
  SERVICE_PKG_SERVICE*         = 0x00000200.DWORD
  SERVICE_TYPE_ALL*            = SERVICE_WIN32 or SERVICE_ADAPTER or
                                  SERVICE_DRIVER or SERVICE_INTERACTIVE_PROCESS or
                                  SERVICE_USER_SERVICE or SERVICE_USERSERVICE_INSTANCE or
                                  SERVICE_PKG_SERVICE

  # dwStartType
  SERVICE_BOOT_START*          = 0x00000000.DWORD
  SERVICE_SYSTEM_START*        = 0x00000001.DWORD
  SERVICE_AUTO_START*          = 0x00000002.DWORD
  SERVICE_DEMAND_START*        = 0x00000003.DWORD
  SERVICE_DISABLED*            = 0x00000004.DWORD

  # dwErrorControl
  SERVICE_ERROR_IGNORE*        = 0x00000000.DWORD
  SERVICE_ERROR_NORMAL*        = 0x00000001.DWORD
  SERVICE_ERROR_SEVERE*        = 0x00000002.DWORD
  SERVICE_ERROR_CRITICAL*      = 0x00000003.DWORD

  # dwCurrentState
  SERVICE_STOPPED*             = 0x00000001.DWORD
  SERVICE_START_PENDING*       = 0x00000002.DWORD
  SERVICE_STOP_PENDING*        = 0x00000003.DWORD
  SERVICE_RUNNING*             = 0x00000004.DWORD
  SERVICE_CONTINUE_PENDING*    = 0x00000005.DWORD
  SERVICE_PAUSE_PENDING*       = 0x00000006.DWORD
  SERVICE_PAUSED*              = 0x00000007.DWORD

  # dwControlsAccepted
  SERVICE_ACCEPT_STOP*                  = 0x00000001.DWORD
  SERVICE_ACCEPT_PAUSE_CONTINUE*        = 0x00000002.DWORD
  SERVICE_ACCEPT_SHUTDOWN*              = 0x00000004.DWORD
  SERVICE_ACCEPT_PARAMCHANGE*           = 0x00000008.DWORD
  SERVICE_ACCEPT_NETBINDCHANGE*         = 0x00000010.DWORD
  SERVICE_ACCEPT_HARDWAREPROFILECHANGE* = 0x00000020.DWORD
  SERVICE_ACCEPT_POWEREVENT*            = 0x00000040.DWORD
  SERVICE_ACCEPT_SESSIONCHANGE*         = 0x00000080.DWORD
  SERVICE_ACCEPT_PRESHUTDOWN*           = 0x00000100.DWORD
  SERVICE_ACCEPT_TIMECHANGE*            = 0x00000200.DWORD
  SERVICE_ACCEPT_TRIGGEREVENT*          = 0x00000400.DWORD
  SERVICE_ACCEPT_USER_LOGOFF*           = 0x00000800.DWORD
  SERVICE_ACCEPT_LOWRESOURCES*          = 0x00002000.DWORD
  SERVICE_ACCEPT_SYSTEMLOWRESOURCES*    = 0x00004000.DWORD

  # Управляющие коды Service Control
  SERVICE_CONTROL_STOP*           = 0x00000001.DWORD
  SERVICE_CONTROL_PAUSE*          = 0x00000002.DWORD
  SERVICE_CONTROL_CONTINUE*       = 0x00000003.DWORD
  SERVICE_CONTROL_INTERROGATE*    = 0x00000004.DWORD
  SERVICE_CONTROL_SHUTDOWN*       = 0x00000005.DWORD
  SERVICE_CONTROL_PARAMCHANGE*    = 0x00000006.DWORD
  SERVICE_CONTROL_NETBINDADD*     = 0x00000007.DWORD
  SERVICE_CONTROL_NETBINDREMOVE*  = 0x00000008.DWORD
  SERVICE_CONTROL_NETBINDENABLE*  = 0x00000009.DWORD
  SERVICE_CONTROL_NETBINDDISABLE* = 0x0000000A.DWORD
  SERVICE_CONTROL_DEVICEEVENT*    = 0x0000000B.DWORD
  SERVICE_CONTROL_HARDWAREPROFILECHANGE* = 0x0000000C.DWORD
  SERVICE_CONTROL_POWEREVENT*     = 0x0000000D.DWORD
  SERVICE_CONTROL_SESSIONCHANGE*  = 0x0000000E.DWORD
  SERVICE_CONTROL_PRESHUTDOWN*    = 0x0000000F.DWORD
  SERVICE_CONTROL_TIMECHANGE*     = 0x00000010.DWORD
  SERVICE_CONTROL_TRIGGEREVENT*   = 0x00000020.DWORD
  SERVICE_CONTROL_LOWRESOURCES*   = 0x00000060.DWORD
  SERVICE_CONTROL_SYSTEMLOWRESOURCES* = 0x00000061.DWORD

  # SC_MANAGER права доступа
  SC_MANAGER_CONNECT*             = 0x0001.DWORD
  SC_MANAGER_CREATE_SERVICE*      = 0x0002.DWORD
  SC_MANAGER_ENUMERATE_SERVICE*   = 0x0004.DWORD
  SC_MANAGER_LOCK*                = 0x0008.DWORD
  SC_MANAGER_QUERY_LOCK_STATUS*   = 0x0010.DWORD
  SC_MANAGER_MODIFY_BOOT_CONFIG*  = 0x0020.DWORD
  SC_MANAGER_ALL_ACCESS*          = 0xF003F.DWORD

  # SERVICE права доступа
  SERVICE_QUERY_CONFIG*           = 0x0001.DWORD
  SERVICE_CHANGE_CONFIG*          = 0x0002.DWORD
  SERVICE_QUERY_STATUS*           = 0x0004.DWORD
  SERVICE_ENUMERATE_DEPENDENTS*   = 0x0008.DWORD
  SERVICE_START*                  = 0x0010.DWORD
  SERVICE_STOP*                   = 0x0020.DWORD
  SERVICE_PAUSE_CONTINUE*         = 0x0040.DWORD
  SERVICE_INTERROGATE*            = 0x0080.DWORD
  SERVICE_USER_DEFINED_CONTROL*   = 0x0100.DWORD
  SERVICE_ALL_ACCESS*             = 0xF01FF.DWORD

  # EnumServicesStatus dwServiceState
  SERVICE_ACTIVE*    = 0x00000001.DWORD
  SERVICE_INACTIVE*  = 0x00000002.DWORD
  SERVICE_STATE_ALL* = SERVICE_ACTIVE or SERVICE_INACTIVE

  # ChangeServiceConfig2 dwInfoLevel
  SERVICE_CONFIG_DESCRIPTION*             = 1.DWORD
  SERVICE_CONFIG_FAILURE_ACTIONS*         = 2.DWORD
  SERVICE_CONFIG_DELAYED_AUTO_START_INFO* = 3.DWORD
  SERVICE_CONFIG_FAILURE_ACTIONS_FLAG*    = 4.DWORD
  SERVICE_CONFIG_SERVICE_SID_INFO*        = 5.DWORD
  SERVICE_CONFIG_REQUIRED_PRIVILEGES_INFO* = 6.DWORD
  SERVICE_CONFIG_PRESHUTDOWN_INFO*        = 7.DWORD
  SERVICE_CONFIG_TRIGGER_INFO*            = 8.DWORD
  SERVICE_CONFIG_PREFERRED_NODE*          = 9.DWORD
  SERVICE_CONFIG_RUNLEVEL_INFO*           = 10.DWORD
  SERVICE_CONFIG_MANAGED_ACCOUNT*         = 11.DWORD
  SERVICE_CONFIG_LAUNCH_PROTECTED*        = 12.DWORD

  # SC_ACTION_TYPE
  SC_ACTION_NONE*        = 0.DWORD
  SC_ACTION_RESTART*     = 1.DWORD
  SC_ACTION_REBOOT*      = 2.DWORD
  SC_ACTION_RUN_COMMAND* = 3.DWORD

  SERVICE_NO_CHANGE* = 0xFFFFFFFF.DWORD

# ============================================================
# Константы — EventLog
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
# Константы — DPAPI (CryptProtectData)
# ============================================================
const
  CRYPTPROTECT_UI_FORBIDDEN*        = 0x1.DWORD
  CRYPTPROTECT_LOCAL_MACHINE*       = 0x4.DWORD
  CRYPTPROTECT_CRED_SYNC*           = 0x8.DWORD
  CRYPTPROTECT_AUDIT*               = 0x10.DWORD
  CRYPTPROTECT_NO_RECOVERY*         = 0x20.DWORD
  CRYPTPROTECT_VERIFY_PROTECTION*   = 0x40.DWORD
  CRYPTPROTECT_CRED_REGENERATE*     = 0x80.DWORD

  CRYPTPROTECT_PROMPT_ON_UNPROTECT* = 0x1.DWORD
  CRYPTPROTECT_PROMPT_ON_PROTECT*   = 0x2.DWORD
  CRYPTPROTECT_PROMPT_RESERVED*     = 0x4.DWORD
  CRYPTPROTECT_PROMPT_STRONG*       = 0x8.DWORD
  CRYPTPROTECT_PROMPT_REQUIRE_STRONG* = 0x10.DWORD

# ============================================================
# Константы — CryptoAPI: провайдеры и алгоритмы
# ============================================================
const
  # Типы провайдеров
  PROV_RSA_FULL*           = 1.DWORD
  PROV_RSA_SIG*            = 2.DWORD
  PROV_DSS*                = 3.DWORD
  PROV_FORTEZZA*           = 4.DWORD
  PROV_MS_EXCHANGE*        = 5.DWORD
  PROV_SSL*                = 6.DWORD
  PROV_RSA_SCHANNEL*       = 12.DWORD
  PROV_DSS_DH*             = 13.DWORD
  PROV_EC_ECDSA_SIG*       = 14.DWORD
  PROV_EC_ECNRA_SIG*       = 15.DWORD
  PROV_EC_ECDSA_FULL*      = 16.DWORD
  PROV_EC_ECNRA_FULL*      = 17.DWORD
  PROV_DH_SCHANNEL*        = 18.DWORD
  PROV_SPYRUS_LYNKS*       = 20.DWORD
  PROV_RNG*                = 21.DWORD
  PROV_INTEL_SEC*          = 22.DWORD
  PROV_REPLACE_OWF*        = 23.DWORD
  PROV_RSA_AES*            = 24.DWORD

  # Имена стандартных провайдеров
  MS_DEF_PROV_W*               = "Microsoft Base Cryptographic Provider v1.0"
  MS_ENHANCED_PROV_W*          = "Microsoft Enhanced Cryptographic Provider v1.0"
  MS_STRONG_PROV_W*            = "Microsoft Strong Cryptographic Provider"
  MS_DEF_RSA_SIG_PROV_W*       = "Microsoft RSA Signature Cryptographic Provider"
  MS_DEF_RSA_SCHANNEL_PROV_W*  = "Microsoft RSA SChannel Cryptographic Provider"
  MS_DEF_DSS_PROV_W*           = "Microsoft Base DSS Cryptographic Provider"
  MS_DEF_DSS_DH_PROV_W*        = "Microsoft Base DSS and Diffie-Hellman Cryptographic Provider"
  MS_ENH_DSS_DH_PROV_W*        = "Microsoft Enhanced DSS and Diffie-Hellman Cryptographic Provider"
  MS_DEF_DH_SCHANNEL_PROV_W*   = "Microsoft DH SChannel Cryptographic Provider"
  MS_SCARD_PROV_W*             = "Microsoft Base Smart Card Crypto Provider"
  MS_ENH_RSA_AES_PROV_W*       = "Microsoft Enhanced RSA and AES Cryptographic Provider"

  # Флаги CryptAcquireContext
  CRYPT_VERIFYCONTEXT*     = 0xF0000000.DWORD
  CRYPT_NEWKEYSET*         = 0x00000008.DWORD
  CRYPT_DELETEKEYSET*      = 0x00000010.DWORD
  CRYPT_MACHINE_KEYSET*    = 0x00000020.DWORD
  CRYPT_SILENT*            = 0x00000040.DWORD
  CRYPT_DEFAULT_CONTAINER_OPTIONAL* = 0x00000080.DWORD
  CRYPT_USER_KEYSET*       = 0x00001000.DWORD

  # ALG_ID — идентификаторы алгоритмов хэширования
  CALG_MD2*        = 0x00008001.DWORD
  CALG_MD4*        = 0x00008002.DWORD
  CALG_MD5*        = 0x00008003.DWORD
  CALG_SHA*        = 0x00008004.DWORD
  CALG_SHA1*       = 0x00008004.DWORD
  CALG_SHA_256*    = 0x0000800C.DWORD
  CALG_SHA_384*    = 0x0000800D.DWORD
  CALG_SHA_512*    = 0x0000800E.DWORD
  CALG_HMAC*       = 0x00008009.DWORD
  CALG_MAC*        = 0x00008005.DWORD

  # ALG_ID — симметричное шифрование
  CALG_DES*        = 0x00006601.DWORD
  CALG_3DES_112*   = 0x00006609.DWORD
  CALG_3DES*       = 0x00006603.DWORD
  CALG_RC2*        = 0x00006602.DWORD
  CALG_RC4*        = 0x00006801.DWORD
  CALG_RC5*        = 0x0000660D.DWORD
  CALG_AES*        = 0x00006611.DWORD
  CALG_AES_128*    = 0x0000660E.DWORD
  CALG_AES_192*    = 0x0000660F.DWORD
  CALG_AES_256*    = 0x00006610.DWORD

  # ALG_ID — асимметричное шифрование
  CALG_RSA_SIGN*   = 0x00002400.DWORD
  CALG_RSA_KEYX*   = 0x0000A400.DWORD
  CALG_DSS_SIGN*   = 0x00002200.DWORD
  CALG_DH_SF*      = 0x0000AA01.DWORD
  CALG_DH_EPHEM*   = 0x0000AA02.DWORD
  CALG_ECDH*       = 0x0000AA05.DWORD
  CALG_ECMQV*      = 0x0000A001.DWORD
  CALG_ECDSA*      = 0x00002203.DWORD

  # Флаги CryptGenKey / CryptImportKey
  CRYPT_EXPORTABLE*          = 0x00000001.DWORD
  CRYPT_USER_PROTECTED*      = 0x00000002.DWORD
  CRYPT_CREATE_SALT*         = 0x00000004.DWORD
  CRYPT_UPDATE_KEY*          = 0x00000008.DWORD
  CRYPT_NO_SALT*             = 0x00000010.DWORD
  CRYPT_PREGEN*              = 0x00000040.DWORD
  CRYPT_RECIPIENT*           = 0x00000010.DWORD
  CRYPT_INITIATOR*           = 0x00000040.DWORD
  CRYPT_ONLINE*              = 0x00000080.DWORD
  CRYPT_SF*                  = 0x00000100.DWORD
  CRYPT_CREATE_IV*           = 0x00000200.DWORD
  CRYPT_KEK*                 = 0x00000400.DWORD
  CRYPT_DATA_KEY*            = 0x00000800.DWORD
  CRYPT_VOLATILE*            = 0x00001000.DWORD
  CRYPT_SGCKEY*              = 0x00002000.DWORD
  CRYPT_ARCHIVABLE*          = 0x00004000.DWORD
  CRYPT_FORCE_KEY_PROTECTION_HIGH* = 0x00008000.DWORD

  # HP параметры хэша
  HP_ALGID*           = 0x0001.DWORD
  HP_HASHVAL*         = 0x0002.DWORD
  HP_HASHSIZE*        = 0x0004.DWORD
  HP_HMAC_INFO*       = 0x0005.DWORD
  HP_TLS1PRF_LABEL*   = 0x0006.DWORD
  HP_TLS1PRF_SEED*    = 0x0007.DWORD

  # KP параметры ключа
  KP_IV*              = 1.DWORD
  KP_SALT*            = 2.DWORD
  KP_PADDING*         = 3.DWORD
  KP_MODE*            = 4.DWORD
  KP_MODE_BITS*       = 5.DWORD
  KP_PERMISSIONS*     = 6.DWORD
  KP_ALGID*           = 7.DWORD
  KP_BLOCKLEN*        = 8.DWORD
  KP_KEYLEN*          = 9.DWORD
  KP_SALT_EX*         = 10.DWORD
  KP_P*               = 11.DWORD
  KP_G*               = 12.DWORD
  KP_Q*               = 13.DWORD
  KP_X*               = 14.DWORD
  KP_Y*               = 15.DWORD
  KP_RA*              = 16.DWORD
  KP_RB*              = 17.DWORD
  KP_INFO*            = 18.DWORD
  KP_EFFECTIVE_KEYLEN* = 19.DWORD
  KP_SCHANNEL_ALG*    = 20.DWORD

  # Флаги режима шифрования
  CRYPT_MODE_CBC*     = 1.DWORD
  CRYPT_MODE_ECB*     = 2.DWORD
  CRYPT_MODE_OFB*     = 3.DWORD
  CRYPT_MODE_CFB*     = 4.DWORD
  CRYPT_MODE_CTS*     = 5.DWORD

  # Флаги CryptEncrypt / CryptDecrypt
  CRYPT_OAEP*         = 0x00000040.DWORD

  # Флаги CryptSignHash / CryptVerifySignature
  CRYPT_NOHASHOID*    = 0x00000001.DWORD
  CRYPT_TYPE2_FORMAT* = 0x00000002.DWORD
  CRYPT_X931_FORMAT*  = 0x00000004.DWORD

  # Флаги CryptExportKey
  SIMPLEBLOB*         = 0x1.DWORD
  PUBLICKEYBLOB*      = 0x6.DWORD
  PRIVATEKEYBLOB*     = 0x7.DWORD
  PLAINTEXTKEYBLOB*   = 0x8.DWORD
  OPAQUEKEYBLOB*      = 0x9.DWORD
  PUBLICKEYBLOBEX*    = 0xA.DWORD
  SYMMETRICWRAPKEYBLOB* = 0xB.DWORD
  KEYSTATEBLOB*       = 0xC.DWORD



# ============================================================
# Константы — LogonUser dwLogonType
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
  LOGON32_PROVIDER_WINNT35*        = 1.DWORD
  LOGON32_PROVIDER_WINNT40*        = 2.DWORD
  LOGON32_PROVIDER_WINNT50*        = 3.DWORD
  LOGON32_PROVIDER_VIRTUAL*        = 4.DWORD

# ============================================================
# Константы — LSA Policy Rights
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

# ============================================================
# Константы — TRUSTEE_FORM
# ============================================================
const
  TRUSTEE_IS_SID*              = 0.TRUSTEE_FORM
  TRUSTEE_IS_NAME*             = 1.TRUSTEE_FORM
  TRUSTEE_BAD_FORM*            = 2.TRUSTEE_FORM
  TRUSTEE_IS_OBJECTS_AND_SID*  = 3.TRUSTEE_FORM
  TRUSTEE_IS_OBJECTS_AND_NAME* = 4.TRUSTEE_FORM

# ============================================================
# Константы — TRUSTEE_TYPE
# ============================================================
const
  TRUSTEE_IS_UNKNOWN*           = 0.TRUSTEE_TYPE
  TRUSTEE_IS_USER*              = 1.TRUSTEE_TYPE
  TRUSTEE_IS_GROUP*             = 2.TRUSTEE_TYPE
  TRUSTEE_IS_DOMAIN*            = 3.TRUSTEE_TYPE
  TRUSTEE_IS_ALIAS*             = 4.TRUSTEE_TYPE
  TRUSTEE_IS_WELL_KNOWN_GROUP*  = 5.TRUSTEE_TYPE
  TRUSTEE_IS_DELETED*           = 6.TRUSTEE_TYPE
  TRUSTEE_IS_INVALID*           = 7.TRUSTEE_TYPE
  TRUSTEE_IS_COMPUTER*          = 8.TRUSTEE_TYPE

# ============================================================
# Константы — ACCESS_MODE
# ============================================================
const
  NOT_USED_ACCESS*   = 0.ACCESS_MODE
  GRANT_ACCESS*      = 1.ACCESS_MODE
  SET_ACCESS*        = 2.ACCESS_MODE
  DENY_ACCESS*       = 3.ACCESS_MODE
  REVOKE_ACCESS*     = 4.ACCESS_MODE
  SET_AUDIT_SUCCESS* = 5.ACCESS_MODE
  SET_AUDIT_FAILURE* = 6.ACCESS_MODE

# ============================================================
# Константы — наследование ACE (grfInheritance)
# ============================================================
const
  NO_INHERITANCE*              = 0x0.DWORD
  SUB_OBJECTS_ONLY_INHERIT*    = 0x1.DWORD
  SUB_CONTAINERS_ONLY_INHERIT* = 0x2.DWORD
  SUB_CONTAINERS_AND_OBJECTS_INHERIT* = 0x3.DWORD
  INHERIT_NO_PROPAGATE*        = 0x4.DWORD
  INHERIT_ONLY*                = 0x8.DWORD
  INHERITED_ACCESS_ENTRY*      = 0x10.DWORD
  INHERITED_PARENT*            = 0x10000000.DWORD
  INHERITED_GRANDPARENT*       = 0x20000000.DWORD

# ============================================================
# Константы — PRIVILEGE_SET.Control
# ============================================================
const
  PRIVILEGE_SET_ALL_NECESSARY* = 1.DWORD

# ============================================================
# Константы — SE_OBJECT_TYPE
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
# Функции — Реестр Windows
# ============================================================

proc RegCloseKey*(hKey: HKEY): LSTATUS
  {.advapi, importc: "RegCloseKey".}
  ## Закрывает открытый раздел реестра.

proc RegConnectRegistryW*(lpMachineName: LPCWSTR; hKey: HKEY;
                           phkResult: ptr HKEY): LSTATUS
  {.advapi, importc: "RegConnectRegistryW".}
  ## Устанавливает соединение с предопределённым разделом на удалённом компьютере.

proc RegCreateKeyExW*(hKey: HKEY; lpSubKey: LPCWSTR; Reserved: DWORD;
                      lpClass: LPWSTR; dwOptions: DWORD; samDesired: REGSAM;
                      lpSecurityAttributes: ptr SECURITY_ATTRIBUTES;
                      phkResult: ptr HKEY; lpdwDisposition: LPDWORD): LSTATUS
  {.advapi, importc: "RegCreateKeyExW".}
  ## Создаёт раздел реестра или открывает существующий.
  ## lpdwDisposition: REG_CREATED_NEW_KEY или REG_OPENED_EXISTING_KEY.

proc RegCreateKeyTransactedW*(hKey: HKEY; lpSubKey: LPCWSTR; Reserved: DWORD;
                               lpClass: LPWSTR; dwOptions: DWORD; samDesired: REGSAM;
                               lpSecurityAttributes: ptr SECURITY_ATTRIBUTES;
                               phkResult: ptr HKEY; lpdwDisposition: LPDWORD;
                               hTransaction: HANDLE; pExtendedParemeter: PVOID): LSTATUS
  {.advapi, importc: "RegCreateKeyTransactedW".}

proc RegDeleteKeyExW*(hKey: HKEY; lpSubKey: LPCWSTR;
                      samDesired: REGSAM; Reserved: DWORD): LSTATUS
  {.advapi, importc: "RegDeleteKeyExW".}
  ## Удаляет подраздел и его значения. samDesired = KEY_WOW64_32KEY / KEY_WOW64_64KEY.

proc RegDeleteKeyTransactedW*(hKey: HKEY; lpSubKey: LPCWSTR; samDesired: REGSAM;
                               Reserved: DWORD; hTransaction: HANDLE;
                               pExtendedParameter: PVOID): LSTATUS
  {.advapi, importc: "RegDeleteKeyTransactedW".}

proc RegDeleteKeyValueW*(hKey: HKEY; lpSubKey: LPCWSTR;
                          lpValueName: LPCWSTR): LSTATUS
  {.advapi, importc: "RegDeleteKeyValueW".}

proc RegDeleteTreeW*(hKey: HKEY; lpSubKey: LPCWSTR): LSTATUS
  {.advapi, importc: "RegDeleteTreeW".}
  ## Рекурсивно удаляет подраздел со всеми вложенными разделами и значениями.

proc RegDeleteValueW*(hKey: HKEY; lpValueName: LPCWSTR): LSTATUS
  {.advapi, importc: "RegDeleteValueW".}
  ## Удаляет именованное значение из раздела реестра.

proc RegEnumKeyExW*(hKey: HKEY; dwIndex: DWORD; lpName: LPWSTR;
                    lpcchName: LPDWORD; lpReserved: LPDWORD;
                    lpClass: LPWSTR; lpcchClass: LPDWORD;
                    lpftLastWriteTime: ptr FILETIME): LSTATUS
  {.advapi, importc: "RegEnumKeyExW".}
  ## Перечисляет подразделы раздела реестра.

proc RegEnumValueW*(hKey: HKEY; dwIndex: DWORD; lpValueName: LPWSTR;
                    lpcchValueName: LPDWORD; lpReserved: LPDWORD;
                    lpType: LPDWORD; lpData: LPBYTE;
                    lpcbData: LPDWORD): LSTATUS
  {.advapi, importc: "RegEnumValueW".}
  ## Перечисляет значения раздела реестра.

proc RegFlushKey*(hKey: HKEY): LSTATUS
  {.advapi, importc: "RegFlushKey".}
  ## Записывает все атрибуты раздела на диск немедленно.

proc RegGetValueW*(hKey: HKEY; lpSubKey: LPCWSTR; lpValue: LPCWSTR;
                   dwFlags: DWORD; pdwType: LPDWORD;
                   pvData: PVOID; pcbData: LPDWORD): LSTATUS
  {.advapi, importc: "RegGetValueW".}
  ## Получает тип и данные именованного значения (Vista+). Рекомендуемая замена RegQueryValueEx.
  ## dwFlags: RRF_RT_xxx для фильтрации типов.

proc RegLoadAppKeyW*(lpFile: LPCWSTR; phkResult: ptr HKEY;
                     samDesired: REGSAM; dwOptions: DWORD;
                     Reserved: DWORD): LSTATUS
  {.advapi, importc: "RegLoadAppKeyW".}

proc RegLoadKeyW*(hKey: HKEY; lpSubKey: LPCWSTR;
                  lpFile: LPCWSTR): LSTATUS
  {.advapi, importc: "RegLoadKeyW".}

proc RegNotifyChangeKeyValue*(hKey: HKEY; bWatchSubtree: BOOL;
                               dwNotifyFilter: DWORD;
                               hEvent: HANDLE;
                               fAsynchronous: BOOL): LSTATUS
  {.advapi, importc: "RegNotifyChangeKeyValue".}
  ## Уведомляет о изменениях в разделе реестра.

proc RegOpenCurrentUser*(samDesired: REGSAM; phkResult: ptr HKEY): LSTATUS
  {.advapi, importc: "RegOpenCurrentUser".}

proc RegOpenKeyExW*(hKey: HKEY; lpSubKey: LPCWSTR; ulOptions: DWORD;
                    samDesired: REGSAM; phkResult: ptr HKEY): LSTATUS
  {.advapi, importc: "RegOpenKeyExW".}
  ## Открывает раздел реестра с заданными правами доступа.

proc RegOpenKeyTransactedW*(hKey: HKEY; lpSubKey: LPCWSTR; ulOptions: DWORD;
                             samDesired: REGSAM; phkResult: ptr HKEY;
                             hTransaction: HANDLE; pExtendedParameter: PVOID): LSTATUS
  {.advapi, importc: "RegOpenKeyTransactedW".}

proc RegOpenUserClassesRoot*(hToken: HANDLE; dwOptions: DWORD;
                              samDesired: REGSAM; phkResult: ptr HKEY): LSTATUS
  {.advapi, importc: "RegOpenUserClassesRoot".}

proc RegQueryInfoKeyW*(hKey: HKEY; lpClass: LPWSTR; lpcchClass: LPDWORD;
                       lpReserved: LPDWORD; lpcSubKeys: LPDWORD;
                       lpcbMaxSubKeyLen: LPDWORD; lpcbMaxClassLen: LPDWORD;
                       lpcValues: LPDWORD; lpcbMaxValueNameLen: LPDWORD;
                       lpcbMaxValueLen: LPDWORD; lpcbSecurityDescriptor: LPDWORD;
                       lpftLastWriteTime: ptr FILETIME): LSTATUS
  {.advapi, importc: "RegQueryInfoKeyW".}
  ## Возвращает информацию о разделе реестра.

proc RegQueryMultipleValuesW*(hKey: HKEY; val_list: ptr VALENT_W;
                               num_vals: DWORD; lpValueBuf: LPWSTR;
                               ldwTotsize: LPDWORD): LSTATUS
  {.advapi, importc: "RegQueryMultipleValuesW".}

proc RegQueryValueExW*(hKey: HKEY; lpValueName: LPCWSTR;
                       lpReserved: LPDWORD; lpType: LPDWORD;
                       lpData: LPBYTE; lpcbData: LPDWORD): LSTATUS
  {.advapi, importc: "RegQueryValueExW".}
  ## Читает тип и данные именованного значения реестра.

proc RegRenameKey*(hKey: HKEY; lpSubKeyName: LPCWSTR;
                   lpNewKeyName: LPCWSTR): LSTATUS
  {.advapi, importc: "RegRenameKey".}

proc RegRestoreKeyW*(hKey: HKEY; lpFile: LPCWSTR; dwFlags: DWORD): LSTATUS
  {.advapi, importc: "RegRestoreKeyW".}

proc RegSaveKeyExW*(hKey: HKEY; lpFile: LPCWSTR;
                    lpSecurityAttributes: ptr SECURITY_ATTRIBUTES;
                    Flags: DWORD): LSTATUS
  {.advapi, importc: "RegSaveKeyExW".}

proc RegSaveKeyW*(hKey: HKEY; lpFile: LPCWSTR;
                  lpSecurityAttributes: ptr SECURITY_ATTRIBUTES): LSTATUS
  {.advapi, importc: "RegSaveKeyW".}

proc RegSetKeyValueW*(hKey: HKEY; lpSubKey: LPCWSTR; lpValueName: LPCWSTR;
                      dwType: DWORD; lpData: LPCVOID; cbData: DWORD): LSTATUS
  {.advapi, importc: "RegSetKeyValueW".}
  ## Создаёт или заменяет значение в указанном подразделе (Vista+).

proc RegSetValueExW*(hKey: HKEY; lpValueName: LPCWSTR;
                     Reserved: DWORD; dwType: DWORD;
                     lpData: ptr BYTE; cbData: DWORD): LSTATUS
  {.advapi, importc: "RegSetValueExW".}
  ## Устанавливает тип и данные именованного значения реестра.

proc RegUnLoadKeyW*(hKey: HKEY; lpSubKey: LPCWSTR): LSTATUS
  {.advapi, importc: "RegUnLoadKeyW".}

proc RegDisablePredefinedCacheEx*(): LSTATUS
  {.advapi, importc: "RegDisablePredefinedCacheEx".}

proc RegOverridePredefKey*(hKey: HKEY; hNewHKey: HKEY): LSTATUS
  {.advapi, importc: "RegOverridePredefKey".}

proc RegGetKeySecurity*(hKey: HKEY; SecurityInformation: SECURITY_INFORMATION;
                         pSecurityDescriptor: PSECURITY_DESCRIPTOR;
                         lpcbSecurityDescriptor: LPDWORD): LSTATUS
  {.advapi, importc: "RegGetKeySecurity".}

proc RegSetKeySecurity*(hKey: HKEY; SecurityInformation: SECURITY_INFORMATION;
                         pSecurityDescriptor: PSECURITY_DESCRIPTOR): LSTATUS
  {.advapi, importc: "RegSetKeySecurity".}

# ============================================================
# Функции — SID
# ============================================================

proc AllocateAndInitializeSid*(pIdentifierAuthority: ptr SID_IDENTIFIER_AUTHORITY;
                                nSubAuthorityCount: BYTE;
                                nSubAuthority0, nSubAuthority1: DWORD;
                                nSubAuthority2, nSubAuthority3: DWORD;
                                nSubAuthority4, nSubAuthority5: DWORD;
                                nSubAuthority6, nSubAuthority7: DWORD;
                                pSid: ptr PSID): BOOL
  {.advapi, importc: "AllocateAndInitializeSid".}
  ## Выделяет и инициализирует SID с указанным числом компонентов.

proc FreeSid*(pSid: PSID): PVOID
  {.advapi, importc: "FreeSid".}
  ## Освобождает SID, выделенный AllocateAndInitializeSid.

proc InitializeSid*(Sid: PSID; pIdentifierAuthority: ptr SID_IDENTIFIER_AUTHORITY;
                    nSubAuthorityCount: BYTE): BOOL
  {.advapi, importc: "InitializeSid".}

proc IsValidSid*(pSid: PSID): BOOL
  {.advapi, importc: "IsValidSid".}

proc EqualSid*(pSid1, pSid2: PSID): BOOL
  {.advapi, importc: "EqualSid".}

proc EqualPrefixSid*(pSid1, pSid2: PSID): BOOL
  {.advapi, importc: "EqualPrefixSid".}

proc CopySid*(nDestinationSidLength: DWORD; pDestinationSid: PSID;
              pSourceSid: PSID): BOOL
  {.advapi, importc: "CopySid".}

proc GetLengthSid*(pSid: PSID): DWORD
  {.advapi, importc: "GetLengthSid".}

proc GetSidLengthRequired*(nSubAuthorityCount: UCHAR): DWORD
  {.advapi, importc: "GetSidLengthRequired".}

proc GetSidSubAuthority*(pSid: PSID; nSubAuthority: DWORD): LPDWORD
  {.advapi, importc: "GetSidSubAuthority".}

proc GetSidSubAuthorityCount*(pSid: PSID): ptr UCHAR
  {.advapi, importc: "GetSidSubAuthorityCount".}

proc GetSidIdentifierAuthority*(pSid: PSID): ptr SID_IDENTIFIER_AUTHORITY
  {.advapi, importc: "GetSidIdentifierAuthority".}

proc LookupAccountNameW*(lpSystemName: LPCWSTR; lpAccountName: LPCWSTR;
                          Sid: PSID; cbSid: LPDWORD;
                          ReferencedDomainName: LPWSTR;
                          cchReferencedDomainName: LPDWORD;
                          peUse: LPDWORD): BOOL
  {.advapi, importc: "LookupAccountNameW".}
  ## Получает SID по имени учётной записи.

proc LookupAccountSidW*(lpSystemName: LPCWSTR; Sid: PSID;
                         Name: LPWSTR; cchName: LPDWORD;
                         ReferencedDomainName: LPWSTR;
                         cchReferencedDomainName: LPDWORD;
                         peUse: LPDWORD): BOOL
  {.advapi, importc: "LookupAccountSidW".}
  ## Получает имя учётной записи по SID.

proc ConvertSidToStringSidW*(Sid: PSID; StringSid: ptr LPWSTR): BOOL
  {.advapi, importc: "ConvertSidToStringSidW".}
  ## Преобразует SID в строковый формат "S-1-...".

proc ConvertStringSidToSidW*(StringSid: LPCWSTR; Sid: ptr PSID): BOOL
  {.advapi, importc: "ConvertStringSidToSidW".}
  ## Парсит строку SID в бинарный формат.

proc CreateWellKnownSid*(WellKnownSidType: DWORD; DomainSid: PSID;
                          pSid: PSID; cbSid: LPDWORD): BOOL
  {.advapi, importc: "CreateWellKnownSid".}

proc IsWellKnownSid*(pSid: PSID; WellKnownSidType: DWORD): BOOL
  {.advapi, importc: "IsWellKnownSid".}

# ============================================================
# Функции — Security Descriptor
# ============================================================

proc InitializeSecurityDescriptor*(pSecurityDescriptor: PSECURITY_DESCRIPTOR;
                                    dwRevision: DWORD): BOOL
  {.advapi, importc: "InitializeSecurityDescriptor".}

proc IsValidSecurityDescriptor*(pSecurityDescriptor: PSECURITY_DESCRIPTOR): BOOL
  {.advapi, importc: "IsValidSecurityDescriptor".}

proc GetSecurityDescriptorLength*(pSecurityDescriptor: PSECURITY_DESCRIPTOR): DWORD
  {.advapi, importc: "GetSecurityDescriptorLength".}

proc GetSecurityDescriptorControl*(pSecurityDescriptor: PSECURITY_DESCRIPTOR;
                                    pControl: ptr SECURITY_DESCRIPTOR_CONTROL;
                                    lpdwRevision: LPDWORD): BOOL
  {.advapi, importc: "GetSecurityDescriptorControl".}

proc SetSecurityDescriptorControl*(pSecurityDescriptor: PSECURITY_DESCRIPTOR;
                                    ControlBitsOfInterest: SECURITY_DESCRIPTOR_CONTROL;
                                    ControlBitsToSet: SECURITY_DESCRIPTOR_CONTROL): BOOL
  {.advapi, importc: "SetSecurityDescriptorControl".}

proc GetSecurityDescriptorDacl*(pSecurityDescriptor: PSECURITY_DESCRIPTOR;
                                 lpbDaclPresent: LPBOOL; pDacl: ptr PACL;
                                 lpbDaclDefaulted: LPBOOL): BOOL
  {.advapi, importc: "GetSecurityDescriptorDacl".}

proc SetSecurityDescriptorDacl*(pSecurityDescriptor: PSECURITY_DESCRIPTOR;
                                 bDaclPresent: BOOL; pDacl: PACL;
                                 bDaclDefaulted: BOOL): BOOL
  {.advapi, importc: "SetSecurityDescriptorDacl".}

proc GetSecurityDescriptorSacl*(pSecurityDescriptor: PSECURITY_DESCRIPTOR;
                                 lpbSaclPresent: LPBOOL; pSacl: ptr PACL;
                                 lpbSaclDefaulted: LPBOOL): BOOL
  {.advapi, importc: "GetSecurityDescriptorSacl".}

proc SetSecurityDescriptorSacl*(pSecurityDescriptor: PSECURITY_DESCRIPTOR;
                                 bSaclPresent: BOOL; pSacl: PACL;
                                 bSaclDefaulted: BOOL): BOOL
  {.advapi, importc: "SetSecurityDescriptorSacl".}

proc GetSecurityDescriptorOwner*(pSecurityDescriptor: PSECURITY_DESCRIPTOR;
                                  pOwner: ptr PSID; lpbOwnerDefaulted: LPBOOL): BOOL
  {.advapi, importc: "GetSecurityDescriptorOwner".}

proc SetSecurityDescriptorOwner*(pSecurityDescriptor: PSECURITY_DESCRIPTOR;
                                  pOwner: PSID; bOwnerDefaulted: BOOL): BOOL
  {.advapi, importc: "SetSecurityDescriptorOwner".}

proc GetSecurityDescriptorGroup*(pSecurityDescriptor: PSECURITY_DESCRIPTOR;
                                  pGroup: ptr PSID; lpbGroupDefaulted: LPBOOL): BOOL
  {.advapi, importc: "GetSecurityDescriptorGroup".}

proc SetSecurityDescriptorGroup*(pSecurityDescriptor: PSECURITY_DESCRIPTOR;
                                  pGroup: PSID; bGroupDefaulted: BOOL): BOOL
  {.advapi, importc: "SetSecurityDescriptorGroup".}

proc GetSecurityDescriptorRMControl*(SecurityDescriptor: PSECURITY_DESCRIPTOR;
                                      RMControl: ptr UCHAR): DWORD
  {.advapi, importc: "GetSecurityDescriptorRMControl".}

proc MakeAbsoluteSD*(pSelfRelativeSecurityDescriptor: PSECURITY_DESCRIPTOR;
                     pAbsoluteSecurityDescriptor: PSECURITY_DESCRIPTOR;
                     lpdwAbsoluteSecurityDescriptorSize: LPDWORD;
                     pDacl: PACL; lpdwDaclSize: LPDWORD;
                     pSacl: PACL; lpdwSaclSize: LPDWORD;
                     pOwner: PSID; lpdwOwnerSize: LPDWORD;
                     pPrimaryGroup: PSID; lpdwPrimaryGroupSize: LPDWORD): BOOL
  {.advapi, importc: "MakeAbsoluteSD".}

proc MakeSelfRelativeSD*(pAbsoluteSecurityDescriptor: PSECURITY_DESCRIPTOR;
                          pSelfRelativeSecurityDescriptor: PSECURITY_DESCRIPTOR;
                          lpdwBufferLength: LPDWORD): BOOL
  {.advapi, importc: "MakeSelfRelativeSD".}

proc ConvertSecurityDescriptorToStringSecurityDescriptorW*(
  SecurityDescriptor: PSECURITY_DESCRIPTOR;
  RequestedStringSDRevision: DWORD;
  SecurityInformation: SECURITY_INFORMATION;
  StringSecurityDescriptor: ptr LPWSTR;
  StringSecurityDescriptorLen: LPDWORD): BOOL
  {.advapi, importc: "ConvertSecurityDescriptorToStringSecurityDescriptorW".}

proc ConvertStringSecurityDescriptorToSecurityDescriptorW*(
  StringSecurityDescriptor: LPCWSTR;
  StringSDRevision: DWORD;
  SecurityDescriptor: ptr PSECURITY_DESCRIPTOR;
  SecurityDescriptorSize: LPDWORD): BOOL
  {.advapi, importc: "ConvertStringSecurityDescriptorToSecurityDescriptorW".}

# ============================================================
# Функции — ACL
# ============================================================

proc InitializeAcl*(pAcl: PACL; nAclLength: DWORD; dwAclRevision: DWORD): BOOL
  {.advapi, importc: "InitializeAcl".}

proc IsValidAcl*(pAcl: PACL): BOOL
  {.advapi, importc: "IsValidAcl".}

proc GetAclInformation*(pAcl: PACL; pAclInformation: PVOID;
                         nAclInformationLength: DWORD;
                         dwAclInformationClass: DWORD): BOOL
  {.advapi, importc: "GetAclInformation".}

proc SetAclInformation*(pAcl: PACL; pAclInformation: PVOID;
                         nAclInformationLength: DWORD;
                         dwAclInformationClass: DWORD): BOOL
  {.advapi, importc: "SetAclInformation".}

proc AddAccessAllowedAce*(pAcl: PACL; dwAceRevision: DWORD;
                           AccessMask: DWORD; pSid: PSID): BOOL
  {.advapi, importc: "AddAccessAllowedAce".}

proc AddAccessAllowedAceEx*(pAcl: PACL; dwAceRevision: DWORD;
                              AceFlags: DWORD; AccessMask: DWORD;
                              pSid: PSID): BOOL
  {.advapi, importc: "AddAccessAllowedAceEx".}

proc AddAccessAllowedObjectAce*(pAcl: PACL; dwAceRevision: DWORD;
                                  AceFlags: DWORD; AccessMask: DWORD;
                                  ObjectTypeGuid: pointer;
                                  InheritedObjectTypeGuid: pointer;
                                  pSid: PSID): BOOL
  {.advapi, importc: "AddAccessAllowedObjectAce".}

proc AddAccessDeniedAce*(pAcl: PACL; dwAceRevision: DWORD;
                          AccessMask: DWORD; pSid: PSID): BOOL
  {.advapi, importc: "AddAccessDeniedAce".}

proc AddAccessDeniedAceEx*(pAcl: PACL; dwAceRevision: DWORD;
                             AceFlags: DWORD; AccessMask: DWORD;
                             pSid: PSID): BOOL
  {.advapi, importc: "AddAccessDeniedAceEx".}

proc AddAccessDeniedObjectAce*(pAcl: PACL; dwAceRevision: DWORD;
                                 AceFlags: DWORD; AccessMask: DWORD;
                                 ObjectTypeGuid: pointer;
                                 InheritedObjectTypeGuid: pointer;
                                 pSid: PSID): BOOL
  {.advapi, importc: "AddAccessDeniedObjectAce".}

proc AddAuditAccessAce*(pAcl: PACL; dwAceRevision: DWORD;
                         dwAccessMask: DWORD; pSid: PSID;
                         bAuditSuccess: BOOL; bAuditFailure: BOOL): BOOL
  {.advapi, importc: "AddAuditAccessAce".}

proc AddAuditAccessAceEx*(pAcl: PACL; dwAceRevision: DWORD;
                            AceFlags: DWORD; dwAccessMask: DWORD;
                            pSid: PSID; bAuditSuccess: BOOL;
                            bAuditFailure: BOOL): BOOL
  {.advapi, importc: "AddAuditAccessAceEx".}

proc AddMandatoryAce*(pAcl: PACL; dwAceRevision: DWORD;
                       AceFlags: DWORD; MandatoryPolicy: DWORD;
                       pLabelSid: PSID): BOOL
  {.advapi, importc: "AddMandatoryAce".}

proc DeleteAce*(pAcl: PACL; dwAceIndex: DWORD): BOOL
  {.advapi, importc: "DeleteAce".}

proc GetAce*(pAcl: PACL; dwAceIndex: DWORD; pAce: ptr PVOID): BOOL
  {.advapi, importc: "GetAce".}

proc FindFirstFreeAce*(pAcl: PACL; pAce: ptr PVOID): BOOL
  {.advapi, importc: "FindFirstFreeAce".}

proc SetEntriesInAclW*(cCountOfExplicitEntries: ULONG;
                        pListOfExplicitEntries: ptr EXPLICIT_ACCESS_W;
                        OldAcl: PACL; NewAcl: ptr PACL): DWORD
  {.advapi, importc: "SetEntriesInAclW".}

proc GetExplicitEntriesFromAclW*(pacl: PACL;
                                  pcCountOfExplicitEntries: ptr ULONG;
                                  pListOfExplicitEntries: ptr ptr EXPLICIT_ACCESS_W): DWORD
  {.advapi, importc: "GetExplicitEntriesFromAclW".}

# ============================================================
# Функции — Security Object / Named Object
# ============================================================

proc GetNamedSecurityInfoW*(pObjectName: LPWSTR;
                             ObjectType: DWORD;       ## SE_OBJECT_TYPE
                             SecurityInfo: SECURITY_INFORMATION;
                             ppsidOwner: ptr PSID; ppsidGroup: ptr PSID;
                             ppDacl: ptr PACL; ppSacl: ptr PACL;
                             ppSecurityDescriptor: ptr PSECURITY_DESCRIPTOR): DWORD
  {.advapi, importc: "GetNamedSecurityInfoW".}

proc SetNamedSecurityInfoW*(pObjectName: LPWSTR;
                             ObjectType: DWORD;
                             SecurityInfo: SECURITY_INFORMATION;
                             psidOwner: PSID; psidGroup: PSID;
                             pDacl: PACL; pSacl: PACL): DWORD
  {.advapi, importc: "SetNamedSecurityInfoW".}

proc GetSecurityInfo*(handle: HANDLE;
                      ObjectType: DWORD;
                      SecurityInfo: SECURITY_INFORMATION;
                      ppsidOwner: ptr PSID; ppsidGroup: ptr PSID;
                      ppDacl: ptr PACL; ppSacl: ptr PACL;
                      ppSecurityDescriptor: ptr PSECURITY_DESCRIPTOR): DWORD
  {.advapi, importc: "GetSecurityInfo".}

proc SetSecurityInfo*(handle: HANDLE;
                      ObjectType: DWORD;
                      SecurityInfo: SECURITY_INFORMATION;
                      psidOwner: PSID; psidGroup: PSID;
                      pDacl: PACL; pSacl: PACL): DWORD
  {.advapi, importc: "SetSecurityInfo".}

proc BuildSecurityDescriptorW*(pOwner: ptr TRUSTEE_W; pGroup: ptr TRUSTEE_W;
                                cCountOfAccessEntries: ULONG;
                                pListOfAccessEntries: ptr EXPLICIT_ACCESS_W;
                                cCountOfAuditEntries: ULONG;
                                pListOfAuditEntries: ptr EXPLICIT_ACCESS_W;
                                pOldSD: PSECURITY_DESCRIPTOR;
                                pSizeNewSD: LPDWORD;
                                pNewSD: ptr PSECURITY_DESCRIPTOR): DWORD
  {.advapi, importc: "BuildSecurityDescriptorW".}

proc BuildTrusteeWithSidW*(pTrustee: ptr TRUSTEE_W; pSid: PSID)
  {.advapi, importc: "BuildTrusteeWithSidW".}

proc BuildTrusteeWithNameW*(pTrustee: ptr TRUSTEE_W; pName: LPWSTR)
  {.advapi, importc: "BuildTrusteeWithNameW".}

proc BuildTrusteeWithObjectsAndSidW*(pTrustee: ptr TRUSTEE_W;
                                      pObjSid: ptr OBJECTS_AND_SID;
                                      pObjectGuid: pointer;
                                      pInheritedObjectGuid: pointer;
                                      pSid: PSID)
  {.advapi, importc: "BuildTrusteeWithObjectsAndSidW".}

proc BuildTrusteeWithObjectsAndNameW*(pTrustee: ptr TRUSTEE_W;
                                       pObjName: ptr OBJECTS_AND_NAME_W;
                                       ObjectType: DWORD;
                                       ObjectTypeName: LPWSTR;
                                       InheritedObjectTypeName: LPWSTR;
                                       Name: LPWSTR)
  {.advapi, importc: "BuildTrusteeWithObjectsAndNameW".}

proc GetTrusteeNameW*(pTrustee: ptr TRUSTEE_W): LPWSTR
  {.advapi, importc: "GetTrusteeNameW".}

proc GetTrusteeTypeW*(pTrustee: ptr TRUSTEE_W): TRUSTEE_TYPE
  {.advapi, importc: "GetTrusteeTypeW".}

proc GetTrusteeFormW*(pTrustee: ptr TRUSTEE_W): TRUSTEE_FORM
  {.advapi, importc: "GetTrusteeFormW".}

# ============================================================
# Функции — Токены доступа
# ============================================================

proc OpenProcessToken*(ProcessHandle: HANDLE; DesiredAccess: DWORD;
                        TokenHandle: ptr HANDLE): BOOL
  {.advapi, importc: "OpenProcessToken".}
  ## Открывает токен доступа, связанный с процессом.

proc OpenThreadToken*(ThreadHandle: HANDLE; DesiredAccess: DWORD;
                      OpenAsSelf: BOOL; TokenHandle: ptr HANDLE): BOOL
  {.advapi, importc: "OpenThreadToken".}

proc GetTokenInformation*(TokenHandle: HANDLE;
                           TokenInformationClass: TOKEN_INFORMATION_CLASS;
                           TokenInformation: PVOID;
                           TokenInformationLength: DWORD;
                           ReturnLength: LPDWORD): BOOL
  {.advapi, importc: "GetTokenInformation".}
  ## Получает информацию об указанном токене.

proc SetTokenInformation*(TokenHandle: HANDLE;
                           TokenInformationClass: TOKEN_INFORMATION_CLASS;
                           TokenInformation: PVOID;
                           TokenInformationLength: DWORD): BOOL
  {.advapi, importc: "SetTokenInformation".}

proc AdjustTokenPrivileges*(TokenHandle: HANDLE;
                              DisableAllPrivileges: BOOL;
                              NewState: ptr TOKEN_PRIVILEGES_T;
                              BufferLength: DWORD;
                              PreviousState: ptr TOKEN_PRIVILEGES_T;
                              ReturnLength: LPDWORD): BOOL
  {.advapi, importc: "AdjustTokenPrivileges".}
  ## Включает или выключает привилегии в токене.
  ## Возвращает TRUE даже если не все привилегии были установлены.
  ## Проверяйте GetLastError() == ERROR_NOT_ALL_ASSIGNED.

proc AdjustTokenGroups*(TokenHandle: HANDLE; ResetToDefault: BOOL;
                         NewState: ptr TOKEN_GROUPS_T; BufferLength: DWORD;
                         PreviousState: ptr TOKEN_GROUPS_T;
                         ReturnLength: LPDWORD): BOOL
  {.advapi, importc: "AdjustTokenGroups".}

proc DuplicateToken*(ExistingTokenHandle: HANDLE;
                     ImpersonationLevel: DWORD;
                     DuplicateTokenHandle: ptr HANDLE): BOOL
  {.advapi, importc: "DuplicateToken".}

proc DuplicateTokenEx*(hExistingToken: HANDLE; dwDesiredAccess: DWORD;
                        lpTokenAttributes: ptr SECURITY_ATTRIBUTES;
                        ImpersonationLevel: DWORD;
                        TokenType: TOKEN_TYPE_T;
                        phNewToken: ptr HANDLE): BOOL
  {.advapi, importc: "DuplicateTokenEx".}
  ## Создаёт дубликат токена с заданным типом и уровнем олицетворения.

proc CheckTokenMembership*(TokenHandle: HANDLE; SidToCheck: PSID;
                            IsMember: LPBOOL): BOOL
  {.advapi, importc: "CheckTokenMembership".}

proc CheckTokenCapability*(TokenHandle: HANDLE; CapabilitySidToCheck: PSID;
                            HasCapability: LPBOOL): BOOL
  {.advapi, importc: "CheckTokenCapability".}

proc IsTokenRestricted*(TokenHandle: HANDLE): BOOL
  {.advapi, importc: "IsTokenRestricted".}

proc CreateRestrictedToken*(ExistingTokenHandle: HANDLE; Flags: DWORD;
                             DisableSidCount: DWORD;
                             SidsToDisable: ptr SID_AND_ATTRIBUTES;
                             DeletePrivilegeCount: DWORD;
                             PrivilegesToDelete: ptr LUID_AND_ATTRIBUTES;
                             RestrictedSidCount: DWORD;
                             SidsToRestrict: ptr SID_AND_ATTRIBUTES;
                             NewTokenHandle: ptr HANDLE): BOOL
  {.advapi, importc: "CreateRestrictedToken".}

proc SetThreadToken*(Thread: ptr HANDLE; Token: HANDLE): BOOL
  {.advapi, importc: "SetThreadToken".}

# ============================================================
# Функции — Привилегии
# ============================================================

proc LookupPrivilegeNameW*(lpSystemName: LPCWSTR; lpLuid: ptr LUID;
                            lpName: LPWSTR; cchName: LPDWORD): BOOL
  {.advapi, importc: "LookupPrivilegeNameW".}
  ## Получает строковое имя привилегии по LUID.

proc LookupPrivilegeValueW*(lpSystemName: LPCWSTR; lpName: LPCWSTR;
                             lpLuid: ptr LUID): BOOL
  {.advapi, importc: "LookupPrivilegeValueW".}
  ## Получает LUID для привилегии по имени.

proc LookupPrivilegeDisplayNameW*(lpSystemName: LPCWSTR; lpName: LPCWSTR;
                                   lpDisplayName: LPWSTR;
                                   cchDisplayName: LPDWORD;
                                   lpLanguageId: LPDWORD): BOOL
  {.advapi, importc: "LookupPrivilegeDisplayNameW".}

proc PrivilegeCheck*(ClientToken: HANDLE;
                     RequiredPrivileges: ptr PRIVILEGE_SET;
                     pfResult: LPBOOL): BOOL
  {.advapi, importc: "PrivilegeCheck".}

# ============================================================
# Функции — Олицетворение (Impersonation)
# ============================================================

proc ImpersonateLoggedOnUser*(hToken: HANDLE): BOOL
  {.advapi, importc: "ImpersonateLoggedOnUser".}

proc ImpersonateSelf*(ImpersonationLevel: DWORD): BOOL
  {.advapi, importc: "ImpersonateSelf".}

proc ImpersonateAnonymousToken*(ThreadHandle: HANDLE): HANDLE
  {.advapi, importc: "ImpersonateAnonymousToken".}

proc RevertToSelf*(): BOOL
  {.advapi, importc: "RevertToSelf".}

proc ImpersonateNamedPipeClient*(hNamedPipe: HANDLE): BOOL
  {.advapi, importc: "ImpersonateNamedPipeClient".}

# ============================================================
# Функции — Вход в систему
# ============================================================

proc LogonUserW*(lpszUsername: LPCWSTR; lpszDomain: LPCWSTR;
                  lpszPassword: LPCWSTR; dwLogonType: DWORD;
                  dwLogonProvider: DWORD; phToken: ptr HANDLE): BOOL
  {.advapi, importc: "LogonUserW".}
  ## Выполняет вход пользователя и возвращает токен.

proc LogonUserExW*(lpszUsername: LPCWSTR; lpszDomain: LPCWSTR;
                    lpszPassword: LPCWSTR; dwLogonType: DWORD;
                    dwLogonProvider: DWORD; phToken: ptr HANDLE;
                    ppLogonSid: ptr PSID; ppProfileBuffer: ptr PVOID;
                    pdwProfileLength: LPDWORD;
                    pQuotaLimits: ptr QUOTA_LIMITS): BOOL
  {.advapi, importc: "LogonUserExW".}

proc CreateProcessAsUserW*(hToken: HANDLE;
                            lpApplicationName: LPCWSTR;
                            lpCommandLine: LPWSTR;
                            lpProcessAttributes: ptr SECURITY_ATTRIBUTES;
                            lpThreadAttributes: ptr SECURITY_ATTRIBUTES;
                            bInheritHandles: BOOL;
                            dwCreationFlags: DWORD;
                            lpEnvironment: LPVOID;
                            lpCurrentDirectory: LPCWSTR;
                            lpStartupInfo: ptr STARTUPINFOW;
                            lpProcessInformation: ptr PROCESS_INFORMATION): BOOL
  {.advapi, importc: "CreateProcessAsUserW".}
  ## Создаёт процесс от имени указанного пользователя (токена).

proc CreateProcessWithLogonW*(lpUsername: LPCWSTR; lpDomain: LPCWSTR;
                               lpPassword: LPCWSTR; dwLogonFlags: DWORD;
                               lpApplicationName: LPCWSTR;
                               lpCommandLine: LPWSTR;
                               dwCreationFlags: DWORD;
                               lpEnvironment: LPVOID;
                               lpCurrentDirectory: LPCWSTR;
                               lpStartupInfo: ptr STARTUPINFOW;
                               lpProcessInformation: ptr PROCESS_INFORMATION): BOOL
  {.advapi, importc: "CreateProcessWithLogonW".}

proc CreateProcessWithTokenW*(hToken: HANDLE; dwLogonFlags: DWORD;
                               lpApplicationName: LPCWSTR;
                               lpCommandLine: LPWSTR;
                               dwCreationFlags: DWORD;
                               lpEnvironment: LPVOID;
                               lpCurrentDirectory: LPCWSTR;
                               lpStartupInfo: ptr STARTUPINFOW;
                               lpProcessInformation: ptr PROCESS_INFORMATION): BOOL
  {.advapi, importc: "CreateProcessWithTokenW".}

# ============================================================
# Функции — SCM (Service Control Manager)
# ============================================================

proc OpenSCManagerW*(lpMachineName: LPCWSTR; lpDatabaseName: LPCWSTR;
                      dwDesiredAccess: DWORD): SC_HANDLE
  {.advapi, importc: "OpenSCManagerW".}
  ## Открывает базу данных диспетчера управления службами.

proc CloseServiceHandle*(hSCObject: SC_HANDLE): BOOL
  {.advapi, importc: "CloseServiceHandle".}

proc CreateServiceW*(hSCManager: SC_HANDLE;
                     lpServiceName: LPCWSTR; lpDisplayName: LPCWSTR;
                     dwDesiredAccess: DWORD; dwServiceType: DWORD;
                     dwStartType: DWORD; dwErrorControl: DWORD;
                     lpBinaryPathName: LPCWSTR; lpLoadOrderGroup: LPCWSTR;
                     lpdwTagId: LPDWORD; lpDependencies: LPCWSTR;
                     lpServiceStartName: LPCWSTR; lpPassword: LPCWSTR): SC_HANDLE
  {.advapi, importc: "CreateServiceW".}

proc DeleteService*(hService: SC_HANDLE): BOOL
  {.advapi, importc: "DeleteService".}

proc OpenServiceW*(hSCManager: SC_HANDLE; lpServiceName: LPCWSTR;
                   dwDesiredAccess: DWORD): SC_HANDLE
  {.advapi, importc: "OpenServiceW".}

proc StartServiceW*(hService: SC_HANDLE; dwNumServiceArgs: DWORD;
                    lpServiceArgVectors: ptr LPCWSTR): BOOL
  {.advapi, importc: "StartServiceW".}

proc ControlService*(hService: SC_HANDLE; dwControl: DWORD;
                     lpServiceStatus: ptr SERVICE_STATUS): BOOL
  {.advapi, importc: "ControlService".}

proc ControlServiceExW*(hService: SC_HANDLE; dwControl: DWORD;
                         dwInfoLevel: DWORD; pControlParams: PVOID): BOOL
  {.advapi, importc: "ControlServiceExW".}

proc QueryServiceStatus*(hService: SC_HANDLE;
                          lpServiceStatus: ptr SERVICE_STATUS): BOOL
  {.advapi, importc: "QueryServiceStatus".}

proc QueryServiceStatusEx*(hService: SC_HANDLE; InfoLevel: DWORD;
                            lpBuffer: LPBYTE; cbBufSize: DWORD;
                            pcbBytesNeeded: LPDWORD): BOOL
  {.advapi, importc: "QueryServiceStatusEx".}


proc QueryServiceConfig2W*(hService: SC_HANDLE; dwInfoLevel: DWORD;
                            lpBuffer: LPBYTE; cbBufSize: DWORD;
                            pcbBytesNeeded: LPDWORD): BOOL
  {.advapi, importc: "QueryServiceConfig2W".}

proc ChangeServiceConfigW*(hService: SC_HANDLE;
                            dwServiceType: DWORD; dwStartType: DWORD;
                            dwErrorControl: DWORD;
                            lpBinaryPathName: LPCWSTR;
                            lpLoadOrderGroup: LPCWSTR; lpdwTagId: LPDWORD;
                            lpDependencies: LPCWSTR;
                            lpServiceStartName: LPCWSTR;
                            lpPassword: LPCWSTR;
                            lpDisplayName: LPCWSTR): BOOL
  {.advapi, importc: "ChangeServiceConfigW".}

proc ChangeServiceConfig2W*(hService: SC_HANDLE; dwInfoLevel: DWORD;
                             lpInfo: PVOID): BOOL
  {.advapi, importc: "ChangeServiceConfig2W".}

proc EnumServicesStatusW*(hSCManager: SC_HANDLE; dwServiceType: DWORD;
                           dwServiceState: DWORD; lpServices: ptr ENUM_SERVICE_STATUSW;
                           cbBufSize: DWORD; pcbBytesNeeded: LPDWORD;
                           lpServicesReturned: LPDWORD;
                           lpResumeHandle: LPDWORD): BOOL
  {.advapi, importc: "EnumServicesStatusW".}

proc EnumServicesStatusExW*(hSCManager: SC_HANDLE; InfoLevel: DWORD;
                              dwServiceType: DWORD; dwServiceState: DWORD;
                              lpServices: LPBYTE; cbBufSize: DWORD;
                              pcbBytesNeeded: LPDWORD;
                              lpServicesReturned: LPDWORD;
                              lpResumeHandle: LPDWORD;
                              pszGroupName: LPCWSTR): BOOL
  {.advapi, importc: "EnumServicesStatusExW".}

proc EnumDependentServicesW*(hService: SC_HANDLE; dwServiceState: DWORD;
                              lpServices: ptr ENUM_SERVICE_STATUSW;
                              cbBufSize: DWORD; pcbBytesNeeded: LPDWORD;
                              lpServicesReturned: LPDWORD): BOOL
  {.advapi, importc: "EnumDependentServicesW".}

proc LockServiceDatabase*(hSCManager: SC_HANDLE): pointer
  {.advapi, importc: "LockServiceDatabase".}

proc UnlockServiceDatabase*(ScLock: pointer): BOOL
  {.advapi, importc: "UnlockServiceDatabase".}


proc NotifyServiceStatusChangeW*(hService: SC_HANDLE; dwNotifyMask: DWORD;
                                   pNotifyBuffer: PVOID): DWORD
  {.advapi, importc: "NotifyServiceStatusChangeW".}

proc GetServiceKeyNameW*(hSCManager: SC_HANDLE; lpDisplayName: LPCWSTR;
                          lpServiceName: LPWSTR; lpcchBuffer: LPDWORD): BOOL
  {.advapi, importc: "GetServiceKeyNameW".}

proc GetServiceDisplayNameW*(hSCManager: SC_HANDLE; lpServiceName: LPCWSTR;
                               lpDisplayName: LPWSTR; lpcchBuffer: LPDWORD): BOOL
  {.advapi, importc: "GetServiceDisplayNameW".}

proc RegisterServiceCtrlHandlerW*(lpServiceName: LPCWSTR;
                                    lpHandlerProc: LPHANDLER_FUNCTION): SERVICE_STATUS_HANDLE
  {.advapi, importc: "RegisterServiceCtrlHandlerW".}

proc RegisterServiceCtrlHandlerExW*(lpServiceName: LPCWSTR;
                                      lpHandlerProc: LPHANDLER_FUNCTION_EX;
                                      lpContext: LPVOID): SERVICE_STATUS_HANDLE
  {.advapi, importc: "RegisterServiceCtrlHandlerExW".}

proc SetServiceStatus*(hServiceStatus: SERVICE_STATUS_HANDLE;
                        lpServiceStatus: ptr SERVICE_STATUS): BOOL
  {.advapi, importc: "SetServiceStatus".}

proc StartServiceCtrlDispatcherW*(lpServiceStartTable: ptr SERVICE_TABLE_ENTRYW): BOOL
  {.advapi, importc: "StartServiceCtrlDispatcherW".}

# ============================================================
# Функции — EventLog
# ============================================================

proc OpenEventLogW*(lpUNCServerName: LPCWSTR; lpSourceName: LPCWSTR): HANDLE
  {.advapi, importc: "OpenEventLogW".}

proc OpenBackupEventLogW*(lpUNCServerName: LPCWSTR; lpFileName: LPCWSTR): HANDLE
  {.advapi, importc: "OpenBackupEventLogW".}

proc CloseEventLog*(hEventLog: HANDLE): BOOL
  {.advapi, importc: "CloseEventLog".}

proc RegisterEventSourceW*(lpUNCServerName: LPCWSTR;
                             lpSourceName: LPCWSTR): HANDLE
  {.advapi, importc: "RegisterEventSourceW".}

proc DeregisterEventSource*(hEventLog: HANDLE): BOOL
  {.advapi, importc: "DeregisterEventSource".}

proc ReportEventW*(hEventLog: HANDLE; wType: WORD; wCategory: WORD;
                   dwEventID: DWORD; lpUserSid: PSID; wNumStrings: WORD;
                   dwDataSize: DWORD; lpStrings: ptr LPCWSTR;
                   lpRawData: LPVOID): BOOL
  {.advapi, importc: "ReportEventW".}
  ## Записывает событие в журнал.

proc ReadEventLogW*(hEventLog: HANDLE; dwReadFlags: DWORD;
                    dwRecordOffset: DWORD; lpBuffer: LPVOID;
                    nNumberOfBytesToRead: DWORD; pnBytesRead: LPDWORD;
                    pnMinNumberOfBytesNeeded: LPDWORD): BOOL
  {.advapi, importc: "ReadEventLogW".}

proc GetEventLogInformation*(hEventLog: HANDLE; dwInfoLevel: DWORD;
                               lpBuffer: LPVOID; cbBufSize: DWORD;
                               pcbBytesNeeded: LPDWORD): BOOL
  {.advapi, importc: "GetEventLogInformation".}

proc GetNumberOfEventLogRecords*(hEventLog: HANDLE;
                                   NumberOfRecords: LPDWORD): BOOL
  {.advapi, importc: "GetNumberOfEventLogRecords".}

proc GetOldestEventLogRecord*(hEventLog: HANDLE;
                                OldestRecord: LPDWORD): BOOL
  {.advapi, importc: "GetOldestEventLogRecord".}

proc ClearEventLogW*(hEventLog: HANDLE; lpBackupFileName: LPCWSTR): BOOL
  {.advapi, importc: "ClearEventLogW".}

proc BackupEventLogW*(hEventLog: HANDLE; lpBackupFileName: LPCWSTR): BOOL
  {.advapi, importc: "BackupEventLogW".}

proc NotifyChangeEventLog*(hEventLog: HANDLE; hEvent: HANDLE): BOOL
  {.advapi, importc: "NotifyChangeEventLog".}

proc IsActiveConsoleSession*(): BOOL
  {.advapi, importc: "IsActiveConsoleSession".}

# ============================================================
# Функции — DPAPI (CryptProtectData / CryptUnprotectData)
# ============================================================

proc CryptProtectData*(pDataIn: ptr DATA_BLOB;
                        szDataDescr: LPCWSTR;
                        pOptionalEntropy: ptr DATA_BLOB;
                        pvReserved: PVOID;
                        pPromptStruct: ptr CRYPTPROTECT_PROMPTSTRUCT;
                        dwFlags: DWORD;
                        pDataOut: ptr DATA_BLOB): BOOL
  {.advapi, importc: "CryptProtectData".}
  ## Шифрует данные для текущего пользователя (или машины при CRYPTPROTECT_LOCAL_MACHINE).
  ## pDataOut.pbData необходимо освободить через LocalFree.

proc CryptUnprotectData*(pDataIn: ptr DATA_BLOB;
                          ppszDataDescr: ptr LPWSTR;
                          pOptionalEntropy: ptr DATA_BLOB;
                          pvReserved: PVOID;
                          pPromptStruct: ptr CRYPTPROTECT_PROMPTSTRUCT;
                          dwFlags: DWORD;
                          pDataOut: ptr DATA_BLOB): BOOL
  {.advapi, importc: "CryptUnprotectData".}
  ## Расшифровывает данные, зашифрованные CryptProtectData.

proc CryptProtectMemory*(pDataIn: LPVOID; cbDataIn: DWORD;
                          dwFlags: DWORD): BOOL
  {.advapi, importc: "CryptProtectMemory".}
  ## Шифрует блок памяти в процессе / между процессами / через сессии.

proc CryptUnprotectMemory*(pDataIn: LPVOID; cbDataIn: DWORD;
                            dwFlags: DWORD): BOOL
  {.advapi, importc: "CryptUnprotectMemory".}

# ============================================================
# Функции — CryptoAPI (Legacy)
# ============================================================

proc CryptAcquireContextW*(phProv: ptr HCRYPTPROV;
                            pszContainer: LPCWSTR;
                            pszProvider: LPCWSTR;
                            dwProvType: DWORD;
                            dwFlags: DWORD): BOOL
  {.advapi, importc: "CryptAcquireContextW".}

proc CryptReleaseContext*(hProv: HCRYPTPROV; dwFlags: DWORD): BOOL
  {.advapi, importc: "CryptReleaseContext".}

proc CryptGenRandom*(hProv: HCRYPTPROV; dwLen: DWORD; pbBuffer: LPBYTE): BOOL
  {.advapi, importc: "CryptGenRandom".}
  ## Генерирует криптографически стойкие случайные байты.

proc CryptCreateHash*(hProv: HCRYPTPROV; Algid: DWORD;
                       hKey: HCRYPTKEY; dwFlags: DWORD;
                       phHash: ptr HCRYPTHASH): BOOL
  {.advapi, importc: "CryptCreateHash".}

proc CryptHashData*(hHash: HCRYPTHASH; pbData: ptr BYTE;
                    dwDataLen: DWORD; dwFlags: DWORD): BOOL
  {.advapi, importc: "CryptHashData".}

proc CryptGetHashParam*(hHash: HCRYPTHASH; dwParam: DWORD;
                         pbData: LPBYTE; pdwDataLen: LPDWORD;
                         dwFlags: DWORD): BOOL
  {.advapi, importc: "CryptGetHashParam".}

proc CryptSetHashParam*(hHash: HCRYPTHASH; dwParam: DWORD;
                         pbData: ptr BYTE; dwFlags: DWORD): BOOL
  {.advapi, importc: "CryptSetHashParam".}

proc CryptDuplicateHash*(hHash: HCRYPTHASH; pdwReserved: LPDWORD;
                          dwFlags: DWORD; phHash: ptr HCRYPTHASH): BOOL
  {.advapi, importc: "CryptDuplicateHash".}

proc CryptDestroyHash*(hHash: HCRYPTHASH): BOOL
  {.advapi, importc: "CryptDestroyHash".}

proc CryptGenKey*(hProv: HCRYPTPROV; Algid: DWORD;
                   dwFlags: DWORD; phKey: ptr HCRYPTKEY): BOOL
  {.advapi, importc: "CryptGenKey".}

proc CryptDeriveKey*(hProv: HCRYPTPROV; Algid: DWORD;
                      hBaseData: HCRYPTHASH; dwFlags: DWORD;
                      phKey: ptr HCRYPTKEY): BOOL
  {.advapi, importc: "CryptDeriveKey".}

proc CryptDuplicateKey*(hKey: HCRYPTKEY; pdwReserved: LPDWORD;
                         dwFlags: DWORD; phKey: ptr HCRYPTKEY): BOOL
  {.advapi, importc: "CryptDuplicateKey".}

proc CryptDestroyKey*(hKey: HCRYPTKEY): BOOL
  {.advapi, importc: "CryptDestroyKey".}

proc CryptGetKeyParam*(hKey: HCRYPTKEY; dwParam: DWORD;
                        pbData: LPBYTE; pdwDataLen: LPDWORD;
                        dwFlags: DWORD): BOOL
  {.advapi, importc: "CryptGetKeyParam".}

proc CryptSetKeyParam*(hKey: HCRYPTKEY; dwParam: DWORD;
                        pbData: ptr BYTE; dwFlags: DWORD): BOOL
  {.advapi, importc: "CryptSetKeyParam".}

proc CryptEncrypt*(hKey: HCRYPTKEY; hHash: HCRYPTHASH;
                   Final: BOOL; dwFlags: DWORD;
                   pbData: LPBYTE; pdwDataLen: LPDWORD;
                   dwBufLen: DWORD): BOOL
  {.advapi, importc: "CryptEncrypt".}

proc CryptDecrypt*(hKey: HCRYPTKEY; hHash: HCRYPTHASH;
                   Final: BOOL; dwFlags: DWORD;
                   pbData: LPBYTE; pdwDataLen: LPDWORD): BOOL
  {.advapi, importc: "CryptDecrypt".}

proc CryptSignHashW*(hHash: HCRYPTHASH; dwKeySpec: DWORD;
                      szDescription: LPCWSTR; dwFlags: DWORD;
                      pbSignature: LPBYTE; pdwSigLen: LPDWORD): BOOL
  {.advapi, importc: "CryptSignHashW".}

proc CryptVerifySignatureW*(hHash: HCRYPTHASH; pbSignature: ptr BYTE;
                             dwSigLen: DWORD; hPubKey: HCRYPTKEY;
                             szDescription: LPCWSTR; dwFlags: DWORD): BOOL
  {.advapi, importc: "CryptVerifySignatureW".}

proc CryptExportKey*(hKey: HCRYPTKEY; hExpKey: HCRYPTKEY;
                      dwBlobType: DWORD; dwFlags: DWORD;
                      pbData: LPBYTE; pdwDataLen: LPDWORD): BOOL
  {.advapi, importc: "CryptExportKey".}

proc CryptImportKey*(hProv: HCRYPTPROV; pbData: ptr BYTE;
                      dwDataLen: DWORD; hPubKey: HCRYPTKEY;
                      dwFlags: DWORD; phKey: ptr HCRYPTKEY): BOOL
  {.advapi, importc: "CryptImportKey".}

proc CryptGetProvParam*(hProv: HCRYPTPROV; dwParam: DWORD;
                         pbData: LPBYTE; pdwDataLen: LPDWORD;
                         dwFlags: DWORD): BOOL
  {.advapi, importc: "CryptGetProvParam".}

proc CryptSetProvParam*(hProv: HCRYPTPROV; dwParam: DWORD;
                         pbData: ptr BYTE; dwFlags: DWORD): BOOL
  {.advapi, importc: "CryptSetProvParam".}

proc CryptGetUserKey*(hProv: HCRYPTPROV; dwKeySpec: DWORD;
                       phUserKey: ptr HCRYPTKEY): BOOL
  {.advapi, importc: "CryptGetUserKey".}

proc CryptEnumProvidersW*(dwIndex: DWORD; pdwReserved: LPDWORD;
                           dwFlags: DWORD; pdwProvType: LPDWORD;
                           szProvName: LPWSTR; pcbProvName: LPDWORD): BOOL
  {.advapi, importc: "CryptEnumProvidersW".}

proc CryptEnumProviderTypesW*(dwIndex: DWORD; pdwReserved: LPDWORD;
                               dwFlags: DWORD; pdwProvType: LPDWORD;
                               szTypeName: LPWSTR; pcbTypeName: LPDWORD): BOOL
  {.advapi, importc: "CryptEnumProviderTypesW".}

proc CryptGetDefaultProviderW*(dwProvType: DWORD; pdwReserved: LPDWORD;
                                dwFlags: DWORD; pszProvName: LPWSTR;
                                pcbProvName: LPDWORD): BOOL
  {.advapi, importc: "CryptGetDefaultProviderW".}

proc CryptSetProviderExW*(pszProvName: LPCWSTR; dwProvType: DWORD;
                           pdwReserved: LPDWORD; dwFlags: DWORD): BOOL
  {.advapi, importc: "CryptSetProviderExW".}

proc CryptContextAddRef*(hProv: HCRYPTPROV; pdwReserved: LPDWORD;
                          dwFlags: DWORD): BOOL
  {.advapi, importc: "CryptContextAddRef".}

# ============================================================
# Функции — LSA Policy
# ============================================================

proc LsaOpenPolicy*(SystemName: ptr LSA_UNICODE_STRING;
                    ObjectAttributes: ptr LSA_OBJECT_ATTRIBUTES;
                    DesiredAccess: DWORD;
                    PolicyHandle: PLSA_HANDLE): NTSTATUS
  {.advapi, importc: "LsaOpenPolicy".}
  ## Открывает Policy-объект LSA.

proc LsaClose*(ObjectHandle: LSA_HANDLE): NTSTATUS
  {.advapi, importc: "LsaClose".}

proc LsaFreeMemory*(Buffer: PVOID): NTSTATUS
  {.advapi, importc: "LsaFreeMemory".}

proc LsaNtStatusToWinError*(Status: NTSTATUS): ULONG
  {.advapi, importc: "LsaNtStatusToWinError".}
  ## Преобразует NT-статус в код ошибки Win32.

proc LsaQueryInformationPolicy*(PolicyHandle: LSA_HANDLE;
                                 InformationClass: POLICY_INFORMATION_CLASS;
                                 Buffer: ptr PVOID): NTSTATUS
  {.advapi, importc: "LsaQueryInformationPolicy".}

proc LsaSetInformationPolicy*(PolicyHandle: LSA_HANDLE;
                               InformationClass: POLICY_INFORMATION_CLASS;
                               Buffer: PVOID): NTSTATUS
  {.advapi, importc: "LsaSetInformationPolicy".}

proc LsaAddAccountRights*(PolicyHandle: LSA_HANDLE;
                           AccountSid: PSID;
                           UserRights: ptr LSA_UNICODE_STRING;
                           CountOfRights: ULONG): NTSTATUS
  {.advapi, importc: "LsaAddAccountRights".}
  ## Назначает права учётной записи (например "SeInteractiveLogonRight").

proc LsaRemoveAccountRights*(PolicyHandle: LSA_HANDLE;
                              AccountSid: PSID;
                              AllRights: BOOL;
                              UserRights: ptr LSA_UNICODE_STRING;
                              CountOfRights: ULONG): NTSTATUS
  {.advapi, importc: "LsaRemoveAccountRights".}

proc LsaEnumerateAccountRights*(PolicyHandle: LSA_HANDLE;
                                 AccountSid: PSID;
                                 UserRights: ptr ptr LSA_UNICODE_STRING;
                                 CountOfRights: ptr ULONG): NTSTATUS
  {.advapi, importc: "LsaEnumerateAccountRights".}

proc LsaEnumerateAccountsWithUserRight*(PolicyHandle: LSA_HANDLE;
                                         UserRight: ptr LSA_UNICODE_STRING;
                                         EnumerationBuffer: ptr PVOID;
                                         CountReturned: ptr ULONG): NTSTATUS
  {.advapi, importc: "LsaEnumerateAccountsWithUserRight".}

proc LsaLookupNames2*(PolicyHandle: LSA_HANDLE;
                       Flags: ULONG; Count: ULONG;
                       Names: ptr LSA_UNICODE_STRING;
                       ReferencedDomains: ptr PVOID;
                       Sids: ptr PVOID): NTSTATUS
  {.advapi, importc: "LsaLookupNames2".}

proc LsaLookupSids*(PolicyHandle: LSA_HANDLE;
                    Count: ULONG; Sids: ptr PSID;
                    ReferencedDomains: ptr PVOID;
                    Names: ptr PVOID): NTSTATUS
  {.advapi, importc: "LsaLookupSids".}

proc LsaStorePrivateData*(PolicyHandle: LSA_HANDLE;
                           KeyName: ptr LSA_UNICODE_STRING;
                           PrivateData: ptr LSA_UNICODE_STRING): NTSTATUS
  {.advapi, importc: "LsaStorePrivateData".}

proc LsaRetrievePrivateData*(PolicyHandle: LSA_HANDLE;
                              KeyName: ptr LSA_UNICODE_STRING;
                              PrivateData: ptr ptr LSA_UNICODE_STRING): NTSTATUS
  {.advapi, importc: "LsaRetrievePrivateData".}

# ============================================================
# Функции — Шифрование файлов (EFS)
# ============================================================

proc EncryptFileW*(lpFileName: LPCWSTR): BOOL
  {.advapi, importc: "EncryptFileW".}

proc DecryptFileW*(lpFileName: LPCWSTR; dwReserved: DWORD): BOOL
  {.advapi, importc: "DecryptFileW".}

proc FileEncryptionStatusW*(lpFileName: LPCWSTR; lpStatus: LPDWORD): BOOL
  {.advapi, importc: "FileEncryptionStatusW".}

proc QueryUsersOnEncryptedFile*(lpFileName: LPCWSTR;
                                 pUsers: ptr PVOID): DWORD
  {.advapi, importc: "QueryUsersOnEncryptedFile".}

proc QueryRecoveryAgentsOnEncryptedFile*(lpFileName: LPCWSTR;
                                          pRecoveryAgents: ptr PVOID): DWORD
  {.advapi, importc: "QueryRecoveryAgentsOnEncryptedFile".}

proc RemoveUsersFromEncryptedFile*(lpFileName: LPCWSTR;
                                    pHashes: PVOID): DWORD
  {.advapi, importc: "RemoveUsersFromEncryptedFile".}

proc AddUsersToEncryptedFile*(lpFileName: LPCWSTR;
                               pEncryptionCertificates: PVOID): DWORD
  {.advapi, importc: "AddUsersToEncryptedFile".}

proc SetUserFileEncryptionKey*(pEncryptionCertificate: PVOID): DWORD
  {.advapi, importc: "SetUserFileEncryptionKey".}

proc FreeEncryptionCertificateHashList*(pHashes: PVOID)
  {.advapi, importc: "FreeEncryptionCertificateHashList".}

proc DuplicateEncryptionInfoFile*(SrcFileName: LPCWSTR;
                                   DstFileName: LPCWSTR;
                                   dwCreationDistribution: DWORD;
                                   dwAttributes: DWORD;
                                   lpSecurityAttributes: ptr SECURITY_ATTRIBUTES): BOOL
  {.advapi, importc: "DuplicateEncryptionInfoFile".}

# ============================================================
# Функции — Аудит
# ============================================================

proc AccessCheck*(pSecurityDescriptor: PSECURITY_DESCRIPTOR;
                  ClientToken: HANDLE;
                  DesiredAccess: DWORD;
                  GenericMapping: ptr GENERIC_MAPPING;
                  PrivilegeSet: ptr PRIVILEGE_SET;
                  PrivilegeSetLength: LPDWORD;
                  GrantedAccess: LPDWORD;
                  AccessStatus: LPBOOL): BOOL
  {.advapi, importc: "AccessCheck".}
  ## Проверяет, имеет ли токен запрошенный доступ к SD.

proc AccessCheckAndAuditAlarmW*(SubsystemName: LPCWSTR;
                                 HandleId: LPVOID;
                                 ObjectTypeName: LPWSTR;
                                 ObjectName: LPWSTR;
                                 SecurityDescriptor: PSECURITY_DESCRIPTOR;
                                 DesiredAccess: DWORD;
                                 GenericMapping: ptr GENERIC_MAPPING;
                                 ObjectCreation: BOOL;
                                 GrantedAccess: LPDWORD;
                                 AccessStatus: LPBOOL;
                                 pfGenerateOnClose: LPBOOL): BOOL
  {.advapi, importc: "AccessCheckAndAuditAlarmW".}

proc AccessCheckByType*(pSecurityDescriptor: PSECURITY_DESCRIPTOR;
                         PrincipalSelfSid: PSID;
                         ClientToken: HANDLE;
                         DesiredAccess: DWORD;
                         ObjectTypeList: PVOID;
                         ObjectTypeListLength: DWORD;
                         GenericMapping: ptr GENERIC_MAPPING;
                         PrivilegeSet: ptr PRIVILEGE_SET;
                         PrivilegeSetLength: LPDWORD;
                         GrantedAccess: LPDWORD;
                         AccessStatus: LPBOOL): BOOL
  {.advapi, importc: "AccessCheckByType".}

proc MapGenericMask*(AccessMask: LPDWORD;
                     GenericMapping: ptr GENERIC_MAPPING)
  {.advapi, importc: "MapGenericMask".}

proc ObjectOpenAuditAlarmW*(SubsystemName: LPCWSTR;
                             HandleId: LPVOID;
                             ObjectTypeName: LPWSTR;
                             ObjectName: LPWSTR;
                             pSecurityDescriptor: PSECURITY_DESCRIPTOR;
                             ClientToken: HANDLE;
                             DesiredAccess: DWORD;
                             GrantedAccess: DWORD;
                             Privileges: ptr PRIVILEGE_SET;
                             ObjectCreation: BOOL;
                             AccessGranted: BOOL;
                             GenerateOnClose: LPBOOL): BOOL
  {.advapi, importc: "ObjectOpenAuditAlarmW".}

proc ObjectCloseAuditAlarmW*(SubsystemName: LPCWSTR;
                              HandleId: LPVOID;
                              GenerateOnClose: BOOL): BOOL
  {.advapi, importc: "ObjectCloseAuditAlarmW".}

proc ObjectDeleteAuditAlarmW*(SubsystemName: LPCWSTR;
                               HandleId: LPVOID;
                               GenerateOnClose: BOOL): BOOL
  {.advapi, importc: "ObjectDeleteAuditAlarmW".}

proc PrivilegedServiceAuditAlarmW*(SubsystemName: LPCWSTR;
                                    ServiceName: LPCWSTR;
                                    ClientToken: HANDLE;
                                    Privileges: ptr PRIVILEGE_SET;
                                    AccessGranted: BOOL): BOOL
  {.advapi, importc: "PrivilegedServiceAuditAlarmW".}

# ============================================================
# Функции — Шифрование строк паролей
# ============================================================

proc CredProtectW*(fAsSelf: BOOL; pszCredentials: LPWSTR;
                    cchCredentials: DWORD;
                    pszProtectedCredentials: LPWSTR;
                    pcchMaxChars: LPDWORD;
                    ProtectionType: LPDWORD): BOOL
  {.advapi, importc: "CredProtectW".}

proc CredUnprotectW*(fAsSelf: BOOL; pszProtectedCredentials: LPWSTR;
                      cchProtectedCredentials: DWORD;
                      pszCredentials: LPWSTR;
                      pcchMaxChars: LPDWORD): BOOL
  {.advapi, importc: "CredUnprotectW".}

proc CredIsProtectedW*(pszProtectedCredentials: LPWSTR;
                        pProtectionType: LPDWORD): BOOL
  {.advapi, importc: "CredIsProtectedW".}

# ============================================================
# Функции — Хранилище учётных данных (Credential Manager)
# ============================================================

proc CredReadW*(TargetName: LPCWSTR; Type: DWORD;
                Flags: DWORD; Credential: ptr PVOID): BOOL
  {.advapi, importc: "CredReadW".}

proc CredWriteW*(Credential: PVOID; Flags: DWORD): BOOL
  {.advapi, importc: "CredWriteW".}

proc CredDeleteW*(TargetName: LPCWSTR; Type: DWORD; Flags: DWORD): BOOL
  {.advapi, importc: "CredDeleteW".}

proc CredEnumerateW*(Filter: LPCWSTR; Flags: DWORD;
                      Count: LPDWORD; Credentials: ptr PVOID): BOOL
  {.advapi, importc: "CredEnumerateW".}

proc CredFree*(Buffer: PVOID)
  {.advapi, importc: "CredFree".}

proc CredRenameW*(OldTargetName: LPCWSTR; NewTargetName: LPCWSTR;
                   Type: DWORD; Flags: DWORD): BOOL
  {.advapi, importc: "CredRenameW".}

proc CredGetTargetInfoW*(TargetName: LPCWSTR; Flags: DWORD;
                          TargetInfo: ptr PVOID): BOOL
  {.advapi, importc: "CredGetTargetInfoW".}

# ============================================================
# Вспомогательные высокоуровневые процедуры
# ============================================================

proc regReadDword*(hKey: HKEY; valueName: LPCWSTR;
                   defaultVal: DWORD = 0): DWORD =
  ## Читает DWORD-значение из реестра.
  ## Возвращает defaultVal при ошибке.
  var val: DWORD
  var size = DWORD(sizeof(DWORD))
  var vtype: DWORD
  if RegQueryValueExW(hKey, valueName, nil, addr vtype,
                      cast[ptr BYTE](addr val), addr size) == 0 and
     vtype == REG_DWORD:
    return val
  return defaultVal

proc regWriteDword*(hKey: HKEY; valueName: LPCWSTR; value: DWORD): bool =
  ## Записывает DWORD-значение в реестр.
  RegSetValueExW(hKey, valueName, 0, REG_DWORD,
                 cast[ptr BYTE](unsafeAddr value),
                 DWORD(sizeof(DWORD))) == 0

proc regKeyExists*(hRoot: HKEY; subKey: LPCWSTR): bool =
  ## Проверяет существование раздела реестра.
  var hKey: HKEY
  if RegOpenKeyExW(hRoot, subKey, 0, KEY_QUERY_VALUE, addr hKey) == 0:
    discard RegCloseKey(hKey)
    return true
  return false

proc regDeleteKeyRecursive*(hRoot: HKEY; subKey: LPCWSTR): bool =
  ## Рекурсивно удаляет раздел реестра со всем содержимым.
  RegDeleteTreeW(hRoot, subKey) == 0

proc enablePrivilege*(privName: LPCWSTR; enable: bool = true): bool =
  ## Включает или выключает привилегию для текущего процесса.
  ## Возвращает true при успехе.
  var hToken: HANDLE
  if not bool(OpenProcessToken(cast[HANDLE](-1), TOKEN_ADJUST_PRIVILEGES or TOKEN_QUERY,
                                addr hToken)):
    return false
  var luid: LUID
  if not bool(LookupPrivilegeValueW(nil, privName, addr luid)):
    discard CloseHandle(hToken)
    return false
  var tp: TOKEN_PRIVILEGES_T
  tp.PrivilegeCount = 1
  tp.Privileges[0].Luid = luid
  tp.Privileges[0].Attributes = if enable: SE_PRIVILEGE_ENABLED else: 0.DWORD
  let ok = bool(AdjustTokenPrivileges(hToken, 0, addr tp,
                                       DWORD(sizeof(TOKEN_PRIVILEGES)),
                                       nil, nil))
  discard CloseHandle(hToken)
  return ok



proc isElevated*(): bool =
  ## Возвращает true, если процесс запущен с правами администратора (UAC elevated).
  var hToken: HANDLE
  if OpenProcessToken(GetCurrentProcess(), TOKEN_QUERY, addr hToken) == 0:
    return false
  var elevation: TOKEN_ELEVATION_T
  var size: DWORD = DWORD(sizeof(TOKEN_ELEVATION_T))
  let ok = GetTokenInformation(
    hToken,
    TokenElevation,                 # ← enum TOKEN_INFORMATION_CLASS
    addr elevation,
    size,
    addr size) != 0
  discard CloseHandle(hToken)
  return ok and elevation.TokenIsElevated != 0



proc getCurrentUserSidString*(): string =
  var hToken: HANDLE
  if not bool(OpenProcessToken(cast[HANDLE](-1), TOKEN_QUERY, addr hToken)):
    return ""
  var size: DWORD = 0
  discard GetTokenInformation(hToken, TokenUser, nil, 0, addr size)
  var buf = newSeq[BYTE](size)
  if not bool(GetTokenInformation(hToken, TokenUser, addr buf[0], size, addr size)):
    discard CloseHandle(hToken)
    return ""
  discard CloseHandle(hToken)

  let tu = cast[ptr TOKEN_USER_T](addr buf[0])

  var strSid: LPWSTR
  if not bool(ConvertSidToStringSidW(tu.User.Sid, addr strSid)):
    return ""

  var p = cast[ptr Utf16Char](strSid)
  var s = ""
  while uint16(p[]) != 0:
    s.add(char(uint16(p[]) and 0xFF))
    p = cast[ptr Utf16Char](cast[uint](p) + 2'u)

  discard LocalFree(cast[HLOCAL](strSid))
  return s



proc dpApiProtect*(data: openarray[BYTE];
                   entropy: openarray[BYTE] = [];
                   localMachine: bool = false): seq[BYTE] =
  ## Шифрует данные через DPAPI.
  ## Возвращает пустой seq при ошибке.
  var inBlob = DATA_BLOB(cbData: DWORD(data.len),
                          pbData: if data.len > 0: cast[LPBYTE](unsafeAddr data[0]) else: nil)
  var entrBlob: DATA_BLOB
  var pEntr: ptr DATA_BLOB = nil
  if entropy.len > 0:
    entrBlob = DATA_BLOB(cbData: DWORD(entropy.len),
                          pbData: cast[LPBYTE](unsafeAddr entropy[0]))
    pEntr = addr entrBlob
  var outBlob: DATA_BLOB
  let flags = if localMachine: CRYPTPROTECT_LOCAL_MACHINE else: 0.DWORD
  if not bool(CryptProtectData(addr inBlob, nil, pEntr, nil, nil, flags, addr outBlob)):
    return @[]
  var res = newSeq[BYTE](outBlob.cbData)
  copyMem(addr res[0], outBlob.pbData, outBlob.cbData)
  discard LocalFree(cast[HLOCAL](outBlob.pbData))
  return res

proc dpApiUnprotect*(data: openarray[BYTE];
                     entropy: openarray[BYTE] = []): seq[BYTE] =
  ## Расшифровывает данные через DPAPI.
  ## Возвращает пустой seq при ошибке.
  var inBlob = DATA_BLOB(cbData: DWORD(data.len),
                          pbData: if data.len > 0: cast[LPBYTE](unsafeAddr data[0]) else: nil)
  var entrBlob: DATA_BLOB
  var pEntr: ptr DATA_BLOB = nil
  if entropy.len > 0:
    entrBlob = DATA_BLOB(cbData: DWORD(entropy.len),
                          pbData: cast[LPBYTE](unsafeAddr entropy[0]))
    pEntr = addr entrBlob
  var outBlob: DATA_BLOB
  if not bool(CryptUnprotectData(addr inBlob, nil, pEntr, nil, nil, 0, addr outBlob)):
    return @[]
  var res = newSeq[BYTE](outBlob.cbData)
  copyMem(addr res[0], outBlob.pbData, outBlob.cbData)
  discard LocalFree(cast[HLOCAL](outBlob.pbData))
  return res

proc cryptGenRandomBytes*(count: DWORD): seq[BYTE] =
  ## Генерирует `count` криптографически стойких случайных байт.
  ## Возвращает пустой seq при ошибке.
  var hProv: HCRYPTPROV
  if not bool(CryptAcquireContextW(addr hProv, nil, nil,
                                   PROV_RSA_FULL, CRYPT_VERIFYCONTEXT)):
    return @[]
  var res = newSeq[BYTE](count)
  if not bool(CryptGenRandom(hProv, count, addr res[0])):
    discard CryptReleaseContext(hProv, 0)
    return @[]
  discard CryptReleaseContext(hProv, 0)
  return res

template withRegistryKey*(hRoot: HKEY; subKey: LPCWSTR;
                           access: REGSAM;
                           body: untyped): bool =
  ## Открывает раздел реестра, выполняет body, закрывает раздел.
  ## В body доступна переменная `hKey: HKEY`.
  ## Возвращает true если раздел был успешно открыт.
  var hKey {.inject.}: HKEY
  let ok = RegOpenKeyExW(hRoot, subKey, 0, access, addr hKey) == 0
  if ok:
    body
    discard RegCloseKey(hKey)
  ok

template withService*(hScm: SC_HANDLE; serviceName: LPCWSTR;
                      access: DWORD; body: untyped): bool =
  ## Открывает службу, выполняет body, закрывает handle.
  ## В body доступна переменная `hSvc: SC_HANDLE`.
  var hSvc {.inject.} = OpenServiceW(hScm, serviceName, access)
  let ok = hSvc != nil
  if ok:
    body
    discard CloseServiceHandle(hSvc)
  ok

# ============================================================
# Вспомогательная заглушка: CloseHandle (объявляем как extern,
# если не импортирован из libWinKernel)
# ============================================================
when not declared(CloseHandle):
  proc CloseHandle*(hObject: HANDLE): BOOL
    {.dynlib: "kernel32.dll", stdcall, importc: "CloseHandle".}

when not declared(LocalFree):
  proc LocalFree*(hMem: HLOCAL): HLOCAL
    {.dynlib: "kernel32.dll", stdcall, importc: "LocalFree".}
















