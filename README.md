# Obsidian Gorilla

Кастомная UI-библиотека Roblox / Luau. Версия **1.1.0**.

Основана на [Obsidian](https://github.com/deividcomsono/Obsidian) и
[ветке uhfork](https://github.com/uhfork/Obsidian). Лицензия MIT сохранена в `LICENSE`.

## Что добавлено

- История уведомлений с временем, счётчиком непрочитанных и автоматическим
  сбросом: после 50 записей следующее уведомление начинает новый список.
- Перемещение истории за заголовок и изменение размера за нижний правый угол.
- Кнопка настроек рядом с поиском: прозрачность подложек, переливание палитры,
  переключатели/скорость анимаций и направление перехода вкладок.
- Edit layout: перенос вкладок и групп без дополнительных видимых захватов.
  Короткий клик переключает вкладку; группы переносятся между колонками своей вкладки.
- Сохранение оформления и расположения в текущем place на этом устройстве.
- Исправление движения/изменения размера окна во время удержания мыши.
- Фоновые изображения удалены; старые методы возвращают `false` для совместимости.

## Загрузка

Для среды с поддержкой `game:HttpGet` и `loadstring`:

```lua
local repo = "https://raw.githubusercontent.com/Cruise124/obsidian-gorilla/main/"

local Library = loadstring(game:HttpGet(repo .. "Library.lua"))()
local ThemeManager = loadstring(game:HttpGet(repo .. "addons/ThemeManager.lua"))()
local SaveManager = loadstring(game:HttpGet(repo .. "addons/SaveManager.lua"))()

ThemeManager:SetLibrary(Library)
SaveManager:SetLibrary(Library)

local Window = Library:CreateWindow({
    Title = "GORILLA",
    Footer = "Obsidian Gorilla " .. Library.Version,
    SidebarCompacted = false,
    ShowCustomCursor = false,
})

local Main = Window:AddTab("Main")
local Group = Main:AddLeftGroupbox("Controls")
Group:AddCheckbox("ExampleToggle", { Text = "Example", Default = false })

-- После создания вкладок, групп и установки стартовой темы:
Library:FinishInterfaceSetup()
```

Полный самостоятельный пример — [Example.lua](Example.lua).
Он загружает этот форк и комплектные дополнения, создаёт тестовые контролы,
настройки тем и конфигураций. Игровой логики в примере нет.

Основной ThemeManager находится в `addons/ThemeManager.lua`.
Файл `ThemeManager.lua` в корне — идентичная копия для существующих загрузчиков.
Загружай библиотеку и дополнения из одного комплекта обновления.

## Настройки интерфейса

Нажми шестерёнку рядом с историей. Если иконки недоступны, кнопки обозначаются
буквами `S` (настройки) и `H` (история). По нажатию создаётся вкладка `Interface`.

- **Appearance / Panel transparency**: прозрачность подложек 0–90%; текст остаётся читаемым.
- **Color cycling**: плавная смена оттенка. Длительность оборота — 2–60 секунд.
- **Animated palette colors**: отдельный выбор Background, Main, Accent, Outline
  и Font Color. Обычные color picker задают базовые цвета. Выключение переливания
  возвращает их; временные оттенки не заменяют выбранные цвета.
- **Animations**: анимации окна, вкладок, групп, списков и выбора клавиш;
  скорость 0.25x–3x. Скорость не сокращает время показа уведомления.
- **Layout editor**: перетаскивание вкладки или заголовка группы. Перенос начинается
  после движения на 6 пикселей. Кнопки сворачивания групп остаются доступными.
- **Reset layout** возвращает исходные порядок и колонки. Отдельные контролы внутри
  группы и вложенные вкладки таббоксов не переставляются.

## Сохранение интерфейса

В `Interface / Remember interface` доступны автосохранение, `Save now`,
`Reload saved interface` и `Forget saved interface`.

Сохраняются порядок/колонки групп и вкладок, геометрия истории, прозрачность,
базовые цвета и параметры переливания, масштаб и настройки анимаций.
Изменения записываются с задержкой до 0.5 секунды и при `Library:Unload()`.
Содержимое уведомлений и состояния игровых контролов в этот файл не входят.
Обычные конфигурации контролов отдельно обслуживает SaveManager.

Файл `obsidian-gorilla-ui-<GameId>-<PlaceId>.json` находится в файловой рабочей
папке среды запуска. Требуются `readfile`, `writefile` и `isfile`; для удаления —
`delfile`. Без них интерфейс работает, а сохранение недоступно.
`Forget saved interface` удаляет файл и выключает автосохранение текущего сеанса.

В конце создания собственного меню вызывай `Library:FinishInterfaceSetup()`:
это восстанавливает сохранённое оформление после стартовой темы. Комплектный
ThemeManager также вызывает метод после построения своей панели. Группы и вкладки,
созданные позднее, восстанавливаются по своим ключам при регистрации.
Для стабильного восстановления сохраняй названия вкладок и групп между запусками;
одинаковые имена в одной области различаются порядком создания.

Повреждённый или несовместимый файл настроек не должен останавливать меню.
Методы сохранения/загрузки возвращают `success, error`; последняя ошибка доступна
в `Library.InterfaceStorageError`.

## Roblox Studio

В обычном LocalScript нет загрузки через `loadstring` и файловых функций среды.
Используй комплектный [Demo.client.luau](Demo.client.luau):

1. Создай папку `ReplicatedStorage/ObsidianCustom`.
2. Создай внутри ModuleScript `Library` из `Library.lua`.
3. Помести содержимое `Demo.client.luau` в LocalScript в `StarterPlayer/StarterPlayerScripts`.
4. Нажми Play. Клавиша демо — RightShift.

С установленным Rojo:

```powershell
rojo build default.project.json -o ObsidianGorilla.rbxlx
```

Открой полученный place в Studio. Rojo-сборка этого комплекта не проверялась.
Studio-демо не подключает файловые дополнения ThemeManager/SaveManager.

## Методы расширения

Типы находятся в [Library.d.luau](Library.d.luau). Основные новые методы:

```lua
Library:SetWindowTransparency(0.25)
Library:SetPaletteCycleEnabled(true)
Library:SetPaletteCycleTarget("AccentColor", true)
Library:SetAnimationSpeed(1.5)
Library:SetLayoutEditMode(true)
Library:ResetLayout()

local history = Library:GetNotificationHistory()
local snapshot = Library:GetInterfaceSettingsSnapshot()
local success, message = Library:SaveInterfaceSettings()
```

## Статус проверки

Все Lua/Luau-файлы комплекта проходят компиляцию официальным Luau CLI 0.750.
Проверены хранение истории, ввод мыши/тача, масштаб, редактор расположения,
палитра/прозрачность и сохранение интерфейса. Автопроверки запускают исходные
функции с моделями событий, GUI-объектов и файлового доступа.

Это не заменяет запуск движка: новое сохранение, обновлённый пример и Studio-демо
ещё не проверены в живом Roblox. Типы проверены на синтаксис и наличие методов;
полная проверка типов с Roblox API здесь не выполнялась.

Список изменений — [CHANGELOG.md](CHANGELOG.md).
