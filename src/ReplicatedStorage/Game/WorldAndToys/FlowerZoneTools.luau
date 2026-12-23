--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.WorldAndToys.FlowerZoneTools
-- Decompile time: 0.58 ms

local ID, v1
local Children = game.Workspace:WaitForChild("FlowerZones"):GetChildren()
local u53 = {}
local u55 = {}
local v2 = {}

for i, v in ipairs(Children) do
    v1 = {}
    ID = v:FindFirstChild("ID")

    if not ID then
        error("no id ref for flower zone " .. tostring(v.Name))
    end

    v1.Name = v.Name
    v1.ID = ID.Value
    u53[v1.Name] = v1
    u55[v1.ID] = v1
end

function v2.GetZone(a1) -- Line: 18; upvalues: u53 (val)
    return u53[a1]
end

function v2.GetByID(a1) -- Line: 22; upvalues: u55 (val)
    return u55[a1]
end

function v2.GetZones() -- Line: 26; upvalues: u53 (val)
    return u53
end

function v2.GetZonesByIDs() -- Line: 30; upvalues: u55 (val)
    return u55
end

function v2.ZoneNameToID(a1) -- Line: 34; upvalues: u53 (val)
    local v1 = u53[a1]

    if not v1 then
        error("trying to get id for inexistant zone " .. tostring(a1))
    end

    return v1.ID
end

function v2.ZoneIDToName(a1) -- Line: 42; upvalues: u55 (val)
    local v1 = u55[a1]

    if not v1 then
        error("trying to get name for inexistant zone id " .. tostring(a1))
    end

    return v1.Name
end

return v2