--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Shared.Utils.Translation
-- Decompile time: 0.80 ms

local u0 = {}
local LocalizationService = game:GetService("LocalizationService")
local u6 = nil
local u7 = false
local u8 = false
u0.Translator = nil
u0.IsEnglish = true
u0.LocaleId = "en-us"

function u0.LoadTranslator() -- Line: 9; upvalues: u7 (ref), LocalizationService (val), u8 (ref), u6 (ref), u0 (val)
    if u7 then
        return nil
    end

    u7 = true
    local success, err = pcall(function() -- Line: 15; upvalues: LocalizationService (upval)
        return LocalizationService:GetTranslatorForPlayerAsync(game.Players.LocalPlayer)
    end)

    if not success then
        u7 = false
        u8 = true

        return nil
    end

    u6 = err
    u0.Translator = u6
    u0.LocaleId = u6.LocaleId
    u0.IsEnglish = u6.LocaleId == "en-us"
    u7 = false

    return u6
end

function u0.GetTranslator() -- Line: 31; upvalues: u6 (ref), u0 (val)
    if u6 then
        return u6
    end

    u0.LoadTranslator()

    return u6
end

function u0.Translate(a1, a2) -- Line: 39; upvalues: u0 (val)
    local u4 = u0.GetTranslator()

    if not u4 or u0.IsEnglish then
        return a1
    end

    if not a1 then
        return nil
    end

    local _game = a2

    if not _game then
        _game = game
    end

    local u10 = a1

    if (pcall(function() -- Line: 48; upvalues: u10 (ref), u4 (val), _game (val), a1 (val)
        u10 = u4:Translate(_game, a1)
    end)) then
        return u10
    end

    return a1
end

return u0