--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Shared.Config.TestPlaceAccess
-- Decompile time: 0.59 ms

local u0 = {}
local u1 = {[114529519679270] = true, [88741585229206] = true}
local u6 = {[123877156399257] = true, [80360818830403] = true}
local u16 = {[80360818830403] = true, [88741585229206] = true, [78788489899534] = true}

function u0.GetExperienceModeForPlaceId(a1) -- Line: 22; upvalues: u1 (val), u16 (val), u6 (val)
    local v1 = tonumber(a1)

    if u1[v1] then
        return "X1B"
    end

    if u16[v1] then
        return "Rebirth"
    end

    if u6[v1] then
        return "Vanilla"
    end

    return "Unknown"
end

function u0.GetExperienceMode() -- Line: 34; upvalues: u0 (val)
    return u0.GetExperienceModeForPlaceId(game.PlaceId)
end

function u0.IsRebirthPlace(a1) -- Line: 38; upvalues: u16 (val)
    local PlaceId = tonumber(a1) or game.PlaceId
    return u16[PlaceId] == true
end

function u0.AreRebirthsEnabled() -- Line: 42; upvalues: u0 (val)
    return u0.IsRebirthPlace()
end

function u0.AreTestControlsEnabledForPlaceId(a1) -- Line: 46; upvalues: u6 (val), u1 (val)
    local v1 = tonumber(a1)

    if u6[v1] then
        return false
    end

    return u1[v1] == true
end

function u0.AreTestControlsEnabled() -- Line: 54; upvalues: u0 (val)
    return u0.AreTestControlsEnabledForPlaceId(game.PlaceId)
end

return u0