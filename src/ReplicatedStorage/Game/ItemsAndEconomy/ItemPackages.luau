--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.ItemsAndEconomy.ItemPackages
-- Decompile time: 2.47 ms

local v1, v2
require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))

local u26 = game:GetService("Players").LocalPlayer == nil
local Children = script:GetChildren()
local v3 = {
    "Exists",
    "PlayerHas",
    "GetCost",
    "CanGive",
    "Give",
    "Take",
    "PurchaseRequirements",
    "PurchaseEffect",
    "Equippable",
    "PlayerHasEquipped",
    "Equip",
    "Unequip",
    "Title",
    "Description",
    "Icon",
    "CanPurchase",
    "PurchaseExpiration",
    "NumericDescription",
    "CountAmountPlayerHas",
}
local v4 = {
    CanPurchase = function() -- Line: 26
        return true
    end,
    PurchaseRequirements = function() -- Line: 29
        return nil
    end,
    PurchaseExpiration = function() -- Line: 32
        return nil
    end,
}

local function nilMethod() -- Line: 36
    return nil
end

local u122 = {}
local u126 = {}
local u127 = setmetatable(
    {},
    {__mode = "k"}
)

for i, v in ipairs(Children) do
    v2 = require(v)
    v2.Name = v.Name

    for i2, i3 in ipairs(v3) do
        if v2[i3] == nil then
            v2[i3] = v4[i3] or nilMethod
        end
    end

    u122[v.Name] = v2
end

for i4, j in ipairs(v3) do
    u126[j] = function(a1, a2, a3) -- Line: 53; upvalues: u122 (val), j (val)
        local v1
        local Category = a1.Category

        if (if Category ~= nil then u122[Category] else nil) == nil then
            return nil
        end

        return v1[j](a1, a2, a3)
    end
end

local Give = u126.Give

function u126.Give(a1, a2, a3) -- Line: 70; upvalues: u26 (val), Give (val)
    local v1 = a1

    if u26
        and a3
        and type(a1) == "table"
        and a1.LootMultiplierScaled ~= true
        and a1.MobLootScaled ~= true then
        local MobLootScaler = require((game:GetService("ServerStorage")):WaitForChild("MobLootScaler"))

        if MobLootScaler.ShouldScaleItem(
            a1,
            {FromItemPackage = true}
        ) then
            v1 = {}

            for k, v in pairs(a1) do
                v1[k] = v
            end

            MobLootScaler.ScaleItem(a3, v1, true)
        end
    end

    if type(v1) == "table" then
        if v1.LootMultiplierScaled ~= nil then
            if v1 == a1 then
                v1 = {}

                for k2, i in pairs(a1) do
                    v1[k2] = i
                end
            end

            v1.LootMultiplierScaled = nil
            v1.MobLootScaled = nil
            v1.MobLoot = nil
            v1.GeneralLoot = nil
            v1.LootMultiplierEligible = nil
            v1.SkipLootMultiplier = nil
        elseif v1.MobLootScaled ~= nil then
            if v1 == a1 then
                v1 = {}

                for k3, j in pairs(a1) do
                    v1[k3] = j
                end
            end

            v1.LootMultiplierScaled = nil
            v1.MobLootScaled = nil
            v1.MobLoot = nil
            v1.GeneralLoot = nil
            v1.LootMultiplierEligible = nil
            v1.SkipLootMultiplier = nil
        elseif v1.MobLoot ~= nil then
            if v1 == a1 then
                v1 = {}

                for k4, k5 in pairs(a1) do
                    v1[k4] = k5
                end
            end

            v1.LootMultiplierScaled = nil
            v1.MobLootScaled = nil
            v1.MobLoot = nil
            v1.GeneralLoot = nil
            v1.LootMultiplierEligible = nil
            v1.SkipLootMultiplier = nil
        elseif v1.GeneralLoot ~= nil then
            if v1 == a1 then
                v1 = {}

                for k6, n in pairs(a1) do
                    v1[k6] = n
                end
            end

            v1.LootMultiplierScaled = nil
            v1.MobLootScaled = nil
            v1.MobLoot = nil
            v1.GeneralLoot = nil
            v1.LootMultiplierEligible = nil
            v1.SkipLootMultiplier = nil
        elseif v1.LootMultiplierEligible ~= nil then
            if v1 == a1 then
                v1 = {}

                for k7, m in pairs(a1) do
                    v1[k7] = m
                end
            end

            v1.LootMultiplierScaled = nil
            v1.MobLootScaled = nil
            v1.MobLoot = nil
            v1.GeneralLoot = nil
            v1.LootMultiplierEligible = nil
            v1.SkipLootMultiplier = nil
        elseif v1.SkipLootMultiplier ~= nil then
            if v1 == a1 then
                v1 = {}

                for k8, i5 in pairs(a1) do
                    v1[k8] = i5
                end
            end

            v1.LootMultiplierScaled = nil
            v1.MobLootScaled = nil
            v1.MobLoot = nil
            v1.GeneralLoot = nil
            v1.LootMultiplierEligible = nil
            v1.SkipLootMultiplier = nil
        end
    end

    local GiveMsg = v1.GiveMsg
    v1.GiveMsg = nil
    local v2 = {Give(v1, a2, a3)}

    if GiveMsg then
        require(game.ServerStorage.PlayerTools).Alert(a3, GiveMsg)
    end

    return unpack(v2)
end

function u126.FastGive(a1, a2, a3) -- Line: 105; upvalues: u126 (val)
    return u126.Give(a1, a2, a3)
end

function u126.Run(a1, a2, a3, a4) -- Line: 108; upvalues: u122 (val), u126 (val)
    local v1
    local Category = a2.Category

    if (if Category ~= nil then u122[Category] else nil) == nil then
        return nil
    end

    local v2 = v1[a1]

    if v2 ~= nil then
        return v2(a2, a3, a4)
    end

    if a1 == "Purchase" then
        return u126.Purchase(a2, a3, a4)
    end

    return nil
end

function u126.Purchase(a1, a2, a3) -- Line: 132; upvalues: u127 (val), u126 (val)
    if a2 and not u127[a2] then
        u127[a2] = true
        local success, result = xpcall(
            function() -- Line: 138; upvalues: a1 (val), u126 (upval), a2 (val), a3 (val)
                if a1.Amount and a1.Amount ~= a1.Amount then
                    return false
                end

                if not u126.CanPurchase(a1, a2, a3) then
                    print("Player can't purchase")
                    return false
                end

                local v1 = u126.GetCost(a1, a2, a3)

                if not v1 then
                    return false
                end

                local v2 = not v1[1] and {v1} or v1

                for i, v in ipairs(v2) do
                    if not u126.PlayerHas(v, a2, a3) then
                        return false
                    end
                end

                if not u126.CanGive(a1, a2, a3) then
                    return false
                end

                for i2, i3 in ipairs(v2) do
                    if i3.Category == "Honey" then
                        i3.Alert = false
                        i3.Logged = false
                    end

                    i3.IsPayment = true
                    u126.Take(i3, a2, a3)
                end

                u126.Give(a1, a2, a3)
                u126.PurchaseEffect(a1, a2, a3)

                return true
            end,
            debug.traceback
        )
        u127[a2] = nil

        if success then
            return result == true
        end

        warn("[ItemPackages] Purchase failed: " .. tostring(result))

        return false
    end

    return false
end

function u126.Clone(a1) -- Line: 179
    local v1 = {}

    for k, v in pairs(a1) do
        v1[k] = v
    end

    return v1
end

function u126.GiveArray(a1, a2, a3, a4) -- Line: 186; upvalues: u126 (val)
    local v1

    for i, v in ipairs(a1) do
        v1 = u126.Clone(v)

        if a4 then
            v1.Alert = true
        end

        u126.Give(v1, v2, v3)
    end
end

return u126