--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Cosmetics.CosmeticTypes
-- Decompile time: 1.46 ms

local Stickers = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Cosmetics")):WaitForChild("Stickers"))
local u19 = {}
u19.Sticker = {
    StickerIDOffset = 0,
    HasStickerPart = true,
    MassPeelable = true,
    NumReal = 0,
    Icon = "rbxassetid://15449227981",
    PlayerHasEquipped = function(a1, a2) -- Line: 9
    end,
}
u19["Hive Skin"] = {
    StickerIDOffset = Stickers.ID_OFFSET_HIVE_SKINS,
    LimitToOne = true,
    MassPeelable = false,
    HasStickerPart = false,
    NumReal = 0,
    Icon = "rbxassetid://15448476893",
    OnEquip = function(a1, a2) -- Line: 18
        require(game.ServerStorage.HoneycombManager).PlayerEquipSticker(a1, a2)
    end,
    OnUnequip = function(a1, a2) -- Line: 21
        require(game.ServerStorage.HoneycombManager).PlayerUnequipSticker(a1, a2)
    end,
    PlayerHasEquipped = function(a1, a2) -- Line: 24
        return a2:GetTypeDef().HiveSkinType == a1.EquippedHive
    end,
}
u19.Voucher = {
    StickerIDOffset = Stickers.ID_OFFSET_VOUCHER,
    HasStickerPart = true,
    MassPeelable = true,
    NumReal = 0,
    Icon = "rbxassetid://17153563625",
    PlayerHasEquipped = function(a1, a2) -- Line: 34
    end,
}
u19["Cub Skin"] = {
    StickerIDOffset = Stickers.ID_OFFSET_CUB_SKINS,
    LimitToOne = true,
    HasStickerPart = true,
    MassPeelable = false,
    NumReal = 0,
    Icon = "rbxassetid://15448473860",
    OnGive = function(a1, a2) -- Line: 43
        local CubSkinType = a2:GetTypeDef().CubSkinType

        if CubSkinType ~= "Black" then
            (require(game.ServerStorage.PlayerTools)).GiveItem(
                a1,
                {Category = "CubBuddy", Type = CubSkinType}
            )
        end
    end,
    OnTake = function(a1, a2) -- Line: 52
        local PlayerTools = require(game.ServerStorage.PlayerTools)
        local v1 = PlayerTools.GetStats(a1)

        if not v1
            or ((require(((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Cosmetics")):WaitForChild("Stickers")))).SearchPlayerStatsForType(v1, a2:GetTypeName(), "Book")) then
            return
        end

        local CubSkinType = a2:GetTypeDef().CubSkinType

        if CubSkinType == "Black" then
            return
        end

        PlayerTools.TakeItem(
            a1,
            {Category = "CubBuddy", Type = CubSkinType}
        )
    end,
    OnEquip = function(a1, a2) -- Line: 72
        return (require(game.ServerStorage.CubManager)).EquipSkin(a1, (a2:GetTypeDef()).CubSkinType, false)
    end,
    OnUnequip = function(a1, a2) -- Line: 78
        local CubManager = require(game.ServerStorage.CubManager)

        if not CubManager.GetEquippedCubFile(a1) then
            return true
        end

        return CubManager.EquipSkin(a1, "Black", false)
    end,
}
local u55 = {}

for k, v in pairs(u19) do
    v.Name = k
end

function u55.Get(a1) -- Line: 92; upvalues: u19 (val)
    return u19[a1]
end

function u55.GetTypes() -- Line: 96; upvalues: u19 (val)
    return u19
end

local u72 = nil

function u55.GetStickersOfType(a1) -- Line: 101; upvalues: u72 (ref), u19 (val)
    if not u72 then
        local v1, v2
        u72 = {}

        for k, v in pairs(u19) do
            u72[k] = {}
        end

        local StickerTypes = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Cosmetics")):WaitForChild("Stickers").StickerTypes)

        for k2, i in pairs((StickerTypes.GetTypes())) do
            table.insert(u72[i.CosmeticType or "Sticker"], k2)
        end

        for k3, j in pairs(u72) do
            v2 = 0

            for i2, k4 in ipairs(j) do
                v1 = StickerTypes.Get(k4)

                if not v1.Test and not v1.System and not v1.HiddenFromIndex then
                    v2 = v2 + 1
                end
            end

            u19[k3].NumReal = v2
        end
    end

    return u72[a1]
end

function u55.GetNumReal(a1) -- Line: 127; upvalues: u55 (val), u19 (val)
    u55.GetStickersOfType(a1)
    return u19[a1].NumReal
end

return u55