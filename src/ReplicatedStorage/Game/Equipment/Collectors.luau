--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Equipment.Collectors
-- Decompile time: 4.77 ms

local collector3
local u0 = {}

require(game.ReplicatedFirst.PlaceInfo)

local u6 = {
    Scooper = {
        Description = "Collects 2 pollen from 2 patches in front of you in 0.8 seconds.",
        Cost = 0,
        Cooldown = 0.8,
        Stamp = "Scooper",
        Power = 2,
    },
    Rake = {
        Description = "Collects 2 pollen from 3 patches in front of you in 0.7 seconds.",
        Cost = 800,
        Cooldown = 0.7,
        Stamp = "Rake",
        Power = 2,
    },
    Clippers = {
        Description = "Collects 9 pollen from the patch in front of you in 0.6 seconds.",
        Cost = 2200,
        Cooldown = 0.6,
        Stamp = "Clippers",
        Power = 9,
    },
    Magnet = {
        Description = "Collects 2 pollen from 9 surrounding patches in 0.8 seconds.",
        Cost = 5500,
        Cooldown = 0.8,
        Stamp = "Magnet",
        Power = 2,
    },
    Vacuum = {
        Description = "Collects 2 pollen from 13 surrounding patches in 0.8 second.",
        Cost = 14000,
        Cooldown = 0.8,
        Stamp = "Vacuum",
        Power = 2,
    },
    ["Super-Scooper"] = {
        Description = "Collects 4 pollen from the 5 patches in front of you in 0.5 seconds.",
        Cost = 40000,
        Cooldown = 0.5,
        Stamp = "Super-Scooper",
        Power = 4,
        StickerFieldChances = {All = 12, ["Hub Field"] = 4, ["Clover Field"] = 2},
    },
    Pulsar = {
        Description = "Collects 2 pollen from 29 surrounding patches in 1 second.",
        Cost = 125000,
        Cooldown = 1,
        Stamp = "Pulsar",
        Power = 2,
    },
    ["Electro-Magnet"] = {
        Description = "Collects 4 pollen from 9 surrounding patches in 0.5 seconds.",
        Cost = 300000,
        Cooldown = 0.5,
        Stamp = "Electro-Magnet",
        Power = 4,
    },
    Scissors = {
        Description = "Collects ALL pollen from patch in front of you in 0.5 seconds.",
        Cost = 850000,
        Cooldown = 0.5,
        Stamp = "Scissors",
        Power = 1000,
    },
    ["Honey Dipper"] = {
        Description = "Collects 2 pollen from 49 surrounding patches in 0.9 seconds.",
        Cost = 1500000,
        Cooldown = 0.9,
        Stamp = "Honey Dipper",
        Power = 2,
    },
}
u6.Scythe = {
    Description = "Collects 7 pollen from a line 7 patches in 0.47 seconds. Collects x2 from Red flowers. Every 20th swing spawns a Flame.",
    Cost = 3500000,
    Cooldown = 0.47,
    Stamp = "Scythe",
    Powers = {Red = 14, White = 7, Blue = 7},
    CycleEffects = {
        {
            20,
            function(a1) -- Line: 92
                local v1 = require(game.ServerStorage.PlayerTools).GetCFrame(a1)

                if v1 then
                    local v2 = {
                        Type = "FlameSpire",
                        Player = a1,
                        Pos = v1.Position + Vector3.new(0, -2, 0) + v1.LookVector * 10,
                        Volume = 0.5,
                    }
                    require(game.ServerStorage.GameEffectsServer).Run(v2)
                end
            end,
        },
    },
}
u6["Bubble Wand"] = {
    Description = "Collects 6 pollen from 16 patches in 0.8 seconds. Collects x2 from Blue flowers. Every 10th swing spawns a Bubble somewhere on the field.",
    Cost = 3500000,
    Cooldown = 0.8,
    Stamp = "Bubble Wand",
    Powers = {Red = 6, White = 6, Blue = 12},
    CycleEffects = {
        {
            10,
            function(a1) -- Line: 118
                local v1 = require(game.ServerStorage.PlayerTools).PlayerToFlowerZone(a1)
                local v2 = v1
                    and require(game.ServerStorage.FlowerRegistry).GetZoneData(v1)
                local Flowers = v2 and v2.Flowers

                if Flowers and #Flowers > 0 then
                    v2 = Flowers[math.random(1, #Flowers)]
                    ;(require(game.ServerStorage.GameEffectsServer)).Run({
                        Type = "Bubble",
                        Player = a1,
                        Pos = v2.Position + Vector3.new(0, v2.Size.Y / 2 + 2.2, 0),
                        Zone = v1,
                    })
                end
            end,
        },
    },
}
u6["Sticker-Seeker"] = {
    Description = "Collects 10 pollen from 13 patches in 1 second. Has a chance to find Stickers in fields, and unlocks the Sticker-Seeker quests!",
    Cost = 7000000,
    Ingredients = {{"Glue", 1}, {"Oil", 1}, {"SoftWax", 5}, {"Neonberry", 5}, {"Micro-Converter", 10}},
    Cooldown = 1,
    Stamp = "Sticker-Seeker",
    LookDirProjection = 10,
    Powers = {Red = 10, White = 10, Blue = 10},
    OnClientEquip = function() -- Line: 153
        print("sticker-seeker equip: Show seeker stickers")
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Cosmetics")):WaitForChild("Stickers").HiddenStickers).ShowSeekerStickers()
    end,
    OnClientUnequip = function() -- Line: 157
        print("sticker-seeker unequip: Hide seeker stickers")
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Cosmetics")):WaitForChild("Stickers").HiddenStickers).HideSeekerStickers()
    end,
}
u6["Golden Rake"] = {
    Description = "Collects 7 pollen from 4 lines of 4 patches in 0.75 seconds.\n\nEvery 5th scoop is supercharged to reach farther and collect more!",
    Cost = 20000000,
    Cooldown = 0.75,
    Stamp = "Golden Rake",
    Power = 7,
    RunCycleEffectsWithoutHits = true,
    CycleEffects = {
        {
            5,
            function(a1, a2, a3, a4) -- Line: 171
                local ToolCFrame = a4 and a4.ToolCFrame
                local PlayerRun = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("GameEffectsClient")).PlayerRun
                local v1 = {
                    Type = "GoldenRakeAbility",
                    Pos = ToolCFrame and ToolCFrame.Position or a3,
                    CFrame = ToolCFrame,
                }
                v1.CanCollect = a4 and a4.HasFlowerHits == true

                PlayerRun(a1, v1)
            end,
        },
    },
}
u6["Spark Staff"] = {
    Description = "Collects ALL pollen from the 3 tallest nearby flowers in 0.5 seconds and increases it by 20%.",
    Cost = 60000000,
    Cooldown = 0.5,
    Stamp = "Point",
    Power = 0,
    RunCycleEffectsWithoutHits = true,
    RequireValidFieldForCycleEffect = true,
    Multipliers = {Red = 1.2, Blue = 1.2, White = 1.2},
    CycleEffects = {
        {
            1,
            function(a1) -- Line: 198
                (require(((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("GameEffectsClient")))).PlayerRun(
                    a1,
                    {Type = "SparkStaffAbility"}
                )
            end,
        },
    },
}
u6["Porcelain Dipper"] = {
    Description = "Collects 3 pollen from 49 patches in 0.7s, increasing white pollen by 50%.\n\nEvery 10th scoop summons a pillar of light that collects massive pollen!",
    Cost = 150000000,
    Cooldown = 0.7,
    Stamp = "Porcelain Dipper",
    Powers = {Red = 3, White = 3, Blue = 3},
    Multipliers = {Red = 1, Blue = 1, White = 1.5},
    RunCycleEffectsWithoutHits = true,
    CycleEffects = {
        {
            10,
            function(a1, a2, a3, a4) -- Line: 223
                local ToolCFrame = a4 and a4.ToolCFrame
                local PlayerRun = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("GameEffectsClient")).PlayerRun
                local v1 = {
                    Type = "PorcelainDipperAbility",
                    Pos = ToolCFrame and ToolCFrame.Position or a3,
                }
                v1.CanCollect = a4 and a4.HasFlowerHits == true

                PlayerRun(a1, v1)
            end,
        },
    },
}
u6["Petal Wand"] = {
    Description = "Collects 6 pollen from 37 patches in 0.7s and boosts it by 100%.\n\nEvery 3rd swing fires a Petal Shuriken that causes bees to instantly convert pollen!",
    Cost = 1500000000,
    Ingredients = {{"SpiritPetal", 1}, {"StarJelly", 10}, {"Glitter", 25}, {"Enzymes", 75}},
    Cooldown = 0.7,
    Stamp = "Petal Wand",
    Powers = {Red = 6, White = 6, Blue = 6},
    Multipliers = {Red = 2, Blue = 2, White = 2},
    RunCycleEffectsWithoutHits = true,
    CycleEffects = {
        {
            3,
            function(a1, a2, a3) -- Line: 257
                (require(((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("GameEffectsClient")))).PlayerRun(
                    a1,
                    {Type = "PetalShuriken", Pos = a3}
                )
            end,
        },
    },
}
u6.Gummyballer = {
    Description = "Conjures up a delectable arsenal of gummy wrecking balls. Bombard Marks and Honey Tokens for massive gooey gains.",
    Cost = 10000000000000,
    Ingredients = {
        {"Glue", 1500},
        {"Gumdrops", 2000},
        {"CausticWax", 50},
        {"SuperSmoothie", 50},
        {"Turpentine", 5},
        {"SatisfyingVial", 3},
    },
    BuffsToRemoveOnUnequip = {"Gummyball", "Gummyball Combo"},
    BuffsToRemoveOnEquip = {"Tide Blessing"},
    Cooldown = 1,
    Stamp = "Gummyballer",
    LookDirProjection = 8,
    Powers = {Red = 9, White = 9, Blue = 9},
    Multipliers = {Red = 2.5, Blue = 2.5, White = 2.5},
    RunCycleEffectsWithoutHits = true,
    CycleEffects = {
        {
            1,
            function(a1, a2, a3) -- Line: 294
                require(game.ServerStorage.AbilityUtils.Gummyballer).HandleSwing(a1, a2, a3)
            end,
        },
    },
}
u6["Dark Scythe"] = {
    Description = "Harvest flames to unlock their Dark potential. Tend a violent field of violet fire to enhance your Super-Crit power and Red Ability Conversion.",
    Cost = 2500000000000,
    Ingredients = {
        {"RedExtract", 1500},
        {"Stinger", 150},
        {"HardWax", 100},
        {"CausticWax", 50},
        {"SuperSmoothie", 50},
        {"InvigoratingVial", 3},
    },
    BuffsToRemoveOnUnequip = {"Dark Heat"},
    BuffsToRemoveOnEquip = {"Tide Blessing"},
    Cooldown = 0.5,
    RunCycleEffectsWithoutHits = true,
    Stamp = "Dark Scythe",
    LookDirProjection = 8,
    Powers = {Red = 13, White = 13, Blue = 13},
    Multipliers = {Red = 1, Blue = 1, White = 1},
    CycleEffects = {
        {
            1,
            function(a1, a2, a3) -- Line: 328
                (require(game.ServerStorage.GameEffectsServer)).Run({Type = "DarkScytheAbility", Player = a1, Flower = a2, GatherPos = a3})
            end,
        },
    },
}
u6["Tide Popper"] = {
    Description = "Pierce through flowers and bubbles with torrential waves. Ramps up the more you pop, then unleashes tidal waves in a violent surge. Splash Balloons with tall waves to earn Tide Blessing.",
    Cost = 2500000000000,
    Ingredients = {
        {"BlueExtract", 1500},
        {"Stinger", 150},
        {"TropicalDrink", 150},
        {"SwirledWax", 75},
        {"SuperSmoothie", 50},
        {"ComfortingVial", 3},
    },
    BuffsToRemoveOnUnequip = {"Tidal Surge", "Tide Power", "Tide Blessing"},
    Cooldown = 1,
    Stamp = "Tide Popper",
    Powers = {Red = 5, White = 6, Blue = 10},
    Multipliers = {Red = 1, White = 1, Blue = 1.25},
    CycleEffects = {
        {
            1,
            function(a1, a2) -- Line: 364
                require(game.ServerStorage.AbilityUtils.Aquapopper).Swing(a1)
            end,
        },
    },
}

local function getHoneyHammerAbilityPosition(a1, a2) -- Line: 371
    local ToolCFrame = a2 and a2.ToolCFrame

    if typeof(ToolCFrame) ~= "CFrame" then
        return a1
    end

    local LookVector = ToolCFrame.LookVector
    local v1 = Vector3.new(LookVector.X, 0, LookVector.Z)

    if v1.Magnitude < 0.01 then
        return a1
    end

    return ToolCFrame.Position + v1.Unit * 8
end

u6["Honey Hammer"] = {
    Description = "Harnesses the Dark Scythe, Gummyballer, and Tide Popper in one tool. Sweeps flames and bubbles, charges and launches gummyballs, builds tidal power, and unleashes a massive Honey Hammer slam every 6th scoop.",
    Cost = (1 / 0),
    Restricted = true,
    BuffsToRemoveOnUnequip = {"Dark Heat", "Gummyball", "Gummyball Combo", "Tidal Surge", "Tide Power", "Tide Blessing"},
    Cooldown = 1,
    RunCycleEffectsWithoutHits = true,
    Stamp = "Honey Hammer 1",
    Powers = {Red = 10, White = 10, Blue = 10},
    Multipliers = {Red = 1.25, Blue = 1.25, White = 1.25},
    CycleEffects = {
        {
            1,
            function(a1, a2, a3, a4) -- Line: 411
                local v1
                local Run = require(game.ServerStorage.GameEffectsServer).Run
                local v2 = {Type = "DarkScytheAbility", Player = a1, Flower = a2}
                local ToolCFrame = a4 and a4.ToolCFrame

                if typeof(ToolCFrame) == "CFrame" then
                    local LookVector = ToolCFrame.LookVector
                    local v3 = Vector3.new(LookVector.X, 0, LookVector.Z)
                    v1 = if not (v3.Magnitude < 0.01) then
                        ToolCFrame.Position + v3.Unit * 8
                    else
                        a3
                else
                    v1 = a3
                end

                v2.GatherPos = v1
                Run(v2)
            end,
        },
        {
            1,
            function(a1, a2, a3, a4) -- Line: 419
                local v1
                local HandleSwing = require(game.ServerStorage.AbilityUtils.Gummyballer).HandleSwing
                local ToolCFrame = a4 and a4.ToolCFrame

                if typeof(ToolCFrame) == "CFrame" then
                    local LookVector = ToolCFrame.LookVector
                    local v2 = Vector3.new(LookVector.X, 0, LookVector.Z)
                    v1 = if not (v2.Magnitude < 0.01) then
                        ToolCFrame.Position + v2.Unit * 8
                    else
                        a3
                else
                    v1 = a3
                end

                HandleSwing(a1, a2, v1)
            end,
        },
        {
            1,
            function(a1) -- Line: 426
                require(game.ServerStorage.AbilityUtils.Aquapopper).Swing(a1)
            end,
        },
        {
            6,
            function(a1, a2, a3, a4) -- Line: 429
                local ToolCFrame = a4 and a4.ToolCFrame
                ;(require(((game:GetService("ServerStorage")):WaitForChild("GameEffectsServer")))).Run({Type = "HoneyHammerEffect", Player = a1, Pos = a3, CFrame = ToolCFrame})
            end,
        },
    },
}
u6["Elite Scythe"] = {
    Description = "Collects 8 pollen from a line 8 patches in 0.45 seconds, greatly enhanced on red flowers.\n\nEvery 12th swing creates pillars of fire that collect pollen and damage enemies!",
    Cost = 3500000,
    Cooldown = 0.45,
    Stamp = "Line8",
    Powers = {Red = 2, White = 1, Blue = 1},
    Restricted = true,
    Multipliers = {Red = 0, Blue = 0, White = 0},
    CycleEffects = {
        {
            12,
            function(a1) -- Line: 458
            end,
        },
    },
}
u6["Bow Rake"] = {
    Description = "Collects 6 pollen from 4 lines of 8 patches in 0.7 seconds. Every 5th scoop reaches much farther.",
    Cost = 12000000,
    Cooldown = 0.7,
    Stamp = "Bow Rake",
    Power = 0,
    Restricted = true,
    CycleEffects = {
        {
            5,
            function(a1) -- Line: 470
            end,
        },
    },
}
u6["Momentum Magnet"] = {
    Description = "Collects 6 pollen from 9 surrounding patches in 0.5 seconds. Each scoop boosts pollen from collectors by 5% for 30 seconds.",
    Cost = 35000000,
    Cooldown = 0.7,
    Stamp = "Square3",
    Power = 0,
    Restricted = true,
    Multipliers = {Red = 2, Blue = 2, White = 2},
    CycleEffects = {
        {
            1,
            function(a1) -- Line: 486
            end,
        },
    },
}
u6.ClassicSword = {
    Description = "Collects 7 pollen from a line 7 patches in 0.47 seconds. Collects x2 from Red flowers. Every 20th swing spawns a Flame.",
    Cost = (1 / 0),
    Restricted = true,
    Cooldown = 0.7,
    Stamp = "Line6",
    Powers = {Red = 8, White = 8, Blue = 8},
}
u6.ClassicFirebrand = {
    Description = "Collects 7 pollen from a line 7 patches in 0.47 seconds. Collects x2 from Red flowers. Every 20th swing spawns a Flame.",
    Cost = (1 / 0),
    Restricted = true,
    Cooldown = 0.7,
    Stamp = "Line7",
    Powers = {Red = 12, White = 12, Blue = 12},
    Multipliers = {Red = 2, Blue = 2, White = 2},
}
u6.ClassicIllumina = {
    Description = "Collects 7 pollen from a line 7 patches in 0.47 seconds. Collects x2 from Red flowers. Every 20th swing spawns a Flame.",
    Cost = (1 / 0),
    Restricted = true,
    Cooldown = 0.7,
    Stamp = "Line7",
    Powers = {Red = 15, White = 15, Blue = 15},
    Multipliers = {Red = 3, Blue = 3, White = 3},
}

PhysicalProperties.new(0.01, 0, 0, 0, 0)

function collector3(a1) -- Line: 540; upvalues: collector3 (val)
    if a1:IsA("BasePart") then
        a1.Anchored = false
    end

    for i, v in ipairs(a1:GetChildren()) do
        collector3(v)
    end
end

function init() -- Line: 549; upvalues: u6 (val), collector3 (val)
    local BoolValue, CollectorItemFinder, Scooper, v1
    local CollectorModels = ((game:GetService("ReplicatedStorage")):WaitForChild("Assets")):WaitForChild("CollectorModels")

    for k, v in pairs(u6) do
        if v.Powers == nil then
            v1 = {Red = v.Power, White = v.Power, Blue = v.Power}
            v.Powers = v1
        end

        v1 = CollectorModels:FindFirstChild(k)

        if not v1 then
            Scooper = CollectorModels:FindFirstChild("Scooper")
            v1 = if not Scooper then Instance.new("Model") else Scooper:Clone()
            v1.Name = k
        end

        collector3(v1)

        BoolValue = Instance.new("BoolValue")
        BoolValue.Name = "NoMorph"
        BoolValue.Value = true
        BoolValue.Parent = v1

        v1.DescendantAdded:Connect(collector3)
        v1.DescendantRemoving:Connect(collector3)

        v.Model = v1

        if game:GetService("RunService"):IsServer() then
            CollectorItemFinder = game.ServerStorage:FindFirstChild("CollectorItemFinder")

            if CollectorItemFinder then
                require(CollectorItemFinder).AssignCycleEffect(k, v)
            end
        end
    end
end

init()

function u0.Get(a1) -- Line: 587; upvalues: u6 (val)
    return u6[a1]
end

function u0.GetStat(a1, a2) -- Line: 591; upvalues: u6 (val)
    local v1 = u6[a1]

    if v1 then
        return v1[a2]
    end

    return nil
end

function u0.Exists(a1) -- Line: 600; upvalues: u6 (val)
    return u6[a1] ~= nil
end

function u0.Make(a1) -- Line: 604; upvalues: u6 (val)
    local v1 = u6[a1]

    if v1 then
        return v1.Model:Clone()
    end

    return nil
end

function u0.SyncStats(a1) -- Line: 613; upvalues: u0 (val)
    local v1
    local Collectors = a1.Collectors

    if not Collectors then
        v1 = {"Scooper"}
    else
        for i, v in ipairs(Collectors) do
            if u0.Exists(v) then
                table.insert(
                    {},
                    v
                )
            end
        end
    end

    a1.Collectors = v1
    local EquippedCollector = a1.EquippedCollector

    if EquippedCollector == nil or not u0.Exists(EquippedCollector) then
        a1.EquippedCollector = "Scooper"
    end
end

return u0