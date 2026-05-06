# =============================================================================
# libWinSock.nim
# Максимально полная обёртка Winsock2 / WS2_32 для Nim
# Покрывает: winsock2.h, ws2tcpip.h, mswsock.h, ws2def.h
# Целевые ОС: Windows 10 / Windows 11
# =============================================================================
#
# Использование:
#   import libWinSock
#   var wsa: WsaData
#   discard wsaStartup(MAKEWORD(2, 2), addr wsa)
#
# Линковка (в .nimble или вызове компилятора):
#   --passL:"-lws2_32 -lmswsock"
# =============================================================================

import winTypes  # Общие типы: HANDLE, DWORD, GUID, WCHAR, HWND и т.д.

# Подключение библиотек
{.passL: "-lws2_32".}
{.passL: "-lmswsock".}

const
  ws2Dll*  = "ws2_32.dll"
  mswsDll* = "mswsock.dll"

{.pragma: ws2,  importc, dynlib: ws2Dll,  stdcall.}
{.pragma: mwsk, importc, dynlib: mswsDll, stdcall.}

# =============================================================================
# РАЗДЕЛ 1: Инициализация и деинициализация
# =============================================================================

proc wsaStartup*(wVersionRequested: uint16; lpWSAData: ptr WsaData): cint
  {.ws2, importc: "WSAStartup".}
  ## Инициализирует Winsock. Обязательный первый вызов.

proc wsaCleanup*(): cint
  {.ws2, importc: "WSACleanup".}
  ## Завершает работу Winsock. Освобождает ресурсы WSA.

# =============================================================================
# РАЗДЕЛ 2: Создание сокетов
# =============================================================================

proc socket*(af: cint; `type`: cint; protocol: cint): SOCKET
  {.ws2, importc: "socket".}
  ## Создаёт сокет. af: AF_INET/AF_INET6; type: SOCK_STREAM/SOCK_DGRAM/SOCK_RAW.

proc wsaSocketA*(af, `type`, protocol: cint; lpProtocolInfo: ptr WsaProtocolInfo;
                 g: uint32; dwFlags: uint32): SOCKET
  {.ws2, importc: "WSASocketA".}

proc wsaSocketW*(af, `type`, protocol: cint; lpProtocolInfo: ptr WsaProtocolInfo;
                 g: uint32; dwFlags: uint32): SOCKET
  {.ws2, importc: "WSASocketW".}

proc wsaSocket*(af, `type`, protocol: cint; lpProtocolInfo: ptr WsaProtocolInfo;
                g: uint32; dwFlags: uint32): SOCKET
  {.ws2, importc: "WSASocketW".}
  ## Расширенное создание сокета. dwFlags: WSA_FLAG_OVERLAPPED и др.

proc closesocket*(s: SOCKET): cint
  {.ws2, importc: "closesocket".}
  ## Закрывает сокет.

# =============================================================================
# РАЗДЕЛ 3: Привязка и прослушивание (сервер)
# =============================================================================

proc bindSock*(s: SOCKET; name: ptr Sockaddr; namelen: cint): cint
  {.ws2, importc: "bind".}
  ## Привязывает сокет к локальному адресу. Переименовано (конфликт с bind Nim).

proc listen*(s: SOCKET; backlog: cint): cint
  {.ws2, importc: "listen".}
  ## Переводит сокет в режим прослушивания. backlog: длина очереди.

proc accept*(s: SOCKET; `addr`: ptr Sockaddr; addrlen: ptr cint): SOCKET
  {.ws2, importc: "accept".}
  ## Принимает входящее соединение, возвращает новый сокет.

proc wsaAccept*(s: SOCKET; `addr`: ptr Sockaddr; addrlen: ptr cint;
                lpfnCondition: pointer; dwCallbackData: uint): SOCKET
  {.ws2, importc: "WSAAccept".}
  ## Расширенный accept с поддержкой условной функции и QOS.

# =============================================================================
# РАЗДЕЛ 4: Установка соединения (клиент)
# =============================================================================

proc connect*(s: SOCKET; name: ptr Sockaddr; namelen: cint): cint
  {.ws2, importc: "connect".}
  ## Устанавливает соединение с удалённым адресом.

proc wsaConnect*(s: SOCKET; name: ptr Sockaddr; namelen: cint;
                 lpCallerData, lpCalleeData: ptr WsaBuf;
                 lpSQOS, lpGQOS: ptr QosStruct): cint
  {.ws2, importc: "WSAConnect".}
  ## Расширенный connect с поддержкой QOS и данных соединения.

proc wsaConnectByNameA*(s: SOCKET; nodeName, serviceName: cstring;
                        localAddressLength: ptr uint32; localAddress: ptr Sockaddr;
                        remoteAddressLength: ptr uint32; remoteAddress: ptr Sockaddr;
                        timeout: ptr Timeval; reserved: pointer): bool
  {.ws2, importc: "WSAConnectByNameA".}

proc wsaConnectByNameW*(s: SOCKET; nodeName, serviceName: WideCString;
                        localAddressLength: ptr uint32; localAddress: ptr Sockaddr;
                        remoteAddressLength: ptr uint32; remoteAddress: ptr Sockaddr;
                        timeout: ptr Timeval; reserved: pointer): bool
  {.ws2, importc: "WSAConnectByNameW".}

proc wsaConnectByName*(s: SOCKET; nodeName, serviceName: WideCString;
                       localAddressLength: ptr uint32; localAddress: ptr Sockaddr;
                       remoteAddressLength: ptr uint32; remoteAddress: ptr Sockaddr;
                       timeout: ptr Timeval; reserved: pointer): bool
  {.ws2, importc: "WSAConnectByNameW".}
  ## Подключение по имени хоста без предварительного getaddrinfo.

proc wsaConnectByList*(s: SOCKET; socketAddressList: ptr pointer;
                       localAddressLength: ptr uint32; localAddress: ptr Sockaddr;
                       remoteAddressLength: ptr uint32; remoteAddress: ptr Sockaddr;
                       timeout: ptr Timeval; reserved: pointer): bool
  {.ws2, importc: "WSAConnectByList".}

# =============================================================================
# РАЗДЕЛ 5: Отправка данных
# =============================================================================

proc send*(s: SOCKET; buf: cstring; len: cint; flags: cint): cint
  {.ws2, importc: "send".}
  ## Отправляет данные через потоковый сокет.

proc sendto*(s: SOCKET; buf: cstring; len: cint; flags: cint;
             to: ptr Sockaddr; tolen: cint): cint
  {.ws2, importc: "sendto".}
  ## Отправляет датаграмму на указанный адрес.

proc wsaSend*(s: SOCKET; lpBuffers: ptr WsaBuf; dwBufferCount: uint32;
              lpNumberOfBytesSent: ptr uint32; dwFlags: uint32;
              lpOverlapped: ptr WsaOverlapped;
              lpCompletionRoutine: WsaCompletionRoutine): cint
  {.ws2, importc: "WSASend".}
  ## Расширенная отправка: scatter/gather + overlapped I/O.

proc wsaSendTo*(s: SOCKET; lpBuffers: ptr WsaBuf; dwBufferCount: uint32;
                lpNumberOfBytesSent: ptr uint32; dwFlags: uint32;
                lpTo: ptr Sockaddr; iTolen: cint;
                lpOverlapped: ptr WsaOverlapped;
                lpCompletionRoutine: WsaCompletionRoutine): cint
  {.ws2, importc: "WSASendTo".}
  ## Расширенная отправка датаграмм с overlapped I/O.

proc wsaSendMsg*(s: SOCKET; lpMsg: ptr WsaMsg; dwFlags: uint32;
                 lpNumberOfBytesSent: ptr uint32;
                 lpOverlapped: ptr WsaOverlapped;
                 lpCompletionRoutine: WsaCompletionRoutine): cint
  {.ws2, importc: "WSASendMsg".}
  ## Отправка с ancillary data (IP_PKTINFO и т.д.).

proc wsaSendDisconnect*(s: SOCKET; lpOutboundDisconnectData: ptr WsaBuf): cint
  {.ws2, importc: "WSASendDisconnect".}

# =============================================================================
# РАЗДЕЛ 6: Приём данных
# =============================================================================

proc recv*(s: SOCKET; buf: cstring; len: cint; flags: cint): cint
  {.ws2, importc: "recv".}
  ## Принимает данные из сокета.

proc recvfrom*(s: SOCKET; buf: cstring; len: cint; flags: cint;
               `from`: ptr Sockaddr; fromlen: ptr cint): cint
  {.ws2, importc: "recvfrom".}
  ## Принимает датаграмму, сохраняя адрес источника.

proc wsaRecv*(s: SOCKET; lpBuffers: ptr WsaBuf; dwBufferCount: uint32;
              lpNumberOfBytesRecvd: ptr uint32; lpFlags: ptr uint32;
              lpOverlapped: ptr WsaOverlapped;
              lpCompletionRoutine: WsaCompletionRoutine): cint
  {.ws2, importc: "WSARecv".}
  ## Расширенный приём: scatter/gather + overlapped I/O.

proc wsaRecvFrom*(s: SOCKET; lpBuffers: ptr WsaBuf; dwBufferCount: uint32;
                  lpNumberOfBytesRecvd: ptr uint32; lpFlags: ptr uint32;
                  lpFrom: ptr Sockaddr; lpFromlen: ptr cint;
                  lpOverlapped: ptr WsaOverlapped;
                  lpCompletionRoutine: WsaCompletionRoutine): cint
  {.ws2, importc: "WSARecvFrom".}

proc wsaRecvDisconnect*(s: SOCKET; lpInboundDisconnectData: ptr WsaBuf): cint
  {.ws2, importc: "WSARecvDisconnect".}

# =============================================================================
# РАЗДЕЛ 7: Закрытие соединения
# =============================================================================

proc shutdown*(s: SOCKET; how: cint): cint
  {.ws2, importc: "shutdown".}
  ## SD_RECEIVE=0, SD_SEND=1, SD_BOTH=2.

# =============================================================================
# РАЗДЕЛ 8: Опции сокета
# =============================================================================

proc getsockopt*(s: SOCKET; level, optname: cint;
                 optval: cstring; optlen: ptr cint): cint
  {.ws2, importc: "getsockopt".}

proc setsockopt*(s: SOCKET; level, optname: cint;
                 optval: cstring; optlen: cint): cint
  {.ws2, importc: "setsockopt".}

proc getsockname*(s: SOCKET; name: ptr Sockaddr; namelen: ptr cint): cint
  {.ws2, importc: "getsockname".}
  ## Возвращает локальный адрес сокета.

proc getpeername*(s: SOCKET; name: ptr Sockaddr; namelen: ptr cint): cint
  {.ws2, importc: "getpeername".}
  ## Возвращает адрес удалённой стороны.

proc ioctlsocket*(s: SOCKET; cmd: int32; argp: ptr uint32): cint
  {.ws2, importc: "ioctlsocket".}
  ## Управляет параметрами сокета. FIONBIO=неблокирующий, FIONREAD=байт в буфере.

proc wsaIoctl*(s: SOCKET; dwIoControlCode: uint32;
               lpvInBuffer: pointer; cbInBuffer: uint32;
               lpvOutBuffer: pointer; cbOutBuffer: uint32;
               lpcbBytesReturned: ptr uint32;
               lpOverlapped: ptr WsaOverlapped;
               lpCompletionRoutine: WsaCompletionRoutine): cint
  {.ws2, importc: "WSAIoctl".}
  ## Расширенное управление сокетом (получение расширенных функций, SIO_*).

const
  FIONREAD* = 0x4004667F'u32  ## Байт доступно для чтения
  FIONBIO*  = 0x8004667E'u32  ## Неблокирующий режим
  FIOASYNC* = 0x8004667D'u32  ## Асинхронный режим
  SIOCATMARK* = 0x40047307'u32

# =============================================================================
# РАЗДЕЛ 9: Multiplexing
# =============================================================================

proc select*(nfds: cint; readfds, writefds, exceptfds: ptr FdSet;
             timeout: ptr Timeval): cint
  {.ws2, importc: "select".}
  ## Классический мультиплексор I/O.

type
  WsaPollFd* {.pure.} = object
    fd*:      SOCKET
    events*:  int16
    revents*: int16

const
  POLLRDNORM* = 0x0100'i16
  POLLRDBAND* = 0x0200'i16
  POLLIN*     = POLLRDNORM or POLLRDBAND
  POLLPRI*    = 0x0400'i16
  POLLWRNORM* = 0x0010'i16
  POLLOUT*    = POLLWRNORM
  POLLWRBAND* = 0x0020'i16
  POLLERR*    = 0x0001'i16
  POLLHUP*    = 0x0002'i16
  POLLNVAL*   = 0x0004'i16

proc wsaPoll*(fdarray: ptr WsaPollFd; fds: uint32; timeout: cint): cint
  {.ws2, importc: "WSAPoll".}
  ## Современный мультиплексор I/O (аналог POSIX poll).

# FD_SET операции (Nim-реализация)
proc fdIsSet*(fd: SOCKET; fds: ptr FdSet): bool =
  for i in 0 ..< fds.fd_count.int:
    if fds.fd_array[i] == fd: return true

proc fdSet*(fd: SOCKET; fds: var FdSet) =
  if fds.fd_count < FD_SETSIZE:
    fds.fd_array[fds.fd_count] = fd
    inc fds.fd_count

proc fdClr*(fd: SOCKET; fds: var FdSet) =
  for i in 0 ..< fds.fd_count.int:
    if fds.fd_array[i] == fd:
      fds.fd_count.dec
      fds.fd_array[i] = fds.fd_array[fds.fd_count]
      return

proc fdZero*(fds: var FdSet) = fds.fd_count = 0

# =============================================================================
# РАЗДЕЛ 10: Асинхронные события
# =============================================================================

proc wsaCreateEvent*(): WsaEvent
  {.ws2, importc: "WSACreateEvent".}

proc wsaCloseEvent*(hEvent: WsaEvent): bool
  {.ws2, importc: "WSACloseEvent".}

proc wsaSetEvent*(hEvent: WsaEvent): bool
  {.ws2, importc: "WSASetEvent".}

proc wsaResetEvent*(hEvent: WsaEvent): bool
  {.ws2, importc: "WSAResetEvent".}

proc wsaEventSelect*(s: SOCKET; hEventObject: WsaEvent;
                     lNetworkEvents: int32): cint
  {.ws2, importc: "WSAEventSelect".}
  ## Связывает событие с сетевыми событиями сокета (FD_READ, FD_WRITE и т.д.).

proc wsaEnumNetworkEvents*(s: SOCKET; hEventObject: WsaEvent;
                           lpNetworkEvents: ptr WsaNetworkEvents): cint
  {.ws2, importc: "WSAEnumNetworkEvents".}

proc wsaWaitForMultipleEvents*(cEvents: uint32; lphEvents: ptr WsaEvent;
                               fWaitAll: bool; dwTimeout: uint32;
                               fAlertable: bool): uint32
  {.ws2, importc: "WSAWaitForMultipleEvents".}

proc wsaAsyncSelect*(s: SOCKET; hWnd: HWND; wMsg: uint32;
                     lEvent: int32): cint
  {.ws2, importc: "WSAAsyncSelect".}
  ## Асинхронная модель на основе оконных сообщений.

# =============================================================================
# РАЗДЕЛ 11: Overlapped I/O
# =============================================================================

proc wsaGetOverlappedResult*(s: SOCKET; lpOverlapped: ptr WsaOverlapped;
                             lpcbTransfer: ptr uint32; fWait: bool;
                             lpdwFlags: ptr uint32): bool
  {.ws2, importc: "WSAGetOverlappedResult".}

proc wsaCancelOverlappedIO*(s: SOCKET): bool
  {.ws2, importc: "WSACancelOverlappedIO".}

# =============================================================================
# РАЗДЕЛ 12: Разрешение имён (DNS)
# =============================================================================

proc getaddrinfoA*(pNodeName, pServiceName: cstring;
                   pHints: ptr AddrInfo; ppResult: ptr ptr AddrInfo): cint
  {.ws2, importc: "getaddrinfo".}

proc getaddrinfoW*(pNodeName, pServiceName: WideCString;
                   pHints: ptr AddrInfoW; ppResult: ptr ptr AddrInfoW): cint
  {.ws2, importc: "GetAddrInfoW".}

proc getaddrinfo*(pNodeName, pServiceName: WideCString;
                  pHints: ptr AddrInfoW; ppResult: ptr ptr AddrInfoW): cint
  {.ws2, importc: "GetAddrInfoW".}
  ## Разрешает имя хоста/сервиса. Результат — связный список AddrInfoW.

proc freeaddrinfoA*(pAddrInfo: ptr AddrInfo)
  {.ws2, importc: "freeaddrinfo".}

proc freeaddrinfoW*(pAddrInfo: ptr AddrInfoW)
  {.ws2, importc: "FreeAddrInfoW".}

proc freeaddrinfo*(pAddrInfo: ptr AddrInfoW)
  {.ws2, importc: "FreeAddrInfoW".}

proc getnameinfo*(pSockaddr: ptr Sockaddr; SockaddrLength: uint32;
                  pNodeBuffer: cstring; NodeBufferSize: uint32;
                  pServiceBuffer: cstring; ServiceBufferSize: uint32;
                  Flags: cint): cint
  {.ws2, importc: "getnameinfo".}

proc getnameinfoW*(pSockaddr: ptr Sockaddr; SockaddrLength: uint32;
                   pNodeBuffer: WideCString; NodeBufferSize: uint32;
                   pServiceBuffer: WideCString; ServiceBufferSize: uint32;
                   Flags: cint): cint
  {.ws2, importc: "GetNameInfoW".}

# Устаревшие (не thread-safe, но рабочие)
proc gethostbyname*(name: cstring): ptr Hostent
  {.ws2, importc: "gethostbyname".}

proc gethostbyaddr*(addrc: cstring; len: cint; `type`: cint): ptr Hostent
  {.ws2, importc: "gethostbyaddr".}

proc getservbyname*(name, proto: cstring): ptr Servent
  {.ws2, importc: "getservbyname".}

proc getservbyport*(port: cint; proto: cstring): ptr Servent
  {.ws2, importc: "getservbyport".}

proc getprotobyname*(name: cstring): ptr Protoent
  {.ws2, importc: "getprotobyname".}

proc getprotobynumber*(proto: cint): ptr Protoent
  {.ws2, importc: "getprotobynumber".}

proc gethostname*(name: cstring; namelen: cint): cint
  {.ws2, importc: "gethostname".}

proc gethostnameW*(name: WideCString; namelen: cint): cint
  {.ws2, importc: "GetHostNameW".}

# Асинхронные устаревшие
proc wsaAsyncGetHostByName*(hWnd: HWND; wMsg: uint32;
                            name, buf: cstring; buflen: cint): HANDLE
  {.ws2, importc: "WSAAsyncGetHostByName".}

proc wsaAsyncGetHostByAddr*(hWnd: HWND; wMsg: uint32;
                            addrc: cstring; len, `type`: cint;
                            buf: cstring; buflen: cint): HANDLE
  {.ws2, importc: "WSAAsyncGetHostByAddr".}

proc wsaAsyncGetServByName*(hWnd: HWND; wMsg: uint32;
                            name, proto, buf: cstring; buflen: cint): HANDLE
  {.ws2, importc: "WSAAsyncGetServByName".}

proc wsaAsyncGetServByPort*(hWnd: HWND; wMsg: uint32; port: cint;
                            proto, buf: cstring; buflen: cint): HANDLE
  {.ws2, importc: "WSAAsyncGetServByPort".}

proc wsaAsyncGetProtoByName*(hWnd: HWND; wMsg: uint32;
                             name, buf: cstring; buflen: cint): HANDLE
  {.ws2, importc: "WSAAsyncGetProtoByName".}

proc wsaAsyncGetProtoByNumber*(hWnd: HWND; wMsg: uint32;
                               proto: cint; buf: cstring; buflen: cint): HANDLE
  {.ws2, importc: "WSAAsyncGetProtoByNumber".}

proc wsaCancelAsyncRequest*(hAsyncTaskHandle: HANDLE): cint
  {.ws2, importc: "WSACancelAsyncRequest".}

# =============================================================================
# РАЗДЕЛ 13: Преобразование адресов и порядка байт
# =============================================================================

proc htons*(hostshort: uint16): uint16  {.ws2, importc: "htons".}
proc htonl*(hostlong: uint32): uint32   {.ws2, importc: "htonl".}
proc ntohs*(netshort: uint16): uint16   {.ws2, importc: "ntohs".}
proc ntohl*(netlong: uint32): uint32    {.ws2, importc: "ntohl".}

proc htonll*(v: uint64): uint64 =
  ## Host to Network 64-bit.
  let hi = htonl(uint32(v shr 32))
  let lo = htonl(uint32(v and 0xFFFFFFFF'u64))
  (uint64(lo) shl 32) or uint64(hi)

proc ntohll*(v: uint64): uint64 = htonll(v)

proc inetAddr*(cp: cstring): uint32
  {.ws2, importc: "inet_addr".}
  ## Устаревший. Используйте inetPton.

proc inetNtoa*(inaddr: InAddr): cstring
  {.ws2, importc: "inet_ntoa".}
  ## Устаревший. Не thread-safe. Используйте inetNtop.

proc inetPtonA*(family: cint; pszAddrString: cstring; pAddrBuf: pointer): cint
  {.ws2, importc: "inet_pton".}

proc inetPtonW*(family: cint; pszAddrString: WideCString; pAddrBuf: pointer): cint
  {.ws2, importc: "InetPtonW".}

proc inetPton*(family: cint; pszAddrString: WideCString; pAddrBuf: pointer): cint
  {.ws2, importc: "InetPtonW".}
  ## Текстовый адрес → бинарный. AF_INET или AF_INET6.

proc inetNtopA*(family: cint; pAddr: pointer;
                pStringBuf: cstring; stringBufSize: uint32): cstring
  {.ws2, importc: "inet_ntop".}

proc inetNtopW*(family: cint; pAddr: pointer;
                pStringBuf: WideCString; stringBufSize: uint32): WideCString
  {.ws2, importc: "InetNtopW".}

proc inetNtop*(family: cint; pAddr: pointer;
               pStringBuf: WideCString; stringBufSize: uint32): WideCString
  {.ws2, importc: "InetNtopW".}
  ## Бинарный адрес → текстовый. AF_INET или AF_INET6.

proc wsaAddressToStringA*(lpsaAddress: ptr Sockaddr; dwAddressLength: uint32;
                          lpProtocolInfo: ptr WsaProtocolInfo;
                          lpszAddressString: cstring;
                          lpdwAddressStringLength: ptr uint32): cint
  {.ws2, importc: "WSAAddressToStringA".}

proc wsaAddressToStringW*(lpsaAddress: ptr Sockaddr; dwAddressLength: uint32;
                          lpProtocolInfo: ptr WsaProtocolInfo;
                          lpszAddressString: WideCString;
                          lpdwAddressStringLength: ptr uint32): cint
  {.ws2, importc: "WSAAddressToStringW".}

proc wsaAddressToString*(lpsaAddress: ptr Sockaddr; dwAddressLength: uint32;
                         lpProtocolInfo: ptr WsaProtocolInfo;
                         lpszAddressString: WideCString;
                         lpdwAddressStringLength: ptr uint32): cint
  {.ws2, importc: "WSAAddressToStringW".}

proc wsaStringToAddressA*(addressString: cstring; addressFamily: cint;
                          lpProtocolInfo: ptr WsaProtocolInfo;
                          lpAddress: ptr Sockaddr; lpAddressLength: ptr cint): cint
  {.ws2, importc: "WSAStringToAddressA".}

proc wsaStringToAddressW*(addressString: WideCString; addressFamily: cint;
                          lpProtocolInfo: ptr WsaProtocolInfo;
                          lpAddress: ptr Sockaddr; lpAddressLength: ptr cint): cint
  {.ws2, importc: "WSAStringToAddressW".}

proc wsaStringToAddress*(addressString: WideCString; addressFamily: cint;
                         lpProtocolInfo: ptr WsaProtocolInfo;
                         lpAddress: ptr Sockaddr; lpAddressLength: ptr cint): cint
  {.ws2, importc: "WSAStringToAddressW".}

# =============================================================================
# РАЗДЕЛ 14: Протоколы и провайдеры
# =============================================================================

proc wsaEnumProtocolsA*(lpiProtocols: ptr cint;
                        lpProtocolBuffer: ptr WsaProtocolInfo;
                        lpdwBufferLength: ptr uint32): cint
  {.ws2, importc: "WSAEnumProtocolsA".}

proc wsaEnumProtocolsW*(lpiProtocols: ptr cint;
                        lpProtocolBuffer: ptr WsaProtocolInfo;
                        lpdwBufferLength: ptr uint32): cint
  {.ws2, importc: "WSAEnumProtocolsW".}

proc wsaEnumProtocols*(lpiProtocols: ptr cint;
                       lpProtocolBuffer: ptr WsaProtocolInfo;
                       lpdwBufferLength: ptr uint32): cint
  {.ws2, importc: "WSAEnumProtocolsW".}

# =============================================================================
# РАЗДЕЛ 15: Ошибки
# =============================================================================

proc wsaGetLastError*(): cint
  {.ws2, importc: "WSAGetLastError".}

proc wsaSetLastError*(iError: cint)
  {.ws2, importc: "WSASetLastError".}

proc wsaIsBlocking*(): bool
  {.ws2, importc: "WSAIsBlocking".}

proc wsaCancelBlockingCall*(): cint
  {.ws2, importc: "WSACancelBlockingCall".}

proc wsaUnhookBlockingHook*(): cint
  {.ws2, importc: "WSAUnhookBlockingHook".}

# =============================================================================
# РАЗДЕЛ 16: Дублирование сокетов
# =============================================================================

proc wsaDuplicateSocketA*(s: SOCKET; dwProcessId: uint32;
                          lpProtocolInfo: ptr WsaProtocolInfo): cint
  {.ws2, importc: "WSADuplicateSocketA".}

proc wsaDuplicateSocketW*(s: SOCKET; dwProcessId: uint32;
                          lpProtocolInfo: ptr WsaProtocolInfo): cint
  {.ws2, importc: "WSADuplicateSocketW".}

proc wsaDuplicateSocket*(s: SOCKET; dwProcessId: uint32;
                         lpProtocolInfo: ptr WsaProtocolInfo): cint
  {.ws2, importc: "WSADuplicateSocketW".}
  ## Создаёт описание сокета для передачи другому процессу.

# =============================================================================
# РАЗДЕЛ 17: Расширенные функции (AcceptEx, ConnectEx, TransmitFile и др.)
# Получаются через WSAIoctl(SIO_GET_EXTENSION_FUNCTION_POINTER)
# =============================================================================

type
  AcceptExProc* = proc(
    sListenSocket, sAcceptSocket: SOCKET;
    lpOutputBuffer: pointer;
    dwReceiveDataLength, dwLocalAddressLength, dwRemoteAddressLength: uint32;
    lpdwBytesReceived: ptr uint32;
    lpOverlapped: ptr WsaOverlapped): bool {.stdcall.}

  ConnectExProc* = proc(
    s: SOCKET; name: ptr Sockaddr; namelen: cint;
    lpSendBuffer: pointer; dwSendDataLength: uint32;
    lpdwBytesSent: ptr uint32;
    lpOverlapped: ptr WsaOverlapped): bool {.stdcall.}

  DisconnectExProc* = proc(
    s: SOCKET; lpOverlapped: ptr WsaOverlapped;
    dwFlags, dwReserved: uint32): bool {.stdcall.}

  GetAcceptExSockaddrsProc* = proc(
    lpOutputBuffer: pointer;
    dwReceiveDataLength, dwLocalAddressLength, dwRemoteAddressLength: uint32;
    localSockaddr: ptr ptr Sockaddr; localSockaddrLength: ptr cint;
    remoteSockaddr: ptr ptr Sockaddr; remoteSockaddrLength: ptr cint) {.stdcall.}

  TransmitFileProc* = proc(
    hSocket: SOCKET; hFile: HANDLE;
    nNumberOfBytesToWrite, nNumberOfBytesPerSend: uint32;
    lpOverlapped: ptr WsaOverlapped;
    lpTransmitBuffers: ptr TransmitFileBuffers;
    dwReserved: uint32): bool {.stdcall.}

  TransmitPacketsProc* = proc(
    s: SOCKET; lpPacketArray: pointer;
    nElementCount, nSendSize: uint32;
    lpOverlapped: ptr WsaOverlapped;
    dwFlags: uint32): bool {.stdcall.}

  WsaRecvMsgProc* = proc(
    s: SOCKET; lpMsg: ptr WsaMsg;
    lpNumberOfBytesRecvd: ptr uint32;
    lpOverlapped: ptr WsaOverlapped;
    lpCompletionRoutine: WsaCompletionRoutine): cint {.stdcall.}

  WsaSendMsgProc* = proc(
    s: SOCKET; lpMsg: ptr WsaMsg; dwFlags: uint32;
    lpNumberOfBytesSent: ptr uint32;
    lpOverlapped: ptr WsaOverlapped;
    lpCompletionRoutine: WsaCompletionRoutine): cint {.stdcall.}

# GUID расширенных функций
var
  WSAID_ACCEPTEX* = GUID(
    Data1: 0xb5367df1'u32, Data2: 0xcbac'u16, Data3: 0x11cf'u16,
    Data4: [0x95'u8, 0xca, 0x00, 0x80, 0x5f, 0x48, 0xa1, 0x92])
  WSAID_CONNECTEX* = GUID(
    Data1: 0x25a207b9'u32, Data2: 0xddf3'u16, Data3: 0x4660'u16,
    Data4: [0x8e'u8, 0xe9, 0x76, 0xe5, 0x8c, 0x74, 0x06, 0x3e])
  WSAID_DISCONNECTEX* = GUID(
    Data1: 0x7fda2e11'u32, Data2: 0x8630'u16, Data3: 0x436f'u16,
    Data4: [0xa0'u8, 0x31, 0xf5, 0x36, 0xa6, 0xee, 0xc1, 0x57])
  WSAID_GETACCEPTEXSOCKADDRS* = GUID(
    Data1: 0xb5367df2'u32, Data2: 0xcbac'u16, Data3: 0x11cf'u16,
    Data4: [0x95'u8, 0xca, 0x00, 0x80, 0x5f, 0x48, 0xa1, 0x92])
  WSAID_TRANSMITFILE* = GUID(
    Data1: 0xb5367df0'u32, Data2: 0xcbac'u16, Data3: 0x11cf'u16,
    Data4: [0x95'u8, 0xca, 0x00, 0x80, 0x5f, 0x48, 0xa1, 0x92])
  WSAID_TRANSMITPACKETS* = GUID(
    Data1: 0xd9689da0'u32, Data2: 0x1f90'u16, Data3: 0x11d3'u16,
    Data4: [0x99'u8, 0x71, 0x00, 0xc0, 0x4f, 0x68, 0xc8, 0x76])
  WSAID_WSARECVMSG* = GUID(
    Data1: 0xf689d7c8'u32, Data2: 0x6f1f'u16, Data3: 0x436b'u16,
    Data4: [0x8a'u8, 0x53, 0xe5, 0x4f, 0xe3, 0x51, 0xc3, 0x22])
  WSAID_WSASENDMSG* = GUID(
    Data1: 0xa441e712'u32, Data2: 0x754f'u16, Data3: 0x43ca'u16,
    Data4: [0x84'u8, 0xa7, 0x0d, 0xee, 0x44, 0xcf, 0x60, 0x6d])

const
  TF_DISCONNECT*         = 0x01'u32
  TF_REUSE_SOCKET*       = 0x02'u32
  TF_WRITE_BEHIND*       = 0x04'u32
  TF_USE_DEFAULT_WORKER* = 0x00'u32
  TF_USE_SYSTEM_THREAD*  = 0x10'u32
  TF_USE_KERNEL_APC*     = 0x20'u32
  DE_REUSE_SOCKET*       = 0x02'u32

proc loadExtensionFunction*(s: SOCKET; guid: var GUID): pointer =
  ## Загружает указатель на расширенную функцию Winsock через WSAIoctl.
  var funcPtr: pointer
  var bytesReturned: uint32
  if wsaIoctl(s, SIO_GET_EXTENSION_FUNCTION_POINTER,
              addr guid, uint32(sizeof(GUID)),
              addr funcPtr, uint32(sizeof(pointer)),
              addr bytesReturned, nil, nil) != SOCKET_ERROR:
    result = funcPtr

# =============================================================================
# РАЗДЕЛ 18: Прямые функции mswsock.dll
# =============================================================================

proc acceptEx*(sListenSocket, sAcceptSocket: SOCKET;
               lpOutputBuffer: pointer;
               dwReceiveDataLength, dwLocalAddressLength,
               dwRemoteAddressLength: uint32;
               lpdwBytesReceived: ptr uint32;
               lpOverlapped: ptr WsaOverlapped): bool
  {.mwsk, importc: "AcceptEx".}

proc getAcceptExSockaddrs*(lpOutputBuffer: pointer;
                           dwReceiveDataLength, dwLocalAddressLength,
                           dwRemoteAddressLength: uint32;
                           localSockaddr: ptr ptr Sockaddr; localSockaddrLength: ptr cint;
                           remoteSockaddr: ptr ptr Sockaddr; remoteSockaddrLength: ptr cint)
  {.mwsk, importc: "GetAcceptExSockaddrs".}

proc transmitFile*(hSocket: SOCKET; hFile: HANDLE;
                   nNumberOfBytesToWrite, nNumberOfBytesPerSend: uint32;
                   lpOverlapped: ptr WsaOverlapped;
                   lpTransmitBuffers: ptr TransmitFileBuffers;
                   dwReserved: uint32): bool
  {.mwsk, importc: "TransmitFile".}

# =============================================================================
# РАЗДЕЛ 19: Multicast
# =============================================================================

proc wsaJoinLeaf*(s: SOCKET; name: ptr Sockaddr; namelen: cint;
                  lpCallerData, lpCalleeData: ptr WsaBuf;
                  lpSQOS, lpGQOS: ptr QosStruct;
                  dwFlags: uint32): SOCKET
  {.ws2, importc: "WSAJoinLeaf".}

const
  JL_SENDER_ONLY*   = 0x01'u32
  JL_RECEIVER_ONLY* = 0x02'u32
  JL_BOTH*          = 0x04'u32

# =============================================================================
# РАЗДЕЛ 20: Service Registration
# =============================================================================

const
  LUP_DEEP*                = 0x0001'u32
  LUP_CONTAINERS*          = 0x0002'u32
  LUP_NOCONTAINERS*        = 0x0004'u32
  LUP_NEAREST*             = 0x0008'u32
  LUP_RETURN_NAME*         = 0x0010'u32
  LUP_RETURN_TYPE*         = 0x0020'u32
  LUP_RETURN_VERSION*      = 0x0040'u32
  LUP_RETURN_COMMENT*      = 0x0080'u32
  LUP_RETURN_ADDR*         = 0x0100'u32
  LUP_RETURN_BLOB*         = 0x0200'u32
  LUP_RETURN_ALIASES*      = 0x0400'u32
  LUP_RETURN_QUERY_STRING* = 0x0800'u32
  LUP_RETURN_ALL*          = 0x0FF0'u32
  LUP_FLUSHCACHE*          = 0x1000'u32
  LUP_FLUSHPREVIOUS*       = 0x2000'u32
  LUP_NON_AUTHORITATIVE*   = 0x4000'u32
  LUP_SECURE*              = 0x8000'u32
  LUP_DNS_ONLY*            = 0x20000'u32
  LUP_ADDRCONFIG*          = 0x100000'u32
  LUP_DUAL_ADDR*           = 0x200000'u32
  LUP_FILESERVER*          = 0x400000'u32

proc wsaLookupServiceBeginA*(lpqsRestrictions: ptr WsaQuerySetA;
                             dwControlFlags: uint32;
                             lphLookup: ptr HANDLE): cint
  {.ws2, importc: "WSALookupServiceBeginA".}

proc wsaLookupServiceBeginW*(lpqsRestrictions: pointer;
                             dwControlFlags: uint32;
                             lphLookup: ptr HANDLE): cint
  {.ws2, importc: "WSALookupServiceBeginW".}

proc wsaLookupServiceNextA*(hLookup: HANDLE; dwControlFlags: uint32;
                            lpdwBufferLength: ptr uint32;
                            lpqsResults: ptr WsaQuerySetA): cint
  {.ws2, importc: "WSALookupServiceNextA".}

proc wsaLookupServiceNextW*(hLookup: HANDLE; dwControlFlags: uint32;
                            lpdwBufferLength: ptr uint32;
                            lpqsResults: pointer): cint
  {.ws2, importc: "WSALookupServiceNextW".}

proc wsaLookupServiceEnd*(hLookup: HANDLE): cint
  {.ws2, importc: "WSALookupServiceEnd".}

proc wsaInstallServiceClassA*(lpServiceClassInfo: pointer): cint
  {.ws2, importc: "WSAInstallServiceClassA".}

proc wsaInstallServiceClassW*(lpServiceClassInfo: pointer): cint
  {.ws2, importc: "WSAInstallServiceClassW".}

proc wsaRemoveServiceClass*(lpServiceClassId: ptr GUID): cint
  {.ws2, importc: "WSARemoveServiceClass".}

proc wsaGetServiceClassInfoA*(lpProviderId, lpServiceClassId: ptr GUID;
                              lpdwBufSize: ptr uint32;
                              lpServiceClassInfo: pointer): cint
  {.ws2, importc: "WSAGetServiceClassInfoA".}

proc wsaGetServiceClassInfoW*(lpProviderId, lpServiceClassId: ptr GUID;
                              lpdwBufSize: ptr uint32;
                              lpServiceClassInfo: pointer): cint
  {.ws2, importc: "WSAGetServiceClassInfoW".}

proc wsaSetServiceA*(lpqsRegInfo: ptr WsaQuerySetA;
                    essoperation, dwControlFlags: uint32): cint
  {.ws2, importc: "WSASetServiceA".}

proc wsaSetServiceW*(lpqsRegInfo: pointer;
                    essoperation, dwControlFlags: uint32): cint
  {.ws2, importc: "WSASetServiceW".}

proc wsaGetServiceClassNameByClassIdA*(lpServiceClassId: ptr GUID;
                                       lpszServiceClassName: cstring;
                                       lpdwBufferLength: ptr uint32): cint
  {.ws2, importc: "WSAGetServiceClassNameByClassIdA".}

proc wsaGetServiceClassNameByClassIdW*(lpServiceClassId: ptr GUID;
                                       lpszServiceClassName: WideCString;
                                       lpdwBufferLength: ptr uint32): cint
  {.ws2, importc: "WSAGetServiceClassNameByClassIdW".}

proc wsaEnumNameSpaceProvidersA*(lpdwBufferLength: ptr uint32;
                                 lpnspBuffer: pointer): cint
  {.ws2, importc: "WSAEnumNameSpaceProvidersA".}

proc wsaEnumNameSpaceProvidersW*(lpdwBufferLength: ptr uint32;
                                 lpnspBuffer: pointer): cint
  {.ws2, importc: "WSAEnumNameSpaceProvidersW".}

# =============================================================================
# РАЗДЕЛ 21: getnameinfo флаги
# =============================================================================
const
  NI_NOFQDN*      = 0x01
  NI_NUMERICHOST* = 0x02
  NI_NAMEREQD*    = 0x04
  NI_NUMERICSERV* = 0x08
  NI_DGRAM*       = 0x10
  NI_MAXHOST*     = 1025
  NI_MAXSERV*     = 32
  SOMAXCONN*      = 0x7fffffff

# =============================================================================
# РАЗДЕЛ 22: Вспомогательные Nim-функции
# =============================================================================

proc makeWord*(lo, hi: uint8): uint16 {.inline.} =
  ## MAKEWORD — создаёт uint16 из двух байт. Для wsaStartup: makeWord(2, 2).
  uint16(lo) or (uint16(hi) shl 8)

proc wsaInit*(major: uint8 = 2; minor: uint8 = 2): WsaData =
  ## Инициализирует Winsock 2.x и возвращает WsaData. Бросает OSError при ошибке.
  let rc = wsaStartup(makeWord(major, minor), addr result)
  if rc != 0:
    raise newException(OSError, "WSAStartup failed: " & $rc)

proc wsaDone*() {.inline.} =
  ## Завершает работу Winsock.
  discard wsaCleanup()

proc setNonBlocking*(s: SOCKET; enable: bool = true): bool =
  ## Переключает сокет в неблокирующий (true) или блокирующий (false) режим.
  var mode = if enable: 1'u32 else: 0'u32
  ioctlsocket(s, int32(FIONBIO), addr mode) != SOCKET_ERROR

proc getSocketError*(s: SOCKET): cint =
  ## Читает и сбрасывает SO_ERROR сокета.
  var v: cint; var l = cint(sizeof(cint))
  discard getsockopt(s, SOL_SOCKET, SO_ERROR, cast[cstring](addr v), addr l)
  v

proc setReuseAddr*(s: SOCKET; enable: bool = true): bool =
  ## Устанавливает SO_REUSEADDR.
  var v = if enable: 1'i32 else: 0'i32
  setsockopt(s, SOL_SOCKET, SO_REUSEADDR,
             cast[cstring](addr v), cint(sizeof(v))) != SOCKET_ERROR

proc setTcpNoDelay*(s: SOCKET; enable: bool = true): bool =
  ## Включает/выключает алгоритм Нейгла (TCP_NODELAY).
  var v = if enable: 1'i32 else: 0'i32
  setsockopt(s, IPPROTO_TCP, TCP_NODELAY,
             cast[cstring](addr v), cint(sizeof(v))) != SOCKET_ERROR

proc setKeepAlive*(s: SOCKET; enable: bool = true): bool =
  ## Устанавливает SO_KEEPALIVE.
  var v = if enable: 1'i32 else: 0'i32
  setsockopt(s, SOL_SOCKET, SO_KEEPALIVE,
             cast[cstring](addr v), cint(sizeof(v))) != SOCKET_ERROR

proc setKeepAliveVals*(s: SOCKET; onoff: bool;
                       keepTimeSec: uint32 = 30;
                       keepIntervalSec: uint32 = 5): bool =
  ## Тонкая настройка keepalive через SIO_KEEPALIVE_VALS.
  var ka = TcpKeepalive(
    onoff: if onoff: 1 else: 0,
    keepalivetime: keepTimeSec * 1000,
    keepaliveinterval: keepIntervalSec * 1000)
  var br: uint32
  wsaIoctl(s, SIO_KEEPALIVE_VALS, addr ka, uint32(sizeof(TcpKeepalive)),
           nil, 0, addr br, nil, nil) != SOCKET_ERROR

proc setSendBuf*(s: SOCKET; size: cint): bool =
  ## SO_SNDBUF — размер буфера отправки.
  setsockopt(s, SOL_SOCKET, SO_SNDBUF,
             cast[cstring](addr size), cint(sizeof(size))) != SOCKET_ERROR

proc setRecvBuf*(s: SOCKET; size: cint): bool =
  ## SO_RCVBUF — размер буфера приёма.
  setsockopt(s, SOL_SOCKET, SO_RCVBUF,
             cast[cstring](addr size), cint(sizeof(size))) != SOCKET_ERROR

proc setSendTimeout*(s: SOCKET; ms: uint32): bool =
  ## SO_SNDTIMEO — таймаут отправки в мс.
  setsockopt(s, SOL_SOCKET, SO_SNDTIMEO,
             cast[cstring](addr ms), cint(sizeof(ms))) != SOCKET_ERROR

proc setRecvTimeout*(s: SOCKET; ms: uint32): bool =
  ## SO_RCVTIMEO — таймаут приёма в мс.
  setsockopt(s, SOL_SOCKET, SO_RCVTIMEO,
             cast[cstring](addr ms), cint(sizeof(ms))) != SOCKET_ERROR

proc ipv4Addr*(a, b, c, d: uint8): InAddr {.inline.} =
  ## Создаёт InAddr из четырёх октетов в хостном порядке → сетевой.
  result.s_addr = htonl(
    (uint32(a) shl 24) or (uint32(b) shl 16) or
    (uint32(c) shl 8) or uint32(d))

proc makeSockaddrIn*(ip: InAddr; port: uint16): SockaddrIn =
  ## Конструирует SockaddrIn. port — в хостном порядке.
  result.sin_family = int16(AF_INET)
  result.sin_port   = htons(port)
  result.sin_addr   = ip

proc makeSockaddrIn6*(ip: In6Addr; port: uint16; scopeId: uint32 = 0): SockaddrIn6 =
  ## Конструирует SockaddrIn6. port — в хостном порядке.
  result.sin6_family   = int16(AF_INET6)
  result.sin6_port     = htons(port)
  result.sin6_flowinfo = 0
  result.sin6_addr     = ip
  result.sin6_scope_id = scopeId

proc sockaddrToString*(sa: ptr Sockaddr; family: cint): string =
  ## Преобразует sockaddr в строку "ip:port" или "[ipv6]:port".
  if family == AF_INET:
    let s4 = cast[ptr SockaddrIn](sa)
    var buf = newString(NI_MAXHOST)
    let p = inetNtopA(AF_INET, addr s4.sin_addr, buf.cstring, uint32(NI_MAXHOST))
    if p != nil: result = $p & ":" & $ntohs(s4.sin_port)
  elif family == AF_INET6:
    let s6 = cast[ptr SockaddrIn6](sa)
    var buf = newString(NI_MAXHOST)
    let p = inetNtopA(AF_INET6, addr s6.sin6_addr, buf.cstring, uint32(NI_MAXHOST))
    if p != nil: result = "[" & $p & "]:" & $ntohs(s6.sin6_port)

proc wsaErrorString*(code: cint): string =
  ## Текстовое описание WSA-кода ошибки.
  case code
  of WSAECONNREFUSED:   "Connection refused"
  of WSAETIMEDOUT:      "Connection timed out"
  of WSAEHOSTUNREACH:   "Host unreachable"
  of WSAENETUNREACH:    "Network unreachable"
  of WSAEADDRINUSE:     "Address already in use"
  of WSAEWOULDBLOCK:    "Would block (EAGAIN)"
  of WSAECONNRESET:     "Connection reset by peer"
  of WSAECONNABORTED:   "Connection aborted"
  of WSAENETDOWN:       "Network is down"
  of WSAEINPROGRESS:    "Operation in progress"
  of WSAEINVAL:         "Invalid argument"
  of WSAENOTSOCK:       "Not a socket"
  of WSAEACCES:         "Permission denied"
  of WSAEMSGSIZE:       "Message too large"
  of WSAHOST_NOT_FOUND: "Host not found"
  of WSATRY_AGAIN:      "DNS temporary failure"
  of WSANO_RECOVERY:    "Non-recoverable DNS error"
  of WSANO_DATA:        "No DNS data for host"
  of WSANOTINITIALISED: "WSA not initialized — call WSAStartup first"
  of WSAVERNOTSUPPORTED:"Winsock version not supported"
  of WSAEMFILE:         "Too many open sockets"
  of WSAENOBUFS:        "No buffer space available"
  of WSAEISCONN:        "Socket is already connected"
  of WSAENOTCONN:       "Socket is not connected"
  of WSAESHUTDOWN:      "Cannot send after socket shutdown"
  of WSAEOPNOTSUPP:     "Operation not supported"
  else: "WSA error " & $code

# =============================================================================
# РАЗДЕЛ 23: Шаблоны и макросы
# =============================================================================

template withWsa*(body: untyped) =
  ## Инициализирует Winsock, выполняет body, затем завершает.
  ## wsaData доступна внутри как инжектируемая переменная.
  var wsaData {.inject.} = wsaInit()
  try:
    body
  finally:
    wsaDone()

template checkSock*(expr: cint; msg: string = "") =
  ## Проверяет результат Winsock-вызова. При ошибке бросает OSError.
  if (expr) == SOCKET_ERROR:
    let err = wsaGetLastError()
    raise newException(OSError,
      (if msg.len > 0: msg & ": " else: "") & wsaErrorString(err))

template checkSocket*(s: SOCKET; msg: string = "") =
  ## Проверяет дескриптор сокета. INVALID_SOCKET → OSError.
  if (s) == INVALID_SOCKET:
    let err = wsaGetLastError()
    raise newException(OSError,
      (if msg.len > 0: msg & ": " else: "") & wsaErrorString(err))

template withSocket*(s: var SOCKET; af, typ, proto: cint; body: untyped) =
  ## Создаёт сокет, выполняет body, автоматически закрывает.
  s = socket(af, typ, proto)
  checkSocket(s, "socket()")
  try:
    body
  finally:
    discard closesocket(s)

# =============================================================================
# РАЗДЕЛ 24: Блокирующие высокоуровневые утилиты
# =============================================================================

proc recvAll*(s: SOCKET; size: int): string =
  ## Читает ровно size байт (несколько recv при необходимости).
  result = newString(size)
  var got = 0
  while got < size:
    let n = recv(s, cast[cstring](addr result[got]), cint(size - got), 0)
    if n <= 0: break
    got += n
  result.setLen(got)

proc sendAll*(s: SOCKET; data: string): bool =
  ## Отправляет все данные (несколько send при необходимости).
  var sent = 0
  while sent < data.len:
    let n = send(s, cast[cstring](unsafeAddr data[sent]),
                 cint(data.len - sent), 0)
    if n == SOCKET_ERROR: return false
    sent += n
  true

proc resolveHostPort*(host: string; port: uint16;
                      family: cint = AF_UNSPEC;
                      socktype: cint = SOCK_STREAM): ptr AddrInfo =
  ## Разрешает хост:порт, возвращает ptr AddrInfo (освободить через freeaddrinfoA).
  var hints = AddrInfo(ai_family: family, ai_socktype: socktype)
  var res: ptr AddrInfo
  let portStr = $port
  let rc = getaddrinfoA(host.cstring, portStr.cstring, addr hints, addr res)
  if rc != 0:
    raise newException(OSError,
      "getaddrinfo('" & host & "'): " & wsaErrorString(wsaGetLastError()))
  res

proc connectTo*(host: string; port: uint16): SOCKET =
  ## Подключается по TCP к хосту:порту, возвращает сокет.
  ## При ошибке возвращает INVALID_SOCKET.
  let ai = resolveHostPort(host, port, AF_UNSPEC, SOCK_STREAM)
  if ai == nil: return INVALID_SOCKET
  defer: freeaddrinfoA(ai)
  var cur = ai
  while cur != nil:
    let s = socket(cur.ai_family, cur.ai_socktype, cur.ai_protocol)
    if s != INVALID_SOCKET:
      if connect(s, cur.ai_addr, cint(cur.ai_addrlen)) != SOCKET_ERROR:
        return s
      discard closesocket(s)
    cur = cur.ai_next
  INVALID_SOCKET

proc listenOn*(port: uint16; backlog: cint = SOMAXCONN;
               family: cint = AF_INET): SOCKET =
  ## Создаёт TCP-сокет, привязывает к порту, переводит в listen.
  ## При ошибке возвращает INVALID_SOCKET.
  let s = socket(family, SOCK_STREAM, IPPROTO_TCP)
  if s == INVALID_SOCKET: return INVALID_SOCKET
  discard setReuseAddr(s)
  var sa: SockaddrIn
  sa.sin_family = int16(family)
  sa.sin_port   = htons(port)
  sa.sin_addr.s_addr = INADDR_ANY
  if bindSock(s, cast[ptr Sockaddr](addr sa), cint(sizeof(SockaddrIn))) == SOCKET_ERROR or
     listen(s, backlog) == SOCKET_ERROR:
    discard closesocket(s)
    return INVALID_SOCKET
  s

proc getTcpInfo*(s: SOCKET; version: uint32 = 0): TcpInfoV0 =
  ## Получает TCP_INFO через SIO_TCP_INFO. version=0 → TcpInfoV0.
  var bytesRet: uint32
  discard wsaIoctl(s, SIO_TCP_INFO,
                   addr version, uint32(sizeof(uint32)),
                   addr result, uint32(sizeof(TcpInfoV0)),
                   addr bytesRet, nil, nil)

# =============================================================================
# КОНЕЦ libWinSock.nim
# =============================================================================
