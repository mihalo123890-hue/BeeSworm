--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Progression.RepeatQuests
-- Decompile time: 0.39 ms

local v1
local u43 = {}
local u44 = {}
local u45 = {}
local v2 = {}

for i, v in ipairs(script:GetChildren()) do
    v1 = require(v)
    u43[v.Name] = v1

    for i2, i3 in ipairs(v1.Quests) do
        table.insert(u44, i3)
        table.insert(u45, i3.Name)
    end
end

function v2.GetQuests() -- Line: 14; upvalues: u44 (val)
    return u44
end

function v2.GetQuestNames() -- Line: 18; upvalues: u45 (val)
    return u45
end

function v2.GetPool(a1) -- Line: 22; upvalues: u43 (val)
    if u43[a1] then
        return u43[a1].QuestNames
    end

    return nil
end

function v2.GetPoolCooldown(a1) -- Line: 30; upvalues: u43 (val)
    local v1 = u43[a1]

    if not v1 then
        return nil
    end

    local Cooldown = v1.Cooldown

    if not Cooldown then
        return 0
    end

    return Cooldown
end

return v2