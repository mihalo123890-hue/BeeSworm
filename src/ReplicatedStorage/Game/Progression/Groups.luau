--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Progression.Groups
-- Decompile time: 1.22 ms

local u0 = {["Bee Swarm Simulator Club"] = {ID = 3982592}}
local u3 = {}

for k, v in pairs(u0) do
    v.Name = v
end

function u3.Validate(a1, a2) -- Line: 10; upvalues: u0 (val)
    local v1
    local u2 = false
    local u3 = false
    local success = pcall(function() -- Line: 14; upvalues: a2 (ref), a1 (val), u3 (ref), u0 (upval), u2 (ref)
        local v1, v2
        a2 = a2 or require(game.ServerStorage.PlayerStatManager).GetStats(a1)

        if not a2 then
            u3 = true
            return
        end

        local Groups = a2.Groups or {}
        local v3 = {}

        for k, v in pairs(u0) do
            v1 = false

            for i, i2 in ipairs(Groups) do
                if i2 == v.ID then
                    v1 = true
                    break
                end
            end

            v2 = a1:IsInGroup(v.ID)

            if v2 then
                table.insert(v3, v.ID)
            end

            u2 = u2 or v1 ~= v2
        end

        a2.Groups = v3
        require(game.ServerStorage.PlayerTools).CacheResetStat(a1, "Groups")
    end)

    if u3 then
        return false
    end

    if success then
        v1 = a2
        return u2, v1
    end

    v1 = a2

    return false, v1
end

function u3.Get(a1) -- Line: 49; upvalues: u0 (val)
    return u0[a1]
end

function u3.PlayerIsIn(a1, a2) -- Line: 53; upvalues: u3 (val)
    local v1 = u3.Get(a1)

    if not v1 then
        return false
    end

    local Groups = a2.Groups

    if not Groups then
        a2.Groups = {}
    end

    for i, v in ipairs(Groups) do
        if v == v1.ID then
            return true
        end
    end

    return false
end

function u3.ValidateAllPlayers() -- Line: 71; upvalues: u3 (val)
    local v1, v2

    for i, v in ipairs((game:GetService("Players"):GetPlayers())) do
        v1, v2 = u3.Validate(v)

        if v1 then
            require(game.ServerStorage.PlayerTools).CacheReset(v, v2)
        end
    end
end

return u3