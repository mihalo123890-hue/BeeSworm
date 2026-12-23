--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Shared.Core.StatModHeap
-- Decompile time: 2.62 ms

local u0 = {}
u0.__index = u0

function u0.new(a1) -- Line: 3; upvalues: u0 (val)
    local v1 = a1 or {}
    local v2 = {}
    local IsTransient = v1.IsTransient or v1.Transient
    v2.IsTransient = IsTransient
    local Src = v1.Src or v1.Source
    v2.Src = Src
    v2.Dur = v1.Dur
    v2.BuffName = v1.BuffName
    v2.SortOnAdd = v1.SortOnAdd
    v2.ModSortFunction = nil
    v2.Modifiers = {}

    setmetatable(v2, u0)

    return v2
end

local function statState1(a1, a2) -- Line: 19
    local v1, v2

    if a1.Type ~= a2.Type or a1.Op ~= a2.Op then
        return false
    end

    if a1.Params ~= nil ~= (a2.Params ~= nil) then
        return false
    end

    if not v1 and not v2 then
        return true
    end

    v2 = 0

    for k, v in pairs(a1.Params) do
        v2 = v2 + 1

        if a2.Params[k] ~= v then
            return false
        end
    end

    v1 = 0

    for k2, i in pairs(a2.Params) do
        v1 = v1 + 1
    end

    return v1 == v2
end

function u0:GetExistingModifier(a2) -- Line: 47; upvalues: statState1 (val)
    for i, v in ipairs(self.Modifiers) do
        if statState1(a2, v) then
            return v
        end
    end

    return nil
end

function u0:Add(a2, a3) -- Line: 56
    if a2.Type == nil then
        for k2, i in pairs(a2) do
            self:Add(i)
        end

        return
    end

    local ExistingModifier = self:GetExistingModifier(a2)

    if not ExistingModifier then
        local v1 = {Transient = self.IsTransient, Src = a3 or self.Src}

        for k, v in pairs(a2) do
            v1[k] = v
        end

        table.insert(self.Modifiers, v1)

        return
    end

    if ExistingModifier.Op == "Add" then
        ExistingModifier.Value = ExistingModifier.Value + a2.Value
        return
    end

    if ExistingModifier.Op ~= "Mul" then
        return
    end

    ExistingModifier.Value = ExistingModifier.Value + (a2.Value - 1)
end

function u0:CloneModifiers() -- Line: 84
    local v1
    local v2 = table.create(#self.Modifiers)
    local v3 = os.time()

    for i, v in ipairs(self.Modifiers) do
        v1 = {}

        for k, i2 in pairs(v) do
            v1[k] = i2
        end

        v1.Start = v3
        v1.Dur = v4.Dur
        v1.Transient = v4.IsTransient
        v1.Src = v4.Src
        v2[i] = v1
    end

    return v2
end

function u0:RemoveFromPlayer(a2) -- Line: 100
    if not require(game.ServerStorage.PlayerTools).GetStats(a2) or not self.Src then
        return false
    end

    local StatModManager = require(game.ServerStorage.StatModManager)
    StatModManager.FlagForRemovalBySource(a2, self.Src)
    StatModManager.UpdatePlayer(a2)

    return true
end

function u0.ApplyToPlayer(a1, a2) -- Line: 112
    if require(game.ServerStorage.PlayerTools).GetStats(a2) then
        a1:RemoveFromPlayer(a2)

        local StatModManager = require(game.ServerStorage.StatModManager)

        for i, v in ipairs((a1:CloneModifiers())) do
            StatModManager.Apply(a2, v)
        end
    end
end

function u0.ApplyAsBuff(a1, a2, a3, a4) -- Line: 122
    print("apply as BUFF")

    if require(game.ServerStorage.PlayerTools).GetStats(a2) then
        local BuffName = a3 or a1.BuffName
        local Buffs = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("Buffs"))

        Buffs.RemoveByName(BuffName, a2, nil, true)
        print("remove buff by name", BuffName)
        a1:SortModifiers()

        local v1 = a1:CloneModifiers()
        Buffs.Get(BuffName)

        if a4 then
            v1[1].VisualCombo = a4
        end

        print("applying buff with mods[1]", v1[1])
        Buffs.Apply(BuffName, a2, v1)
    end
end

function u0:SortModifiers() -- Line: 139; upvalues: u0 (val)
    table.sort(self.Modifiers, self.ModSortFunction or u0.StandardModSort)
end

function u0.GetDesc(a1, a2) -- Line: 144; upvalues: u0 (val)
    local v1
    local StatModifiers = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("StatModifiers"))
    local v2 = {}

    for k, v in pairs(a1.Modifiers) do
        table.insert(v2, v)
    end

    if not a1.SortOnAdd then
        table.sort(v2, a1.ModSortFunction or u0.StandardModSort)
    end

    local v3 = #v2

    if a2 ~= nil then
        v3 = math.max(0, (math.min(math.floor((tonumber(a2)) or v3), v3)))
    end

    local v4 = {}

    for i = 1, v3 do
        v1 = StatModifiers.Description(v2[i], nil, 10000)

        if v1 and v1 ~= "nil" then
            table.insert(v4, v1)
        end
    end

    if v3 < #v2 then
        table.insert(v4, (string.format("+%d more effects", #v2 - v3)))
    end

    return table.concat(v4, "\n")
end

local u11 = {
    ContainerSpace = 1,
    BaseProductionRate = 3,
    ConversionAtHive = 3.1,
    ContainerSpaceMultiplier = 4,
    PollenBonus = 6,
    PollenValue = 8.5,
    HoneyAtHive = 9,
    CriticalChance = 9.1,
    SuperCritChance = 9.2,
    CriticalPower = 9.3,
    SuperCritPower = 9.4,
    HoneyFromTokens = 15,
    MobLootMultiplier = 15.1,
    AbilityTokenLifespan = 18,
    BeeAttackMultiplier = 24,
    BeeMovespeedMultiplier = 21,
    DodgeChance = 27,
}
local u29 = {
    ["Bee Gather"] = 1,
    Tool = 1.01,
    ["Movement Collection"] = 1.05,
    Bomb = 1.06,
    ["Buzz Bomb"] = 1.07,
    ["Red Bomb"] = 1.08,
    ["Blue Bomb"] = 1.09,
    ["Bee Ability"] = 1.1,
    ["Duped Ability"] = 1.15,
    ["Event Bee Ability"] = 1.2,
    ["Colorless Bee Ability"] = 1.3,
    ["Red Bee Ability"] = 1.4,
    ["Blue Bee Ability"] = 1.5,
    ["Mark Ability"] = 1.6,
    Flame = 1.7,
    Bubble = 1.8,
    Scratch = 1.82,
    Tornado = 1.84,
    Fetch = 1.86,
}

local function statState7(a1) -- Line: 210; upvalues: u29 (val)
    local Params = a1.Params

    if not Params then
        return 0
    end

    if Params.Color then
        local v1 = {White = 0.1, Red = 0.2, Blue = 0.3}
        return v1[Params.Color] or 0.99
    end

    if Params.Tag then
        return 1 + (u29[Params.Tag] or 0.99)
    end

    if not Params.Zone then
        return 2
    end

    return nil
end

function u0.StandardModSort(a1, a2) -- Line: 229; upvalues: u11 (val), statState7 (val)
    local v1 = u11[a1.Type] or 1000
    local v2 = u11[a2.Type] or 1000

    if v1 ~= v2 then
        return v1 < v2
    end

    if a1.Type ~= "PollenBonus" and a1.Type ~= "ContainerSpaceMultiplier" then
        return (tostring(a1)) < tostring(a2)
    end

    local v3 = statState7(a1)
    local v4 = statState7(a2)

    if v3 == nil and v4 == nil then
        return a1.Params.Zone < a2.Params.Zone
    end

    return (v3 or 1000) < (v4 or 1000)
end

return u0