--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Combat.ChallengeTools
-- Decompile time: 2.23 ms

local u0 = {}
local u1 = {StickBug = "StickBug2", CoconutCrab = "CCrab4", AntHill2 = "Ant2"}
local u5 = {
    Ant2 = "Ant",
    Ant3 = "Ant",
    StickBug = "Stick Bug",
    StickBug2 = "Stick Bug",
    CoconutCrab = "Coconut Crab",
}
local u11 = {Ant2 = {"Ant"}, Ant3 = {"Ant", "Ant2"}, StickBug = {"StickBug2"}, StickBug2 = {"StickBug"}}

function u0.BoardNameToChallengeTag(a1) -- Line: 20; upvalues: u1 (val)
    return u1[a1]
end

function u0.ChallengeTagToDisplayName(a1) -- Line: 24; upvalues: u5 (val)
    return u5[a1] or a1
end

function u0.ChallengeTagToAliases(a1) -- Line: 28; upvalues: u11 (val)
    return u11[a1] or {}
end

local u24 = {"Hour", "Day", "Week", "Month"}
local CentralTime = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("CentralTime"))
local u48 = {Hour = "H", Day = "D", Week = "W", Month = "M"}

local function isFiniteNumber(a1) -- Line: 45
    local v1 = false

    if type(a1) == "number" then
        v1 = false

        if a1 == a1 then
            v1 = false

            if a1 ~= (1 / 0) then
                v1 = a1 ~= (-1 / 0)
            end
        end
    end

    return v1
end

local function defaultScoreFor(a1) -- Line: 48
    if a1 then
        return (1 / 0)
    end

    return 0
end

local function normalizeScore(a1, a2) -- Line: 51
    local v1 = false

    if type(a1) == "number" then
        v1 = false

        if a1 == a1 then
            v1 = false

            if a1 ~= (1 / 0) then
                v1 = a1 ~= (-1 / 0)
            end
        end
    end

    if not v1 then
        if a2 then
            return (1 / 0)
        end

        return 0
    end

    if a2 and a1 <= 0 then
        return (1 / 0)
    end

    return a1
end

local function isBetterScore(a1, a2, a3) -- Line: 60
    if a3 then
        return a1 < a2
    end

    return a2 < a1
end

function u0.RegisterScore(a1, a2, a3, a4, a5) -- Line: 66; upvalues: u0 (val), u24 (val), CentralTime (val), u48 (val)
    local Challenges, Challenges_2, v1, v2, v3, v4
    local v5 = false

    if type(a3) == "number" then
        v5 = false

        if a3 == a3 then
            v5 = false

            if a3 ~= (1 / 0) then
                v5 = a3 ~= (-1 / 0)
            end
        end
    end

    if not v5 then
        return
    end

    if a5 and a3 <= 0 then
        return
    end

    if not a1.Challenges then
        a1.Challenges = {}
    end

    v5 = u0.GetScore(a1, a2, nil, nil, a5)

    if not (if not a5 then v5 < a3 else a3 < v5) then
        v4 = false
    else
        a1.Challenges[a2] = a3

        if a2 == "StickBug" or a2 == "StickBug2" then
            a1.Challenges.StickBug = a3
            a1.Challenges.StickBug2 = a3
        end

        v4 = true
    end

    local v6, v7, v8, v9, v10 = a4, a2, a1, a5, a3

    for i, v in ipairs(u24) do
        v5 = CentralTime.GetEpochID(v)
        v1 = v7 .. ":" .. u48[v] .. tostring(v5)
        v2 = u0.GetScore(v8, v7, v, v5, v9)

        if if not v9 then v2 < v10 else v10 < v2 then
            v8.Challenges[v1] = v10

            if v7 == "StickBug" or v7 == "StickBug2" then
                Challenges = v8.Challenges
                v3 = u48[v]
                Challenges["StickBug:" .. v3 .. tostring(v5)] = v10
                Challenges_2 = v8.Challenges
                v3 = u48[v]
                Challenges_2["StickBug2:" .. v3 .. tostring(v5)] = v10
            end

            v4 = true
        end
    end

    if v4 and v6 then
        require(game.ServerStorage.LeaderboardManager).SavePlayerToBoards(v6)

        ;(require(game.ServerStorage.PlayerTools)).CacheResetStat(
            v6,
            "Challenges",
            {UpdateQuestMenu = true, DoPostRefreshCalls = true}
        )
    end
end

function u0.GetScore(a1, a2, a3, a4, a5) -- Line: 107; upvalues: u48 (val), CentralTime (val), u11 (val)
    local v1, v2, v3, v4, v5
    local v6 = if not a5 then 0 else (1 / 0)

    if not a1 then
        return v6
    end

    local Challenges = a1.Challenges

    if not Challenges then
        return v6
    end

    v6 = ""

    if a3 then
        v5 = u48[a3]
        v6 = ":" .. v5 .. tostring(a4 or CentralTime.GetEpochID(a3))
    end

    local v7 = Challenges[a2 .. v6]
    local v8 = false

    if type(v7) == "number" then
        v8 = false

        if v7 == v7 then
            v8 = false

            if v7 ~= (1 / 0) then
                v8 = v7 ~= (-1 / 0)
            end
        end
    end

    v5 = if v8 then
        if not a5 then v7 else if not (v7 <= 0) then v7 else (1 / 0)
    else
        if not a5 then 0 else (1 / 0)
    local _ipairs = ipairs
    v8 = u11[a2] or {}

    for i, v in _ipairs(v8) do
        v2 = Challenges[v .. v6]
        v3 = false

        if type(v2) == "number" then
            v3 = false

            if v2 == v2 then
                v3 = false

                if v2 ~= (1 / 0) then
                    v3 = v2 ~= (-1 / 0)
                end
            end
        end

        v1 = if v3 then
            if not v4 then v2 else if not (v2 <= 0) then v2 else (1 / 0)
        else
            if not v4 then 0 else (1 / 0)

        if if not v4 then v5 < v1 else v1 < v5 then
            v5 = v1
        end
    end

    return v5
end

function u0.ResetScore(a1, a2, a3) -- Line: 133
    local Challenges = a1.Challenges

    if not Challenges then
        return
    end

    Challenges[a2] = nil

    if a3 then
        return
    end

    for k, v in pairs(Challenges) do
        if string.find(k, a2) then
            Challenges[k] = nil
        end
    end
end

return u0