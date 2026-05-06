## =============================================================================
## WinProgram.nim
## Пример использования высокоуровневой библиотеки libWin.nim
##
## Демонстрирует:
##   - Регистрацию класса и создание главного окна
##   - Дочерние элементы: кнопки, Edit, ListBox, ComboBox,
##     CheckBox, ProgressBar, TrackBar, StatusBar
##   - Диалоги: открытие файла, цвет, сообщения
##   - Меню с обработчиком команд
##   - GDI: рисование в WM_PAINT
##   - DWM: скруглённые углы, цвет рамки (Windows 11)
##   - Таймер, буфер обмена
##   - Трей (иконка + balloon)
##
## Компиляция:
##   nim c -d:release --app:gui WinProgram.nim
## =============================================================================

import libWin, libWinUser, libWinGdi, libWinKernel, winTypes
# import libWinUxTheme
import strutils  # toHex

# Подключаем манифест ComCtl32 v6 (стиль Windows 10/11)
{.link: "app.res".}

# ============================================================
# Идентификаторы элементов управления и пунктов меню
# ============================================================
const
  ID_BTN_ADD      = 101
  ID_BTN_CLEAR    = 102
  ID_BTN_OPEN     = 103
  ID_BTN_COLOR    = 104
  ID_EDIT_INPUT   = 110
  ID_LIST         = 111
  ID_COMBO        = 112
  ID_CHECK_DWM    = 113
  ID_PROGRESS     = 114
  ID_TRACKBAR     = 115
  ID_STATUS       = 116

  IDM_FILE_OPEN   = 201
  IDM_FILE_SAVE   = 202
  IDM_FILE_EXIT   = 203
  IDM_EDIT_COPY   = 211
  IDM_EDIT_PASTE  = 212
  IDM_HELP_ABOUT  = 221

  TIMER_PROGRESS  = 1   # Таймер анимации прогрессбара

# ============================================================
# Глобальное состояние приложения
# ============================================================
var
  gHInst:       HINSTANCE
  gMainFont:    HFONT
  gHwndEdit:    HWND
  gHwndList:    HWND
  gHwndCombo:   HWND
  gHwndCheck:   HWND
  gHwndProgress: HWND
  gHwndTrack:   HWND
  gHwndStatus:  HWND
  gTrayIcon:    TrayIcon
  gPaintColor:  COLORREF = clAccentBlue
  gProgressVal: int = 0

# ============================================================
# Создание всех дочерних элементов
# ============================================================
proc createControls(hwnd: HWND) =
  let margin = 12
  let colW   = 200
  var y      = margin

  # --- Строка ввода + кнопки ---
  gHwndEdit = createEdit(hwnd, ID_EDIT_INPUT,
    margin, y, colW, 26, "Введите текст...")

  discard createButton(hwnd, "Добавить",  ID_BTN_ADD,
    margin + colW + 6, y, 90, 26)
  discard createButton(hwnd, "Очистить",  ID_BTN_CLEAR,
    margin + colW + 6 + 96, y, 90, 26)
  inc y, 36

  # --- ListBox ---
  discard createLabel(hwnd, "Список:", 0,
    margin, y, 80, 20)
  inc y, 22
  gHwndList = createListBox(hwnd, ID_LIST,
    margin, y, colW, 120)
  inc y, 130

  # --- ComboBox ---
  discard createLabel(hwnd, "Комбо:", 0,
    margin, y, 80, 20)
  inc y, 22
  gHwndCombo = createComboBox(hwnd, ID_COMBO,
    margin, y, colW, 200)
  for item in ["Вариант А", "Вариант Б", "Вариант В", "Вариант Г"]:
    discard comboAdd(gHwndCombo, item)
  comboSelect(gHwndCombo, 0)
  inc y, 30

  # --- Кнопки открытия файла и выбора цвета ---
  discard createButton(hwnd, "Открыть файл...", ID_BTN_OPEN,
    margin, y, 130, 26)
  discard createButton(hwnd, "Цвет рамки...", ID_BTN_COLOR,
    margin + 136, y, 130, 26)
  inc y, 36

  # --- CheckBox DWM ---
  gHwndCheck = createCheckBox(hwnd, "Скруглённые углы (Win11)",
    ID_CHECK_DWM, margin, y, 220, 22, true)
  setWindowRoundedCorners(hwnd, 2)
  inc y, 32

  # --- ProgressBar ---
  discard createLabel(hwnd, "Прогресс:", 0,
    margin, y, 80, 18)
  gHwndProgress = createProgressBar(hwnd, ID_PROGRESS,
    margin, y + 20, colW + 186, 18)
  setProgressRange(gHwndProgress, 0, 100)
  inc y, 50

  # --- TrackBar ---
  discard createLabel(hwnd, "Слайдер:", 0,
    margin, y, 80, 18)
  gHwndTrack = createTrackBar(hwnd, ID_TRACKBAR,
    margin, y + 20, colW + 186, 28, 0, 100)
  setTrackPos(gHwndTrack, 50)
  inc y, 58

  # --- StatusBar (автоматически ставится внизу) ---
  gHwndStatus = createStatusBar(hwnd, ID_STATUS,
    [300, 500, -1])
  setStatusText(gHwndStatus, 0, "Готово")
  setStatusText(gHwndStatus, 1, "Windows 11 GUI")
  setStatusText(gHwndStatus, 2, "libWin.nim")

  # Применяем шрифт ко всем дочерним окнам
  gMainFont = getDefaultGuiFont()
  # Применяем шрифт через EnumChildWindows-заменитель: перебираем ID
  for id in [ID_EDIT_INPUT, ID_LIST, ID_COMBO, ID_CHECK_DWM,
             ID_BTN_ADD, ID_BTN_CLEAR, ID_BTN_OPEN, ID_BTN_COLOR,
             ID_PROGRESS, ID_TRACKBAR, ID_STATUS]:
    let child = GetDlgItem(hwnd, INT(id))
    if child != nil: setFont(child, gMainFont)






# ============================================================
# Построение меню
# ============================================================
proc buildAppMenu(): HMENU =
  let fileMenu = createPopupMenu()
  appendMenuString(fileMenu, IDM_FILE_OPEN, "&Открыть...\tCtrl+O")
  appendMenuString(fileMenu, IDM_FILE_SAVE, "&Сохранить...\tCtrl+S")
  appendMenuSeparator(fileMenu)
  appendMenuString(fileMenu, IDM_FILE_EXIT, "Вы&ход\tAlt+F4")

  let editMenu = createPopupMenu()
  appendMenuString(editMenu, IDM_EDIT_COPY,  "&Копировать\tCtrl+C")
  appendMenuString(editMenu, IDM_EDIT_PASTE, "&Вставить\tCtrl+V")

  let helpMenu = createPopupMenu()
  appendMenuString(helpMenu, IDM_HELP_ABOUT, "&О программе")

  result = createMenu()
  appendSubMenu(result, fileMenu, "&Файл")
  appendSubMenu(result, editMenu, "&Правка")
  appendSubMenu(result, helpMenu, "&Справка")

# ============================================================
# Обработчики команд меню и кнопок
# ============================================================
proc handleCommand(hwnd: HWND; id: int) =
  case id
  of IDM_FILE_OPEN, ID_BTN_OPEN:
    var cfg: FileDialogConfig
    cfg.title  = "Открыть файл"
    cfg.filter = buildFilter([
      ("Текстовые файлы", "*.txt"),
      ("Все файлы", "*.*")])
    cfg.defExt = "txt"
    let path = openFileDialog(hwnd, cfg)
    if path.len > 0:
      setText(gHwndEdit, path)
      setStatusText(gHwndStatus, 0, "Открыт: " & path)

  of IDM_FILE_SAVE:
    var cfg: FileDialogConfig
    cfg.title  = "Сохранить файл"
    cfg.filter = buildFilter([("Текстовые файлы", "*.txt")])
    cfg.defExt = "txt"
    let path = saveFileDialog(hwnd, cfg)
    if path.len > 0:
      setStatusText(gHwndStatus, 0, "Сохранено: " & path)

  of IDM_FILE_EXIT:
    postQuit(0)

  of IDM_EDIT_COPY:
    let t = getText(gHwndEdit)
    if clipboardSetText(hwnd, t):
      setStatusText(gHwndStatus, 0, "Скопировано: " & t)

  of IDM_EDIT_PASTE:
    if clipboardHasText():
      let t = clipboardGetText(hwnd)
      setText(gHwndEdit, t)

  of ID_BTN_ADD:
    let t = getText(gHwndEdit)
    if t.len > 0:
      discard listBoxAdd(gHwndList, t)
      setText(gHwndEdit, "")
      setStatusText(gHwndStatus, 0,
        "Добавлено: " & t & "  Всего: " & $listBoxCount(gHwndList))

  of ID_BTN_CLEAR:
    listBoxClear(gHwndList)
    setText(gHwndEdit, "")
    setStatusText(gHwndStatus, 0, "Список очищен")

  of ID_BTN_COLOR:
    let newColor = colorDialog(hwnd, gPaintColor)
    if newColor != gPaintColor:
      gPaintColor = newColor
      setWindowBorderColor(hwnd, gPaintColor)
      invalidate(hwnd)
      setStatusText(gHwndStatus, 0,
        "Цвет рамки: #" &
        toHex(int(rgbR(gPaintColor)), 2) &
        toHex(int(rgbG(gPaintColor)), 2) &
        toHex(int(rgbB(gPaintColor)), 2))

  of IDM_HELP_ABOUT:
    infoBox(hwnd,
      "Демонстрационная программа libWin.nim\n" &
      "Высокоуровневая GUI-библиотека для Windows 10/11\n\n" &
      "Язык: Nim 2.x  |  Платформа: Windows 10/11\n" &
      "Элементы: кнопки, Edit, ListBox, ComboBox,\n" &
      "  ProgressBar, TrackBar, StatusBar, меню,\n" &
      "  диалоги, таймер, DWM, трей.",
      "О программе — libWin.nim")

  of ID_CHECK_DWM:
    let rounded = isChecked(gHwndCheck)
    setWindowRoundedCorners(hwnd,
      if rounded: 2 else: 0)

  else: discard

# ============================================================
# Оконная процедура
# ============================================================
proc wndProc(hwnd: HWND; msg: UINT; wp: WPARAM; lp: LPARAM): LRESULT
  {.stdcall.} =

  case msg

  of WM_CREATE:
    # Инициализируем дочерние элементы
    createControls(hwnd)

    # DWM: цвет рамки + скруглённые углы (Windows 11)
    if isDwmEnabled():
      setWindowBorderColor(hwnd, clAccentBlue)
      setWindowRoundedCorners(hwnd, 2)

    # Таймер анимации прогрессбара
    discard setTimer(hwnd, TIMER_PROGRESS, 80)

    # Иконка в трее
    let hIcon = LoadIconW(nil, cast[LPCWSTR](32512))
    gTrayIcon = trayAdd(hwnd, 1, hIcon,
      "libWin.nim Demo")
    trayBalloon(gTrayIcon,
      "libWin.nim запущен",
      "Демонстрация Windows GUI на Nim")

    return 0

  of WM_COMMAND:
    let id   = notifyId(wp)
    let code = notifyCode(wp)
    # Сообщение от ListBox — двойной клик
    if cast[HWND](lp) == gHwndList and code == LBN_DBLCLK:
      let idx = listBoxSelected(gHwndList)
      if idx >= 0:
        let txt = listBoxGetText(gHwndList, idx)
        setText(gHwndEdit, txt)
    else:
      handleCommand(hwnd, id)
    return 0

  of WM_TIMER:
    if int(wp) == TIMER_PROGRESS:
      inc gProgressVal
      if gProgressVal > 100: gProgressVal = 0
      setProgress(gHwndProgress, gProgressVal)
    return 0

  of WM_HSCROLL:
    # TrackBar изменил значение
    if cast[HWND](lp) == gHwndTrack:
      let pos = getTrackPos(gHwndTrack)
      setProgress(gHwndProgress, pos)
      setStatusText(gHwndStatus, 2, "Слайдер: " & $pos & "%")
    return 0

  of WM_PAINT:
    withPaint(hwnd, ctx):
      # Рисуем цветную полоску в правой части окна
      let sz = getClientSize(hwnd)
      let rc = makeRect(sz.cx - 220, 10, sz.cx - 10, sz.cy - 80)
      fillRect(ctx.hdc, rc, gPaintColor)
      setBkTransparent(ctx.hdc)
      let old = SelectObject(ctx.hdc, gMainFont)
      drawText(ctx.hdc,
        "GDI-рисование\n" &
        "Цвет: #" &
        toHex(int(rgbR(gPaintColor)), 2) &
        toHex(int(rgbG(gPaintColor)), 2) &
        toHex(int(rgbB(gPaintColor)), 2),
        inflateRect(rc, -8, -8),
        DT_LEFT or DT_TOP or DT_WORDBREAK)
      discard SelectObject(ctx.hdc, old)
      drawRect(ctx.hdc, rc, clDarkGray)
      drawLine(ctx.hdc, int(rc.left), int(rc.top),
        int(rc.right), int(rc.bottom), clWhite, 2)
    return 0

  of WM_SIZE:
    # Перемещаем StatusBar при изменении размера
    discard SendMessageW(gHwndStatus, WM_SIZE, wp, lp)
    return 0

  of WM_TRAYICON:
    # Правая кнопка по иконке трея → контекстное меню
    if WPARAM(lp) == WM_RBUTTONUP:
      var pt: POINT
      discard GetCursorPos(addr pt)
      discard SetForegroundWindow(hwnd)
      let pm = createPopupMenu()
      appendMenuString(pm, IDM_HELP_ABOUT, "О программе")
      appendMenuSeparator(pm)
      appendMenuString(pm, IDM_FILE_EXIT, "Выход")
      trackPopupMenu(pm, int(pt.x), int(pt.y), hwnd)
      discard DestroyMenu(pm)
    return 0

  of WM_CLOSE:
    if confirm(hwnd, "Закрыть программу?", "Выход"):
      trayRemove(gTrayIcon)
      killTimer(hwnd, TIMER_PROGRESS)
      if gMainFont != nil: discard DeleteObject(gMainFont)
      discard DestroyWindow(hwnd)
    return 0

  of WM_DESTROY:
    postQuit(0)
    return 0

  else:
    return DefWindowProcW(hwnd, msg, wp, lp)

# ============================================================
# WinMain — точка входа
# ============================================================
proc WinMain(hInst: HINSTANCE; hPrev: HINSTANCE;
             cmdLine: LPSTR; cmdShow: INT): INT =
  gHInst = hInst

  # Инициализируем стандартные элементы управления
  initCommonControls()

  # Регистрируем класс окна
  var classCfg: WindowClassConfig
  classCfg.name      = "libWinDemoClass"
  classCfg.wndProc   = wndProc
  classCfg.hInstance = hInst
  classCfg.style     = CS_HREDRAW or CS_VREDRAW or CS_DBLCLKS

  let atom = registerWindowClass(classCfg)
  if atom == 0:
    errorBox(nil, "Не удалось зарегистрировать класс окна:\n" &
      getLastErrorMsg())
    return 1

  # Создаём главное окно
  let hwnd = createMainWindow(
    "libWinDemoClass",
    "Демо libWin.nim — Windows GUI на Nim",
    hInst, 860, 540)

  if hwnd == nil:
    errorBox(nil, "Не удалось создать окно:\n" & getLastErrorMsg())
    return 1

  # Устанавливаем меню
  discard SetMenu(hwnd, buildAppMenu())

  # Центрируем и показываем
  centerWindow(hwnd)
  showAndUpdate(hwnd, cmdShow)

  # Запускаем цикл сообщений
  result = INT(runMessageLoop())

# ============================================================
# Стандартная точка входа для Windows GUI-приложения
# ============================================================
when isMainModule:
  discard WinMain(
    GetModuleHandleW(nil), nil, nil, SW_SHOWDEFAULT)


