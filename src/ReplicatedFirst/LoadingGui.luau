--[decompiled]
-- Script path: game:GetService("ReplicatedFirst").LoadingGui
-- Decompile time: 2.14 ms

local u0 = {}
local u1 = nil

function u0.GetGui() -- Line: 3; upvalues: u1 (ref)
    if not u1 then
        local v1 = game.ReplicatedFirst.LoadingScreenGui:Clone()
        v1.IgnoreGuiInset = true
        u1 = v1:FindFirstChild("LoadingMessage", true)
        v1.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
    end

    return u1
end

function u0.Show(a1) -- Line: 13; upvalues: u0 (val)
    local v1 = u0.GetGui()
    v1.Visible = true
    u0.VISIBLE = true

    task.spawn(function() -- Line: 18
        local v1 = false

        while not v1 do
            if not (pcall(function() -- Line: 21
                local StarterGui = game:GetService("StarterGui")
                StarterGui.ResetPlayerGuiOnSpawn = false

                StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false)
                StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false)
                StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
                StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.EmotesMenu, false)
            end)) then
                task.wait(0.1)
            else
                v1 = true
            end
        end
    end)

    local LoadingMessage = (v1:FindFirstChild("Frame")):FindFirstChild("LoadingMessage")
    task.spawn(function() -- Line: 37; upvalues: u0 (upval), LoadingMessage (val)
        local v1, v2, v3
        local v4 = 3

        while u0.VISIBLE do
            wait(0.5)

            v1 = "          Loading"

            for i = 1, v4 do
                v1 = v1 .. "."
            end

            v2 = v1 .. "        "
            v3 = 4 - v4

            for j = 1, v3 do
                v2 = v2 .. " "
            end

            LoadingMessage.Text = v2
            v2 = v4 + 1
            v4 = if not (v2 > 3) then v2 else 0
        end
    end)

    if a1 then
        local u24 = u0.GetGui()
        local u28 = u24:FindFirstAncestorOfClass("ScreenGui")
        local NumberValue = Instance.new("NumberValue")
        NumberValue.Value = 1

        ;(NumberValue:GetPropertyChangedSignal("Value")):Connect(function()
            -- Line: 60
            -- upvalues: NumberValue (val), u28 (val), u24 (val)
            local Value = NumberValue.Value

            if Value >= 1 then
                if not u28 then
                    return
                end

                u28.Enabled = false

                return
            end

            pcall(function() -- Line: 65; upvalues: u24 (upval), Value (val)
                u24.BackgroundTransparency = Value
            end)

            local Frame = u24:FindFirstChild("Frame")

            if Frame and Frame:IsA("ImageLabel") then
                Frame.ImageTransparency = Value
            end

            local LoadingMessage = Frame and Frame:FindFirstChild("LoadingMessage")

            if LoadingMessage then
                LoadingMessage.TextTransparency = Value
            end

            if u28 then
                u28.Enabled = true
            end
        end)

        ;(game:GetService("TweenService")):Create(
            NumberValue,
            TweenInfo.new(0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            {Value = 0}
        ):Play()

        return
    end

    local u62 = u0.GetGui()
    local v2 = u62:FindFirstAncestorOfClass("ScreenGui")

    pcall(function() -- Line: 79; upvalues: u62 (val)
        u62.BackgroundTransparency = 0
    end)

    local Frame_2 = u62:FindFirstChild("Frame")

    if Frame_2 and Frame_2:IsA("ImageLabel") then
        Frame_2.ImageTransparency = 0
    end

    local LoadingMessage_2 = Frame_2 and Frame_2:FindFirstChild("LoadingMessage")

    if LoadingMessage_2 then
        LoadingMessage_2.TextTransparency = 0
    end

    if v2 then
        v2.Enabled = true
    end
end

function u0.Hide() -- Line: 87; upvalues: u0 (val)
    u0.VISIBLE = nil
    local u4 = u0.GetGui()
    local u8 = u4:FindFirstAncestorOfClass("ScreenGui")
    local NumberValue = Instance.new("NumberValue")
    NumberValue.Value = 0

    ;(NumberValue:GetPropertyChangedSignal("Value")):Connect(function()
        -- Line: 94
        -- upvalues: NumberValue (val), u8 (val), u4 (val)
        local Value = NumberValue.Value

        if Value >= 1 then
            if not u8 then
                return
            end

            u8.Enabled = false

            return
        end

        pcall(function() -- Line: 99; upvalues: u4 (upval), Value (val)
            u4.BackgroundTransparency = Value
        end)

        local Frame = u4:FindFirstChild("Frame")

        if Frame and Frame:IsA("ImageLabel") then
            Frame.ImageTransparency = Value
        end

        local LoadingMessage = Frame and Frame:FindFirstChild("LoadingMessage")

        if LoadingMessage then
            LoadingMessage.TextTransparency = Value
        end

        if u8 then
            u8.Enabled = true
        end
    end)

    ;(game:GetService("TweenService")):Create(
        NumberValue,
        TweenInfo.new(0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        {Value = 1}
    ):Play()
end

local function prepareTeleportGui() -- Line: 112; upvalues: u0 (val)
    pcall(function() -- Line: 115
        local v1 = game.ReplicatedFirst.LoadingScreenGui:Clone()
        v1.IgnoreGuiInset = true

        ;(game:GetService("TeleportService")):SetTeleportGui(v1)
    end)

    u0.Show()
end

local Events = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))

Events.ClientListen(
    "TeleportingToPlace",
    function(a1, a2) -- Line: 124; upvalues: u0 (val)
        pcall(function() -- Line: 115
            local v1 = game.ReplicatedFirst.LoadingScreenGui:Clone()
            v1.IgnoreGuiInset = true

            ;(game:GetService("TeleportService")):SetTeleportGui(v1)
        end)

        u0.Show()
    end
)

Events.ClientListen(
    "TeleportingToPlaceCancelled",
    function() -- Line: 127; upvalues: u0 (val)
        u0.Hide()
    end
)

;(game:GetService("Players")).LocalPlayer.OnTeleport:Connect(function(a1) -- Line: 133; upvalues: u0 (val)
    if a1 ~= Enum.TeleportState.Started and a1 ~= Enum.TeleportState.InProgress then
        if a1 == Enum.TeleportState.Failed then
            u0.Hide()
        end

        return
    end

    pcall(function() -- Line: 115
        local v1 = game.ReplicatedFirst.LoadingScreenGui:Clone()
        v1.IgnoreGuiInset = true

        ;(game:GetService("TeleportService")):SetTeleportGui(v1)
    end)

    u0.Show()
end)

return u0