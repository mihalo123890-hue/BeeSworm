--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Systems.ClientStatTools
-- Decompile time: 1.37 ms

local v1 = {}
local ClientStatCache = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache"))

function v1.GetCache() -- Line: 3; upvalues: ClientStatCache (val)
    return ClientStatCache:Get()
end

function v1.GetEggCount(a1) -- Line: 7; upvalues: ClientStatCache (val)
    return ClientStatCache:Get().Eggs[a1] or 0
end

function v1.SetEggCount(a1, a2) -- Line: 11; upvalues: ClientStatCache (val)
    local v1 = ClientStatCache:Get()

    if (v1.Eggs[a1] or 0) ~= a2 then
        v1.Eggs[a1] = a2
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").EggMenu).Update()
    end
end

function v1.HasItem(a1) -- Line: 19; upvalues: ClientStatCache (val)
    return require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("ItemPackages")).PlayerHas(a1, (ClientStatCache:Get()))
end

function v1.HasFlag(a1) -- Line: 24; upvalues: ClientStatCache (val)
    local v1 = ClientStatCache:Get()

    if v1 then
        return require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("StatTools")).HasFlag(v1, a1)
    end

    return false
end

function v1.TakeItem(a1) -- Line: 33; upvalues: ClientStatCache (val)
    return require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("ItemPackages")).TakeItem(a1, (ClientStatCache:Get()))
end

function v1.HasBadge(a1, a2) -- Line: 38; upvalues: ClientStatCache (val)
    local v1 = ClientStatCache:Get()

    if v1 then
        return require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("StatTools")).HasBadge(v1, a1, a2)
    end

    return false
end

function v1.SetSetting(a1, a2) -- Line: 47; upvalues: ClientStatCache (val)
    local v1 = ClientStatCache:Get()

    if v1 then
        if not v1.Settings then
            v1.Settings = {}
        end

        v1.Settings[a1] = a2
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events")).ClientCall("PlayerSettingsEvent", a1, a2)
    end
end

function v1.GetSetting(a1, a2) -- Line: 58; upvalues: ClientStatCache (val)
    local v1 = ClientStatCache:Get(nil, true)

    if not v1 or not v1.Settings then
        return a2
    end

    local v2 = v1.Settings[a1]

    if v2 ~= nil then
        a2 = v2
    end

    return a2
end

function v1.CheckReqs(a1) -- Line: 73; upvalues: ClientStatCache (val)
    return (require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("StatReqs"))).Check(ClientStatCache:Get(), a1)
end

function v1.CheckIfRoboBearChallengeIsActive() -- Line: 79; upvalues: ClientStatCache (val)
    local v1 = ClientStatCache:Get()

    if v1 then
        return require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("StatTools")).CheckIfRoboBearChallengeIsActive(v1)
    end

    return false
end

function v1.CheckIfRoboBearChallengeRoundIsRunning() -- Line: 88; upvalues: ClientStatCache (val)
    local v1 = ClientStatCache:Get()

    if v1 then
        return require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("StatTools")).CheckIfRoboBearChallengeRoundIsRunning(v1)
    end

    return false
end

function v1.ResolveStatMod(a1) -- Line: 97; upvalues: ClientStatCache (val)
    local v1 = ClientStatCache:Get()

    if v1 then
        return require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("StatModifiers")).Resolve(v1, nil, a1)
    end

    return nil
end

function v1.CheckCooldown(a1, a2) -- Line: 106; upvalues: ClientStatCache (val)
    local v1 = ClientStatCache:Get()

    if v1 then
        return require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("StatTools")).CheckCooldown(v1, a1, a2)
    end

    return nil
end

return v1