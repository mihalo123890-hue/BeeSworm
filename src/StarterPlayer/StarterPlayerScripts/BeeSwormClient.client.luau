-- BeeSworm Fixed Client Controller
-- Clean, zero-error client for:
--   * Collector swinging (mouse hold / mobile button) with smooth R6 & R15 arm animation
--   * Native [E] ActivateButton for Claiming Hives, Making Honey, and Opening Shops
--   * Interactive 3D Hive Cell highlighting & clicking to hatch Eggs / use Royal Jelly / feed Treats
--   * Collapsible BSS-style Menu (Eggs/Items, Hive & Bees, Gear, Help/Commands)
--   * Clean Shop Modal (Basic Shop, Pro Shop, Mountain Top Shop, Egg Dispenser, Treat Shop, Jelly Dispenser)
--   * Floating +Pollen / +Honey 3D popups & rarity Toast notifications
--   * Per-player Bee Gate collision & color gating (5..35 Bee Gates)

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local TextChatService = game:GetService("TextChatService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local Camera = Workspace.CurrentCamera

-- ==================== SANITIZE LEGACY GUI & CAMERA ====================
local function sanitizeLegacyUI()
	pcall(function()
		StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, true)
		StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, true)
		StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false)
	end)

	-- Ensure loading screen is never stuck
	local lsg = PlayerGui:FindFirstChild("LoadingScreenGui")
	if lsg and lsg:IsA("ScreenGui") then
		lsg.Enabled = false
	end
	local rfLsg = game:GetService("ReplicatedFirst"):FindFirstChild("LoadingScreenGui")
	if rfLsg and rfLsg:IsA("ScreenGui") then
		rfLsg.Enabled = false
	end

	-- Clean up leftover visible overlays in ScreenGui from the live server dump
	local sg = PlayerGui:FindFirstChild("ScreenGui")
	if sg then
		local hideList = {
			"ChallengeInfo", "Shop", "NPC", "BeePopUp", "MessageBox", "QuestionBox",
			"ErrorMessage", "ServerMessage", "RewardsPopUp", "BlurShade", "WindShrineGui",
			"BackpackGui", "MinigameLayer", "BeeStats", "BeeStatsOld", "XmasTree",
			"BoostMarket", "QuantityBox", "Blender", "MessagePromptBox", "RoboPartyInfo",
			"RoboBearPrompt", "DebugView", "Tutorial", "TutorialButton",
		}
		for _, name in ipairs(hideList) do
			local f = sg:FindFirstChild(name)
			if f and f:IsA("GuiObject") then
				f.Visible = false
			end
		end
	end

	-- Ensure camera and movement are free
	if Camera then
		Camera.CameraType = Enum.CameraType.Custom
	end
end

sanitizeLegacyUI()
task.delay(1.5, sanitizeLegacyUI)

-- ==================== REMOTES & STATE ====================
local RemotesFolder = ReplicatedStorage:WaitForChild("BeeSwormRemotes", 30)
local ActionRemote = RemotesFolder:WaitForChild("ActionRemote", 30)
local StateRemote = RemotesFolder:WaitForChild("StateRemote", 30)
local GetStateRemote = RemotesFolder:WaitForChild("GetState", 30)

local CoreStats = LocalPlayer:WaitForChild("CoreStats", 30)
local HoneyStat = CoreStats:WaitForChild("Honey", 30)
local PollenStat = CoreStats:WaitForChild("Pollen", 30)
local CapacityStat = CoreStats:WaitForChild("Capacity", 30)
local BeeCountStat = CoreStats:WaitForChild("BeeCount", 30)

local playerState = nil
local selectedItem = nil -- e.g. "BasicEgg", "RoyalJelly", "Treat"
local openShopId = nil
local activeTab = nil -- nil | "Eggs" | "Bees" | "Gear" | "Help"

local function fmtNum(n)
	n = math.floor(tonumber(n) or 0)
	local s = tostring(math.abs(n))
	local out = s:reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
	return (n < 0 and "-" or "") .. out
end

local RARITY_COLORS = {
	Common = Color3.fromRGB(165, 108, 56),
	Rare = Color3.fromRGB(190, 196, 208),
	Epic = Color3.fromRGB(245, 205, 50),
	Legendary = Color3.fromRGB(40, 235, 195),
	Mythic = Color3.fromRGB(220, 105, 255),
	Event = Color3.fromRGB(115, 240, 95),
}

local adminGearCat = "Collector"

local SHOPS = {
	{ Id = "EggDispenser", Title = "Раздатчик яиц", Pos = Vector3.new(-145.9, 10.5, 230.8), Radius = 20 },
	{ Id = "BasicShop", Title = "Начальный магазин (Noob Shop)", Pos = Vector3.new(124.0, 10.5, 286.0), Radius = 28 },
	{ Id = "ProShop", Title = "Про-магазин (Pro Shop)", Pos = Vector3.new(134.9, 77.3, -179.3), Radius = 26 },
	{ Id = "Mountaintop", Title = "Магазин на вершине горы", Pos = Vector3.new(-45.7, 191.2, -122.8), Radius = 28 },
	{ Id = "RedHQ", Title = "Красный штаб (Red HQ)", Pos = Vector3.new(-310.0, 26.5, 180.3), Radius = 28 },
	{ Id = "BlueHQ", Title = "Синий штаб (Blue HQ)", Pos = Vector3.new(310.8, 8.7, 66.6), Radius = 28 },
	{ Id = "MasterRoomShop", Title = "Магазин Аса / Мастеров", Pos = Vector3.new(-515.9, 89.9, 2.0), Radius = 28 },
	{ Id = "BadgeBearersGuild", Title = "Гильдия значков (Эндгейм)", Pos = Vector3.new(-372.0, 76.9, -31.1), Radius = 24, AliasShop = "MasterRoomShop" },
	{ Id = "CoconutShop", Title = "Кокосовый магазин", Pos = Vector3.new(-113.4, 82.2, 481.5), Radius = 26 },
	{ Id = "Petal Shop", Title = "Лепестковый магазин (Petal Shop)", Pos = Vector3.new(-513.3, 57.9, 511.0), Radius = 26 },
	{ Id = "DiamondMaskShop", Title = "Магазин Алмазной маски", Pos = Vector3.new(-336.6, 141.5, -403.8), Radius = 24 },
	{ Id = "LavaShop", Title = "Огненный магазин (Demon Mask)", Pos = Vector3.new(309.4, 39.1, 273.4), Radius = 24 },
	{ Id = "GummyBearShop", Title = "Логово Гамми Медведя", Pos = Vector3.new(272.0, 25308.5, -797.4), Radius = 28, AliasShop = "MasterRoomShop" },
	{ Id = "TreatShop", Title = "Магазин лакомств", Pos = Vector3.new(-230.5, 12.6, 76.8), Radius = 20 },
	{ Id = "JellyDispenser", Title = "Раздатчик королевского желе", Pos = Vector3.new(-282.6, 60.2, 67.2), Radius = 20 },
}

-- ==================== SOUND HELPERS ====================
local soundFolder = Instance.new("Folder")
soundFolder.Name = "BeeSwormClientSounds"
soundFolder.Parent = PlayerGui

local function playSfx(soundId, volume, pitch)
	local s = Instance.new("Sound")
	s.SoundId = soundId
	s.Volume = volume or 0.35
	s.PlaybackSpeed = pitch or 1
	s.Parent = soundFolder
	s:Play()
	s.Ended:Connect(function()
		s:Destroy()
	end)
	task.delay(3, function()
		if s.Parent then s:Destroy() end
	end)
end

-- ==================== BUILD CLEAN BSS-STYLE CLIENT GUI ====================
local uiGui = Instance.new("ScreenGui")
uiGui.Name = "BeeSwormUI"
uiGui.ResetOnSpawn = false
uiGui.IgnoreGuiInset = false
uiGui.DisplayOrder = 10
uiGui.Parent = PlayerGui

local function addCorner(inst, radius)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, radius or 8)
	c.Parent = inst
	return c
end

local function addStroke(inst, color, thickness)
	local s = Instance.new("UIStroke")
	s.Color = color or Color3.fromRGB(245, 195, 55)
	s.Thickness = thickness or 2
	s.Parent = inst
	return s
end

-- 1. [E] Activate Prompt Button (top-center below MeterHUD)
local activateBtn = Instance.new("TextButton")
activateBtn.Name = "ActivatePrompt"
activateBtn.AnchorPoint = Vector2.new(0.5, 0)
activateBtn.Position = UDim2.new(0.5, 0, 0, 74)
activateBtn.Size = UDim2.new(0, 290, 0, 44)
activateBtn.BackgroundColor3 = Color3.fromRGB(42, 168, 88)
activateBtn.AutoButtonColor = true
activateBtn.Text = ""
activateBtn.Visible = false
activateBtn.Parent = uiGui
addCorner(activateBtn, 10)
local activateStroke = addStroke(activateBtn, Color3.fromRGB(20, 75, 40), 2.5)

local keyBadge = Instance.new("TextLabel")
keyBadge.Size = UDim2.new(0, 34, 0, 30)
keyBadge.Position = UDim2.new(0, 8, 0.5, -15)
keyBadge.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
keyBadge.TextColor3 = Color3.new(1, 1, 1)
keyBadge.Font = Enum.Font.FredokaOne
keyBadge.TextSize = 20
keyBadge.Text = UserInputService.TouchEnabled and "Tap" or "E"
keyBadge.Parent = activateBtn
addCorner(keyBadge, 6)

local activateText = Instance.new("TextLabel")
activateText.Size = UDim2.new(1, -52, 1, 0)
activateText.Position = UDim2.new(0, 48, 0, 0)
activateText.BackgroundTransparency = 1
activateText.TextColor3 = Color3.new(1, 1, 1)
activateText.Font = Enum.Font.FredokaOne
activateText.TextSize = 20
activateText.TextXAlignment = Enum.TextXAlignment.Left
activateText.TextStrokeTransparency = 0.35
activateText.Text = "Занять улей"
activateText.Parent = activateBtn

-- 2. Left Tab Strip (BSS Menu Buttons)
local tabBar = Instance.new("Frame")
tabBar.Name = "TabBar"
tabBar.Position = UDim2.new(0, 10, 0, 90)
tabBar.Size = UDim2.new(0, 128, 0, 250)
tabBar.BackgroundTransparency = 1
tabBar.Parent = uiGui

local tabLayout = Instance.new("UIListLayout")
tabLayout.Padding = UDim.new(0, 6)
tabLayout.Parent = tabBar

local tabButtons = {}
local tabDefs = {
	{ Id = "Eggs", Label = "Яйца / Вещи", Color = Color3.fromRGB(235, 175, 40) },
	{ Id = "Bees", Label = "Мой улей", Color = Color3.fromRGB(245, 145, 45) },
	{ Id = "Gear", Label = "Снаряжение", Color = Color3.fromRGB(70, 165, 235) },
	{ Id = "Help", Label = "Помощь", Color = Color3.fromRGB(115, 195, 95) },
	{ Id = "Admin", Label = "Тест / Админ", Color = Color3.fromRGB(235, 85, 155), AdminOnly = true },
}

-- Collapsible Left Content Panel
local menuPanel = Instance.new("Frame")
menuPanel.Name = "MenuPanel"
menuPanel.Position = UDim2.new(0, 146, 0, 90)
menuPanel.Size = UDim2.new(0, 320, 0, 390)
menuPanel.BackgroundColor3 = Color3.fromRGB(36, 28, 20)
menuPanel.BackgroundTransparency = 0.06
menuPanel.Visible = false
menuPanel.Parent = uiGui
addCorner(menuPanel, 12)
addStroke(menuPanel, Color3.fromRGB(235, 180, 48), 2.5)

local menuHeader = Instance.new("Frame")
menuHeader.Size = UDim2.new(1, 0, 0, 40)
menuHeader.BackgroundColor3 = Color3.fromRGB(54, 40, 26)
menuHeader.Parent = menuPanel
addCorner(menuHeader, 12)

local menuTitle = Instance.new("TextLabel")
menuTitle.Size = UDim2.new(1, -46, 1, 0)
menuTitle.Position = UDim2.new(0, 12, 0, 0)
menuTitle.BackgroundTransparency = 1
menuTitle.Font = Enum.Font.FredokaOne
menuTitle.TextSize = 20
menuTitle.TextXAlignment = Enum.TextXAlignment.Left
menuTitle.TextColor3 = Color3.fromRGB(255, 224, 110)
menuTitle.Text = "Меню"
menuTitle.Parent = menuHeader

local menuCloseBtn = Instance.new("TextButton")
menuCloseBtn.Size = UDim2.new(0, 30, 0, 30)
menuCloseBtn.Position = UDim2.new(1, -36, 0, 5)
menuCloseBtn.BackgroundColor3 = Color3.fromRGB(190, 60, 55)
menuCloseBtn.Font = Enum.Font.FredokaOne
menuCloseBtn.TextSize = 18
menuCloseBtn.TextColor3 = Color3.new(1, 1, 1)
menuCloseBtn.Text = "X"
menuCloseBtn.Parent = menuHeader
addCorner(menuCloseBtn, 7)

local menuScroll = Instance.new("ScrollingFrame")
menuScroll.Position = UDim2.new(0, 8, 0, 46)
menuScroll.Size = UDim2.new(1, -16, 1, -54)
menuScroll.BackgroundTransparency = 1
menuScroll.BorderSizePixel = 0
menuScroll.ScrollBarThickness = 6
menuScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
menuScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
menuScroll.Parent = menuPanel

local menuList = Instance.new("UIListLayout")
menuList.Padding = UDim.new(0, 8)
menuList.Parent = menuScroll

-- 3. Selected Item Placement Banner (bottom center)
local placeBanner = Instance.new("Frame")
placeBanner.Name = "PlaceBanner"
placeBanner.AnchorPoint = Vector2.new(0.5, 1)
placeBanner.Position = UDim2.new(0.5, 0, 1, -18)
placeBanner.Size = UDim2.new(0, 460, 0, 58)
placeBanner.BackgroundColor3 = Color3.fromRGB(40, 32, 22)
placeBanner.Visible = false
placeBanner.Parent = uiGui
addCorner(placeBanner, 12)
addStroke(placeBanner, Color3.fromRGB(95, 240, 130), 2.5)

local placeLabel = Instance.new("TextLabel")
placeLabel.Position = UDim2.new(0, 12, 0, 4)
placeLabel.Size = UDim2.new(1, -210, 1, -8)
placeLabel.BackgroundTransparency = 1
placeLabel.Font = Enum.Font.GothamBold
placeLabel.TextSize = 14
placeLabel.TextWrapped = true
placeLabel.TextXAlignment = Enum.TextXAlignment.Left
placeLabel.TextColor3 = Color3.fromRGB(255, 244, 210)
placeLabel.Text = ""
placeLabel.Parent = placeBanner

local quickAutoBtn = Instance.new("TextButton")
quickAutoBtn.Position = UDim2.new(1, -194, 0.5, -18)
quickAutoBtn.Size = UDim2.new(0, 124, 0, 36)
quickAutoBtn.BackgroundColor3 = Color3.fromRGB(52, 185, 92)
quickAutoBtn.Font = Enum.Font.FredokaOne
quickAutoBtn.TextSize = 14
quickAutoBtn.TextColor3 = Color3.new(1, 1, 1)
quickAutoBtn.Text = "Авто-сота"
quickAutoBtn.Parent = placeBanner
addCorner(quickAutoBtn, 8)

local cancelSelectBtn = Instance.new("TextButton")
cancelSelectBtn.Position = UDim2.new(1, -64, 0.5, -18)
cancelSelectBtn.Size = UDim2.new(0, 56, 0, 36)
cancelSelectBtn.BackgroundColor3 = Color3.fromRGB(185, 62, 55)
cancelSelectBtn.Font = Enum.Font.FredokaOne
cancelSelectBtn.TextSize = 14
cancelSelectBtn.TextColor3 = Color3.new(1, 1, 1)
cancelSelectBtn.Text = "Отм."
cancelSelectBtn.Parent = placeBanner
addCorner(cancelSelectBtn, 8)

-- 4. Shop Modal UI (center screen)
local shopFrame = Instance.new("Frame")
shopFrame.Name = "ShopModal"
shopFrame.AnchorPoint = Vector2.new(0.5, 0.5)
shopFrame.Position = UDim2.new(0.5, 0, 0.52, 0)
shopFrame.Size = UDim2.new(0, 460, 0, 410)
shopFrame.BackgroundColor3 = Color3.fromRGB(34, 28, 22)
shopFrame.Visible = false
shopFrame.Parent = uiGui
addCorner(shopFrame, 14)
addStroke(shopFrame, Color3.fromRGB(245, 195, 55), 3)

local shopHeader = Instance.new("Frame")
shopHeader.Size = UDim2.new(1, 0, 0, 46)
shopHeader.BackgroundColor3 = Color3.fromRGB(58, 44, 28)
shopHeader.Parent = shopFrame
addCorner(shopHeader, 14)

local shopTitleLbl = Instance.new("TextLabel")
shopTitleLbl.Position = UDim2.new(0, 14, 0, 0)
shopTitleLbl.Size = UDim2.new(1, -56, 1, 0)
shopTitleLbl.BackgroundTransparency = 1
shopTitleLbl.Font = Enum.Font.FredokaOne
shopTitleLbl.TextSize = 21
shopTitleLbl.TextXAlignment = Enum.TextXAlignment.Left
shopTitleLbl.TextColor3 = Color3.fromRGB(255, 224, 95)
shopTitleLbl.Text = "Магазин"
shopTitleLbl.Parent = shopHeader

local shopCloseBtn = Instance.new("TextButton")
shopCloseBtn.Position = UDim2.new(1, -40, 0, 7)
shopCloseBtn.Size = UDim2.new(0, 32, 0, 32)
shopCloseBtn.BackgroundColor3 = Color3.fromRGB(195, 62, 56)
shopCloseBtn.Font = Enum.Font.FredokaOne
shopCloseBtn.TextSize = 18
shopCloseBtn.TextColor3 = Color3.new(1, 1, 1)
shopCloseBtn.Text = "X"
shopCloseBtn.Parent = shopHeader
addCorner(shopCloseBtn, 8)

local shopScroll = Instance.new("ScrollingFrame")
shopScroll.Position = UDim2.new(0, 10, 0, 54)
shopScroll.Size = UDim2.new(1, -20, 1, -64)
shopScroll.BackgroundTransparency = 1
shopScroll.BorderSizePixel = 0
shopScroll.ScrollBarThickness = 6
shopScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
shopScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
shopScroll.Parent = shopFrame

local shopList = Instance.new("UIListLayout")
shopList.Padding = UDim.new(0, 8)
shopList.Parent = shopScroll

-- 5. Toast Stack (bottom right)
local toastHolder = Instance.new("Frame")
toastHolder.AnchorPoint = Vector2.new(1, 1)
toastHolder.Position = UDim2.new(1, -14, 1, -14)
toastHolder.Size = UDim2.new(0, 340, 0, 220)
toastHolder.BackgroundTransparency = 1
toastHolder.Parent = uiGui

local toastLayout = Instance.new("UIListLayout")
toastLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
toastLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
toastLayout.Padding = UDim.new(0, 6)
toastLayout.Parent = toastHolder

local function showToast(text, accentColor)
	local box = Instance.new("Frame")
	box.Size = UDim2.new(1, 0, 0, 42)
	box.BackgroundColor3 = Color3.fromRGB(30, 24, 18)
	box.BackgroundTransparency = 0.1
	box.Parent = toastHolder
	addCorner(box, 9)
	addStroke(box, accentColor or Color3.fromRGB(245, 200, 60), 2)

	local lbl = Instance.new("TextLabel")
	lbl.Position = UDim2.new(0, 10, 0, 2)
	lbl.Size = UDim2.new(1, -20, 1, -4)
	lbl.BackgroundTransparency = 1
	lbl.Font = Enum.Font.GothamBold
	lbl.TextSize = 13
	lbl.TextWrapped = true
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.TextColor3 = Color3.fromRGB(255, 248, 225)
	lbl.Text = text
	lbl.Parent = box

	task.delay(4.2, function()
		if box.Parent then
			TweenService:Create(box, TweenInfo.new(0.35), { BackgroundTransparency = 1 }):Play()
			TweenService:Create(lbl, TweenInfo.new(0.35), { TextTransparency = 1 }):Play()
			task.wait(0.38)
			if box.Parent then box:Destroy() end
		end
	end)
end

-- 6. 3D Floating Pollen / Honey Popups
local POPUP_COLORS = {
	White = Color3.fromRGB(255, 255, 255),
	Red = Color3.fromRGB(255, 95, 85),
	Blue = Color3.fromRGB(95, 185, 255),
	Honey = Color3.fromRGB(255, 215, 50),
}

local function spawnFloatingPopup(pos, text, colorKey)
	if typeof(pos) ~= "Vector3" then return end
	local anchor = Instance.new("Part")
	anchor.Name = "PollenPopupAnchor"
	anchor.Anchored = true
	anchor.CanCollide = false
	anchor.CanQuery = false
	anchor.CanTouch = false
	anchor.Transparency = 1
	anchor.Size = Vector3.new(0.2, 0.2, 0.2)
	anchor.CFrame = CFrame.new(pos + Vector3.new((math.random() - 0.5) * 1.4, 0.4, (math.random() - 0.5) * 1.4))
	anchor.Parent = Workspace

	local bb = Instance.new("BillboardGui")
	bb.Size = UDim2.fromOffset(96, 30)
	bb.AlwaysOnTop = true
	bb.MaxDistance = 90
	bb.Parent = anchor

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.fromScale(1, 1)
	lbl.BackgroundTransparency = 1
	lbl.Font = Enum.Font.FredokaOne
	lbl.TextScaled = true
	lbl.TextColor3 = POPUP_COLORS[colorKey] or Color3.new(1, 1, 1)
	lbl.TextStrokeTransparency = 0.2
	lbl.TextStrokeColor3 = Color3.fromRGB(20, 15, 10)
	lbl.Text = text
	lbl.Parent = bb

	TweenService:Create(anchor, TweenInfo.new(0.85, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		CFrame = anchor.CFrame + Vector3.new(0, 3.2, 0),
	}):Play()
	task.delay(0.45, function()
		if lbl.Parent then
			TweenService:Create(lbl, TweenInfo.new(0.4), { TextTransparency = 1, TextStrokeTransparency = 1 }):Play()
		end
	end)
	task.delay(0.9, function()
		if anchor.Parent then anchor:Destroy() end
	end)
end

-- ==================== UI RENDERERS ====================
local function clearScroll(scroll)
	for _, c in ipairs(scroll:GetChildren()) do
		if not c:IsA("UIListLayout") and not c:IsA("UIPadding") then
			c:Destroy()
		end
	end
end

local function setSelectedItem(itemName)
	selectedItem = itemName
	if not selectedItem or not playerState then
		placeBanner.Visible = false
		return
	end
	local meta = playerState.Catalogs.Items[selectedItem]
	local qty = (playerState.Inventory and playerState.Inventory[selectedItem]) or 0
	if qty <= 0 then
		selectedItem = nil
		placeBanner.Visible = false
		return
	end
	local hint = (meta and meta.Kind == "Egg") and "кликни по ПУСТОЙ соте своего улья"
		or "кликни по ЗАНЯТОЙ соте с пчелой"
	placeLabel.Text = string.format("Выбрано: %s (x%d) — %s", meta and meta.Display or selectedItem, qty, hint)
	placeBanner.Visible = true
end

local function renderMenu()
	if not activeTab or not playerState then
		menuPanel.Visible = false
		return
	end
	menuPanel.Visible = true
	clearScroll(menuScroll)

	if activeTab == "Eggs" then
		menuTitle.Text = "Яйца и Предметы"
		local order = { "BasicEgg", "SilverEgg", "GoldEgg", "DiamondEgg", "MythicEgg", "RoyalJelly", "Treat" }
		local anyShown = false
		for _, key in ipairs(order) do
			local qty = (playerState.Inventory and playerState.Inventory[key]) or 0
			local meta = playerState.Catalogs.Items[key]
			if meta and qty > 0 then
				anyShown = true
				local card = Instance.new("Frame")
				card.Size = UDim2.new(1, -6, 0, 88)
				card.BackgroundColor3 = Color3.fromRGB(52, 42, 30)
				card.Parent = menuScroll
				addCorner(card, 9)
				addStroke(card, selectedItem == key and Color3.fromRGB(90, 245, 130) or Color3.fromRGB(130, 100, 55), 2)

				local title = Instance.new("TextLabel")
				title.Position = UDim2.new(0, 10, 0, 6)
				title.Size = UDim2.new(1, -20, 0, 22)
				title.BackgroundTransparency = 1
				title.Font = Enum.Font.FredokaOne
				title.TextSize = 16
				title.TextXAlignment = Enum.TextXAlignment.Left
				title.TextColor3 = Color3.fromRGB(255, 232, 135)
				title.Text = string.format("%s   [x%d]", meta.Display, qty)
				title.Parent = card

				local desc = Instance.new("TextLabel")
				desc.Position = UDim2.new(0, 10, 0, 27)
				desc.Size = UDim2.new(1, -20, 0, 28)
				desc.BackgroundTransparency = 1
				desc.Font = Enum.Font.Gotham
				desc.TextSize = 11
				desc.TextWrapped = true
				desc.TextXAlignment = Enum.TextXAlignment.Left
				desc.TextColor3 = Color3.fromRGB(220, 210, 190)
				desc.Text = meta.Desc
				desc.Parent = card

				local pickBtn = Instance.new("TextButton")
				pickBtn.Position = UDim2.new(0, 10, 1, -30)
				pickBtn.Size = UDim2.new(0.47, -6, 0, 24)
				pickBtn.BackgroundColor3 = (selectedItem == key) and Color3.fromRGB(52, 185, 92) or Color3.fromRGB(70, 145, 225)
				pickBtn.Font = Enum.Font.FredokaOne
				pickBtn.TextSize = 13
				pickBtn.TextColor3 = Color3.new(1, 1, 1)
				pickBtn.Text = (selectedItem == key) and "Выбрано" or "Выбрать соту"
				pickBtn.Parent = card
				addCorner(pickBtn, 6)
				pickBtn.MouseButton1Click:Connect(function()
					setSelectedItem(key)
					renderMenu()
				end)

				local autoBtn = Instance.new("TextButton")
				autoBtn.Position = UDim2.new(0.52, 0, 1, -30)
				autoBtn.Size = UDim2.new(0.45, 0, 0, 24)
				autoBtn.BackgroundColor3 = Color3.fromRGB(225, 160, 35)
				autoBtn.Font = Enum.Font.FredokaOne
				autoBtn.TextSize = 13
				autoBtn.TextColor3 = Color3.fromRGB(30, 20, 10)
				autoBtn.Text = (meta.Kind == "Egg") and "Вылупить сразу" or "Применить"
				autoBtn.Parent = card
				addCorner(autoBtn, 6)
				autoBtn.MouseButton1Click:Connect(function()
					ActionRemote:FireServer("UseItemOnCell", key, "AUTO")
				end)
			end
		end
		if not anyShown then
			local emptyLbl = Instance.new("TextLabel")
			emptyLbl.Size = UDim2.new(1, -12, 0, 70)
			emptyLbl.BackgroundTransparency = 1
			emptyLbl.Font = Enum.Font.Gotham
			emptyLbl.TextSize = 14
			emptyLbl.TextWrapped = true
			emptyLbl.TextColor3 = Color3.fromRGB(215, 205, 185)
			emptyLbl.Text = "Предметов пока нет. Купи Basic Egg в раздатчике яиц рядом с ульями!"
			emptyLbl.Parent = menuScroll
		end

	elseif activeTab == "Bees" then
		menuTitle.Text = string.format("Улей (%d / 25 пчёл)", playerState.BeeCount or 0)

		local headerBox = Instance.new("Frame")
		headerBox.Size = UDim2.new(1, -6, 0, 44)
		headerBox.BackgroundColor3 = Color3.fromRGB(52, 42, 30)
		headerBox.Parent = menuScroll
		addCorner(headerBox, 9)

		local hiveLbl = Instance.new("TextLabel")
		hiveLbl.Position = UDim2.new(0, 10, 0, 0)
		hiveLbl.Size = UDim2.new(0.55, 0, 1, 0)
		hiveLbl.BackgroundTransparency = 1
		hiveLbl.Font = Enum.Font.FredokaOne
		hiveLbl.TextSize = 15
		hiveLbl.TextXAlignment = Enum.TextXAlignment.Left
		hiveLbl.TextColor3 = Color3.fromRGB(255, 230, 120)
		hiveLbl.Text = playerState.HiveName and ("Улей: " .. playerState.HiveName) or "Улей не занят"
		hiveLbl.Parent = headerBox

		local tpBtn = Instance.new("TextButton")
		tpBtn.Position = UDim2.new(0.56, 0, 0.5, -14)
		tpBtn.Size = UDim2.new(0.41, 0, 0, 28)
		tpBtn.BackgroundColor3 = Color3.fromRGB(65, 165, 95)
		tpBtn.Font = Enum.Font.FredokaOne
		tpBtn.TextSize = 13
		tpBtn.TextColor3 = Color3.new(1, 1, 1)
		tpBtn.Text = "К улью"
		tpBtn.Parent = headerBox
		addCorner(tpBtn, 7)
		tpBtn.MouseButton1Click:Connect(function()
			ActionRemote:FireServer("TeleportToHive")
		end)

		local cells = playerState.HiveCells or {}
		local keys = {}
		for k in pairs(cells) do table.insert(keys, k) end
		table.sort(keys)
		if #keys == 0 then
			local info = Instance.new("TextLabel")
			info.Size = UDim2.new(1, -12, 0, 80)
			info.BackgroundTransparency = 1
			info.Font = Enum.Font.Gotham
			info.TextSize = 13
			info.TextWrapped = true
			info.TextColor3 = Color3.fromRGB(220, 210, 190)
			info.Text = "Пока нет пчёл.\n1. Подойди к свободному улью и нажми [E].\n2. Открой 'Яйца / Вещи' и вылупи Basic Egg!"
			info.Parent = menuScroll
		else
			for _, slotKey in ipairs(keys) do
				local b = cells[slotKey]
				local rCol = RARITY_COLORS[b.Rarity] or RARITY_COLORS.Common
				local row = Instance.new("Frame")
				row.Size = UDim2.new(1, -6, 0, 42)
				row.BackgroundColor3 = Color3.fromRGB(48, 39, 28)
				row.Parent = menuScroll
				addCorner(row, 8)
				addStroke(row, rCol, 1.8)

				local txt = Instance.new("TextLabel")
				txt.Position = UDim2.new(0, 10, 0, 0)
				txt.Size = UDim2.new(1, -20, 1, 0)
				txt.BackgroundTransparency = 1
				txt.Font = Enum.Font.FredokaOne
				txt.TextSize = 15
				txt.TextXAlignment = Enum.TextXAlignment.Left
				txt.TextColor3 = rCol
				txt.Text = string.format("[%s] %s Bee  (%s)  Ур.%d", slotKey, b.BeeType, b.Rarity or "Common", b.Level or 1)
				txt.Parent = row
			end
		end

	elseif activeTab == "Gear" then
		menuTitle.Text = "Моё снаряжение"
		local function describeGear(cat, def)
			if cat == "Backpack" then
				return "Вместимость: " .. fmtNum(def.Capacity)
			elseif cat == "Collector" then
				return string.format("Сила: %d | Цветы: %d | КД: %.2fs", def.Power, def.MaxPatches, def.Cooldown)
			elseif cat == "Boots" then
				return string.format("Скорость +%d | Прыжок +%d", def.SpeedBonus or 0, def.JumpBonus or 0)
			elseif cat == "Parachute" then
				return string.format("Парение [Пробел]: скорость %d", def.GlideSpeed or 30)
			else
				return def.Desc or ""
			end
		end

		local function addGearSection(headerText, cat, ownedMap, equippedName, catalog, canUnequip)
			local list = {}
			for name in pairs(ownedMap or {}) do
				if catalog and catalog[name] then table.insert(list, name) end
			end
			if #list == 0 then return end
			table.sort(list, function(a, b) return (catalog[a].Order or 99) < (catalog[b].Order or 99) end)

			local h = Instance.new("TextLabel")
			h.Size = UDim2.new(1, -6, 0, 24)
			h.BackgroundTransparency = 1
			h.Font = Enum.Font.FredokaOne
			h.TextSize = 14
			h.TextXAlignment = Enum.TextXAlignment.Left
			h.TextColor3 = Color3.fromRGB(255, 220, 110)
			h.Text = headerText
			h.Parent = menuScroll

			for _, name in ipairs(list) do
				local def = catalog[name]
				local isEq = (equippedName == name)
				local row = Instance.new("Frame")
				row.Size = UDim2.new(1, -6, 0, 48)
				row.BackgroundColor3 = Color3.fromRGB(50, 40, 29)
				row.Parent = menuScroll
				addCorner(row, 8)
				addStroke(row, isEq and Color3.fromRGB(95, 240, 130) or Color3.fromRGB(110, 90, 60), 1.8)

				local lbl = Instance.new("TextLabel")
				lbl.Position = UDim2.new(0, 10, 0, 4)
				lbl.Size = UDim2.new(1, -100, 0, 22)
				lbl.BackgroundTransparency = 1
				lbl.Font = Enum.Font.FredokaOne
				lbl.TextSize = 14
				lbl.TextXAlignment = Enum.TextXAlignment.Left
				lbl.TextColor3 = Color3.new(1, 1, 1)
				lbl.Text = name
				lbl.Parent = row

				local sub = Instance.new("TextLabel")
				sub.Position = UDim2.new(0, 10, 0, 24)
				sub.Size = UDim2.new(1, -100, 0, 18)
				sub.BackgroundTransparency = 1
				sub.Font = Enum.Font.Gotham
				sub.TextSize = 10
				sub.TextXAlignment = Enum.TextXAlignment.Left
				sub.TextColor3 = Color3.fromRGB(210, 200, 180)
				sub.TextTruncate = Enum.TextTruncate.AtEnd
				sub.Text = describeGear(cat, def)
				sub.Parent = row

				local btn = Instance.new("TextButton")
				btn.Position = UDim2.new(1, -86, 0.5, -14)
				btn.Size = UDim2.new(0, 78, 0, 28)
				btn.Font = Enum.Font.FredokaOne
				btn.TextSize = 12
				btn.TextColor3 = Color3.new(1, 1, 1)
				btn.Parent = row
				addCorner(btn, 7)

				if isEq and canUnequip then
					btn.BackgroundColor3 = Color3.fromRGB(185, 75, 65)
					btn.Text = "Снять"
					btn.MouseButton1Click:Connect(function()
						ActionRemote:FireServer("UnequipGear", cat)
					end)
				elseif isEq then
					btn.BackgroundColor3 = Color3.fromRGB(65, 165, 85)
					btn.Text = "Надето"
				else
					btn.BackgroundColor3 = Color3.fromRGB(70, 145, 225)
					btn.Text = "Надеть"
					btn.MouseButton1Click:Connect(function()
						ActionRemote:FireServer("EquipGear", cat, name)
					end)
				end
			end
		end

		addGearSection("Инструменты (Collectors)", "Collector", playerState.OwnedCollectors, playerState.EquippedCollector, playerState.Catalogs.Collectors, false)
		addGearSection("Рюкзаки (Backpacks)", "Backpack", playerState.OwnedBackpacks, playerState.EquippedBackpack, playerState.Catalogs.Backpacks, false)
		addGearSection("Маски и Шляпы (Masks)", "Mask", playerState.OwnedMasks, playerState.EquippedMask, playerState.Catalogs.Masks, true)
		addGearSection("Ботинки (Boots)", "Boots", playerState.OwnedBoots, playerState.EquippedBoots, playerState.Catalogs.Boots, true)
		addGearSection("Левые наплечники (Left Guards)", "LeftGuard", playerState.OwnedLeftGuards, playerState.EquippedLeftGuard, playerState.Catalogs.LeftGuards, true)
		addGearSection("Правые наплечники (Right Guards)", "RightGuard", playerState.OwnedRightGuards, playerState.EquippedRightGuard, playerState.Catalogs.RightGuards, true)
		addGearSection("Пояса (Belts)", "Belt", playerState.OwnedBelts, playerState.EquippedBelt, playerState.Catalogs.Belts, true)
		addGearSection("Парашют / Глайдер (Space в воздухе)", "Parachute", playerState.OwnedParachutes, playerState.EquippedParachute, playerState.Catalogs.Parachutes, true)

	elseif activeTab == "Help" then
		menuTitle.Text = "Управление и команды"
		local guide = Instance.new("TextLabel")
		guide.Size = UDim2.new(1, -10, 0, 420)
		guide.BackgroundTransparency = 1
		guide.Font = Enum.Font.Gotham
		guide.TextSize = 12
		guide.TextWrapped = true
		guide.TextXAlignment = Enum.TextXAlignment.Left
		guide.TextYAlignment = Enum.TextYAlignment.Top
		guide.TextColor3 = Color3.fromRGB(240, 232, 210)
		guide.Text = table.concat({
			"ОСНОВНОЕ УПРАВЛЕНИЕ:",
			"• [E] у свободного улья — занять свой улей.",
			"• Вкладка 'Яйца / Вещи' -> выбери Basic Egg -> кликни по пустой соте (или 'Вылупить сразу').",
			"• [ЛКМ] (зажми) на поле — собирать пыльцу лопаткой.",
			"• [E] у своего улья — переработать пыльцу в мёд.",
			"• [E] у магазинов — купить рюкзаки, лопатки и яйца.",
			"",
			"КОМАНДЫ В ЧАТ (работают с ; или / в Studio):",
			"• ;honey 50000  (или 1m, 0) — задать мёд",
			"• ;addhoney 10000 / ;addhoney -5000 — +/- мёд",
			"• ;pollen full / ;pollen 0 — пыльца",
			"• ;egg BasicEgg 5 / ;removeegg BasicEgg 3",
			"• ;gear Porcelain Dipper / ;removegear Porcelain Dipper",
			"• ;bees 5 / ;givebee Tabby / ;removebee C1,1 / ;clearbees",
			"• ;speed 60 — скорость бега (стандарт 16)",
			"• ;reset — полный сброс прогресса",
			"",
			"Также в Studio слева доступна кнопка 'Тест / Админ'!",
		}, "\n")
		guide.Parent = menuScroll

	elseif activeTab == "Admin" and playerState.IsAdmin then
		menuTitle.Text = "Тест / Админ-панель"

		local function runCmd(cmdStr)
			ActionRemote:FireServer("RunCommand", cmdStr, true)
		end

		local function addSectionTitle(text)
			local lbl = Instance.new("TextLabel")
			lbl.Size = UDim2.new(1, -6, 0, 22)
			lbl.BackgroundTransparency = 1
			lbl.Font = Enum.Font.FredokaOne
			lbl.TextSize = 14
			lbl.TextXAlignment = Enum.TextXAlignment.Left
			lbl.TextColor3 = Color3.fromRGB(255, 220, 105)
			lbl.Text = text
			lbl.Parent = menuScroll
		end

		local function addButtonRow(defs)
			local row = Instance.new("Frame")
			row.Size = UDim2.new(1, -6, 0, 30)
			row.BackgroundTransparency = 1
			row.Parent = menuScroll
			local layout = Instance.new("UIListLayout")
			layout.FillDirection = Enum.FillDirection.Horizontal
			layout.Padding = UDim.new(0, 5)
			layout.Parent = row
			local wScale = 1 / #defs
			for _, d in ipairs(defs) do
				local b = Instance.new("TextButton")
				b.Size = UDim2.new(wScale, -4, 1, 0)
				b.BackgroundColor3 = d.Color or Color3.fromRGB(68, 130, 215)
				b.Font = Enum.Font.FredokaOne
				b.TextSize = 12
				b.TextColor3 = Color3.new(1, 1, 1)
				b.Text = d.Label
				b.Parent = row
				addCorner(b, 6)
				b.MouseButton1Click:Connect(function()
					runCmd(d.Cmd)
				end)
			end
		end

		-- Direct Command Input Box (works even without Roblox Chat!)
		addSectionTitle("Команда (без чата):")
		local cmdRow = Instance.new("Frame")
		cmdRow.Size = UDim2.new(1, -6, 0, 34)
		cmdRow.BackgroundTransparency = 1
		cmdRow.Parent = menuScroll

		local cmdBox = Instance.new("TextBox")
		cmdBox.Size = UDim2.new(1, -62, 1, 0)
		cmdBox.BackgroundColor3 = Color3.fromRGB(24, 19, 14)
		cmdBox.TextColor3 = Color3.new(1, 1, 1)
		cmdBox.PlaceholderText = "Напр.: honey 50000 или givebee Tabby"
		cmdBox.PlaceholderColor3 = Color3.fromRGB(150, 140, 125)
		cmdBox.Font = Enum.Font.Gotham
		cmdBox.TextSize = 12
		cmdBox.TextXAlignment = Enum.TextXAlignment.Left
		cmdBox.ClearTextOnFocus = false
		cmdBox.Text = ""
		cmdBox.Parent = cmdRow
		addCorner(cmdBox, 7)
		addStroke(cmdBox, Color3.fromRGB(170, 130, 65), 1.5)

		local cmdGo = Instance.new("TextButton")
		cmdGo.Position = UDim2.new(1, -56, 0, 0)
		cmdGo.Size = UDim2.new(0, 56, 1, 0)
		cmdGo.BackgroundColor3 = Color3.fromRGB(52, 185, 92)
		cmdGo.Font = Enum.Font.FredokaOne
		cmdGo.TextSize = 13
		cmdGo.TextColor3 = Color3.new(1, 1, 1)
		cmdGo.Text = "OK"
		cmdGo.Parent = cmdRow
		addCorner(cmdGo, 7)

		local function submitBox()
			local txt = cmdBox.Text
			if txt and txt:gsub("%s+", "") ~= "" then
				runCmd(txt)
				cmdBox.Text = ""
			end
		end
		cmdGo.MouseButton1Click:Connect(submitBox)
		cmdBox.FocusLost:Connect(function(enterPressed)
			if enterPressed then submitBox() end
		end)

		addSectionTitle("Мёд (Honey):")
		addButtonRow({
			{ Label = "+1K", Cmd = "addhoney 1000", Color = Color3.fromRGB(215, 155, 25) },
			{ Label = "+50K", Cmd = "addhoney 50000", Color = Color3.fromRGB(215, 155, 25) },
			{ Label = "+1M", Cmd = "addhoney 1000000", Color = Color3.fromRGB(215, 155, 25) },
		})
		addButtonRow({
			{ Label = "-1K", Cmd = "removehoney 1000", Color = Color3.fromRGB(185, 75, 65) },
			{ Label = "-50K", Cmd = "removehoney 50000", Color = Color3.fromRGB(185, 75, 65) },
			{ Label = "= 0", Cmd = "honey 0", Color = Color3.fromRGB(145, 50, 50) },
		})

		addSectionTitle("Пыльца и Скорость:")
		addButtonRow({
			{ Label = "Полная пыльца", Cmd = "pollen full", Color = Color3.fromRGB(60, 175, 100) },
			{ Label = "Пыльца = 0", Cmd = "pollen 0", Color = Color3.fromRGB(175, 80, 65) },
		})
		addButtonRow({
			{ Label = "Скорость 16", Cmd = "speed 16", Color = Color3.fromRGB(70, 130, 195) },
			{ Label = "Скорость 36", Cmd = "speed 36", Color = Color3.fromRGB(65, 155, 225) },
			{ Label = "Скорость 70", Cmd = "speed 70", Color = Color3.fromRGB(55, 185, 235) },
		})

		addSectionTitle("Улей и Пчёлы:")
		addButtonRow({
			{ Label = "+1 пчела", Cmd = "bees 1", Color = Color3.fromRGB(55, 175, 95) },
			{ Label = "+5 пчёл", Cmd = "bees 5", Color = Color3.fromRGB(55, 175, 95) },
			{ Label = "-1 пчела", Cmd = "removebee last", Color = Color3.fromRGB(190, 80, 65) },
		})
		addButtonRow({
			{ Label = "+Tabby", Cmd = "givebee Tabby", Color = Color3.fromRGB(125, 195, 75) },
			{ Label = "+Vector", Cmd = "givebee Vector", Color = Color3.fromRGB(175, 95, 225) },
			{ Label = "Убрать всех", Cmd = "clearbees", Color = Color3.fromRGB(155, 50, 50) },
		})

		addSectionTitle("Яйца и Предметы (+ / -):")
		local itemOrder = { "BasicEgg", "SilverEgg", "GoldEgg", "DiamondEgg", "MythicEgg", "RoyalJelly", "Treat" }
		for _, k in ipairs(itemOrder) do
			local qty = (playerState.Inventory and playerState.Inventory[k]) or 0
			local row = Instance.new("Frame")
			row.Size = UDim2.new(1, -6, 0, 28)
			row.BackgroundColor3 = Color3.fromRGB(48, 39, 28)
			row.Parent = menuScroll
			addCorner(row, 6)

			local lbl = Instance.new("TextLabel")
			lbl.Position = UDim2.new(0, 8, 0, 0)
			lbl.Size = UDim2.new(1, -134, 1, 0)
			lbl.BackgroundTransparency = 1
			lbl.Font = Enum.Font.GothamBold
			lbl.TextSize = 12
			lbl.TextXAlignment = Enum.TextXAlignment.Left
			lbl.TextColor3 = Color3.fromRGB(255, 240, 200)
			lbl.Text = string.format("%s (%d)", k, qty)
			lbl.Parent = row

			local bAdd1 = Instance.new("TextButton")
			bAdd1.Position = UDim2.new(1, -126, 0, 2)
			bAdd1.Size = UDim2.new(0, 38, 1, -4)
			bAdd1.BackgroundColor3 = Color3.fromRGB(55, 175, 95)
			bAdd1.Font = Enum.Font.FredokaOne
			bAdd1.TextSize = 12
			bAdd1.TextColor3 = Color3.new(1, 1, 1)
			bAdd1.Text = "+1"
			bAdd1.Parent = row
			addCorner(bAdd1, 5)
			bAdd1.MouseButton1Click:Connect(function() runCmd("egg " .. k .. " 1") end)

			local bAdd5 = Instance.new("TextButton")
			bAdd5.Position = UDim2.new(1, -84, 0, 2)
			bAdd5.Size = UDim2.new(0, 38, 1, -4)
			bAdd5.BackgroundColor3 = Color3.fromRGB(45, 145, 210)
			bAdd5.Font = Enum.Font.FredokaOne
			bAdd5.TextSize = 12
			bAdd5.TextColor3 = Color3.new(1, 1, 1)
			bAdd5.Text = "+5"
			bAdd5.Parent = row
			addCorner(bAdd5, 5)
			bAdd5.MouseButton1Click:Connect(function() runCmd("egg " .. k .. " 5") end)

			local bSub1 = Instance.new("TextButton")
			bSub1.Position = UDim2.new(1, -42, 0, 2)
			bSub1.Size = UDim2.new(0, 38, 1, -4)
			bSub1.BackgroundColor3 = Color3.fromRGB(185, 65, 60)
			bSub1.Font = Enum.Font.FredokaOne
			bSub1.TextSize = 12
			bSub1.TextColor3 = Color3.new(1, 1, 1)
			bSub1.Text = "-1"
			bSub1.Parent = row
			addCorner(bSub1, 5)
			bSub1.MouseButton1Click:Connect(function() runCmd("removeegg " .. k .. " 1") end)
		end

		addSectionTitle("Быстрые наборы и Эндгейм:")
		addButtonRow({
			{ Label = "ВСЁ снаряжение!", Cmd = "gear all", Color = Color3.fromRGB(165, 75, 215) },
			{ Label = "Glider", Cmd = "gear Glider", Color = Color3.fromRGB(55, 165, 215) },
		})
		addButtonRow({
			{ Label = "Dark Scythe", Cmd = "gear Dark Scythe", Color = Color3.fromRGB(195, 50, 55) },
			{ Label = "Tide Popper", Cmd = "gear Tide Popper", Color = Color3.fromRGB(45, 130, 225) },
			{ Label = "Gummyballer", Cmd = "gear Gummyballer", Color = Color3.fromRGB(205, 85, 185) },
		})
		addButtonRow({
			{ Label = "Gummy Boots", Cmd = "gear Gummy Boots", Color = Color3.fromRGB(195, 95, 180) },
			{ Label = "Demon Mask", Cmd = "gear Demon Mask", Color = Color3.fromRGB(185, 55, 55) },
			{ Label = "Diamond Mask", Cmd = "gear Diamond Mask", Color = Color3.fromRGB(55, 165, 225) },
		})

		addSectionTitle("Снаряжение по категориям (Выдать / Убрать):")
		local catDefs = {
			{ Id = "Collector", Label = "Инстр.", CatKey = "Collectors", OwnedKey = "OwnedCollectors" },
			{ Id = "Backpack",  Label = "Рюкзак", CatKey = "Backpacks",  OwnedKey = "OwnedBackpacks" },
			{ Id = "Mask",      Label = "Маски",  CatKey = "Masks",      OwnedKey = "OwnedMasks" },
			{ Id = "Boots",     Label = "Ботин.", CatKey = "Boots",      OwnedKey = "OwnedBoots" },
			{ Id = "LeftGuard", Label = "Л.Напл", CatKey = "LeftGuards", OwnedKey = "OwnedLeftGuards" },
			{ Id = "RightGuard",Label = "П.Напл", CatKey = "RightGuards",OwnedKey = "OwnedRightGuards" },
			{ Id = "Belt",      Label = "Пояса",  CatKey = "Belts",      OwnedKey = "OwnedBelts" },
			{ Id = "Parachute", Label = "Параш.", CatKey = "Parachutes", OwnedKey = "OwnedParachutes" },
		}
		for rowIdx = 1, 2 do
			local catRow = Instance.new("Frame")
			catRow.Size = UDim2.new(1, -6, 0, 26)
			catRow.BackgroundTransparency = 1
			catRow.Parent = menuScroll
			local lay = Instance.new("UIListLayout")
			lay.FillDirection = Enum.FillDirection.Horizontal
			lay.Padding = UDim.new(0, 4)
			lay.Parent = catRow
			local iStart = (rowIdx - 1) * 4 + 1
			local iEnd = iStart + 3
			for idx = iStart, iEnd do
				local cd = catDefs[idx]
				local b = Instance.new("TextButton")
				b.Size = UDim2.new(0.25, -3, 1, 0)
				b.BackgroundColor3 = (adminGearCat == cd.Id) and Color3.fromRGB(235, 165, 35) or Color3.fromRGB(55, 45, 34)
				b.Font = Enum.Font.FredokaOne
				b.TextSize = 11
				b.TextColor3 = Color3.new(1, 1, 1)
				b.Text = cd.Label
				b.Parent = catRow
				addCorner(b, 5)
				b.MouseButton1Click:Connect(function()
					adminGearCat = cd.Id
					renderMenu()
				end)
			end
		end

		local selCatDef = catDefs[1]
		for _, cd in ipairs(catDefs) do
			if cd.Id == adminGearCat then selCatDef = cd break end
		end
		local selCatalog = playerState.Catalogs[selCatDef.CatKey] or {}
		local selOwned = playerState[selCatDef.OwnedKey] or {}
		local gearList = {}
		for name, def in pairs(selCatalog) do
			table.insert(gearList, { Name = name, Order = def.Order or 99 })
		end
		table.sort(gearList, function(a, b) return a.Order < b.Order end)
		for _, item in ipairs(gearList) do
			local owned = selOwned[item.Name] == true
			local row = Instance.new("Frame")
			row.Size = UDim2.new(1, -6, 0, 26)
			row.BackgroundColor3 = Color3.fromRGB(46, 37, 27)
			row.Parent = menuScroll
			addCorner(row, 6)

			local lbl = Instance.new("TextLabel")
			lbl.Position = UDim2.new(0, 8, 0, 0)
			lbl.Size = UDim2.new(1, -124, 1, 0)
			lbl.BackgroundTransparency = 1
			lbl.Font = Enum.Font.Gotham
			lbl.TextSize = 11
			lbl.TextXAlignment = Enum.TextXAlignment.Left
			lbl.TextColor3 = owned and Color3.fromRGB(130, 245, 145) or Color3.fromRGB(220, 210, 190)
			lbl.Text = item.Name
			lbl.Parent = row

			local bGive = Instance.new("TextButton")
			bGive.Position = UDim2.new(1, -118, 0, 2)
			bGive.Size = UDim2.new(0, 56, 1, -4)
			bGive.BackgroundColor3 = Color3.fromRGB(55, 165, 95)
			bGive.Font = Enum.Font.FredokaOne
			bGive.TextSize = 11
			bGive.TextColor3 = Color3.new(1, 1, 1)
			bGive.Text = "Выдать"
			bGive.Parent = row
			addCorner(bGive, 5)
			bGive.MouseButton1Click:Connect(function() runCmd("gear " .. item.Name) end)

			local bRem = Instance.new("TextButton")
			bRem.Position = UDim2.new(1, -58, 0, 2)
			bRem.Size = UDim2.new(0, 54, 1, -4)
			bRem.BackgroundColor3 = Color3.fromRGB(175, 65, 60)
			bRem.Font = Enum.Font.FredokaOne
			bRem.TextSize = 11
			bRem.TextColor3 = Color3.new(1, 1, 1)
			bRem.Text = "Убрать"
			bRem.Parent = row
			addCorner(bRem, 5)
			bRem.MouseButton1Click:Connect(function() runCmd("removegear " .. item.Name) end)
		end

		addSectionTitle("Сброс:")
		addButtonRow({
			{ Label = "Полный сброс (;reset)", Cmd = "reset", Color = Color3.fromRGB(190, 50, 50) },
		})
	end
end

for _, def in ipairs(tabDefs) do
	local btn = Instance.new("TextButton")
	btn.Name = "Tab_" .. def.Id
	btn.Size = UDim2.new(1, 0, 0, 42)
	btn.BackgroundColor3 = Color3.fromRGB(42, 33, 24)
	btn.Font = Enum.Font.FredokaOne
	btn.TextSize = 15
	btn.TextColor3 = Color3.fromRGB(255, 245, 220)
	btn.Text = def.Label
	btn.Parent = tabBar
	addCorner(btn, 9)
	addStroke(btn, def.Color, 2.2)

	btn.MouseButton1Click:Connect(function()
		if activeTab == def.Id then
			activeTab = nil
		else
			activeTab = def.Id
		end
		renderMenu()
	end)
	if def.AdminOnly then
		btn.Visible = false
	end
	tabButtons[def.Id] = btn
end

menuCloseBtn.MouseButton1Click:Connect(function()
	activeTab = nil
	renderMenu()
end)

cancelSelectBtn.MouseButton1Click:Connect(function()
	setSelectedItem(nil)
	renderMenu()
end)

quickAutoBtn.MouseButton1Click:Connect(function()
	if selectedItem then
		ActionRemote:FireServer("UseItemOnCell", selectedItem, "AUTO")
	end
end)

-- ==================== SHOP MODAL ====================
local function renderShop()
	if not openShopId or not playerState then
		shopFrame.Visible = false
		return
	end
	shopFrame.Visible = true
	clearScroll(shopScroll)

	local shopTitle = openShopId
	for _, s in ipairs(SHOPS) do
		if s.Id == openShopId then
			shopTitle = s.Title
			break
		end
	end
	shopTitleLbl.Text = shopTitle

	local itemsToList = {}
	if openShopId == "EggDispenser" then
		table.insert(itemsToList, { Cat = "Item", Name = "BasicEgg", Title = "Базовое яйцо (Basic Egg)", Desc = "Вылупляет пчелу в свободной соте улья.", Cost = playerState.BasicEggCost or 1000 })
		table.insert(itemsToList, { Cat = "Item", Name = "SilverEgg", Title = "Серебряное яйцо (Silver Egg)", Desc = "Вылупляет редкую (Rare+) пчелу.", Cost = 50000 })
		table.insert(itemsToList, { Cat = "Item", Name = "GoldEgg", Title = "Золотое яйцо (Gold Egg)", Desc = "Вылупляет эпическую (Epic+) пчелу.", Cost = 250000 })
	elseif openShopId == "TreatShop" then
		table.insert(itemsToList, { Cat = "Item", Name = "Treat", Title = "Лакомство (Treat)", Desc = "+25 опыта пчеле в улье.", Cost = 1000 })
	elseif openShopId == "JellyDispenser" then
		table.insert(itemsToList, { Cat = "Item", Name = "RoyalJelly", Title = "Королевское желе (Royal Jelly)", Desc = "Превращает пчелу в новую (Rare+).", Cost = 5000 })
	else
		-- Resolve shop alias (e.g. GummyBearShop / BadgeBearersGuild -> MasterRoomShop)
		local targetShopId = openShopId
		for _, s in ipairs(SHOPS) do
			if s.Id == openShopId and s.AliasShop then
				targetShopId = s.AliasShop
				break
			end
		end

		local shopSections = {
			{ Cat = "Collector",  Suffix = "Инструмент",       Catalog = playerState.Catalogs.Collectors,  Owned = playerState.OwnedCollectors,  Eq = playerState.EquippedCollector },
			{ Cat = "Backpack",   Suffix = "Рюкзак",           Catalog = playerState.Catalogs.Backpacks,   Owned = playerState.OwnedBackpacks,   Eq = playerState.EquippedBackpack },
			{ Cat = "Mask",       Suffix = "Маска",            Catalog = playerState.Catalogs.Masks,       Owned = playerState.OwnedMasks,       Eq = playerState.EquippedMask },
			{ Cat = "Boots",      Suffix = "Ботинки",          Catalog = playerState.Catalogs.Boots,       Owned = playerState.OwnedBoots,       Eq = playerState.EquippedBoots },
			{ Cat = "LeftGuard",  Suffix = "Левый наплечник",  Catalog = playerState.Catalogs.LeftGuards,  Owned = playerState.OwnedLeftGuards,  Eq = playerState.EquippedLeftGuard },
			{ Cat = "RightGuard", Suffix = "Правый наплечник", Catalog = playerState.Catalogs.RightGuards, Owned = playerState.OwnedRightGuards, Eq = playerState.EquippedRightGuard },
			{ Cat = "Belt",       Suffix = "Пояс",             Catalog = playerState.Catalogs.Belts,       Owned = playerState.OwnedBelts,       Eq = playerState.EquippedBelt },
			{ Cat = "Parachute",  Suffix = "Парашют/Глайдер",  Catalog = playerState.Catalogs.Parachutes,  Owned = playerState.OwnedParachutes,  Eq = playerState.EquippedParachute },
		}

		for _, sec in ipairs(shopSections) do
			if sec.Catalog then
				local list = {}
				for name, def in pairs(sec.Catalog) do
					if def.Shop == targetShopId then
						table.insert(list, { Name = name, Def = def })
					end
				end
				table.sort(list, function(a, b) return (a.Def.Order or 99) < (b.Def.Order or 99) end)
				for _, entry in ipairs(list) do
					table.insert(itemsToList, {
						Cat = sec.Cat,
						Name = entry.Name,
						Title = entry.Name .. " (" .. sec.Suffix .. ")",
						Desc = entry.Def.Desc or "",
						Cost = entry.Def.Cost or 0,
						Owned = sec.Owned and sec.Owned[entry.Name] == true,
						Equipped = sec.Eq == entry.Name,
					})
				end
			end
		end
	end

	for _, item in ipairs(itemsToList) do
		local card = Instance.new("Frame")
		card.Size = UDim2.new(1, -6, 0, 74)
		card.BackgroundColor3 = Color3.fromRGB(50, 41, 30)
		card.Parent = shopScroll
		addCorner(card, 9)
		addStroke(card, item.Equipped and Color3.fromRGB(95, 240, 130) or Color3.fromRGB(165, 130, 62), 1.8)

		local t = Instance.new("TextLabel")
		t.Position = UDim2.new(0, 10, 0, 6)
		t.Size = UDim2.new(1, -145, 0, 22)
		t.BackgroundTransparency = 1
		t.Font = Enum.Font.FredokaOne
		t.TextSize = 16
		t.TextXAlignment = Enum.TextXAlignment.Left
		t.TextColor3 = Color3.fromRGB(255, 232, 135)
		t.Text = item.Title
		t.Parent = card

		local d = Instance.new("TextLabel")
		d.Position = UDim2.new(0, 10, 0, 29)
		d.Size = UDim2.new(1, -145, 0, 38)
		d.BackgroundTransparency = 1
		d.Font = Enum.Font.Gotham
		d.TextSize = 11
		d.TextWrapped = true
		d.TextXAlignment = Enum.TextXAlignment.Left
		d.TextColor3 = Color3.fromRGB(220, 212, 194)
		d.Text = item.Desc
		d.Parent = card

		local btn = Instance.new("TextButton")
		btn.Position = UDim2.new(1, -132, 0.5, -18)
		btn.Size = UDim2.new(0, 122, 0, 36)
		btn.Font = Enum.Font.FredokaOne
		btn.TextSize = 14
		btn.TextColor3 = Color3.new(1, 1, 1)
		btn.Parent = card
		addCorner(btn, 8)

		if item.Equipped then
			btn.BackgroundColor3 = Color3.fromRGB(60, 165, 85)
			btn.Text = "Надето"
		elseif item.Owned then
			btn.BackgroundColor3 = Color3.fromRGB(68, 145, 225)
			btn.Text = "Надеть"
		else
			local canAfford = HoneyStat.Value >= item.Cost
			btn.BackgroundColor3 = canAfford and Color3.fromRGB(230, 165, 30) or Color3.fromRGB(115, 70, 65)
			btn.Text = fmtNum(item.Cost) .. " Honey"
		end

		btn.MouseButton1Click:Connect(function()
			ActionRemote:FireServer("BuyItem", item.Cat, item.Name)
		end)
	end
end

shopCloseBtn.MouseButton1Click:Connect(function()
	openShopId = nil
	shopFrame.Visible = false
end)

-- ==================== [E] INTERACTABLE SCANNER ====================
local currentPrompt = nil -- { Kind, Target, Label, Color }

local HoneycombsFolder = Workspace:WaitForChild("Honeycombs")

local function triggerCurrentPrompt()
	if not currentPrompt then return end
	if currentPrompt.Kind == "ClaimHive" then
		ActionRemote:FireServer("ClaimHive", currentPrompt.Target)
		playSfx("rbxassetid://4612375233", 0.4, 1.05)
	elseif currentPrompt.Kind == "MakeHoney" then
		ActionRemote:FireServer("ToggleMakeHoney")
		playSfx("rbxassetid://4612375233", 0.3, 1.15)
	elseif currentPrompt.Kind == "Shop" then
		openShopId = currentPrompt.Target
		renderShop()
	end
end

activateBtn.MouseButton1Click:Connect(triggerCurrentPrompt)

-- ==================== 3D HIVE CELL HOVER & CLICK ====================
local hoverBox = Instance.new("SelectionBox")
hoverBox.Name = "HiveCellHoverBox"
hoverBox.LineThickness = 0.08
hoverBox.SurfaceTransparency = 0.72
hoverBox.Visible = false
hoverBox.Parent = PlayerGui

local hoveredSlotName = nil

local function raycastOwnHiveCell()
	if not (selectedItem and playerState and playerState.HiveName and Camera) then
		return nil, nil
	end
	local hiveModel = HoneycombsFolder:FindFirstChild(playerState.HiveName)
	local cellsFolder = hiveModel and hiveModel:FindFirstChild("Cells")
	if not cellsFolder then
		return nil, nil
	end
	local mousePos = UserInputService:GetMouseLocation()
	local unitRay = Camera:ViewportPointToRay(mousePos.X, mousePos.Y)
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Include
	params.FilterDescendantsInstances = { cellsFolder }

	local res = Workspace:Raycast(unitRay.Origin, unitRay.Direction * 120, params)
	if res and res.Instance then
		local cur = res.Instance
		while cur and cur.Parent ~= cellsFolder do
			cur = cur.Parent
		end
		if cur and cur:IsA("Model") then
			return cur, cur.Name
		end
	end
	return nil, nil
end

-- ==================== COLLECTOR SWING & ANIMATION ====================
local mouseHeld = false
local lastClientSwing = 0
local function playArmSwing()
	local swing = ReplicatedStorage:FindFirstChild("BSSLocalSwing")
	if swing then swing:Fire() end
end

local function trySwing()
	if not playerState then return end
	if openShopId ~= nil then return end
	local colDef = playerState.Catalogs.Collectors[playerState.EquippedCollector]
	local cd = (colDef and colDef.Cooldown) or 0.75
	local now = os.clock()
	if now - lastClientSwing < cd then return end
	lastClientSwing = now
	playArmSwing()
	ActionRemote:FireServer("Swing")
end

-- Mobile swing button if touch enabled
if UserInputService.TouchEnabled then
	local mSwing = Instance.new("TextButton")
	mSwing.AnchorPoint = Vector2.new(1, 1)
	mSwing.Position = UDim2.new(1, -24, 1, -110)
	mSwing.Size = UDim2.new(0, 86, 0, 86)
	mSwing.BackgroundColor3 = Color3.fromRGB(240, 175, 35)
	mSwing.Font = Enum.Font.FredokaOne
	mSwing.TextSize = 18
	mSwing.TextColor3 = Color3.fromRGB(30, 20, 10)
	mSwing.Text = "Собрать"
	mSwing.Parent = uiGui
	addCorner(mSwing, 43)
	addStroke(mSwing, Color3.fromRGB(90, 60, 15), 3)
	mSwing.MouseButton1Down:Connect(function() mouseHeld = true; trySwing() end)
	mSwing.MouseButton1Up:Connect(function() mouseHeld = false end)
end

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	if input.KeyCode == Enum.KeyCode.E or input.KeyCode == Enum.KeyCode.ButtonX then
		triggerCurrentPrompt()
	elseif input.KeyCode == Enum.KeyCode.Escape then
		if openShopId then
			openShopId = nil
			shopFrame.Visible = false
		elseif selectedItem then
			setSelectedItem(nil)
			renderMenu()
		end
	elseif input.UserInputType == Enum.UserInputType.MouseButton2 then
		if selectedItem then
			setSelectedItem(nil)
			renderMenu()
		end
	elseif input.UserInputType == Enum.UserInputType.MouseButton1 then
		if selectedItem and hoveredSlotName then
			ActionRemote:FireServer("UseItemOnCell", selectedItem, hoveredSlotName)
			return
		end
		mouseHeld = true
		trySwing()
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		mouseHeld = false
	end
end)

-- ==================== PER-PLAYER BEE GATES ====================
local GATE_REQS = {
	["5 Bee Gate"] = 5,
	["10 Bee Gate"] = 10,
	["15 Bee Gate"] = 15,
	["20 Bee Gate"] = 20,
	["25 Bee Gate"] = 25,
	["30 Bee Gate"] = 30,
	["35 Bee Gate"] = 35,
}

local function updateGates()
	local gatesFolder = Workspace:FindFirstChild("Gates")
	if not gatesFolder then return end
	local bees = BeeCountStat.Value
	for gateName, req in pairs(GATE_REQS) do
		local gate = gatesFolder:FindFirstChild(gateName)
		local door = gate and gate:FindFirstChild("Door")
		if door and door:IsA("BasePart") then
			local unlocked = bees >= req
			door.CanCollide = not unlocked
			door.Color = unlocked and Color3.fromRGB(85, 225, 115) or Color3.fromRGB(235, 165, 45)
			door.Transparency = unlocked and 0.78 or 0.42
		end
	end
end

BeeCountStat:GetPropertyChangedSignal("Value"):Connect(updateGates)
updateGates()

-- ==================== REMOTE SYNC LISTENERS ====================
StateRemote.OnClientEvent:Connect(function(kind, payload)
	if kind == "Sync" then
		playerState = payload
		if tabButtons.Admin then
			tabButtons.Admin.Visible = (playerState and playerState.IsAdmin == true)
		end
		if selectedItem then
			setSelectedItem(selectedItem)
		end
		renderMenu()
		if openShopId then
			renderShop()
		end
	elseif kind == "Toast" and type(payload) == "table" then
		showToast(payload.Text or "", payload.Color)
	elseif kind == "Popup" and type(payload) == "table" then
		spawnFloatingPopup(payload.Pos, payload.Text or "", payload.Color)
	end
end)

-- Initial state fetch
task.spawn(function()
	local ok, data = pcall(function()
		return GetStateRemote:InvokeServer()
	end)
	if ok and type(data) == "table" then
		playerState = data
		if tabButtons.Admin then
			tabButtons.Admin.Visible = (playerState.IsAdmin == true)
		end
		showToast("Добро пожаловать! Подойди к свободному улью и нажми [E], чтобы занять его.", Color3.fromRGB(255, 215, 65))
	end
end)


-- ==================== TEXTCHATSERVICE COMMAND BRIDGE ====================
pcall(function()
	TextChatService.SendingMessage:Connect(function(textChatMessage)
		local txt = textChatMessage and textChatMessage.Text
		if type(txt) == "string" then
			local trimmed = txt:gsub("^%s+", "")
			local first = string.sub(trimmed, 1, 1)
			if first == ";" or first == "/" or first == "!" then
				ActionRemote:FireServer("RunCommand", trimmed, false)
			end
		end
	end)
end)

-- ==================== PARACHUTE / GLIDER FLIGHT ====================
local isGliding = false
local glideLastJump = 0
local glideYaw = 0

local function setGliding(active)
	if isGliding == active then return end
	isGliding = active
	if not active then glideYaw = 0 end
	ActionRemote:FireServer("SetParachute", active)
end

UserInputService.JumpRequest:Connect(function()
	local eqPara = playerState and playerState.EquippedParachute
	if not eqPara then return end
	local char = LocalPlayer.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not hum then return end
	local now = os.clock()
	local st = hum:GetState()
	if st == Enum.HumanoidStateType.Freefall or st == Enum.HumanoidStateType.Jumping then
		if now - glideLastJump > 0.22 then
			glideLastJump = now
			setGliding(not isGliding)
		end
	else
		glideLastJump = now
	end
end)

-- ==================== MAIN HEARTBEAT LOOP ====================
local scanAccum = 0
RunService.Heartbeat:Connect(function(dt)
	-- Parachute / Glider smooth physics while deployed midair
	if isGliding then
		local eqPara = playerState and playerState.EquippedParachute
		local paraDef = eqPara and playerState.Catalogs and playerState.Catalogs.Parachutes and playerState.Catalogs.Parachutes[eqPara]
		local char = LocalPlayer.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		local hrp = char and char:FindFirstChild("HumanoidRootPart")
		if not (paraDef and hum and hrp) then
			setGliding(false)
		else
			local st = hum:GetState()
			if st ~= Enum.HumanoidStateType.Freefall and st ~= Enum.HumanoidStateType.Jumping then
				setGliding(false)
			else
				local vel = hrp.AssemblyLinearVelocity
				local fallCap = -(paraDef.FallSpeed or 12)
				local newY = math.max(vel.Y, fallCap)
				-- Параплан/парашют: всегда летим вперёд туда, куда смотрит камера (W/S не влияют)
				local cam = workspace.CurrentCamera
				local lookV = cam and cam.CFrame.LookVector or hrp.CFrame.LookVector
				local flat = Vector3.new(lookV.X, 0, lookV.Z)
				if flat.Magnitude < 0.05 then
					local hl = hrp.CFrame.LookVector
					flat = Vector3.new(hl.X, 0, hl.Z)
				end
				flat = flat.Unit
				-- BSS: A/D (поворот движения влево/вправо) разворачивают глайдер примерно на 45° от направления камеры, плавно
				local latInput = 0
				if UserInputService:IsKeyDown(Enum.KeyCode.D) then latInput += 1 end
				if UserInputService:IsKeyDown(Enum.KeyCode.A) then latInput -= 1 end
				if latInput == 0 and cam and hum.MoveDirection.Magnitude > 0.1 then
					local rv = cam.CFrame.RightVector
					local rflat = Vector3.new(rv.X, 0, rv.Z)
					if rflat.Magnitude > 0.05 then
						latInput = math.clamp(hum.MoveDirection:Dot(rflat.Unit) * 1.4, -1, 1)
					end
				end
				local targetYaw = -latInput * math.rad(45)
				glideYaw += (targetYaw - glideYaw) * (1 - math.exp(-3.2 * dt))
				flat = CFrame.Angles(0, glideYaw, 0) * flat
				local spd = paraDef.GlideSpeed or 32
				hrp.AssemblyLinearVelocity = Vector3.new(flat.X * spd, newY, flat.Z * spd)
				hrp.CFrame = CFrame.lookAt(hrp.Position, hrp.Position + flat) * CFrame.Angles(0, 0, glideYaw * 0.6)
			end
		end
	end

	-- Continuous collector swinging while mouse held
	if mouseHeld then
		trySwing()
	end

	-- 3D hive cell hover raycast
	if selectedItem and playerState and playerState.HiveName then
		local cellModel, slotName = raycastOwnHiveCell()
		if cellModel and slotName then
			hoveredSlotName = slotName
			local meta = playerState.Catalogs.Items[selectedItem]
			local occupied = playerState.HiveCells and playerState.HiveCells[slotName] ~= nil
			local valid = (meta and meta.Kind == "Egg" and not occupied) or (meta and meta.Kind ~= "Egg" and occupied)
			hoverBox.Adornee = cellModel:FindFirstChild("Backplate") or cellModel
			hoverBox.Color3 = valid and Color3.fromRGB(80, 255, 120) or Color3.fromRGB(255, 85, 80)
			hoverBox.SurfaceColor3 = hoverBox.Color3
			hoverBox.Visible = true
		else
			hoveredSlotName = nil
			hoverBox.Adornee = nil
			hoverBox.Visible = false
		end
	elseif hoverBox.Visible then
		hoveredSlotName = nil
		hoverBox.Adornee = nil
		hoverBox.Visible = false
	end

	-- Periodic [E] proximity check
	scanAccum += dt
	if scanAccum < 0.15 then return end
	scanAccum = 0

	local char = LocalPlayer.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	if not (hrp and playerState) then
		currentPrompt = nil
		activateBtn.Visible = false
		return
	end

	local pos = hrp.Position
	local foundPrompt = nil

	-- 1. Check own claimed hive for Make Honey
	if playerState.HiveName then
		local hive = HoneycombsFolder:FindFirstChild(playerState.HiveName)
		local platform = hive and hive:FindFirstChild("Platform")
		local p = platform and platform:FindFirstChild("ClaimHiveCircle")
		if p and (pos - p.Position).Magnitude <= 16 then
			if playerState.IsConverting then
				foundPrompt = { Kind = "MakeHoney", Target = playerState.HiveName, Label = "Stop Converting", Color = Color3.fromRGB(205, 65, 58) }
			elseif PollenStat.Value > 0 then
				foundPrompt = { Kind = "MakeHoney", Target = playerState.HiveName, Label = "Convert Pollen", Color = Color3.fromRGB(230, 165, 30) }
			end
		end
	end

	-- 3. Check shops
	if not foundPrompt then
		for _, s in ipairs(SHOPS) do
			if (pos - s.Pos).Magnitude <= s.Radius then
				foundPrompt = { Kind = "Shop", Target = s.Id, Label = "Магазин: " .. s.Title, Color = Color3.fromRGB(55, 135, 225) }
				break
			end
		end
	end

	-- Auto-close shop if player walked far away
	if openShopId then
		for _, s in ipairs(SHOPS) do
			if s.Id == openShopId and (pos - s.Pos).Magnitude > s.Radius + 14 then
				openShopId = nil
				shopFrame.Visible = false
			end
		end
	end

	currentPrompt = foundPrompt
	if foundPrompt then
		activateText.Text = foundPrompt.Label
		activateBtn.BackgroundColor3 = foundPrompt.Color
		activateStroke.Color = foundPrompt.Color:Lerp(Color3.new(0, 0, 0), 0.45)
		activateBtn.Visible = true
	else
		activateBtn.Visible = false
	end
end)
