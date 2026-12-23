# Карта BeeSwormFIX

В файле 86 293 объекта, включая 1 798 скриптов. Дерево [tree.tsv](tree.tsv) содержит ID, родителя, класс, имя и путь к исходнику. Корень имеет ID 0. [scripts.json](scripts.json) связывает объекты Roblox с файлами в [src](src) и показывает, какие скрипты включены. Суффикс __ID различает одноимённые объекты. ID относятся к этой выгрузке.

## Куда смотреть при следующей правке

| Задача | Путь и точки входа |
| --- | --- |
| Запуск сервера | [BootstrapServer](src/ServerScriptService/BootstrapServer.server.luau) создаёт профили, каталоги, обработчики действий, цикл пчёл и токенов. |
| Ульи | [BSSBridge](src/ServerScriptService/BSSBridge.luau) при запуске переносит Workspace.HiveTEST1…6 в Workspace.Honeycombs.Hive1…6. Platform.Circle становится ClaimHiveCircle. Папка HivePlatforms в этом файле пустая. |
| Соты и имя | [BSSCore](src/ServerScriptService/BSSCore.luau) содержит claimHive, resetHive, setSign и styleHook. У каждого улья 5 × 8 сот. Например, Cells → C1,2 → Cell отвечает за обводку, Backplate за основание. Лицо и уровень создаёт styleHiveCellVisual в BootstrapServer. |
| Превращение пыльцы в мёд | [BeeSwormClient](src/StarterPlayer/StarterPlayerScripts/BeeSwormClient.client.luau) показывает Convert Pollen. ActionRemote → ToggleMakeHoney → handleToggleMakeHoney. На сервере atOwnHive проверяет владельца и дистанцию до круга. updateAllBeesAndTokens проводит обмен при возврате пчелы. |
| Профили | BSSCore, FIELDS, snapshot и applyData. Хранилища BSSFixProfiles_v1 и BSSFixIndex_v1. Inventory содержит игровые яйца, желе и Treat. Другие предметы идут в Collectables. |
| Одежда | [BSSGear](src/ServerScriptService/BSSGear.luau) сопоставляет DebugTEST1 и TestDummy через SPECS и DUMMIES. Для примерки важны мировые положения обеих моделей в Studio. Название манекена молота в файле — TestDummyHonneyHammer. |
| Крепления | [GearAttachmentManager](src/ReplicatedStorage/Shared/Utils/GearAttachmentManager.luau) использует BSSMount. При выдаче cloneGear сохраняет крепление внутри Model. Масштаб задан в BSSCore.CHARACTER_SCALE. |
| Инструменты | В BSSGear таблицы SHAFT и FORWARD задают оси и горизонтальный хват. [BSSClient](src/StarterPlayer/StarterPlayerScripts/BSSClient.client.luau) управляет плечом в PreSimulation. [BeeSwormCombat](src/ServerScriptService/BeeSwormCombat.luau) задаёт сбор и форму удара. |
| Интерфейс | В StarterPlayer.StarterPlayerScripts работают MeterHUDInit для верхней пары счётчиков, BSSInterface для вкладок Items, Bees, Gear, BeeSwormHudClient для эффектов и BSSClient для Claim Hive. |
| Панель F2 | [BSSAdminUI](src/StarterPlayer/StarterPlayerScripts/BSSAdminUI.client.luau) → BSSAdminRF для доступа и профилей, BeeSwormAdmin для выдачи, баффов и скорости. Старый BeeSwormAdminPanel сразу завершает работу. |
| Права и каталоги | [BeeSwormExt](src/ServerScriptService/BeeSwormExt.luau) проверяет isAdmin и строит списки токенов. [BeeSwormAdminServer](src/ServerScriptService/BeeSwormAdminServer.luau) проверяет команды, [BSSAdmin](src/ServerScriptService/BSSAdmin.luau) работает с профилями. Источник Gear — GEAR_CATEGORY_META в BootstrapServer. |

## Управление

- На свободном круге нажать E. Перетащить яйцо из Items на пустую соту. С пыльцой вернуться к своему кругу и нажать E для запуска или остановки конвертации.
- В F2 → Cheats можно установить скорость ходьбы для me или ника на сервере. Пустая скорость вернёт обычные бонусы. Скорость полёта настраивается отдельно. F переключает полёт, WASD задаёт направление, пробел поднимает, Ctrl или Q опускают.
- В Gear выбрать получателя и нажать «Выдать» или «Выдать и надеть». Поиск Coconut Backpack ведёт к Coconut Canister. Доступны 74 позиции, включая 22 инструмента. Для нового молота из Gear исходная область удара 5 × 5. Ранее сохранённые настройки сохраняются.
- В Tokens указать игрока, поле и количество. Поиск работает по имени и типу. Ноль при спавне заполняет всё поле. 140 предметов включают 49 моделей из Beequips_NOTNOW, которые можно получить как предметы. Отдельная механика их надевания на пчёл не добавлялась. Для вариантов способностей без собственной игровой логики используются родственные эффекты из ABILITY_DEFS. Список соответствий находится в Ext.init.

[Итоговый RBXL](https://github.com/mihalo123890-hue/Buzz/blob/main/BeeSwormFIX.rbxl) · [Проверки](https://github.com/mihalo123890-hue/Debug/tree/main/BeeSwormFIX)

SHA-256 файла `E6BBC1998733CB83F3AC6D32E6C60800BF65A84868D91AC8D00B536DDDE4A16C`
