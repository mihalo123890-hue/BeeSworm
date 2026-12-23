--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Systems.ClientMonsterTools
-- Decompile time: 1.18 ms

local u0 = {}
local ClientStatCache = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache"))
local StatModifiers = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("StatModifiers"))
local MonsterTypes = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Combat")):WaitForChild("MonsterTypes"))
local MonsterSpawners = game.Workspace:WaitForChild("MonsterSpawners")

function u0.GetSpawner(a1) -- Line: 6; upvalues: MonsterSpawners (val)
    return MonsterSpawners:FindFirstChild(a1)
end

function u0.GetMonsterCooldownReduction() -- Line: 10; upvalues: ClientStatCache (val), StatModifiers (val)
    local LocalPlayer = game:GetService("Players").LocalPlayer
    local v1 = ClientStatCache:Get()

    if v1 and v1.Settings and v1.Settings.UseMonsterRespawnMultipliers == false then
        return 0
    end

    local Attribute = LocalPlayer and LocalPlayer:GetAttribute("MonsterCooldownReduction")

    if type(Attribute) == "number" then
        return (math.clamp(Attribute, 0, 0.95))
    end

    local ModifierCaches = v1 and v1.ModifierCaches
    local Value = ModifierCaches and ModifierCaches.Value

    if type(Value) ~= "table" then
        return 0
    end

    local v2 = StatModifiers.ParamsTag()
    local MonsterCooldownReduction = Value.MonsterCooldownReduction

    if type(MonsterCooldownReduction) == "table" then
        return (math.clamp(tonumber(MonsterCooldownReduction[v2]) or 0, 0, 0.95))
    end

    return 0
end

function u0.GetSpawnerCooldown(a1) -- Line: 34; upvalues: u0 (val), ClientStatCache (val), MonsterTypes (val)
    local v1 = u0.GetSpawner(a1)

    if not v1 then
        return nil
    end

    ClientStatCache:Get()

    local MonsterType = v1:FindFirstChild("MonsterType")
    local v2 = MonsterTypes.Get(MonsterType and MonsterType.Value or v1.Name)

    if not v2 then
        return nil
    end

    local Cooldown = v1:FindFirstChild("Cooldown")
    local Value_2 = if not Cooldown then
        v2.Stats.RespawnCooldown
    else
        if Cooldown:IsA("NumberValue") then
            Cooldown.Value or v2.Stats.RespawnCooldown
        else
            Cooldown:IsA("IntValue") and Cooldown.Value or v2.Stats.RespawnCooldown

    if not Value_2 then
        return 0
    end

    if type(Value_2) == "function" then
        Value_2 = Value_2()
    end

    return (math.max(1, ((tonumber(Value_2)) or 0) * (math.clamp(1 - (u0.GetMonsterCooldownReduction()), 0.05, 1))))
end

function u0.CheckSpawnerCooldown(a1) -- Line: 62; upvalues: u0 (val), ClientStatCache (val)
    local v1 = u0.GetSpawnerCooldown(a1)

    if not v1 then
        print("invalid spawner, no cooldown")
        return false
    end

    local v2 = ClientStatCache:Get().MonsterTimes[a1]

    if v2 then
        return require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("OsTime"))()
            - v2
            <= v1
    end

    print("havent killed it yet")

    return false
end

return u0