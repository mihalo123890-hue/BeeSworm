--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Progression.MelittologyResearchQuests
-- Decompile time: 1.06 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local u5 = {
    PoolName = "Melittology Research",
    QuestNames = {
        "Melittology Research 01 - First Observations",
        "Melittology Research 02 - Color Sampling",
        "Melittology Research 03 - Field Notes",
        "Melittology Research 04 - Bubble and Ember",
        "Melittology Research 05 - Goo Analysis",
        "Melittology Research 06 - Creature Study",
        "Melittology Research 07 - Nectar Studies",
        "Melittology Research 08 - Applied Craft",
        "Melittology Research 09 - Ability Ecology",
        "Melittology Research 10 - Puffshroom Survey",
        "Melittology Research 11 - Resource Dynamics",
        "Melittology Research 12 - Challenge Calibration",
        "Melittology Research 13 - Atmospheric Sampling",
        "Melittology Research 14 - Predator Patterns",
        "Melittology Research 15 - Advanced Fieldwork",
        "Melittology Research 16 - Mycological Mastery",
        "Melittology Research 17 - Systems Synthesis",
        "Melittology Research 18 - Extreme Conditions",
        "Melittology Research 19 - Grand Thesis",
        "Melittology Research 20 - Melittological Masterwork",
    },
    ResearchRewards = {1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4},
}

function u5.GetCompletedCount(a1) -- Line: 35; upvalues: u5 (val)
    local Totals = a1 and a1.Totals
    local QuestPoolCounts = Totals and Totals.QuestPoolCounts

    return (math.clamp(math.floor((tonumber(QuestPoolCounts and QuestPoolCounts[u5.PoolName])) or 0), 0, #u5.QuestNames))
end

function u5.ResolveState(a1) -- Line: 41; upvalues: ReplicatedStorage (val), u5 (val)
    if not a1 then
        return "Unavailable", 1
    end

    local Quests = require(ReplicatedStorage.Game.Progression.Quests)
    local ActiveRepeatable = Quests:GetActiveRepeatable(u5.PoolName, a1)
    local v1 = u5.GetCompletedCount(a1)

    if not ActiveRepeatable then
        local PoolState_2
        _, PoolState_2 = Quests:GetPoolState(u5.PoolName, a1)

        if PoolState_2 == "New" then
            return "No Quest", (math.min(v1 + 1, #u5.QuestNames))
        end

        return "All Complete", #u5.QuestNames
    end

    local v2 = table.find(u5.QuestNames, ActiveRepeatable.Name)
        or math.min(v1 + 1, #u5.QuestNames)

    if Quests:CanComplete(ActiveRepeatable.Name, a1) then
        return "Quest Complete", v2, ActiveRepeatable.Name
    end

    return "Quest Unfinished", v2, ActiveRepeatable.Name
end

return u5