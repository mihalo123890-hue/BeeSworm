--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.BeesAndHive.BeeTreatRewards
-- Decompile time: 1.62 ms

local v1 = {}
local u1 = {
    Shocked = {Neonberry = {{Reward = {Category = "Sticker", Type = "Shocked Hive Slot"}, Chance = 0.001}}},
    Looker = {Neonberry = {{Reward = {Category = "Sticker", Type = "Wobbly Looker Bee"}, Chance = 0.001}}},
    Stubborn = {Neonberry = {{Reward = {Category = "Sticker", Type = "Drooping Stubborn Bee"}, Chance = 0.001}}},
    Bumble = {Neonberry = {{Reward = {Category = "Sticker", Type = "Blob Bumble Bee"}, Chance = 0.001}}},
    Rascal = {Neonberry = {{Reward = {Category = "Sticker", Type = "Round Rascal Bee"}, Chance = 0.001}}},
    Vector = {Neonberry = {{Reward = {Category = "Sticker", Type = "4-Pronged Vector Bee"}, Chance = 0.0004}}},
    Diamond = {Neonberry = {{Reward = {Category = "Sticker", Type = "Diamond Diamond Bee"}, Chance = 0.0004}}},
    Tabby = {
        MoonCharm = {
            {
                Reward = {Category = "Sticker", Type = "Tabby From Behind"},
                MinChance = 1e-05,
                MaxChance = 0.0001,
                MaxChanceLvl = 25,
                MaxTabbyLove = true,
            },
        },
    },
    Basic = {
        Neonberry = {
            {
                Reward = {Category = "Sticker", Type = "Round Basic Bee"},
                MinChance = 4e-06,
                MaxChance = 4e-05,
                MaxChanceLvl = 25,
            },
        },
    },
    Bear = {
        StarTreat = {
            {
                Reward = {Category = "Sticker", Type = "Bear Bee Offer"},
                Gifted = true,
                Chance = 0.3333333333333333,
            },
        },
    },
}

function v1.Roll(a1, a2, a3, a4, a5) -- Line: 129; upvalues: u1 (val)
    if not a2 then
        warn("trying to roll treat reward for nil beeFile")
        return
    end

    local v1 = u1[a2.Type]

    if not v1 then
        return
    end

    local v2 = v1[a3]

    if v2 then
        local PlayerTools = require(game.ServerStorage.PlayerTools)

        local function tryGrantReward(a1_2)
            -- Line: 137
            -- upvalues: a5 (val), PlayerTools (val), a1 (val), a2 (val), a4 (ref)
            if a1_2.Gifted then
                require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeStats"))

                if not a5 then
                    return
                end
            end

            if a1_2.MaxTabbyLove and not (1000 <= (PlayerTools.CountBuffStacks(a1, "Tabby Love"))) then
                return
            end

            local Chance = a1_2.Chance

            if not Chance then
                local MinChance = a1_2.MinChance
                local MaxChance = a1_2.MaxChance
                local MaxChanceLvl = a1_2.MaxChanceLvl
                local v1 = math.clamp((a2.Lvl - 1) / (MaxChanceLvl - 1), 0, 1)
                Chance = MinChance + (MaxChance - MinChance) * v1
            end

            a4 = a4
                * (((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Config")):WaitForChild("StickerChanceMultiplier").Value

            if a4 and a4 > 1 then
                Chance = 1 - math.pow(1 - Chance, a4)
            end

            if math.random() < Chance then
                local v2 = {}

                for k, v in pairs(a1_2.Reward) do
                    v2[k] = v
                end

                v2.Source = "Bee Treat Reward"
                v2.VisibleSource = a2.Type .. " Bee"
                local v3 = "Oh! " .. a2.Type .. " Bee has something for you."

                if v2.Category == "Sticker" then
                    local Character = a1.Character and a1.Character:FindFirstChild("HumanoidRootPart")
                    require((game:GetService("ServerStorage")):WaitForChild("StickerDiscoveryService")).Spawn(
                        a1,
                        v2.Type,
                        {
                            EnforceSpread = false,
                            Pos = Character and Character.Position,
                            Source = v2.Source,
                            VisibleSource = v2.VisibleSource,
                            Message = v3,
                        }
                    )

                    return
                end

                PlayerTools.Alert(a1, v3, "RainbowWithSound")
                PlayerTools.GiveItem(a1, v2)
            end
        end

        for i, v in ipairs(v2) do
            tryGrantReward(v)
        end
    end
end

return v1