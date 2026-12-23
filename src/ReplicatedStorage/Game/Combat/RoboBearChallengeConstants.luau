--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Combat.RoboBearChallengeConstants
-- Decompile time: 0.63 ms

local u0 = {
    ROUND_DURATION = 300,
    MAX_ROUND = 25,
    NUM_QUEST_OPTIONS = 2,
    MAX_QUEST_TASKS = 3,
    ROUND_REWARD_MIN = 10,
    ROUND_REWARD_MAX = 20,
    NUM_UPGRADE_OPTIONS = 3,
    MAX_UPGRADE_OPTIONS = 4,
    STARTING_COGS = 10,
}

function u0.RoundPercent(a1) -- Line: 13; upvalues: u0 (val)
    return (math.clamp(((tonumber(a1) or 1) - 1) / (u0.MAX_ROUND - 1), 0, 1))
end

function u0.GetBeeRerollCost(a1, a2) -- Line: 18; upvalues: u0 (val)
    local v1 = tonumber(a1) or 0
    local v2 = 4 + 8 * u0.RoundPercent(a2)

    return (math.floor(v2 + v2 * 0.5 * v1 + 0.5))
end

function u0.GetUpgradeRerollCost(a1, a2) -- Line: 24; upvalues: u0 (val)
    local v1 = tonumber(a1) or 0
    local v2 = 4 + 8 * u0.RoundPercent(a2)

    return (math.floor(v2 + v2 * 0.5 * v1 + 0.5))
end

return u0