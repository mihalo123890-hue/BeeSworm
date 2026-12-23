--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Cosmetics.StickerStack
-- Decompile time: 2.48 ms

local u0 = nil
u0 = {
    BUFF_NAME = "Sticker Stack",
    BOOST_DUR_BASE = 900,
    BOOST_DUR_PER_STICKER = 10,
    BOOST_DUR_MAX = 3600,
    BOOST_MODS_BASE = {
        {Type = "BaseProductionRate", Value = 0.2, Op = "Add"},
        {Type = "ContainerSpaceMultiplier", Op = "Add", Value = 0.1},
        {Type = "PollenBonus", Op = "Add", Value = 0.05},
    },
    BOOST_TICKET_COST = 25,
    GetStackData = function(a1) -- Line: 25
        local Stickers = a1.Stickers or {}
        a1.Stickers = Stickers
        local Stack = a1.Stickers.Stack

        if not Stack then
            a1.Stickers.Stack = {IDs = {}, LastAddTime = 0, LastActivateTime = 0, LastActivateDuration = 0}
        end

        if not Stack.IDs then
            Stack.IDs = {}
            Stack.LastAddTime = 0
            Stack.LastActivateTime = 0
        end

        Stack.LastActivateDuration = Stack.LastActivateDuration or 0

        return Stack
    end,
    IsOffCooldown = function(a1) -- Line: 45; upvalues: u0 (ref)
        local v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("OsTime"))()
        local v2 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("StatModifiers")).GetModsBySource(a1, "Sticker Stack")

        if v2 and #v2 > 0 then
            local v3, v4

            for i, v in ipairs(v2) do
                v3 = tonumber(v.Dur)
                v4 = tonumber(v.Start)

                if v3 and v4 and 0 < v3 - (v1 - v4) then
                    return false
                end
            end
        end

        v2 = u0.GetStackData(a1)
        local v5 = tonumber(v2.LastActivateDuration) or 0
        local v6 = tonumber(v2.LastActivateTime) or 0

        if v5 > 0 and v6 > 0 and 0 < v5 - math.max(0, v1 - v6) then
            return false
        end

        if v2.LastActivateTime ~= 0 or v2.LastActivateDuration ~= 0 then
            v2.LastActivateTime = 0
            v2.LastActivateDuration = 0
        end

        return true
    end,
    GetStickerStackMap = function(a1) -- Line: 71; upvalues: u0 (ref)
        local v1
        local v2 = u0.GetStackData(a1)
        local StickerTypes = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Cosmetics")):WaitForChild("Stickers").StickerTypes)
        local v3 = {}

        for i, v in ipairs(v2.IDs) do
            v1 = StickerTypes.GetByID(v)

            if v1 then
                v3[v1.Name] = v1
            end
        end

        return v3
    end,
    StickerIsInStack = function(a1, a2) -- Line: 84; upvalues: u0 (ref)
        local v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Cosmetics")):WaitForChild("Stickers").StickerTypes).Get(a2)

        if not v1 then
            return false
        end

        local ID = v1.ID

        for i, v in ipairs((u0.GetStackData(a1)).IDs) do
            if ID == v then
                return true
            end
        end

        return false
    end,
    GetDonatableStickerFiles = function(a1) -- Line: 99; upvalues: u0 (ref)
        local TypeDef, v1, v2
        local v3 = {}

        for i, v in ipairs((u0.GetStackData(a1)).IDs) do
            v3[(tostring(v))] = true
        end

        local v4 = game:GetService("ReplicatedStorage")
        local StickerFile = require(v4.Game.Cosmetics.Stickers.StickerFile)
        local StatReqs = require(v4.Game.Progression.StatReqs)
        local v5 = {}

        for i2, i3 in ipairs(a1.Stickers.Book) do
            v1 = i3

            if not v1.GetTypeDef then
                v1 = StickerFile.FromData(v1)
            end

            TypeDef = v1 and v1:GetTypeDef()

            if TypeDef then
                v2 = tostring(v1.TypeID)

                if not v3[v2]
                    and (not TypeDef.RedeemReqs
                        or TypeDef.MultiRedeem
                            or not StatReqs.Check(v6, TypeDef.RedeemReqs))
                    and TypeDef.StackBuffDesc then
                    if not v5[v2] or not v1:IsPlaced() then
                        v5[v2] = v1
                    end
                end
            end
        end

        local v7 = {}

        for k, j in pairs(v5) do
            table.insert(v7, j)
        end

        return v7
    end,
    IsStackAllEligibleSticker = function(a1) -- Line: 141
        if not a1 then
            return false
        end

        local success, err, v1 = pcall(function() -- Line: 145; upvalues: a1 (val)
            return (a1:GetCosmeticType()), a1:GetTypeDef()
        end)
        local v2 = success

        if v2 then
            v2 = false

            if err == "Sticker" then
                v2 = false

                if v1 ~= nil then
                    v2 = false

                    if v1.StackBuffDesc ~= nil then
                        v2 = v1.StackBuffs ~= nil
                    end
                end
            end
        end

        return v2
    end,
    GetStackAllDonatableStickerFiles = function(a1) -- Line: 154; upvalues: u0 (ref)
        local v1 = {}

        for i, v in ipairs(u0.GetDonatableStickerFiles(a1)) do
            if u0.IsStackAllEligibleSticker(v) then
                table.insert(v1, v)
            end
        end

        return v1
    end,
    CreateModifierHeap = function(a1) -- Line: 163; upvalues: u0 (ref)
        local StackBuffs, v1
        local v2 = #a1.IDs
        local v3 = math.min(u0.BOOST_DUR_BASE + u0.BOOST_DUR_PER_STICKER * v2, u0.BOOST_DUR_MAX)
        local v4 = (require(((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("StatModHeap")))).new({BuffName = u0.BUFF_NAME, Source = "Sticker Stack", Dur = v3})

        for i, v in ipairs(u0.BOOST_MODS_BASE) do
            v4:Add(v)
        end

        v2 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Cosmetics")):WaitForChild("Stickers").StickerTypes)

        for i2, i3 in ipairs(a1.IDs) do
            v1 = v2.GetByID(i3)

            if v1 then
                StackBuffs = v1.StackBuffs

                if StackBuffs then
                    for i4, j in ipairs(StackBuffs) do
                        v4:Add(j)
                    end
                end
            end
        end

        return v4, v3
    end,
    StackCountToAnimTime = function(a1) -- Line: 192
        return math.pow((math.max(500 - a1, 0)) / 500, 0.5) * 4.5 + 0.5 + 1.5
    end,
}

return u0