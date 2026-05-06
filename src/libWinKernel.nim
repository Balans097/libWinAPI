## libWinKernel.nim
## Полная обёртка kernel32.dll / ntdll.dll для Windows 10 / Windows 11
## Часть проекта WinAPI wrapper на Nim

import winTypes

{.pragma: kernel, stdcall, dynlib: "kernel32", importc.}
{.pragma: ntapi,  stdcall, dynlib: "ntdll",    importc.}
{.pragma: shlwapi, stdcall, dynlib: "shlwapi",  importc.}


# ============================================================
# Управление процессами
# ============================================================

proc GetCurrentProcess*(): HANDLE
  {.kernel, importc: "GetCurrentProcess".}

proc GetCurrentProcessId*(): DWORD
  {.kernel, importc: "GetCurrentProcessId".}

proc GetCurrentThread*(): HANDLE
  {.kernel, importc: "GetCurrentThread".}

proc GetCurrentThreadId*(): DWORD
  {.kernel, importc: "GetCurrentThreadId".}

proc OpenProcess*(dwDesiredAccess: DWORD, bInheritHandle: BOOL,
  dwProcessId: DWORD): HPROCESS
  {.kernel, importc: "OpenProcess".}

proc TerminateProcess*(hProcess: HANDLE, uExitCode: UINT): BOOL
  {.kernel, importc: "TerminateProcess".}

proc ExitProcess*(uExitCode: UINT)
  {.kernel, importc: "ExitProcess".}

proc GetExitCodeProcess*(hProcess: HANDLE,
  lpExitCode: ptr DWORD): BOOL
  {.kernel, importc: "GetExitCodeProcess".}

proc CreateProcessW*(lpApplicationName: LPCWSTR,
  lpCommandLine: LPWSTR, lpProcessAttributes: ptr SECURITY_ATTRIBUTES,
  lpThreadAttributes: ptr SECURITY_ATTRIBUTES,
  bInheritHandles: BOOL, dwCreationFlags: DWORD,
  lpEnvironment: LPVOID, lpCurrentDirectory: LPCWSTR,
  lpStartupInfo: ptr STARTUPINFOW,
  lpProcessInformation: ptr PROCESS_INFORMATION): BOOL
  {.kernel, importc: "CreateProcessW".}

proc CreateProcessAsUserW*(hToken: HANDLE,
  lpApplicationName: LPCWSTR, lpCommandLine: LPWSTR,
  lpProcessAttributes, lpThreadAttributes: ptr SECURITY_ATTRIBUTES,
  bInheritHandles: BOOL, dwCreationFlags: DWORD,
  lpEnvironment: LPVOID, lpCurrentDirectory: LPCWSTR,
  lpStartupInfo: ptr STARTUPINFOW,
  lpProcessInformation: ptr PROCESS_INFORMATION): BOOL
  {.kernel, importc: "CreateProcessAsUserW".}

proc GetProcessId*(Process: HANDLE): DWORD
  {.kernel, importc: "GetProcessId".}

proc GetProcessTimes*(hProcess: HANDLE,
  lpCreationTime, lpExitTime, lpKernelTime,
  lpUserTime: ptr FILETIME): BOOL
  {.kernel, importc: "GetProcessTimes".}

proc GetProcessHandleCount*(hProcess: HANDLE,
  pdwHandleCount: ptr DWORD): BOOL
  {.kernel, importc: "GetProcessHandleCount".}

proc SetPriorityClass*(hProcess: HANDLE,
  dwPriorityClass: DWORD): BOOL
  {.kernel, importc: "SetPriorityClass".}

proc GetPriorityClass*(hProcess: HANDLE): DWORD
  {.kernel, importc: "GetPriorityClass".}

proc IsWow64Process*(hProcess: HANDLE,
  Wow64Process: ptr BOOL): BOOL
  {.kernel, importc: "IsWow64Process".}

proc IsWow64Process2*(hProcess: HANDLE,
  pProcessMachine: ptr WORD,
  pNativeMachine: ptr WORD): BOOL
  {.kernel, importc: "IsWow64Process2".}

proc GetProcessWorkingSetSize*(hProcess: HANDLE,
  lpMinimumWorkingSetSize, lpMaximumWorkingSetSize: ptr SIZE_T): BOOL
  {.kernel, importc: "GetProcessWorkingSetSize".}

proc SetProcessWorkingSetSize*(hProcess: HANDLE,
  dwMinimumWorkingSetSize, dwMaximumWorkingSetSize: SIZE_T): BOOL
  {.kernel, importc: "SetProcessWorkingSetSize".}

proc GetProcessAffinityMask*(hProcess: HANDLE,
  lpProcessAffinityMask,
  lpSystemAffinityMask: ptr DWORD_PTR): BOOL
  {.kernel, importc: "GetProcessAffinityMask".}

proc SetProcessAffinityMask*(hProcess: HANDLE,
  dwProcessAffinityMask: DWORD_PTR): BOOL
  {.kernel, importc: "SetProcessAffinityMask".}

proc QueryFullProcessImageNameW*(hProcess: HANDLE, dwFlags: DWORD,
  lpExeName: LPWSTR, lpdwSize: ptr DWORD): BOOL
  {.kernel, importc: "QueryFullProcessImageNameW".}

proc GetCommandLineW*(): LPWSTR
  {.kernel, importc: "GetCommandLineW".}

proc GetEnvironmentVariableW*(lpName: LPCWSTR, lpBuffer: LPWSTR,
  nSize: DWORD): DWORD
  {.kernel, importc: "GetEnvironmentVariableW".}

proc SetEnvironmentVariableW*(lpName, lpValue: LPCWSTR): BOOL
  {.kernel, importc: "SetEnvironmentVariableW".}

proc GetEnvironmentStringsW*(): LPWSTR
  {.kernel, importc: "GetEnvironmentStringsW".}

proc FreeEnvironmentStringsW*(penv: LPWSTR): BOOL
  {.kernel, importc: "FreeEnvironmentStringsW".}

proc ExpandEnvironmentStringsW*(lpSrc: LPCWSTR, lpDst: LPWSTR,
  nSize: DWORD): DWORD
  {.kernel, importc: "ExpandEnvironmentStringsW".}

proc GetStartupInfoW*(lpStartupInfo: ptr STARTUPINFOW)
  {.kernel, importc: "GetStartupInfoW".}

proc SetProcessDEPPolicy*(dwFlags: DWORD): BOOL
  {.kernel, importc: "SetProcessDEPPolicy".}

proc GetProcessDEPPolicy*(hProcess: HANDLE,
  lpFlags: ptr DWORD, lpPermanent: ptr BOOL): BOOL
  {.kernel, importc: "GetProcessDEPPolicy".}

proc SetProcessMitigationPolicy*(MitigationPolicy: DWORD,
  lpBuffer: LPVOID, dwLength: SIZE_T): BOOL
  {.kernel, importc: "SetProcessMitigationPolicy".}

proc GetProcessMitigationPolicy*(hProcess: HANDLE,
  MitigationPolicy: DWORD, lpBuffer: LPVOID,
  dwLength: SIZE_T): BOOL
  {.kernel, importc: "GetProcessMitigationPolicy".}

proc OpenProcessToken*(ProcessHandle: HANDLE,
  DesiredAccess: DWORD, TokenHandle: ptr HANDLE): BOOL
  {.kernel, importc: "OpenProcessToken".}

proc OpenThreadToken*(ThreadHandle: HANDLE, DesiredAccess: DWORD,
  OpenAsSelf: BOOL, TokenHandle: ptr HANDLE): BOOL
  {.kernel, importc: "OpenThreadToken".}


# ============================================================
# Потоки
# ============================================================

proc CreateThread*(lpThreadAttributes: ptr SECURITY_ATTRIBUTES,
  dwStackSize: SIZE_T, lpStartAddress: THREADPROC,
  lpParameter: LPVOID, dwCreationFlags: DWORD,
  lpThreadId: ptr DWORD): HTHREAD
  {.kernel, importc: "CreateThread".}

proc CreateRemoteThread*(hProcess: HANDLE,
  lpThreadAttributes: ptr SECURITY_ATTRIBUTES,
  dwStackSize: SIZE_T, lpStartAddress: pointer,
  lpParameter: LPVOID, dwCreationFlags: DWORD,
  lpThreadId: ptr DWORD): HTHREAD
  {.kernel, importc: "CreateRemoteThread".}

proc CreateRemoteThreadEx*(hProcess: HANDLE,
  lpThreadAttributes: ptr SECURITY_ATTRIBUTES,
  dwStackSize: SIZE_T, lpStartAddress: pointer,
  lpParameter: LPVOID, dwCreationFlags: DWORD,
  lpAttributeList: LPVOID, lpThreadId: ptr DWORD): HTHREAD
  {.kernel, importc: "CreateRemoteThreadEx".}

proc OpenThread*(dwDesiredAccess: DWORD, bInheritHandle: BOOL,
  dwThreadId: DWORD): HTHREAD
  {.kernel, importc: "OpenThread".}

proc TerminateThread*(hThread: HANDLE, dwExitCode: DWORD): BOOL
  {.kernel, importc: "TerminateThread".}

proc ExitThread*(dwExitCode: DWORD)
  {.kernel, importc: "ExitThread".}

proc GetExitCodeThread*(hThread: HANDLE,
  lpExitCode: ptr DWORD): BOOL
  {.kernel, importc: "GetExitCodeThread".}

proc SuspendThread*(hThread: HANDLE): DWORD
  {.kernel, importc: "SuspendThread".}

proc ResumeThread*(hThread: HANDLE): DWORD
  {.kernel, importc: "ResumeThread".}

proc GetThreadPriority*(hThread: HANDLE): INT
  {.kernel, importc: "GetThreadPriority".}

proc SetThreadPriority*(hThread: HANDLE, nPriority: INT): BOOL
  {.kernel, importc: "SetThreadPriority".}

proc GetThreadPriorityBoost*(hThread: HANDLE,
  pDisablePriorityBoost: ptr BOOL): BOOL
  {.kernel, importc: "GetThreadPriorityBoost".}

proc SetThreadPriorityBoost*(hThread: HANDLE,
  DisablePriorityBoost: BOOL): BOOL
  {.kernel, importc: "SetThreadPriorityBoost".}

proc GetThreadTimes*(hThread: HANDLE,
  lpCreationTime, lpExitTime, lpKernelTime,
  lpUserTime: ptr FILETIME): BOOL
  {.kernel, importc: "GetThreadTimes".}

proc SetThreadAffinityMask*(hThread: HANDLE,
  dwThreadAffinityMask: DWORD_PTR): DWORD_PTR
  {.kernel, importc: "SetThreadAffinityMask".}

proc GetThreadId*(Thread: HANDLE): DWORD
  {.kernel, importc: "GetThreadId".}

proc SetThreadDescription*(hThread: HANDLE,
  lpThreadDescription: LPCWSTR): HRESULT
  {.kernel, importc: "SetThreadDescription".}

proc GetThreadDescription*(hThread: HANDLE,
  ppszThreadDescription: ptr LPWSTR): HRESULT
  {.kernel, importc: "GetThreadDescription".}

proc GetThreadContext*(hThread: HANDLE, lpContext: ptr CONTEXT): BOOL
  {.kernel, importc: "GetThreadContext".}

proc SetThreadContext*(hThread: HANDLE, lpContext: ptr CONTEXT): BOOL
  {.kernel, importc: "SetThreadContext".}

proc TlsAlloc*(): DWORD
  {.kernel, importc: "TlsAlloc".}

proc TlsFree*(dwTlsIndex: DWORD): BOOL
  {.kernel, importc: "TlsFree".}

proc TlsGetValue*(dwTlsIndex: DWORD): LPVOID
  {.kernel, importc: "TlsGetValue".}

proc TlsSetValue*(dwTlsIndex: DWORD, lpTlsValue: LPVOID): BOOL
  {.kernel, importc: "TlsSetValue".}

proc QueueUserAPC*(pfnAPC: PAPCFUNC, hThread: HANDLE,
  dwData: ULONG_PTR): DWORD
  {.kernel, importc: "QueueUserAPC".}

proc SleepEx*(dwMilliseconds: DWORD, bAlertable: BOOL): DWORD
  {.kernel, importc: "SleepEx".}

proc SwitchToThread*(): BOOL
  {.kernel, importc: "SwitchToThread".}


# ============================================================
# Синхронизация
# ============================================================

proc Sleep*(dwMilliseconds: DWORD)
  {.kernel, importc: "Sleep".}

proc WaitForSingleObject*(hHandle: HANDLE,
  dwMilliseconds: DWORD): DWORD
  {.kernel, importc: "WaitForSingleObject".}

proc WaitForSingleObjectEx*(hHandle: HANDLE,
  dwMilliseconds: DWORD, bAlertable: BOOL): DWORD
  {.kernel, importc: "WaitForSingleObjectEx".}

proc WaitForMultipleObjects*(nCount: DWORD, lpHandles: ptr HANDLE,
  bWaitAll: BOOL, dwMilliseconds: DWORD): DWORD
  {.kernel, importc: "WaitForMultipleObjects".}

proc WaitForMultipleObjectsEx*(nCount: DWORD,
  lpHandles: ptr HANDLE, bWaitAll: BOOL,
  dwMilliseconds: DWORD, bAlertable: BOOL): DWORD
  {.kernel, importc: "WaitForMultipleObjectsEx".}

proc SignalObjectAndWait*(hObjectToSignal, hObjectToWaitOn: HANDLE,
  dwMilliseconds: DWORD, bAlertable: BOOL): DWORD
  {.kernel, importc: "SignalObjectAndWait".}

# Критические секции
proc InitializeCriticalSection*(lpCriticalSection: ptr CRITICAL_SECTION)
  {.kernel, importc: "InitializeCriticalSection".}

proc InitializeCriticalSectionAndSpinCount*(
  lpCriticalSection: ptr CRITICAL_SECTION, dwSpinCount: DWORD): BOOL
  {.kernel, importc: "InitializeCriticalSectionAndSpinCount".}

proc InitializeCriticalSectionEx*(lpCriticalSection: ptr CRITICAL_SECTION,
  dwSpinCount: DWORD, Flags: DWORD): BOOL
  {.kernel, importc: "InitializeCriticalSectionEx".}

proc DeleteCriticalSection*(lpCriticalSection: ptr CRITICAL_SECTION)
  {.kernel, importc: "DeleteCriticalSection".}

proc EnterCriticalSection*(lpCriticalSection: ptr CRITICAL_SECTION)
  {.kernel, importc: "EnterCriticalSection".}

proc TryEnterCriticalSection*(lpCriticalSection: ptr CRITICAL_SECTION): BOOL
  {.kernel, importc: "TryEnterCriticalSection".}

proc LeaveCriticalSection*(lpCriticalSection: ptr CRITICAL_SECTION)
  {.kernel, importc: "LeaveCriticalSection".}

proc SetCriticalSectionSpinCount*(lpCriticalSection: ptr CRITICAL_SECTION,
  dwSpinCount: DWORD): DWORD
  {.kernel, importc: "SetCriticalSectionSpinCount".}

# Мьютекс
proc CreateMutexW*(lpMutexAttributes: ptr SECURITY_ATTRIBUTES,
  bInitialOwner: BOOL, lpName: LPCWSTR): HMUTEX
  {.kernel, importc: "CreateMutexW".}

proc CreateMutexExW*(lpMutexAttributes: ptr SECURITY_ATTRIBUTES,
  lpName: LPCWSTR, dwFlags: DWORD,
  dwDesiredAccess: DWORD): HMUTEX
  {.kernel, importc: "CreateMutexExW".}

proc OpenMutexW*(dwDesiredAccess: DWORD, bInheritHandle: BOOL,
  lpName: LPCWSTR): HMUTEX
  {.kernel, importc: "OpenMutexW".}

proc ReleaseMutex*(hMutex: HANDLE): BOOL
  {.kernel, importc: "ReleaseMutex".}

# Событие
proc CreateEventW*(lpEventAttributes: ptr SECURITY_ATTRIBUTES,
  bManualReset: BOOL, bInitialState: BOOL,
  lpName: LPCWSTR): HEVENT
  {.kernel, importc: "CreateEventW".}

proc CreateEventExW*(lpEventAttributes: ptr SECURITY_ATTRIBUTES,
  lpName: LPCWSTR, dwFlags: DWORD,
  dwDesiredAccess: DWORD): HEVENT
  {.kernel, importc: "CreateEventExW".}

proc OpenEventW*(dwDesiredAccess: DWORD, bInheritHandle: BOOL,
  lpName: LPCWSTR): HEVENT
  {.kernel, importc: "OpenEventW".}

proc SetEvent*(hEvent: HANDLE): BOOL
  {.kernel, importc: "SetEvent".}

proc ResetEvent*(hEvent: HANDLE): BOOL
  {.kernel, importc: "ResetEvent".}

proc PulseEvent*(hEvent: HANDLE): BOOL
  {.kernel, importc: "PulseEvent".}

# Семафор
proc CreateSemaphoreW*(lpSemaphoreAttributes: ptr SECURITY_ATTRIBUTES,
  lInitialCount, lMaximumCount: LONG, lpName: LPCWSTR): HSEMAPHORE
  {.kernel, importc: "CreateSemaphoreW".}

proc CreateSemaphoreExW*(lpSemaphoreAttributes: ptr SECURITY_ATTRIBUTES,
  lInitialCount, lMaximumCount: LONG, lpName: LPCWSTR,
  dwFlags: DWORD, dwDesiredAccess: DWORD): HSEMAPHORE
  {.kernel, importc: "CreateSemaphoreExW".}

proc OpenSemaphoreW*(dwDesiredAccess: DWORD, bInheritHandle: BOOL,
  lpName: LPCWSTR): HSEMAPHORE
  {.kernel, importc: "OpenSemaphoreW".}

proc ReleaseSemaphore*(hSemaphore: HANDLE, lReleaseCount: LONG,
  lpPreviousCount: ptr LONG): BOOL
  {.kernel, importc: "ReleaseSemaphore".}

# Таймер ожидания
proc CreateWaitableTimerW*(lpTimerAttributes: ptr SECURITY_ATTRIBUTES,
  bManualReset: BOOL, lpTimerName: LPCWSTR): HTIMER
  {.kernel, importc: "CreateWaitableTimerW".}

proc CreateWaitableTimerExW*(lpTimerAttributes: ptr SECURITY_ATTRIBUTES,
  lpTimerName: LPCWSTR, dwFlags: DWORD,
  dwDesiredAccess: DWORD): HTIMER
  {.kernel, importc: "CreateWaitableTimerExW".}

proc OpenWaitableTimerW*(dwDesiredAccess: DWORD, bInheritHandle: BOOL,
  lpTimerName: LPCWSTR): HTIMER
  {.kernel, importc: "OpenWaitableTimerW".}

proc SetWaitableTimer*(hTimer: HANDLE, lpDueTime: ptr LARGE_INTEGER,
  lPeriod: LONG, pfnCompletionRoutine: PTIMERAPCROUTINE,
  lpArgToCompletionRoutine: LPVOID, fResume: BOOL): BOOL
  {.kernel, importc: "SetWaitableTimer".}

proc SetWaitableTimerEx*(hTimer: HANDLE, lpDueTime: ptr LARGE_INTEGER,
  lPeriod: LONG, pfnCompletionRoutine: PTIMERAPCROUTINE,
  lpArgToCompletionRoutine: LPVOID, WakeContext: pointer,
  TolerableDelay: ULONG): BOOL
  {.kernel, importc: "SetWaitableTimerEx".}

proc CancelWaitableTimer*(hTimer: HANDLE): BOOL
  {.kernel, importc: "CancelWaitableTimer".}

# Slim Reader/Writer (SRW)
proc InitializeSRWLock*(SRWLock: ptr SRWLOCK)
  {.kernel, importc: "InitializeSRWLock".}

proc AcquireSRWLockExclusive*(SRWLock: ptr SRWLOCK)
  {.kernel, importc: "AcquireSRWLockExclusive".}

proc AcquireSRWLockShared*(SRWLock: ptr SRWLOCK)
  {.kernel, importc: "AcquireSRWLockShared".}

proc ReleaseSRWLockExclusive*(SRWLock: ptr SRWLOCK)
  {.kernel, importc: "ReleaseSRWLockExclusive".}

proc ReleaseSRWLockShared*(SRWLock: ptr SRWLOCK)
  {.kernel, importc: "ReleaseSRWLockShared".}

proc TryAcquireSRWLockExclusive*(SRWLock: ptr SRWLOCK): BOOL
  {.kernel, importc: "TryAcquireSRWLockExclusive".}

proc TryAcquireSRWLockShared*(SRWLock: ptr SRWLOCK): BOOL
  {.kernel, importc: "TryAcquireSRWLockShared".}

# Условные переменные
proc InitializeConditionVariable*(ConditionVariable: ptr CONDITION_VARIABLE)
  {.kernel, importc: "InitializeConditionVariable".}

proc SleepConditionVariableCS*(ConditionVariable: ptr CONDITION_VARIABLE,
  CriticalSection: ptr CRITICAL_SECTION, dwMilliseconds: DWORD): BOOL
  {.kernel, importc: "SleepConditionVariableCS".}

proc SleepConditionVariableSRW*(ConditionVariable: ptr CONDITION_VARIABLE,
  SRWLock: ptr SRWLOCK, dwMilliseconds: DWORD, Flags: ULONG): BOOL
  {.kernel, importc: "SleepConditionVariableSRW".}

proc WakeConditionVariable*(ConditionVariable: ptr CONDITION_VARIABLE)
  {.kernel, importc: "WakeConditionVariable".}

proc WakeAllConditionVariable*(ConditionVariable: ptr CONDITION_VARIABLE)
  {.kernel, importc: "WakeAllConditionVariable".}

# Однократная инициализация (One-Time Initialization)
proc InitOnceInitialize*(InitOnce: ptr INIT_ONCE)
  {.kernel, importc: "InitOnceInitialize".}

proc InitOnceExecuteOnce*(InitOnce: ptr INIT_ONCE,
  InitFn: PINIT_ONCE_FN, Parameter: LPVOID,
  Context: ptr LPVOID): BOOL
  {.kernel, importc: "InitOnceExecuteOnce".}

proc InitOnceBeginInitialize*(lpInitOnce: ptr INIT_ONCE, dwFlags: DWORD,
  fPending: ptr BOOL, lpContext: ptr LPVOID): BOOL
  {.kernel, importc: "InitOnceBeginInitialize".}

proc InitOnceComplete*(lpInitOnce: ptr INIT_ONCE, dwFlags: DWORD,
  lpContext: LPVOID): BOOL
  {.kernel, importc: "InitOnceComplete".}

# Interlocked операции
proc InterlockedIncrement*(Addend: ptr LONG): LONG
  {.kernel, importc: "InterlockedIncrement".}

proc InterlockedDecrement*(Addend: ptr LONG): LONG
  {.kernel, importc: "InterlockedDecrement".}

proc InterlockedExchange*(Target: ptr LONG, Value: LONG): LONG
  {.kernel, importc: "InterlockedExchange".}

proc InterlockedCompareExchange*(Destination: ptr LONG,
  ExChange, Comperand: LONG): LONG
  {.kernel, importc: "InterlockedCompareExchange".}

proc InterlockedAdd*(Addend: ptr LONG, Value: LONG): LONG
  {.kernel, importc: "InterlockedAdd".}

proc InterlockedIncrement64*(Addend: ptr LONGLONG): LONGLONG
  {.kernel, importc: "InterlockedIncrement64".}

proc InterlockedDecrement64*(Addend: ptr LONGLONG): LONGLONG
  {.kernel, importc: "InterlockedDecrement64".}

proc InterlockedExchange64*(Target: ptr LONGLONG, Value: LONGLONG): LONGLONG
  {.kernel, importc: "InterlockedExchange64".}

proc InterlockedCompareExchange64*(Destination: ptr LONGLONG,
  ExChange, Comperand: LONGLONG): LONGLONG
  {.kernel, importc: "InterlockedCompareExchange64".}

proc InterlockedExchangePointer*(Target: ptr pointer,
  Value: pointer): pointer
  {.kernel, importc: "InterlockedExchangePointer".}

proc InterlockedCompareExchangePointer*(Destination: ptr pointer,
  ExChange, Comperand: pointer): pointer
  {.kernel, importc: "InterlockedCompareExchangePointer".}

proc InterlockedOr*(Destination: ptr LONG, Value: LONG): LONG
  {.kernel, importc: "InterlockedOr".}

proc InterlockedAnd*(Destination: ptr LONG, Value: LONG): LONG
  {.kernel, importc: "InterlockedAnd".}

proc InterlockedXor*(Destination: ptr LONG, Value: LONG): LONG
  {.kernel, importc: "InterlockedXor".}


# ============================================================
# Управление памятью
# ============================================================

proc GlobalAlloc*(uFlags: UINT, dwBytes: SIZE_T): HGLOBAL
  {.kernel, importc: "GlobalAlloc".}

proc GlobalFree*(hMem: HGLOBAL): HGLOBAL
  {.kernel, importc: "GlobalFree".}

proc GlobalLock*(hMem: HGLOBAL): LPVOID
  {.kernel, importc: "GlobalLock".}

proc GlobalUnlock*(hMem: HGLOBAL): BOOL
  {.kernel, importc: "GlobalUnlock".}

proc GlobalReAlloc*(hMem: HGLOBAL, dwBytes: SIZE_T,
  uFlags: UINT): HGLOBAL
  {.kernel, importc: "GlobalReAlloc".}

proc GlobalSize*(hMem: HGLOBAL): SIZE_T
  {.kernel, importc: "GlobalSize".}

proc GlobalHandle*(pMem: pointer): HGLOBAL
  {.kernel, importc: "GlobalHandle".}

proc GlobalFlags*(hMem: HGLOBAL): UINT
  {.kernel, importc: "GlobalFlags".}

proc LocalAlloc*(uFlags: UINT, uBytes: SIZE_T): HLOCAL
  {.kernel, importc: "LocalAlloc".}

proc LocalFree*(hMem: HLOCAL): HLOCAL
  {.kernel, importc: "LocalFree".}

proc LocalLock*(hMem: HLOCAL): LPVOID
  {.kernel, importc: "LocalLock".}

proc LocalUnlock*(hMem: HLOCAL): BOOL
  {.kernel, importc: "LocalUnlock".}

proc LocalReAlloc*(hMem: HLOCAL, uBytes: SIZE_T,
  uFlags: UINT): HLOCAL
  {.kernel, importc: "LocalReAlloc".}

proc LocalSize*(hMem: HLOCAL): SIZE_T
  {.kernel, importc: "LocalSize".}

proc VirtualAlloc*(lpAddress: LPVOID, dwSize: SIZE_T,
  flAllocationType, flProtect: DWORD): LPVOID
  {.kernel, importc: "VirtualAlloc".}

proc VirtualAllocEx*(hProcess: HANDLE, lpAddress: LPVOID,
  dwSize: SIZE_T, flAllocationType, flProtect: DWORD): LPVOID
  {.kernel, importc: "VirtualAllocEx".}

proc VirtualAllocExNuma*(hProcess: HANDLE, lpAddress: LPVOID,
  dwSize: SIZE_T, flAllocationType, flProtect: DWORD,
  nndPreferred: DWORD): LPVOID
  {.kernel, importc: "VirtualAllocExNuma".}

proc VirtualFree*(lpAddress: LPVOID, dwSize: SIZE_T,
  dwFreeType: DWORD): BOOL
  {.kernel, importc: "VirtualFree".}

proc VirtualFreeEx*(hProcess: HANDLE, lpAddress: LPVOID,
  dwSize: SIZE_T, dwFreeType: DWORD): BOOL
  {.kernel, importc: "VirtualFreeEx".}

proc VirtualProtect*(lpAddress: LPVOID, dwSize: SIZE_T,
  flNewProtect: DWORD, lpflOldProtect: ptr DWORD): BOOL
  {.kernel, importc: "VirtualProtect".}

proc VirtualProtectEx*(hProcess: HANDLE, lpAddress: LPVOID,
  dwSize: SIZE_T, flNewProtect: DWORD,
  lpflOldProtect: ptr DWORD): BOOL
  {.kernel, importc: "VirtualProtectEx".}

proc VirtualQuery*(lpAddress: LPCVOID,
  lpBuffer: ptr MEMORY_BASIC_INFORMATION, dwLength: SIZE_T): SIZE_T
  {.kernel, importc: "VirtualQuery".}

proc VirtualQueryEx*(hProcess: HANDLE, lpAddress: LPCVOID,
  lpBuffer: ptr MEMORY_BASIC_INFORMATION, dwLength: SIZE_T): SIZE_T
  {.kernel, importc: "VirtualQueryEx".}

proc VirtualLock*(lpAddress: LPVOID, dwSize: SIZE_T): BOOL
  {.kernel, importc: "VirtualLock".}

proc VirtualUnlock*(lpAddress: LPVOID, dwSize: SIZE_T): BOOL
  {.kernel, importc: "VirtualUnlock".}

proc ReadProcessMemory*(hProcess: HANDLE, lpBaseAddress: LPCVOID,
  lpBuffer: LPVOID, nSize: SIZE_T,
  lpNumberOfBytesRead: ptr SIZE_T): BOOL
  {.kernel, importc: "ReadProcessMemory".}

proc WriteProcessMemory*(hProcess: HANDLE, lpBaseAddress: LPVOID,
  lpBuffer: LPCVOID, nSize: SIZE_T,
  lpNumberOfBytesWritten: ptr SIZE_T): BOOL
  {.kernel, importc: "WriteProcessMemory".}

proc GetProcessHeap*(): HANDLE
  {.kernel, importc: "GetProcessHeap".}

proc GetProcessHeaps*(NumberOfHeaps: DWORD,
  ProcessHeaps: ptr HANDLE): DWORD
  {.kernel, importc: "GetProcessHeaps".}

proc HeapCreate*(flOptions: DWORD, dwInitialSize,
  dwMaximumSize: SIZE_T): HANDLE
  {.kernel, importc: "HeapCreate".}

proc HeapDestroy*(hHeap: HANDLE): BOOL
  {.kernel, importc: "HeapDestroy".}

proc HeapAlloc*(hHeap: HANDLE, dwFlags: DWORD,
  dwBytes: SIZE_T): LPVOID
  {.kernel, importc: "HeapAlloc".}

proc HeapFree*(hHeap: HANDLE, dwFlags: DWORD,
  lpMem: LPVOID): BOOL
  {.kernel, importc: "HeapFree".}

proc HeapReAlloc*(hHeap: HANDLE, dwFlags: DWORD,
  lpMem: LPVOID, dwBytes: SIZE_T): LPVOID
  {.kernel, importc: "HeapReAlloc".}

proc HeapSize*(hHeap: HANDLE, dwFlags: DWORD,
  lpMem: LPCVOID): SIZE_T
  {.kernel, importc: "HeapSize".}

proc HeapLock*(hHeap: HANDLE): BOOL
  {.kernel, importc: "HeapLock".}

proc HeapUnlock*(hHeap: HANDLE): BOOL
  {.kernel, importc: "HeapUnlock".}

proc HeapCompact*(hHeap: HANDLE, dwFlags: DWORD): SIZE_T
  {.kernel, importc: "HeapCompact".}

proc HeapValidate*(hHeap: HANDLE, dwFlags: DWORD,
  lpMem: LPCVOID): BOOL
  {.kernel, importc: "HeapValidate".}

proc HeapWalk*(hHeap: HANDLE, lpEntry: ptr PROCESS_HEAP_ENTRY): BOOL
  {.kernel, importc: "HeapWalk".}

proc HeapSetInformation*(HeapHandle: HANDLE,
  HeapInformationClass: HEAP_INFORMATION_CLASS,
  HeapInformation: PVOID, HeapInformationLength: SIZE_T): BOOL
  {.kernel, importc: "HeapSetInformation".}

proc HeapQueryInformation*(HeapHandle: HANDLE,
  HeapInformationClass: HEAP_INFORMATION_CLASS,
  HeapInformation: PVOID, HeapInformationLength: SIZE_T,
  ReturnLength: ptr SIZE_T): BOOL
  {.kernel, importc: "HeapQueryInformation".}

proc GlobalMemoryStatusEx*(lpBuffer: ptr MEMORYSTATUSEX): BOOL
  {.kernel, importc: "GlobalMemoryStatusEx".}

proc GetPhysicallyInstalledSystemMemory*(
  TotalMemoryInKilobytes: ptr ULONGLONG): BOOL
  {.kernel, importc: "GetPhysicallyInstalledSystemMemory".}

proc CopyMemory*(Destination: PVOID, Source: LPCVOID, Length: SIZE_T)
  {.kernel, importc: "RtlCopyMemory".}

proc MoveMemory*(Destination: PVOID, Source: LPCVOID, Length: SIZE_T)
  {.kernel, importc: "RtlMoveMemory".}

proc FillMemory*(Destination: PVOID, Length: SIZE_T, Fill: BYTE)
  {.kernel, importc: "RtlFillMemory".}

proc ZeroMemory*(Destination: PVOID, Length: SIZE_T)
  {.kernel, importc: "RtlZeroMemory".}

proc SecureZeroMemory*(dest: PVOID, cnt: SIZE_T): PVOID
  {.kernel, importc: "RtlSecureZeroMemory".}


# ============================================================
# Файловые операции
# ============================================================

proc CreateFileW*(lpFileName: LPCWSTR, dwDesiredAccess: DWORD,
  dwShareMode: DWORD, lpSecurityAttributes: ptr SECURITY_ATTRIBUTES,
  dwCreationDisposition: DWORD, dwFlagsAndAttributes: DWORD,
  hTemplateFile: HANDLE): HFILE
  {.kernel, importc: "CreateFileW".}

proc CloseHandle*(hObject: HANDLE): BOOL
  {.kernel, importc: "CloseHandle".}

proc DuplicateHandle*(hSourceProcessHandle: HANDLE,
  hSourceHandle: HANDLE, hTargetProcessHandle: HANDLE,
  lpTargetHandle: ptr HANDLE, dwDesiredAccess: DWORD,
  bInheritHandle: BOOL, dwOptions: DWORD): BOOL
  {.kernel, importc: "DuplicateHandle".}

proc SetHandleInformation*(hObject: HANDLE, dwMask: DWORD,
  dwFlags: DWORD): BOOL
  {.kernel, importc: "SetHandleInformation".}

proc GetHandleInformation*(hObject: HANDLE,
  lpdwFlags: ptr DWORD): BOOL
  {.kernel, importc: "GetHandleInformation".}

proc ReadFile*(hFile: HANDLE, lpBuffer: LPVOID,
  nNumberOfBytesToRead: DWORD, lpNumberOfBytesRead: ptr DWORD,
  lpOverlapped: ptr OVERLAPPED): BOOL
  {.kernel, importc: "ReadFile".}

proc ReadFileEx*(hFile: HANDLE, lpBuffer: LPVOID,
  nNumberOfBytesToRead: DWORD, lpOverlapped: ptr OVERLAPPED,
  lpCompletionRoutine: LPOVERLAPPED_COMPLETION_ROUTINE): BOOL
  {.kernel, importc: "ReadFileEx".}

proc WriteFile*(hFile: HANDLE, lpBuffer: LPCVOID,
  nNumberOfBytesToWrite: DWORD, lpNumberOfBytesWritten: ptr DWORD,
  lpOverlapped: ptr OVERLAPPED): BOOL
  {.kernel, importc: "WriteFile".}

proc WriteFileEx*(hFile: HANDLE, lpBuffer: LPCVOID,
  nNumberOfBytesToWrite: DWORD, lpOverlapped: ptr OVERLAPPED,
  lpCompletionRoutine: LPOVERLAPPED_COMPLETION_ROUTINE): BOOL
  {.kernel, importc: "WriteFileEx".}

proc WriteFileGather*(hFile: HANDLE,
  aSegmentArray: ptr FILE_SEGMENT_ELEMENT,
  nNumberOfBytesToWrite: DWORD, lpReserved: ptr DWORD,
  lpOverlapped: ptr OVERLAPPED): BOOL
  {.kernel, importc: "WriteFileGather".}

proc ReadFileScatter*(hFile: HANDLE,
  aSegmentArray: ptr FILE_SEGMENT_ELEMENT,
  nNumberOfBytesToRead: DWORD, lpReserved: ptr DWORD,
  lpOverlapped: ptr OVERLAPPED): BOOL
  {.kernel, importc: "ReadFileScatter".}

proc FlushFileBuffers*(hFile: HANDLE): BOOL
  {.kernel, importc: "FlushFileBuffers".}

proc SetFilePointer*(hFile: HANDLE, lDistanceToMove: LONG,
  lpDistanceToMoveHigh: ptr LONG, dwMoveMethod: DWORD): DWORD
  {.kernel, importc: "SetFilePointer".}

proc SetFilePointerEx*(hFile: HANDLE, liDistanceToMove: LARGE_INTEGER,
  lpNewFilePointer: ptr LARGE_INTEGER, dwMoveMethod: DWORD): BOOL
  {.kernel, importc: "SetFilePointerEx".}

proc GetFileSizeEx*(hFile: HANDLE,
  lpFileSize: ptr LARGE_INTEGER): BOOL
  {.kernel, importc: "GetFileSizeEx".}

proc GetFileSize*(hFile: HANDLE,
  lpFileSizeHigh: ptr DWORD): DWORD
  {.kernel, importc: "GetFileSize".}

proc SetEndOfFile*(hFile: HANDLE): BOOL
  {.kernel, importc: "SetEndOfFile".}

proc SetFileValidData*(hFile: HANDLE, ValidDataLength: LONGLONG): BOOL
  {.kernel, importc: "SetFileValidData".}

proc LockFile*(hFile: HANDLE, dwFileOffsetLow,
  dwFileOffsetHigh, nNumberOfBytesToLockLow,
  nNumberOfBytesToLockHigh: DWORD): BOOL
  {.kernel, importc: "LockFile".}

proc UnlockFile*(hFile: HANDLE, dwFileOffsetLow,
  dwFileOffsetHigh, nNumberOfBytesToUnlockLow,
  nNumberOfBytesToUnlockHigh: DWORD): BOOL
  {.kernel, importc: "UnlockFile".}

proc LockFileEx*(hFile: HANDLE, dwFlags, dwReserved: DWORD,
  nNumberOfBytesToLockLow, nNumberOfBytesToLockHigh: DWORD,
  lpOverlapped: ptr OVERLAPPED): BOOL
  {.kernel, importc: "LockFileEx".}

proc UnlockFileEx*(hFile: HANDLE, dwReserved: DWORD,
  nNumberOfBytesToUnlockLow, nNumberOfBytesToUnlockHigh: DWORD,
  lpOverlapped: ptr OVERLAPPED): BOOL
  {.kernel, importc: "UnlockFileEx".}

proc GetOverlappedResult*(hFile: HANDLE,
  lpOverlapped: ptr OVERLAPPED, lpNumberOfBytesTransferred: ptr DWORD,
  bWait: BOOL): BOOL
  {.kernel, importc: "GetOverlappedResult".}

proc GetOverlappedResultEx*(hFile: HANDLE,
  lpOverlapped: ptr OVERLAPPED, lpNumberOfBytesTransferred: ptr DWORD,
  dwMilliseconds: DWORD, bAlertable: BOOL): BOOL
  {.kernel, importc: "GetOverlappedResultEx".}

proc CancelIo*(hFile: HANDLE): BOOL
  {.kernel, importc: "CancelIo".}

proc CancelIoEx*(hFile: HANDLE,
  lpOverlapped: ptr OVERLAPPED): BOOL
  {.kernel, importc: "CancelIoEx".}

proc CancelSynchronousIo*(hThread: HANDLE): BOOL
  {.kernel, importc: "CancelSynchronousIo".}

# IOCP (I/O Completion Ports)
proc CreateIoCompletionPort*(FileHandle: HANDLE,
  ExistingCompletionPort: HANDLE, CompletionKey: ULONG_PTR,
  NumberOfConcurrentThreads: DWORD): HANDLE
  {.kernel, importc: "CreateIoCompletionPort".}

proc GetQueuedCompletionStatus*(CompletionPort: HANDLE,
  lpNumberOfBytesTransferred: ptr DWORD,
  lpCompletionKey: ptr ULONG_PTR,
  lpOverlapped: ptr ptr OVERLAPPED,
  dwMilliseconds: DWORD): BOOL
  {.kernel, importc: "GetQueuedCompletionStatus".}

proc GetQueuedCompletionStatusEx*(CompletionPort: HANDLE,
  lpCompletionPortEntries: ptr OVERLAPPED_ENTRY,
  ulCount: ULONG, ulNumEntriesRemoved: ptr ULONG,
  dwMilliseconds: DWORD, fAlertable: BOOL): BOOL
  {.kernel, importc: "GetQueuedCompletionStatusEx".}

proc PostQueuedCompletionStatus*(CompletionPort: HANDLE,
  dwNumberOfBytesTransferred: DWORD,
  dwCompletionKey: ULONG_PTR,
  lpOverlapped: ptr OVERLAPPED): BOOL
  {.kernel, importc: "PostQueuedCompletionStatus".}

# Атрибуты и информация файлов
proc GetFileAttributesW*(lpFileName: LPCWSTR): DWORD
  {.kernel, importc: "GetFileAttributesW".}

proc SetFileAttributesW*(lpFileName: LPCWSTR,
  dwFileAttributes: DWORD): BOOL
  {.kernel, importc: "SetFileAttributesW".}

proc GetFileAttributesExW*(lpFileName: LPCWSTR,
  fInfoLevelId: GET_FILEEX_INFO_LEVELS,
  lpFileInformation: LPVOID): BOOL
  {.kernel, importc: "GetFileAttributesExW".}

proc GetFileInformationByHandle*(hFile: HANDLE,
  lpFileInformation: ptr BY_HANDLE_FILE_INFORMATION): BOOL
  {.kernel, importc: "GetFileInformationByHandle".}

proc GetFileInformationByHandleEx*(hFile: HANDLE,
  FileInformationClass: FILE_INFO_BY_HANDLE_CLASS,
  lpFileInformation: LPVOID, dwBufferSize: DWORD): BOOL
  {.kernel, importc: "GetFileInformationByHandleEx".}

proc SetFileInformationByHandle*(hFile: HANDLE,
  FileInformationClass: FILE_INFO_BY_HANDLE_CLASS,
  lpFileInformation: LPVOID, dwBufferSize: DWORD): BOOL
  {.kernel, importc: "SetFileInformationByHandle".}

proc GetFileType*(hFile: HANDLE): DWORD
  {.kernel, importc: "GetFileType".}

proc GetFileTime*(hFile: HANDLE,
  lpCreationTime, lpLastAccessTime,
  lpLastWriteTime: ptr FILETIME): BOOL
  {.kernel, importc: "GetFileTime".}

proc SetFileTime*(hFile: HANDLE,
  lpCreationTime, lpLastAccessTime,
  lpLastWriteTime: ptr FILETIME): BOOL
  {.kernel, importc: "SetFileTime".}

# Операции с файлами
proc DeleteFileW*(lpFileName: LPCWSTR): BOOL
  {.kernel, importc: "DeleteFileW".}

proc CopyFileW*(lpExistingFileName, lpNewFileName: LPCWSTR,
  bFailIfExists: BOOL): BOOL
  {.kernel, importc: "CopyFileW".}

proc CopyFileExW*(lpExistingFileName, lpNewFileName: LPCWSTR,
  lpProgressRoutine: LPPROGRESS_ROUTINE, lpData: LPVOID,
  pbCancel: ptr BOOL, dwCopyFlags: DWORD): BOOL
  {.kernel, importc: "CopyFileExW".}

proc CopyFile2*(pwszExistingFileName, pwszNewFileName: LPCWSTR,
  pExtendedParameters: ptr COPYFILE2_EXTENDED_PARAMETERS): HRESULT
  {.kernel, importc: "CopyFile2".}

proc MoveFileW*(lpExistingFileName, lpNewFileName: LPCWSTR): BOOL
  {.kernel, importc: "MoveFileW".}

proc MoveFileExW*(lpExistingFileName, lpNewFileName: LPCWSTR,
  dwFlags: DWORD): BOOL
  {.kernel, importc: "MoveFileExW".}

proc MoveFileWithProgressW*(lpExistingFileName,
  lpNewFileName: LPCWSTR, lpProgressRoutine: LPPROGRESS_ROUTINE,
  lpData: LPVOID, dwFlags: DWORD): BOOL
  {.kernel, importc: "MoveFileWithProgressW".}

proc ReplaceFileW*(lpReplacedFileName, lpReplacementFileName,
  lpBackupFileName: LPCWSTR, dwReplaceFlags: DWORD,
  lpExclude, lpReserved: LPVOID): BOOL
  {.kernel, importc: "ReplaceFileW".}

proc CreateHardLinkW*(lpFileName, lpExistingFileName: LPCWSTR,
  lpSecurityAttributes: ptr SECURITY_ATTRIBUTES): BOOL
  {.kernel, importc: "CreateHardLinkW".}

proc CreateSymbolicLinkW*(lpSymlinkFileName, lpTargetFileName: LPCWSTR,
  dwFlags: DWORD): BOOL
  {.kernel, importc: "CreateSymbolicLinkW".}

# Директории
proc CreateDirectoryW*(lpPathName: LPCWSTR,
  lpSecurityAttributes: ptr SECURITY_ATTRIBUTES): BOOL
  {.kernel, importc: "CreateDirectoryW".}

proc CreateDirectoryExW*(lpTemplateDirectory,
  lpNewDirectory: LPCWSTR,
  lpSecurityAttributes: ptr SECURITY_ATTRIBUTES): BOOL
  {.kernel, importc: "CreateDirectoryExW".}

proc RemoveDirectoryW*(lpPathName: LPCWSTR): BOOL
  {.kernel, importc: "RemoveDirectoryW".}

# Поиск файлов
proc FindFirstFileW*(lpFileName: LPCWSTR,
  lpFindFileData: ptr WIN32_FIND_DATAW): HANDLE
  {.kernel, importc: "FindFirstFileW".}

proc FindFirstFileExW*(lpFileName: LPCWSTR,
  fInfoLevelId: FINDEX_INFO_LEVELS,
  lpFindFileData: LPVOID,
  fSearchOp: FINDEX_SEARCH_OPS,
  lpSearchFilter: LPVOID,
  dwAdditionalFlags: DWORD): HANDLE
  {.kernel, importc: "FindFirstFileExW".}

proc FindNextFileW*(hFindFile: HANDLE,
  lpFindFileData: ptr WIN32_FIND_DATAW): BOOL
  {.kernel, importc: "FindNextFileW".}

proc FindClose*(hFindFile: HANDLE): BOOL
  {.kernel, importc: "FindClose".}

proc FindFirstChangeNotificationW*(lpPathName: LPCWSTR,
  bWatchSubtree: BOOL, dwNotifyFilter: DWORD): HANDLE
  {.kernel, importc: "FindFirstChangeNotificationW".}

proc FindNextChangeNotification*(hChangeHandle: HANDLE): BOOL
  {.kernel, importc: "FindNextChangeNotification".}

proc FindCloseChangeNotification*(hChangeHandle: HANDLE): BOOL
  {.kernel, importc: "FindCloseChangeNotification".}

proc ReadDirectoryChangesW*(hDirectory: HANDLE,
  lpBuffer: LPVOID, nBufferLength: DWORD, bWatchSubtree: BOOL,
  dwNotifyFilter: DWORD, lpBytesReturned: ptr DWORD,
  lpOverlapped: ptr OVERLAPPED,
  lpCompletionRoutine: LPOVERLAPPED_COMPLETION_ROUTINE): BOOL
  {.kernel, importc: "ReadDirectoryChangesW".}

# Пути
proc GetCurrentDirectoryW*(nBufferLength: DWORD,
  lpBuffer: LPWSTR): DWORD
  {.kernel, importc: "GetCurrentDirectoryW".}

proc SetCurrentDirectoryW*(lpPathName: LPCWSTR): BOOL
  {.kernel, importc: "SetCurrentDirectoryW".}

proc GetFullPathNameW*(lpFileName: LPCWSTR, nBufferLength: DWORD,
  lpBuffer: LPWSTR, lpFilePart: ptr LPWSTR): DWORD
  {.kernel, importc: "GetFullPathNameW".}

proc GetTempPathW*(nBufferLength: DWORD,
  lpBuffer: LPWSTR): DWORD
  {.kernel, importc: "GetTempPathW".}

proc GetTempPath2W*(BufferLength: DWORD, Buffer: LPWSTR): DWORD
  {.kernel, importc: "GetTempPath2W".}

proc GetTempFileNameW*(lpPathName, lpPrefixString: LPCWSTR,
  uUnique: UINT, lpTempFileName: LPWSTR): UINT
  {.kernel, importc: "GetTempFileNameW".}

proc GetLongPathNameW*(lpszShortPath, lpszLongPath: LPCWSTR,
  cchBuffer: DWORD): DWORD
  {.kernel, importc: "GetLongPathNameW".}

proc GetShortPathNameW*(lpszLongPath, lpszShortPath: LPCWSTR,
  cchBuffer: DWORD): DWORD
  {.kernel, importc: "GetShortPathNameW".}

# Пути (shlwapi)
proc PathFileExistsW*(pszPath: LPCWSTR): BOOL
  {.shlwapi, importc: "PathFileExistsW".}

proc PathCombineW*(pszDest: LPWSTR, pszDir,
  pszFile: LPCWSTR): LPWSTR
  {.shlwapi, importc: "PathCombineW".}

proc PathAppendW*(pszPath: LPWSTR, pMore: LPCWSTR): BOOL
  {.shlwapi, importc: "PathAppendW".}

proc PathRemoveFileSpecW*(pszPath: LPWSTR): BOOL
  {.shlwapi, importc: "PathRemoveFileSpecW".}

proc PathStripPathW*(pszPath: LPWSTR)
  {.shlwapi, importc: "PathStripPathW".}

proc PathFindExtensionW*(pszPath: LPCWSTR): LPWSTR
  {.shlwapi, importc: "PathFindExtensionW".}

proc PathFindFileNameW*(pszPath: LPCWSTR): LPWSTR
  {.shlwapi, importc: "PathFindFileNameW".}

proc PathGetDriveNumberW*(pszPath: LPCWSTR): INT
  {.shlwapi, importc: "PathGetDriveNumberW".}

proc PathIsDirectoryW*(pszPath: LPCWSTR): BOOL
  {.shlwapi, importc: "PathIsDirectoryW".}

proc PathIsRelativeW*(pszPath: LPCWSTR): BOOL
  {.shlwapi, importc: "PathIsRelativeW".}

proc PathIsRootW*(pszPath: LPCWSTR): BOOL
  {.shlwapi, importc: "PathIsRootW".}

proc PathCanonicalizeW*(pszBuf: LPWSTR, pszPath: LPCWSTR): BOOL
  {.shlwapi, importc: "PathCanonicalizeW".}

proc PathRelativePathToW*(pszPath: LPWSTR, pszFrom: LPCWSTR,
  dwAttrFrom: DWORD, pszTo: LPCWSTR, dwAttrTo: DWORD): BOOL
  {.shlwapi, importc: "PathRelativePathToW".}

# Диски и тома
proc GetDriveTypeW*(lpRootPathName: LPCWSTR): UINT
  {.kernel, importc: "GetDriveTypeW".}

proc GetDiskFreeSpaceExW*(lpDirectoryName: LPCWSTR,
  lpFreeBytesAvailableToCaller,
  lpTotalNumberOfBytes,
  lpTotalNumberOfFreeBytes: ptr ULARGE_INTEGER): BOOL
  {.kernel, importc: "GetDiskFreeSpaceExW".}

proc GetDiskFreeSpaceW*(lpRootPathName: LPCWSTR,
  lpSectorsPerCluster, lpBytesPerSector,
  lpNumberOfFreeClusters, lpTotalNumberOfClusters: ptr DWORD): BOOL
  {.kernel, importc: "GetDiskFreeSpaceW".}

proc GetLogicalDrives*(): DWORD
  {.kernel, importc: "GetLogicalDrives".}

proc GetLogicalDriveStringsW*(nBufferLength: DWORD,
  lpBuffer: LPWSTR): DWORD
  {.kernel, importc: "GetLogicalDriveStringsW".}

proc GetVolumeInformationW*(lpRootPathName: LPCWSTR,
  lpVolumeNameBuffer: LPWSTR, nVolumeNameSize: DWORD,
  lpVolumeSerialNumber: ptr DWORD,
  lpMaximumComponentLength, lpFileSystemFlags: ptr DWORD,
  lpFileSystemNameBuffer: LPWSTR,
  nFileSystemNameSize: DWORD): BOOL
  {.kernel, importc: "GetVolumeInformationW".}

proc GetVolumeInformationByHandleW*(hFile: HANDLE,
  lpVolumeNameBuffer: LPWSTR, nVolumeNameSize: DWORD,
  lpVolumeSerialNumber: ptr DWORD,
  lpMaximumComponentLength, lpFileSystemFlags: ptr DWORD,
  lpFileSystemNameBuffer: LPWSTR,
  nFileSystemNameSize: DWORD): BOOL
  {.kernel, importc: "GetVolumeInformationByHandleW".}

proc GetVolumePathNameW*(lpszFileName: LPCWSTR,
  lpszVolumePathName: LPWSTR, cchBufferLength: DWORD): BOOL
  {.kernel, importc: "GetVolumePathNameW".}

proc GetVolumePathNamesForVolumeNameW*(lpszVolumeName: LPCWSTR,
  lpszVolumePathNames: LPWSTR, cchBufferLength: DWORD,
  lpcchReturnLength: ptr DWORD): BOOL
  {.kernel, importc: "GetVolumePathNamesForVolumeNameW".}

proc GetVolumeNameForVolumeMountPointW*(
  lpszVolumeMountPoint: LPCWSTR, lpszVolumeName: LPWSTR,
  cchBufferLength: DWORD): BOOL
  {.kernel, importc: "GetVolumeNameForVolumeMountPointW".}

proc FindFirstVolumeW*(lpszVolumeName: LPWSTR,
  cchBufferLength: DWORD): HANDLE
  {.kernel, importc: "FindFirstVolumeW".}

proc FindNextVolumeW*(hFindVolume: HANDLE,
  lpszVolumeName: LPWSTR, cchBufferLength: DWORD): BOOL
  {.kernel, importc: "FindNextVolumeW".}

proc FindVolumeClose*(hFindVolume: HANDLE): BOOL
  {.kernel, importc: "FindVolumeClose".}


# ============================================================
# Именованные каналы (Named Pipes)
# ============================================================

proc CreateNamedPipeW*(lpName: LPCWSTR, dwOpenMode,
  dwPipeMode, nMaxInstances, nOutBufferSize,
  nInBufferSize, nDefaultTimeOut: DWORD,
  lpSecurityAttributes: ptr SECURITY_ATTRIBUTES): HPIPE
  {.kernel, importc: "CreateNamedPipeW".}

proc ConnectNamedPipe*(hNamedPipe: HANDLE,
  lpOverlapped: ptr OVERLAPPED): BOOL
  {.kernel, importc: "ConnectNamedPipe".}

proc DisconnectNamedPipe*(hNamedPipe: HANDLE): BOOL
  {.kernel, importc: "DisconnectNamedPipe".}

proc WaitNamedPipeW*(lpNamedPipeName: LPCWSTR,
  nTimeOut: DWORD): BOOL
  {.kernel, importc: "WaitNamedPipeW".}

proc CreatePipe*(hReadPipe, hWritePipe: ptr HANDLE,
  lpPipeAttributes: ptr SECURITY_ATTRIBUTES,
  nSize: DWORD): BOOL
  {.kernel, importc: "CreatePipe".}

proc GetNamedPipeInfo*(hNamedPipe: HANDLE,
  lpFlags: ptr DWORD, lpOutBufferSize: ptr DWORD,
  lpInBufferSize: ptr DWORD, lpMaxInstances: ptr DWORD): BOOL
  {.kernel, importc: "GetNamedPipeInfo".}

proc GetNamedPipeHandleStateW*(hNamedPipe: HANDLE,
  lpState: ptr DWORD, lpCurInstances: ptr DWORD,
  lpMaxCollectionCount: ptr DWORD,
  lpCollectDataTimeout: ptr DWORD,
  lpUserName: LPWSTR, nMaxUserNameSize: DWORD): BOOL
  {.kernel, importc: "GetNamedPipeHandleStateW".}

proc SetNamedPipeHandleState*(hNamedPipe: HANDLE,
  lpMode: ptr DWORD, lpMaxCollectionCount: ptr DWORD,
  lpCollectDataTimeout: ptr DWORD): BOOL
  {.kernel, importc: "SetNamedPipeHandleState".}

proc PeekNamedPipe*(hNamedPipe: HANDLE, lpBuffer: LPVOID,
  nBufferSize: DWORD, lpBytesRead: ptr DWORD,
  lpTotalBytesAvail: ptr DWORD,
  lpBytesLeftThisMessage: ptr DWORD): BOOL
  {.kernel, importc: "PeekNamedPipe".}

proc TransactNamedPipe*(hNamedPipe: HANDLE,
  lpInBuffer: LPVOID, nInBufferSize: DWORD,
  lpOutBuffer: LPVOID, nOutBufferSize: DWORD,
  lpBytesRead: ptr DWORD, lpOverlapped: ptr OVERLAPPED): BOOL
  {.kernel, importc: "TransactNamedPipe".}

proc CallNamedPipeW*(lpNamedPipeName: LPCWSTR,
  lpInBuffer: LPVOID, nInBufferSize: DWORD,
  lpOutBuffer: LPVOID, nOutBufferSize: DWORD,
  lpBytesRead: ptr DWORD, nTimeOut: DWORD): BOOL
  {.kernel, importc: "CallNamedPipeW".}


# ============================================================
# Отображаемые в память файлы (Memory-Mapped Files)
# ============================================================

proc CreateFileMappingW*(hFile: HANDLE,
  lpFileMappingAttributes: ptr SECURITY_ATTRIBUTES,
  flProtect: DWORD, dwMaximumSizeHigh,
  dwMaximumSizeLow: DWORD, lpName: LPCWSTR): HANDLE
  {.kernel, importc: "CreateFileMappingW".}

proc CreateFileMappingNumaW*(hFile: HANDLE,
  lpFileMappingAttributes: ptr SECURITY_ATTRIBUTES,
  flProtect: DWORD, dwMaximumSizeHigh, dwMaximumSizeLow: DWORD,
  lpName: LPCWSTR, nndPreferred: DWORD): HANDLE
  {.kernel, importc: "CreateFileMappingNumaW".}

proc OpenFileMappingW*(dwDesiredAccess: DWORD,
  bInheritHandle: BOOL, lpName: LPCWSTR): HANDLE
  {.kernel, importc: "OpenFileMappingW".}

proc MapViewOfFile*(hFileMappingObject: HANDLE,
  dwDesiredAccess: DWORD, dwFileOffsetHigh,
  dwFileOffsetLow: DWORD, dwNumberOfBytesToMap: SIZE_T): LPVOID
  {.kernel, importc: "MapViewOfFile".}

proc MapViewOfFileEx*(hFileMappingObject: HANDLE,
  dwDesiredAccess: DWORD, dwFileOffsetHigh,
  dwFileOffsetLow: DWORD, dwNumberOfBytesToMap: SIZE_T,
  lpBaseAddress: LPVOID): LPVOID
  {.kernel, importc: "MapViewOfFileEx".}

proc MapViewOfFileExNuma*(hFileMappingObject: HANDLE,
  dwDesiredAccess: DWORD, dwFileOffsetHigh, dwFileOffsetLow: DWORD,
  dwNumberOfBytesToMap: SIZE_T, lpBaseAddress: LPVOID,
  nndPreferred: DWORD): LPVOID
  {.kernel, importc: "MapViewOfFileExNuma".}

proc UnmapViewOfFile*(lpBaseAddress: LPCVOID): BOOL
  {.kernel, importc: "UnmapViewOfFile".}

proc FlushViewOfFile*(lpBaseAddress: LPCVOID,
  dwNumberOfBytesToFlush: SIZE_T): BOOL
  {.kernel, importc: "FlushViewOfFile".}


# ============================================================
# Загрузка модулей / DLL
# ============================================================

proc LoadLibraryW*(lpLibFileName: LPCWSTR): HMODULE
  {.kernel, importc: "LoadLibraryW".}

proc LoadLibraryExW*(lpLibFileName: LPCWSTR, hFile: HANDLE,
  dwFlags: DWORD): HMODULE
  {.kernel, importc: "LoadLibraryExW".}

proc FreeLibrary*(hLibModule: HMODULE): BOOL
  {.kernel, importc: "FreeLibrary".}

proc FreeLibraryAndExitThread*(hLibModule: HMODULE,
  dwExitCode: DWORD)
  {.kernel, importc: "FreeLibraryAndExitThread".}

proc GetProcAddress*(hModule: HMODULE, lpProcName: cstring): pointer
  {.kernel, importc: "GetProcAddress".}

proc GetModuleHandleW*(lpModuleName: LPCWSTR): HMODULE
  {.kernel, importc: "GetModuleHandleW".}

proc GetModuleHandleExW*(dwFlags: DWORD, lpModuleName: LPCWSTR,
  phModule: ptr HMODULE): BOOL
  {.kernel, importc: "GetModuleHandleExW".}

proc GetModuleFileNameW*(hModule: HMODULE, lpFilename: LPWSTR,
  nSize: DWORD): DWORD
  {.kernel, importc: "GetModuleFileNameW".}

proc DisableThreadLibraryCalls*(hLibModule: HMODULE): BOOL
  {.kernel, importc: "DisableThreadLibraryCalls".}

proc SetDllDirectoryW*(lpPathName: LPCWSTR): BOOL
  {.kernel, importc: "SetDllDirectoryW".}

proc GetDllDirectoryW*(nBufferLength: DWORD, lpBuffer: LPWSTR): DWORD
  {.kernel, importc: "GetDllDirectoryW".}

proc AddDllDirectory*(NewDirectory: LPCWSTR): pointer
  {.kernel, importc: "AddDllDirectory".}

proc RemoveDllDirectory*(Cookie: pointer): BOOL
  {.kernel, importc: "RemoveDllDirectory".}

proc SetDefaultDllDirectories*(DirectoryFlags: DWORD): BOOL
  {.kernel, importc: "SetDefaultDllDirectories".}


# ============================================================
# Ресурсы
# ============================================================

proc FindResourceW*(hModule: HMODULE,
  lpName, lpType: LPCWSTR): HRSRC
  {.kernel, importc: "FindResourceW".}

proc FindResourceExW*(hModule: HMODULE,
  lpType, lpName: LPCWSTR, wLanguage: WORD): HRSRC
  {.kernel, importc: "FindResourceExW".}

proc LoadResource*(hModule: HMODULE, hResInfo: HRSRC): HGLOBAL
  {.kernel, importc: "LoadResource".}

proc LockResource*(hResData: HGLOBAL): LPVOID
  {.kernel, importc: "LockResource".}

proc SizeofResource*(hModule: HMODULE, hResInfo: HRSRC): DWORD
  {.kernel, importc: "SizeofResource".}

proc EnumResourceTypesW*(hModule: HMODULE,
  lpEnumFunc: ENUMRESTYPEPROC, lParam: LONG_PTR): BOOL
  {.kernel, importc: "EnumResourceTypesW".}

proc EnumResourceNamesW*(hModule: HMODULE, lpszType: LPCWSTR,
  lpEnumFunc: ENUMRESNAMEPROC, lParam: LONG_PTR): BOOL
  {.kernel, importc: "EnumResourceNamesW".}

proc EnumResourceLanguagesW*(hModule: HMODULE,
  lpszType, lpszName: LPCWSTR,
  lpEnumFunc: ENUMRESLANGPROC, lParam: LONG_PTR): BOOL
  {.kernel, importc: "EnumResourceLanguagesW".}

proc BeginUpdateResourceW*(pFileName: LPCWSTR,
  bDeleteExistingResources: BOOL): HANDLE
  {.kernel, importc: "BeginUpdateResourceW".}

proc UpdateResourceW*(hUpdate: HANDLE, lpType, lpName: LPCWSTR,
  wLanguage: WORD, lpData: LPVOID, cb: DWORD): BOOL
  {.kernel, importc: "UpdateResourceW".}

proc EndUpdateResourceW*(hUpdate: HANDLE, fDiscard: BOOL): BOOL
  {.kernel, importc: "EndUpdateResourceW".}


# ============================================================
# Системная информация
# ============================================================

proc GetSystemInfo*(lpSystemInfo: ptr SYSTEM_INFO)
  {.kernel, importc: "GetSystemInfo".}

proc GetNativeSystemInfo*(lpSystemInfo: ptr SYSTEM_INFO)
  {.kernel, importc: "GetNativeSystemInfo".}

proc GetSystemTimeAsFileTime*(lpSystemTimeAsFileTime: ptr FILETIME)
  {.kernel, importc: "GetSystemTimeAsFileTime".}

proc GetSystemTime*(lpSystemTime: ptr SYSTEMTIME)
  {.kernel, importc: "GetSystemTime".}

proc SetSystemTime*(lpSystemTime: ptr SYSTEMTIME): BOOL
  {.kernel, importc: "SetSystemTime".}

proc GetLocalTime*(lpSystemTime: ptr SYSTEMTIME)
  {.kernel, importc: "GetLocalTime".}

proc SetLocalTime*(lpSystemTime: ptr SYSTEMTIME): BOOL
  {.kernel, importc: "SetLocalTime".}

proc SystemTimeToFileTime*(lpSystemTime: ptr SYSTEMTIME,
  lpFileTime: ptr FILETIME): BOOL
  {.kernel, importc: "SystemTimeToFileTime".}

proc FileTimeToSystemTime*(lpFileTime: ptr FILETIME,
  lpSystemTime: ptr SYSTEMTIME): BOOL
  {.kernel, importc: "FileTimeToSystemTime".}

proc FileTimeToLocalFileTime*(lpFileTime: ptr FILETIME,
  lpLocalFileTime: ptr FILETIME): BOOL
  {.kernel, importc: "FileTimeToLocalFileTime".}

proc LocalFileTimeToFileTime*(lpLocalFileTime: ptr FILETIME,
  lpFileTime: ptr FILETIME): BOOL
  {.kernel, importc: "LocalFileTimeToFileTime".}

proc CompareFileTime*(lpFileTime1, lpFileTime2: ptr FILETIME): LONG
  {.kernel, importc: "CompareFileTime".}

proc GetTimeZoneInformation*(
  lpTimeZoneInformation: ptr TIME_ZONE_INFORMATION): DWORD
  {.kernel, importc: "GetTimeZoneInformation".}

proc SetTimeZoneInformation*(
  lpTimeZoneInformation: ptr TIME_ZONE_INFORMATION): BOOL
  {.kernel, importc: "SetTimeZoneInformation".}

proc GetTimeZoneInformationForYear*(wYear: USHORT,
  pdtzi: pointer, ptzi: ptr TIME_ZONE_INFORMATION): BOOL
  {.kernel, importc: "GetTimeZoneInformationForYear".}

proc SystemTimeToTzSpecificLocalTime*(
  lpTimeZoneInformation: ptr TIME_ZONE_INFORMATION,
  lpUniversalTime: ptr SYSTEMTIME,
  lpLocalTime: ptr SYSTEMTIME): BOOL
  {.kernel, importc: "SystemTimeToTzSpecificLocalTime".}

proc TzSpecificLocalTimeToSystemTime*(
  lpTimeZoneInformation: ptr TIME_ZONE_INFORMATION,
  lpLocalTime: ptr SYSTEMTIME,
  lpUniversalTime: ptr SYSTEMTIME): BOOL
  {.kernel, importc: "TzSpecificLocalTimeToSystemTime".}

proc GetTickCount*(): DWORD
  {.kernel, importc: "GetTickCount".}

proc GetTickCount64*(): ULONGLONG
  {.kernel, importc: "GetTickCount64".}

proc QueryPerformanceCounter*(lpPerformanceCount: ptr LARGE_INTEGER): BOOL
  {.kernel, importc: "QueryPerformanceCounter".}

proc QueryPerformanceFrequency*(lpFrequency: ptr LARGE_INTEGER): BOOL
  {.kernel, importc: "QueryPerformanceFrequency".}

proc GetSystemTimePreciseAsFileTime*(
  lpSystemTimeAsFileTime: ptr FILETIME)
  {.kernel, importc: "GetSystemTimePreciseAsFileTime".}

proc GetComputerNameW*(lpBuffer: LPWSTR, nSize: ptr DWORD): BOOL
  {.kernel, importc: "GetComputerNameW".}

proc SetComputerNameW*(lpComputerName: LPCWSTR): BOOL
  {.kernel, importc: "SetComputerNameW".}

proc GetComputerNameExW*(NameType: COMPUTER_NAME_FORMAT,
  lpBuffer: LPWSTR, nSize: ptr DWORD): BOOL
  {.kernel, importc: "GetComputerNameExW".}

proc GetUserNameW*(lpBuffer: LPWSTR, pcbBuffer: ptr DWORD): BOOL
  {.stdcall, dynlib: "advapi32", importc: "GetUserNameW".}

proc GetVersionExW*(lpVersionInformation: ptr OSVERSIONINFOEXW): BOOL
  {.kernel, importc: "GetVersionExW".}

proc VerifyVersionInfoW*(lpVersionInformation: ptr OSVERSIONINFOEXW,
  dwTypeMask: DWORD, dwlConditionMask: DWORDLONG): BOOL
  {.kernel, importc: "VerifyVersionInfoW".}

proc VerSetConditionMask*(ConditionMask: ULONGLONG,
  TypeMask: DWORD, Condition: BYTE): ULONGLONG
  {.kernel, importc: "VerSetConditionMask".}

proc RtlGetVersion*(lpVersionInformation: ptr OSVERSIONINFOEXW): NTSTATUS
  {.ntapi, importc: "RtlGetVersion".}

proc GetLargePageMinimum*(): SIZE_T
  {.kernel, importc: "GetLargePageMinimum".}

proc GetActiveProcessorCount*(GroupNumber: WORD): DWORD
  {.kernel, importc: "GetActiveProcessorCount".}

proc GetMaximumProcessorCount*(GroupNumber: WORD): DWORD
  {.kernel, importc: "GetMaximumProcessorCount".}

proc GetNumaHighestNodeNumber*(HighestNodeNumber: ptr ULONG): BOOL
  {.kernel, importc: "GetNumaHighestNodeNumber".}

proc IsProcessorFeaturePresent*(ProcessorFeature: DWORD): BOOL
  {.kernel, importc: "IsProcessorFeaturePresent".}


# ============================================================
# Обработка ошибок
# ============================================================

proc GetLastError*(): DWORD
  {.kernel, importc: "GetLastError".}

proc SetLastError*(dwErrCode: DWORD)
  {.kernel, importc: "SetLastError".}

proc SetLastErrorEx*(dwErrCode: DWORD, dwType: DWORD)
  {.kernel, importc: "SetLastErrorEx".}

proc FormatMessageW*(dwFlags: DWORD, lpSource: LPCVOID,
  dwMessageId: DWORD, dwLanguageId: DWORD,
  lpBuffer: LPWSTR, nSize: DWORD,
  Arguments: pointer): DWORD
  {.kernel, importc: "FormatMessageW".}

proc RaiseException*(dwExceptionCode: DWORD,
  dwExceptionFlags: DWORD, nNumberOfArguments: DWORD,
  lpArguments: ptr ULONG_PTR)
  {.kernel, importc: "RaiseException".}

proc RaiseFailFastException*(pExceptionRecord: pointer,
  pContextRecord: pointer, dwFlags: DWORD)
  {.kernel, importc: "RaiseFailFastException".}

proc SetUnhandledExceptionFilter*(
  lpTopLevelExceptionFilter: LPTOP_LEVEL_EXCEPTION_FILTER):
  LPTOP_LEVEL_EXCEPTION_FILTER
  {.kernel, importc: "SetUnhandledExceptionFilter".}

proc UnhandledExceptionFilter*(ExceptionInfo: ptr EXCEPTION_POINTERS): LONG
  {.kernel, importc: "UnhandledExceptionFilter".}

proc AddVectoredExceptionHandler*(First: ULONG,
  Handler: PVECTORED_EXCEPTION_HANDLER): PVOID
  {.kernel, importc: "AddVectoredExceptionHandler".}

proc RemoveVectoredExceptionHandler*(Handle: PVOID): ULONG
  {.kernel, importc: "RemoveVectoredExceptionHandler".}

proc AddVectoredContinueHandler*(FirstHandler: ULONG,
  VectoredHandler: PVECTORED_EXCEPTION_HANDLER): PVOID
  {.kernel, importc: "AddVectoredContinueHandler".}

proc RemoveVectoredContinueHandler*(Handle: PVOID): ULONG
  {.kernel, importc: "RemoveVectoredContinueHandler".}


# ============================================================
# Локализация и кодировки
# ============================================================

proc MultiByteToWideChar*(CodePage: UINT, dwFlags: DWORD,
  lpMultiByteStr: cstring, cbMultiByte: INT,
  lpWideCharStr: LPWSTR, cchWideChar: INT): INT
  {.kernel, importc: "MultiByteToWideChar".}

proc WideCharToMultiByte*(CodePage: UINT, dwFlags: DWORD,
  lpWideCharStr: LPCWSTR, cchWideChar: INT,
  lpMultiByteStr: cstring, cbMultiByte: INT,
  lpDefaultChar: cstring, lpUsedDefaultChar: ptr BOOL): INT
  {.kernel, importc: "WideCharToMultiByte".}

proc CompareStringW*(Locale: LCID, dwCmpFlags: DWORD,
  lpString1: LPCWSTR, cchCount1: INT,
  lpString2: LPCWSTR, cchCount2: INT): INT
  {.kernel, importc: "CompareStringW".}

proc CompareStringEx*(lpLocaleName: LPCWSTR, dwCmpFlags: DWORD,
  lpString1: LPCWSTR, cchCount1: INT,
  lpString2: LPCWSTR, cchCount2: INT,
  lpVersionInformation: pointer, lpReserved: LPVOID,
  lParam: LPARAM): INT
  {.kernel, importc: "CompareStringEx".}

proc CompareStringOrdinal*(lpString1: LPCWSTR, cchCount1: INT,
  lpString2: LPCWSTR, cchCount2: INT,
  bIgnoreCase: BOOL): INT
  {.kernel, importc: "CompareStringOrdinal".}

proc LCMapStringW*(Locale: LCID, dwMapFlags: DWORD,
  lpSrcStr: LPCWSTR, cchSrc: INT,
  lpDestStr: LPWSTR, cchDest: INT): INT
  {.kernel, importc: "LCMapStringW".}

proc LCMapStringEx*(lpLocaleName: LPCWSTR, dwMapFlags: DWORD,
  lpSrcStr: LPCWSTR, cchSrc: INT, lpDestStr: LPWSTR, cchDest: INT,
  lpVersionInformation: pointer, lpReserved: LPVOID,
  sortHandle: LPARAM): INT
  {.kernel, importc: "LCMapStringEx".}

proc GetLocaleInfoW*(Locale: LCID, LCType: LCTYPE,
  lpLCData: LPWSTR, cchData: INT): INT
  {.kernel, importc: "GetLocaleInfoW".}

proc GetLocaleInfoEx*(lpLocaleName: LPCWSTR, LCType: LCTYPE,
  lpLCData: LPWSTR, cchData: INT): INT
  {.kernel, importc: "GetLocaleInfoEx".}

proc GetUserDefaultLCID*(): LCID
  {.kernel, importc: "GetUserDefaultLCID".}

proc GetSystemDefaultLCID*(): LCID
  {.kernel, importc: "GetSystemDefaultLCID".}

proc GetUserDefaultLangID*(): LANGID
  {.kernel, importc: "GetUserDefaultLangID".}

proc GetSystemDefaultLangID*(): LANGID
  {.kernel, importc: "GetSystemDefaultLangID".}

proc GetUserDefaultLocaleName*(lpLocaleName: LPWSTR,
  cchLocaleName: INT): INT
  {.kernel, importc: "GetUserDefaultLocaleName".}

proc GetSystemDefaultLocaleName*(lpLocaleName: LPWSTR,
  cchLocaleName: INT): INT
  {.kernel, importc: "GetSystemDefaultLocaleName".}

proc IsValidCodePage*(CodePage: UINT): BOOL
  {.kernel, importc: "IsValidCodePage".}

proc GetACP*(): UINT
  {.kernel, importc: "GetACP".}

proc GetOEMCP*(): UINT
  {.kernel, importc: "GetOEMCP".}

proc GetCPInfo*(CodePage: UINT, lpCPInfo: ptr CPINFO): BOOL
  {.kernel, importc: "GetCPInfo".}

proc GetCPInfoExW*(CodePage: UINT, dwFlags: DWORD,
  lpCPInfoEx: ptr CPINFOEXW): BOOL
  {.kernel, importc: "GetCPInfoExW".}

proc IsDBCSLeadByte*(TestChar: BYTE): BOOL
  {.kernel, importc: "IsDBCSLeadByte".}

proc CharUpperW*(lpsz: LPWSTR): LPWSTR
  {.stdcall, dynlib: "user32", importc: "CharUpperW".}

proc CharLowerW*(lpsz: LPWSTR): LPWSTR
  {.stdcall, dynlib: "user32", importc: "CharLowerW".}


# ============================================================
# Работа со строками (kernel32)
# ============================================================

proc lstrlenW*(lpString: LPCWSTR): INT
  {.kernel, importc: "lstrlenW".}

proc lstrcpyW*(lpString1: LPWSTR, lpString2: LPCWSTR): LPWSTR
  {.kernel, importc: "lstrcpyW".}

proc lstrcpynW*(lpString1: LPWSTR, lpString2: LPCWSTR, iMaxLength: INT): LPWSTR
  {.kernel, importc: "lstrcpynW".}

proc lstrcatW*(lpString1: LPWSTR, lpString2: LPCWSTR): LPWSTR
  {.kernel, importc: "lstrcatW".}

proc lstrcmpW*(lpString1, lpString2: LPCWSTR): INT
  {.kernel, importc: "lstrcmpW".}

proc lstrcmpiW*(lpString1, lpString2: LPCWSTR): INT
  {.kernel, importc: "lstrcmpiW".}


# ============================================================
# Консоль
# ============================================================

proc AllocConsole*(): BOOL
  {.kernel, importc: "AllocConsole".}

proc FreeConsole*(): BOOL
  {.kernel, importc: "FreeConsole".}

proc AttachConsole*(dwProcessId: DWORD): BOOL
  {.kernel, importc: "AttachConsole".}

proc GetConsoleWindow*(): HWND
  {.kernel, importc: "GetConsoleWindow".}

proc GetStdHandle*(nStdHandle: DWORD): HANDLE
  {.kernel, importc: "GetStdHandle".}

proc SetStdHandle*(nStdHandle: DWORD, hHandle: HANDLE): BOOL
  {.kernel, importc: "SetStdHandle".}

proc ReadConsoleW*(hConsoleInput: HANDLE, lpBuffer: LPVOID,
  nNumberOfCharsToRead: DWORD, lpNumberOfCharsRead: ptr DWORD,
  pInputControl: LPVOID): BOOL
  {.kernel, importc: "ReadConsoleW".}

proc WriteConsoleW*(hConsoleOutput: HANDLE, lpBuffer: LPCVOID,
  nNumberOfCharsToWrite: DWORD, lpNumberOfCharsWritten: ptr DWORD,
  lpReserved: LPVOID): BOOL
  {.kernel, importc: "WriteConsoleW".}

proc GetConsoleMode*(hConsoleHandle: HANDLE,
  lpMode: ptr DWORD): BOOL
  {.kernel, importc: "GetConsoleMode".}

proc SetConsoleMode*(hConsoleHandle: HANDLE, dwMode: DWORD): BOOL
  {.kernel, importc: "SetConsoleMode".}

proc GetConsoleScreenBufferInfo*(hConsoleOutput: HANDLE,
  lpConsoleScreenBufferInfo: ptr CONSOLE_SCREEN_BUFFER_INFO): BOOL
  {.kernel, importc: "GetConsoleScreenBufferInfo".}

proc GetConsoleScreenBufferInfoEx*(hConsoleOutput: HANDLE,
  lpConsoleScreenBufferInfoEx: ptr CONSOLE_SCREEN_BUFFER_INFOEX): BOOL
  {.kernel, importc: "GetConsoleScreenBufferInfoEx".}

proc SetConsoleScreenBufferSize*(hConsoleOutput: HANDLE,
  dwSize: COORD): BOOL
  {.kernel, importc: "SetConsoleScreenBufferSize".}

proc SetConsoleCursorPosition*(hConsoleOutput: HANDLE,
  dwCursorPosition: COORD): BOOL
  {.kernel, importc: "SetConsoleCursorPosition".}

proc GetConsoleCursorInfo*(hConsoleOutput: HANDLE,
  lpConsoleCursorInfo: ptr CONSOLE_CURSOR_INFO): BOOL
  {.kernel, importc: "GetConsoleCursorInfo".}

proc SetConsoleCursorInfo*(hConsoleOutput: HANDLE,
  lpConsoleCursorInfo: ptr CONSOLE_CURSOR_INFO): BOOL
  {.kernel, importc: "SetConsoleCursorInfo".}

proc SetConsoleTextAttribute*(hConsoleOutput: HANDLE,
  wAttributes: WORD): BOOL
  {.kernel, importc: "SetConsoleTextAttribute".}

proc SetConsoleTitleW*(lpConsoleTitle: LPCWSTR): BOOL
  {.kernel, importc: "SetConsoleTitleW".}

proc GetConsoleTitleW*(lpConsoleTitle: LPWSTR, nSize: DWORD): DWORD
  {.kernel, importc: "GetConsoleTitleW".}

proc SetConsoleCP*(wCodePageID: UINT): BOOL
  {.kernel, importc: "SetConsoleCP".}

proc GetConsoleCP*(): UINT
  {.kernel, importc: "GetConsoleCP".}

proc SetConsoleOutputCP*(wCodePageID: UINT): BOOL
  {.kernel, importc: "SetConsoleOutputCP".}

proc GetConsoleOutputCP*(): UINT
  {.kernel, importc: "GetConsoleOutputCP".}

proc FillConsoleOutputCharacterW*(hConsoleOutput: HANDLE,
  cCharacter: WCHAR, nLength: DWORD, dwWriteCoord: COORD,
  lpNumberOfCharsWritten: ptr DWORD): BOOL
  {.kernel, importc: "FillConsoleOutputCharacterW".}

proc FillConsoleOutputAttribute*(hConsoleOutput: HANDLE,
  wAttribute: WORD, nLength: DWORD, dwWriteCoord: COORD,
  lpNumberOfAttrsWritten: ptr DWORD): BOOL
  {.kernel, importc: "FillConsoleOutputAttribute".}

proc ScrollConsoleScreenBufferW*(hConsoleOutput: HANDLE,
  lpScrollRectangle: ptr SMALL_RECT,
  lpClipRectangle: ptr SMALL_RECT,
  dwDestinationOrigin: COORD,
  lpFill: ptr CHAR_INFO): BOOL
  {.kernel, importc: "ScrollConsoleScreenBufferW".}

proc ReadConsoleInputW*(hConsoleInput: HANDLE,
  lpBuffer: ptr INPUT_RECORD,
  nLength: DWORD, lpNumberOfEventsRead: ptr DWORD): BOOL
  {.kernel, importc: "ReadConsoleInputW".}

proc PeekConsoleInputW*(hConsoleInput: HANDLE,
  lpBuffer: ptr INPUT_RECORD, nLength: DWORD,
  lpNumberOfEventsRead: ptr DWORD): BOOL
  {.kernel, importc: "PeekConsoleInputW".}

proc WriteConsoleInputW*(hConsoleInput: HANDLE,
  lpBuffer: ptr INPUT_RECORD, nLength: DWORD,
  lpNumberOfEventsWritten: ptr DWORD): BOOL
  {.kernel, importc: "WriteConsoleInputW".}

proc GetNumberOfConsoleInputEvents*(hConsoleInput: HANDLE,
  lpNumberOfEvents: ptr DWORD): BOOL
  {.kernel, importc: "GetNumberOfConsoleInputEvents".}

proc FlushConsoleInputBuffer*(hConsoleInput: HANDLE): BOOL
  {.kernel, importc: "FlushConsoleInputBuffer".}

proc SetConsoleCtrlHandler*(HandlerRoutine: PHANDLER_ROUTINE,
  Add: BOOL): BOOL
  {.kernel, importc: "SetConsoleCtrlHandler".}

proc GenerateConsoleCtrlEvent*(dwCtrlEvent: DWORD,
  dwProcessGroupId: DWORD): BOOL
  {.kernel, importc: "GenerateConsoleCtrlEvent".}


# ============================================================
# Отладка
# ============================================================

proc IsDebuggerPresent*(): BOOL
  {.kernel, importc: "IsDebuggerPresent".}

proc CheckRemoteDebuggerPresent*(hProcess: HANDLE,
  pbDebuggerPresent: ptr BOOL): BOOL
  {.kernel, importc: "CheckRemoteDebuggerPresent".}

proc OutputDebugStringW*(lpOutputString: LPCWSTR)
  {.kernel, importc: "OutputDebugStringW".}

proc DebugBreak*()
  {.kernel, importc: "DebugBreak".}

proc DebugBreakProcess*(Process: HANDLE): BOOL
  {.kernel, importc: "DebugBreakProcess".}

proc DebugActiveProcess*(dwProcessId: DWORD): BOOL
  {.kernel, importc: "DebugActiveProcess".}

proc DebugActiveProcessStop*(dwProcessId: DWORD): BOOL
  {.kernel, importc: "DebugActiveProcessStop".}

proc WaitForDebugEvent*(lpDebugEvent: ptr DEBUG_EVENT,
  dwMilliseconds: DWORD): BOOL
  {.kernel, importc: "WaitForDebugEvent".}

proc ContinueDebugEvent*(dwProcessId, dwThreadId: DWORD,
  dwContinueStatus: DWORD): BOOL
  {.kernel, importc: "ContinueDebugEvent".}


# ============================================================
# Объекты ядра / Security
# ============================================================

proc GetKernelObjectSecurity*(Handle: HANDLE,
  RequestedInformation: SECURITY_INFORMATION,
  pSecurityDescriptor: PSECURITY_DESCRIPTOR,
  nLength: DWORD, lpnLengthNeeded: ptr DWORD): BOOL
  {.kernel, importc: "GetKernelObjectSecurity".}

proc SetKernelObjectSecurity*(Handle: HANDLE,
  SecurityInformation: SECURITY_INFORMATION,
  SecurityDescriptor: PSECURITY_DESCRIPTOR): BOOL
  {.kernel, importc: "SetKernelObjectSecurity".}

proc InitializeSecurityDescriptor*(
  pSecurityDescriptor: PSECURITY_DESCRIPTOR,
  dwRevision: DWORD): BOOL
  {.stdcall, dynlib: "advapi32", importc: "InitializeSecurityDescriptor".}

proc IsValidSecurityDescriptor*(
  pSecurityDescriptor: PSECURITY_DESCRIPTOR): BOOL
  {.stdcall, dynlib: "advapi32", importc: "IsValidSecurityDescriptor".}


# ============================================================
# Волокна (Fibers)
# ============================================================

proc ConvertThreadToFiber*(lpParameter: LPVOID): LPVOID
  {.kernel, importc: "ConvertThreadToFiber".}

proc ConvertThreadToFiberEx*(lpParameter: LPVOID, dwFlags: DWORD): LPVOID
  {.kernel, importc: "ConvertThreadToFiberEx".}

proc ConvertFiberToThread*(): BOOL
  {.kernel, importc: "ConvertFiberToThread".}

proc CreateFiber*(dwStackSize: SIZE_T,
  lpStartAddress: PFIBER_START_ROUTINE,
  lpParameter: LPVOID): LPVOID
  {.kernel, importc: "CreateFiber".}

proc CreateFiberEx*(dwStackCommitSize, dwStackReserveSize: SIZE_T,
  dwFlags: DWORD, lpStartAddress: PFIBER_START_ROUTINE,
  lpParameter: LPVOID): LPVOID
  {.kernel, importc: "CreateFiberEx".}

proc DeleteFiber*(lpFiber: LPVOID)
  {.kernel, importc: "DeleteFiber".}

proc SwitchToFiber*(lpFiber: LPVOID)
  {.kernel, importc: "SwitchToFiber".}

proc GetCurrentFiber*(): LPVOID
  {.kernel, importc: "GetCurrentFiber".}

proc GetFiberData*(): LPVOID
  {.kernel, importc: "GetFiberData".}


# ============================================================
# ntdll — низкоуровневые функции NT
# ============================================================

proc NtClose*(Handle: HANDLE): NTSTATUS
  {.ntapi, importc: "NtClose".}

proc NtQuerySystemInformation*(
  SystemInformationClass: SYSTEM_INFORMATION_CLASS,
  SystemInformation: PVOID,
  SystemInformationLength: ULONG,
  ReturnLength: ptr ULONG): NTSTATUS
  {.ntapi, importc: "NtQuerySystemInformation".}

proc NtQueryInformationProcess*(ProcessHandle: HANDLE,
  ProcessInformationClass: PROCESSINFOCLASS,
  ProcessInformation: PVOID,
  ProcessInformationLength: ULONG,
  ReturnLength: ptr ULONG): NTSTATUS
  {.ntapi, importc: "NtQueryInformationProcess".}

proc NtSetInformationProcess*(ProcessHandle: HANDLE,
  ProcessInformationClass: PROCESSINFOCLASS,
  ProcessInformation: PVOID,
  ProcessInformationLength: ULONG): NTSTATUS
  {.ntapi, importc: "NtSetInformationProcess".}

proc NtQueryInformationThread*(ThreadHandle: HANDLE,
  ThreadInformationClass: THREADINFOCLASS,
  ThreadInformation: PVOID,
  ThreadInformationLength: ULONG,
  ReturnLength: ptr ULONG): NTSTATUS
  {.ntapi, importc: "NtQueryInformationThread".}

proc NtSuspendProcess*(ProcessHandle: HANDLE): NTSTATUS
  {.ntapi, importc: "NtSuspendProcess".}

proc NtResumeProcess*(ProcessHandle: HANDLE): NTSTATUS
  {.ntapi, importc: "NtResumeProcess".}

proc NtAllocateVirtualMemory*(ProcessHandle: HANDLE,
  BaseAddress: ptr PVOID, ZeroBits: ULONG_PTR,
  RegionSize: ptr SIZE_T, AllocationType: ULONG,
  Protect: ULONG): NTSTATUS
  {.ntapi, importc: "NtAllocateVirtualMemory".}

proc NtFreeVirtualMemory*(ProcessHandle: HANDLE,
  BaseAddress: ptr PVOID, RegionSize: ptr SIZE_T,
  FreeType: ULONG): NTSTATUS
  {.ntapi, importc: "NtFreeVirtualMemory".}

proc NtReadVirtualMemory*(ProcessHandle: HANDLE,
  BaseAddress: PVOID, Buffer: PVOID,
  BufferSize: SIZE_T, NumberOfBytesRead: ptr SIZE_T): NTSTATUS
  {.ntapi, importc: "NtReadVirtualMemory".}

proc NtWriteVirtualMemory*(ProcessHandle: HANDLE,
  BaseAddress: PVOID, Buffer: PVOID,
  BufferSize: SIZE_T, NumberOfBytesWritten: ptr SIZE_T): NTSTATUS
  {.ntapi, importc: "NtWriteVirtualMemory".}

proc NtDelayExecution*(Alertable: BOOL,
  DelayInterval: ptr LARGE_INTEGER): NTSTATUS
  {.ntapi, importc: "NtDelayExecution".}

proc NtQueryPerformanceCounter*(
  PerformanceCounter: ptr LARGE_INTEGER,
  PerformanceFrequency: ptr LARGE_INTEGER): NTSTATUS
  {.ntapi, importc: "NtQueryPerformanceCounter".}

proc RtlAdjustPrivilege*(Privilege: ULONG, Enable: BOOL,
  CurrentThread: BOOL, Enabled: ptr BOOL): NTSTATUS
  {.ntapi, importc: "RtlAdjustPrivilege".}

proc RtlNtStatusToDosError*(Status: NTSTATUS): ULONG
  {.ntapi, importc: "RtlNtStatusToDosError".}

proc RtlWow64EnableFsRedirectionEx*(Wow64FsEnableRedirection: PVOID,
  OldFsRedirectionLevel: ptr PVOID): NTSTATUS
  {.ntapi, importc: "RtlWow64EnableFsRedirectionEx".}
