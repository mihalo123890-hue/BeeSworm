--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Equipment.Parachutes
-- Decompile time: 0.77 ms

local u0 = {}
local u1 = {
    Parachute = {
        Speed = 30,
        Float = -14,
        Description = "A parachute you can use to glide down the mountain and reach new places! Press jump while in the air to open.",
        Cost = 500000,
    },
    Glider = {
        Speed = 70,
        Float = -24,
        Description = "Floats much faster than the Parachute, allowing you to fly through the sky!  Press jump while in the air to open.",
        Cost = 5000000,
    },
}
local ParachuteModels = ((game:GetService("ReplicatedStorage")):WaitForChild("Assets")):WaitForChild("ParachuteModels")

for k, v in pairs(u1) do
    v.Model = ParachuteModels[k]:Clone()
end

function u0.Get(a1) -- Line: 23; upvalues: u1 (val)
    return u1[a1]
end

function u0.GetStat(a1, a2) -- Line: 27; upvalues: u1 (val)
    local v1 = u1[a1]

    if v1 then
        return v1[a2]
    end

    return nil
end

function u0.Exists(a1) -- Line: 36; upvalues: u1 (val)
    return u1[a1] ~= nil
end

function u0.Make(a1) -- Line: 40; upvalues: u0 (val)
    local v1 = u0.GetStat(a1, "Model")

    if v1 then
        return v1:Clone()
    end

    return nil
end

function u0.SyncStats(a1) -- Line: 49; upvalues: u0 (val)
    local v1
    local Parachutes = a1.Parachutes

    if not Parachutes then
        v1 = {}
    else
        for i, v in ipairs(Parachutes) do
            if u0.Exists(v) then
                table.insert(
                    {},
                    v
                )
            end
        end
    end

    a1.Parachutes = v1
    local EquippedParachute = a1.EquippedParachute

    if EquippedParachute == nil or not u0.Exists(EquippedParachute) then
        a1.EquippedParachute = "None"
    end
end

function u0.SpawnLocalController() -- Line: 69
end

return u0