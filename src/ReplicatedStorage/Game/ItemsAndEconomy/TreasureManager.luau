--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.ItemsAndEconomy.TreasureManager
-- Decompile time: 0.68 ms

local v1 = {}
local IsReleaseGame = if workspace.ServerType ~= "Release" then
    require(game.ReplicatedFirst.PlaceInfo).IsReleaseGame
else
    true

function v1.StoreID(a1, a2) -- Line: 3
    local PlayerStatManager = require(game.ServerStorage.PlayerStatManager)
    local v1 = PlayerStatManager.GetStat(a1, "Treasures")

    if not v1 then
        PlayerStatManager:SetStat(
            a1,
            "Treasures",
            {}
        )
    end

    for i, v in ipairs(v1) do
        if v == a2 then
            return false
        end
    end

    table.insert(v1, a2)

    return true
end

function v1.ServerInit() -- Line: 18; upvalues: IsReleaseGame (val)
    local Value, v1, v2
    local Collectibles = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("Collectibles"))
    local Treasures = game.Workspace:WaitForChild("Treasures")

    for i, v in ipairs((Treasures:GetChildren())) do
        if not IsReleaseGame or not v:FindFirstChild("DebugSafeguard") then
            Value = if v:FindFirstChild("ItemAmount") then v.ItemAmount.Value else 1
            v2 = {
                Category = v.ItemCategory.Value,
                Type = v.ItemType.Value,
                Amount = Value,
                TreasureID = v.Name,
            }

            if v:FindFirstChild("IgnoreCap") and v.IgnoreCap.Value then
                v2.IgnoreCap = true
            end

            v1 = v:FindFirstChild("CollectMsg")

            if v1 then
                v2.GiveMsg = v1.Value
            end

            Collectibles.Make({
                Pos = v.Position,
                AttachToFlowerTop = false,
                Permanent = true,
                RespawnDelay = 4,
                Sparkles = true,
                IsTreasure = true,
                Sound = script.CollectSound,
                Color = script.CoinColor.Value,
                Item = v2,
            })

            v.Transparency = 1
        end
    end

    Treasures:Destroy()
end

return v1