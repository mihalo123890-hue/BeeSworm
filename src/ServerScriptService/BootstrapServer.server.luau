-- BeeSworm Fixed Authoritative Game Server
-- Implements:
--   * Clean player CoreStats (Honey, Pollen, Capacity, BeeCount)
--   * Starter Backpack (Pouch) & Collector (Scooper) auto-equipping
--   * Fast spatial-indexed Flower harvesting & automatic regrowth (11,830 flowers)
--   * Claiming any of the 6 Hives (Hive1..Hive6) + clean reset on disconnect
--   * Hatching Eggs, Royal Jelly transformation, Treat leveling + live 3D Hex Cell visuals
--   * Live 3D Flying Bees AI (Follow, Field Gathering, Ability Tokens, Make Honey conversion)
--   * Working Shops & Egg Dispenser (Backpacks, Collectors, Eggs, Royal Jelly, Treats)
--   * Studio / Admin test commands (;honey, ;addhoney, ;egg, ;gear, ;bees, ;reset)
--   * Legacy RemoteFunction compatibility so old client code never hangs

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local TextChatService = game:GetService("TextChatService")

print("[BeeSwormServer] Starting...")
local BSSBridge = require(game:GetService("ServerScriptService"):WaitForChild("BSSBridge"))

local GearAttachmentManager = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Utils"):WaitForChild("GearAttachmentManager"))
local AssetsFolder = ReplicatedStorage:WaitForChild("Assets")
local BackpackModels = AssetsFolder:WaitForChild("BackpackModels")
local CollectorModels = AssetsFolder:WaitForChild("CollectorModels")
local BeeModels = AssetsFolder:WaitForChild("BeeModels")
local ParachuteModels = AssetsFolder:FindFirstChild("ParachuteModels")
local AccessoriesFolder = ReplicatedStorage:FindFirstChild("Game")
	and ReplicatedStorage.Game:FindFirstChild("Equipment")
	and ReplicatedStorage.Game.Equipment:FindFirstChild("Accessories")

local BeeTypes = nil
pcall(function()
	BeeTypes = require(ReplicatedStorage:WaitForChild("Game"):WaitForChild("BeesAndHive"):WaitForChild("BeeTypes"))
end)

-- ==================== REMOTES ====================
local RemotesFolder = ReplicatedStorage:FindFirstChild("BeeSwormRemotes")
if not RemotesFolder then
	RemotesFolder = Instance.new("Folder")
	RemotesFolder.Name = "BeeSwormRemotes"
	RemotesFolder.Parent = ReplicatedStorage
end

local function ensureRemote(className, name)
	local r = RemotesFolder:FindFirstChild(name)
	if not r then
		r = Instance.new(className)
		r.Name = name
		r.Parent = RemotesFolder
	end
	return r
end

local ActionRemote = ensureRemote("RemoteEvent", "ActionRemote")
local StateRemote = ensureRemote("RemoteEvent", "StateRemote")
local GetStateRemote = ensureRemote("RemoteFunction", "GetState")

local Hooks = {} -- хуки расширения (BeeSwormExt)
-- ==================== CATALOGS ====================
local BACKPACKS = {
	Pouch = { Order = 1, Capacity = 200, Cost = 0, Shop = "BasicShop", Desc = "Начальный рюкзак. Вмещает 200 пыльцы." },
	Jar = { Order = 2, Capacity = 750, Cost = 650, Shop = "BasicShop", Desc = "Прочная банка. Вмещает 750 пыльцы." },
	Backpack = { Order = 3, Capacity = 3500, Cost = 5500, Shop = "BasicShop", Desc = "Вместительный рюкзак. Вмещает 3,500 пыльцы." },
	Canister = { Order = 4, Capacity = 10000, Cost = 22000, Shop = "BasicShop", Desc = "Технологичная канистра. Вмещает 10,000 пыльцы." },
	["Mega-Jug"] = { Order = 5, Capacity = 25000, Cost = 50000, Shop = "ProShop", Desc = "Огромный кувшин! Вмещает 25,000 пыльцы." },
	Compressor = { Order = 6, Capacity = 50000, Cost = 160000, Shop = "ProShop", Desc = "Сжимает пыльцу до 50,000 единиц." },
	["Elite Barrel"] = { Order = 7, Capacity = 125000, Cost = 650000, Shop = "ProShop", Desc = "Элитная бочка на 125,000 пыльцы." },
	["Port-O-Hive"] = { Order = 8, Capacity = 250000, Cost = 1250000, Shop = "ProShop", Desc = "Мини-улей за спиной! Вмещает 250,000 пыльцы." },
	["Red Port-O-Hive"] = { Order = 9, Capacity = 400000, Cost = 12500000, RedMult = 1.25, Shop = "RedHQ", Desc = "Красный Порто-Улей на 400,000 пыльцы (+25% красной)." },
	["Blue Port-O-Hive"] = { Order = 10, Capacity = 400000, Cost = 12500000, BlueMult = 1.25, Shop = "BlueHQ", Desc = "Синий Порто-Улей на 400,000 пыльцы (+25% синей)." },
	["Porcelain Port-O-Hive"] = { Order = 11, Capacity = 600000, Cost = 250000000, WhiteMult = 1.25, Shop = "Mountaintop", Desc = "Фарфоровый мини-улей на 600,000 пыльцы (+25% белой)." },
	["Coconut Canister"] = { Order = 12, Capacity = 1500000, Cost = 2500000000, PollenMult = 1.25, Shop = "CoconutShop", Desc = "Кокосовая канистра на 1,500,000 пыльцы (+25% сбора)!" },
}

-- Extra wearable templates are available through admin grants only.
BACKPACKS["Debug-Bag"] = { Order = 13, Capacity = BACKPACKS["Coconut Canister"].Capacity, AdminOnly = true, Shop = "AdminOnly" }
BACKPACKS["Coconut Canister Old"] = table.clone(BACKPACKS["Debug-Bag"])
BACKPACKS["Coconut Canister Old"].Order = 14
local COLLECTORS = {
	Scooper = { Order = 1, Cost = 0, Cooldown = 0.75, Power = 2, Range = 6.5, MaxPatches = 3, Mode = "Front", Shop = "BasicShop", Desc = "Начальная лопатка. Собирает по 2 пыльцы с 3 цветов перед тобой." },
	Rake = { Order = 2, Cost = 800, Cooldown = 0.65, Power = 3, Range = 7.5, MaxPatches = 4, Mode = "Front", Shop = "BasicShop", Desc = "Грабли. Собирают по 3 пыльцы с 4 цветов." },
	Clippers = { Order = 3, Cost = 2200, Cooldown = 0.55, Power = 9, Range = 6.5, MaxPatches = 2, Mode = "Front", Shop = "BasicShop", Desc = "Секатор. Собирает по 9 пыльцы с 2 цветов." },
	Magnet = { Order = 4, Cost = 5500, Cooldown = 0.75, Power = 2, Range = 8.5, MaxPatches = 9, Mode = "Around", Shop = "BasicShop", Desc = "Магнит. Собирает по 2 пыльцы с 9 цветов вокруг." },
	Vacuum = { Order = 5, Cost = 14000, Cooldown = 0.75, Power = 3, Range = 9.5, MaxPatches = 13, Mode = "Around", Shop = "BasicShop", Desc = "Пылесос. Собирает по 3 пыльцы с 13 цветов вокруг." },
	["Super-Scooper"] = { Order = 6, Cost = 40000, Cooldown = 0.5, Power = 5, Range = 9.0, MaxPatches = 6, Mode = "Front", Shop = "ProShop", Desc = "Супер-лопатка. Быстро собирает с 6 цветов." },
	Pulsar = { Order = 7, Cost = 125000, Cooldown = 0.9, Power = 3, Range = 13.0, MaxPatches = 25, Mode = "Around", Shop = "ProShop", Desc = "Пульсар. Собирает по 3 пыльцы с 25 цветов вокруг." },
	["Electro-Magnet"] = { Order = 8, Cost = 300000, Cooldown = 0.5, Power = 5, Range = 9.5, MaxPatches = 11, Mode = "Around", Shop = "ProShop", Desc = "Электромагнит. Мощный сбор вокруг." },
	Scissors = { Order = 9, Cost = 850000, Cooldown = 0.45, Power = 25, Range = 7.0, MaxPatches = 3, Mode = "Front", Shop = "ProShop", Desc = "Ножницы. Огромная сила сбора с ближних цветов." },
	["Honey Dipper"] = { Order = 10, Cost = 1500000, Cooldown = 0.85, Power = 4, Range = 15.0, MaxPatches = 36, Mode = "Around", Shop = "ProShop", Desc = "Ложка для мёда. Собирает сразу с 36 цветов вокруг!" },
	Scythe = { Order = 11, Cost = 3500000, Cooldown = 0.47, Power = 7, RedMult = 2, Range = 12.0, MaxPatches = 9, Mode = "Front", Shop = "RedHQ", Desc = "Коса. x2 к красным цветам!" },
	["Bubble Wand"] = { Order = 12, Cost = 3500000, Cooldown = 0.55, Power = 7, BlueMult = 2, Range = 11.0, MaxPatches = 10, Mode = "Front", Shop = "BlueHQ", Desc = "Палочка пузырей. x2 к синим цветам!" },
	["Golden Rake"] = { Order = 13, Cost = 20000000, Cooldown = 0.55, Power = 7, Range = 13.0, MaxPatches = 18, Mode = "Front", Shop = "Mountaintop", Desc = "Золотые грабли. Мощный веерный сбор." },
	["Spark Staff"] = { Order = 14, Cost = 60000000, Cooldown = 0.6, Power = 14, Range = 16.0, MaxPatches = 15, Mode = "Around", Shop = "Mountaintop", Desc = "Искровой посох. Бьёт по лучшим цветам." },
	["Porcelain Dipper"] = { Order = 15, Cost = 150000000, Cooldown = 0.7, Power = 10, Range = 16.0, MaxPatches = 42, Mode = "Around", Shop = "Mountaintop", Desc = "Фарфоровая ложка! Собирает с 42 цветов." },
	["Petal Wand"] = { Order = 16, Cost = 1500000000, Cooldown = 0.65, Power = 18, WhiteMult = 1.6, Range = 18.0, MaxPatches = 34, Mode = "Around", Shop = "Petal Shop", Desc = "Лепестковый жезл! Мощный сбор + бонус к белым цветам." },
	["Sticker-Seeker"] = { Order = 17, Cost = 7000000, Cooldown = 0.6, Power = 9, Range = 12.0, MaxPatches = 16, Mode = "Around", Shop = "ProShop", Desc = "Искатель стикеров. Собирает с 16 цветов вокруг." },
	["Bow Rake"] = { Order = 18, Cost = 5000000, Cooldown = 0.58, Power = 8, Range = 12.0, MaxPatches = 15, Mode = "Front", Shop = "ProShop", Desc = "Изогнутые грабли. Быстрый сбор с 15 цветов." },
	["Honey Hammer"] = { Order = 19, Cost = 500000000, Cooldown = 0.75, Power = 24, Range = 17.0, MaxPatches = 36, Mode = "Around", Shop = "AdminOnly", AdminOnly = true, Desc = "Медовый молот! Мощнейший удар по полю." },
	["Dark Scythe"] = { Order = 20, Cost = 25000000000, Cooldown = 0.45, Power = 32, RedMult = 2.6, Range = 19.0, MaxPatches = 42, Mode = "Front", Shop = "RedHQ", Desc = "Тёмная коса! Эндгейм инструмент красных пчеловодов (x2.6 к красным)!" },
	["Tide Popper"] = { Order = 21, Cost = 25000000000, Cooldown = 0.52, Power = 30, BlueMult = 2.6, Range = 20.0, MaxPatches = 44, Mode = "Around", Shop = "BlueHQ", Desc = "Тайд Попер! Эндгейм инструмент синих пчеловодов (x2.6 к синим)!" },
	["Gummyballer"] = { Order = 22, Cost = 50000000000, Cooldown = 0.55, Power = 36, WhiteMult = 2.5, PollenMult = 1.35, Range = 21.0, MaxPatches = 49, Mode = "Around", Shop = "MasterRoomShop", Desc = "Гамми Болер! Легендарный эндгейм инструмент (49 цветов, x2.5 к белым)!" },
}

local MASKS = {
	Helmet = { Order = 1, Cost = 30000, CapMult = 1.10, PollenMult = 1.05, Shop = "BasicShop", Desc = "Шлем пчеловода. +10% вместимость, +5% пыльцы." },
	["Propeller Hat"] = { Order = 2, Cost = 2500000, CapMult = 1.20, SpeedBonus = 1.5, PollenMult = 1.10, Shop = "ProShop", Desc = "Шляпа с пропеллером. +20% вместимость, +10% пыльцы." },
	["Beekeeper's Mask"] = { Order = 3, Cost = 20000000, CapMult = 1.35, PollenMult = 1.20, Shop = "Mountaintop", Desc = "Маска пчеловода. +35% вместимость, +20% пыльцы." },
	["Honey Mask"] = { Order = 4, Cost = 100000000, CapMult = 1.50, PollenMult = 1.25, ConvertMult = 1.5, Shop = "MasterRoomShop", Desc = "Медовая маска! +50% вместимость, x1.5 переработка." },
	["Bubble Mask"] = { Order = 5, Cost = 100000000, CapMult = 1.45, BlueMult = 1.5, Shop = "BlueHQ", Desc = "Пузырьковая маска! +45% вместимость, x1.5 к синей пыльце." },
	["Fire Mask"] = { Order = 6, Cost = 100000000, CapMult = 1.45, RedMult = 1.5, Shop = "RedHQ", Desc = "Огненная маска! +45% вместимость, x1.5 к красной пыльце." },
	["Diamond Mask"] = { Order = 7, Cost = 5000000000, CapMult = 2.50, BlueMult = 1.75, ConvertMult = 1.5, Shop = "DiamondMaskShop", Desc = "Алмазная маска! x2.5 вместимость, x1.75 к синей пыльце!" },
	["Demon Mask"] = { Order = 8, Cost = 5000000000, CapMult = 1.75, RedMult = 2.0, PollenMult = 1.35, Shop = "LavaShop", Desc = "Демоническая маска! x2 к красной пыльце, +75% вместимость!" },
	["Gummy Mask"] = { Order = 9, Cost = 5000000000, CapMult = 2.0, WhiteMult = 2.0, PollenMult = 1.35, Shop = "MasterRoomShop", Desc = "Гамми Маска! x2 к белой пыльце и вместимости!" },
	["Strange Goggles"] = { Order = 10, Cost = 7777777, CapMult = 1.30, PollenMult = 1.25, Shop = "MasterRoomShop", Desc = "Странные очки. +30% вместимость, +25% пыльцы." },
	["B.B.M. Mask"] = { Order = 11, Cost = 1000000000, CapMult = 1.65, PollenMult = 1.40, Shop = "MasterRoomShop", Desc = "Маска Bubble Bee Man! +65% вместимость, +40% пыльцы." },
	["Mondo B.B.M. Mask"] = { Order = 12, Cost = 10000000000, CapMult = 2.25, PollenMult = 1.60, SpeedBonus = 3, Shop = "MasterRoomShop", Desc = "Мондо Маска B.B.M.! Огромный бонус ко всем статам!" },
}

local BOOTS = {
	["Basic Boots"] = { Order = 1, Cost = 4400, SpeedBonus = 4, JumpBonus = 4, PollenMult = 1.05, Shop = "BasicShop", Desc = "Базовые ботинки. +4 к скорости, +4 к прыжку." },
	["Hiking Boots"] = { Order = 2, Cost = 2200000, SpeedBonus = 6, JumpBonus = 10, PollenMult = 1.12, Shop = "ProShop", Desc = "Походные ботинки. +6 к скорости, +10 к прыжку." },
	["Beekeeper's Boots"] = { Order = 3, Cost = 15000000, SpeedBonus = 8, JumpBonus = 14, PollenMult = 1.20, Shop = "Mountaintop", Desc = "Ботинки пчеловода. +8 к скорости, +14 к прыжку, +20% пыльцы." },
	["Coconut Clogs"] = { Order = 4, Cost = 10000000000, SpeedBonus = 12, JumpBonus = 18, WhiteMult = 1.25, PollenMult = 1.25, Shop = "CoconutShop", Desc = "Кокосовые сабо! +12 к скорости, +18 к прыжку, +25% пыльцы." },
	["Gummy Boots"] = { Order = 5, Cost = 100000000000, SpeedBonus = 16, JumpBonus = 24, PollenMult = 1.45, CapMult = 1.15, Shop = "MasterRoomShop", Desc = "Гамми Ботинки! +16 к скорости, +24 к прыжку, +45% пыльцы!" },
}

BOOTS["Boot Test"] = { Order = 6, AdminOnly = true, Shop = "AdminOnly" }

local LEFT_GUARDS = {
	["Bomber Guard"] = { Order = 1, Cost = 200000, CapBonus = 1500, PollenMult = 1.08, Shop = "BasicShop", Desc = "Левый наплечник Бомбера. +1,500 вместимость, +8% пыльцы." },
	["Looker Guard"] = { Order = 2, Cost = 650000, CapBonus = 5000, PollenMult = 1.12, Shop = "ProShop", Desc = "Левый наплечник Наблюдателя. +5,000 вместимость, +12% пыльцы." },
	["Red Guard"] = { Order = 3, Cost = 1000000, CapBonus = 10000, RedMult = 1.20, Shop = "RedHQ", Desc = "Красный наплечник. +10,000 вместимость, +20% красной пыльцы." },
	["Elite Red Guard"] = { Order = 4, Cost = 5000000, CapBonus = 25000, RedMult = 1.35, Shop = "RedHQ", Desc = "Элитный красный наплечник. +25,000 вместимость, +35% красной." },
	["Riley Guard"] = { Order = 5, Cost = 30000000, CapBonus = 75000, RedMult = 1.50, Shop = "RedHQ", Desc = "Наплечник Райли. +75,000 вместимость, +50% красной пыльцы." },
	["Crimson Guard"] = { Order = 6, Cost = 200000000, CapBonus = 250000, RedMult = 1.75, PollenMult = 1.15, Shop = "MasterRoomShop", Desc = "Алый наплечник (Crimson Guard)! +250K вместимость, x1.75 к красной!" },
}

local RIGHT_GUARDS = {
	["Brave Guard"] = { Order = 1, Cost = 300000, CapBonus = 1500, PollenMult = 1.08, Shop = "BasicShop", Desc = "Правый наплечник Храбреца. +1,500 вместимость, +8% пыльцы." },
	["Hasty Guard"] = { Order = 2, Cost = 750000, CapBonus = 5000, SpeedBonus = 3, Shop = "ProShop", Desc = "Правый наплечник Скорости. +5,000 вместимость, +3 к скорости." },
	["Blue Guard"] = { Order = 3, Cost = 1000000, CapBonus = 10000, BlueMult = 1.20, Shop = "BlueHQ", Desc = "Синий наплечник. +10,000 вместимость, +20% синей пыльцы." },
	["Elite Blue Guard"] = { Order = 4, Cost = 5000000, CapBonus = 25000, BlueMult = 1.35, Shop = "BlueHQ", Desc = "Элитный синий наплечник. +25,000 вместимость, +35% синей." },
	["Bucko Guard"] = { Order = 5, Cost = 30000000, CapBonus = 75000, BlueMult = 1.50, Shop = "BlueHQ", Desc = "Наплечник Бако. +75,000 вместимость, +50% синей пыльцы." },
	["Cobalt Guard"] = { Order = 6, Cost = 200000000, CapBonus = 250000, BlueMult = 1.75, PollenMult = 1.15, Shop = "MasterRoomShop", Desc = "Кобальтовый наплечник (Cobalt Guard)! +250K вместимость, x1.75 к синей!" },
}

local BELTS = {
	["Belt Pocket"] = { Order = 1, Cost = 14000, CapBonus = 5000, ConvertMult = 1.15, Shop = "BasicShop", Desc = "Поясной карман. +5,000 вместимость, +15% переработка." },
	["Belt Bag"] = { Order = 2, Cost = 440000, CapBonus = 25000, ConvertMult = 1.30, Shop = "ProShop", Desc = "Поясная сумка. +25,000 вместимость, +30% переработка." },
	["Mondo Belt Bag"] = { Order = 3, Cost = 12400000, CapBonus = 75000, ConvertMult = 1.50, PollenMult = 1.10, Shop = "Mountaintop", Desc = "Мондо поясная сумка. +75,000 вместимость, +50% переработка." },
	["Honeycomb Belt"] = { Order = 4, Cost = 75000000, CapBonus = 150000, CapMult = 1.25, ConvertMult = 1.75, Shop = "MasterRoomShop", Desc = "Сотовый пояс! +150K и +25% к вместимости, x1.75 переработка." },
	["Petal Belt"] = { Order = 5, Cost = 15000000000, CapBonus = 300000, CapMult = 1.50, ConvertMult = 2.0, PollenMult = 1.20, Shop = "Petal Shop", Desc = "Лепестковый пояс! +50% вместимость, x2 переработка!" },
	["Coconut Belt"] = { Order = 6, Cost = 50000000000, CapBonus = 500000, CapMult = 1.75, ConvertMult = 2.25, PollenMult = 1.30, Shop = "CoconutShop", Desc = "Кокосовый пояс! Максимальная вместимость и переработка!" },
}

local PARACHUTES = {
	Parachute = { Order = 1, Cost = 35000, GlideSpeed = 30, FallSpeed = 12, Shop = "BasicShop", Desc = "Парашют! Нажми [Пробел] в воздухе, чтобы плавно парить над полями." },
	Glider = { Order = 2, Cost = 25000000, GlideSpeed = 52, FallSpeed = 7, Shop = "ProShop", Desc = "Глайдер! Быстрое планирование в воздухе на [Пробел]!" },
}

local GEAR_CATEGORY_META = {
	Collector  = { Table = COLLECTORS,   OwnedKey = "OwnedCollectors",  EquippedKey = "EquippedCollector",  Default = "Scooper", Label = "инструмент" },
	Backpack   = { Table = BACKPACKS,    OwnedKey = "OwnedBackpacks",   EquippedKey = "EquippedBackpack",   Default = "Pouch",   Label = "рюкзак" },
	Mask       = { Table = MASKS,        OwnedKey = "OwnedMasks",       EquippedKey = "EquippedMask",       Default = nil,       Label = "маска" },
	Boots      = { Table = BOOTS,        OwnedKey = "OwnedBoots",       EquippedKey = "EquippedBoots",      Default = nil,       Label = "ботинки" },
	LeftGuard  = { Table = LEFT_GUARDS,  OwnedKey = "OwnedLeftGuards",  EquippedKey = "EquippedLeftGuard",  Default = nil,       Label = "левый наплечник" },
	RightGuard = { Table = RIGHT_GUARDS, OwnedKey = "OwnedRightGuards", EquippedKey = "EquippedRightGuard", Default = nil,       Label = "правый наплечник" },
	Belt       = { Table = BELTS,        OwnedKey = "OwnedBelts",       EquippedKey = "EquippedBelt",       Default = nil,       Label = "пояс" },
	Parachute  = { Table = PARACHUTES,   OwnedKey = "OwnedParachutes",  EquippedKey = "EquippedParachute",  Default = nil,       Label = "парашют" },
}

-- Authentic per-bee abilities from real Bee Swarm Simulator (BeeTypes)
local BEE_ABILITIES = {
	Basic = { "Honey Gift" },
	Bomber = { "Buzz Bomb" },
	Brave = { "Focus" },
	Bumble = { "Blue Bomb" },
	Cool = { "Blue Boost" },
	Hasty = { "Haste" },
	Looker = { "Focus" },
	Rad = { "Red Boost" },
	Rascal = { "Red Bomb" },
	Stubborn = { "Pollen Mark" },
	Bubble = { "Blue Bomb" },
	Bucko = { "Blue Boost" },
	Commander = { "Focus", "Buzz Bomb" },
	Demo = { "Buzz Bomb+" },
	Exhausted = { "Buzz Bomb", "Token Link" },
	Fire = { "Red Bomb+" },
	Frosty = { "Blue Boost", "Blue Bomb+" },
	Honey = { "Honey Gift", "Honey Mark" },
	Rage = { "Rage", "Token Link" },
	Riley = { "Red Boost" },
	Shocked = { "Haste", "Token Link" },
	Baby = { "Baby Love" },
	Carpenter = { "Honey Mark+", "Pollen Mark" },
	Demon = { "Red Bomb", "Red Bomb+" },
	Diamond = { "Blue Boost", "Honey Gift+" },
	Lion = { "Buzz Bomb+" },
	Music = { "Melody", "Focus", "Token Link" },
	Ninja = { "Haste", "Blue Bomb+" },
	Shy = { "Red Boost", "Red Bomb" },
	Buoyant = { "Blue Bomb", "Inflate Balloons", "Surprise Party" },
	Fuzzy = { "Fuzz Bombs", "Buzz Bomb+", "Pollen Haze" },
	Precise = { "Target Practice", "Precise Mark" },
	Spicy = { "Inferno", "Rage", "Flame Fuel" },
	Tadpole = { "Blue Boost", "Summon Frog", "Baby Love" },
	Vector = { "Pollen Mark+", "Triangulate", "Mark Surge" },
	Bear = { "Bear Morph" },
	Cobalt = { "Blue Pulse", "Blue Bomb Sync" },
	Crimson = { "Red Pulse", "Red Bomb Sync" },
	Digital = { "Glitch", "Mind Hack" },
	Festive = { "Festive Gift", "Festive Mark", "Red Bomb+" },
	Gummy = { "Gumdrop Barrage", "Glob" },
	Photon = { "Beamstorm", "Haste" },
	Puppy = { "Fetch", "Puppy Love" },
	Tabby = { "Scratch", "Tabby Love" },
	Vicious = { "Impale", "Blue Bomb+" },
	Windy = { "White Boost", "Rain Cloud", "Tornado" },
}

local ABILITY_DEFS = {
	["Buzz Bomb"]        = { Icon = "rbxassetid://1442725244", Color = Color3.fromRGB(255, 245, 215), Kind = "Bomb",  BombColor = "White", Radius = 11, Patches = 13, Power = 10, Desc = "Взрыв пыльцы (белые цветы)!" },
	["Buzz Bomb+"]       = { Icon = "rbxassetid://1442764904", Color = Color3.fromRGB(255, 230, 130), Kind = "Bomb",  BombColor = "White", Radius = 14, Patches = 25, Power = 16, Desc = "Большой взрыв пыльцы+!" },
	["Red Bomb"]         = { Icon = "rbxassetid://1442725244", Color = Color3.fromRGB(255, 80, 70),   Kind = "Bomb",  BombColor = "Red",   Radius = 11, Patches = 13, Power = 11, Desc = "Красная бомба!" },
	["Red Bomb+"]        = { Icon = "rbxassetid://1442764904", Color = Color3.fromRGB(255, 55, 45),   Kind = "Bomb",  BombColor = "Red",   Radius = 14, Patches = 25, Power = 18, Desc = "Красная бомба+!" },
	["Blue Bomb"]        = { Icon = "rbxassetid://1442725244", Color = Color3.fromRGB(70, 165, 255),  Kind = "Bomb",  BombColor = "Blue",  Radius = 11, Patches = 13, Power = 11, Desc = "Синяя бомба!" },
	["Blue Bomb+"]       = { Icon = "rbxassetid://1442764904", Color = Color3.fromRGB(45, 130, 255),  Kind = "Bomb",  BombColor = "Blue",  Radius = 14, Patches = 25, Power = 18, Desc = "Синяя бомба+!" },
	["Fuzz Bombs"]       = { Icon = "rbxassetid://4889322534", Color = Color3.fromRGB(240, 235, 255), Kind = "Bomb",  BombColor = "White", Radius = 16, Patches = 29, Power = 20, Desc = "Пушистые бомбы — огромный сбор!" },
	["Red Boost"]        = { Icon = "rbxassetid://1442859163", Color = Color3.fromRGB(255, 70, 65),   Kind = "Buff",  Buff = "RedBoost",   Dur = 15, MaxStacks = 10, Desc = "+20% красной пыльцы" },
	["Blue Boost"]       = { Icon = "rbxassetid://1442863423", Color = Color3.fromRGB(65, 165, 255),  Kind = "Buff",  Buff = "BlueBoost",  Dur = 15, MaxStacks = 10, Desc = "+20% синей пыльцы" },
	["White Boost"]      = { Icon = "rbxassetid://3877732821", Color = Color3.fromRGB(245, 248, 255), Kind = "Buff",  Buff = "WhiteBoost", Dur = 15, MaxStacks = 10, Desc = "+20% белой пыльцы" },
	["Haste"]            = { Icon = "rbxassetid://2594635926", Color = Color3.fromRGB(235, 245, 255), Kind = "Buff",  Buff = "Haste",      Dur = 20, MaxStacks = 10, Desc = "+8% к скорости бега!" },
	["Focus"]            = { Icon = "rbxassetid://1629649299", Color = Color3.fromRGB(110, 245, 130), Kind = "Buff",  Buff = "Focus",      Dur = 20, MaxStacks = 10, Desc = "+12% крит-сбор пыльцы!" },
	["Melody"]           = { Icon = "rbxassetid://1674271766", Color = Color3.fromRGB(255, 230, 95),  Kind = "Buff",  Buff = "Melody",     Dur = 20, MaxStacks = 1,  Desc = "Мелодия: +65% крит-силы!" },
	["Rage"]             = { Icon = "rbxassetid://1442700745", Color = Color3.fromRGB(255, 95, 50),   Kind = "Buff",  Buff = "Rage",       Dur = 30, MaxStacks = 3,  Desc = "Ярость: +20% силы сбора!" },
	["Baby Love"]        = { Icon = "rbxassetid://1472256444", Color = Color3.fromRGB(120, 235, 255), Kind = "Buff",  Buff = "BabyLove",   Dur = 30, MaxStacks = 1,  Desc = "Baby Love: x2 пыльца!" },
	["Inspire"]          = { Icon = "rbxassetid://2000457501", Color = Color3.fromRGB(255, 225, 70),  Kind = "Buff",  Buff = "Inspire",    Dur = 10, MaxStacks = 5,  Desc = "Вдохновение: +50% пыльца!" },
	["Bear Morph"]       = { Icon = "rbxassetid://1472425802", Color = Color3.fromRGB(175, 125, 75),  Kind = "Buff",  Buff = "BearMorph",  Dur = 30, MaxStacks = 1,  Desc = "Bear Morph: x2 пыльца и +4 скорость!" },
	["Flame Fuel"]       = { Icon = "rbxassetid://4528208186", Color = Color3.fromRGB(255, 115, 35),  Kind = "Buff",  Buff = "RedBoost",   Dur = 20, MaxStacks = 10, Desc = "Огненное топливо: +красный сбор!" },
	["Blue Bomb Sync"]   = { Icon = "rbxassetid://1874692303", Color = Color3.fromRGB(65, 170, 255),  Kind = "Buff",  Buff = "BlueBoost",  Dur = 30, MaxStacks = 10, Desc = "Blue Bomb Sync: +синяя пыльца!" },
	["Red Bomb Sync"]    = { Icon = "rbxassetid://1874704640", Color = Color3.fromRGB(255, 75, 75),   Kind = "Buff",  Buff = "RedBoost",   Dur = 30, MaxStacks = 10, Desc = "Red Bomb Sync: +красная пыльца!" },
	["Tabby Love"]       = { Icon = "rbxassetid://1758433189", Color = Color3.fromRGB(255, 195, 95),  Kind = "Buff",  Buff = "TabbyLove",  Dur = 9999, MaxStacks = 100, Desc = "Tabby Love: постоянный бонус к сбору!" },
	["Puppy Love"]       = { Icon = "rbxassetid://2324348556", Color = Color3.fromRGB(255, 210, 145), Kind = "Gift",  HoneyMult = 1.6, Desc = "Puppy Love: +мёд и радость улья!" },
	["Token Link"]       = { Icon = "rbxassetid://1629547638", Color = Color3.fromRGB(255, 250, 140), Kind = "Link",  Desc = "Связь токенов — собраны все токены на поле!" },
	["Honey Gift"]       = { Icon = "rbxassetid://1472135114", Color = Color3.fromRGB(255, 200, 35),  Kind = "Gift",  HoneyMult = 1.0, Desc = "Подарок мёда!" },
	["Honey Gift+"]      = { Icon = "rbxassetid://1472135114", Color = Color3.fromRGB(255, 225, 65),  Kind = "Gift",  HoneyMult = 2.5, Desc = "Большой подарок мёда+!" },
	["Festive Gift"]     = { Icon = "rbxassetid://2659216738", Color = Color3.fromRGB(255, 75, 85),   Kind = "Gift",  HoneyMult = 3.5, Desc = "Праздничный подарок мёда!" },
	["Honey Mark"]       = { Icon = "rbxassetid://2499514197", Color = Color3.fromRGB(255, 205, 45),  Kind = "Mark",  MarkType = "Honey",  Dur = 8, Radius = 12, Desc = "Медовая метка (переработка в зоне)!" },
	["Honey Mark+"]      = { Icon = "rbxassetid://2499514197", Color = Color3.fromRGB(255, 225, 65),  Kind = "Mark",  MarkType = "Honey",  Dur = 10, Radius = 14, Desc = "Медовая метка+!" },
	["Pollen Mark"]      = { Icon = "rbxassetid://2499540966", Color = Color3.fromRGB(95, 240, 125),  Kind = "Mark",  MarkType = "Pollen", Dur = 8, Radius = 12, Desc = "Метка пыльцы (+50% пыльцы в зоне)!" },
	["Pollen Mark+"]     = { Icon = "rbxassetid://2499540966", Color = Color3.fromRGB(65, 255, 145),  Kind = "Mark",  MarkType = "Pollen", Dur = 10, Radius = 14, Desc = "Метка пыльцы+ (+50% в зоне)!" },
	["Festive Mark"]     = { Icon = "rbxassetid://6077288982", Color = Color3.fromRGB(255, 95, 110),  Kind = "Mark",  MarkType = "Pollen", Dur = 10, Radius = 14, Desc = "Праздничная метка!" },
	["Precise Mark"]     = { Icon = "rbxassetid://8173559749", Color = Color3.fromRGB(255, 60, 80),   Kind = "Mark",  MarkType = "Pollen", Dur = 9, Radius = 13, Desc = "Точная метка (+крит-пыльца)!" },
	["Beamstorm"]        = { Icon = "rbxassetid://1671281844", Color = Color3.fromRGB(255, 240, 90),  Kind = "Burst", BombColor = "White", Radius = 22, Patches = 35, Power = 22, Beams = 8, Desc = "Beamstorm — лучи света собирают пыльцу!" },
	["Scratch"]          = { Icon = "rbxassetid://1104415222", Color = Color3.fromRGB(255, 200, 90),  Kind = "Burst", BombColor = "White", Radius = 14, Patches = 20, Power = 22, Desc = "Царапка Tabby Bee!" },
	["Gumdrop Barrage"]  = { Icon = "rbxassetid://1839454544", Color = Color3.fromRGB(255, 120, 220), Kind = "Burst", BombColor = "White", Radius = 18, Patches = 28, Power = 20, Desc = "Град мармеладок (Goo пыльца)!" },
	["Glob"]             = { Icon = "rbxassetid://177997841",  Color = Color3.fromRGB(255, 145, 235), Kind = "Burst", BombColor = "White", Radius = 14, Patches = 20, Power = 16, Desc = "Капля жвачки!" },
	["Blue Pulse"]       = { Icon = "rbxassetid://1874564120", Color = Color3.fromRGB(70, 165, 255),  Kind = "Burst", BombColor = "Blue",  Radius = 18, Patches = 28, Power = 20, Desc = "Синий импульс!" },
	["Red Pulse"]        = { Icon = "rbxassetid://1874564120", Color = Color3.fromRGB(255, 75, 70),   Kind = "Burst", BombColor = "Red",   Radius = 18, Patches = 28, Power = 20, Desc = "Красный импульс!" },
	["Fetch"]            = { Icon = "rbxassetid://2319100769", Color = Color3.fromRGB(115, 235, 115), Kind = "Burst", BombColor = "White", Radius = 16, Patches = 22, Power = 18, Desc = "Мячик Puppy Bee!" },
	["Impale"]           = { Icon = "rbxassetid://2319083910", Color = Color3.fromRGB(70, 125, 255),  Kind = "Burst", BombColor = "Blue",  Radius = 18, Patches = 30, Power = 24, Desc = "Шипы Vicious Bee!" },
	["Rain Cloud"]       = { Icon = "rbxassetid://3582501342", Color = Color3.fromRGB(190, 230, 255), Kind = "Burst", BombColor = "White", Radius = 20, Patches = 32, Power = 18, Desc = "Дождевое облако!" },
	["Tornado"]          = { Icon = "rbxassetid://3582519526", Color = Color3.fromRGB(230, 245, 255), Kind = "Burst", BombColor = "White", Radius = 24, Patches = 40, Power = 24, Desc = "Торнадо собирает всё поле!" },
	["Glitch"]           = { Icon = "rbxassetid://5877939956", Color = Color3.fromRGB(130, 255, 230), Kind = "Burst", BombColor = "White", Radius = 18, Patches = 30, Power = 24, Desc = "Glitch — цифровой сбор!" },
	["Mind Hack"]        = { Icon = "rbxassetid://5877998606", Color = Color3.fromRGB(170, 130, 255), Kind = "Burst", BombColor = "White", Radius = 18, Patches = 28, Power = 22, Desc = "Mind Hack!" },
	["Summon Frog"]      = { Icon = "rbxassetid://4528414666", Color = Color3.fromRGB(90, 195, 255),  Kind = "Burst", BombColor = "Blue",  Radius = 18, Patches = 28, Power = 22, Desc = "Лягушка пускает пузыри по полю!" },
	["Triangulate"]      = { Icon = "rbxassetid://4519523935", Color = Color3.fromRGB(255, 235, 110), Kind = "Burst", BombColor = "White", Radius = 22, Patches = 36, Power = 24, Desc = "Триангуляция Vector Bee!" },
	["Mark Surge"]       = { Icon = "rbxassetid://4528379338", Color = Color3.fromRGB(165, 255, 150), Kind = "Burst", BombColor = "White", Radius = 20, Patches = 32, Power = 22, Desc = "Импульс меток!" },
	["Inferno"]          = { Icon = "rbxassetid://4519549299", Color = Color3.fromRGB(255, 90, 35),   Kind = "Burst", BombColor = "Red",   Radius = 20, Patches = 34, Power = 26, Desc = "Инферно — огненный сбор!" },
	["Pollen Haze"]      = { Icon = "rbxassetid://4889470194", Color = Color3.fromRGB(245, 235, 255), Kind = "Burst", BombColor = "White", Radius = 24, Patches = 42, Power = 22, Desc = "Пыльцевой туман Fuzzy Bee!" },
	["Inflate Balloons"] = { Icon = "rbxassetid://8083436978", Color = Color3.fromRGB(95, 175, 255),  Kind = "Burst", BombColor = "Blue",  Radius = 18, Patches = 30, Power = 22, Desc = "Воздушные шары Buoyant Bee!" },
	["Surprise Party"]   = { Icon = "rbxassetid://8083943936", Color = Color3.fromRGB(255, 120, 195), Kind = "Gift",  HoneyMult = 4.0, Desc = "Вечеринка-сюрприз Buoyant Bee!" },
	["Target Practice"]  = { Icon = "rbxassetid://8173559749", Color = Color3.fromRGB(255, 65, 95),   Kind = "Burst", BombColor = "Red",   Radius = 20, Patches = 34, Power = 28, Desc = "Точный выстрел Precise Bee!" },
}

local ITEMS_META = {
	BasicEgg = { Name = "Basic Egg", Display = "Базовое яйцо", Kind = "Egg", Desc = "Поставь в пустую соту своего улья, чтобы вылупить пчелу!" },
	SilverEgg = { Name = "Silver Egg", Display = "Серебряное яйцо", Kind = "Egg", Desc = "Вылупляет редкую (Rare+) пчелу в пустой соте." },
	GoldEgg = { Name = "Gold Egg", Display = "Золотое яйцо", Kind = "Egg", Desc = "Вылупляет эпическую (Epic+) пчелу в пустой соте." },
	DiamondEgg = { Name = "Diamond Egg", Display = "Алмазное яйцо", Kind = "Egg", Desc = "Вылупляет легендарную (Legendary+) пчелу!" },
	MythicEgg = { Name = "Mythic Egg", Display = "Мифическое яйцо", Kind = "Egg", Desc = "Гарантированно вылупляет мифическую (Mythic) пчелу!" },
	RoyalJelly = { Name = "RoyalJelly", Display = "Королевское желе", Kind = "Transform", Desc = "Используй на занятой соте, чтобы превратить пчелу в новую (Rare+)!" },
	Treat = { Name = "Treat", Display = "Лакомство (Treat)", Kind = "Feed", Desc = "Покорми пчелу в соте (+25 опыта), чтобы повысить её уровень!" },
}

local RARITY_COLORS = {
	Common = Color3.fromRGB(165, 108, 56),
	Rare = Color3.fromRGB(190, 196, 208),
	Epic = Color3.fromRGB(245, 205, 50),
	Legendary = Color3.fromRGB(40, 235, 195),
	Mythic = Color3.fromRGB(220, 105, 255),
	Event = Color3.fromRGB(115, 240, 95),
}

local BEE_POOLS = {
	Common = { "Basic" },
	Rare = { "Bomber", "Brave", "Bumble", "Cool", "Hasty", "Looker", "Rad", "Rascal", "Stubborn" },
	Epic = { "Bubble", "Bucko", "Commander", "Demo", "Exhausted", "Fire", "Frosty", "Honey", "Rage", "Riley", "Shocked" },
	Legendary = { "Baby", "Carpenter", "Demon", "Diamond", "Lion", "Music", "Ninja", "Shy" },
	Mythic = { "Buoyant", "Fuzzy", "Precise", "Spicy", "Tadpole", "Vector" },
	Event = { "Bear", "Cobalt", "Crimson", "Digital", "Festive", "Gummy", "Photon", "Puppy", "Tabby", "Vicious", "Windy" },
}

-- Filter bee pools so only bees with real models in ReplicatedStorage.Assets.BeeModels are rolled
local ALL_VALID_BEES = {}
for rarity, list in pairs(BEE_POOLS) do
	local filtered = {}
	for _, beeName in ipairs(list) do
		if BeeModels:FindFirstChild(beeName) then
			table.insert(filtered, beeName)
			ALL_VALID_BEES[beeName] = rarity
		end
	end
	BEE_POOLS[rarity] = filtered
end

local EGG_WEIGHTS = {
	BasicEgg = { { "Common", 84 }, { "Rare", 12 }, { "Epic", 3.2 }, { "Legendary", 0.7 }, { "Mythic", 0.1 } },
	SilverEgg = { { "Rare", 65 }, { "Epic", 28 }, { "Legendary", 6 }, { "Mythic", 1 } },
	GoldEgg = { { "Epic", 75 }, { "Legendary", 22 }, { "Mythic", 3 } },
	DiamondEgg = { { "Legendary", 90 }, { "Mythic", 10 } },
	MythicEgg = { { "Mythic", 100 } },
	RoyalJelly = { { "Rare", 62 }, { "Epic", 30 }, { "Legendary", 7 }, { "Mythic", 1 } },
}

local function rollBeeForItem(itemName)
	local weights = EGG_WEIGHTS[itemName] or EGG_WEIGHTS.BasicEgg
	local total = 0
	for _, entry in ipairs(weights) do
		total += entry[2]
	end
	local roll = math.random() * total
	local acc = 0
	local chosenRarity = "Common"
	for _, entry in ipairs(weights) do
		acc += entry[2]
		if roll <= acc then
			chosenRarity = entry[1]
			break
		end
	end
	local pool = BEE_POOLS[chosenRarity]
	if not pool or #pool == 0 then
		pool = BEE_POOLS.Common
		chosenRarity = "Common"
	end
	local beeName = pool[math.random(1, #pool)]
	return beeName, chosenRarity
end

local function getBeeInfo(beeName)
	local rarity = ALL_VALID_BEES[beeName] or "Common"
	local gather = 12
	local gatherTime = 3.2
	local convert = 75
	local convertTime = 3.0
	local speed = 18
	local desc = "Трудолюбивая пчела."

	if BeeTypes and BeeTypes.Get then
		local ok, def = pcall(function()
			return BeeTypes:Get(beeName)
		end)
		if ok and type(def) == "table" then
			rarity = def.Rarity or rarity
			gather = tonumber(def.GatherAmount) or gather
			gatherTime = math.clamp(tonumber(def.GatherTime) or gatherTime, 1.5, 6)
			convert = tonumber(def.HoneyProductionAmount) or convert
			convertTime = math.clamp(tonumber(def.HoneyProductionTime) or convertTime, 1.5, 6)
			speed = math.clamp(tonumber(def.Movespeed) or speed, 14, 34)
			desc = def.Description or desc
		end
	end

	return {
		Name = beeName,
		Rarity = rarity,
		GatherAmount = math.max(8, gather),
		GatherTime = gatherTime,
		ConvertAmount = math.max(40, convert),
		ConvertTime = convertTime,
		Movespeed = speed,
		Description = desc,
	}
end

local function getBeeFaceTexture(beeName)
	local model = BeeModels:FindFirstChild(beeName)
	if model then
		local face = model:FindFirstChild("FaceTexture")
		if face and face:IsA("Decal") and face.Texture ~= "" then
			return face.Texture
		end
	end
	return "rbxassetid://1463188462" -- Basic Bee face fallback
end

local function getBasicEggCost(boughtCount)
	local costs = { 1000, 2500, 5000, 10000, 25000, 50000, 100000, 250000, 500000, 1000000, 2500000, 5000000, 10000000 }
	local idx = math.clamp((boughtCount or 0) + 1, 1, #costs)
	return costs[idx]
end

-- ==================== FLOWER SPATIAL GRID ====================
local FLOWER_DECAL_MAP = {
	["4845910633"] = { Color = "White", Tier = 1 },
	["4845911261"] = { Color = "White", Tier = 2 },
	["4845911635"] = { Color = "White", Tier = 3 },
	["4845912024"] = { Color = "White", Tier = 4 },
	["4845898642"] = { Color = "Blue", Tier = 1 },
	["4845899125"] = { Color = "Blue", Tier = 2 },
	["4845899467"] = { Color = "Blue", Tier = 3 },
	["4845903216"] = { Color = "Red", Tier = 1 },
	["4845903593"] = { Color = "Red", Tier = 2 },
	["4845904033"] = { Color = "Red", Tier = 3 },
	["4845904533"] = { Color = "Red", Tier = 4 },
	["4845904980"] = { Color = "Red", Tier = 4 },
}

local BUCKET_SIZE = 16
local flowerBuckets = {} -- [bx] -> [bz] -> { record, ... }
local flowersByField = {} -- [fieldID] -> { record, ... }
local regrowingFlowers = {} -- [record] = true
local flowerZonesList = {}

local function indexFlowers()
	local flowersFolder = Workspace:FindFirstChild("Flowers")
	local zonesFolder = Workspace:FindFirstChild("FlowerZones")
	if zonesFolder then
		for _, zone in ipairs(zonesFolder:GetChildren()) do
			if zone:IsA("BasePart") then
				local idVal = zone:FindFirstChild("ID")
				table.insert(flowerZonesList, {
					Name = zone.Name,
					ID = idVal and idVal.Value or 0,
					Part = zone,
					Pos = zone.Position,
					HalfSize = zone.Size * 0.5,
				})
			end
		end
	end

	if not flowersFolder then
		warn("[BeeSwormServer] Workspace.Flowers not found")
		return
	end

	local count = 0
	for _, part in ipairs(flowersFolder:GetChildren()) do
		if part:IsA("BasePart") then
			local pos = part.Position
			local sz = part.Size
			local baseY = pos.Y - sz.Y * 0.5
			local maxH = 2.5

			local color = "White"
			local tier = 1
			local decal = part:FindFirstChild("TopTexture") or part:FindFirstChildWhichIsA("Decal")
			if decal and decal:IsA("Decal") then
				local digits = string.match(decal.Texture, "%d+")
				if digits and FLOWER_DECAL_MAP[digits] then
					color = FLOWER_DECAL_MAP[digits].Color
					tier = FLOWER_DECAL_MAP[digits].Tier
				end
			end

			local fieldID = tonumber(string.match(part.Name, "^FP(%d+)%-")) or 0
			local rec = {
				Part = part,
				X = pos.X,
				Z = pos.Z,
				BaseY = baseY,
				MaxH = maxH,
				CurH = sz.Y,
				Color = color,
				Tier = tier,
				FieldID = fieldID,
			}

			local bx = math.floor(pos.X / BUCKET_SIZE)
			local bz = math.floor(pos.Z / BUCKET_SIZE)
			local col = flowerBuckets[bx]
			if not col then
				col = {}
				flowerBuckets[bx] = col
			end
			local bucket = col[bz]
			if not bucket then
				bucket = {}
				col[bz] = bucket
			end
			table.insert(bucket, rec)

			if fieldID > 0 then
				local flist = flowersByField[fieldID]
				if not flist then
					flist = {}
					flowersByField[fieldID] = flist
				end
				table.insert(flist, rec)
			end
			count += 1
		end
	end
	print(string.format("[BeeSwormServer] Indexed %d flowers across %d zones", count, #flowerZonesList))
end

local function getFieldAtPosition(pos)
	for _, z in ipairs(flowerZonesList) do
		local dx = math.abs(pos.X - z.Pos.X)
		local dz = math.abs(pos.Z - z.Pos.Z)
		local dy = math.abs(pos.Y - z.Pos.Y)
		if dx <= z.HalfSize.X + 4 and dz <= z.HalfSize.Z + 4 and dy <= 28 then
			return z
		end
	end
	return nil
end

local function findNearbyFlowers(center, radius, maxCount, forwardDir, frontOnly)
	local bxMin = math.floor((center.X - radius) / BUCKET_SIZE)
	local bxMax = math.floor((center.X + radius) / BUCKET_SIZE)
	local bzMin = math.floor((center.Z - radius) / BUCKET_SIZE)
	local bzMax = math.floor((center.Z + radius) / BUCKET_SIZE)
	local r2 = radius * radius

	local candidates = {}
	for bx = bxMin, bxMax do
		local col = flowerBuckets[bx]
		if col then
			for bz = bzMin, bzMax do
				local bucket = col[bz]
				if bucket then
					for _, rec in ipairs(bucket) do
						local dx = rec.X - center.X
						local dz = rec.Z - center.Z
						local d2 = dx * dx + dz * dz
						if d2 <= r2 and math.abs(rec.BaseY - center.Y) <= 16 then
							local ok = true
							if frontOnly and forwardDir then
								local dot = dx * forwardDir.X + dz * forwardDir.Z
								if dot < -1.5 then
									ok = false
								end
							end
							if ok and rec.CurH > 0.4 then
								table.insert(candidates, { rec = rec, d2 = d2 })
							end
						end
					end
				end
			end
		end
	end

	table.sort(candidates, function(a, b)
		return a.d2 < b.d2
	end)

	local out = {}
	local n = math.min(#candidates, maxCount)
	for i = 1, n do
		out[i] = candidates[i].rec
	end
	return out
end

local function harvestFlower(rec, amount, multiplier)
	local frac = math.clamp(rec.CurH / rec.MaxH, 0.15, 1)
	local gained = math.max(1, math.floor((amount * rec.Tier * frac * (multiplier or 1)) + 0.5))

	local shrink = math.clamp(0.38 + amount * 0.04, 0.35, 1.2)
	local newH = math.max(0.35, rec.CurH - shrink)
	rec.CurH = newH
	local p = rec.Part
	if p and p.Parent then
		p.Size = Vector3.new(p.Size.X, newH, p.Size.Z)
		p.Position = Vector3.new(rec.X, rec.BaseY + newH * 0.5, rec.Z)
	end
	regrowingFlowers[rec] = true
	return gained, rec.Color
end

-- ==================== HIVE MANAGEMENT ====================
local HoneycombsFolder = Workspace:WaitForChild("Honeycombs")

local BeesFolder = Workspace:FindFirstChild("Bees")
if not BeesFolder then
	BeesFolder = Instance.new("Folder")
	BeesFolder.Name = "Bees"
	BeesFolder.Parent = Workspace
end
local CollectiblesFolder = Workspace:FindFirstChild("Collectibles")
if not CollectiblesFolder then
	CollectiblesFolder = Instance.new("Folder")
	CollectiblesFolder.Name = "Collectibles"
	CollectiblesFolder.Parent = Workspace
end

local hiveOwners = {} -- [hiveName] = player

local function hiveCircle(name)
	local hive = name and HoneycombsFolder:FindFirstChild(name)
	local platform = hive and hive:FindFirstChild("Platform")
	return platform and platform:FindFirstChild("ClaimHiveCircle")
end

local function atOwnHive(player, prof, root)
	if not root or not prof.HiveName or hiveOwners[prof.HiveName] ~= player then return false end
	local circle = hiveCircle(prof.HiveName)
	return circle ~= nil and (root.Position - circle.Position).Magnitude <= 16
end

local function styleHiveCellVisual(cellModel, beeData)
	if BSSBridge.styleHook(cellModel, beeData) then return end
	local cellTypeVal = cellModel:FindFirstChild("CellType")
	local backplate = cellModel:FindFirstChild("Backplate")
	local hexRimColor = Color3.fromRGB(230, 175, 42)
	local hexInnerColor = Color3.fromRGB(72, 54, 24)

	-- Clean previous overlays
	local oldFace = cellModel:FindFirstChild("BeeFaceOverlay")
	if oldFace then oldFace:Destroy() end
	local oldLevel = cellModel:FindFirstChild("BeeLevelOverlay")
	if oldLevel then oldLevel:Destroy() end

	if not beeData then
		if cellTypeVal and cellTypeVal:IsA("StringValue") then
			cellTypeVal.Value = "Empty"
		end
		for _, child in ipairs(cellModel:GetChildren()) do
			if child:IsA("BasePart") then
				if string.sub(child.Name, 1, 8) == "HexFrame" then
					child.Color = hexRimColor
					child.Material = Enum.Material.SmoothPlastic
				elseif string.sub(child.Name, 1, 8) == "HexInner" or child.Name == "Backplate" then
					child.Color = hexInnerColor
				end
			end
		end
		return
	end

	local beeName = beeData.BeeType
	local rarity = beeData.Rarity or ALL_VALID_BEES[beeName] or "Common"
	local rarityColor = RARITY_COLORS[rarity] or RARITY_COLORS.Common
	if cellTypeVal and cellTypeVal:IsA("StringValue") then
		cellTypeVal.Value = beeName .. "Bee"
	end

	for _, child in ipairs(cellModel:GetChildren()) do
		if child:IsA("BasePart") then
			if string.sub(child.Name, 1, 8) == "HexFrame" then
				child.Color = rarityColor
				child.Material = Enum.Material.Neon
			elseif string.sub(child.Name, 1, 8) == "HexInner" or child.Name == "Backplate" then
				child.Color = rarityColor:Lerp(Color3.fromRGB(45, 36, 22), 0.55)
			end
		end
	end

	if backplate and backplate:IsA("BasePart") then
		local center = backplate.Position

		-- Official Bee Face Decal right on the front of the hexagonal cell (facing -Z toward the player)
		local facePart = Instance.new("Part")
		facePart.Name = "BeeFaceOverlay"
		facePart.Anchored = true
		facePart.CanCollide = false
		facePart.CanQuery = false
		facePart.CanTouch = false
		facePart.Transparency = 1
		facePart.Size = Vector3.new(2.25, 2.25, 0.2)
		facePart.CFrame = CFrame.new(center.X, center.Y, center.Z - 0.58)
		facePart.Parent = cellModel

		local decal = Instance.new("Decal")
		decal.Name = "FaceDecal"
		decal.Face = Enum.NormalId.Front
		decal.Texture = getBeeFaceTexture(beeName)
		decal.Parent = facePart

		-- Level badge at bottom-right of cell
		local lvlPart = Instance.new("Part")
		lvlPart.Name = "BeeLevelOverlay"
		lvlPart.Anchored = true
		lvlPart.CanCollide = false
		lvlPart.CanQuery = false
		lvlPart.CanTouch = false
		lvlPart.Transparency = 1
		lvlPart.Size = Vector3.new(1.3, 0.8, 0.1)
		lvlPart.CFrame = CFrame.new(center.X - 0.85, center.Y - 1.05, center.Z - 0.72)
		lvlPart.Parent = cellModel

		local sg = Instance.new("SurfaceGui")
		sg.Face = Enum.NormalId.Front
		sg.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
		sg.PixelsPerStud = 60
		sg.AlwaysOnTop = false
		sg.Parent = lvlPart

		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.fromScale(1, 1)
		lbl.BackgroundTransparency = 1
		lbl.Font = Enum.Font.FredokaOne
		lbl.TextScaled = true
		lbl.TextColor3 = Color3.fromRGB(255, 245, 195)
		lbl.TextStrokeTransparency = 0.15
		lbl.TextStrokeColor3 = Color3.fromRGB(25, 18, 10)
		lbl.Text = tostring(beeData.Level or 1)
		lbl.Parent = sg
	end
end

local function resetHiveToUnclaimed(hiveName)
	BSSBridge.resetHive(hiveName)
end

-- ==================== PLAYER STATE & CORESTATS ====================
local profiles = {} -- [player] = profile table
local activeTokens = {} -- [tokenPart] = { Owner, AbilityName, Def, ExpiresAt, SpawnPos, Phase, Halo }
local activeMarks = {} -- [markPart] = { Owner, MarkType, Pos, Radius, ExpiresAt }
local activeBees = {} -- [player] = { [slotKey] = beeRuntime }

local function ensureNumberStat(folder, name, initial)
	local val = folder:FindFirstChild(name)
	if not val then
		val = Instance.new("NumberValue")
		val.Name = name
		val.Value = initial
		val.Parent = folder
	else
		val.Value = initial
	end
	return val
end

local function setupCoreStats(player)
	local cs = player:FindFirstChild("CoreStats")
	if not cs then
		cs = Instance.new("Folder")
		cs.Name = "CoreStats"
		cs.Parent = player
	end
	ensureNumberStat(cs, "Honey", 0)
	ensureNumberStat(cs, "Pollen", 0)
	ensureNumberStat(cs, "Capacity", BACKPACKS.Pouch.Capacity)
	ensureNumberStat(cs, "BeeCount", 0)
	return cs
end

local function getCoreStat(player, name)
	local cs = player:FindFirstChild("CoreStats")
	local v = cs and cs:FindFirstChild(name)
	return v and v.Value or 0
end

local function setCoreStat(player, name, value)
	local cs = player:FindFirstChild("CoreStats")
	local v = cs and cs:FindFirstChild(name)
	if v then
		v.Value = value
	end
end

local function countBees(profile)
	local n = 0
	for _ in pairs(profile.HiveCells) do
		n += 1
	end
	return n
end

local function getActiveBuffStacks(prof, buffName, now)
	local b = prof.Buffs and prof.Buffs[buffName]
	if b and b.ExpiresAt > now then
		return b.Stacks or 1
	end
	return 0
end

local function addBuffStack(prof, buffName, dur, maxStacks, now)
	prof.Buffs = prof.Buffs or {}
	local b = prof.Buffs[buffName]
	if b and b.ExpiresAt > now then
		b.Stacks = math.min(maxStacks or 10, (b.Stacks or 1) + 1)
		b.ExpiresAt = now + dur
	else
		prof.Buffs[buffName] = { Stacks = 1, ExpiresAt = now + dur }
	end
	return prof.Buffs[buffName].Stacks
end

local function computeGearBonusesRaw(prof)
	local bpDef = BACKPACKS[prof.EquippedBackpack] or BACKPACKS.Pouch
	local maskDef = prof.EquippedMask and MASKS[prof.EquippedMask] or nil
	local bootsDef = prof.EquippedBoots and BOOTS[prof.EquippedBoots] or nil
	local lgDef = prof.EquippedLeftGuard and LEFT_GUARDS[prof.EquippedLeftGuard] or nil
	local rgDef = prof.EquippedRightGuard and RIGHT_GUARDS[prof.EquippedRightGuard] or nil
	local beltDef = prof.EquippedBelt and BELTS[prof.EquippedBelt] or nil

	local capBase = bpDef.Capacity
		+ (lgDef and lgDef.CapBonus or 0)
		+ (rgDef and rgDef.CapBonus or 0)
		+ (beltDef and beltDef.CapBonus or 0)
	local capMult = (maskDef and maskDef.CapMult or 1)
		* (bootsDef and bootsDef.CapMult or 1)
		* (beltDef and beltDef.CapMult or 1)

	local pollenMult = (bpDef.PollenMult or 1)
		* (maskDef and maskDef.PollenMult or 1)
		* (bootsDef and bootsDef.PollenMult or 1)
		* (lgDef and lgDef.PollenMult or 1)
		* (rgDef and rgDef.PollenMult or 1)
		* (beltDef and beltDef.PollenMult or 1)

	local redMult = (bpDef.RedMult or 1) * (maskDef and maskDef.RedMult or 1) * (lgDef and lgDef.RedMult or 1)
	local blueMult = (bpDef.BlueMult or 1) * (maskDef and maskDef.BlueMult or 1) * (rgDef and rgDef.BlueMult or 1)
	local whiteMult = (bpDef.WhiteMult or 1) * (maskDef and maskDef.WhiteMult or 1) * (bootsDef and bootsDef.WhiteMult or 1)
	local convertMult = (maskDef and maskDef.ConvertMult or 1) * (beltDef and beltDef.ConvertMult or 1)
	local speedBonus = (maskDef and maskDef.SpeedBonus or 0)
		+ (bootsDef and bootsDef.SpeedBonus or 0)
		+ (rgDef and rgDef.SpeedBonus or 0)
	local jumpBonus = (bootsDef and bootsDef.JumpBonus or 0)

	return {
		Capacity = math.floor(capBase * capMult),
		PollenMult = pollenMult,
		RedMult = redMult,
		BlueMult = blueMult,
		WhiteMult = whiteMult,
		ConvertMult = convertMult,
		SpeedBonus = speedBonus,
		JumpBonus = jumpBonus,
	}
end

local function computeGearBonuses(prof)
	local r = computeGearBonusesRaw(prof)
	if Hooks.modifyGear then
		local ok, err = pcall(Hooks.modifyGear, prof, r)
		if not ok then warn("[BeeSworm] modifyGear:", err) end
	end
	return r
end

local function refreshPlayerMovementAndStats(player)
	local prof = profiles[player]
	if not prof then return end
	local stats = computeGearBonuses(prof)
	setCoreStat(player, "Capacity", stats.Capacity)

	local char = player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if hum then
		local now = os.clock()
		local hasteStacks = getActiveBuffStacks(prof, "Haste", now)
		local bearBonus = getActiveBuffStacks(prof, "BearMorph", now) > 0 and 4 or 0
		if prof.AdminSpeedOverride then
			hum.WalkSpeed = prof.AdminSpeedOverride
		else
			hum.WalkSpeed = (25 + stats.SpeedBonus + bearBonus) * (1 + hasteStacks * 0.08) * (BSSBridge.speedMult(player) or 1)
		end
		hum.UseJumpPower = true
		hum.JumpPower = 50 + stats.JumpBonus
	end
end

local function buildClientPayload(player)
	local prof = profiles[player]
	if not prof then
		return nil
	end
	return {
		EquippedBackpack = prof.EquippedBackpack,
		EquippedCollector = prof.EquippedCollector,
		EquippedMask = prof.EquippedMask,
		EquippedBoots = prof.EquippedBoots,
		EquippedLeftGuard = prof.EquippedLeftGuard,
		EquippedRightGuard = prof.EquippedRightGuard,
		EquippedBelt = prof.EquippedBelt,
		EquippedParachute = prof.EquippedParachute,
		OwnedBackpacks = prof.OwnedBackpacks,
		OwnedCollectors = prof.OwnedCollectors,
		OwnedMasks = prof.OwnedMasks,
		OwnedBoots = prof.OwnedBoots,
		OwnedLeftGuards = prof.OwnedLeftGuards,
		OwnedRightGuards = prof.OwnedRightGuards,
		OwnedBelts = prof.OwnedBelts,
		OwnedParachutes = prof.OwnedParachutes,
		Inventory = prof.Inventory,
		HiveName = prof.HiveName,
		HiveCells = prof.HiveCells,
		IsConverting = prof.IsConverting,
		BasicEggCost = getBasicEggCost(prof.BasicEggsBought),
		BeeCount = countBees(prof),
		IsAdmin = ((Hooks.isAdmin and Hooks.isAdmin(player)) or RunService:IsStudio() or (game.CreatorType == Enum.CreatorType.User and player.UserId == game.CreatorId)),
		Catalogs = {
			Backpacks = BACKPACKS,
			Collectors = COLLECTORS,
			Masks = MASKS,
			Boots = BOOTS,
			LeftGuards = LEFT_GUARDS,
			RightGuards = RIGHT_GUARDS,
			Belts = BELTS,
			Parachutes = PARACHUTES,
			Items = ITEMS_META,
		},
	}
end

local function syncPlayerState(player)
	local payload = buildClientPayload(player)
	if payload then
		StateRemote:FireClient(player, "Sync", payload)
	end
end

local function notifyPlayer(player, text, color)
	StateRemote:FireClient(player, "Toast", {
		Text = text,
		Color = color or Color3.fromRGB(255, 215, 75),
	})
end

-- ==================== GEAR EQUIPPING ====================
local function stripPlayerGear(character, gearTag)
	for _, child in ipairs(character:GetChildren()) do
		if child:GetAttribute("BeeSwormGear") == gearTag then
			child:Destroy()
		end
	end
end

local function findGearTemplate(category, name)
	if not name then return nil end
	if category == "Collector" then
		return CollectorModels:FindFirstChild(name)
	elseif category == "Backpack" then
		return BackpackModels:FindFirstChild(name) or (AccessoriesFolder and AccessoriesFolder:FindFirstChild(name))
	elseif category == "Parachute" then
		return ParachuteModels and ParachuteModels:FindFirstChild(name)
	else
		return AccessoriesFolder and AccessoriesFolder:FindFirstChild(name)
	end
end

-- Roblox may automatically replace AccessoryWeld when an Accessory is parented to a Humanoid.
-- Keep explicit rig mounts in Models so only GearAttachmentManager controls them.
local function cloneGear(template)
	local clone = template:Clone()
	local mount = clone:GetAttribute("BSSMount")
	if mount and clone:IsA("Accessory") then
		local model = Instance.new("Model")
		model.Name = clone.Name
		model:SetAttribute("BSSMount", mount)
		for _, child in clone:GetChildren() do child.Parent = model end
		clone:Destroy()
		return model
	end
	return clone
end

local function equipSingleSlot(character, category, itemName, attHint)
	stripPlayerGear(character, category)
	if not itemName then return end
	local template = findGearTemplate(category, itemName)
	if not template then return end

	if template:IsA("Folder") then
		for _, sub in ipairs(template:GetChildren()) do
			if sub:IsA("Accessory") or sub:IsA("Model") then
				local clone = cloneGear(sub)
				clone:SetAttribute("BeeSwormGear", category)
				GearAttachmentManager.Attach(character, clone, attHint)
			end
		end
	else
		local clone = cloneGear(template)
		clone:SetAttribute("BeeSwormGear", category)
		if category == "Backpack" then
			local updateScript = clone:FindFirstChild("UpdateMeter")
			if updateScript and updateScript:IsA("Script") then
				updateScript.Disabled = false
			end
		end
		GearAttachmentManager.Attach(character, clone, attHint)
	end
end

local function setParachuteVisual(player, deployed)
	local prof = profiles[player]
	local char = player.Character
	if not (prof and char) then return end
	stripPlayerGear(char, "Parachute")
	if deployed and prof.EquippedParachute then
		equipSingleSlot(char, "Parachute", prof.EquippedParachute, "WaistRigAttachment")
	end
end

local function equipGearOnCharacter(player, character, stabilizeSpawn)
	local prof = profiles[player]
	if not prof or not character then
		return
	end
	local humanoid = character:WaitForChild("Humanoid", 10)
	local hrp = character:WaitForChild("HumanoidRootPart", 10)
	if not (humanoid and hrp) then
		return
	end
	task.wait(0.12)
	if not character.Parent then
		return
	end

	BSSBridge.ensureScaled(character)
	equipSingleSlot(character, "Backpack", prof.EquippedBackpack or "Pouch", "BodyBackAttachment")
	equipSingleSlot(character, "Collector", prof.EquippedCollector or "Scooper", "RightGripAttachment")
	equipSingleSlot(character, "Mask", prof.EquippedMask, "HairAttachment")
	equipSingleSlot(character, "Boots", prof.EquippedBoots, nil)
	equipSingleSlot(character, "LeftGuard", prof.EquippedLeftGuard, "LeftShoulderAttachment")
	equipSingleSlot(character, "RightGuard", prof.EquippedRightGuard, "RightShoulderAttachment")
	equipSingleSlot(character, "Belt", prof.EquippedBelt, "WaistCenterAttachment")

	refreshPlayerMovementAndStats(player)

	-- Safe spawn stabilization: guarantee player stands solidly on SpawnLocation (never falls under map!)
	if stabilizeSpawn then
		local spawnLoc = Workspace:FindFirstChild("SpawnLocation")
		local safePos = (spawnLoc and spawnLoc:IsA("BasePart"))
			and (spawnLoc.Position + Vector3.new(0, 4.5, 0))
			or Vector3.new(-113.8, 6.0, 271.7)
		if hrp.Position.Y < -2 or (hrp.Position - safePos).Magnitude > 14 then
			hrp.CFrame = CFrame.new(safePos)
		end
		hrp.AssemblyLinearVelocity = Vector3.zero
		hrp.AssemblyAngularVelocity = Vector3.zero
		task.delay(0.6, function()
			if character.Parent and hrp.Parent and hrp.Position.Y < -4 then
				hrp.CFrame = CFrame.new(safePos)
				hrp.AssemblyLinearVelocity = Vector3.zero
				hrp.AssemblyAngularVelocity = Vector3.zero
			end
		end)
	end
end

-- ==================== 3D FLYING BEES AI ====================
local function destroyPlayerBees(player)
	local list = activeBees[player]
	if list then
		for _, rt in pairs(list) do
			if rt.Model and rt.Model.Parent then
				rt.Model:Destroy()
			end
		end
		activeBees[player] = nil
	end
end

local function spawnSingleBee(player, slotKey, beeData)
	local prof = profiles[player]
	if not prof or not prof.HiveName then
		return
	end
	activeBees[player] = activeBees[player] or {}
	if activeBees[player][slotKey] and activeBees[player][slotKey].Model then
		activeBees[player][slotKey].Model:Destroy()
	end

	local beeName = beeData.BeeType
	local template = BeeModels:FindFirstChild(beeName) or BeeModels:FindFirstChild("Basic")
	if not template then
		return
	end

	local wrapper = Instance.new("Model")
	wrapper.Name = tostring(player.UserId) .. "_" .. slotKey

	local bodyClone = template:Clone()
	bodyClone.Name = "Body"
	bodyClone.Parent = wrapper
	wrapper.PrimaryPart = bodyClone

	local origBodyCF = bodyClone.CFrame
	local partsToWeld = {}

	for _, desc in ipairs(bodyClone:GetDescendants()) do
		if desc:IsA("BodyMover") or desc:IsA("Weld") or desc:IsA("ManualWeld") or desc:IsA("WeldConstraint") or desc:IsA("Script") or desc:IsA("LocalScript") then
			desc:Destroy()
		elseif desc:IsA("BasePart") then
			local rel = origBodyCF:ToObjectSpace(desc.CFrame)
			desc.Anchored = true
			desc.CanCollide = false
			desc.CanQuery = false
			desc.CanTouch = false
			desc.Massless = true
			table.insert(partsToWeld, { Part = desc, Offset = rel })
		end
	end

	bodyClone.Anchored = true
	bodyClone.CanCollide = false
	bodyClone.CanQuery = false
	bodyClone.CanTouch = false
	bodyClone.Massless = true

	local hiveModel = HoneycombsFolder:FindFirstChild(prof.HiveName)
	local cellsFolder = hiveModel and hiveModel:FindFirstChild("Cells")
	local cellModel = cellsFolder and cellsFolder:FindFirstChild(slotKey)
	local backplate = cellModel and cellModel:FindFirstChild("Backplate")
	local homePos = backplate and (backplate.Position + Vector3.new(0, 0, -2.5)) or Vector3.new(-113, 12, 325)

	bodyClone.CFrame = CFrame.new(homePos)
	for _, entry in ipairs(partsToWeld) do
		entry.Part.CFrame = bodyClone.CFrame * entry.Offset
	end
	wrapper.Parent = BeesFolder

	local info = getBeeInfo(beeName)
	local idx = 0
	for _ in pairs(activeBees[player]) do
		idx += 1
	end

	activeBees[player][slotKey] = {
		Model = wrapper,
		Body = bodyClone,
		ChildParts = partsToWeld,
		HomePos = homePos,
		CurPos = homePos,
		CurYaw = 0,
		CurPitch = 0,
		CurRoll = 0,
		State = "Follow", -- "Follow" | "Gather" | "Digging" | "ConvertToPlayer" | "ConvertToHive"
		TargetFlower = nil,
		DigHarvested = false,
		StateTimer = 0,
		AbilityCooldown = os.clock() + math.random(4, 10),
		Phase = math.random() * math.pi * 2,
		SlotIndex = idx,
		BeeData = beeData,
		Info = info,
	}
end

-- ==================== AUTHENTIC VERTICAL SPINNING ABILITY TOKENS ====================
local function spawnVisualRing(pos, radius, color)
	local ring = Instance.new("Part")
	ring.Name = "AbilityRingFX"
	ring.Shape = Enum.PartType.Cylinder
	ring.Size = Vector3.new(0.25, 2, 2)
	ring.Anchored = true
	ring.CanCollide = false
	ring.CanQuery = false
	ring.CanTouch = false
	ring.Material = Enum.Material.Neon
	ring.Color = color
	ring.Transparency = 0.25
	ring.CFrame = CFrame.new(pos.X, pos.Y + 0.5, pos.Z) * CFrame.Angles(0, 0, math.rad(90))
	ring.Parent = CollectiblesFolder
	task.spawn(function()
		local steps = 14
		for i = 1, steps do
			if not ring.Parent then return end
			local alpha = i / steps
			local d = 2 + radius * 2 * alpha
			ring.Size = Vector3.new(0.2, d, d)
			ring.Transparency = 0.25 + alpha * 0.75
			task.wait(0.025)
		end
		if ring.Parent then ring:Destroy() end
	end)
end

local function spawnSkyBeam(pos, color)
	local beam = Instance.new("Part")
	beam.Name = "BeamstormFX"
	beam.Shape = Enum.PartType.Cylinder
	beam.Size = Vector3.new(42, 1.4, 1.4)
	beam.Anchored = true
	beam.CanCollide = false
	beam.CanQuery = false
	beam.CanTouch = false
	beam.Material = Enum.Material.Neon
	beam.Color = color
	beam.Transparency = 0.15
	beam.CFrame = CFrame.new(pos.X, pos.Y + 21, pos.Z) * CFrame.Angles(0, 0, math.rad(90))
	beam.Parent = CollectiblesFolder
	task.delay(0.35, function()
		if beam.Parent then beam:Destroy() end
	end)
end

local function spawnLinkBeam(p1, p2)
	local dist = (p2 - p1).Magnitude
	if dist < 0.2 then return end
	local b = Instance.new("Part")
	b.Name = "TokenLinkBeam"
	b.Anchored = true
	b.CanCollide = false
	b.CanQuery = false
	b.CanTouch = false
	b.Material = Enum.Material.Neon
	b.Color = Color3.fromRGB(255, 245, 130)
	b.Size = Vector3.new(0.35, 0.35, dist)
	b.CFrame = CFrame.lookAt((p1 + p2) * 0.5, p2)
	b.Parent = CollectiblesFolder
	task.delay(0.28, function()
		if b.Parent then b:Destroy() end
	end)
end

local function spawnFieldMark(owner, pos, markType, radius, duration, color)
	local mark = Instance.new("Part")
	mark.Name = markType .. "MarkZone"
	mark.Shape = Enum.PartType.Cylinder
	mark.Size = Vector3.new(12, radius * 2, radius * 2)
	mark.Anchored = true
	mark.CanCollide = false
	mark.CanQuery = false
	mark.CanTouch = false
	mark.Material = Enum.Material.Neon
	mark.Color = color
	mark.Transparency = 0.84
	mark.CFrame = CFrame.new(pos.X, pos.Y + 6, pos.Z) * CFrame.Angles(0, 0, math.rad(90))
	mark.Parent = CollectiblesFolder
	activeMarks[mark] = {
		Owner = owner,
		MarkType = markType,
		Pos = pos,
		Radius = radius,
		ExpiresAt = os.clock() + duration,
	}
end

local function legacySpawnAbilityToken(owner, pos, abilityName, beeLevel)
	local def = ABILITY_DEFS[abilityName] or ABILITY_DEFS["Honey Gift"]
	local spawnPos = Vector3.new(pos.X, pos.Y + 2.4, pos.Z)

	-- Authentic BSS VERTICAL circular coin token (Cylinder stands upright with NO 90-deg Z rotation!)
	local token = Instance.new("Part")
	token.Name = "Token_" .. abilityName
	token.Shape = Enum.PartType.Cylinder
	token.Size = Vector3.new(0.46, 3.65, 3.65)
	token.Anchored = true
	token.CanCollide = false
	token.CanQuery = false
	token.CanTouch = false
	token.Material = Enum.Material.SmoothPlastic
	token.Color = def.Color
	token.CFrame = CFrame.new(spawnPos)

	local halo = Instance.new("Part")
	halo.Name = "Rim"
	halo.Shape = Enum.PartType.Cylinder
	halo.Size = Vector3.new(0.28, 4.0, 4.0)
	halo.Anchored = true
	halo.CanCollide = false
	halo.CanQuery = false
	halo.CanTouch = false
	halo.Material = Enum.Material.Neon
	halo.Color = def.Color
	halo.Transparency = 0.25
	halo.CFrame = token.CFrame
	halo.Parent = token

	local frontDecal = Instance.new("Decal")
	frontDecal.Name = "FrontDecal"
	frontDecal.Face = Enum.NormalId.Right
	frontDecal.Texture = def.Icon
	frontDecal.Parent = token

	local backDecal = Instance.new("Decal")
	backDecal.Name = "BackDecal"
	backDecal.Face = Enum.NormalId.Left
	backDecal.Texture = def.Icon
	backDecal.Parent = token

	token.Parent = CollectiblesFolder
	activeTokens[token] = {
		Owner = owner,
		AbilityName = abilityName,
		Def = def,
		BeeLevel = beeLevel or 1,
		SpawnPos = spawnPos,
		Phase = math.random() * math.pi * 2,
		Halo = halo,
		ExpiresAt = os.clock() + 20,
	}
end

local function spawnAbilityToken(owner, pos, abilityName, beeLevel, opts)
	opts = opts or {}
	local kind = opts.Kind or "Ability"
	local def = opts.Def or ABILITY_DEFS[abilityName] or ABILITY_DEFS["Honey Gift"]
	local spawnPos = opts.ExactPos or Vector3.new(pos.X, pos.Y + 2.4, pos.Z)
	local token = Hooks.buildTokenPart and Hooks.buildTokenPart(kind, abilityName, def, spawnPos)
	if not token then
		if kind == "Item" then return nil end
		return legacySpawnAbilityToken(owner, pos, abilityName, beeLevel)
	end
	token.Parent = CollectiblesFolder
	activeTokens[token] = {
		Owner = owner,
		AbilityName = abilityName,
		Def = def,
		BeeLevel = beeLevel or 1,
		SpawnPos = spawnPos,
		Phase = math.random() * math.pi * 2,
		ExpiresAt = os.clock() + (opts.Life or 20),
		Kind = kind,
	}
	return token
end

local function computePlayerPollenMults(player, prof, now)
	local gear = computeGearBonuses(prof)
	local focusStacks = getActiveBuffStacks(prof, "Focus", now)
	local melodyBonus = getActiveBuffStacks(prof, "Melody", now) > 0 and 0.65 or 0
	local rageStacks = getActiveBuffStacks(prof, "Rage", now)
	local babyBonus = getActiveBuffStacks(prof, "BabyLove", now) > 0 and 2.0 or 1.0
	local inspireStacks = getActiveBuffStacks(prof, "Inspire", now)
	local bearBonus = getActiveBuffStacks(prof, "BearMorph", now) > 0 and 2.0 or 1.0
	local tabbyStacks = getActiveBuffStacks(prof, "TabbyLove", now)

	local markPollenBonus = 1.0
	local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if hrp then
		for _, mk in pairs(activeMarks) do
			if mk.Owner == player and mk.MarkType == "Pollen" and (hrp.Position - mk.Pos).Magnitude <= mk.Radius then
				markPollenBonus = math.max(markPollenBonus, 1.5)
			end
		end
	end

	local general = gear.PollenMult
		* (1 + focusStacks * 0.12 + melodyBonus + rageStacks * 0.2 + tabbyStacks * 0.03)
		* babyBonus
		* (1 + inspireStacks * 0.5)
		* bearBonus
		* markPollenBonus

	local red = gear.RedMult * (1 + getActiveBuffStacks(prof, "RedBoost", now) * 0.2)
	local blue = gear.BlueMult * (1 + getActiveBuffStacks(prof, "BlueBoost", now) * 0.2)
	local white = gear.WhiteMult * (1 + getActiveBuffStacks(prof, "WhiteBoost", now) * 0.2)
	local convOut = gear.ConvertMult
	if Hooks.modifyMults then
		local ok, g2, r2, b2, w2, c2 = pcall(Hooks.modifyMults, player, prof, general, red, blue, white, convOut)
		if ok then general, red, blue, white, convOut = g2, r2, b2, w2, c2 end
	end
	return general, red, blue, white, convOut
end

local function collectAbilityToken(owner, tokenPart, data, now, fromLink)
	if not tokenPart or not activeTokens[tokenPart] then return end
	activeTokens[tokenPart] = nil
	local spawnPos = data.SpawnPos
	if tokenPart.Parent then
		if Hooks.popToken then Hooks.popToken(tokenPart) else tokenPart:Destroy() end
	end

	local prof = profiles[owner]
	if not prof then return end
	local def = data.Def
	local abilityName = data.AbilityName
	local lvlMult = 1 + ((data.BeeLevel or 1) - 1) * 0.15

	if def.Kind == "Item" then
		if Hooks.collectItem then Hooks.collectItem(owner, abilityName) end

	elseif def.Kind == "Gift" then
		local baseHoney = math.floor((60 + countBees(prof) * 25) * (def.HoneyMult or 1) * lvlMult * (Hooks.honeyTokenMult and Hooks.honeyTokenMult(owner) or 1))
		setCoreStat(owner, "Honey", getCoreStat(owner, "Honey") + baseHoney)
		StateRemote:FireClient(owner, "Popup", { Pos = spawnPos, Text = "+" .. baseHoney, Color = "Honey" })
		if not fromLink then
			notifyPlayer(owner, abilityName .. ": +" .. baseHoney .. " мёда!", def.Color)
		end

	elseif def.Kind == "Buff" then
		local stacks = addBuffStack(prof, def.Buff, def.Dur or 15, def.MaxStacks or 10, now)
		if def.Buff == "Haste" or def.Buff == "BearMorph" then
			refreshPlayerMovementAndStats(owner)
		end
		if not fromLink then
			notifyPlayer(owner, string.format("%s x%d — %s", abilityName, stacks, def.Desc), def.Color)
		end

	elseif def.Kind == "Mark" then
		spawnFieldMark(owner, spawnPos - Vector3.new(0, 2.0, 0), def.MarkType, def.Radius or 12, def.Dur or 8, def.Color)
		if not fromLink then
			notifyPlayer(owner, abilityName .. ": " .. def.Desc, def.Color)
		end

	elseif def.Kind == "Link" then
		local linkedCount = 0
		local toCollect = {}
		for otherPart, otherData in pairs(activeTokens) do
			if otherData.Owner == owner and otherPart ~= tokenPart then
				table.insert(toCollect, { Part = otherPart, Data = otherData })
			end
		end
		for _, item in ipairs(toCollect) do
			spawnLinkBeam(spawnPos, item.Data.SpawnPos)
			collectAbilityToken(owner, item.Part, item.Data, now, true)
			linkedCount += 1
		end
		local bonusHoney = math.floor((40 + linkedCount * 50) * lvlMult)
		setCoreStat(owner, "Honey", getCoreStat(owner, "Honey") + bonusHoney)
		StateRemote:FireClient(owner, "Popup", { Pos = spawnPos, Text = "+" .. bonusHoney, Color = "Honey" })
		notifyPlayer(owner, string.format("Token Link! Собрано токенов: %d (+%d мёда)", linkedCount, bonusHoney), def.Color)

	elseif def.Kind == "Bomb" or def.Kind == "Burst" then
		local pollen = getCoreStat(owner, "Pollen")
		local capacity = getCoreStat(owner, "Capacity")
		spawnVisualRing(spawnPos - Vector3.new(0, 2.0, 0), def.Radius or 12, def.Color)

		local flowers = findNearbyFlowers(spawnPos, def.Radius or 12, def.Patches or 16, nil, false)
		local genM, redM, blueM, whiteM = computePlayerPollenMults(owner, prof, now)
		local gainedTotal = 0
		local beamsLeft = def.Beams or 0

		for _, rec in ipairs(flowers) do
			local cMult = genM * lvlMult
			if rec.Color == "Red" then cMult *= redM
			elseif rec.Color == "Blue" then cMult *= blueM
			else cMult *= whiteM end
			if def.BombColor and rec.Color == def.BombColor then
				cMult *= 1.65
			end
			local g = harvestFlower(rec, def.Power or 12, cMult)
			gainedTotal += g
			if beamsLeft > 0 then
				beamsLeft -= 1
				spawnSkyBeam(Vector3.new(rec.X, rec.BaseY, rec.Z), def.Color)
			end
		end

		local added = math.min(math.max(0, capacity - pollen), gainedTotal)
		if added > 0 then
			setCoreStat(owner, "Pollen", pollen + added)
			StateRemote:FireClient(owner, "Popup", { Pos = spawnPos, Text = "+" .. added, Color = def.BombColor or "White" })
		end
		if not fromLink then
			notifyPlayer(owner, abilityName .. ": +" .. added .. " пыльцы!", def.Color)
		end
	end
end

local function updateAllBeesAndTokens(dt)
	local now = os.clock()

	-- 1. Regrow harvested flowers
	for rec in pairs(regrowingFlowers) do
		local nextH = math.min(rec.MaxH, rec.CurH + dt * 0.22)
		rec.CurH = nextH
		local p = rec.Part
		if p and p.Parent then
			p.Size = Vector3.new(p.Size.X, nextH, p.Size.Z)
			p.Position = Vector3.new(rec.X, rec.BaseY + nextH * 0.5, rec.Z)
		end
		if nextH >= rec.MaxH - 0.001 then
			regrowingFlowers[rec] = nil
		end
	end

	-- 2. Expire active field marks
	for markPart, mk in pairs(activeMarks) do
		if not markPart.Parent or now >= mk.ExpiresAt then
			if markPart.Parent then markPart:Destroy() end
			activeMarks[markPart] = nil
		elseif mk.MarkType == "Honey" then
			local owner = mk.Owner
			local hrp = owner and owner.Character and owner.Character:FindFirstChild("HumanoidRootPart")
			if hrp and (hrp.Position - mk.Pos).Magnitude <= mk.Radius then
				local p = getCoreStat(owner, "Pollen")
				if p > 0 then
					local conv = math.min(p, math.max(5, math.floor(dt * 120)))
					setCoreStat(owner, "Pollen", p - conv)
					setCoreStat(owner, "Honey", getCoreStat(owner, "Honey") + conv)
				end
			end
		end
	end

	-- 3. Spin VERTICAL circular ability tokens & check pickup
	for tokenPart, data in pairs(activeTokens) do
		if not tokenPart.Parent or now >= data.ExpiresAt then
			if tokenPart.Parent then tokenPart:Destroy() end
			activeTokens[tokenPart] = nil
		else
			local bob = math.sin(now * 2.6 + data.Phase) * 0.35
			-- PURE Y-AXIS SPIN (NO 90-deg Z tilt!) -> stands 100% VERTICAL like real BSS!
			local cf = CFrame.new(data.SpawnPos + Vector3.new(0, bob, 0))
				* CFrame.Angles(0, now * 2.1 + data.Phase, 0)
			if not data.Kind then tokenPart.CFrame = cf end
			if data.Halo and data.Halo.Parent then
				data.Halo.CFrame = cf
			end

			local owner = data.Owner
			local char = owner and owner.Character
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			if hrp and (hrp.Position - data.SpawnPos).Magnitude <= 5.5 then
				collectAbilityToken(owner, tokenPart, data, now, false)
			end
		end
	end

	-- 4. Update player buffs & bees (steady wings, gentle moderate body sway, nose-down digging animation!)
	for player, prof in pairs(profiles) do
		local char = player.Character
		local hrp = char and char:FindFirstChild("HumanoidRootPart")

		if prof.Buffs then
			local speedChanged = false
			for bName, b in pairs(prof.Buffs) do
				if now >= b.ExpiresAt then
					prof.Buffs[bName] = nil
					if bName == "Haste" or bName == "BearMorph" then
						speedChanged = true
					end
				end
			end
			if speedChanged then
				refreshPlayerMovementAndStats(player)
			end
		end

		if prof.IsConverting then
			local pollen = getCoreStat(player, "Pollen")
			if pollen <= 0 or not atOwnHive(player, prof, hrp) then
				prof.IsConverting = false
				if pollen <= 0 then
					notifyPlayer(player, "Вся пыльца превращена в мёд!", Color3.fromRGB(255, 215, 65))
				end
				syncPlayerState(player)
			end
		end

		local playerBees = activeBees[player]
		if playerBees and hrp then
			local pollen = getCoreStat(player, "Pollen")
			local capacity = getCoreStat(player, "Capacity")
			local field = (not prof.IsConverting) and getFieldAtPosition(hrp.Position) or nil
			local genM, redM, blueM, whiteM, convM = computePlayerPollenMults(player, prof, now)

			local beeIndex = 0
			for _, rt in pairs(playerBees) do
				beeIndex += 1
				if rt.Body and rt.Body.Parent then
					local levelMult = 1 + ((rt.BeeData.Level or 1) - 1) * 0.12
					local moveSpeed = math.clamp((rt.Info.Movespeed or 15) * (1 + ((rt.BeeData.Level or 1) - 1) * 0.03), 12, 22)
					local targetPos = rt.CurPos
					local wantPitch = 0
					local wantRoll = math.sin(now * 2.8 + rt.Phase) * math.rad(10)
					local wantYawOffset = 0

					if prof.IsConverting and pollen > 0 then
						if rt.State ~= "ConvertToPlayer" and rt.State ~= "ConvertToHive" then
							rt.State = "ConvertToPlayer"
							rt.StateTimer = 0
						end
						if rt.State == "ConvertToPlayer" then
							targetPos = hrp.Position + Vector3.new(math.cos(rt.Phase + beeIndex) * 2.5, 1.5, math.sin(rt.Phase + beeIndex) * 2.5)
							if (rt.CurPos - targetPos).Magnitude < 2.2 then
								rt.State = "ConvertToHive"
								rt.StateTimer = 0
							end
						else
							targetPos = rt.HomePos
							if (rt.CurPos - targetPos).Magnitude < 1.8 then
								rt.StateTimer += dt
								if rt.StateTimer >= math.max(0.6, rt.Info.ConvertTime * 0.45) then
									local curPollen = getCoreStat(player, "Pollen")
									if curPollen > 0 then
										local conv = math.min(curPollen, math.max(10, math.floor(rt.Info.ConvertAmount * levelMult * convM)))
										setCoreStat(player, "Pollen", curPollen - conv)
										setCoreStat(player, "Honey", getCoreStat(player, "Honey") + conv)
										StateRemote:FireClient(player, "Popup", {
											Pos = rt.HomePos + Vector3.new(0, 1.2, 0),
											Text = "+" .. conv,
											Color = "Honey",
										})
										pollen = curPollen - conv
									end
									rt.State = "ConvertToPlayer"
									rt.StateTimer = 0
								end
							end
						end

					elseif field and pollen < capacity then
						if rt.State ~= "Gather" and rt.State ~= "Digging" then
							rt.State = "Gather"
							rt.TargetFlower = nil
							rt.StateTimer = 0
							rt.DigHarvested = false
						end

						if rt.State == "Digging" then
							if not rt.TargetFlower or not rt.TargetFlower.Part or not rt.TargetFlower.Part.Parent then
								rt.State = "Gather"
								rt.StateTimer = 0
							else
								rt.StateTimer += dt
								local digDur = math.max(1.25, math.min(2.0, rt.Info.GatherTime * 0.5))
								local flowerTop = Vector3.new(rt.TargetFlower.X, rt.TargetFlower.BaseY + rt.TargetFlower.CurH, rt.TargetFlower.Z)
								local dip = math.sin(math.min(1, rt.StateTimer / digDur) * math.pi) * 0.45
								targetPos = flowerTop + Vector3.new(0, 1.35 - dip, 0)

								if rt.StateTimer < digDur * 0.78 then
									-- Looking nose-down into the flower & swaying left/right while digging
									wantPitch = -math.rad(58)
									wantYawOffset = math.sin(rt.StateTimer * 5.2 + rt.Phase) * math.rad(20)
									wantRoll = math.sin(rt.StateTimer * 5.2 + rt.Phase) * math.rad(13)
								else
									-- Smoothly straightening back upright
									wantPitch = 0
									wantYawOffset = 0
									wantRoll = 0
								end

								if not rt.DigHarvested and rt.StateTimer >= digDur * 0.58 then
									rt.DigHarvested = true
									local curP = getCoreStat(player, "Pollen")
									if curP < capacity then
										local cMult = genM
										if rt.TargetFlower.Color == "Red" then cMult *= redM
										elseif rt.TargetFlower.Color == "Blue" then cMult *= blueM
										else cMult *= whiteM end
										local gained, fColor = harvestFlower(rt.TargetFlower, math.floor(rt.Info.GatherAmount * levelMult * 0.65), cMult)
										local added = math.min(capacity - curP, gained)
										if added > 0 then
											setCoreStat(player, "Pollen", curP + added)
											pollen = curP + added
											StateRemote:FireClient(player, "Popup", {
												Pos = flowerTop + Vector3.new(0, 1.5, 0),
												Text = "+" .. added,
												Color = fColor,
											})
										end
									end
									-- Spawn this bee's OWN unique BSS ability token!
									if now >= (rt.AbilityCooldown or 0) then
										local abilList = BEE_ABILITIES[rt.BeeData.BeeType] or BEE_ABILITIES.Basic
										local chosen = abilList[math.random(1, #abilList)]
										spawnAbilityToken(player, Vector3.new(rt.TargetFlower.X, rt.TargetFlower.BaseY + 1.5, rt.TargetFlower.Z), chosen, rt.BeeData.Level or 1)
										rt.AbilityCooldown = now + math.random(9, 16)
									end
								end

								if rt.StateTimer >= digDur then
									rt.State = "Gather"
									rt.StateTimer = 0
									rt.DigHarvested = false
									rt.TargetFlower = nil
								end
							end
						else
							if not rt.TargetFlower or not rt.TargetFlower.Part or not rt.TargetFlower.Part.Parent or rt.TargetFlower.CurH <= 0.45 then
								local near = findNearbyFlowers(hrp.Position, 22, 16, nil, false)
								if #near > 0 then
									rt.TargetFlower = near[math.random(1, #near)]
								end
							end
							if rt.TargetFlower then
								targetPos = Vector3.new(rt.TargetFlower.X, rt.TargetFlower.BaseY + rt.TargetFlower.CurH + 1.55, rt.TargetFlower.Z)
								if (rt.CurPos - targetPos).Magnitude < 1.35 then
									rt.State = "Digging"
									rt.StateTimer = 0
									rt.DigHarvested = false
								end
							else
								local ang = now * 0.85 + beeIndex * 1.3
								targetPos = hrp.Position + Vector3.new(math.cos(ang) * 6, 4 + math.sin(now * 1.8 + rt.Phase) * 0.45, math.sin(ang) * 6)
							end
						end
					else
						rt.State = "Follow"
						rt.TargetFlower = nil
						rt.DigHarvested = false
						local ring = 5.5 + (beeIndex % 3) * 1.8
						local ang = now * 0.72 + beeIndex * 2.1 + rt.Phase
						local bob = math.sin(now * 2.2 + rt.Phase) * 0.45
						targetPos = hrp.Position + Vector3.new(math.cos(ang) * ring, 3.8 + (beeIndex % 4) * 0.6 + bob, math.sin(ang) * ring)
					end

					-- Smooth movement + steady wings + gentle left/right sway!
					local diff = targetPos - rt.CurPos
					local dist = diff.Magnitude
					local step = math.min(dist, moveSpeed * dt)
					local nextPos = (dist > 0.03) and (rt.CurPos + diff.Unit * step) or rt.CurPos
					rt.CurPos = nextPos

					local flatLook = Vector3.new(diff.X, 0, diff.Z)
					if flatLook.Magnitude > 0.15 and rt.State ~= "Digging" then
						local desiredYaw = math.atan2(-flatLook.X, -flatLook.Z)
						local deltaYaw = ((desiredYaw - rt.CurYaw + math.pi) % (math.pi * 2)) - math.pi
						rt.CurYaw = rt.CurYaw + deltaYaw * math.min(1, dt * 7)
					end

					local blend = math.min(1, dt * 8)
					rt.CurPitch = rt.CurPitch + (wantPitch - rt.CurPitch) * blend
					rt.CurRoll = rt.CurRoll + (wantRoll - rt.CurRoll) * blend

					local cf = CFrame.new(nextPos)
						* CFrame.Angles(0, rt.CurYaw + wantYawOffset, 0)
						* CFrame.Angles(rt.CurPitch, 0, rt.CurRoll)

					rt.Body.CFrame = cf
					for _, entry in ipairs(rt.ChildParts) do
						entry.Part.CFrame = cf * entry.Offset
					end
				end
			end
		end
	end
end

-- ==================== ACTIONS ====================
local function handleSwingLegacy(player)
	local prof = profiles[player]
	if not prof then return end
	local colDef = COLLECTORS[prof.EquippedCollector] or COLLECTORS.Scooper
	local now = os.clock()
	if now - (prof.LastSwing or 0) < (colDef.Cooldown * 0.85) then
		return
	end
	prof.LastSwing = now

	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	if not hrp then return end

	local pollen = getCoreStat(player, "Pollen")
	local capacity = getCoreStat(player, "Capacity")
	if pollen >= capacity then
		if now - (prof.LastFullWarn or 0) > 4 then
			prof.LastFullWarn = now
			notifyPlayer(player, "Рюкзак полон! Вернись к улью и нажми [E], чтобы сделать мёд.", Color3.fromRGB(255, 110, 95))
		end
		return
	end

	local look = hrp.CFrame.LookVector
	local searchCenter = (colDef.Mode == "Front") and (hrp.Position + look * 3.5) or hrp.Position
	local flowers = findNearbyFlowers(searchCenter, colDef.Range, colDef.MaxPatches, look, colDef.Mode == "Front")
	if #flowers == 0 then
		return
	end

	local genM, redM, blueM, whiteM = computePlayerPollenMults(player, prof, now)
	local totalByColor = { White = 0, Red = 0, Blue = 0 }
	local totalGained = 0
	local avgPos = Vector3.zero

	for _, rec in ipairs(flowers) do
		local cMult = genM * (colDef.PollenMult or 1)
		if rec.Color == "Red" then cMult *= redM * (colDef.RedMult or 1)
		elseif rec.Color == "Blue" then cMult *= blueM * (colDef.BlueMult or 1)
		else cMult *= whiteM * (colDef.WhiteMult or 1) end
		local gained, col = harvestFlower(rec, colDef.Power, cMult)
		totalByColor[col] = (totalByColor[col] or 0) + gained
		totalGained += gained
		avgPos += Vector3.new(rec.X, rec.BaseY + 2.6, rec.Z)
	end

	avgPos = avgPos / #flowers
	local added = math.min(capacity - pollen, totalGained)
	if added > 0 then
		setCoreStat(player, "Pollen", pollen + added)
		local domColor = "White"
		if totalByColor.Red >= totalByColor.White and totalByColor.Red >= totalByColor.Blue then
			domColor = "Red"
		elseif totalByColor.Blue >= totalByColor.White and totalByColor.Blue >= totalByColor.Red then
			domColor = "Blue"
		end
		StateRemote:FireClient(player, "Popup", { Pos = avgPos, Text = "+" .. added, Color = domColor })
	end
end

local function handleSwing(player)
	if Hooks.swing then
		local ok, handled = pcall(Hooks.swing, player)
		if ok and handled then return end
		if not ok then warn("[BeeSworm] swing hook:", handled) end
	end
	handleSwingLegacy(player)
end

local function handleClaimHive(player, hiveName)
	BSSBridge.claimHiveLegacy(player, hiveName)
end

local function handleUseItemOnCell(player, itemName, slotKey)
	local prof = profiles[player]
	if not prof then return end
	if not prof.HiveName then
		notifyPlayer(player, "Сначала подойди к свободному улью и нажми [E], чтобы занять его!", Color3.fromRGB(255, 175, 75))
		return
	end
	local meta = ITEMS_META[itemName]
	if not meta then return end
	local qty = prof.Inventory[itemName] or 0
	if qty <= 0 then
		notifyPlayer(player, "У тебя закончились " .. meta.Display .. "!", Color3.fromRGB(255, 105, 95))
		return
	end

	local hiveModel = HoneycombsFolder:FindFirstChild(prof.HiveName)
	local cellsFolder = hiveModel and hiveModel:FindFirstChild("Cells")
	if not cellsFolder then return end

	-- Support auto-picking first empty cell (or first occupied cell for RJ/Treat)
	if slotKey == "AUTO" then
		slotKey = nil
		for row = 1, 8 do
			for col = 1, 5 do
				local k = "C" .. col .. "," .. row
				if cellsFolder:FindFirstChild(k) then
					local occupied = prof.HiveCells[k] ~= nil
					if meta.Kind == "Egg" and not occupied then
						slotKey = k
						break
					elseif (meta.Kind == "Transform" or meta.Kind == "Feed") and occupied then
						slotKey = k
						break
					end
				end
			end
			if slotKey then break end
		end
		if not slotKey then
			if meta.Kind == "Egg" then
				notifyPlayer(player, "Все 25 сот в улье уже заняты!", Color3.fromRGB(255, 130, 80))
			else
				notifyPlayer(player, "Сначала вылупи хотя бы одну пчелу в улье!", Color3.fromRGB(255, 170, 80))
			end
			return
		end
	end

	local cellModel = cellsFolder:FindFirstChild(slotKey)
	if not cellModel then return end
	local existing = prof.HiveCells[slotKey]

	if meta.Kind == "Egg" then
		if existing then
			notifyPlayer(player, "Эта сота уже занята! Выбери пустую соту (или используй Королевское желе).", Color3.fromRGB(255, 160, 80))
			return
		end
		prof.Inventory[itemName] = qty - 1
		local beeName, rarity = rollBeeForItem(itemName)
		local beeData = { BeeType = beeName, Rarity = rarity, Level = 1, Bond = 0 }
		prof.HiveCells[slotKey] = beeData
		styleHiveCellVisual(cellModel, beeData)
		spawnSingleBee(player, slotKey, beeData)
		setCoreStat(player, "BeeCount", countBees(prof))
		notifyPlayer(player, string.format("Вылупилась %s Bee (%s) в соте %s!", beeName, rarity, slotKey), RARITY_COLORS[rarity])
		syncPlayerState(player)
	elseif meta.Kind == "Transform" then
		if not existing then
			notifyPlayer(player, "Королевское желе можно использовать только на занятой соте!", Color3.fromRGB(255, 160, 80))
			return
		end
		prof.Inventory[itemName] = qty - 1
		local beeName, rarity = rollBeeForItem(itemName)
		existing.BeeType = beeName
		existing.Rarity = rarity
		styleHiveCellVisual(cellModel, existing)
		spawnSingleBee(player, slotKey, existing)
		notifyPlayer(player, string.format("Пчела превратилась в %s Bee (%s)!", beeName, rarity), RARITY_COLORS[rarity])
		syncPlayerState(player)
	elseif meta.Kind == "Feed" then
		if not existing then
			notifyPlayer(player, "Лакомство можно скормить только пчеле в занятой соте!", Color3.fromRGB(255, 160, 80))
			return
		end
		prof.Inventory[itemName] = qty - 1
		existing.Bond = (existing.Bond or 0) + math.max(0, math.floor(25 * (Hooks.bondMult and Hooks.bondMult(player) or 1) + 0.5))
		local needed = (existing.Level or 1) * 50
		if existing.Bond >= needed then
			existing.Bond -= needed
			existing.Level = (existing.Level or 1) + 1
			styleHiveCellVisual(cellModel, existing)
			notifyPlayer(player, string.format("%s Bee повысила уровень до %d!", existing.BeeType, existing.Level), Color3.fromRGB(115, 250, 145))
		else
			notifyPlayer(player, string.format("%s Bee съела Treat (+25 опыта, %d/%d)", existing.BeeType, existing.Bond, needed), Color3.fromRGB(255, 225, 120))
		end
		syncPlayerState(player)
	end
end

local function handleToggleMakeHoney(player)
	local prof = profiles[player]
	if not prof or not prof.HiveName then return end
	if prof.IsConverting then
		prof.IsConverting = false
		syncPlayerState(player)
		return
	end
	local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if not atOwnHive(player, prof, root) then return end
	if countBees(prof) <= 0 then
		notifyPlayer(player, "Сначала поставь хотя бы одну пчелу в улей, чтобы перерабатывать пыльцу в мёд!", Color3.fromRGB(255, 165, 75))
		return
	end
	if getCoreStat(player, "Pollen") <= 0 then
		notifyPlayer(player, "В рюкзаке нет пыльцы! Сходи на поле и собери пыльцу.", Color3.fromRGB(255, 190, 90))
		return
	end
	prof.IsConverting = true
	notifyPlayer(player, "Пчёлы перерабатывают пыльцу в мёд...", Color3.fromRGB(255, 215, 60))
	syncPlayerState(player)
end

local function handleUnequipGear(player, category)
	local prof = profiles[player]
	local meta = GEAR_CATEGORY_META[category]
	if not (prof and meta) then return end
	if meta.Default ~= nil then
		notifyPlayer(player, "Стартовый слот нельзя снять полностью.", Color3.fromRGB(255, 165, 90))
		return
	end
	prof[meta.EquippedKey] = nil
	if player.Character then
		if category == "Parachute" then
			stripPlayerGear(player.Character, "Parachute")
		else
			equipGearOnCharacter(player, player.Character, false)
		end
	end
	notifyPlayer(player, "Снято (" .. meta.Label .. ").", Color3.fromRGB(200, 220, 255))
	syncPlayerState(player)
end

local function handleBuyItem(player, category, itemName)
	local prof = profiles[player]
	if not prof then return end
	local honey = getCoreStat(player, "Honey")

	local meta = GEAR_CATEGORY_META[category]
	if meta then
		local def = meta.Table[itemName]
		if not def then return end
		local owned = prof[meta.OwnedKey]
		if def.AdminOnly and not owned[itemName] then
			notifyPlayer(player, "Этот предмет выдаётся только администратором.", Color3.fromRGB(255, 105, 95))
			return
		end
		if owned[itemName] then
			prof[meta.EquippedKey] = itemName
			if player.Character then equipGearOnCharacter(player, player.Character, false) end
			notifyPlayer(player, "Надето (" .. meta.Label .. "): " .. itemName, Color3.fromRGB(120, 235, 255))
			syncPlayerState(player)
			return
		end
		if honey < def.Cost then
			notifyPlayer(player, "Недостаточно мёда! Нужно " .. def.Cost .. " Honey.", Color3.fromRGB(255, 105, 95))
			return
		end
		setCoreStat(player, "Honey", honey - def.Cost)
		owned[itemName] = true
		prof[meta.EquippedKey] = itemName
		if player.Character then equipGearOnCharacter(player, player.Character, false) end
		notifyPlayer(player, "Куплено и надето (" .. meta.Label .. "): " .. itemName .. "!", Color3.fromRGB(100, 245, 130))
		syncPlayerState(player)
		return
	end

	if category == "Item" then
		local cost = 0
		if itemName == "BasicEgg" then
			cost = getBasicEggCost(prof.BasicEggsBought)
		elseif itemName == "RoyalJelly" then
			cost = 5000
		elseif itemName == "Treat" then
			cost = 1000
		elseif itemName == "SilverEgg" then
			cost = 50000
		elseif itemName == "GoldEgg" then
			cost = 250000
		elseif itemName == "DiamondEgg" then
			cost = 1000000
		elseif itemName == "MythicEgg" then
			cost = 25000000
		else
			return
		end
		if honey < cost then
			notifyPlayer(player, "Недостаточно мёда! Нужно " .. cost .. " Honey.", Color3.fromRGB(255, 105, 95))
			return
		end
		setCoreStat(player, "Honey", honey - cost)
		if itemName == "BasicEgg" then
			prof.BasicEggsBought = (prof.BasicEggsBought or 0) + 1
		end
		prof.Inventory[itemName] = (prof.Inventory[itemName] or 0) + 1
		local disp = ITEMS_META[itemName] and ITEMS_META[itemName].Display or itemName
		notifyPlayer(player, "Куплено: " .. disp .. "!", Color3.fromRGB(100, 245, 130))
		syncPlayerState(player)
	end
end

local function handleTeleportToHive(player)
	local prof = profiles[player]
	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	if not (prof and hrp) then return end
	if prof.HiveName then
		local p = hiveCircle(prof.HiveName)
		if p and p:IsA("BasePart") then
			hrp.CFrame = CFrame.new(p.Position + Vector3.new(0, 4, 0))
			hrp.AssemblyLinearVelocity = Vector3.zero
			return
		end
	end
	local spawnLoc = Workspace:FindFirstChild("SpawnLocation")
	if spawnLoc and spawnLoc:IsA("BasePart") then
		hrp.CFrame = CFrame.new(spawnLoc.Position + Vector3.new(0, 4.5, 0))
		hrp.AssemblyLinearVelocity = Vector3.zero
	end
end

-- ==================== ADMIN / STUDIO TEST COMMANDS ====================
local function isAdmin(player)
	return (Hooks.isAdmin and Hooks.isAdmin(player)) or RunService:IsStudio() or (game.CreatorType == Enum.CreatorType.User and player.UserId == game.CreatorId)
end

local function parseFriendlyNumber(raw)
	if not raw then return nil end
	local s = string.lower(tostring(raw)):gsub(",", ""):gsub("_", ""):gsub("%s+", "")
	local mult = 1
	if string.sub(s, -1) == "k" then
		mult = 1e3
		s = string.sub(s, 1, -2)
	elseif string.sub(s, -1) == "m" then
		mult = 1e6
		s = string.sub(s, 1, -2)
	elseif string.sub(s, -1) == "b" then
		mult = 1e9
		s = string.sub(s, 1, -2)
	end
	local n = tonumber(s)
	if not n then return nil end
	return math.floor(n * mult)
end

local ITEM_ALIASES = {
	basicegg = "BasicEgg", basic = "BasicEgg", egg = "BasicEgg",
	silveregg = "SilverEgg", silver = "SilverEgg",
	goldegg = "GoldEgg", gold = "GoldEgg",
	diamondegg = "DiamondEgg", diamond = "DiamondEgg",
	mythicegg = "MythicEgg", mythic = "MythicEgg",
	royaljelly = "RoyalJelly", jelly = "RoyalJelly", rj = "RoyalJelly",
	treat = "Treat", treats = "Treat",
}

local function resolveItemKey(raw)
	if not raw then return nil end
	if ITEMS_META[raw] then return raw end
	local low = string.lower(tostring(raw)):gsub("[%s%-_]+", "")
	if ITEM_ALIASES[low] then return ITEM_ALIASES[low] end
	for k in pairs(ITEMS_META) do
		if string.lower(k) == low then return k end
	end
	return nil
end

local GEAR_SEARCH_ORDER = { "Collector", "Backpack", "Mask", "Boots", "LeftGuard", "RightGuard", "Belt", "Parachute" }

local function resolveGearKey(raw)
	if not raw or raw == "" then return nil, nil end
	local low = string.lower(raw):gsub("%s+", " "):gsub("^%s+", ""):gsub("%s+$", "")
	for _, cat in ipairs(GEAR_SEARCH_ORDER) do
		local tbl = GEAR_CATEGORY_META[cat].Table
		if tbl[raw] then return cat, raw end
	end
	for _, cat in ipairs(GEAR_SEARCH_ORDER) do
		local tbl = GEAR_CATEGORY_META[cat].Table
		for k in pairs(tbl) do
			if string.lower(k) == low then return cat, k end
		end
	end
	for _, cat in ipairs(GEAR_SEARCH_ORDER) do
		local tbl = GEAR_CATEGORY_META[cat].Table
		for k in pairs(tbl) do
			if string.find(string.lower(k), low, 1, true) then return cat, k end
		end
	end
	return nil, nil
end

local function resolveBeeName(raw)
	if not raw or raw == "" then return nil end
	local clean = string.lower(raw):gsub("%s+bee$", ""):gsub("^%s+", ""):gsub("%s+$", "")
	for _, m in ipairs(BeeModels:GetChildren()) do
		if string.lower(m.Name) == clean then
			return m.Name
		end
	end
	for _, m in ipairs(BeeModels:GetChildren()) do
		if string.find(string.lower(m.Name), clean, 1, true) then
			return m.Name
		end
	end
	return nil
end

local function findFirstEmptyCell(prof)
	if not prof or not prof.HiveName then return nil end
	local hiveModel = HoneycombsFolder:FindFirstChild(prof.HiveName)
	local cellsFolder = hiveModel and hiveModel:FindFirstChild("Cells")
	if not cellsFolder then return nil end
	for row = 1, 8 do
		for col = 1, 5 do
			local k = "C" .. col .. "," .. row
			if cellsFolder:FindFirstChild(k) and prof.HiveCells[k] == nil then
				return k
			end
		end
	end
	return nil
end

local function autoClaimAnyFreeHive(player)
	local prof = profiles[player]
	if not prof then return false end
	if prof.HiveName then return true end
	for i = 1, 6 do
		local hn = "Hive" .. i
		if not hiveOwners[hn] then
			handleClaimHive(player, hn)
			return prof.HiveName ~= nil
		end
	end
	return false
end

local function removeBeeAtSlot(player, slotKey)
	local prof = profiles[player]
	if not prof or not prof.HiveName then return false end
	if not prof.HiveCells[slotKey] then return false end
	prof.HiveCells[slotKey] = nil
	if activeBees[player] and activeBees[player][slotKey] then
		local rt = activeBees[player][slotKey]
		if rt.Model and rt.Model.Parent then
			rt.Model:Destroy()
		end
		activeBees[player][slotKey] = nil
	end
	local hiveModel = HoneycombsFolder:FindFirstChild(prof.HiveName)
	local cellsFolder = hiveModel and hiveModel:FindFirstChild("Cells")
	local cellModel = cellsFolder and cellsFolder:FindFirstChild(slotKey)
	if cellModel then
		styleHiveCellVisual(cellModel, nil)
	end
	setCoreStat(player, "BeeCount", countBees(prof))
	syncPlayerState(player)
	return true
end

local lastAdminCmd = {} -- [player] = { text = ..., t = ... }

local function handleChatCommand(player, message, allowNoPrefix)
	if not isAdmin(player) then return end
	if type(message) ~= "string" then return end
	local trimmed = message:gsub("^%s+", ""):gsub("%s+$", "")
	if trimmed == "" then return end

	local first = string.sub(trimmed, 1, 1)
	if first == ";" or first == "/" or first == "!" then
		trimmed = string.sub(trimmed, 2)
	elseif not allowNoPrefix then
		return
	end

	-- Deduplicate across TextChatCommand / SendingMessage / Player.Chatted
	local now = os.clock()
	local prev = lastAdminCmd[player]
	if prev and prev.text == trimmed and (now - prev.t) < 0.25 then
		return
	end
	lastAdminCmd[player] = { text = trimmed, t = now }

	local args = {}
	for w in string.gmatch(trimmed, "%S+") do
		table.insert(args, w)
	end
	local cmd = string.lower(args[1] or "")
	local prof = profiles[player]
	if not prof then return end

	if cmd == "honey" or cmd == "sethoney" then
		local amt = parseFriendlyNumber(args[2])
		if amt then
			local clamped = math.clamp(amt, 0, 9e15)
			setCoreStat(player, "Honey", clamped)
			notifyPlayer(player, "Мёд установлен: " .. tostring(clamped), Color3.fromRGB(255, 220, 75))
		else
			notifyPlayer(player, "Пример: ;honey 50000 (или ;honey 1m, ;honey 0)", Color3.fromRGB(255, 160, 90))
		end

	elseif cmd == "addhoney" or cmd == "givehoney" then
		local amt = parseFriendlyNumber(args[2]) or 10000
		local nextVal = math.clamp(getCoreStat(player, "Honey") + amt, 0, 9e15)
		setCoreStat(player, "Honey", nextVal)
		local sign = amt >= 0 and "+" or ""
		notifyPlayer(player, string.format("Мёд %s%d (итого: %d)", sign, amt, nextVal), Color3.fromRGB(255, 220, 75))

	elseif cmd == "removehoney" or cmd == "subhoney" then
		local amt = math.abs(parseFriendlyNumber(args[2]) or 10000)
		local nextVal = math.clamp(getCoreStat(player, "Honey") - amt, 0, 9e15)
		setCoreStat(player, "Honey", nextVal)
		notifyPlayer(player, string.format("Снято мёда: -%d (итого: %d)", amt, nextVal), Color3.fromRGB(255, 175, 85))

	elseif cmd == "pollen" or cmd == "setpollen" then
		local arg = string.lower(args[2] or "full")
		local cap = getCoreStat(player, "Capacity")
		local target = cap
		if arg == "full" or arg == "max" then
			target = cap
		elseif arg == "clear" or arg == "empty" or arg == "0" then
			target = 0
		else
			local n = parseFriendlyNumber(arg)
			if n then target = math.clamp(n, 0, cap) end
		end
		setCoreStat(player, "Pollen", target)
		notifyPlayer(player, string.format("Пыльца: %d / %d", target, cap), Color3.fromRGB(255, 235, 130))

	elseif cmd == "egg" or cmd == "item" or cmd == "giveitem" then
		local itemKey = resolveItemKey(args[2] or "BasicEgg")
		local qty = math.clamp(parseFriendlyNumber(args[3]) or 1, 1, 500)
		if itemKey then
			prof.Inventory[itemKey] = (prof.Inventory[itemKey] or 0) + qty
			notifyPlayer(player, "Выдано: " .. itemKey .. " x" .. qty, Color3.fromRGB(130, 240, 255))
			syncPlayerState(player)
		else
			notifyPlayer(player, "Неизвестный предмет. Доступно: BasicEgg, SilverEgg, GoldEgg, DiamondEgg, MythicEgg, RoyalJelly, Treat", Color3.fromRGB(255, 130, 100))
		end

	elseif cmd == "removeegg" or cmd == "removeitem" or cmd == "takeitem" then
		local itemKey = resolveItemKey(args[2] or "BasicEgg")
		if itemKey then
			local cur = prof.Inventory[itemKey] or 0
			local rawQty = string.lower(args[3] or "1")
			local nextQty = 0
			if rawQty ~= "all" then
				local q = math.max(1, parseFriendlyNumber(rawQty) or 1)
				nextQty = math.max(0, cur - q)
			end
			prof.Inventory[itemKey] = nextQty
			notifyPlayer(player, string.format("Убрано %s (осталось: %d)", itemKey, nextQty), Color3.fromRGB(255, 175, 110))
			syncPlayerState(player)
		else
			notifyPlayer(player, "Укажи предмет: ;removeegg BasicEgg 1 (или all)", Color3.fromRGB(255, 130, 100))
		end

	elseif cmd == "clearitems" then
		for k in pairs(ITEMS_META) do
			prof.Inventory[k] = 0
		end
		notifyPlayer(player, "Инвентарь яиц и предметов очищен!", Color3.fromRGB(255, 175, 110))
		syncPlayerState(player)

	elseif cmd == "gear" or cmd == "givegear" then
		local rawName = table.concat(args, " ", 2)
		if string.lower(rawName) == "all" then
			for _, cat in ipairs(GEAR_SEARCH_ORDER) do
				local m = GEAR_CATEGORY_META[cat]
				for k in pairs(m.Table) do
					prof[m.OwnedKey][k] = true
				end
			end
			notifyPlayer(player, "Выдано ВСЁ снаряжение всех категорий!", Color3.fromRGB(120, 245, 150))
			syncPlayerState(player)
			return
		end
		local cat, gearKey = resolveGearKey(rawName)
		local meta = cat and GEAR_CATEGORY_META[cat]
		if meta and gearKey then
			prof[meta.OwnedKey][gearKey] = true
			prof[meta.EquippedKey] = gearKey
			if player.Character then equipGearOnCharacter(player, player.Character, false) end
			notifyPlayer(player, "Выдано и надето (" .. meta.Label .. "): " .. gearKey, Color3.fromRGB(120, 245, 150))
			syncPlayerState(player)
		else
			notifyPlayer(player, "Не найдено снаряжение: " .. rawName, Color3.fromRGB(255, 130, 100))
		end

	elseif cmd == "removegear" or cmd == "takegear" then
		local rawName = table.concat(args, " ", 2)
		local cat, gearKey = resolveGearKey(rawName)
		local meta = cat and GEAR_CATEGORY_META[cat]
		if meta and gearKey then
			if meta.Default and gearKey == meta.Default then
				notifyPlayer(player, "Стартовый " .. gearKey .. " нельзя удалить.", Color3.fromRGB(255, 160, 100))
				return
			end
			prof[meta.OwnedKey][gearKey] = nil
			if prof[meta.EquippedKey] == gearKey then
				prof[meta.EquippedKey] = meta.Default
				if player.Character then
					if cat == "Parachute" then stripPlayerGear(player.Character, "Parachute") end
					equipGearOnCharacter(player, player.Character, false)
				end
			end
			notifyPlayer(player, "Убрано (" .. meta.Label .. "): " .. gearKey, Color3.fromRGB(255, 175, 110))
			syncPlayerState(player)
		else
			notifyPlayer(player, "Не найдено снаряжение: " .. rawName, Color3.fromRGB(255, 130, 100))
		end

	elseif cmd == "bees" or cmd == "addbees" then
		local n = math.clamp(parseFriendlyNumber(args[2]) or 5, 1, 25)
		if not autoClaimAnyFreeHive(player) then
			notifyPlayer(player, "Нет свободного улья!", Color3.fromRGB(255, 130, 100))
			return
		end
		prof.Inventory.SilverEgg = (prof.Inventory.SilverEgg or 0) + n
		for _ = 1, n do
			handleUseItemOnCell(player, "SilverEgg", "AUTO")
		end

	elseif cmd == "givebee" or cmd == "bee" then
		local rawBee = table.concat(args, " ", 2)
		local beeName = resolveBeeName(rawBee)
		if not beeName then
			notifyPlayer(player, "Пчела не найдена: " .. rawBee .. " (пример: ;givebee Tabby)", Color3.fromRGB(255, 130, 100))
			return
		end
		if not autoClaimAnyFreeHive(player) then
			notifyPlayer(player, "Нет свободного улья!", Color3.fromRGB(255, 130, 100))
			return
		end
		local slotKey = findFirstEmptyCell(prof)
		if not slotKey then
			notifyPlayer(player, "В улье нет свободных сот (25/25)!", Color3.fromRGB(255, 130, 100))
			return
		end
		local rarity = ALL_VALID_BEES[beeName] or "Event"
		local beeData = { BeeType = beeName, Rarity = rarity, Level = 1, Bond = 0 }
		prof.HiveCells[slotKey] = beeData
		local hiveModel = HoneycombsFolder:FindFirstChild(prof.HiveName)
		local cellsFolder = hiveModel and hiveModel:FindFirstChild("Cells")
		local cellModel = cellsFolder and cellsFolder:FindFirstChild(slotKey)
		if cellModel then
			styleHiveCellVisual(cellModel, beeData)
		end
		spawnSingleBee(player, slotKey, beeData)
		setCoreStat(player, "BeeCount", countBees(prof))
		notifyPlayer(player, string.format("Посажена %s Bee в соту %s!", beeName, slotKey), RARITY_COLORS[rarity] or Color3.fromRGB(130, 245, 140))
		syncPlayerState(player)

	elseif cmd == "removebee" or cmd == "delbee" then
		if not prof.HiveName then
			notifyPlayer(player, "У тебя нет занятого улья.", Color3.fromRGB(255, 150, 90))
			return
		end
		local targetSlot = args[2]
		if not targetSlot or string.lower(targetSlot) == "last" then
			local keys = {}
			for k in pairs(prof.HiveCells) do table.insert(keys, k) end
			table.sort(keys)
			targetSlot = keys[#keys]
		else
			-- Normalize c1,1 -> C1,1
			targetSlot = string.upper(targetSlot)
		end
		if targetSlot and removeBeeAtSlot(player, targetSlot) then
			notifyPlayer(player, "Пчела удалена из соты " .. targetSlot, Color3.fromRGB(255, 175, 110))
		else
			notifyPlayer(player, "В этой соте нет пчелы (пример: ;removebee C1,1 или ;removebee last)", Color3.fromRGB(255, 130, 100))
		end

	elseif cmd == "clearbees" then
		if not prof.HiveName then return end
		destroyPlayerBees(player)
		prof.HiveCells = {}
		local hiveModel = HoneycombsFolder:FindFirstChild(prof.HiveName)
		local cellsFolder = hiveModel and hiveModel:FindFirstChild("Cells")
		if cellsFolder then
			for _, cell in ipairs(cellsFolder:GetChildren()) do
				if cell:IsA("Model") then styleHiveCellVisual(cell, nil) end
			end
		end
		setCoreStat(player, "BeeCount", 0)
		notifyPlayer(player, "Все пчёлы удалены из улья!", Color3.fromRGB(255, 175, 110))
		syncPlayerState(player)

	elseif cmd == "speed" or cmd == "ws" then
		local raw = string.lower(args[2] or "reset")
		if raw == "reset" or raw == "default" or raw == "auto" then
			prof.AdminSpeedOverride = nil
			refreshPlayerMovementAndStats(player)
			notifyPlayer(player, "Скорость бега сброшена на автоматическую (с учётом ботинок).", Color3.fromRGB(130, 230, 255))
		else
			local spd = math.clamp(parseFriendlyNumber(args[2]) or 16, 8, 200)
			prof.AdminSpeedOverride = spd
			refreshPlayerMovementAndStats(player)
			notifyPlayer(player, "Скорость бега: " .. spd, Color3.fromRGB(130, 230, 255))
		end

	elseif cmd == "reset" then
		setCoreStat(player, "Honey", 0)
		setCoreStat(player, "Pollen", 0)
		prof.OwnedBackpacks = { Pouch = true }
		prof.EquippedBackpack = "Pouch"
		prof.OwnedCollectors = { Scooper = true }
		prof.EquippedCollector = "Scooper"
		prof.OwnedMasks = {}
		prof.EquippedMask = nil
		prof.OwnedBoots = {}
		prof.EquippedBoots = nil
		prof.OwnedLeftGuards = {}
		prof.EquippedLeftGuard = nil
		prof.OwnedRightGuards = {}
		prof.EquippedRightGuard = nil
		prof.OwnedBelts = {}
		prof.EquippedBelt = nil
		prof.OwnedParachutes = {}
		prof.EquippedParachute = nil
		prof.Buffs = {}
		prof.AdminSpeedOverride = nil
		prof.Inventory = { BasicEgg = 1, RoyalJelly = 2, Treat = 10 }
		prof.BasicEggsBought = 0
		prof.IsConverting = false
		destroyPlayerBees(player)
		if prof.HiveName then
			resetHiveToUnclaimed(prof.HiveName)
			prof.HiveName = nil
		end
		prof.HiveCells = {}
		setCoreStat(player, "BeeCount", 0)
		if player.Character then
			stripPlayerGear(player.Character, "Parachute")
			equipGearOnCharacter(player, player.Character, false)
		end
		notifyPlayer(player, "Прогресс полностью сброшен!", Color3.fromRGB(255, 180, 90))
		syncPlayerState(player)

	elseif cmd == "cmds" or cmd == "help" then
		notifyPlayer(player, "Команды: ;honey, ;addhoney, ;pollen, ;egg, ;removeegg, ;gear, ;removegear, ;bees, ;givebee, ;removebee, ;clearbees, ;speed, ;reset", Color3.fromRGB(140, 235, 255))
	end
end

-- Register official Roblox TextChatCommands so /honey, /addhoney, etc. always work in TextChatService!
local function registerTextChatCommands()
	local cmdFolder = TextChatService:FindFirstChild("BeeSwormCommands")
	if not cmdFolder then
		cmdFolder = Instance.new("Folder")
		cmdFolder.Name = "BeeSwormCommands"
		cmdFolder.Parent = TextChatService
	end
	local aliases = {
		"honey", "addhoney", "removehoney", "pollen",
		"egg", "removeegg", "clearitems",
		"gear", "removegear",
		"bees", "givebee", "removebee", "clearbees",
		"speed", "reset", "cmds",
	}
	for _, name in ipairs(aliases) do
		local c = cmdFolder:FindFirstChild("Cmd_" .. name)
		if not c then
			c = Instance.new("TextChatCommand")
			c.Name = "Cmd_" .. name
			c.PrimaryAlias = "/" .. name
			c.Enabled = true
			c.Parent = cmdFolder
		end
		c.Triggered:Connect(function(textSource, unfilteredText)
			local plr = textSource and Players:GetPlayerByUserId(textSource.UserId)
			if plr then
				handleChatCommand(plr, unfilteredText, false)
			end
		end)
	end
end
pcall(registerTextChatCommands)

ActionRemote.OnServerEvent:Connect(function(player, action, a1, a2)
	if action == "Swing" then
		handleSwing(player)
		BSSBridge.onSwing(player)
	elseif action == "ClaimHive" then
		handleClaimHive(player, a1)
	elseif action == "ToggleMakeHoney" then
		handleToggleMakeHoney(player)
	elseif action == "UseItemOnCell" then
		handleUseItemOnCell(player, a1, a2)
	elseif action == "BuyItem" then
		handleBuyItem(player, a1, a2)
	elseif action == "EquipGear" then
		handleBuyItem(player, a1, a2)
	elseif action == "UnequipGear" then
		handleUnequipGear(player, a1)
	elseif action == "SetParachute" then
		setParachuteVisual(player, a1 == true)
	elseif action == "TeleportToHive" then
		handleTeleportToHive(player)
	elseif action == "RunCommand" then
		handleChatCommand(player, tostring(a1 or ""), a2 == true)
	end
end)

GetStateRemote.OnServerInvoke = function(player)
	return buildClientPayload(player)
end

-- ==================== LEGACY EVENTS COMPATIBILITY ====================
local legacyEvents = ReplicatedStorage:FindFirstChild("Shared")
	and ReplicatedStorage.Shared:FindFirstChild("Network")
	and ReplicatedStorage.Shared.Network:FindFirstChild("Events")

if legacyEvents then
	for _, child in ipairs(legacyEvents:GetChildren()) do
		if child:IsA("RemoteFunction") then
			pcall(function()
				child.OnServerInvoke = function(player)
					local prof = profiles[player]
					if child.Name == "RetrievePlayerStats" or child.Name == "RetrievePlayerStatsSummary" then
						return {
							Totals = { Honey = getCoreStat(player, "Honey") },
							EquippedBackpack = prof and prof.EquippedBackpack or "Pouch",
							EquippedCollector = prof and prof.EquippedCollector or "Scooper",
							Backpacks = { "Pouch" },
							Collectors = { "Scooper" },
							Bees = {},
							Eggs = prof and prof.Inventory or {},
							DiscoveredBees = {},
							Settings = {},
							Stickers = {},
							Beequips = {},
							Honeycomb = {},
							BeeAuras = {},
							Quests = {},
							Badges = {},
							RoboChallenges = {},
							ExactNumbers = {},
							ActivatedPromoCodes = {},
							SystemTimes = {},
							Tools = {},
							Items = {},
						}
					elseif child.Name == "RetrievePlayerStat" or child.Name == "RetrieveCachedPlayerStat" then
						return 0
					end
					return {}
				end
			end)
		end
	end
end

-- ==================== PLAYER LIFECYCLE ====================
do
	local okExt, extErr = pcall(function()
		local Ext = require(game:GetService("ServerScriptService"):WaitForChild("BeeSwormExt", 20))
		Ext.init({
			profiles = profiles,
			activeTokens = activeTokens,
			COLLECTORS = COLLECTORS,
			GearCategories = GEAR_CATEGORY_META, Items = ITEMS_META,
			BOOTS = BOOTS,
			BACKPACKS = BACKPACKS,
			PARACHUTES = PARACHUTES,
			ABILITY_DEFS = ABILITY_DEFS,
			RemotesFolder = RemotesFolder,
			StateRemote = StateRemote,
			flowerBuckets = flowerBuckets,
			flowersByField = flowersByField,
			flowerZonesList = flowerZonesList,
			BUCKET_SIZE = BUCKET_SIZE,
			regrowingFlowers = regrowingFlowers,
			harvestFlower = harvestFlower,
			getFieldAtPosition = getFieldAtPosition,
			getCoreStat = getCoreStat,
			setCoreStat = setCoreStat,
			notifyPlayer = notifyPlayer,
			syncPlayerState = syncPlayerState,
			refreshPlayerMovementAndStats = refreshPlayerMovementAndStats,
			equipGearOnCharacter = equipGearOnCharacter,
			computePlayerPollenMults = computePlayerPollenMults,
			spawnAbilityToken = spawnAbilityToken,
			CollectiblesFolder = CollectiblesFolder,
		}, Hooks)
	end)
	if not okExt then
		warn("[BeeSworm] Ext init failed:", extErr)
	end
end

-- ==================== BSS FIX LAYER ====================
BSSBridge.set({
	profiles = profiles, hiveOwners = hiveOwners, RemotesFolder = RemotesFolder,
	notifyPlayer = notifyPlayer, syncPlayerState = syncPlayerState,
	setCoreStat = setCoreStat, getCoreStat = getCoreStat, countBees = countBees,
	destroyPlayerBees = destroyPlayerBees, spawnSingleBee = spawnSingleBee,
	styleHiveCellVisual = styleHiveCellVisual, equipGearOnCharacter = equipGearOnCharacter,
	refreshPlayerMovementAndStats = refreshPlayerMovementAndStats,
})

local function onPlayerAdded(player)
	setupCoreStats(player)
	profiles[player] = {
		EquippedBackpack = "Pouch",
		EquippedCollector = "Scooper",
		EquippedMask = nil,
		EquippedBoots = nil,
		EquippedLeftGuard = nil,
		EquippedRightGuard = nil,
		EquippedBelt = nil,
		EquippedParachute = nil,
		OwnedBackpacks = { Pouch = true },
		OwnedCollectors = { Scooper = true },
		OwnedMasks = {},
		OwnedBoots = {},
		OwnedLeftGuards = {},
		OwnedRightGuards = {},
		OwnedBelts = {},
		OwnedParachutes = {},
		Inventory = { BasicEgg = 1, RoyalJelly = 2, Treat = 10 },
		HiveName = nil,
		HiveCells = {},
		BasicEggsBought = 0,
		IsConverting = false,
		LastSwing = 0,
		LastFullWarn = 0,
		Buffs = {},
		AdminSpeedOverride = nil,
	}

	if Hooks.onProfile then
		local okP, errP = pcall(Hooks.onProfile, player, profiles[player])
		if not okP then warn("[BeeSworm] onProfile:", errP) end
	end
	BSSBridge.onProfile(player, profiles[player])

	player.CharacterAdded:Connect(function(char)
		equipGearOnCharacter(player, char, true)
	end)
	if player.Character then
		task.spawn(equipGearOnCharacter, player, player.Character, true)
	end

	player.Chatted:Connect(function(msg)
		handleChatCommand(player, msg)
	end)
end

local function onPlayerRemoving(player)
	local prof = profiles[player]
	if Hooks.onLeave and prof then
		local okL, errL = pcall(Hooks.onLeave, player, prof)
		if not okL then warn("[BeeSworm] onLeave:", errL) end
	end
	if prof then BSSBridge.onLeave(player, prof) end
	destroyPlayerBees(player)
	if prof and prof.HiveName then
		resetHiveToUnclaimed(prof.HiveName)
	end
	profiles[player] = nil
end

-- Reset all 6 hives cleanly on server start
for i = 1, 6 do
	resetHiveToUnclaimed("Hive" .. i)
end

indexFlowers()

local function ensurePlayerJoined(p)
	if not profiles[p] then
		onPlayerAdded(p)
	end
end

GetStateRemote.OnServerInvoke = function(player)
	ensurePlayerJoined(player)
	return buildClientPayload(player)
end

Players.PlayerAdded:Connect(ensurePlayerJoined)
Players.PlayerRemoving:Connect(onPlayerRemoving)
for _, p in ipairs(Players:GetPlayers()) do
	ensurePlayerJoined(p)
end

RunService.Heartbeat:Connect(updateAllBeesAndTokens)
print("[BeeSwormServer] Ready! All 6 hives unclaimed, flowers indexed, gameplay active.")
