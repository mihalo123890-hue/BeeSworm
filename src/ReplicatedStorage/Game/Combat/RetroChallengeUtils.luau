--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Combat.RetroChallengeUtils
-- Decompile time: 0.36 ms

local v1 = {
    MAX_PLAYERS = 4,
    FIRST_WAY_DELAY = 60,
    WAVE_TIME = 120,
    SUBWAVE_TIME_MIN = 6,
    SUBWAVE_TIME_MAX = 7,
    SUBWAVE_SPAWN_DUR_MAX = 35,
}

local function moduleTable(a1) -- Line: 9
    local v1
    local v2 = 10

    if a1 < 50 then
        v1 = 1.2
    elseif a1 < 100 then
        v1 = 1.5
    elseif a1 < 250 then
        v1 = 1.75
    else
        if not (a1 < 1000) then
            v2 = if a1 < 2000 then v2 * 2 else if not (a1 < 5000) then v2 * 4 else v2 * 3
        end

        v1 = 2
    end

    return (math.floor((math.pow(a1, v1)) * v2))
end

function v1.GetBrickCost(a1, a2) -- Line: 33; upvalues: moduleTable (val)
    local v1 = 0
    local v2 = a1 - 1

    for i = 0, v2 do
        v1 = v1 + moduleTable(a2 + i)
    end

    return v1
end

return v1