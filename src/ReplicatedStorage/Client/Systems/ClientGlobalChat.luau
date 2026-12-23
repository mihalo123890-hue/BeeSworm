--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Systems.ClientGlobalChat
-- Decompile time: 2.08 ms

game:GetService("ReplicatedStorage")

local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local TextChatService = game:GetService("TextChatService")
local u20 = {}
local Highway = Enum.Font.Highway
local u26 = Color3.fromRGB(50, 131, 255)
local u31 = Color3.fromRGB(20, 50, 120)
local u36 = Color3.fromRGB(247, 255, 249)
local u41 = Color3.fromRGB(245, 205, 48)
local u42 = nil
local u43 = nil

function u20.Init() -- Line: 13; upvalues: Players (val), u42 (ref), u43 (ref), u20 (val)
    local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
    local CurrentCamera = workspace.CurrentCamera
    u42 = Instance.new("ScreenGui")
    u42.Name = "GlobalChatGui"
    u42.ResetOnSpawn = false
    u42.DisplayOrder = 10
    u42.Parent = PlayerGui
    local u21 = Instance.new("UIScale")
    u21.Parent = u42
    u21.Scale = CurrentCamera.ViewportSize.Y / 1080

    ;(CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(function()
        -- Line: 25
        -- upvalues: u21 (val), CurrentCamera (val)
        u21.Scale = CurrentCamera.ViewportSize.Y / 1080
    end)

    u43 = Instance.new("Frame")
    u43.Name = "MessageContainer"
    u43.Position = UDim2.new(0.5, 0, 0.2, 0)
    u43.Size = UDim2.new(1, 0, 0.5, 0)
    u43.AnchorPoint = Vector2.new(0.5, 1)
    u43.BackgroundTransparency = 1
    u43.Parent = u42
    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.Parent = u43
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    UIListLayout.Padding = UDim.new(0, 8)

    ;((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("GlobalChatEvent")).OnClientEvent:Connect(function(a1)
        -- Line: 42
        -- upvalues: u20 (upval)
        u20.DisplayMessage(a1)
    end)
end

function u20.DisplayMessage(a1)
    -- Line: 47
    -- upvalues: TextChatService (val), u41 (val), u43 (ref), u26 (val), u36 (val), Highway (val), u31 (val)
    -- upvalues: TweenService (val)
    local v1 = a1.Sender or "System"
    local v2 = a1.Message or "..."
    local TextChannels = TextChatService:FindFirstChild("TextChannels")
        and TextChatService.TextChannels:FindFirstChild("RBXGeneral")

    if TextChannels then
        TextChannels:DisplaySystemMessage((string.format("<font color='#%s'><b>[ %s 📢 ]:</b></font> <font><b>%s</b></font>", u41:ToHex(), v1, v2)))
    end

    if u43 then
        local u118
        local Frame = Instance.new("Frame")
        Frame.Name = "MsgPill"
        Frame.BackgroundColor3 = u26
        Frame.BackgroundTransparency = 0.3
        Frame.BorderSizePixel = 0
        Frame.AutomaticSize = Enum.AutomaticSize.X
        Frame.Size = UDim2.new(0, 0, 0, 64)
        local UICorner = Instance.new("UICorner")
        UICorner.CornerRadius = UDim.new(0, 12)
        UICorner.Parent = Frame
        local UIListLayout = Instance.new("UIListLayout")
        UIListLayout.FillDirection = Enum.FillDirection.Horizontal
        UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
        UIListLayout.Padding = UDim.new(0, 10)
        UIListLayout.Parent = Frame
        local UIPadding = Instance.new("UIPadding")
        UIPadding.PaddingTop = UDim.new(0, 10)
        UIPadding.PaddingBottom = UDim.new(0, 10)
        UIPadding.PaddingLeft = UDim.new(0, 20)
        UIPadding.PaddingRight = UDim.new(0, 20)
        UIPadding.Parent = Frame

        if not a1.UsePicture or not a1.SenderUserId then
            u118 = nil
        else
            u118 = Instance.new("ImageLabel")
            u118.Name = "SenderIcon"
            u118.Size = UDim2.new(0, 52, 0, 52)
            u118.BackgroundTransparency = 1
            u118.LayoutOrder = 1

            if a1.Image then
                u118.Image = a1.Image
            elseif a1.SenderUserId then
                u118.Image = "rbxthumb://type=AvatarHeadShot&id=" .. a1.SenderUserId .. "&w=150&h=150"
            end

            local v3 = Instance.new("UICorner")
            v3.CornerRadius = UDim.new(1, 0)
            v3.Parent = u118
            u118.Parent = Frame
        end

        local TextLabel = Instance.new("TextLabel")
        TextLabel.Name = "TextContent"
        TextLabel.LayoutOrder = 2
        TextLabel.Text = v1 .. ": " .. v2
        TextLabel.TextColor3 = u36
        TextLabel.Font = Highway
        TextLabel.TextSize = 40
        TextLabel.BackgroundTransparency = 1
        TextLabel.TextStrokeTransparency = 0
        TextLabel.TextStrokeColor3 = u31
        TextLabel.AutomaticSize = Enum.AutomaticSize.X
        TextLabel.Size = UDim2.new(0, 0, 1, 0)
        TextLabel.Parent = Frame
        Frame.Parent = u43
        Frame.Size = UDim2.new(0, 0, 0, 0)
        Frame.BackgroundTransparency = 1
        TextLabel.TextTransparency = 1
        TextLabel.TextStrokeTransparency = 1

        if u118 then
            u118.ImageTransparency = 1
        end

        local v4 = TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        local u172 = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        local v5 = TweenService
        local v6 = {Size = UDim2.new(0, 0, 0, 64)}
        v5 = v5:Create(Frame, v4, v6)
        v4 = TweenService:Create(
            Frame,
            u172,
            {BackgroundTransparency = 0.3}
        )
        local v7 = TweenService:Create(
            TextLabel,
            u172,
            {TextTransparency = 0, TextStrokeTransparency = 0}
        )

        v5:Play()
        v4:Play()
        v7:Play()

        if u118 then
            v6 = u118
            TweenService:Create(
                v6,
                u172,
                {ImageTransparency = 0}
            ):Play()
        end

        task.delay(
            a1.Duration or 10,
            function()
                -- Line: 141
                -- upvalues: Frame (val), TweenService (upval), u172 (val), TextLabel (val), u118 (ref)
                if Frame and Frame.Parent then
                    local v1 = TweenService:Create(
                        Frame,
                        u172,
                        {BackgroundTransparency = 1}
                    )
                    local v2 = TweenService:Create(
                        TextLabel,
                        u172,
                        {TextTransparency = 1, TextStrokeTransparency = 1}
                    )

                    v1:Play()
                    v2:Play()

                    if u118 then
                        TweenService:Create(
                            u118,
                            u172,
                            {ImageTransparency = 1}
                        ):Play()
                    end

                    v1.Completed:Wait()

                    if Frame then
                        Frame:Destroy()
                    end
                end
            end
        )
    end
end

return u20