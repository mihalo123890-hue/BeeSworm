-- Resilient InitGui: every step is error-guarded so the loading screen
-- always completes and the game stays playable even when modules are broken.

local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local function getPath(...)
	local current = game
	for _, name in ipairs({ ... }) do
		if not current then return nil end
		current = current:FindFirstChild(name)
	end
	return current
end

local function safeRequire(module, label)
	if typeof(module) ~= "Instance" then
		warn("[InitGui] Missing instance: " .. label)
		return nil
	end
	local ok, result = pcall(require, module)
	if not ok then
		warn("[InitGui] Skipped broken module: " .. label .. " (" .. tostring(result) .. ")")
		return nil
	end
	if result == nil then
		warn("[InitGui] Module returned nil: " .. label)
	end
	return result
end

local function moduleAt(...)
	return safeRequire(getPath(...), table.concat({ ... }, "."))
end

local function try(label, fn)
	local ok, err = pcall(fn)
	if not ok then
		warn("[InitGui] Step failed: " .. label .. " (" .. tostring(err) .. ")")
	end
	return ok
end

local LoadingGui = safeRequire(getPath("ReplicatedFirst", "LoadingGui"), "LoadingGui")

local function hideLoadingScreen()
	try("LoadingGui.Hide", function()
		if LoadingGui and LoadingGui.Hide then
			LoadingGui.Hide()
		end
	end)
	-- Direct fallback in case the module is broken
	local lsg = game.ReplicatedFirst:FindFirstChild("LoadingScreenGui")
	if lsg then
		try("LoadingScreenGui disable", function()
			if lsg:IsA("LayerCollector") then
				lsg.Enabled = false
			end
			for _, d in ipairs(lsg:GetChildren()) do
				if d:IsA("GuiObject") then
					d.Visible = false
				end
			end
		end)
	end
end

local function main()
	StarterGui.ResetPlayerGuiOnSpawn = false
	pcall(function()
		StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false)
		StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false)
	end)

	local LocalPlayer = Players.LocalPlayer
	local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
	local ScreenGui = PlayerGui:WaitForChild("ScreenGui")
	ScreenGui.IgnoreGuiInset = false

	if LoadingGui then
		try("LoadingGui.Show", function() LoadingGui.Show() end)
	end

	local Client = getPath("ReplicatedStorage", "Client")
	local GuiRoot = Client and Client:FindFirstChild("Gui")
	local Gui = GuiRoot and GuiRoot:FindFirstChild("Gui")

	-- Requires (all guarded)
	local Menus = GuiRoot and safeRequire(GuiRoot:FindFirstChild("Menus"), "Menus") or nil
		local EggMenu = Gui and safeRequire(Gui:FindFirstChild("EggMenu"), "EggMenu") or nil
	local BeeMenu = Gui and safeRequire(Gui:FindFirstChild("BeeMenu"), "BeeMenu") or nil
	local QuestMenu = Gui and safeRequire(Gui:FindFirstChild("QuestMenu"), "QuestMenu") or nil
	local BadgeMenu = Gui and safeRequire(Gui:FindFirstChild("BadgeMenu"), "BadgeMenu") or nil
	local ShopMenu = Gui and safeRequire(Gui:FindFirstChild("ShopMenu"), "ShopMenu") or nil
	local SystemMenu = Gui and safeRequire(Gui:FindFirstChild("SystemMenu"), "SystemMenu") or nil
	local ClientStatCache = moduleAt("ReplicatedStorage", "Client", "Systems", "ClientStatCache")
	local PerfDebug = moduleAt("ReplicatedStorage", "Shared", "Core", "PerfDebug")

	if PerfDebug and PerfDebug.StartLoop then
		try("PerfDebug.StartLoop", function() PerfDebug.StartLoop() end)
	end

	moduleAt("ReplicatedStorage", "Client", "Gui", "Gui", "BeePopUp")

	-- Remove duplicate GUI elements (original cleanup list)
	local layerNames = {
		"EggHuntLayer", "Menus", "BackpackGui", "MeterHUD", "UnderPopUpFrame",
		"ActivateButton", "TutorialButton", "Alerts", "PlayerActivesGui", "RoboPartyInfo",
		"ChallengeInfo", "Shop", "XmasTree", "NPC", "PopupStack", "ServerMessage",
		"MessageBox", "BeeStats", "RewardsPopUp", "BlurShade", "MiscPopUpFrame", "Blender",
		"RoboBearPrompt", "Tutorial", "BeePopUp", "MinigameLayer", "TradeLayer",
		"MouseoverBox", "MessagePromptBox", "QuantityBox", "QuestionBox", "ErrorMessage",
		"CursorLayer",
	}

	try("Dedup GUI layers", function()
		for _, v in ipairs(layerNames) do
			local found = {}
			for _, child in ipairs(ScreenGui:GetChildren()) do
				if child.Name == v then
					table.insert(found, child)
				end
			end
			for j = 1, #found - 1 do
				found[j]:Destroy()
			end
		end
	end)

	pcall(function() PlayerGui:SetTopbarTransparency(1) end)

	try("Remove legacy rows", function()
		for _, k in ipairs({ "FuzzyRow", "ReindeerPuppyRow", "ViewportFrameTest" }) do
			local inst = ScreenGui:FindFirstChild(k)
			if inst then
				inst:Destroy()
			end
		end
	end)

	-- Wait for stats with a timeout instead of forever
	if ClientStatCache and ClientStatCache.Get then
		local waited = 0
		local stats = nil
		while stats == nil and waited < 15 do
			try("ClientStatCache.Get", function() stats = ClientStatCache:Get() end)
			if stats == nil then
				task.wait(0.25)
				waited += 0.25
			end
		end
		if stats == nil then
				warn("[InitGui] ClientStatCache never returned stats; continuing anyway")
		end
	end

	-- Menu construction (all guarded)
	local rootMenu = nil
	if Menus and Menus.Make then
		try("Menus.Make", function()
			rootMenu = Menus.Make("Menus", Color3.fromRGB(0, 0, 0))
			if rootMenu and rootMenu.MakeContentInvisible then
				rootMenu.MakeContentInvisible()
			end
		end)
	end

	local function addChild(parent, label, child)
		if parent and parent.AddChild and child ~= nil then
			try(label, function() parent.AddChild(child) end)
		end
	end

	local function createMenu(mod, label)
		if not mod or not mod.Create then
			return nil
		end
		local menu
		try(label, function() menu = mod.Create() end)
		return menu
	end

	local eggMenu = createMenu(EggMenu, "EggMenu.Create")
	addChild(rootMenu, "AddChild EggMenu", eggMenu)
	addChild(rootMenu, "AddChild QuestMenu", createMenu(QuestMenu, "QuestMenu.Create"))
	addChild(rootMenu, "AddChild BeeMenu", createMenu(BeeMenu, "BeeMenu.Create"))

	local stickerBookMenu = createMenu(
		moduleAt("ReplicatedStorage", "Client", "Gui", "Gui", "StickerMenus", "StickerBookMenu"),
		"StickerBookMenu.Create"
	)
	addChild(eggMenu, "AddChild StickerBookMenu", stickerBookMenu)
	if stickerBookMenu then
		addChild(stickerBookMenu, "AddChild StickerIndex", createMenu(
			moduleAt("ReplicatedStorage", "Client", "Gui", "Gui", "StickerMenus", "StickerIndex"),
			"StickerIndex.Create"
		))
	end
	addChild(rootMenu, "AddChild BadgeMenu", createMenu(BadgeMenu, "BadgeMenu.Create"))
	addChild(rootMenu, "AddChild SystemMenu", createMenu(SystemMenu, "SystemMenu.Create"))
	addChild(rootMenu, "AddChild ShopMenu", createMenu(ShopMenu, "ShopMenu.Create"))

	-- Beequip menus
	local BeequipMenuManager = moduleAt("ReplicatedStorage", "Client", "Gui", "Gui", "BeequipMenus", "BeequipMenuManager")
	if BeequipMenuManager and BeequipMenuManager.new then
		try("Beequip menus", function()
			local BeeAuraMenu = moduleAt("ReplicatedStorage", "Client", "Gui", "Gui", "BeeAuraMenu")

			local caseManager = BeequipMenuManager.new("Beequip Case", "Case")
			local caseMenu = caseManager:CreateMenu()
			if eggMenu then
				eggMenu.AddChild(caseMenu)
			end
			if BeeAuraMenu then
				caseManager:AddChild({ Menu = BeeAuraMenu.Create(), Update = BeeAuraMenu.Update })
			end

			local storageManager = BeequipMenuManager.new("Beequip Storage", "Storage")
		if rootMenu then
				rootMenu.AddChild(storageManager:CreateMenu(false))
			end
			if BeeAuraMenu then
				storageManager:AddChild({ Menu = BeeAuraMenu.CreateStorage(), Update = BeeAuraMenu.Update })
			end

			local permanents = BeequipMenuManager.new("Permanent Beequips", "Permanents")
			permanents:CreateMenu()
			local inbox = BeequipMenuManager.new("Beequip Inbox", "Inbox")
			inbox:CreateMenu()
			storageManager:AddChild(permanents)
			storageManager:AddChild(inbox)
		end)
	end

	if rootMenu then
		try("rootMenu.Construct", function() rootMenu.Construct() end)
	end
	if ClientStatCache and ClientStatCache.DoPostRefreshCalls then
		try("ClientStatCache.DoPostRefreshCalls", function() ClientStatCache.DoPostRefreshCalls() end)
	end

	local MenuTools = moduleAt("ReplicatedStorage", "Client", "Gui", "MenuTools")
	if MenuTools and MenuTools.RegisterRoot and rootMenu then
		try("MenuTools.RegisterRoot", function() MenuTools.RegisterRoot(rootMenu) end)
	end

	-- Gamepad support
	local GamepadUtil = moduleAt("ReplicatedStorage", "Client", "Gui", "Gui", "GamepadUtil")
	if GamepadUtil then
		try("GamepadUtil.Init", function() GamepadUtil.Init() end)
		if rootMenu and rootMenu.Children and GamepadUtil.AddYMenuSelectable then
			for _, n in ipairs(rootMenu.Children) do
				try("Tab setup: " .. tostring(n.Name), function()
					if n.HasTab then
						n.Tab.Name = n.Name .. " Tab"
						GamepadUtil.AddYMenuSelectable(n.Tab, n.Name == "Eggs")
					end
				end)
			end
		end
	end

	-- Position the menu frame
	local tileY = 0
	local ScreenInfo = moduleAt("ReplicatedStorage", "Client", "Gui", "ScreenInfo")
	if ScreenInfo and ScreenInfo.GetTileSize then
		try("ScreenInfo.GetTileSize", function() tileY = ScreenInfo.GetTileSize() end)
	end
	if rootMenu and rootMenu.Frame then
		rootMenu.Frame.Parent = ScreenGui
		rootMenu.Frame.Position = UDim2.new(0, 0, 0, tileY * 0.35)
	end

	-- Beesmas extras
	local isBeesmas = false
	try("IsBeesmas check", function()
		local flag = game.ReplicatedFirst:FindFirstChild("IsBeesmas")
		if flag then
			isBeesmas = flag.Value == true
		end
	end)

	if isBeesmas and Menus and Menus.Make then
		try("Beesmas right menus", function()
			local BeesmasShopMenu = moduleAt("ReplicatedStorage", "Client", "Gui", "Gui", "BeesmasShopMenu")
			local rightMenus = Menus.Make("RightMenus", Color3.fromRGB(0, 0, 0))
			rightMenus.TabsRightToLeft = true
			rightMenus.MenuSize = UDim2.new(0, tileY * 4, 0, tileY * 5.5)
			rightMenus.MakeContentInvisible()
			if BeesmasShopMenu then
				rightMenus.AddChild(BeesmasShopMenu.Create())
			end
			rightMenus.Construct()
			rightMenus.Frame.Parent = ScreenGui
			rightMenus.Frame.Position = UDim2.new(1, 0, 0.5, -320)
		end)
	end

	if rootMenu and rootMenu.UpdateAlerts then
		try("rootMenu.UpdateAlerts", function() rootMenu.UpdateAlerts() end)
	end

	-- Events
	local Events = moduleAt("ReplicatedStorage", "Shared", "Network", "Events")
	if Events and Events.ClientCall then
		try("ClientBuffsInit", function() Events.ClientCall("ClientBuffsInit") end)
	end

	-- Init all GUI modules (each guarded)
	local initModules = {
		"MouseoverBox", "PlayerActivesGui", "TileDisplay", "Tutorial", "QuestionBox",
		"MessagePromptBox", "QuantityBox", "ServerMessageBox", "ErrorMessageBox",
		"BeeInspector", "PopupStack", "RewardsPopUp", "BlenderGui", "BoostMarketGui",
		"MinigameGui", "WindShrineGui", "StickBugChallengeGui", "RoboBearGui",
		"RoboPartyGui", "ScreenParticles", "TradeGui",
	}
	for _, name in ipairs(initModules) do
		local mod = moduleAt("ReplicatedStorage", "Client", "Gui", "Gui", name)
		if mod and mod.Init then
			try(name .. ".Init", function() mod.Init(ScreenGui) end)
		end
	end

	local Tutorial = moduleAt("ReplicatedStorage", "Client", "Gui", "Gui", "Tutorial")
	if Tutorial and Tutorial.OpenButton and GamepadUtil and GamepadUtil.AddYMenuSelectable then
		try("Tutorial gamepad selectable", function() GamepadUtil.AddYMenuSelectable(Tutorial.OpenButton, true) end)
	end

	if isBeesmas then
		try("BeesmasShopMenu tab", function()
			local BeesmasShopMenu = moduleAt("ReplicatedStorage", "Client", "Gui", "Gui", "BeesmasShopMenu")
			if BeesmasShopMenu and BeesmasShopMenu.CreateTab then
				BeesmasShopMenu.CreateTab()
			end
		end)
	end

	if GamepadUtil and GamepadUtil.InitYMenuSelect then
		try("GamepadUtil.InitYMenuSelect", function() GamepadUtil.InitYMenuSelect() end)
	end

	-- Reorder GUI layers
	try("Reorder GUI layers", function()
		local kept = {}
		for _, m in ipairs(layerNames) do
			if not ScreenGui:WaitForChild(m, 5) then
				warn("[InitGui] Missing GUI element " .. tostring(m))
			else
				local found = {}
				for _, child in ipairs(ScreenGui:GetChildren()) do
					if child.Name == m then
						table.insert(found, child)
					end
				end
				local last = found[#found]
				if last then
					last.Parent = nil
					table.insert(kept, last)
					for j = 1, #found - 1 do
						found[j]:Destroy()
					end
				end
			end
		end

		ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		local z = 1
		for _, inst in ipairs(kept) do
			inst.ZIndex = z
			z += 1
			inst.Parent = ScreenGui
		end
	end)

	local PlaceInfo = moduleAt("ReplicatedFirst", "PlaceInfo")
	if PlaceInfo then
		if PlaceInfo.PlaceType == "Classic Minigame" then
			try("RetroChallengeGui.Init", function()
				local mod = moduleAt("ReplicatedStorage", "Client", "Gui", "Gui", "RetroChallengeGui")
				if mod and mod.Init then
					mod.Init()
				end
			end)
		end
	end

	local StickerPrinters = moduleAt("ReplicatedStorage", "Game", "Cosmetics", "Stickers", "StickerPrinters")
	if StickerPrinters and StickerPrinters.InitListeners then
		try("StickerPrinters.InitListeners", function() StickerPrinters.InitListeners() end)
	end

	-- Background tasks (each guarded)
	task.spawn(function()
		try("ChatTools.InitChat", function()
			local ChatTools = moduleAt("ReplicatedStorage", "Shared", "Core", "ChatTools")
			if ChatTools and ChatTools.InitChat then
				ChatTools.InitChat()
			end
		end)
		try("DigitalBeeQuests.LoadPlayer", function()
			local PlaceInfo2 = moduleAt("ReplicatedFirst", "PlaceInfo")
			if PlaceInfo2 and not PlaceInfo2.IsHiveHub then
				local DigitalBeeQuests = moduleAt("ReplicatedStorage", "Game", "Progression", "DigitalBeeQuests")
				if DigitalBeeQuests and DigitalBeeQuests.LoadPlayer then
					DigitalBeeQuests.LoadPlayer()
				end
			end
		end)
	end)

	task.spawn(function()
		try("Main client loop", function()
			local ParticleTools = moduleAt("ReplicatedStorage", "Client", "Effects", "ParticleTools")
			local BadgeMenu2 = moduleAt("ReplicatedStorage", "Client", "Gui", "Gui", "BadgeMenu")
			local QuestMenu2 = moduleAt("ReplicatedStorage", "Client", "Gui", "Gui", "QuestMenu")
			if not (ParticleTools and BadgeMenu2 and QuestMenu2) then
				return
			end
			local badgeTimer = 0
			local questTimer = 0
			RunService.Heartbeat:Connect(function(dt)
				pcall(function()
					if PerfDebug and PerfDebug.Sample then
						PerfDebug.Sample("InitGui.ClientLoop.ActiveTextEffects",
							ParticleTools.GetActiveTextEffectCount and ParticleTools.GetActiveTextEffectCount() or 0)
						PerfDebug.Sample("InitGui.ClientLoop.ActiveFloatingTexts",
							ParticleTools.GetActiveFloatingTextCount and ParticleTools.GetActiveFloatingTextCount() or 0)
					end

					if not ParticleTools.HasActiveTextEffects or ParticleTools.HasActiveTextEffects() then
					ParticleTools.Update()
					end

					badgeTimer += dt
					if badgeTimer >= 0.5 then
					badgeTimer = 0
					if BadgeMenu2.CheckUpdates then
						BadgeMenu2.CheckUpdates()
					end
					end

					questTimer += dt
					local dirty = not QuestMenu2.IsCompletionDirty or QuestMenu2.IsCompletionDirty()
					local shouldAlert = false
					if not dirty then
						if questTimer >= 5 then
							shouldAlert = true
						end
					elseif questTimer >= 0.25 or questTimer >= 5 then
						shouldAlert = true
					end
					if shouldAlert then
						questTimer = 0
						if QuestMenu2.ConsumeCompletionDirty then
						QuestMenu2.ConsumeCompletionDirty()
						end
						if QuestMenu2.AlertCompletions then
						QuestMenu2.AlertCompletions()
						end
					end
				end)
			end)
		end)
	end)

	task.spawn(function()
		try("MusicPlayer.UpdateLoop", function()
			local MusicPlayer = moduleAt("ReplicatedStorage", "Client", "Effects", "MusicPlayer")
			if MusicPlayer and MusicPlayer.UpdateLoop then
				MusicPlayer.UpdateLoop()
			end
		end)
	end)

	task.spawn(function()
		pcall(function()
			local ContentProvider = game:GetService("ContentProvider")
			ContentProvider:PreloadAsync({
				getPath("ReplicatedStorage", "Client", "Gui", "Gui"),
				getPath("ReplicatedStorage", "Game", "ItemsAndEconomy", "EggTypes"),
				getPath("ReplicatedStorage", "Game", "BeesAndHive", "BeeTypes"),
				getPath("ReplicatedStorage", "Game", "ItemsAndEconomy", "RobuxDeals"),
				getPath("ReplicatedStorage", "Game", "ItemsAndEconomy", "Collectibles"),
				getPath("ReplicatedStorage", "Client", "Gui", "Gui", "MemoryMatch"),
				getPath("ReplicatedStorage", "Game", "Progression", "Badges"),
				getPath("StarterGui", "ScreenGui", "Shop"),
				getPath("StarterGui", "ScreenGui", "XmasTree"),
			})
		end)
	end)

	-- Touch GUI tweaks
	try("TouchGui tweaks", function()
		task.wait(2)
		local TouchGui = PlayerGui:FindFirstChild("TouchGui")
		if TouchGui then
			TouchGui.DisplayOrder = 7
			local frame = TouchGui:FindFirstChild("TouchControlFrame")
			if frame then
				for _, child in ipairs(frame:GetChildren()) do
					if child:IsA("ImageButton") then
						child.ImageTransparency = 0.5
					end
				end
			end
		end
	end)
end

-- Run the whole init; any hard error is caught instead of killing the script.
local ok, err = pcall(main)
if not ok then
	warn("[InitGui] Fatal error during init: " .. tostring(err))
end

-- ALWAYS hide the loading screen, no matter what happened above.
task.wait(2)
hideLoadingScreen()
warn("[InitGui] Init finished; loading screen hidden")