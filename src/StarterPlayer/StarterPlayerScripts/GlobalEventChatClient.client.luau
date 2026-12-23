--[decompiled]
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.GlobalEventChatClient
-- Decompile time: 0.93 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TextChatService = game:GetService("TextChatService")
local GlobalEventChat = ReplicatedStorage:WaitForChild("GlobalEventChat")

local function escapeRichText(a1) -- Line: 7
    return ((a1:gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")
end

local function rainbowRichText(a1) -- Line: 11
    local v1
    local v2 = {}
    local v3 = utf8.len(a1) or #a1
    local v4 = 0

    for i, j in utf8.codes(a1) do
        v4 = v4 + 1
        v1 = Color3.fromHSV((v4 - 1) / math.max(1, v3), 0.86, 1)

        table.insert(v2, "<font color=\"" .. (string.format("#%02X%02X%02X", math.floor(v1.R * 255 + 0.5), math.floor(v1.G * 255 + 0.5), (math.floor(v1.B * 255 + 0.5)))) .. "\">" .. (((utf8.char(j):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")) .. "</font>")
    end

    return table.concat(v2)
end

local function showInChat(a1) -- Line: 24; upvalues: TextChatService (val), rainbowRichText (val)
    local TextChannels = TextChatService:FindFirstChild("TextChannels")
    local RBXSystem = TextChannels

    if RBXSystem then
        RBXSystem = TextChannels:FindFirstChild("RBXSystem")

        if not RBXSystem then
            RBXSystem = TextChannels:FindFirstChild("RBXGeneral")
        end
    end

    if RBXSystem
        and RBXSystem:IsA("TextChannel")
        and pcall(function() -- Line: 28; upvalues: RBXSystem (val), rainbowRichText (upval), a1 (val)
            RBXSystem:DisplaySystemMessage((rainbowRichText(a1)))
        end) then
        return
    end

    pcall(function() -- Line: 38; upvalues: a1 (val)
        (game:GetService("StarterGui")):SetCore(
            "ChatMakeSystemMessage",
            {
                Text = a1,
                Color = Color3.fromRGB(252, 236, 140),
                Font = Enum.Font.SourceSansBold,
                FontSize = Enum.FontSize.Size18,
            }
        )
    end)
end

GlobalEventChat.OnClientEvent:Connect(function(a1) -- Line: 48; upvalues: showInChat (val)
    if type(a1) == "string" and #a1 <= 200 then
        showInChat(a1)
    end
end)