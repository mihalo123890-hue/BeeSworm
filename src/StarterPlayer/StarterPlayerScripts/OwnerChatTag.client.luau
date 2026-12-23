--[decompiled]
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.OwnerChatTag
-- Decompile time: 0.43 ms

local TextChatService = game:GetService("TextChatService")

local function getUserId(a1) -- Line: 7
    local TextSource = a1 and a1.TextSource
    return TextSource and TextSource.UserId or nil
end

local function hasOwnerTag(a1) -- Line: 12
    local v1 = false

    if type(a1) == "string" then
        v1 = string.find(a1, "[OWNER]", 1, true) ~= nil
    end

    return v1
end

function TextChatService.OnIncomingMessage(a1) -- Line: 16
    local TextSource = a1 and a1.TextSource

    if (TextSource and TextSource.UserId or nil) ~= 456002458 then
        return nil
    end

    local TextChatMessageProperties = Instance.new("TextChatMessageProperties")
    local v1 = a1.PrefixText or ""
    local v2 = false

    if type(v1) == "string" then
        v2 = string.find(v1, "[OWNER]", 1, true) ~= nil
    end

    if v2 then
        return nil
    end

    TextChatMessageProperties.PrefixText = string.format("%s <font color=\"%s\"><b>%s</b></font>", "<font color=\"#B86CFF\"><b>[OWNER]</b></font>", "#E6C9FF", v1)

    return TextChatMessageProperties
end