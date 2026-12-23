--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Shared.Core.NumberCommas
-- Decompile time: 1.22 ms

local RunService = game:GetService("RunService")
local EconomyNumber = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Utils")):WaitForChild("Utils").EconomyNumber)
local u25 = nil
local u26 = nil

local function numberCommasModule(a1) -- Line: 7
    return not (#a1 % 3 ~= 0) and a1:reverse():gsub("(%d%d%d)", "%1,"):reverse():sub(2)
        or a1:reverse():gsub("(%d%d%d)", "%1,"):reverse()
end

local function shouldAbbreviateAllNumbers() -- Line: 11; upvalues: RunService (val), u26 (ref)
    if not RunService:IsClient() then
        return false
    end

    if not u26 then
        local success, err = pcall(function() -- Line: 17
            return require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache"))
        end)

        if not success then
            return false
        end

        u26 = err
    end

    if not u26.Peek then
        return false
    end

    local v1 = u26:Peek()
    local Settings = v1 and v1.Settings

    return Settings and Settings.AbbreviateAllNumbers == true
end

return function(a1, a2)
    -- Line: 35
    -- upvalues: shouldAbbreviateAllNumbers (val), u25 (ref), EconomyNumber (val), numberCommasModule (val)
    if type(a1) ~= "string" and type(a1) ~= "table" then
        if type(a1) ~= "number" then
            if 1 < (string.len(a1)) and string.byte(a1) == 45 then
                return "-" .. numberCommasModule((string.sub(a1, 2)))
            end

            return (numberCommasModule(a1))
        end

        if a1 == a1 and a1 ~= (1 / 0) then
            if a1 == (-1 / 0) then
                return "-∞"
            end

            if not a2 and shouldAbbreviateAllNumbers() then
                return (u25 or require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Utils")):WaitForChild("Utils").MoneyLib)).NumToString(a1)
            end

            if 1e+30 <= (math.abs(a1)) then
                return EconomyNumber.FormatScientific(a1, 3)
            end

            a1 = if not (a1 > 99999999999999) then
                "" .. math.floor(a1 + 0.5)
            else
                string.format("%.0f", a1)

            if 1 < (string.len(a1)) and string.byte(a1) == 45 then
                return "-" .. numberCommasModule((string.sub(a1, 2)))
            end

            return (numberCommasModule(a1))
        end

        return "∞"
    end

    if not a2 and shouldAbbreviateAllNumbers() then
        return (u25 or require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Utils")):WaitForChild("Utils").MoneyLib)).NumToString(a1)
    end

    return EconomyNumber.FormatCommas(a1)
end