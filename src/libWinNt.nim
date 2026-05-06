# =============================================================================
#  libWinNt.nim
#  Обёртка Native NT API (ntdll.dll / ntoskrnl) для Windows 10 / Windows 11
#  Часть проекта: полная обёртка WinAPI на языке Nim
# =============================================================================
#
#  Зависимости:
#    winTypes.nim   — базовые типы, структуры и константы
#
#  Использование:
#    import libWinNt
#
#  Примечания:
#    • Все функции импортируются из ntdll.dll (если не указано иное).
#    • NT-функции возвращают NTSTATUS; для проверки используйте NT_SUCCESS().
#    • Прямой вызов Nt/Zw функций в пользовательском режиме допустим,
#      но не рекомендован для продуктивного кода — используйте Win32 API.
# =============================================================================

import winTypes

# =============================================================================
#  Раздел 1. Вспомогательные макросы для NTSTATUS
# =============================================================================

template NT_SUCCESS*(status: NTSTATUS): bool =
  ## Возвращает true, если статус означает успех (старший бит = 0).
  (cast[ULONG](status) and 0x80000000'u32) == 0

template NT_INFORMATION*(status: NTSTATUS): bool =
  ## Информационный код статуса (биты 30..31 = 01).
  (cast[ULONG](status) shr 30) == 1

template NT_WARNING*(status: NTSTATUS): bool =
  ## Предупреждающий код статуса (биты 30..31 = 10).
  (cast[ULONG](status) shr 30) == 2

template NT_ERROR*(status: NTSTATUS): bool =
  ## Код ошибки (биты 30..31 = 11).
  (cast[ULONG](status) shr 30) == 3

template NTSTATUS_FACILITY*(status: NTSTATUS): ULONG =
  ## Извлекает поле Facility из NTSTATUS.
  (cast[ULONG](status) shr 16) and 0x0FFF'u32

template NTSTATUS_CODE*(status: NTSTATUS): ULONG =
  ## Извлекает код ошибки из NTSTATUS.
  cast[ULONG](status) and 0xFFFF'u32

# =============================================================================
#  Раздел 2. Процессы и потоки
# =============================================================================

proc NtCreateProcess*(
  processHandle:    ptr HANDLE,
  desiredAccess:    ACCESS_MASK,
  objectAttributes: ptr OBJECT_ATTRIBUTES,
  parentProcess:    HANDLE,
  inheritHandles:   BOOL,
  sectionHandle:    HANDLE,
  debugPort:        HANDLE,
  exceptionPort:    HANDLE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtCreateProcess".}
  ## Создаёт новый процесс (низкоуровневый вариант без Win32-обёртки).

proc NtCreateProcessEx*(
  processHandle:    ptr HANDLE,
  desiredAccess:    ACCESS_MASK,
  objectAttributes: ptr OBJECT_ATTRIBUTES,
  parentProcess:    HANDLE,
  flags:            ULONG,
  sectionHandle:    HANDLE,
  debugPort:        HANDLE,
  exceptionPort:    HANDLE,
  jobMemberLevel:   ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtCreateProcessEx".}

proc NtOpenProcess*(
  processHandle:    ptr HANDLE,
  desiredAccess:    ACCESS_MASK,
  objectAttributes: ptr OBJECT_ATTRIBUTES,
  clientId:         ptr CLIENT_ID
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtOpenProcess".}
  ## Открывает дескриптор существующего процесса.

proc NtTerminateProcess*(
  processHandle: HANDLE,
  exitStatus:    NTSTATUS
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtTerminateProcess".}
  ## Завершает процесс. При processHandle = 0 завершает текущий процесс.

proc NtSuspendProcess*(
  processHandle: HANDLE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtSuspendProcess".}
  ## Приостанавливает все потоки процесса.

proc NtResumeProcess*(
  processHandle: HANDLE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtResumeProcess".}
  ## Возобновляет выполнение всех потоков процесса.

proc NtQueryInformationProcess*(
  processHandle:            HANDLE,
  processInformationClass:  PROCESSINFOCLASS,
  processInformation:       pointer,
  processInformationLength: ULONG,
  returnLength:             ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtQueryInformationProcess".}
  ## Запрашивает информацию о процессе по классу PROCESSINFOCLASS.

proc NtSetInformationProcess*(
  processHandle:            HANDLE,
  processInformationClass:  PROCESSINFOCLASS,
  processInformation:       pointer,
  processInformationLength: ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtSetInformationProcess".}

proc NtCreateThread*(
  threadHandle:     ptr HANDLE,
  desiredAccess:    ACCESS_MASK,
  objectAttributes: ptr OBJECT_ATTRIBUTES,
  processHandle:    HANDLE,
  clientId:         ptr CLIENT_ID,
  threadContext:    ptr CONTEXT,
  initialTeb:       ptr INITIAL_TEB,
  createSuspended:  BOOL
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtCreateThread".}

proc NtCreateThreadEx*(
  threadHandle:     ptr HANDLE,
  desiredAccess:    ACCESS_MASK,
  objectAttributes: ptr OBJECT_ATTRIBUTES,
  processHandle:    HANDLE,
  startRoutine:     pointer,
  argument:         pointer,
  createFlags:      ULONG,
  zeroBits:         ULONG_PTR,
  stackSize:        SIZE_T,
  maximumStackSize: SIZE_T,
  attributeList:    pointer
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtCreateThreadEx".}

proc NtOpenThread*(
  threadHandle:     ptr HANDLE,
  desiredAccess:    ACCESS_MASK,
  objectAttributes: ptr OBJECT_ATTRIBUTES,
  clientId:         ptr CLIENT_ID
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtOpenThread".}

proc NtTerminateThread*(
  threadHandle: HANDLE,
  exitStatus:   NTSTATUS
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtTerminateThread".}

proc NtSuspendThread*(
  threadHandle:          HANDLE,
  previousSuspendCount:  ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtSuspendThread".}

proc NtResumeThread*(
  threadHandle:         HANDLE,
  previousSuspendCount: ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtResumeThread".}

proc NtGetContextThread*(
  threadHandle: HANDLE,
  context:      ptr CONTEXT
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtGetContextThread".}

proc NtSetContextThread*(
  threadHandle: HANDLE,
  context:      ptr CONTEXT
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtSetContextThread".}

proc NtQueryInformationThread*(
  threadHandle:            HANDLE,
  threadInformationClass:  THREADINFOCLASS,
  threadInformation:       pointer,
  threadInformationLength: ULONG,
  returnLength:            ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtQueryInformationThread".}

proc NtSetInformationThread*(
  threadHandle:            HANDLE,
  threadInformationClass:  THREADINFOCLASS,
  threadInformation:       pointer,
  threadInformationLength: ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtSetInformationThread".}

proc NtAlertThread*(
  threadHandle: HANDLE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtAlertThread".}

proc NtAlertResumeThread*(
  threadHandle:         HANDLE,
  previousSuspendCount: ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtAlertResumeThread".}

proc NtQueueApcThread*(
  threadHandle:     HANDLE,
  apcRoutine:       pointer,
  apcArgument1:     pointer,
  apcArgument2:     pointer,
  apcArgument3:     pointer
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtQueueApcThread".}

proc NtQueueApcThreadEx*(
  threadHandle:    HANDLE,
  reserveHandle:   HANDLE,
  apcRoutine:      pointer,
  apcArgument1:    pointer,
  apcArgument2:    pointer,
  apcArgument3:    pointer
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtQueueApcThreadEx".}

proc NtDelayExecution*(
  alertable:       BOOL,
  delayInterval:   ptr LARGE_INTEGER
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtDelayExecution".}
  ## Задержка выполнения потока. Отрицательное значение = относительное время (100-нс единицы).

proc NtYieldExecution*(): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtYieldExecution".}
  ## Передаёт управление планировщику (аналог SwitchToThread).

proc NtTestAlert*(): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtTestAlert".}

# =============================================================================
#  Раздел 3. Виртуальная память
# =============================================================================

proc NtAllocateVirtualMemory*(
  processHandle:    HANDLE,
  baseAddress:      ptr pointer,
  zeroBits:         ULONG_PTR,
  regionSize:       ptr SIZE_T,
  allocationType:   ULONG,
  protect:          ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtAllocateVirtualMemory".}
  ## Выделяет страницы виртуальной памяти в адресном пространстве процесса.

proc NtFreeVirtualMemory*(
  processHandle: HANDLE,
  baseAddress:   ptr pointer,
  regionSize:    ptr SIZE_T,
  freeType:      ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtFreeVirtualMemory".}

proc NtReadVirtualMemory*(
  processHandle:     HANDLE,
  baseAddress:       pointer,
  buffer:            pointer,
  bufferSize:        SIZE_T,
  numberOfBytesRead: ptr SIZE_T
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtReadVirtualMemory".}

proc NtWriteVirtualMemory*(
  processHandle:        HANDLE,
  baseAddress:          pointer,
  buffer:               pointer,
  bufferSize:           SIZE_T,
  numberOfBytesWritten: ptr SIZE_T
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtWriteVirtualMemory".}

proc NtProtectVirtualMemory*(
  processHandle:    HANDLE,
  baseAddress:      ptr pointer,
  regionSize:       ptr SIZE_T,
  newProtect:       ULONG,
  oldProtect:       ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtProtectVirtualMemory".}

proc NtQueryVirtualMemory*(
  processHandle:           HANDLE,
  baseAddress:             pointer,
  memoryInformationClass:  MEMORY_INFORMATION_CLASS,
  memoryInformation:       pointer,
  memoryInformationLength: SIZE_T,
  returnLength:            ptr SIZE_T
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtQueryVirtualMemory".}

proc NtLockVirtualMemory*(
  processHandle: HANDLE,
  baseAddress:   ptr pointer,
  regionSize:    ptr SIZE_T,
  lockType:      ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtLockVirtualMemory".}

proc NtUnlockVirtualMemory*(
  processHandle: HANDLE,
  baseAddress:   ptr pointer,
  regionSize:    ptr SIZE_T,
  lockType:      ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtUnlockVirtualMemory".}

proc NtFlushVirtualMemory*(
  processHandle: HANDLE,
  baseAddress:   ptr pointer,
  regionSize:    ptr SIZE_T,
  ioStatus:      ptr IO_STATUS_BLOCK
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtFlushVirtualMemory".}

proc NtAllocateVirtualMemoryEx*(
  processHandle:    HANDLE,
  baseAddress:      ptr pointer,
  regionSize:       ptr SIZE_T,
  allocationType:   ULONG,
  pageProtection:   ULONG,
  extendedParams:   pointer,
  extendedParamsCount: ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtAllocateVirtualMemoryEx".}
  ## Windows 10 1803+: расширенное выделение памяти (поддержка large pages и пр.)

# =============================================================================
#  Раздел 4. Секции (отображения файлов / разделяемая память)
# =============================================================================

proc NtCreateSection*(
  sectionHandle:    ptr HANDLE,
  desiredAccess:    ACCESS_MASK,
  objectAttributes: ptr OBJECT_ATTRIBUTES,
  maximumSize:      ptr LARGE_INTEGER,
  sectionPageProtection: ULONG,
  allocationAttributes:  ULONG,
  fileHandle:       HANDLE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtCreateSection".}

proc NtOpenSection*(
  sectionHandle:    ptr HANDLE,
  desiredAccess:    ACCESS_MASK,
  objectAttributes: ptr OBJECT_ATTRIBUTES
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtOpenSection".}

proc NtMapViewOfSection*(
  sectionHandle:       HANDLE,
  processHandle:       HANDLE,
  baseAddress:         ptr pointer,
  zeroBits:            ULONG_PTR,
  commitSize:          SIZE_T,
  sectionOffset:       ptr LARGE_INTEGER,
  viewSize:            ptr SIZE_T,
  inheritDisposition:  SECTION_INHERIT,
  allocationType:      ULONG,
  win32Protect:        ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtMapViewOfSection".}

proc NtUnmapViewOfSection*(
  processHandle: HANDLE,
  baseAddress:   pointer
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtUnmapViewOfSection".}

proc NtUnmapViewOfSectionEx*(
  processHandle: HANDLE,
  baseAddress:   pointer,
  flags:         ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtUnmapViewOfSectionEx".}

proc NtQuerySection*(
  sectionHandle:            HANDLE,
  sectionInformationClass:  SECTION_INFORMATION_CLASS,
  sectionInformation:       pointer,
  sectionInformationLength: SIZE_T,
  returnLength:             ptr SIZE_T
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtQuerySection".}

proc NtExtendSection*(
  sectionHandle: HANDLE,
  newSectionSize: ptr LARGE_INTEGER
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtExtendSection".}

# =============================================================================
#  Раздел 5. Файлы и I/O
# =============================================================================

proc NtCreateFile*(
  fileHandle:        ptr HANDLE,
  desiredAccess:     ACCESS_MASK,
  objectAttributes:  ptr OBJECT_ATTRIBUTES,
  ioStatusBlock:     ptr IO_STATUS_BLOCK,
  allocationSize:    ptr LARGE_INTEGER,
  fileAttributes:    ULONG,
  shareAccess:       ULONG,
  createDisposition: ULONG,
  createOptions:     ULONG,
  eaBuffer:          pointer,
  eaLength:          ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtCreateFile".}

proc NtOpenFile*(
  fileHandle:       ptr HANDLE,
  desiredAccess:    ACCESS_MASK,
  objectAttributes: ptr OBJECT_ATTRIBUTES,
  ioStatusBlock:    ptr IO_STATUS_BLOCK,
  shareAccess:      ULONG,
  openOptions:      ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtOpenFile".}

proc NtReadFile*(
  fileHandle:        HANDLE,
  event:             HANDLE,
  apcRoutine:        pointer,
  apcContext:        pointer,
  ioStatusBlock:     ptr IO_STATUS_BLOCK,
  buffer:            pointer,
  length:            ULONG,
  byteOffset:        ptr LARGE_INTEGER,
  key:               ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtReadFile".}

proc NtWriteFile*(
  fileHandle:    HANDLE,
  event:         HANDLE,
  apcRoutine:    pointer,
  apcContext:    pointer,
  ioStatusBlock: ptr IO_STATUS_BLOCK,
  buffer:        pointer,
  length:        ULONG,
  byteOffset:    ptr LARGE_INTEGER,
  key:           ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtWriteFile".}

proc NtReadFileScatter*(
  fileHandle:    HANDLE,
  event:         HANDLE,
  apcRoutine:    pointer,
  apcContext:    pointer,
  ioStatusBlock: ptr IO_STATUS_BLOCK,
  segmentArray:  ptr FILE_SEGMENT_ELEMENT,
  length:        ULONG,
  byteOffset:    ptr LARGE_INTEGER,
  key:           ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtReadFileScatter".}

proc NtWriteFileGather*(
  fileHandle:    HANDLE,
  event:         HANDLE,
  apcRoutine:    pointer,
  apcContext:    pointer,
  ioStatusBlock: ptr IO_STATUS_BLOCK,
  segmentArray:  ptr FILE_SEGMENT_ELEMENT,
  length:        ULONG,
  byteOffset:    ptr LARGE_INTEGER,
  key:           ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtWriteFileGather".}

proc NtDeleteFile*(
  objectAttributes: ptr OBJECT_ATTRIBUTES
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtDeleteFile".}

proc NtFlushBuffersFile*(
  fileHandle:    HANDLE,
  ioStatusBlock: ptr IO_STATUS_BLOCK
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtFlushBuffersFile".}

proc NtCancelIoFile*(
  fileHandle:    HANDLE,
  ioStatusBlock: ptr IO_STATUS_BLOCK
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtCancelIoFile".}

proc NtCancelIoFileEx*(
  fileHandle:    HANDLE,
  ioRequestToCancel: ptr IO_STATUS_BLOCK,
  ioStatusBlock: ptr IO_STATUS_BLOCK
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtCancelIoFileEx".}

proc NtCancelSynchronousIoFile*(
  threadHandle:  HANDLE,
  ioRequestToCancel: ptr IO_STATUS_BLOCK,
  ioStatusBlock: ptr IO_STATUS_BLOCK
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtCancelSynchronousIoFile".}

proc NtQueryInformationFile*(
  fileHandle:              HANDLE,
  ioStatusBlock:           ptr IO_STATUS_BLOCK,
  fileInformation:         pointer,
  length:                  ULONG,
  fileInformationClass:    FILE_INFORMATION_CLASS
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtQueryInformationFile".}

proc NtSetInformationFile*(
  fileHandle:           HANDLE,
  ioStatusBlock:        ptr IO_STATUS_BLOCK,
  fileInformation:      pointer,
  length:               ULONG,
  fileInformationClass: FILE_INFORMATION_CLASS
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtSetInformationFile".}

proc NtQueryDirectoryFile*(
  fileHandle:           HANDLE,
  event:                HANDLE,
  apcRoutine:           pointer,
  apcContext:           pointer,
  ioStatusBlock:        ptr IO_STATUS_BLOCK,
  fileInformation:      pointer,
  length:               ULONG,
  fileInformationClass: FILE_INFORMATION_CLASS,
  returnSingleEntry:    BOOL,
  fileName:             ptr UNICODE_STRING,
  restartScan:          BOOL
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtQueryDirectoryFile".}

proc NtQueryDirectoryFileEx*(
  fileHandle:           HANDLE,
  event:                HANDLE,
  apcRoutine:           pointer,
  apcContext:           pointer,
  ioStatusBlock:        ptr IO_STATUS_BLOCK,
  fileInformation:      pointer,
  length:               ULONG,
  fileInformationClass: FILE_INFORMATION_CLASS,
  queryFlags:           ULONG,
  fileName:             ptr UNICODE_STRING
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtQueryDirectoryFileEx".}
  ## Windows 10 RS3+

proc NtQueryVolumeInformationFile*(
  fileHandle:              HANDLE,
  ioStatusBlock:           ptr IO_STATUS_BLOCK,
  fsInformation:           pointer,
  length:                  ULONG,
  fsInformationClass:      FS_INFORMATION_CLASS
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtQueryVolumeInformationFile".}

proc NtSetVolumeInformationFile*(
  fileHandle:           HANDLE,
  ioStatusBlock:        ptr IO_STATUS_BLOCK,
  fsInformation:        pointer,
  length:               ULONG,
  fsInformationClass:   FS_INFORMATION_CLASS
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtSetVolumeInformationFile".}

proc NtDeviceIoControlFile*(
  fileHandle:         HANDLE,
  event:              HANDLE,
  apcRoutine:         pointer,
  apcContext:         pointer,
  ioStatusBlock:      ptr IO_STATUS_BLOCK,
  ioControlCode:      ULONG,
  inputBuffer:        pointer,
  inputBufferLength:  ULONG,
  outputBuffer:       pointer,
  outputBufferLength: ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtDeviceIoControlFile".}

proc NtFsControlFile*(
  fileHandle:         HANDLE,
  event:              HANDLE,
  apcRoutine:         pointer,
  apcContext:         pointer,
  ioStatusBlock:      ptr IO_STATUS_BLOCK,
  fsControlCode:      ULONG,
  inputBuffer:        pointer,
  inputBufferLength:  ULONG,
  outputBuffer:       pointer,
  outputBufferLength: ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtFsControlFile".}

proc NtLockFile*(
  fileHandle:     HANDLE,
  event:          HANDLE,
  apcRoutine:     pointer,
  apcContext:     pointer,
  ioStatusBlock:  ptr IO_STATUS_BLOCK,
  byteOffset:     ptr LARGE_INTEGER,
  length:         ptr LARGE_INTEGER,
  key:            ULONG,
  failImmediately: BOOL,
  exclusiveLock:  BOOL
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtLockFile".}

proc NtUnlockFile*(
  fileHandle:    HANDLE,
  ioStatusBlock: ptr IO_STATUS_BLOCK,
  byteOffset:    ptr LARGE_INTEGER,
  length:        ptr LARGE_INTEGER,
  key:           ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtUnlockFile".}

proc NtCreateMailslotFile*(
  fileHandle:        ptr HANDLE,
  desiredAccess:     ACCESS_MASK,
  objectAttributes:  ptr OBJECT_ATTRIBUTES,
  ioStatusBlock:     ptr IO_STATUS_BLOCK,
  createOptions:     ULONG,
  mailslotQuota:     ULONG,
  maxMessageSize:    ULONG,
  readTimeout:       ptr LARGE_INTEGER
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtCreateMailslotFile".}

proc NtCreateNamedPipeFile*(
  fileHandle:         ptr HANDLE,
  desiredAccess:      ACCESS_MASK,
  objectAttributes:   ptr OBJECT_ATTRIBUTES,
  ioStatusBlock:      ptr IO_STATUS_BLOCK,
  shareAccess:        ULONG,
  createDisposition:  ULONG,
  createOptions:      ULONG,
  namedPipeType:      ULONG,
  readMode:           ULONG,
  completionMode:     ULONG,
  maximumInstances:   ULONG,
  inboundQuota:       ULONG,
  outboundQuota:      ULONG,
  defaultTimeout:     ptr LARGE_INTEGER
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtCreateNamedPipeFile".}

# =============================================================================
#  Раздел 6. Реестр
# =============================================================================

proc NtCreateKey*(
  keyHandle:        ptr HANDLE,
  desiredAccess:    ACCESS_MASK,
  objectAttributes: ptr OBJECT_ATTRIBUTES,
  titleIndex:       ULONG,
  class:            ptr UNICODE_STRING,
  createOptions:    ULONG,
  disposition:      ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtCreateKey".}

proc NtCreateKeyTransacted*(
  keyHandle:        ptr HANDLE,
  desiredAccess:    ACCESS_MASK,
  objectAttributes: ptr OBJECT_ATTRIBUTES,
  titleIndex:       ULONG,
  class:            ptr UNICODE_STRING,
  createOptions:    ULONG,
  transactionHandle: HANDLE,
  disposition:      ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtCreateKeyTransacted".}

proc NtOpenKey*(
  keyHandle:        ptr HANDLE,
  desiredAccess:    ACCESS_MASK,
  objectAttributes: ptr OBJECT_ATTRIBUTES
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtOpenKey".}

proc NtOpenKeyEx*(
  keyHandle:        ptr HANDLE,
  desiredAccess:    ACCESS_MASK,
  objectAttributes: ptr OBJECT_ATTRIBUTES,
  openOptions:      ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtOpenKeyEx".}

proc NtOpenKeyTransacted*(
  keyHandle:         ptr HANDLE,
  desiredAccess:     ACCESS_MASK,
  objectAttributes:  ptr OBJECT_ATTRIBUTES,
  transactionHandle: HANDLE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtOpenKeyTransacted".}

proc NtDeleteKey*(
  keyHandle: HANDLE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtDeleteKey".}

proc NtDeleteValueKey*(
  keyHandle:  HANDLE,
  valueName:  ptr UNICODE_STRING
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtDeleteValueKey".}

proc NtQueryKey*(
  keyHandle:            HANDLE,
  keyInformationClass:  KEY_INFORMATION_CLASS,
  keyInformation:       pointer,
  length:               ULONG,
  resultLength:         ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtQueryKey".}

proc NtSetValueKey*(
  keyHandle:   HANDLE,
  valueName:   ptr UNICODE_STRING,
  titleIndex:  ULONG,
  dataType:    ULONG,
  data:        pointer,
  dataSize:    ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtSetValueKey".}

proc NtQueryValueKey*(
  keyHandle:                HANDLE,
  valueName:                ptr UNICODE_STRING,
  keyValueInformationClass: KEY_VALUE_INFORMATION_CLASS,
  keyValueInformation:      pointer,
  length:                   ULONG,
  resultLength:             ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtQueryValueKey".}

proc NtEnumerateKey*(
  keyHandle:           HANDLE,
  index:               ULONG,
  keyInformationClass: KEY_INFORMATION_CLASS,
  keyInformation:      pointer,
  length:              ULONG,
  resultLength:        ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtEnumerateKey".}

proc NtEnumerateValueKey*(
  keyHandle:                HANDLE,
  index:                    ULONG,
  keyValueInformationClass: KEY_VALUE_INFORMATION_CLASS,
  keyValueInformation:      pointer,
  length:                   ULONG,
  resultLength:             ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtEnumerateValueKey".}

proc NtFlushKey*(
  keyHandle: HANDLE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtFlushKey".}

proc NtRenameKey*(
  keyHandle: HANDLE,
  newName:   ptr UNICODE_STRING
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtRenameKey".}

proc NtCopyKey*(
  keySrc:    HANDLE,
  keyDst:    HANDLE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtCopyKey".}

proc NtLoadKey*(
  targetKey:  ptr OBJECT_ATTRIBUTES,
  sourceFile: ptr OBJECT_ATTRIBUTES
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtLoadKey".}

proc NtLoadKey2*(
  targetKey:  ptr OBJECT_ATTRIBUTES,
  sourceFile: ptr OBJECT_ATTRIBUTES,
  flags:      ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtLoadKey2".}

proc NtUnloadKey*(
  targetKey: ptr OBJECT_ATTRIBUTES
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtUnloadKey".}

proc NtUnloadKey2*(
  targetKey: ptr OBJECT_ATTRIBUTES,
  flags:     ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtUnloadKey2".}

proc NtSaveKey*(
  keyHandle:  HANDLE,
  fileHandle: HANDLE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtSaveKey".}

proc NtSaveKeyEx*(
  keyHandle:  HANDLE,
  fileHandle: HANDLE,
  format:     ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtSaveKeyEx".}

proc NtRestoreKey*(
  keyHandle:  HANDLE,
  fileHandle: HANDLE,
  flags:      ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtRestoreKey".}

proc NtNotifyChangeKey*(
  keyHandle:       HANDLE,
  event:           HANDLE,
  apcRoutine:      pointer,
  apcContext:      pointer,
  ioStatusBlock:   ptr IO_STATUS_BLOCK,
  completionFilter: ULONG,
  watchTree:       BOOL,
  buffer:          pointer,
  bufferSize:      ULONG,
  asynchronous:    BOOL
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtNotifyChangeKey".}

proc NtNotifyChangeMultipleKeys*(
  masterKeyHandle:  HANDLE,
  count:            ULONG,
  subordinateObjects: ptr OBJECT_ATTRIBUTES,
  event:            HANDLE,
  apcRoutine:       pointer,
  apcContext:       pointer,
  ioStatusBlock:    ptr IO_STATUS_BLOCK,
  completionFilter: ULONG,
  watchTree:        BOOL,
  buffer:           pointer,
  bufferSize:       ULONG,
  asynchronous:     BOOL
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtNotifyChangeMultipleKeys".}

# =============================================================================
#  Раздел 7. Объекты синхронизации
# =============================================================================

proc NtCreateEvent*(
  eventHandle:      ptr HANDLE,
  desiredAccess:    ACCESS_MASK,
  objectAttributes: ptr OBJECT_ATTRIBUTES,
  eventType:        EVENT_TYPE,
  initialState:     BOOL
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtCreateEvent".}

proc NtOpenEvent*(
  eventHandle:      ptr HANDLE,
  desiredAccess:    ACCESS_MASK,
  objectAttributes: ptr OBJECT_ATTRIBUTES
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtOpenEvent".}

proc NtSetEvent*(
  eventHandle:    HANDLE,
  previousState:  ptr LONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtSetEvent".}

proc NtResetEvent*(
  eventHandle:   HANDLE,
  previousState: ptr LONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtResetEvent".}

proc NtPulseEvent*(
  eventHandle:   HANDLE,
  previousState: ptr LONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtPulseEvent".}

proc NtQueryEvent*(
  eventHandle:           HANDLE,
  eventInformationClass: EVENT_INFORMATION_CLASS,
  eventInformation:      pointer,
  eventInformationLength: ULONG,
  returnLength:          ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtQueryEvent".}

proc NtCreateMutant*(
  mutantHandle:     ptr HANDLE,
  desiredAccess:    ACCESS_MASK,
  objectAttributes: ptr OBJECT_ATTRIBUTES,
  initialOwner:     BOOL
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtCreateMutant".}

proc NtOpenMutant*(
  mutantHandle:     ptr HANDLE,
  desiredAccess:    ACCESS_MASK,
  objectAttributes: ptr OBJECT_ATTRIBUTES
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtOpenMutant".}

proc NtReleaseMutant*(
  mutantHandle:  HANDLE,
  previousCount: ptr LONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtReleaseMutant".}

proc NtQueryMutant*(
  mutantHandle:            HANDLE,
  mutantInformationClass:  MUTANT_INFORMATION_CLASS,
  mutantInformation:       pointer,
  mutantInformationLength: ULONG,
  returnLength:            ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtQueryMutant".}

proc NtCreateSemaphore*(
  semaphoreHandle:  ptr HANDLE,
  desiredAccess:    ACCESS_MASK,
  objectAttributes: ptr OBJECT_ATTRIBUTES,
  initialCount:     LONG,
  maximumCount:     LONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtCreateSemaphore".}

proc NtOpenSemaphore*(
  semaphoreHandle:  ptr HANDLE,
  desiredAccess:    ACCESS_MASK,
  objectAttributes: ptr OBJECT_ATTRIBUTES
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtOpenSemaphore".}

proc NtReleaseSemaphore*(
  semaphoreHandle: HANDLE,
  releaseCount:    LONG,
  previousCount:   ptr LONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtReleaseSemaphore".}

proc NtQuerySemaphore*(
  semaphoreHandle:            HANDLE,
  semaphoreInformationClass:  SEMAPHORE_INFORMATION_CLASS,
  semaphoreInformation:       pointer,
  semaphoreInformationLength: ULONG,
  returnLength:               ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtQuerySemaphore".}

proc NtCreateTimer*(
  timerHandle:      ptr HANDLE,
  desiredAccess:    ACCESS_MASK,
  objectAttributes: ptr OBJECT_ATTRIBUTES,
  timerType:        TIMER_TYPE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtCreateTimer".}

proc NtOpenTimer*(
  timerHandle:      ptr HANDLE,
  desiredAccess:    ACCESS_MASK,
  objectAttributes: ptr OBJECT_ATTRIBUTES
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtOpenTimer".}

proc NtSetTimer*(
  timerHandle:    HANDLE,
  dueTime:        ptr LARGE_INTEGER,
  timerApcRoutine: pointer,
  timerContext:   pointer,
  resumeTimer:    BOOL,
  period:         LONG,
  previousState:  ptr BOOL
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtSetTimer".}

proc NtSetTimer2*(
  timerHandle:    HANDLE,
  dueTime:        ptr LARGE_INTEGER,
  period:         ptr LARGE_INTEGER,
  parameters:     ptr T2_SET_PARAMETERS
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtSetTimer2".}
  ## Windows 10+

proc NtCancelTimer*(
  timerHandle:   HANDLE,
  currentState:  ptr BOOL
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtCancelTimer".}

proc NtQueryTimer*(
  timerHandle:            HANDLE,
  timerInformationClass:  TIMER_INFORMATION_CLASS,
  timerInformation:       pointer,
  timerInformationLength: ULONG,
  returnLength:           ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtQueryTimer".}

proc NtCreateIoCompletion*(
  ioCompletionHandle: ptr HANDLE,
  desiredAccess:      ACCESS_MASK,
  objectAttributes:   ptr OBJECT_ATTRIBUTES,
  count:              ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtCreateIoCompletion".}

proc NtOpenIoCompletion*(
  ioCompletionHandle: ptr HANDLE,
  desiredAccess:      ACCESS_MASK,
  objectAttributes:   ptr OBJECT_ATTRIBUTES
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtOpenIoCompletion".}

proc NtSetIoCompletion*(
  ioCompletionHandle: HANDLE,
  keyContext:         pointer,
  apcContext:         pointer,
  ioStatus:           NTSTATUS,
  ioStatusInformation: ULONG_PTR
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtSetIoCompletion".}

proc NtRemoveIoCompletion*(
  ioCompletionHandle:    HANDLE,
  keyContext:            ptr pointer,
  apcContext:            ptr pointer,
  ioStatusBlock:         ptr IO_STATUS_BLOCK,
  timeout:               ptr LARGE_INTEGER
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtRemoveIoCompletion".}

proc NtRemoveIoCompletionEx*(
  ioCompletionHandle:  HANDLE,
  ioWaitPacketList:    ptr FILE_IO_COMPLETION_INFORMATION,
  count:               ULONG,
  numEntriesRemoved:   ptr ULONG,
  timeout:             ptr LARGE_INTEGER,
  alertable:           BOOL
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtRemoveIoCompletionEx".}

proc NtQueryIoCompletion*(
  ioCompletionHandle:            HANDLE,
  ioCompletionInformationClass:  IO_COMPLETION_INFORMATION_CLASS,
  ioCompletionInformation:       pointer,
  ioCompletionInformationLength: ULONG,
  returnLength:                  ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtQueryIoCompletion".}

# =============================================================================
#  Раздел 8. Ожидание (Wait)
# =============================================================================

proc NtWaitForSingleObject*(
  handle:    HANDLE,
  alertable: BOOL,
  timeout:   ptr LARGE_INTEGER
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtWaitForSingleObject".}

proc NtWaitForMultipleObjects*(
  count:     ULONG,
  handles:   ptr HANDLE,
  waitType:  WAIT_TYPE,
  alertable: BOOL,
  timeout:   ptr LARGE_INTEGER
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtWaitForMultipleObjects".}

proc NtWaitForMultipleObjects32*(
  count:     ULONG,
  handles:   ptr LONG,
  waitType:  WAIT_TYPE,
  alertable: BOOL,
  timeout:   ptr LARGE_INTEGER
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtWaitForMultipleObjects32".}

proc NtSignalAndWaitForSingleObject*(
  signalHandle: HANDLE,
  waitHandle:   HANDLE,
  alertable:    BOOL,
  timeout:      ptr LARGE_INTEGER
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtSignalAndWaitForSingleObject".}

# =============================================================================
#  Раздел 9. Токены и безопасность
# =============================================================================

proc NtOpenProcessToken*(
  processHandle: HANDLE,
  desiredAccess: ACCESS_MASK,
  tokenHandle:   ptr HANDLE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtOpenProcessToken".}

proc NtOpenProcessTokenEx*(
  processHandle:    HANDLE,
  desiredAccess:    ACCESS_MASK,
  handleAttributes: ULONG,
  tokenHandle:      ptr HANDLE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtOpenProcessTokenEx".}

proc NtOpenThreadToken*(
  threadHandle:  HANDLE,
  desiredAccess: ACCESS_MASK,
  openAsSelf:    BOOL,
  tokenHandle:   ptr HANDLE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtOpenThreadToken".}

proc NtOpenThreadTokenEx*(
  threadHandle:     HANDLE,
  desiredAccess:    ACCESS_MASK,
  openAsSelf:       BOOL,
  handleAttributes: ULONG,
  tokenHandle:      ptr HANDLE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtOpenThreadTokenEx".}

proc NtDuplicateToken*(
  existingTokenHandle: HANDLE,
  desiredAccess:       ACCESS_MASK,
  objectAttributes:    ptr OBJECT_ATTRIBUTES,
  effectiveOnly:       BOOL,
  tokenType:           TOKEN_TYPE,
  newTokenHandle:      ptr HANDLE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtDuplicateToken".}

proc NtQueryInformationToken*(
  tokenHandle:             HANDLE,
  tokenInformationClass:   TOKEN_INFORMATION_CLASS,
  tokenInformation:        pointer,
  tokenInformationLength:  ULONG,
  returnLength:            ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtQueryInformationToken".}

proc NtSetInformationToken*(
  tokenHandle:            HANDLE,
  tokenInformationClass:  TOKEN_INFORMATION_CLASS,
  tokenInformation:       pointer,
  tokenInformationLength: ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtSetInformationToken".}

proc NtAdjustPrivilegesToken*(
  tokenHandle:          HANDLE,
  disableAllPrivileges: BOOL,
  newState:             ptr TOKEN_PRIVILEGES,
  bufferLength:         ULONG,
  previousState:        ptr TOKEN_PRIVILEGES,
  returnLength:         ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtAdjustPrivilegesToken".}

proc NtAdjustGroupsToken*(
  tokenHandle:     HANDLE,
  resetToDefault:  BOOL,
  newState:        ptr TOKEN_GROUPS,
  bufferLength:    ULONG,
  previousState:   ptr TOKEN_GROUPS,
  returnLength:    ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtAdjustGroupsToken".}

proc NtFilterToken*(
  existingTokenHandle: HANDLE,
  flags:               ULONG,
  sidsToDisable:       ptr TOKEN_GROUPS,
  privilegesToDelete:  ptr TOKEN_PRIVILEGES,
  restrictedSids:      ptr TOKEN_GROUPS,
  newTokenHandle:      ptr HANDLE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtFilterToken".}

proc NtImpersonateAnonymousToken*(
  threadHandle: HANDLE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtImpersonateAnonymousToken".}

proc NtCompareTokens*(
  firstTokenHandle:  HANDLE,
  secondTokenHandle: HANDLE,
  equal:             ptr BOOL
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtCompareTokens".}

proc NtPrivilegeCheck*(
  clientToken:        HANDLE,
  requiredPrivileges: ptr PRIVILEGE_SET,
  result:             ptr BOOL
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtPrivilegeCheck".}

proc NtAccessCheck*(
  securityDescriptor:  PSECURITY_DESCRIPTOR,
  clientToken:         HANDLE,
  desiredAccess:       ACCESS_MASK,
  genericMapping:      ptr GENERIC_MAPPING,
  privilegeSet:        ptr PRIVILEGE_SET,
  privilegeSetLength:  ptr ULONG,
  grantedAccess:       ptr ACCESS_MASK,
  accessStatus:        ptr NTSTATUS
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtAccessCheck".}

proc NtAccessCheckByType*(
  securityDescriptor:  PSECURITY_DESCRIPTOR,
  principalSelfSid:    PSID,
  clientToken:         HANDLE,
  desiredAccess:       ACCESS_MASK,
  objectTypeList:      ptr OBJECT_TYPE_LIST,
  objectTypeListLength: ULONG,
  genericMapping:      ptr GENERIC_MAPPING,
  privilegeSet:        ptr PRIVILEGE_SET,
  privilegeSetLength:  ptr ULONG,
  grantedAccess:       ptr ACCESS_MASK,
  accessStatus:        ptr NTSTATUS
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtAccessCheckByType".}

# =============================================================================
#  Раздел 10. Системная информация
# =============================================================================

proc NtQuerySystemInformation*(
  systemInformationClass:  SYSTEM_INFORMATION_CLASS,
  systemInformation:       pointer,
  systemInformationLength: ULONG,
  returnLength:            ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtQuerySystemInformation".}

proc NtQuerySystemInformationEx*(
  systemInformationClass:  SYSTEM_INFORMATION_CLASS,
  inputBuffer:             pointer,
  inputBufferLength:       ULONG,
  systemInformation:       pointer,
  systemInformationLength: ULONG,
  returnLength:            ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtQuerySystemInformationEx".}
  ## Windows 8+

proc NtSetSystemInformation*(
  systemInformationClass:  SYSTEM_INFORMATION_CLASS,
  systemInformation:       pointer,
  systemInformationLength: ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtSetSystemInformation".}

proc NtQuerySystemTime*(
  systemTime: ptr LARGE_INTEGER
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtQuerySystemTime".}

proc NtSetSystemTime*(
  systemTime: ptr LARGE_INTEGER,
  previousTime: ptr LARGE_INTEGER
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtSetSystemTime".}

proc NtQueryPerformanceCounter*(
  performanceCounter:    ptr LARGE_INTEGER,
  performanceFrequency:  ptr LARGE_INTEGER
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtQueryPerformanceCounter".}

proc NtQueryInterruptTime*(
  interruptTime: ptr ULONGLONG
): void {.stdcall, dynlib: "ntdll", importc: "NtQueryInterruptTime".}

proc NtQueryInterruptTimePrecise*(
  interruptTimePrecise: ptr ULONGLONG
): void {.stdcall, dynlib: "ntdll", importc: "NtQueryInterruptTimePrecise".}

proc NtGetTickCount*(): ULONG {.stdcall, dynlib: "ntdll", importc: "NtGetTickCount".}

proc NtGetTickCount64*(): ULONGLONG {.stdcall, dynlib: "ntdll", importc: "NtGetTickCount64".}

proc NtQueryTimerResolution*(
  minimumResolution: ptr ULONG,
  maximumResolution: ptr ULONG,
  currentResolution: ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtQueryTimerResolution".}

proc NtSetTimerResolution*(
  desiredResolution: ULONG,
  setResolution:     BOOL,
  currentResolution: ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtSetTimerResolution".}

proc NtRaiseHardError*(
  errorStatus:        NTSTATUS,
  numberOfParameters: ULONG,
  unicodeStringParameterMask: ULONG,
  parameters:         ptr ULONG_PTR,
  validResponseOptions: ULONG,
  response:           ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtRaiseHardError".}

proc NtDisplayString*(
  str: ptr UNICODE_STRING
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtDisplayString".}

proc NtShutdownSystem*(
  action: SHUTDOWN_ACTION
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtShutdownSystem".}

proc NtSetSystemPowerState*(
  systemAction:   POWER_ACTION,
  minSystemState: SYSTEM_POWER_STATE,
  flags:          ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtSetSystemPowerState".}

proc NtInitiatePowerAction*(
  systemAction:   POWER_ACTION,
  minSystemState: SYSTEM_POWER_STATE,
  flags:          ULONG,
  asynchronous:   BOOL
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtInitiatePowerAction".}

proc NtPowerInformation*(
  informationLevel:       POWER_INFORMATION_LEVEL,
  inputBuffer:            pointer,
  inputBufferLength:      ULONG,
  outputBuffer:           pointer,
  outputBufferLength:     ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtPowerInformation".}

# =============================================================================
#  Раздел 11. Дескрипторы объектов
# =============================================================================

proc NtClose*(
  handle: HANDLE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtClose".}
  ## Закрывает дескриптор объекта ядра.

proc NtDuplicateObject*(
  sourceProcessHandle: HANDLE,
  sourceHandle:        HANDLE,
  targetProcessHandle: HANDLE,
  targetHandle:        ptr HANDLE,
  desiredAccess:       ACCESS_MASK,
  handleAttributes:    ULONG,
  options:             ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtDuplicateObject".}

proc NtQueryObject*(
  handle:                  HANDLE,
  objectInformationClass:  OBJECT_INFORMATION_CLASS,
  objectInformation:       pointer,
  objectInformationLength: ULONG,
  returnLength:            ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtQueryObject".}

proc NtSetInformationObject*(
  handle:                  HANDLE,
  objectInformationClass:  OBJECT_INFORMATION_CLASS,
  objectInformation:       pointer,
  objectInformationLength: ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtSetInformationObject".}

proc NtQuerySecurityObject*(
  handle:                HANDLE,
  securityInformation:   SECURITY_INFORMATION,
  securityDescriptor:    PSECURITY_DESCRIPTOR,
  length:                ULONG,
  lengthNeeded:          ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtQuerySecurityObject".}

proc NtSetSecurityObject*(
  handle:              HANDLE,
  securityInformation: SECURITY_INFORMATION,
  securityDescriptor:  PSECURITY_DESCRIPTOR
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtSetSecurityObject".}

proc NtMakeTemporaryObject*(
  handle: HANDLE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtMakeTemporaryObject".}

proc NtMakePermanentObject*(
  handle: HANDLE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtMakePermanentObject".}

proc NtCompareObjects*(
  firstObjectHandle:  HANDLE,
  secondObjectHandle: HANDLE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtCompareObjects".}

# =============================================================================
#  Раздел 12. Отладка
# =============================================================================

proc NtCreateDebugObject*(
  debugObjectHandle: ptr HANDLE,
  desiredAccess:     ACCESS_MASK,
  objectAttributes:  ptr OBJECT_ATTRIBUTES,
  flags:             ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtCreateDebugObject".}

proc NtDebugActiveProcess*(
  processHandle:     HANDLE,
  debugObjectHandle: HANDLE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtDebugActiveProcess".}

proc NtRemoveProcessDebug*(
  processHandle:     HANDLE,
  debugObjectHandle: HANDLE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtRemoveProcessDebug".}

proc NtDebugContinue*(
  debugObjectHandle: HANDLE,
  clientId:          ptr CLIENT_ID,
  continueStatus:    NTSTATUS
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtDebugContinue".}

proc NtWaitForDebugEvent*(
  debugObjectHandle: HANDLE,
  alertable:         BOOL,
  timeout:           ptr LARGE_INTEGER,
  waitStateChange:   ptr DBGUI_WAIT_STATE_CHANGE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtWaitForDebugEvent".}

proc NtSetDebugFilterState*(
  componentId: ULONG,
  level:       ULONG,
  state:       BOOL
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtSetDebugFilterState".}

proc NtQueryDebugFilterState*(
  componentId: ULONG,
  level:       ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtQueryDebugFilterState".}

proc NtSystemDebugControl*(
  command:            SYSDBG_COMMAND,
  inputBuffer:        pointer,
  inputBufferLength:  ULONG,
  outputBuffer:       pointer,
  outputBufferLength: ULONG,
  returnLength:       ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtSystemDebugControl".}

# =============================================================================
#  Раздел 13. Транзакции (KTM — Kernel Transaction Manager)
# =============================================================================

proc NtCreateTransaction*(
  transactionHandle: ptr HANDLE,
  desiredAccess:     ACCESS_MASK,
  objectAttributes:  ptr OBJECT_ATTRIBUTES,
  uow:               ptr GUID,
  tmHandle:          HANDLE,
  createOptions:     ULONG,
  isolationLevel:    ULONG,
  isolationFlags:    ULONG,
  timeout:           ptr LARGE_INTEGER,
  description:       ptr UNICODE_STRING
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtCreateTransaction".}

proc NtOpenTransaction*(
  transactionHandle: ptr HANDLE,
  desiredAccess:     ACCESS_MASK,
  objectAttributes:  ptr OBJECT_ATTRIBUTES,
  uow:               ptr GUID,
  tmHandle:          HANDLE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtOpenTransaction".}

proc NtCommitTransaction*(
  transactionHandle: HANDLE,
  wait:              BOOL
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtCommitTransaction".}

proc NtRollbackTransaction*(
  transactionHandle: HANDLE,
  wait:              BOOL
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtRollbackTransaction".}

proc NtQueryInformationTransaction*(
  transactionHandle:            HANDLE,
  transactionInformationClass:  TRANSACTION_INFORMATION_CLASS,
  transactionInformation:       pointer,
  transactionInformationLength: ULONG,
  returnLength:                 ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtQueryInformationTransaction".}

proc NtSetInformationTransaction*(
  transactionHandle:            HANDLE,
  transactionInformationClass:  TRANSACTION_INFORMATION_CLASS,
  transactionInformation:       pointer,
  transactionInformationLength: ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtSetInformationTransaction".}

proc NtCreateTransactionManager*(
  tmHandle:          ptr HANDLE,
  desiredAccess:     ACCESS_MASK,
  objectAttributes:  ptr OBJECT_ATTRIBUTES,
  logFileName:       ptr UNICODE_STRING,
  createOptions:     ULONG,
  commitStrength:    ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtCreateTransactionManager".}

proc NtOpenTransactionManager*(
  tmHandle:          ptr HANDLE,
  desiredAccess:     ACCESS_MASK,
  objectAttributes:  ptr OBJECT_ATTRIBUTES,
  logFileName:       ptr UNICODE_STRING,
  tmIdentity:        ptr GUID,
  openOptions:       ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtOpenTransactionManager".}

proc NtRecoverTransactionManager*(
  tmHandle: HANDLE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtRecoverTransactionManager".}

proc NtRollforwardTransactionManager*(
  tmHandle:      HANDLE,
  virtualClock:  ptr LARGE_INTEGER
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtRollforwardTransactionManager".}

proc NtCreateResourceManager*(
  resourceManagerHandle: ptr HANDLE,
  desiredAccess:         ACCESS_MASK,
  tmHandle:              HANDLE,
  resourceManagerGuid:   ptr GUID,
  objectAttributes:      ptr OBJECT_ATTRIBUTES,
  createOptions:         ULONG,
  description:           ptr UNICODE_STRING
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtCreateResourceManager".}

proc NtOpenResourceManager*(
  resourceManagerHandle: ptr HANDLE,
  desiredAccess:         ACCESS_MASK,
  tmHandle:              HANDLE,
  resourceManagerGuid:   ptr GUID,
  objectAttributes:      ptr OBJECT_ATTRIBUTES
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtOpenResourceManager".}

proc NtCreateEnlistment*(
  enlistmentHandle:  ptr HANDLE,
  desiredAccess:     ACCESS_MASK,
  tmHandle:          HANDLE,
  rmHandle:          HANDLE,
  objectAttributes:  ptr OBJECT_ATTRIBUTES,
  createOptions:     ULONG,
  notificationMask:  NOTIFICATION_MASK,
  enlistmentKey:     pointer
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtCreateEnlistment".}

proc NtCommitEnlistment*(
  enlistmentHandle: HANDLE,
  tmVirtualClock:   ptr LARGE_INTEGER
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtCommitEnlistment".}

proc NtRollbackEnlistment*(
  enlistmentHandle: HANDLE,
  tmVirtualClock:   ptr LARGE_INTEGER
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtRollbackEnlistment".}

# =============================================================================
#  Раздел 14. Порты (LPC / ALPC)
# =============================================================================

proc NtCreatePort*(
  portHandle:          ptr HANDLE,
  objectAttributes:    ptr OBJECT_ATTRIBUTES,
  maxConnectionInfoLength: ULONG,
  maxMessageLength:    ULONG,
  maxPoolUsage:        ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtCreatePort".}

proc NtConnectPort*(
  portHandle:          ptr HANDLE,
  portName:            ptr UNICODE_STRING,
  securityQos:         ptr SECURITY_QUALITY_OF_SERVICE,
  clientView:          ptr PORT_VIEW,
  serverView:          ptr REMOTE_PORT_VIEW,
  maxMessageLength:    ptr ULONG,
  connectionInformation:    pointer,
  connectionInformationLength: ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtConnectPort".}

proc NtListenPort*(
  portHandle:     HANDLE,
  connectionRequest: ptr PORT_MESSAGE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtListenPort".}

proc NtAcceptConnectPort*(
  portHandle:       ptr HANDLE,
  portContext:      pointer,
  connectionRequest: ptr PORT_MESSAGE,
  acceptConnection: BOOL,
  serverView:       ptr PORT_VIEW,
  clientView:       ptr REMOTE_PORT_VIEW
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtAcceptConnectPort".}

proc NtCompleteConnectPort*(
  portHandle: HANDLE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtCompleteConnectPort".}

proc NtRequestPort*(
  portHandle:     HANDLE,
  requestMessage: ptr PORT_MESSAGE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtRequestPort".}

proc NtRequestWaitReplyPort*(
  portHandle:     HANDLE,
  requestMessage: ptr PORT_MESSAGE,
  replyMessage:   ptr PORT_MESSAGE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtRequestWaitReplyPort".}

proc NtReplyPort*(
  portHandle:   HANDLE,
  replyMessage: ptr PORT_MESSAGE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtReplyPort".}

proc NtReplyWaitReceivePort*(
  portHandle:     HANDLE,
  portContext:    ptr pointer,
  replyMessage:   ptr PORT_MESSAGE,
  receiveMessage: ptr PORT_MESSAGE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtReplyWaitReceivePort".}

proc NtAlpcCreatePort*(
  portHandle:       ptr HANDLE,
  objectAttributes: ptr OBJECT_ATTRIBUTES,
  portAttributes:   ptr ALPC_PORT_ATTRIBUTES
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtAlpcCreatePort".}

proc NtAlpcConnectPort*(
  portHandle:       ptr HANDLE,
  portName:         ptr UNICODE_STRING,
  objectAttributes: ptr OBJECT_ATTRIBUTES,
  portAttributes:   ptr ALPC_PORT_ATTRIBUTES,
  flags:            ULONG,
  requiredServerSid: PSID,
  connectionMessage: ptr ALPC_MESSAGE,
  bufferLength:     ptr ULONG,
  outMessageAttributes: ptr ALPC_MESSAGE_ATTRIBUTES,
  inMessageAttributes:  ptr ALPC_MESSAGE_ATTRIBUTES,
  timeout:          ptr LARGE_INTEGER
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtAlpcConnectPort".}

proc NtAlpcSendWaitReceivePort*(
  portHandle:           HANDLE,
  flags:                ULONG,
  sendMessage:          ptr ALPC_MESSAGE,
  sendMessageAttributes: ptr ALPC_MESSAGE_ATTRIBUTES,
  receiveMessage:       ptr ALPC_MESSAGE,
  bufferLength:         ptr ULONG,
  receiveMessageAttributes: ptr ALPC_MESSAGE_ATTRIBUTES,
  timeout:              ptr LARGE_INTEGER
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtAlpcSendWaitReceivePort".}

proc NtAlpcAcceptConnectPort*(
  portHandle:           ptr HANDLE,
  connectionPortHandle: HANDLE,
  flags:                ULONG,
  objectAttributes:     ptr OBJECT_ATTRIBUTES,
  portAttributes:       ptr ALPC_PORT_ATTRIBUTES,
  portContext:          pointer,
  connectionRequest:    ptr ALPC_MESSAGE,
  connectionMessageAttributes: ptr ALPC_MESSAGE_ATTRIBUTES,
  acceptConnection:     BOOL
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtAlpcAcceptConnectPort".}

proc NtAlpcDisconnectPort*(
  portHandle: HANDLE,
  flags:      ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtAlpcDisconnectPort".}

proc NtAlpcQueryInformation*(
  portHandle:            HANDLE,
  portInformationClass:  ALPC_PORT_INFORMATION_CLASS,
  portInformation:       pointer,
  length:                ULONG,
  returnLength:          ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtAlpcQueryInformation".}

proc NtAlpcSetInformation*(
  portHandle:           HANDLE,
  portInformationClass: ALPC_PORT_INFORMATION_CLASS,
  portInformation:      pointer,
  length:               ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtAlpcSetInformation".}

# =============================================================================
#  Раздел 15. Heap / Пул NT
# =============================================================================

proc RtlCreateHeap*(
  flags:            ULONG,
  heapBase:         pointer,
  reserveSize:      SIZE_T,
  commitSize:       SIZE_T,
  lock:             pointer,
  parameters:       ptr RTL_HEAP_PARAMETERS
): pointer {.stdcall, dynlib: "ntdll", importc: "RtlCreateHeap".}

proc RtlDestroyHeap*(
  heapHandle: pointer
): pointer {.stdcall, dynlib: "ntdll", importc: "RtlDestroyHeap".}

proc RtlAllocateHeap*(
  heapHandle: pointer,
  flags:      ULONG,
  size:       SIZE_T
): pointer {.stdcall, dynlib: "ntdll", importc: "RtlAllocateHeap".}

proc RtlFreeHeap*(
  heapHandle: pointer,
  flags:      ULONG,
  baseAddress: pointer
): BOOL {.stdcall, dynlib: "ntdll", importc: "RtlFreeHeap".}

proc RtlReAllocateHeap*(
  heapHandle: pointer,
  flags:      ULONG,
  baseAddress: pointer,
  size:       SIZE_T
): pointer {.stdcall, dynlib: "ntdll", importc: "RtlReAllocateHeap".}

proc RtlSizeHeap*(
  heapHandle:  pointer,
  flags:       ULONG,
  baseAddress: pointer
): SIZE_T {.stdcall, dynlib: "ntdll", importc: "RtlSizeHeap".}

proc RtlCompactHeap*(
  heapHandle: pointer,
  flags:      ULONG
): SIZE_T {.stdcall, dynlib: "ntdll", importc: "RtlCompactHeap".}

proc RtlLockHeap*(
  heapHandle: pointer
): BOOL {.stdcall, dynlib: "ntdll", importc: "RtlLockHeap".}

proc RtlUnlockHeap*(
  heapHandle: pointer
): BOOL {.stdcall, dynlib: "ntdll", importc: "RtlUnlockHeap".}

proc RtlGetProcessHeaps*(
  numberOfHeaps: ULONG,
  processHeaps:  ptr pointer
): ULONG {.stdcall, dynlib: "ntdll", importc: "RtlGetProcessHeaps".}

# =============================================================================
#  Раздел 16. RTL — строки Unicode / Ansi
# =============================================================================

proc RtlInitUnicodeString*(
  destinationString: ptr UNICODE_STRING,
  sourceString:      LPCWSTR
): void {.stdcall, dynlib: "ntdll", importc: "RtlInitUnicodeString".}

proc RtlInitUnicodeStringEx*(
  destinationString: ptr UNICODE_STRING,
  sourceString:      LPCWSTR
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "RtlInitUnicodeStringEx".}

proc RtlInitAnsiString*(
  destinationString: ptr ANSI_STRING,
  sourceString:      LPCSTR
): void {.stdcall, dynlib: "ntdll", importc: "RtlInitAnsiString".}

proc RtlFreeUnicodeString*(
  unicodeString: ptr UNICODE_STRING
): void {.stdcall, dynlib: "ntdll", importc: "RtlFreeUnicodeString".}

proc RtlFreeAnsiString*(
  ansiString: ptr ANSI_STRING
): void {.stdcall, dynlib: "ntdll", importc: "RtlFreeAnsiString".}

proc RtlAnsiStringToUnicodeString*(
  destinationString: ptr UNICODE_STRING,
  sourceString:      ptr ANSI_STRING,
  allocateDestinationString: BOOL
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "RtlAnsiStringToUnicodeString".}

proc RtlUnicodeStringToAnsiString*(
  destinationString: ptr ANSI_STRING,
  sourceString:      ptr UNICODE_STRING,
  allocateDestinationString: BOOL
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "RtlUnicodeStringToAnsiString".}

proc RtlCompareUnicodeString*(
  string1:       ptr UNICODE_STRING,
  string2:       ptr UNICODE_STRING,
  caseInSensitive: BOOL
): LONG {.stdcall, dynlib: "ntdll", importc: "RtlCompareUnicodeString".}

proc RtlEqualUnicodeString*(
  string1:        ptr UNICODE_STRING,
  string2:        ptr UNICODE_STRING,
  caseInSensitive: BOOL
): BOOL {.stdcall, dynlib: "ntdll", importc: "RtlEqualUnicodeString".}

proc RtlCopyUnicodeString*(
  destinationString: ptr UNICODE_STRING,
  sourceString:      ptr UNICODE_STRING
): void {.stdcall, dynlib: "ntdll", importc: "RtlCopyUnicodeString".}

proc RtlAppendUnicodeStringToString*(
  destination: ptr UNICODE_STRING,
  source:      ptr UNICODE_STRING
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "RtlAppendUnicodeStringToString".}

proc RtlAppendUnicodeToString*(
  destination: ptr UNICODE_STRING,
  source:      LPCWSTR
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "RtlAppendUnicodeToString".}

proc RtlUpcaseUnicodeString*(
  destinationString: ptr UNICODE_STRING,
  sourceString:      ptr UNICODE_STRING,
  allocateDestinationString: BOOL
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "RtlUpcaseUnicodeString".}

proc RtlDowncaseUnicodeString*(
  destinationString: ptr UNICODE_STRING,
  sourceString:      ptr UNICODE_STRING,
  allocateDestinationString: BOOL
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "RtlDowncaseUnicodeString".}

proc RtlHashUnicodeString*(
  str:            ptr UNICODE_STRING,
  caseInSensitive: BOOL,
  hashAlgorithm:  ULONG,
  hashValue:      ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "RtlHashUnicodeString".}

proc RtlDuplicateUnicodeString*(
  flags:             ULONG,
  stringIn:          ptr UNICODE_STRING,
  stringOut:         ptr UNICODE_STRING
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "RtlDuplicateUnicodeString".}

proc RtlUnicodeStringToInteger*(
  str:     ptr UNICODE_STRING,
  base:    ULONG,
  value:   ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "RtlUnicodeStringToInteger".}

proc RtlIntegerToUnicodeString*(
  value:  ULONG,
  base:   ULONG,
  str:    ptr UNICODE_STRING
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "RtlIntegerToUnicodeString".}

proc RtlInt64ToUnicodeString*(
  value:  ULONGLONG,
  base:   ULONG,
  str:    ptr UNICODE_STRING
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "RtlInt64ToUnicodeString".}

proc RtlPrefixUnicodeString*(
  string1: ptr UNICODE_STRING,
  string2: ptr UNICODE_STRING,
  caseInSensitive: BOOL
): BOOL {.stdcall, dynlib: "ntdll", importc: "RtlPrefixUnicodeString".}

# =============================================================================
#  Раздел 17. RTL — пути файловой системы
# =============================================================================

proc RtlDosPathNameToNtPathName_U*(
  dosFileName:         LPCWSTR,
  ntFileName:          ptr UNICODE_STRING,
  filePart:            ptr LPCWSTR,
  relativeName:        pointer
): BOOL {.stdcall, dynlib: "ntdll", importc: "RtlDosPathNameToNtPathName_U".}

proc RtlDosPathNameToNtPathName_U_WithStatus*(
  dosFileName:         LPCWSTR,
  ntFileName:          ptr UNICODE_STRING,
  filePart:            ptr LPCWSTR,
  relativeName:        pointer
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "RtlDosPathNameToNtPathName_U_WithStatus".}

proc RtlNtPathNameToDosPathName*(
  flags:        ULONG,
  path:         ptr RTL_UNICODE_STRING_BUFFER,
  pathType:     ptr ULONG,
  unknown:      pointer
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "RtlNtPathNameToDosPathName".}

proc RtlGetCurrentDirectory_U*(
  bufferLength: ULONG,
  buffer:       LPWSTR
): ULONG {.stdcall, dynlib: "ntdll", importc: "RtlGetCurrentDirectory_U".}

proc RtlSetCurrentDirectory_U*(
  pathName: ptr UNICODE_STRING
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "RtlSetCurrentDirectory_U".}

proc RtlGetFullPathName_U*(
  fileName:      LPCWSTR,
  bufferLength:  ULONG,
  buffer:        LPWSTR,
  filePart:      ptr LPWSTR
): ULONG {.stdcall, dynlib: "ntdll", importc: "RtlGetFullPathName_U".}

proc RtlGetFullPathName_UEx*(
  fileName:         LPCWSTR,
  bufferLength:     ULONG,
  buffer:           LPWSTR,
  filePart:         ptr LPWSTR,
  bytesCopied:      ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "RtlGetFullPathName_UEx".}

# =============================================================================
#  Раздел 18. RTL — SID, SD, ACL
# =============================================================================

proc RtlInitializeSid*(
  sid:                  PSID,
  identifierAuthority:  ptr SID_IDENTIFIER_AUTHORITY,
  subAuthorityCount:    UCHAR
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "RtlInitializeSid".}

proc RtlAllocateAndInitializeSid*(
  identifierAuthority:    ptr SID_IDENTIFIER_AUTHORITY,
  subAuthorityCount:      BYTE,
  subAuthority0:          DWORD,
  subAuthority1:          DWORD,
  subAuthority2:          DWORD,
  subAuthority3:          DWORD,
  subAuthority4:          DWORD,
  subAuthority5:          DWORD,
  subAuthority6:          DWORD,
  subAuthority7:          DWORD,
  sid:                    ptr PSID
): BOOL {.stdcall, dynlib: "ntdll", importc: "RtlAllocateAndInitializeSid".}

proc RtlFreeSid*(
  sid: PSID
): pointer {.stdcall, dynlib: "ntdll", importc: "RtlFreeSid".}

proc RtlEqualSid*(
  sid1: PSID,
  sid2: PSID
): BOOL {.stdcall, dynlib: "ntdll", importc: "RtlEqualSid".}

proc RtlLengthSid*(
  sid: PSID
): ULONG {.stdcall, dynlib: "ntdll", importc: "RtlLengthSid".}

proc RtlCopySid*(
  destinationSidLength: ULONG,
  destinationSid:       PSID,
  sourceSid:            PSID
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "RtlCopySid".}

proc RtlValidSid*(
  sid: PSID
): BOOL {.stdcall, dynlib: "ntdll", importc: "RtlValidSid".}

proc RtlConvertSidToUnicodeString*(
  unicodeString: ptr UNICODE_STRING,
  sid:           PSID,
  allocateDestinationString: BOOL
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "RtlConvertSidToUnicodeString".}

proc RtlCreateSecurityDescriptor*(
  securityDescriptor: PSECURITY_DESCRIPTOR,
  revision:           ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "RtlCreateSecurityDescriptor".}

proc RtlValidSecurityDescriptor*(
  securityDescriptor: PSECURITY_DESCRIPTOR
): BOOL {.stdcall, dynlib: "ntdll", importc: "RtlValidSecurityDescriptor".}

proc RtlSetDaclSecurityDescriptor*(
  securityDescriptor: PSECURITY_DESCRIPTOR,
  daclPresent:        BOOL,
  dacl:               PACL,
  daclDefaulted:      BOOL
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "RtlSetDaclSecurityDescriptor".}

proc RtlGetDaclSecurityDescriptor*(
  securityDescriptor: PSECURITY_DESCRIPTOR,
  daclPresent:        ptr BOOL,
  dacl:               ptr PACL,
  daclDefaulted:      ptr BOOL
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "RtlGetDaclSecurityDescriptor".}

proc RtlSetSaclSecurityDescriptor*(
  securityDescriptor: PSECURITY_DESCRIPTOR,
  saclPresent:        BOOL,
  sacl:               PACL,
  saclDefaulted:      BOOL
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "RtlSetSaclSecurityDescriptor".}

proc RtlSetOwnerSecurityDescriptor*(
  securityDescriptor: PSECURITY_DESCRIPTOR,
  owner:              PSID,
  ownerDefaulted:     BOOL
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "RtlSetOwnerSecurityDescriptor".}

proc RtlGetOwnerSecurityDescriptor*(
  securityDescriptor: PSECURITY_DESCRIPTOR,
  owner:              ptr PSID,
  ownerDefaulted:     ptr BOOL
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "RtlGetOwnerSecurityDescriptor".}

proc RtlCreateAcl*(
  acl:           PACL,
  aclLength:     ULONG,
  aclRevision:   ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "RtlCreateAcl".}

proc RtlAddAccessAllowedAce*(
  acl:           PACL,
  aceRevision:   ULONG,
  accessMask:    ACCESS_MASK,
  sid:           PSID
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "RtlAddAccessAllowedAce".}

proc RtlAddAccessDeniedAce*(
  acl:         PACL,
  aceRevision: ULONG,
  accessMask:  ACCESS_MASK,
  sid:         PSID
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "RtlAddAccessDeniedAce".}

proc RtlAddAce*(
  acl:              PACL,
  aceRevision:      ULONG,
  startingAceIndex: ULONG,
  aceList:          pointer,
  aceListLength:    ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "RtlAddAce".}

proc RtlGetAce*(
  acl:      PACL,
  aceIndex: ULONG,
  ace:      ptr pointer
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "RtlGetAce".}

# =============================================================================
#  Раздел 19. RTL — исключения, SEH, RaiseException
# =============================================================================

proc RtlRaiseException*(
  exceptionRecord: ptr EXCEPTION_RECORD
): void {.stdcall, dynlib: "ntdll", importc: "RtlRaiseException".}

proc RtlRaiseStatus*(
  status: NTSTATUS
): void {.stdcall, dynlib: "ntdll", importc: "RtlRaiseStatus".}

proc RtlUnwind*(
  targetFrame:      pointer,
  targetIp:         pointer,
  exceptionRecord:  ptr EXCEPTION_RECORD,
  returnValue:      pointer
): void {.stdcall, dynlib: "ntdll", importc: "RtlUnwind".}

proc RtlUnwindEx*(
  targetFrame:      pointer,
  targetIp:         pointer,
  exceptionRecord:  ptr EXCEPTION_RECORD,
  returnValue:      pointer,
  contextRecord:    ptr CONTEXT,
  historyTable:     ptr UNWIND_HISTORY_TABLE
): void {.stdcall, dynlib: "ntdll", importc: "RtlUnwindEx".}

proc RtlAddVectoredExceptionHandler*(
  firstHandler:     ULONG,
  vectoredHandler:  pointer
): pointer {.stdcall, dynlib: "ntdll", importc: "RtlAddVectoredExceptionHandler".}

proc RtlRemoveVectoredExceptionHandler*(
  vectoredHandlerHandle: pointer
): ULONG {.stdcall, dynlib: "ntdll", importc: "RtlRemoveVectoredExceptionHandler".}

proc RtlAddVectoredContinueHandler*(
  firstHandler:    ULONG,
  vectoredHandler: pointer
): pointer {.stdcall, dynlib: "ntdll", importc: "RtlAddVectoredContinueHandler".}

proc RtlRemoveVectoredContinueHandler*(
  vectoredHandlerHandle: pointer
): ULONG {.stdcall, dynlib: "ntdll", importc: "RtlRemoveVectoredContinueHandler".}

proc RtlCaptureContext*(
  contextRecord: ptr CONTEXT
): void {.stdcall, dynlib: "ntdll", importc: "RtlCaptureContext".}

proc RtlRestoreContext*(
  contextRecord:   ptr CONTEXT,
  exceptionRecord: ptr EXCEPTION_RECORD
): void {.stdcall, dynlib: "ntdll", importc: "RtlRestoreContext".}

# =============================================================================
#  Раздел 20. RTL — прочие утилиты
# =============================================================================

proc RtlGetVersion*(
  versionInformation: ptr RTL_OSVERSIONINFOW
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "RtlGetVersion".}
  ## Возвращает реальную версию Windows без манифестного шунтирования.

proc RtlVerifyVersionInfo*(
  versionInformation: ptr RTL_OSVERSIONINFOEXW,
  typeMask:           ULONG,
  conditionMask:      ULONGLONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "RtlVerifyVersionInfo".}

proc RtlGetNtVersionNumbers*(
  majorVersion: ptr ULONG,
  minorVersion: ptr ULONG,
  buildNumber:  ptr ULONG
): void {.stdcall, dynlib: "ntdll", importc: "RtlGetNtVersionNumbers".}

proc RtlGetCurrentPeb*(): ptr PEB {.stdcall, dynlib: "ntdll", importc: "RtlGetCurrentPeb".}

proc RtlAcquirePebLock*(): void {.stdcall, dynlib: "ntdll", importc: "RtlAcquirePebLock".}

proc RtlReleasePebLock*(): void {.stdcall, dynlib: "ntdll", importc: "RtlReleasePebLock".}

proc RtlCrc32*(
  buffer:     pointer,
  size:       SIZE_T,
  initialCrc: ULONG
): ULONG {.stdcall, dynlib: "ntdll", importc: "RtlCrc32".}

proc RtlCrc64*(
  buffer:     pointer,
  size:       SIZE_T,
  initialCrc: ULONGLONG
): ULONGLONG {.stdcall, dynlib: "ntdll", importc: "RtlCrc64".}

proc RtlComputeCrc32*(
  partialCrc: ULONG,
  buffer:     pointer,
  length:     ULONG
): ULONG {.stdcall, dynlib: "ntdll", importc: "RtlComputeCrc32".}

proc RtlGenRandom*(
  randomBuffer:       pointer,
  randomBufferLength: ULONG
): BOOL {.stdcall, dynlib: "advapi32", importc: "SystemFunction036".}
  ## Криптографически стойкий генератор случайных чисел.

proc RtlRandomEx*(
  seed: ptr ULONG
): ULONG {.stdcall, dynlib: "ntdll", importc: "RtlRandomEx".}

proc RtlGUIDFromString*(
  guidString: ptr UNICODE_STRING,
  guid:       ptr GUID
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "RtlGUIDFromString".}

proc RtlStringFromGUID*(
  guid:   ptr GUID,
  str:    ptr UNICODE_STRING
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "RtlStringFromGUID".}

proc RtlTimeToTimeFields*(
  time:       ptr LARGE_INTEGER,
  timeFields: ptr TIME_FIELDS
): void {.stdcall, dynlib: "ntdll", importc: "RtlTimeToTimeFields".}

proc RtlTimeFieldsToTime*(
  timeFields: ptr TIME_FIELDS,
  time:       ptr LARGE_INTEGER
): BOOL {.stdcall, dynlib: "ntdll", importc: "RtlTimeFieldsToTime".}

proc RtlLocalTimeToSystemTime*(
  localTime:  ptr LARGE_INTEGER,
  systemTime: ptr LARGE_INTEGER
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "RtlLocalTimeToSystemTime".}

proc RtlSystemTimeToLocalTime*(
  systemTime: ptr LARGE_INTEGER,
  localTime:  ptr LARGE_INTEGER
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "RtlSystemTimeToLocalTime".}

proc RtlNtStatusToDosError*(
  status: NTSTATUS
): ULONG {.stdcall, dynlib: "ntdll", importc: "RtlNtStatusToDosError".}

proc RtlNtStatusToDosErrorNoTeb*(
  status: NTSTATUS
): ULONG {.stdcall, dynlib: "ntdll", importc: "RtlNtStatusToDosErrorNoTeb".}

proc RtlSetLastWin32Error*(
  win32Error: ULONG
): void {.stdcall, dynlib: "ntdll", importc: "RtlSetLastWin32Error".}

proc RtlGetLastWin32Error*(): ULONG {.stdcall, dynlib: "ntdll", importc: "RtlGetLastWin32Error".}

proc RtlSetLastWin32ErrorAndNtStatusFromNtStatus*(
  status: NTSTATUS
): void {.stdcall, dynlib: "ntdll", importc: "RtlSetLastWin32ErrorAndNtStatusFromNtStatus".}

proc RtlAssert*(
  voidFailedAssertion: pointer,
  voidFileName:        pointer,
  lineNumber:          ULONG,
  mutableMessage:      PSTR
): void {.stdcall, dynlib: "ntdll", importc: "RtlAssert".}

proc RtlCheckBit*(
  bitMapHeader: ptr RTL_BITMAP,
  bitPosition:  ULONG
): ULONG {.stdcall, dynlib: "ntdll", importc: "RtlCheckBit".}

proc RtlInitializeBitMap*(
  bitMapHeader:  ptr RTL_BITMAP,
  bitMapBuffer:  ptr ULONG,
  sizeOfBitMap:  ULONG
): void {.stdcall, dynlib: "ntdll", importc: "RtlInitializeBitMap".}

proc RtlClearBit*(
  bitMapHeader: ptr RTL_BITMAP,
  bitNumber:    ULONG
): void {.stdcall, dynlib: "ntdll", importc: "RtlClearBit".}

proc RtlSetBit*(
  bitMapHeader: ptr RTL_BITMAP,
  bitNumber:    ULONG
): void {.stdcall, dynlib: "ntdll", importc: "RtlSetBit".}

proc RtlSetAllBits*(
  bitMapHeader: ptr RTL_BITMAP
): void {.stdcall, dynlib: "ntdll", importc: "RtlSetAllBits".}

proc RtlClearAllBits*(
  bitMapHeader: ptr RTL_BITMAP
): void {.stdcall, dynlib: "ntdll", importc: "RtlClearAllBits".}

proc RtlFindSetBits*(
  bitMapHeader:    ptr RTL_BITMAP,
  numberToFind:    ULONG,
  hintIndex:       ULONG
): ULONG {.stdcall, dynlib: "ntdll", importc: "RtlFindSetBits".}

proc RtlFindClearBits*(
  bitMapHeader:    ptr RTL_BITMAP,
  numberToFind:    ULONG,
  hintIndex:       ULONG
): ULONG {.stdcall, dynlib: "ntdll", importc: "RtlFindClearBits".}

proc RtlNumberOfSetBits*(
  bitMapHeader: ptr RTL_BITMAP
): ULONG {.stdcall, dynlib: "ntdll", importc: "RtlNumberOfSetBits".}

proc RtlNumberOfClearBits*(
  bitMapHeader: ptr RTL_BITMAP
): ULONG {.stdcall, dynlib: "ntdll", importc: "RtlNumberOfClearBits".}

proc RtlCopyMemory*(
  destination: pointer,
  source:      pointer,
  length:      SIZE_T
): void {.stdcall, dynlib: "ntdll", importc: "RtlCopyMemory".}

proc RtlMoveMemory*(
  destination: pointer,
  source:      pointer,
  length:      SIZE_T
): void {.stdcall, dynlib: "ntdll", importc: "RtlMoveMemory".}

proc RtlFillMemory*(
  destination: pointer,
  length:      SIZE_T,
  fill:        UCHAR
): void {.stdcall, dynlib: "ntdll", importc: "RtlFillMemory".}

proc RtlZeroMemory*(
  destination: pointer,
  length:      SIZE_T
): void {.stdcall, dynlib: "ntdll", importc: "RtlZeroMemory".}

proc RtlCompareMemory*(
  source1: pointer,
  source2: pointer,
  length:  SIZE_T
): SIZE_T {.stdcall, dynlib: "ntdll", importc: "RtlCompareMemory".}

proc RtlSecureZeroMemory*(
  ptr:    pointer,
  cnt:    SIZE_T
): pointer {.stdcall, dynlib: "ntdll", importc: "RtlSecureZeroMemory".}

# =============================================================================
#  Раздел 21. LDR — загрузчик образов
# =============================================================================

proc LdrLoadDll*(
  dllPath:         LPCWSTR,
  dllCharacteristics: ptr ULONG,
  dllName:         ptr UNICODE_STRING,
  dllHandle:       ptr HANDLE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "LdrLoadDll".}

proc LdrUnloadDll*(
  dllHandle: HANDLE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "LdrUnloadDll".}

proc LdrGetDllHandle*(
  dllPath:            LPCWSTR,
  dllCharacteristics: ptr ULONG,
  dllName:            ptr UNICODE_STRING,
  dllHandle:          ptr HANDLE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "LdrGetDllHandle".}

proc LdrGetDllHandleEx*(
  flags:              ULONG,
  dllPath:            LPCWSTR,
  dllCharacteristics: ptr ULONG,
  dllName:            ptr UNICODE_STRING,
  dllHandle:          ptr HANDLE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "LdrGetDllHandleEx".}

proc LdrGetDllFullName*(
  dllHandle:  HANDLE,
  fullDllName: ptr UNICODE_STRING
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "LdrGetDllFullName".}

proc LdrGetProcedureAddress*(
  dllHandle:        HANDLE,
  procedureName:    ptr ANSI_STRING,
  procedureNumber:  ULONG,
  procedureAddress: ptr pointer
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "LdrGetProcedureAddress".}

proc LdrGetProcedureAddressForCaller*(
  dllHandle:         HANDLE,
  procedureName:     ptr ANSI_STRING,
  procedureNumber:   ULONG,
  procedureAddress:  ptr pointer,
  flags:             ULONG,
  callback:          pointer
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "LdrGetProcedureAddressForCaller".}

proc LdrFindEntryForAddress*(
  dllHandle:         pointer,
  entry:             ptr ptr LDR_DATA_TABLE_ENTRY
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "LdrFindEntryForAddress".}

proc LdrDisableThreadCalloutsForDll*(
  dllHandle: HANDLE
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "LdrDisableThreadCalloutsForDll".}

proc LdrQueryImageFileExecutionOptions*(
  subKey:       ptr UNICODE_STRING,
  valueName:    LPCWSTR,
  valueSize:    ULONG,
  buffer:       pointer,
  bufferSize:   ULONG,
  returnedLength: ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "LdrQueryImageFileExecutionOptions".}

proc LdrRegisterDllNotification*(
  flags:           ULONG,
  notificationFunction: pointer,
  context:         pointer,
  cookie:          ptr pointer
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "LdrRegisterDllNotification".}

proc LdrUnregisterDllNotification*(
  cookie: pointer
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "LdrUnregisterDllNotification".}

# =============================================================================
#  Раздел 22. NtDll — вспомогательные экспорты
# =============================================================================

proc NtCurrentTeb*(): ptr TEB {.stdcall, dynlib: "ntdll", importc: "NtCurrentTeb".}
  ## Возвращает указатель на Thread Environment Block текущего потока.

proc DbgPrint*(
  format: LPCSTR
): ULONG {.varargs, stdcall, dynlib: "ntdll", importc: "DbgPrint".}
  ## Отладочный вывод в DbgView / KD (только отладочные сборки).

proc DbgPrintEx*(
  componentId: ULONG,
  level:       ULONG,
  format:      LPCSTR
): ULONG {.varargs, stdcall, dynlib: "ntdll", importc: "DbgPrintEx".}

proc DbgBreakPoint*(): void {.stdcall, dynlib: "ntdll", importc: "DbgBreakPoint".}

proc NtSetInformationVirtualMemory*(
  processHandle:            HANDLE,
  virtualMemoryInformation: VIRTUAL_MEMORY_INFORMATION_CLASS,
  numberOfEntries:          ULONG_PTR,
  virtualAddresses:         ptr MEMORY_RANGE_ENTRY,
  buffer:                   pointer,
  bufferSize:               ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtSetInformationVirtualMemory".}
  ## Windows 10+: управление атрибутами страниц памяти (prefetch, working set, ...).

proc NtCreateWorkerFactory*(
  workerFactoryHandle:      ptr HANDLE,
  desiredAccess:            ACCESS_MASK,
  objectAttributes:         ptr OBJECT_ATTRIBUTES,
  completionPortHandle:     HANDLE,
  workerProcessHandle:      HANDLE,
  startRoutine:             pointer,
  startParameter:           pointer,
  maxThreadCount:           ULONG,
  stackReserve:             SIZE_T,
  stackCommit:              SIZE_T
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtCreateWorkerFactory".}
  ## ThreadPool worker factory (Windows Vista+).

proc NtQueryWnfStateData*(
  stateName:        ptr WNF_STATE_NAME,
  typeId:           ptr WNF_TYPE_ID,
  explicitScope:    pointer,
  changeStamp:      ptr WNF_CHANGE_STAMP,
  buffer:           pointer,
  bufferSize:       ptr ULONG
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtQueryWnfStateData".}
  ## Windows Notification Facility (Windows 8+).

proc NtUpdateWnfStateData*(
  stateName:        ptr WNF_STATE_NAME,
  buffer:           pointer,
  length:           ULONG,
  typeId:           ptr WNF_TYPE_ID,
  explicitScope:    pointer,
  matchingChangeStamp: WNF_CHANGE_STAMP,
  checkStamp:       BOOL
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtUpdateWnfStateData".}

proc NtCreateWnfStateName*(
  stateName:         ptr WNF_STATE_NAME,
  nameLifetime:      WNF_STATE_NAME_LIFETIME,
  dataScope:         WNF_DATA_SCOPE,
  persistData:       BOOL,
  typeId:            ptr WNF_TYPE_ID,
  maximumStateSize:  ULONG,
  securityDescriptor: PSECURITY_DESCRIPTOR
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtCreateWnfStateName".}

proc NtDeleteWnfStateName*(
  stateName: ptr WNF_STATE_NAME
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtDeleteWnfStateName".}

proc NtSubscribeWnfStateChange*(
  stateName:     ptr WNF_STATE_NAME,
  changeStamp:   WNF_CHANGE_STAMP,
  eventMask:     ULONG,
  subscriptionId: ptr ULONG64
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtSubscribeWnfStateChange".}

proc NtUnsubscribeWnfStateChange*(
  stateName: ptr WNF_STATE_NAME
): NTSTATUS {.stdcall, dynlib: "ntdll", importc: "NtUnsubscribeWnfStateChange".}

# =============================================================================
#  Раздел 23. Zw-алиасы (режим ядра; в user-mode идентичны Nt-вариантам)
# =============================================================================
#
#  ZwXxx — псевдонимы для NtXxx при вызове из пользовательского режима.
#  В ядре они устанавливают PreviousMode = KernelMode.
#  Для удобства объявлены как алиасы через шаблоны.

template ZwClose*(h: HANDLE): NTSTATUS = NtClose(h)
template ZwCreateFile*(a,b,c,d,e,f,g,h,i,j,k): NTSTATUS =
  NtCreateFile(a,b,c,d,e,f,g,h,i,j,k)
template ZwOpenFile*(a,b,c,d,e,f): NTSTATUS = NtOpenFile(a,b,c,d,e,f)
template ZwReadFile*(a,b,c,d,e,f,g,h,i): NTSTATUS = NtReadFile(a,b,c,d,e,f,g,h,i)
template ZwWriteFile*(a,b,c,d,e,f,g,h,i): NTSTATUS = NtWriteFile(a,b,c,d,e,f,g,h,i)
template ZwQueryInformationFile*(a,b,c,d,e): NTSTATUS =
  NtQueryInformationFile(a,b,c,d,e)
template ZwSetInformationFile*(a,b,c,d,e): NTSTATUS =
  NtSetInformationFile(a,b,c,d,e)
template ZwAllocateVirtualMemory*(a,b,c,d,e,f): NTSTATUS =
  NtAllocateVirtualMemory(a,b,c,d,e,f)
template ZwFreeVirtualMemory*(a,b,c,d): NTSTATUS =
  NtFreeVirtualMemory(a,b,c,d)
template ZwProtectVirtualMemory*(a,b,c,d,e): NTSTATUS =
  NtProtectVirtualMemory(a,b,c,d,e)
template ZwQueryVirtualMemory*(a,b,c,d,e,f): NTSTATUS =
  NtQueryVirtualMemory(a,b,c,d,e,f)
template ZwQuerySystemInformation*(a,b,c,d): NTSTATUS =
  NtQuerySystemInformation(a,b,c,d)
template ZwOpenProcess*(a,b,c,d): NTSTATUS = NtOpenProcess(a,b,c,d)
template ZwOpenThread*(a,b,c,d): NTSTATUS = NtOpenThread(a,b,c,d)
template ZwTerminateProcess*(a,b): NTSTATUS = NtTerminateProcess(a,b)
template ZwWaitForSingleObject*(a,b,c): NTSTATUS = NtWaitForSingleObject(a,b,c)
template ZwWaitForMultipleObjects*(a,b,c,d,e): NTSTATUS =
  NtWaitForMultipleObjects(a,b,c,d,e)
template ZwCreateKey*(a,b,c,d,e,f,g): NTSTATUS = NtCreateKey(a,b,c,d,e,f,g)
template ZwOpenKey*(a,b,c): NTSTATUS = NtOpenKey(a,b,c)
template ZwDeleteKey*(a): NTSTATUS = NtDeleteKey(a)
template ZwQueryValueKey*(a,b,c,d,e,f): NTSTATUS = NtQueryValueKey(a,b,c,d,e,f)
template ZwSetValueKey*(a,b,c,d,e,f): NTSTATUS = NtSetValueKey(a,b,c,d,e,f)
template ZwCreateSection*(a,b,c,d,e,f,g): NTSTATUS = NtCreateSection(a,b,c,d,e,f,g)
template ZwMapViewOfSection*(a,b,c,d,e,f,g,h,i,j): NTSTATUS =
  NtMapViewOfSection(a,b,c,d,e,f,g,h,i,j)
template ZwUnmapViewOfSection*(a,b): NTSTATUS = NtUnmapViewOfSection(a,b)
template ZwDelayExecution*(a,b): NTSTATUS = NtDelayExecution(a,b)
template ZwQueryInformationProcess*(a,b,c,d,e): NTSTATUS =
  NtQueryInformationProcess(a,b,c,d,e)
template ZwQueryInformationThread*(a,b,c,d,e): NTSTATUS =
  NtQueryInformationThread(a,b,c,d,e)
template ZwDuplicateObject*(a,b,c,d,e,f,g): NTSTATUS =
  NtDuplicateObject(a,b,c,d,e,f,g)
template ZwOpenProcessToken*(a,b,c): NTSTATUS = NtOpenProcessToken(a,b,c)
template ZwOpenThreadToken*(a,b,c,d): NTSTATUS = NtOpenThreadToken(a,b,c,d)
template ZwAdjustPrivilegesToken*(a,b,c,d,e,f): NTSTATUS =
  NtAdjustPrivilegesToken(a,b,c,d,e,f)
template ZwCreateEvent*(a,b,c,d,e): NTSTATUS = NtCreateEvent(a,b,c,d,e)
template ZwSetEvent*(a,b): NTSTATUS = NtSetEvent(a,b)
template ZwResetEvent*(a,b): NTSTATUS = NtResetEvent(a,b)
template ZwCreateMutant*(a,b,c,d): NTSTATUS = NtCreateMutant(a,b,c,d)
template ZwReleaseMutant*(a,b): NTSTATUS = NtReleaseMutant(a,b)
template ZwCreateSemaphore*(a,b,c,d,e): NTSTATUS = NtCreateSemaphore(a,b,c,d,e)
template ZwReleaseSemaphore*(a,b,c): NTSTATUS = NtReleaseSemaphore(a,b,c)
template ZwCreateTimer*(a,b,c,d): NTSTATUS = NtCreateTimer(a,b,c,d)
template ZwSetTimer*(a,b,c,d,e,f,g): NTSTATUS = NtSetTimer(a,b,c,d,e,f,g)
template ZwCancelTimer*(a,b): NTSTATUS = NtCancelTimer(a,b)
template ZwFlushKey*(a): NTSTATUS = NtFlushKey(a)
template ZwQueryKey*(a,b,c,d,e): NTSTATUS = NtQueryKey(a,b,c,d,e)
template ZwPowerInformation*(a,b,c,d,e): NTSTATUS = NtPowerInformation(a,b,c,d,e)
template ZwShutdownSystem*(a): NTSTATUS = NtShutdownSystem(a)
