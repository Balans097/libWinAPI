# =============================================================================
# libWinMM.nim
# Максимально полная обёртка Windows Multimedia API (winmm.dll)
# Windows 10 / Windows 11
# Зависимости: winTypes.nim (включает winTypes_MM_addition)
# =============================================================================

import winTypes

{.pragma: winmm, dynlib: "winmm.dll", stdcall.}

# =============================================================================
# РАЗДЕЛ 1. ОБЩИЕ ВСПОМОГАТЕЛЬНЫЕ ФУНКЦИИ
# =============================================================================

proc mmGetCurrentTask*(): HANDLE {.winmm, importc: "mmGetCurrentTask".}
  ## Возвращает HANDLE текущего задания (устаревшее, Win16-совместимость).

proc mmsystemGetVersion*(): UINT {.winmm, importc: "mmsystemGetVersion".}
  ## Возвращает версию подсистемы WinMM (обычно 0x0501 для WinXP+).

# =============================================================================
# РАЗДЕЛ 2. WAVEOUT — воспроизведение аудио
# =============================================================================

proc waveOutGetNumDevs*(): UINT {.winmm, importc: "waveOutGetNumDevs".}
  ## Возвращает количество устройств воспроизведения WAV в системе.

proc waveOutGetDevCapsW*(uDeviceID: UINT_PTR,
                          pwoc: LPWAVEOUTCAPSW,
                          cbwoc: UINT): MMRESULT
    {.winmm, importc: "waveOutGetDevCapsW".}
  ## Получает возможности устройства воспроизведения (Unicode).

proc waveOutGetDevCapsA*(uDeviceID: UINT_PTR,
                          pwoc: pointer,
                          cbwoc: UINT): MMRESULT
    {.winmm, importc: "waveOutGetDevCapsA".}
  ## Получает возможности устройства воспроизведения (ANSI).

proc waveOutOpen*(phwo: LPHWAVEOUT,
                   uDeviceID: UINT,
                   pwfx: LPCWAVEFORMATEX,
                   dwCallback: DWORD_PTR,
                   dwInstance: DWORD_PTR,
                   fdwOpen: DWORD): MMRESULT
    {.winmm, importc: "waveOutOpen".}
  ## Открывает устройство воспроизведения WAV.
  ## phwo        — OUT: дескриптор открытого устройства
  ## uDeviceID   — WAVE_MAPPER (-1) или конкретный ID
  ## pwfx        — формат аудио (WAVEFORMATEX / WAVEFORMATEXTENSIBLE)
  ## dwCallback  — callback-функция, окно или событие
  ## dwInstance  — пользовательские данные для callback
  ## fdwOpen     — CALLBACK_* | WAVE_FORMAT_* флаги

proc waveOutClose*(hwo: HWAVEOUT): MMRESULT
    {.winmm, importc: "waveOutClose".}
  ## Закрывает устройство воспроизведения WAV.

proc waveOutPrepareHeader*(hwo: HWAVEOUT,
                            pwh: LPWAVEHDR,
                            cbwh: UINT): MMRESULT
    {.winmm, importc: "waveOutPrepareHeader".}
  ## Подготавливает заголовок аудиобуфера для воспроизведения.

proc waveOutUnprepareHeader*(hwo: HWAVEOUT,
                              pwh: LPWAVEHDR,
                              cbwh: UINT): MMRESULT
    {.winmm, importc: "waveOutUnprepareHeader".}
  ## Снимает подготовку заголовка аудиобуфера.

proc waveOutWrite*(hwo: HWAVEOUT,
                   pwh: LPWAVEHDR,
                   cbwh: UINT): MMRESULT
    {.winmm, importc: "waveOutWrite".}
  ## Отправляет аудиобуфер на воспроизведение.

proc waveOutPause*(hwo: HWAVEOUT): MMRESULT
    {.winmm, importc: "waveOutPause".}
  ## Приостанавливает воспроизведение.

proc waveOutRestart*(hwo: HWAVEOUT): MMRESULT
    {.winmm, importc: "waveOutRestart".}
  ## Возобновляет воспроизведение после паузы.

proc waveOutReset*(hwo: HWAVEOUT): MMRESULT
    {.winmm, importc: "waveOutReset".}
  ## Останавливает воспроизведение и сбрасывает все буферы.

proc waveOutBreakLoop*(hwo: HWAVEOUT): MMRESULT
    {.winmm, importc: "waveOutBreakLoop".}
  ## Прерывает текущий цикл воспроизведения.

proc waveOutGetPosition*(hwo: HWAVEOUT,
                          pmmt: LPMMTIME,
                          cbmmt: UINT): MMRESULT
    {.winmm, importc: "waveOutGetPosition".}
  ## Возвращает текущую позицию воспроизведения.

proc waveOutGetPitch*(hwo: HWAVEOUT,
                       pdwPitch: ptr DWORD): MMRESULT
    {.winmm, importc: "waveOutGetPitch".}
  ## Получает текущий питч (высоту тона) устройства.

proc waveOutSetPitch*(hwo: HWAVEOUT,
                       dwPitch: DWORD): MMRESULT
    {.winmm, importc: "waveOutSetPitch".}
  ## Устанавливает питч (высоту тона) устройства.

proc waveOutGetPlaybackRate*(hwo: HWAVEOUT,
                              pdwRate: ptr DWORD): MMRESULT
    {.winmm, importc: "waveOutGetPlaybackRate".}
  ## Получает текущую скорость воспроизведения.

proc waveOutSetPlaybackRate*(hwo: HWAVEOUT,
                              dwRate: DWORD): MMRESULT
    {.winmm, importc: "waveOutSetPlaybackRate".}
  ## Устанавливает скорость воспроизведения.

proc waveOutGetVolume*(hwo: HWAVEOUT,
                        pdwVolume: ptr DWORD): MMRESULT
    {.winmm, importc: "waveOutGetVolume".}
  ## Получает текущую громкость (lo-word = левый, hi-word = правый канал).

proc waveOutSetVolume*(hwo: HWAVEOUT,
                        dwVolume: DWORD): MMRESULT
    {.winmm, importc: "waveOutSetVolume".}
  ## Устанавливает громкость (lo-word = левый, hi-word = правый канал).

proc waveOutGetID*(hwo: HWAVEOUT,
                   puDeviceID: ptr UINT): MMRESULT
    {.winmm, importc: "waveOutGetID".}
  ## Возвращает ID устройства по его дескриптору.

proc waveOutMessage*(hwo: HWAVEOUT,
                     uMsg: UINT,
                     dw1, dw2: DWORD_PTR): MMRESULT
    {.winmm, importc: "waveOutMessage".}
  ## Отправляет произвольное сообщение драйверу устройства.

proc waveOutGetErrorTextW*(mmrError: MMRESULT,
                            pszText: LPWSTR,
                            cchText: UINT): MMRESULT
    {.winmm, importc: "waveOutGetErrorTextW".}
  ## Получает текстовое описание ошибки (Unicode).

proc waveOutGetErrorTextA*(mmrError: MMRESULT,
                            pszText: LPSTR,
                            cchText: UINT): MMRESULT
    {.winmm, importc: "waveOutGetErrorTextA".}
  ## Получает текстовое описание ошибки (ANSI).

# =============================================================================
# РАЗДЕЛ 3. WAVEIN — запись аудио
# =============================================================================

proc waveInGetNumDevs*(): UINT {.winmm, importc: "waveInGetNumDevs".}
  ## Возвращает количество устройств записи WAV.

proc waveInGetDevCapsW*(uDeviceID: UINT_PTR,
                         pwic: LPWAVEINCAPSW,
                         cbwic: UINT): MMRESULT
    {.winmm, importc: "waveInGetDevCapsW".}
  ## Получает возможности устройства записи (Unicode).

proc waveInGetDevCapsA*(uDeviceID: UINT_PTR,
                         pwic: pointer,
                         cbwic: UINT): MMRESULT
    {.winmm, importc: "waveInGetDevCapsA".}
  ## Получает возможности устройства записи (ANSI).

proc waveInOpen*(phwi: LPHWAVEIN,
                  uDeviceID: UINT,
                  pwfx: LPCWAVEFORMATEX,
                  dwCallback: DWORD_PTR,
                  dwInstance: DWORD_PTR,
                  fdwOpen: DWORD): MMRESULT
    {.winmm, importc: "waveInOpen".}
  ## Открывает устройство записи WAV.

proc waveInClose*(hwi: HWAVEIN): MMRESULT
    {.winmm, importc: "waveInClose".}
  ## Закрывает устройство записи WAV.

proc waveInPrepareHeader*(hwi: HWAVEIN,
                           pwh: LPWAVEHDR,
                           cbwh: UINT): MMRESULT
    {.winmm, importc: "waveInPrepareHeader".}
  ## Подготавливает заголовок буфера для записи.

proc waveInUnprepareHeader*(hwi: HWAVEIN,
                             pwh: LPWAVEHDR,
                             cbwh: UINT): MMRESULT
    {.winmm, importc: "waveInUnprepareHeader".}
  ## Снимает подготовку заголовка буфера записи.

proc waveInAddBuffer*(hwi: HWAVEIN,
                       pwh: LPWAVEHDR,
                       cbwh: UINT): MMRESULT
    {.winmm, importc: "waveInAddBuffer".}
  ## Добавляет буфер в очередь записи.

proc waveInStart*(hwi: HWAVEIN): MMRESULT
    {.winmm, importc: "waveInStart".}
  ## Запускает запись.

proc waveInStop*(hwi: HWAVEIN): MMRESULT
    {.winmm, importc: "waveInStop".}
  ## Останавливает запись.

proc waveInReset*(hwi: HWAVEIN): MMRESULT
    {.winmm, importc: "waveInReset".}
  ## Сбрасывает устройство записи и возвращает все буферы.

proc waveInGetPosition*(hwi: HWAVEIN,
                         pmmt: LPMMTIME,
                         cbmmt: UINT): MMRESULT
    {.winmm, importc: "waveInGetPosition".}
  ## Возвращает текущую позицию записи.

proc waveInGetID*(hwi: HWAVEIN,
                   puDeviceID: ptr UINT): MMRESULT
    {.winmm, importc: "waveInGetID".}
  ## Возвращает ID устройства записи по дескриптору.

proc waveInMessage*(hwi: HWAVEIN,
                    uMsg: UINT,
                    dw1, dw2: DWORD_PTR): MMRESULT
    {.winmm, importc: "waveInMessage".}
  ## Отправляет сообщение драйверу устройства записи.

proc waveInGetErrorTextW*(mmrError: MMRESULT,
                           pszText: LPWSTR,
                           cchText: UINT): MMRESULT
    {.winmm, importc: "waveInGetErrorTextW".}
  ## Получает текст ошибки записи (Unicode).

proc waveInGetErrorTextA*(mmrError: MMRESULT,
                           pszText: LPSTR,
                           cchText: UINT): MMRESULT
    {.winmm, importc: "waveInGetErrorTextA".}
  ## Получает текст ошибки записи (ANSI).

# =============================================================================
# РАЗДЕЛ 4. MIDIOUT — воспроизведение MIDI
# =============================================================================

proc midiOutGetNumDevs*(): UINT {.winmm, importc: "midiOutGetNumDevs".}
  ## Возвращает количество MIDI-устройств воспроизведения.

proc midiOutGetDevCapsW*(uDeviceID: UINT_PTR,
                          pmoc: LPMIDIOUTCAPSW,
                          cbmoc: UINT): MMRESULT
    {.winmm, importc: "midiOutGetDevCapsW".}
  ## Возможности MIDI-устройства воспроизведения (Unicode).

proc midiOutGetDevCapsA*(uDeviceID: UINT_PTR,
                          pmoc: pointer,
                          cbmoc: UINT): MMRESULT
    {.winmm, importc: "midiOutGetDevCapsA".}
  ## Возможности MIDI-устройства воспроизведения (ANSI).

proc midiOutOpen*(phmo: LPHMIDIOUT,
                   uDeviceID: UINT,
                   dwCallback: DWORD_PTR,
                   dwInstance: DWORD_PTR,
                   fdwOpen: DWORD): MMRESULT
    {.winmm, importc: "midiOutOpen".}
  ## Открывает MIDI-устройство воспроизведения.

proc midiOutClose*(hmo: HMIDIOUT): MMRESULT
    {.winmm, importc: "midiOutClose".}
  ## Закрывает MIDI-устройство.

proc midiOutPrepareHeader*(hmo: HMIDIOUT,
                            pmh: LPMIDIHDR,
                            cbmh: UINT): MMRESULT
    {.winmm, importc: "midiOutPrepareHeader".}
  ## Подготавливает заголовок SysEx/длинного MIDI-сообщения.

proc midiOutUnprepareHeader*(hmo: HMIDIOUT,
                              pmh: LPMIDIHDR,
                              cbmh: UINT): MMRESULT
    {.winmm, importc: "midiOutUnprepareHeader".}
  ## Снимает подготовку заголовка MIDI-сообщения.

proc midiOutShortMsg*(hmo: HMIDIOUT,
                       dwMsg: DWORD): MMRESULT
    {.winmm, importc: "midiOutShortMsg".}
  ## Отправляет короткое MIDI-сообщение (note, CC, program change и т.д.).
  ## dwMsg: байт 0 — статус, байт 1 — data1, байт 2 — data2.

proc midiOutLongMsg*(hmo: HMIDIOUT,
                      pmh: LPMIDIHDR,
                      cbmh: UINT): MMRESULT
    {.winmm, importc: "midiOutLongMsg".}
  ## Отправляет длинное MIDI-сообщение (SysEx и т.д.).

proc midiOutReset*(hmo: HMIDIOUT): MMRESULT
    {.winmm, importc: "midiOutReset".}
  ## Сбрасывает MIDI-устройство (Note Off на всех каналах).

proc midiOutCachePatches*(hmo: HMIDIOUT,
                           uBank: UINT,
                           pwpa: ptr WORD,
                           fuCache: UINT): MMRESULT
    {.winmm, importc: "midiOutCachePatches".}
  ## Кэширует патчи в FM-синтезаторе.

proc midiOutCacheDrumPatches*(hmo: HMIDIOUT,
                               uPatch: UINT,
                               pwkya: ptr WORD,
                               fuCache: UINT): MMRESULT
    {.winmm, importc: "midiOutCacheDrumPatches".}
  ## Кэширует перкуссионные патчи.

proc midiOutGetID*(hmo: HMIDIOUT,
                   puDeviceID: ptr UINT): MMRESULT
    {.winmm, importc: "midiOutGetID".}
  ## Возвращает ID устройства по дескриптору.

proc midiOutGetVolume*(hmo: HMIDIOUT,
                        pdwVolume: ptr DWORD): MMRESULT
    {.winmm, importc: "midiOutGetVolume".}
  ## Получает громкость MIDI-устройства.

proc midiOutSetVolume*(hmo: HMIDIOUT,
                        dwVolume: DWORD): MMRESULT
    {.winmm, importc: "midiOutSetVolume".}
  ## Устанавливает громкость MIDI-устройства.

proc midiOutMessage*(hmo: HMIDIOUT,
                     uMsg: UINT,
                     dw1, dw2: DWORD_PTR): MMRESULT
    {.winmm, importc: "midiOutMessage".}
  ## Отправляет произвольное сообщение MIDI-драйверу.

proc midiOutGetErrorTextW*(mmrError: MMRESULT,
                            pszText: LPWSTR,
                            cchText: UINT): MMRESULT
    {.winmm, importc: "midiOutGetErrorTextW".}
  ## Текст ошибки MIDI-вывода (Unicode).

proc midiOutGetErrorTextA*(mmrError: MMRESULT,
                            pszText: LPSTR,
                            cchText: UINT): MMRESULT
    {.winmm, importc: "midiOutGetErrorTextA".}
  ## Текст ошибки MIDI-вывода (ANSI).

# =============================================================================
# РАЗДЕЛ 5. MIDIIN — приём MIDI
# =============================================================================

proc midiInGetNumDevs*(): UINT {.winmm, importc: "midiInGetNumDevs".}
  ## Количество MIDI-устройств ввода.

proc midiInGetDevCapsW*(uDeviceID: UINT_PTR,
                         pmic: LPMIDIINCAPSW,
                         cbmic: UINT): MMRESULT
    {.winmm, importc: "midiInGetDevCapsW".}
  ## Возможности MIDI-устройства ввода (Unicode).

proc midiInGetDevCapsA*(uDeviceID: UINT_PTR,
                         pmic: pointer,
                         cbmic: UINT): MMRESULT
    {.winmm, importc: "midiInGetDevCapsA".}
  ## Возможности MIDI-устройства ввода (ANSI).

proc midiInOpen*(phmi: LPHMIDIIN,
                  uDeviceID: UINT,
                  dwCallback: DWORD_PTR,
                  dwInstance: DWORD_PTR,
                  fdwOpen: DWORD): MMRESULT
    {.winmm, importc: "midiInOpen".}
  ## Открывает MIDI-устройство ввода.

proc midiInClose*(hmi: HMIDIIN): MMRESULT
    {.winmm, importc: "midiInClose".}
  ## Закрывает MIDI-устройство ввода.

proc midiInPrepareHeader*(hmi: HMIDIIN,
                           pmh: LPMIDIHDR,
                           cbmh: UINT): MMRESULT
    {.winmm, importc: "midiInPrepareHeader".}
  ## Подготавливает буфер для длинных MIDI-сообщений.

proc midiInUnprepareHeader*(hmi: HMIDIIN,
                             pmh: LPMIDIHDR,
                             cbmh: UINT): MMRESULT
    {.winmm, importc: "midiInUnprepareHeader".}
  ## Снимает подготовку буфера.

proc midiInAddBuffer*(hmi: HMIDIIN,
                       pmh: LPMIDIHDR,
                       cbmh: UINT): MMRESULT
    {.winmm, importc: "midiInAddBuffer".}
  ## Добавляет буфер для приёма длинных MIDI-сообщений (SysEx).

proc midiInStart*(hmi: HMIDIIN): MMRESULT
    {.winmm, importc: "midiInStart".}
  ## Запускает приём MIDI-данных.

proc midiInStop*(hmi: HMIDIIN): MMRESULT
    {.winmm, importc: "midiInStop".}
  ## Останавливает приём MIDI-данных.

proc midiInReset*(hmi: HMIDIIN): MMRESULT
    {.winmm, importc: "midiInReset".}
  ## Сбрасывает устройство и возвращает все буферы.

proc midiInGetID*(hmi: HMIDIIN,
                   puDeviceID: ptr UINT): MMRESULT
    {.winmm, importc: "midiInGetID".}
  ## ID устройства ввода по дескриптору.

proc midiInMessage*(hmi: HMIDIIN,
                    uMsg: UINT,
                    dw1, dw2: DWORD_PTR): MMRESULT
    {.winmm, importc: "midiInMessage".}
  ## Сообщение драйверу MIDI-ввода.

proc midiInGetErrorTextW*(mmrError: MMRESULT,
                           pszText: LPWSTR,
                           cchText: UINT): MMRESULT
    {.winmm, importc: "midiInGetErrorTextW".}
  ## Текст ошибки MIDI-ввода (Unicode).

proc midiInGetErrorTextA*(mmrError: MMRESULT,
                           pszText: LPSTR,
                           cchText: UINT): MMRESULT
    {.winmm, importc: "midiInGetErrorTextA".}
  ## Текст ошибки MIDI-ввода (ANSI).

# =============================================================================
# РАЗДЕЛ 6. MIDI STREAM — потоковое MIDI-воспроизведение
# =============================================================================

proc midiStreamOpen*(phms: LPHMIDISTRM,
                      puDeviceID: ptr UINT,
                      cMidi: DWORD,
                      dwCallback: DWORD_PTR,
                      dwInstance: DWORD_PTR,
                      fdwOpen: DWORD): MMRESULT
    {.winmm, importc: "midiStreamOpen".}
  ## Открывает MIDI-поток для воспроизведения (с точным тайм-кодом).

proc midiStreamClose*(hms: HMIDISTRM): MMRESULT
    {.winmm, importc: "midiStreamClose".}
  ## Закрывает MIDI-поток.

proc midiStreamProperty*(hms: HMIDISTRM,
                          lppropdata: ptr BYTE,
                          dwProperty: DWORD): MMRESULT
    {.winmm, importc: "midiStreamProperty".}
  ## Устанавливает/получает свойства MIDI-потока (темп, деление).
  ## dwProperty: MIDIPROP_SET|MIDIPROP_TEMPO или MIDIPROP_SET|MIDIPROP_TIMEDIV

proc midiStreamPosition*(hms: HMIDISTRM,
                          lpmmt: LPMMTIME,
                          cbmmt: UINT): MMRESULT
    {.winmm, importc: "midiStreamPosition".}
  ## Текущая позиция MIDI-потока.

proc midiStreamOut*(hms: HMIDISTRM,
                     pmh: LPMIDIHDR,
                     cbmh: UINT): MMRESULT
    {.winmm, importc: "midiStreamOut".}
  ## Записывает MIDIEVENT-блок в MIDI-поток.

proc midiStreamPause*(hms: HMIDISTRM): MMRESULT
    {.winmm, importc: "midiStreamPause".}
  ## Приостанавливает MIDI-поток.

proc midiStreamRestart*(hms: HMIDISTRM): MMRESULT
    {.winmm, importc: "midiStreamRestart".}
  ## Возобновляет приостановленный MIDI-поток.

proc midiStreamStop*(hms: HMIDISTRM): MMRESULT
    {.winmm, importc: "midiStreamStop".}
  ## Останавливает MIDI-поток и сбрасывает все буферы.

proc midiConnect*(hmi: HMIDI,
                   hmo: HMIDIOUT,
                   pReserved: pointer): MMRESULT
    {.winmm, importc: "midiConnect".}
  ## Соединяет MIDI-вход с MIDI-выходом (thru-соединение).

proc midiDisconnect*(hmi: HMIDI,
                      hmo: HMIDIOUT,
                      pReserved: pointer): MMRESULT
    {.winmm, importc: "midiDisconnect".}
  ## Разрывает MIDI thru-соединение.

# =============================================================================
# РАЗДЕЛ 7. MIXER — управление микшером
# =============================================================================

proc mixerGetNumDevs*(): UINT {.winmm, importc: "mixerGetNumDevs".}
  ## Количество микшерных устройств.

proc mixerGetDevCapsW*(uMxId: UINT_PTR,
                        pmxcaps: LPMIXERCAPSW,
                        cbmxcaps: UINT): MMRESULT
    {.winmm, importc: "mixerGetDevCapsW".}
  ## Возможности микшера (Unicode).

proc mixerGetDevCapsA*(uMxId: UINT_PTR,
                        pmxcaps: pointer,
                        cbmxcaps: UINT): MMRESULT
    {.winmm, importc: "mixerGetDevCapsA".}
  ## Возможности микшера (ANSI).

proc mixerOpen*(phmx: LPHMIXER,
                 uMxId: UINT,
                 dwCallback: DWORD_PTR,
                 dwInstance: DWORD_PTR,
                 fdwOpen: DWORD): MMRESULT
    {.winmm, importc: "mixerOpen".}
  ## Открывает микшерное устройство.

proc mixerClose*(hmx: HMIXER): MMRESULT
    {.winmm, importc: "mixerClose".}
  ## Закрывает микшерное устройство.

proc mixerMessage*(hmx: HMIXER,
                   uMsg: UINT,
                   dwParam1, dwParam2: DWORD_PTR): DWORD
    {.winmm, importc: "mixerMessage".}
  ## Произвольное сообщение микшерному драйверу.

proc mixerGetLineInfoW*(hmxobj: HMIXEROBJ,
                         pmxl: LPMIXERLINEW,
                         fdwInfo: DWORD): MMRESULT
    {.winmm, importc: "mixerGetLineInfoW".}
  ## Информация о линии микшера (Unicode).

proc mixerGetLineInfoA*(hmxobj: HMIXEROBJ,
                         pmxl: pointer,
                         fdwInfo: DWORD): MMRESULT
    {.winmm, importc: "mixerGetLineInfoA".}
  ## Информация о линии микшера (ANSI).

proc mixerGetID*(hmxobj: HMIXEROBJ,
                  puMxId: ptr UINT,
                  fdwId: DWORD): MMRESULT
    {.winmm, importc: "mixerGetID".}
  ## Возвращает ID микшера по объекту.

proc mixerGetLineControlsW*(hmxobj: HMIXEROBJ,
                             pmxlc: LPMIXERLINECONTROLSW,
                             fdwControls: DWORD): MMRESULT
    {.winmm, importc: "mixerGetLineControlsW".}
  ## Получает список элементов управления линии (Unicode).

proc mixerGetLineControlsA*(hmxobj: HMIXEROBJ,
                             pmxlc: pointer,
                             fdwControls: DWORD): MMRESULT
    {.winmm, importc: "mixerGetLineControlsA".}
  ## Получает список элементов управления линии (ANSI).

proc mixerGetControlDetailsW*(hmxobj: HMIXEROBJ,
                               pmxcd: LPMIXERCONTROLDETAILS,
                               fdwDetails: DWORD): MMRESULT
    {.winmm, importc: "mixerGetControlDetailsW".}
  ## Получает значения элемента управления (Unicode).

proc mixerGetControlDetailsA*(hmxobj: HMIXEROBJ,
                               pmxcd: LPMIXERCONTROLDETAILS,
                               fdwDetails: DWORD): MMRESULT
    {.winmm, importc: "mixerGetControlDetailsA".}
  ## Получает значения элемента управления (ANSI).

proc mixerSetControlDetails*(hmxobj: HMIXEROBJ,
                              pmxcd: LPMIXERCONTROLDETAILS,
                              fdwDetails: DWORD): MMRESULT
    {.winmm, importc: "mixerSetControlDetails".}
  ## Устанавливает значения элемента управления (нет A/W вариантов).

# =============================================================================
# РАЗДЕЛ 8. AUXILIARY AUDIO — вспомогательный аудиовыход
# =============================================================================

proc auxGetNumDevs*(): UINT {.winmm, importc: "auxGetNumDevs".}
  ## Количество вспомогательных аудиоустройств.

proc auxGetDevCapsW*(uDeviceID: UINT_PTR,
                      pac: LPAUXCAPSW,
                      cbac: UINT): MMRESULT
    {.winmm, importc: "auxGetDevCapsW".}
  ## Возможности вспомогательного устройства (Unicode).

proc auxGetDevCapsA*(uDeviceID: UINT_PTR,
                      pac: pointer,
                      cbac: UINT): MMRESULT
    {.winmm, importc: "auxGetDevCapsA".}
  ## Возможности вспомогательного устройства (ANSI).

proc auxGetVolume*(uDeviceID: UINT,
                   pdwVolume: ptr DWORD): MMRESULT
    {.winmm, importc: "auxGetVolume".}
  ## Получает громкость вспомогательного устройства.

proc auxSetVolume*(uDeviceID: UINT,
                   dwVolume: DWORD): MMRESULT
    {.winmm, importc: "auxSetVolume".}
  ## Устанавливает громкость вспомогательного устройства.

proc auxOutMessage*(uDeviceID: UINT,
                    uMsg: UINT,
                    dw1, dw2: DWORD_PTR): MMRESULT
    {.winmm, importc: "auxOutMessage".}
  ## Произвольное сообщение вспомогательному устройству.

# =============================================================================
# РАЗДЕЛ 9. MULTIMEDIA TIMER — высокоточный таймер
# =============================================================================

proc timeGetSystemTime*(pmmt: LPMMTIME,
                         cbmmt: UINT): MMRESULT
    {.winmm, importc: "timeGetSystemTime".}
  ## Возвращает системное время через MMTIME.

proc timeGetTime*(): DWORD {.winmm, importc: "timeGetTime".}
  ## Возвращает системное время в миллисекундах (быстрее GetTickCount).

proc timeSetEvent*(uDelay: UINT,
                   uResolution: UINT,
                   lpTimeProc: LPTIMECALLBACK,
                   dwUser: DWORD_PTR,
                   fuEvent: UINT): UINT
    {.winmm, importc: "timeSetEvent".}
  ## Создаёт мультимедийный таймер (периодический или однократный).
  ## Возвращает ID таймера или 0 при ошибке.
  ## fuEvent: TIME_ONESHOT | TIME_PERIODIC | TIME_CALLBACK_FUNCTION

proc timeKillEvent*(uTimerID: UINT): MMRESULT
    {.winmm, importc: "timeKillEvent".}
  ## Уничтожает мультимедийный таймер по ID.

proc timeGetDevCaps*(ptc: LPTIMECAPS,
                     cbtc: UINT): MMRESULT
    {.winmm, importc: "timeGetDevCaps".}
  ## Получает минимальный и максимальный период таймера.

proc timeBeginPeriod*(uPeriod: UINT): MMRESULT
    {.winmm, importc: "timeBeginPeriod".}
  ## Устанавливает минимальное разрешение таймера.
  ## Рекомендуется вызывать перед timeSetEvent.

proc timeEndPeriod*(uPeriod: UINT): MMRESULT
    {.winmm, importc: "timeEndPeriod".}
  ## Снимает ранее установленное разрешение таймера.

# =============================================================================
# РАЗДЕЛ 10. JOYSTICK — джойстик
# =============================================================================

proc joyGetNumDevs*(): UINT {.winmm, importc: "joyGetNumDevs".}
  ## Количество поддерживаемых джойстиков.

proc joyGetDevCapsW*(uJoyID: UINT_PTR,
                      pjc: LPJOYCAPSW,
                      cbjc: UINT): MMRESULT
    {.winmm, importc: "joyGetDevCapsW".}
  ## Возможности джойстика (Unicode).

proc joyGetDevCapsA*(uJoyID: UINT_PTR,
                      pjc: pointer,
                      cbjc: UINT): MMRESULT
    {.winmm, importc: "joyGetDevCapsA".}
  ## Возможности джойстика (ANSI).

proc joyGetPos*(uJoyID: UINT,
                pji: LPJOYINFO): MMRESULT
    {.winmm, importc: "joyGetPos".}
  ## Считывает позицию и состояние кнопок джойстика (базовый).

proc joyGetPosEx*(uJoyID: UINT,
                   pji: LPJOYINFOEX): MMRESULT
    {.winmm, importc: "joyGetPosEx".}
  ## Считывает расширенную позицию джойстика (все оси + POV).

proc joyGetThreshold*(uJoyID: UINT,
                       puThreshold: ptr UINT): MMRESULT
    {.winmm, importc: "joyGetThreshold".}
  ## Получает порог перемещения джойстика.

proc joySetThreshold*(uJoyID: UINT,
                       uThreshold: UINT): MMRESULT
    {.winmm, importc: "joySetThreshold".}
  ## Устанавливает порог перемещения джойстика.

proc joySetCapture*(hwnd: HWND,
                    uJoyID: UINT,
                    uPeriod: UINT,
                    fChanged: BOOL): MMRESULT
    {.winmm, importc: "joySetCapture".}
  ## Захватывает джойстик: WM_JOYx сообщения будут слаться в hwnd.

proc joyReleaseCapture*(uJoyID: UINT): MMRESULT
    {.winmm, importc: "joyReleaseCapture".}
  ## Освобождает захват джойстика.

proc joyConfigChanged*(dwFlags: DWORD): MMRESULT
    {.winmm, importc: "joyConfigChanged".}
  ## Уведомляет систему об изменении конфигурации джойстиков.

# =============================================================================
# РАЗДЕЛ 11. MMIO — мультимедийный файловый ввод/вывод
# =============================================================================

proc mmioOpenW*(pszFileName: LPWSTR,
                pmmioinfo: LPMMIOINFO,
                fdwOpen: DWORD): HMMIO
    {.winmm, importc: "mmioOpenW".}
  ## Открывает файл для MMIO-доступа (Unicode).

proc mmioOpenA*(pszFileName: LPSTR,
                pmmioinfo: LPMMIOINFO,
                fdwOpen: DWORD): HMMIO
    {.winmm, importc: "mmioOpenA".}
  ## Открывает файл для MMIO-доступа (ANSI).

proc mmioClose*(hmmio: HMMIO,
                fuClose: UINT): MMRESULT
    {.winmm, importc: "mmioClose".}
  ## Закрывает MMIO-файл.

proc mmioRead*(hmmio: HMMIO,
               pch: HPSTR,
               cch: LONG): LONG
    {.winmm, importc: "mmioRead".}
  ## Читает данные из MMIO-файла.

proc mmioWrite*(hmmio: HMMIO,
                pch: ptr char,
                cch: LONG): LONG
    {.winmm, importc: "mmioWrite".}
  ## Записывает данные в MMIO-файл.

proc mmioSeek*(hmmio: HMMIO,
               lOffset: LONG,
               iOrigin: int32): LONG
    {.winmm, importc: "mmioSeek".}
  ## Перемещает указатель MMIO-файла.

proc mmioGetInfo*(hmmio: HMMIO,
                  pmmioinfo: LPMMIOINFO,
                  fuInfo: UINT): MMRESULT
    {.winmm, importc: "mmioGetInfo".}
  ## Получает информацию о состоянии MMIO-файла.

proc mmioSetInfo*(hmmio: HMMIO,
                  pmmioinfo: LPCMMIOINFO,
                  fuInfo: UINT): MMRESULT
    {.winmm, importc: "mmioSetInfo".}
  ## Устанавливает состояние MMIO-файла.

proc mmioSetBuffer*(hmmio: HMMIO,
                    pchBuffer: LPSTR,
                    cchBuffer: LONG,
                    fuBuffer: UINT): MMRESULT
    {.winmm, importc: "mmioSetBuffer".}
  ## Назначает или освобождает буфер MMIO.

proc mmioFlush*(hmmio: HMMIO,
                fuFlush: UINT): MMRESULT
    {.winmm, importc: "mmioFlush".}
  ## Сбрасывает буфер MMIO на диск.

proc mmioAdvance*(hmmio: HMMIO,
                  pmmioinfo: LPMMIOINFO,
                  fuAdvance: UINT): MMRESULT
    {.winmm, importc: "mmioAdvance".}
  ## Продвигает буфер ввода/вывода.

proc mmioStringToFOURCCW*(sz: LPCWSTR,
                           uFlags: UINT): FOURCC
    {.winmm, importc: "mmioStringToFOURCCW".}
  ## Преобразует строку в FOURCC (Unicode).

proc mmioStringToFOURCCA*(sz: LPCSTR,
                           uFlags: UINT): FOURCC
    {.winmm, importc: "mmioStringToFOURCCA".}
  ## Преобразует строку в FOURCC (ANSI).

proc mmioFOURCCToStringW*(fcc: FOURCC,
                           sz: LPWSTR,
                           uFlags: UINT): int32
    {.winmm, importc: "mmioFOURCCToStringW".}
  ## Преобразует FOURCC в строку (Unicode).

proc mmioFOURCCToStringA*(fcc: FOURCC,
                           sz: LPSTR,
                           uFlags: UINT): int32
    {.winmm, importc: "mmioFOURCCToStringA".}
  ## Преобразует FOURCC в строку (ANSI).

proc mmioInstallIOProcW*(fccIOProc: FOURCC,
                          pIOProc: LPMMIOPROC,
                          dwFlags: DWORD): LPMMIOPROC
    {.winmm, importc: "mmioInstallIOProcW".}
  ## Устанавливает/удаляет пользовательскую I/O-процедуру (Unicode).

proc mmioInstallIOProcA*(fccIOProc: FOURCC,
                          pIOProc: LPMMIOPROC,
                          dwFlags: DWORD): LPMMIOPROC
    {.winmm, importc: "mmioInstallIOProcA".}
  ## Устанавливает/удаляет пользовательскую I/O-процедуру (ANSI).

proc mmioSendMessage*(hmmio: HMMIO,
                      uMsg: UINT,
                      lParam1, lParam2: LPARAM): LRESULT
    {.winmm, importc: "mmioSendMessage".}
  ## Посылает сообщение I/O-процедуре.

proc mmioDescend*(hmmio: HMMIO,
                  pmmcki: LPMMCKINFO,
                  pmmckiParent: LPCMMCKINFO,
                  fuDescend: UINT): MMRESULT
    {.winmm, importc: "mmioDescend".}
  ## Входит в chunk RIFF/LIST (поиск или создание).

proc mmioAscend*(hmmio: HMMIO,
                 pmmcki: LPMMCKINFO,
                 fuAscend: UINT): MMRESULT
    {.winmm, importc: "mmioAscend".}
  ## Выходит из текущего chunk (исправляет размер при записи).

proc mmioCreateChunk*(hmmio: HMMIO,
                      pmmcki: LPMMCKINFO,
                      fuCreate: UINT): MMRESULT
    {.winmm, importc: "mmioCreateChunk".}
  ## Создаёт новый chunk в RIFF-файле.

proc mmioRenameW*(pszFileName: LPCWSTR,
                  pszNewFileName: LPCWSTR,
                  pmmioinfo: LPCMMIOINFO,
                  fdwRename: DWORD): MMRESULT
    {.winmm, importc: "mmioRenameW".}
  ## Переименовывает MMIO-файл (Unicode).

proc mmioRenameA*(pszFileName: LPCSTR,
                  pszNewFileName: LPCSTR,
                  pmmioinfo: LPCMMIOINFO,
                  fdwRename: DWORD): MMRESULT
    {.winmm, importc: "mmioRenameA".}
  ## Переименовывает MMIO-файл (ANSI).

# =============================================================================
# РАЗДЕЛ 12. MCI — Media Control Interface (строковый интерфейс)
# =============================================================================

proc mciSendStringW*(lpstrCommand: LPCWSTR,
                      lpstrReturnString: LPWSTR,
                      uReturnLength: UINT,
                      hwndCallback: HWND): MCIERROR
    {.winmm, importc: "mciSendStringW".}
  ## Выполняет MCI-команду в виде строки (Unicode).
  ## Пример: "open myfile.wav type waveaudio alias wave1"

proc mciSendStringA*(lpstrCommand: LPCSTR,
                      lpstrReturnString: LPSTR,
                      uReturnLength: UINT,
                      hwndCallback: HWND): MCIERROR
    {.winmm, importc: "mciSendStringA".}
  ## Выполняет MCI-команду (ANSI).

proc mciSendCommandW*(mciId: MCIDEVICEID,
                       uMsg: UINT,
                       dwParam1: DWORD_PTR,
                       dwParam2: DWORD_PTR): MCIERROR
    {.winmm, importc: "mciSendCommandW".}
  ## Выполняет MCI-команду в виде кода (Unicode).

proc mciSendCommandA*(mciId: MCIDEVICEID,
                       uMsg: UINT,
                       dwParam1: DWORD_PTR,
                       dwParam2: DWORD_PTR): MCIERROR
    {.winmm, importc: "mciSendCommandA".}
  ## Выполняет MCI-команду в виде кода (ANSI).

proc mciGetErrorStringW*(mcierr: MCIERROR,
                          pszText: LPWSTR,
                          cchText: UINT): BOOL
    {.winmm, importc: "mciGetErrorStringW".}
  ## Текст ошибки MCI (Unicode).

proc mciGetErrorStringA*(mcierr: MCIERROR,
                          pszText: LPSTR,
                          cchText: UINT): BOOL
    {.winmm, importc: "mciGetErrorStringA".}
  ## Текст ошибки MCI (ANSI).

proc mciGetDeviceIDW*(pszDevice: LPCWSTR): MCIDEVICEID
    {.winmm, importc: "mciGetDeviceIDW".}
  ## Возвращает ID MCI-устройства по имени (Unicode).

proc mciGetDeviceIDA*(pszDevice: LPCSTR): MCIDEVICEID
    {.winmm, importc: "mciGetDeviceIDA".}
  ## Возвращает ID MCI-устройства по имени (ANSI).

proc mciGetDeviceIDFromElementIDW*(dwElementID: DWORD,
                                    lpstrType: LPCWSTR): MCIDEVICEID
    {.winmm, importc: "mciGetDeviceIDFromElementIDW".}
  ## ID устройства по ID элемента (Unicode).

proc mciGetDeviceIDFromElementIDA*(dwElementID: DWORD,
                                    lpstrType: LPCSTR): MCIDEVICEID
    {.winmm, importc: "mciGetDeviceIDFromElementIDA".}
  ## ID устройства по ID элемента (ANSI).

proc mciSetYieldProc*(mciId: MCIDEVICEID,
                       fpYieldProc: pointer,
                       dwYieldData: DWORD): BOOL
    {.winmm, importc: "mciSetYieldProc".}
  ## Устанавливает yield-процедуру для MCI-операций.

proc mciGetYieldProc*(mciId: MCIDEVICEID,
                       pdwYieldData: ptr DWORD): pointer
    {.winmm, importc: "mciGetYieldProc".}
  ## Возвращает установленную yield-процедуру.

proc mciGetCreatorTask*(mciId: MCIDEVICEID): HANDLE
    {.winmm, importc: "mciGetCreatorTask".}
  ## Возвращает дескриптор задачи, создавшей MCI-устройство.

proc mciExecute*(pszCommand: LPCSTR): BOOL
    {.winmm, importc: "mciExecute".}
  ## Упрощённая версия mciSendString (без возврата строки).

# =============================================================================
# РАЗДЕЛ 13. PLAYBACK SOUND — воспроизведение звука (sndPlaySound / PlaySound)
# =============================================================================

const
  # Флаги PlaySound / sndPlaySound
  SND_SYNC*        = 0x00000000'u32  # Синхронное воспроизведение
  SND_ASYNC*       = 0x00000001'u32  # Асинхронное воспроизведение
  SND_NODEFAULT*   = 0x00000002'u32  # Не воспроизводить звук по умолчанию
  SND_MEMORY*      = 0x00000004'u32  # pszSound — указатель на данные в памяти
  SND_LOOP*        = 0x00000008'u32  # Повторять бесконечно (только ASYNC)
  SND_NOSTOP*      = 0x00000010'u32  # Не прерывать текущий звук
  SND_NOWAIT*      = 0x00002000'u32  # Не ждать звуковое устройство
  SND_ALIAS*       = 0x00010000'u32  # pszSound — псевдоним реестра
  SND_ALIAS_ID*    = 0x00110000'u32  # pszSound — ID псевдонима
  SND_FILENAME*    = 0x00020000'u32  # pszSound — имя файла
  SND_RESOURCE*    = 0x00040004'u32  # pszSound — ресурс (hmod должен быть задан)
  SND_PURGE*       = 0x00000040'u32  # Прекратить воспроизведение
  SND_APPLICATION* = 0x00000080'u32  # Приложение ищет звук в своём ключе реестра
  SND_SENTRY*      = 0x00080000'u32  # Генерировать WM_WTSSESSION_CHANGE
  SND_RING*        = 0x00100000'u32  # Отыграть как звонок
  SND_SYSTEM*      = 0x00200000'u32  # Системный звук

proc PlaySoundW*(pszSound: LPCWSTR,
                 hmod: HMODULE,
                 fdwSound: DWORD): BOOL
    {.winmm, importc: "PlaySoundW".}
  ## Воспроизводит звук из файла, ресурса или псевдонима реестра (Unicode).

proc PlaySoundA*(pszSound: LPCSTR,
                 hmod: HMODULE,
                 fdwSound: DWORD): BOOL
    {.winmm, importc: "PlaySoundA".}
  ## Воспроизводит звук (ANSI).

proc sndPlaySoundW*(pszSound: LPCWSTR,
                    fuSound: UINT): BOOL
    {.winmm, importc: "sndPlaySoundW".}
  ## Устаревшая функция воспроизведения звука (Unicode). Использовать PlaySound.

proc sndPlaySoundA*(pszSound: LPCSTR,
                    fuSound: UINT): BOOL
    {.winmm, importc: "sndPlaySoundA".}
  ## Устаревшая функция воспроизведения звука (ANSI).

# =============================================================================
# РАЗДЕЛ 14. UNICODE-АЛИАСЫ (используются по умолчанию)
# =============================================================================

when defined(unicode):
  template waveOutGetDevCaps*(a, b, c: untyped): untyped = waveOutGetDevCapsW(a, b, c)
  template waveInGetDevCaps*(a, b, c: untyped): untyped  = waveInGetDevCapsW(a, b, c)
  template waveOutGetErrorText*(a, b, c: untyped): untyped = waveOutGetErrorTextW(a, b, c)
  template waveInGetErrorText*(a, b, c: untyped): untyped  = waveInGetErrorTextW(a, b, c)
  template midiOutGetDevCaps*(a, b, c: untyped): untyped = midiOutGetDevCapsW(a, b, c)
  template midiInGetDevCaps*(a, b, c: untyped): untyped  = midiInGetDevCapsW(a, b, c)
  template midiOutGetErrorText*(a, b, c: untyped): untyped = midiOutGetErrorTextW(a, b, c)
  template midiInGetErrorText*(a, b, c: untyped): untyped  = midiInGetErrorTextW(a, b, c)
  template mixerGetDevCaps*(a, b, c: untyped): untyped   = mixerGetDevCapsW(a, b, c)
  template mixerGetLineInfo*(a, b, c: untyped): untyped  = mixerGetLineInfoW(a, b, c)
  template mixerGetLineControls*(a, b, c: untyped): untyped = mixerGetLineControlsW(a, b, c)
  template mixerGetControlDetails*(a, b, c: untyped): untyped = mixerGetControlDetailsW(a, b, c)
  template auxGetDevCaps*(a, b, c: untyped): untyped     = auxGetDevCapsW(a, b, c)
  template joyGetDevCaps*(a, b, c: untyped): untyped     = joyGetDevCapsW(a, b, c)
  template mmioOpen*(a, b, c: untyped): untyped          = mmioOpenW(a, b, c)
  template mmioRename*(a, b, c, d: untyped): untyped     = mmioRenameW(a, b, c, d)
  template mmioStringToFOURCC*(a, b: untyped): untyped   = mmioStringToFOURCCW(a, b)
  template mmioInstallIOProc*(a, b, c: untyped): untyped = mmioInstallIOProcW(a, b, c)
  template mciSendString*(a, b, c, d: untyped): untyped  = mciSendStringW(a, b, c, d)
  template mciSendCommand*(a, b, c, d: untyped): untyped = mciSendCommandW(a, b, c, d)
  template mciGetErrorString*(a, b, c: untyped): untyped = mciGetErrorStringW(a, b, c)
  template mciGetDeviceID*(a: untyped): untyped          = mciGetDeviceIDW(a)
  template PlaySound*(a, b, c: untyped): untyped         = PlaySoundW(a, b, c)
  template sndPlaySound*(a, b: untyped): untyped         = sndPlaySoundW(a, b)
else:
  template waveOutGetDevCaps*(a, b, c: untyped): untyped = waveOutGetDevCapsA(a, b, c)
  template waveInGetDevCaps*(a, b, c: untyped): untyped  = waveInGetDevCapsA(a, b, c)
  template waveOutGetErrorText*(a, b, c: untyped): untyped = waveOutGetErrorTextA(a, b, c)
  template waveInGetErrorText*(a, b, c: untyped): untyped  = waveInGetErrorTextA(a, b, c)
  template midiOutGetDevCaps*(a, b, c: untyped): untyped = midiOutGetDevCapsA(a, b, c)
  template midiInGetDevCaps*(a, b, c: untyped): untyped  = midiInGetDevCapsA(a, b, c)
  template midiOutGetErrorText*(a, b, c: untyped): untyped = midiOutGetErrorTextA(a, b, c)
  template midiInGetErrorText*(a, b, c: untyped): untyped  = midiInGetErrorTextA(a, b, c)
  template mixerGetDevCaps*(a, b, c: untyped): untyped   = mixerGetDevCapsA(a, b, c)
  template mixerGetLineInfo*(a, b, c: untyped): untyped  = mixerGetLineInfoA(a, b, c)
  template mixerGetLineControls*(a, b, c: untyped): untyped = mixerGetLineControlsA(a, b, c)
  template mixerGetControlDetails*(a, b, c: untyped): untyped = mixerGetControlDetailsA(a, b, c)
  template auxGetDevCaps*(a, b, c: untyped): untyped     = auxGetDevCapsA(a, b, c)
  template joyGetDevCaps*(a, b, c: untyped): untyped     = joyGetDevCapsA(a, b, c)
  template mmioOpen*(a, b, c: untyped): untyped          = mmioOpenA(a, b, c)
  template mmioRename*(a, b, c, d: untyped): untyped     = mmioRenameA(a, b, c, d)
  template mmioStringToFOURCC*(a, b: untyped): untyped   = mmioStringToFOURCCA(a, b)
  template mmioInstallIOProc*(a, b, c: untyped): untyped = mmioInstallIOProcA(a, b, c)
  template mciSendString*(a, b, c, d: untyped): untyped  = mciSendStringA(a, b, c, d)
  template mciSendCommand*(a, b, c, d: untyped): untyped = mciSendCommandA(a, b, c, d)
  template mciGetErrorString*(a, b, c: untyped): untyped = mciGetErrorStringA(a, b, c)
  template mciGetDeviceID*(a: untyped): untyped          = mciGetDeviceIDA(a)
  template PlaySound*(a, b, c: untyped): untyped         = PlaySoundA(a, b, c)
  template sndPlaySound*(a, b: untyped): untyped         = sndPlaySoundA(a, b)

# =============================================================================
# РАЗДЕЛ 15. ВСПОМОГАТЕЛЬНЫЕ INLINE-ФУНКЦИИ И МАКРОСЫ
# =============================================================================

func midiShortMsg*(status, data1, data2: BYTE): DWORD {.inline.} =
  ## Формирует короткое MIDI-сообщение из трёх байт.
  DWORD(status) or (DWORD(data1) shl 8) or (DWORD(data2) shl 16)

func midiNoteOn*(channel, note, velocity: BYTE): DWORD {.inline.} =
  ## Note On: channel 0–15, note 0–127, velocity 0–127.
  midiShortMsg(BYTE(0x90 or (channel and 0x0F)), note, velocity)

func midiNoteOff*(channel, note, velocity: BYTE): DWORD {.inline.} =
  ## Note Off: channel 0–15, note 0–127, velocity 0–127.
  midiShortMsg(BYTE(0x80 or (channel and 0x0F)), note, velocity)

func midiProgramChange*(channel, program: BYTE): DWORD {.inline.} =
  ## Program Change (смена инструмента): channel 0–15, program 0–127.
  midiShortMsg(BYTE(0xC0 or (channel and 0x0F)), program, 0)

func midiControlChange*(channel, controller, value: BYTE): DWORD {.inline.} =
  ## Control Change (CC): channel 0–15, controller 0–127, value 0–127.
  midiShortMsg(BYTE(0xB0 or (channel and 0x0F)), controller, value)

func midiPitchBend*(channel: BYTE, bend: int16): DWORD {.inline.} =
  ## Pitch Bend: bend -8192..+8191 (0 = центр).
  let v = uint16(bend + 8192)
  midiShortMsg(BYTE(0xE0 or (channel and 0x0F)),
               BYTE(v and 0x7F),
               BYTE((v shr 7) and 0x7F))

func midiAftertouch*(channel, note, pressure: BYTE): DWORD {.inline.} =
  ## Polyphonic Key Pressure (aftertouch).
  midiShortMsg(BYTE(0xA0 or (channel and 0x0F)), note, pressure)

func midiChannelPressure*(channel, pressure: BYTE): DWORD {.inline.} =
  ## Channel Pressure (монофонический aftertouch).
  midiShortMsg(BYTE(0xD0 or (channel and 0x0F)), pressure, 0)

func midiAllNotesOff*(channel: BYTE): DWORD {.inline.} =
  ## CC 123: All Notes Off.
  midiControlChange(channel, 123, 0)

func midiAllSoundOff*(channel: BYTE): DWORD {.inline.} =
  ## CC 120: All Sound Off.
  midiControlChange(channel, 120, 0)

func waveVolumeLR*(left, right: WORD): DWORD {.inline.} =
  ## Формирует значение громкости для waveOutSetVolume.
  ## left, right: 0x0000 (тишина) – 0xFFFF (максимум).
  DWORD(left) or (DWORD(right) shl 16)

func waveVolumeLeft*(dwVolume: DWORD): WORD {.inline.} =
  ## Извлекает громкость левого канала.
  WORD(dwVolume and 0xFFFF)

func waveVolumeRight*(dwVolume: DWORD): WORD {.inline.} =
  ## Извлекает громкость правого канала.
  WORD(dwVolume shr 16)

proc mmioMakeFOURCC*(a, b, c, d: char): FOURCC {.inline.} =
  ## Создаёт FOURCC из четырёх символов.
  FOURCC(ord(a) or (ord(b) shl 8) or (ord(c) shl 16) or (ord(d) shl 24))

func mciMakeHMS*(hours, minutes, seconds: BYTE): DWORD {.inline.} =
  ## Кодирует Hours/Minutes/Seconds в формат MCI_FORMAT_HMS.
  DWORD(hours) or (DWORD(minutes) shl 8) or (DWORD(seconds) shl 16)

func mciGetHours*(hms: DWORD): BYTE {.inline.} =
  BYTE(hms and 0xFF)

func mciGetMinutes*(hms: DWORD): BYTE {.inline.} =
  BYTE((hms shr 8) and 0xFF)

func mciGetSeconds*(hms: DWORD): BYTE {.inline.} =
  BYTE((hms shr 16) and 0xFF)

func mciMakeMSF*(minutes, seconds, frames: BYTE): DWORD {.inline.} =
  ## Кодирует Minutes/Seconds/Frames в формат MCI_FORMAT_MSF.
  DWORD(minutes) or (DWORD(seconds) shl 8) or (DWORD(frames) shl 16)

func mciGetFrames*(msf: DWORD): BYTE {.inline.} =
  BYTE((msf shr 16) and 0xFF)

func mciMakeTMSF*(tracks, minutes, seconds, frames: BYTE): DWORD {.inline.} =
  ## Кодирует Track/Minutes/Seconds/Frames в формат MCI_FORMAT_TMSF.
  DWORD(tracks) or (DWORD(minutes) shl 8) or
  (DWORD(seconds) shl 16) or (DWORD(frames) shl 24)

func mciGetTrack*(tmsf: DWORD): BYTE {.inline.} =
  BYTE(tmsf and 0xFF)
