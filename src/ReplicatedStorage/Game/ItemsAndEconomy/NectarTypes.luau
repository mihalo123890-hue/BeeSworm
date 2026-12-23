--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.ItemsAndEconomy.NectarTypes
-- Decompile time: 1.22 ms

local v1
local u276 = {}
u276.Refreshing = {
    Icon = nil,
    Color = Color3.fromRGB(172, 255, 167),
    Mods = {
        {
            Type = "PollenValue",
            MinValue = 1.01,
            MaxValue = 1.05,
            ScalingPower = 0.7,
            Op = "Mul",
        },
        {
            Type = "BaseProductionRate",
            MinValue = 1.2,
            MaxValue = 2,
            ScalingPower = 0.7,
            Op = "Mul",
            Params = {Color = "Blue"},
        },
        {
            Type = "PollenBonus",
            MinValue = 1.1,
            MaxValue = 1.5,
            ScalingPower = 0.7,
            Op = "Mul",
            Params = {Color = "Red"},
        },
        {
            Type = "PollenPreserved",
            MinValue = 0.95,
            MaxValue = 0.8,
            ScalingPower = 0.7,
            Op = "Mul",
        },
    },
    Fields = {"Blue Flower Field", "Strawberry Field", "Coconut Field"},
}
u276.Invigorating = {
    Icon = nil,
    Color = Color3.fromRGB(255, 128, 116),
    Mods = {
        {
            Type = "PollenValue",
            MinValue = 1.01,
            MaxValue = 1.05,
            ScalingPower = 0.7,
            Op = "Mul",
        },
        {
            Type = "BaseProductionRate",
            MinValue = 1.1,
            MaxValue = 1.5,
            ScalingPower = 0.7,
            Op = "Mul",
        },
        {
            Type = "PollenBonus",
            MinValue = 1.1,
            MaxValue = 1.5,
            ScalingPower = 0.7,
            Op = "Mul",
            Params = {Color = "Red"},
        },
        {
            Type = "BeeAttackMultiplier",
            MinValue = 1.02,
            MaxValue = 1.1,
            ScalingPower = 0.7,
            Op = "Mul",
        },
    },
    Fields = {"Clover Field", "Cactus Field", "Mountain Top Field", "Pepper Patch", "Ant Field"},
}
u276.Motivating = {
    Icon = nil,
    Color = Color3.fromRGB(210, 178, 255),
    Mods = {
        {
            Type = "PollenValue",
            MinValue = 1.01,
            MaxValue = 1.05,
            ScalingPower = 0.7,
            Op = "Mul",
        },
        {
            Type = "BaseProductionRate",
            MinValue = 1.1,
            MaxValue = 1.5,
            ScalingPower = 0.7,
            Op = "Mul",
        },
        {
            Type = "PollenBonus",
            MinValue = 1.1,
            MaxValue = 1.5,
            ScalingPower = 0.7,
            Op = "Mul",
            Params = {Color = "Blue"},
        },
        {
            Type = "BeeAbilityRate",
            MinValue = 0.01,
            MaxValue = 0.05,
            ScalingPower = 0.7,
            Op = "Add",
        },
    },
    Fields = {"Mushroom Field", "Spider Field", "Stump Field", "Rose Field"},
}
u276.Satisfying = {
    Icon = nil,
    Color = Color3.fromRGB(255, 217, 238),
    Mods = {
        {
            Type = "PollenValue",
            MinValue = 1.01,
            MaxValue = 1.05,
            ScalingPower = 0.7,
            Op = "Mul",
        },
        {
            Type = "BaseProductionRate",
            MinValue = 1.2,
            MaxValue = 2,
            ScalingPower = 0.7,
            Op = "Mul",
            Params = {Color = "Red"},
        },
        {
            Type = "PollenBonus",
            MinValue = 1.2,
            MaxValue = 2,
            ScalingPower = 0.7,
            Op = "Mul",
            Params = {Color = "White"},
        },
        {
            Type = "HoneyAtHive",
            MinValue = 1.05,
            MaxValue = 1.5,
            ScalingPower = 0.7,
            Op = "Mul",
        },
    },
    Fields = {"Sunflower Field", "Pineapple Patch", "Pumpkin Patch"},
}
u276.Comforting = {
    Icon = nil,
    Color = Color3.fromRGB(180, 225, 255),
    Mods = {
        {
            Type = "PollenValue",
            MinValue = 1.01,
            MaxValue = 1.05,
            ScalingPower = 0.7,
            Op = "Mul",
        },
        {
            Type = "BaseProductionRate",
            MinValue = 1.2,
            MaxValue = 2,
            ScalingPower = 0.7,
            Op = "Mul",
            Params = {Color = "Colorless"},
        },
        {
            Type = "PollenBonus",
            MinValue = 1.1,
            MaxValue = 1.5,
            ScalingPower = 0.7,
            Op = "Mul",
            Params = {Color = "Blue"},
        },
        {
            Type = "ConversionAtHive",
            MinValue = 1.1,
            MaxValue = 2,
            ScalingPower = 0.7,
            Op = "Mul",
        },
    },
    Fields = {"Dandelion Field", "Bamboo Field", "Pine Tree Forest", "Hub Field"},
}
local u262 = {}
local u268 = {}
local v2 = {}

for k, v in pairs(u276) do
    v.Name = k
    v1 = script:FindFirstChild(k)
    v.Icon = v1 and v1.Texture or "rbxassetid://1471846464"

    table.insert(u262, v)
    table.insert(u268, k)
end

local u216 = {}

local function gameplayAmount41(a1, a2) -- Line: 241; upvalues: u216 (val)
    local v1
    a2.Name = a1

    for i, v in ipairs(a2.Fields) do
        v1 = u216[v]

        if not v1 then
            u216[v] = {}
        end

        table.insert(v1, v2)
    end
end

for k2, i in pairs(u276) do
    gameplayAmount41(k2, i)
end

function v2.GetTypes() -- Line: 256; upvalues: u276 (val)
    return u276
end

function v2.GetType(a1) -- Line: 260; upvalues: u276 (val)
    return u276[a1]
end

function v2.GetRandomType() -- Line: 264; upvalues: u262 (val)
    return u262[math.random(#u262)]
end

function v2.GetRandomTypeName() -- Line: 268; upvalues: u268 (val)
    return u268[math.random(#u268)]
end

function v2.TypesForField(a1) -- Line: 272; upvalues: u216 (val)
    local v1 = u216[a1]

    if a1 then
        return v1
    end

    return nil
end

function v2.PickForField(a1) -- Line: 281; upvalues: u216 (val)
    local v1 = u216[a1]

    if not a1 then
        return "Refreshing"
    end

    return v1[math.random(#v1)]
end

return v2