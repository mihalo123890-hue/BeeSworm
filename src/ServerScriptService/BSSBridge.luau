-- ServerScriptService/BSSBridge (ModuleScript)
-- Мост между старым BootstrapServer и новым слоем BSSCore.
-- 1) При загрузке переносит 6 новых ульев HiveTEST1..6 в Workspace.Honeycombs под именами Hive1..Hive6
--    (так старая логика пчёл/сот видит их без переписывания).
-- 2) BootstrapServer вызывает Bridge.* в нужных точках (см. build/patch_place.py).

local Workspace = game:GetService("Workspace")
local ServerScriptService = game:GetService("ServerScriptService")

local Bridge = {}
Bridge.ctx = nil
local Core = nil

local function relocateHives()
	local honeycombs = Workspace:WaitForChild("Honeycombs", 30)
	if not honeycombs then
		warn("[BSSBridge] Workspace.Honeycombs не найден")
		return
	end
	for i = 1, 6 do
		local m = Workspace:FindFirstChild("HiveTEST" .. i)
		if m and m:IsA("Model") then
			m.Name = "Hive" .. i
			m.Parent = honeycombs
		end
	end
	for _, hive in ipairs(honeycombs:GetChildren()) do
		if hive:IsA("Model") then
			hive:SetAttribute("HiveName", hive.Name)
			if not hive:FindFirstChild("Owner") then
				local ov = Instance.new("ObjectValue")
				ov.Name = "Owner"
				ov.Parent = hive
			end
			local plat = hive:FindFirstChild("Platform")
			if plat then
				-- кружок, на который надо встать, чтобы занять улей
				local circle = plat:FindFirstChild("ClaimHiveCircle") or plat:FindFirstChild("Circle")
				if circle and circle:IsA("BasePart") then
					circle.Name = "ClaimHiveCircle"
					circle:SetAttribute("HiveName", hive.Name)
					circle.CanCollide = false
					-- у старой SurfaceGui на круге были надписи, убираем чтобы не дублировать
					for _, g in ipairs(circle:GetChildren()) do
						if g:IsA("SurfaceGui") then g.Enabled = false end
					end
				end
				local hv = plat:FindFirstChild("Hive")
				if hv and hv:IsA("ObjectValue") then hv.Value = hive end
			end
		end
	end
end

local okReloc, errReloc = pcall(relocateHives)
if not okReloc then warn("[BSSBridge] relocateHives:", errReloc) end

-- Вызывается из BootstrapServer непосредственно перед инициализацией Ext
function Bridge.set(ctx)
	Bridge.ctx = ctx
	local ok, err = pcall(function()
		Core = require(ServerScriptService:WaitForChild("BSSCore"))
		Core.init(ctx, Bridge)
	end)
	if not ok then warn("[BSSBridge] BSSCore init failed:", err) end
end

local function fwd(name)
	Bridge[name] = function(...)
		if Core and Core[name] then
			local ok, a, b = pcall(Core[name], ...)
			if not ok then warn("[BSSBridge] " .. name .. ":", a) return nil end
			return a, b
		end
		return nil
	end
end

fwd("onProfile")
fwd("onLeave")
fwd("claimHive")
-- старый путь (ActionRemote "ClaimHive" и автозанятие админ-командами): без проверки круга, но только для админов
function Bridge.claimHiveLegacy(player, hiveName)
	if Core then
		local ok, err = pcall(Core.claimHive, player, hiveName, true)
		if not ok then warn("[BSSBridge] claimHiveLegacy:", err) end
	end
end
fwd("resetHive")
fwd("styleHook")
fwd("onSwing")
fwd("ensureScaled")
fwd("afterEquip")
fwd("speedMult")

return Bridge
