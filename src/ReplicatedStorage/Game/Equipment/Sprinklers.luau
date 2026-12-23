--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Equipment.Sprinklers
-- Decompile time: 0.64 ms

local v1
local u125 = {
    ["Basic Sprinkler"] = {
        Cost = 1111111,
        Count = 1,
        Radius = 7,
        ActivationDelay = 6,
        Rate = 5,
        Power = 7,
        Requirements = {{Type = "Earn Badges", Amount = 10, Tier = 1}},
        Description = "When planted in the ground, causes nearby flowers to regrow faster!",
    },
    ["Silver Soakers"] = {
        Cost = 22222222,
        Count = 2,
        Radius = 7,
        ActivationDelay = 5,
        Rate = 4.5,
        Power = 7,
        Requirements = {{Type = "Earn Badges", Amount = 10, Tier = 2}},
        Description = "Two sprinklers which fire faster!",
    },
    ["Golden Gushers"] = {
        Cost = 333333333,
        Count = 3,
        Radius = 8,
        ActivationDelay = 5,
        Rate = 4.5,
        Power = 8,
        Requirements = {{Type = "Earn Badges", Amount = 10, Tier = 3}},
        Description = "Three gorgeous sprinklers with enormous range.",
    },
    ["Diamond Drenchers"] = {
        Cost = 4444444444,
        Count = 4,
        ActivationDelay = 4,
        Radius = 8,
        Rate = 4,
        Power = 9,
        Requirements = {{Type = "Earn Badges", Amount = 10, Tier = 4}},
        Description = "Four enhanced sprinklers made of durable artificial diamond!",
    },
    ["The Supreme Saturator"] = {
        Cost = 55555555555,
        Count = 5,
        ActivationDelay = 3,
        Radius = 25,
        Rate = 1,
        Power = 10,
        Requirements = {{Type = "Earn Badges", Amount = 10, Tier = 5}},
        Description = "The ultimate sprinkler. Nobody knows how it works or where it came from.",
    },
}
local v2 = {}
local Models = script:FindFirstChild("Models")

for k, v in pairs(u125) do
    v.Name = k
    v1 = Models and Models:FindFirstChild(k)
    v.Model = v1

    if not v.Model and Models then
        v.Model = Models:FindFirstChild("Basic Sprinkler")
    end

    v1 = "Count: "
        .. v.Count
            .. "\nRadius: "
                .. v.Radius
                    .. "\nPower: "
                        .. v.Power
                            .. "\nRate: "
                                .. v.Rate .. " Seconds\nSetup: " .. v.ActivationDelay .. " Seconds"

    if v.Description then
        v1 = v.Description .. "\n\n" .. v1
    end

    v.Description = v1
end

function v2.Exists(a1) -- Line: 101; upvalues: u125 (val)
    return u125[a1] ~= nil
end

function v2.Get(a1) -- Line: 105; upvalues: u125 (val)
    return u125[a1]
end

function v2.GetStat(a1, a2) -- Line: 109; upvalues: u125 (val)
    local v1 = u125[a1]

    if v1 then
        return v1[a2]
    end

    return nil
end

return v2