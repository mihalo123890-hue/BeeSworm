--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Gui.Menus
-- Decompile time: 7.66 ms

local v1, v2
local u0 = {}
local u1 = nil

function u0.GetCursorLayer() -- Line: 3; upvalues: u1 (ref)
    if u1 then
        return u1
    end

    u1 = ((game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")):WaitForChild("ScreenGui")):WaitForChild("CursorLayer")

    return u1
end

local MouseoverBox = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").MouseoverBox)
local ScreenInfo = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("ScreenInfo"))
local u43, u44 = ScreenInfo.GetTileSize()
_, v1 = ScreenInfo.GetScreenSize()

if not (u44 < 0.7) then
    v2 = math.max(math.floor((v1 - u43) / u43), 7)

    if not game:GetService("UserInputService").KeyboardEnabled then
        v2 = math.max(5.5, v2 - 2)
    end
else
    v2 = 5.5
end

local u81 = UDim2.new(0, u43 * 4, 0, u43 * v2)
local u87 = UDim2.new(0, u43 * 4, 0, u43)
local v3 = u43 * 0.125
local u94 = UDim2.new(0, u43 * 0.7, 0, u43 * 0.7)
local u100 = u94:lerp(UDim2.new(), 0.15000000000000002)
local TitleBar = script:FindFirstChild("TitleBar")

if not TitleBar then
    TitleBar = Instance.new("TextButton")
    TitleBar.Name = "TitleBar"
    TitleBar.Size = UDim2.new(1, 0, 0, 40)
    TitleBar.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    TitleBar.Text = ""
    TitleBar.AutoButtonColor = false
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = "TextLabel"
    TextLabel.Size = UDim2.new(1, -10, 1, 0)
    TextLabel.Position = UDim2.new(0, 10, 0, 0)
    TextLabel.BackgroundTransparency = 1
    TextLabel.TextColor3 = Color3.new(1, 1, 1)
    TextLabel.Font = Enum.Font.SourceSansBold
    TextLabel.TextSize = 24
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.Parent = TitleBar
end

ScreenInfo.ResizeGui(TitleBar)

function u0.GetDefaultRowSize(a1) -- Line: 53; upvalues: u87 (val)
    return u87 + UDim2.new()
end

local u159 = {}

function u159.Open(a1, a2) -- Line: 58; upvalues: u94 (val)
    if not a1.IsOpen then
        a1.IsOpen = true
        a1.AlertOn = false

        a1.UpdateAlert()

        if a1.Tab ~= nil then
            local Tab = a1.Tab
            local Icon = Tab.Icon

            if Icon then
                if a1.Decal ~= nil then
                    Icon.ImageTransparency = 0
                else
                    Icon.BackgroundTransparency = 0
                end
            end

            if not a2 then
                task.spawn(function() -- Line: 77; upvalues: Tab (val), u94 (upval)
                    Tab:TweenSize(u94, "Out", "Quad", 0.1, true)
                end)
            else
                Tab.Size = u94
            end
        end

        if a1.Parent ~= nil then
            for k, v in pairs(a1.Parent.Children) do
                if v ~= a1 then
                    v.Close(a2)
                end
            end
        end

        local Frame = a1.Frame

        if Frame ~= nil then
            a1.ConstructContent()

            local v1 = if not a1.OpenRightToLeft then 0 else -1

            if not a2 then
                Frame:TweenPosition(UDim2.new(v1, 0, 0, 0), "Out", "Quint", 0.25, true)
            else
                Frame.Position = UDim2.new(v1, 0, 0, 0)
            end
        end

        for i, i2 in ipairs(a1.OnOpen) do
            i2()
        end
    end
end

function u159.Close(a1, a2) -- Line: 106; upvalues: u100 (val)
    if a1.IsOpen then
        a1.IsOpen = false

        if a1.OnClose then
            for i, v in ipairs(a1.OnClose) do
                v(a1)
            end
        end

        if a1.Tab ~= nil then
            local Tab = a1.Tab
            local Icon = Tab.Icon

            if Icon then
                if a1.Decal ~= nil then
                    Icon.ImageTransparency = 0.2
                else
                    Icon.BackgroundTransparency = 0.2
                end
            end

            if not a2 then
                Tab:TweenSize(u100, "Out", "Quad", 0.1, true)
            else
                Tab.Size = u100
            end
        end

        for i2, i3 in ipairs(a1.Children) do
            i3.Close(a2)
        end

        local Frame = a1.Frame

        if Frame ~= nil then
            local v1 = if not a1.OpenRightToLeft then -1.01 else 0.01

            if a2 then
                Frame.Position = UDim2.new(v1, 0, 0, 0)
                a1.ClearContent()

                return
            end

            Frame:TweenPosition(
                UDim2.new(v1, 0, 0, 0),
                "Out",
                "Quint",
                0.25,
                true,
                function() -- Line: 142; upvalues: a1 (val)
                    if not a1.IsOpen then
                        a1.ClearContent()
                    end
                end
            )
        end
    end
end

function u159.OpenWithParent(a1, a2) -- Line: 151
    if a1.Parent then
        a1.Parent.OpenWithParent()
        a1.Open()
    end
end

function u159.CloseWithParent(a1, a2) -- Line: 157
    if a1.Parent then
        a1.Parent.CloseWithParent()
        return
    end

    a1.Close()
end

function u159.Toggle(a1, a2) -- Line: 164
    if a1.IsOpen then
        a1.Close(a2)
        return
    end

    a1.Open(a2)
end

function u159.AddChild(a1, a2) -- Line: 171
    table.insert(a1.Children, a2)

    a1.ChildrenByName[a2.Name] = a2
    a2.Parent = a1

    if a1.MenuSize and not a2.MenuSize then
        a2.MenuSize = a1.MenuSize
    end
end

function u159.MakeChild(a1, a2, a3) -- Line: 180; upvalues: u0 (val)
    if a3 == nil then
        a3 = a1.Color
    end

    local v1 = u0.Make(a2, a3)
    a1.AddChild(v1)

    return v1
end

function u159.GetChild(a1, a2) -- Line: 189
    return a1.ChildrenByName[a2]
end

function u159.AddRow(a1, a2, a3) -- Line: 192
    table.insert(
        a1.Rows,
        a3
            and function() -- Line: 194; upvalues: a2 (val), a3 (val)
                local v1 = a2()

                if type(v1) ~= "userdata" then
                    return v1
                end

                if a3.Center then
                    local BoolValue = Instance.new("BoolValue")
                    BoolValue.Name = "MenuCenterX"
                    BoolValue.Value = true
                    BoolValue.Parent = v1
                end

                if a3.SkipPadY then
                    local BoolValue_2 = Instance.new("BoolValue")
                    BoolValue_2.Name = "SkipPadY"
                    BoolValue_2.Value = true
                    BoolValue_2.Parent = v1
                end

                return v1
            end
            or a2
    )
end

function u159.Construct(a1) -- Line: 215; upvalues: u100 (val), MouseoverBox (val)
    if a1.Frame ~= nil then
        a1.Frame:Destroy()
    end

    local v1 = a1.CreateFrame()
    local v2 = 0

    for i, v in ipairs(a1.Children) do
        if v.HasTab then
            v2 = v2 + 1
            break
        end
    end

    if a1.GamepadDoOnOpen then
        a1.RemoveOnOpen(a1.GamepadDoOnOpen)

        a1.GamepadDoOnOpen = nil
    end

    if a1.GamepadDoOnClose then
        a1.RemoveOnClose(a1.GamepadDoOnClose)

        a1.GamepadDoOnClose = nil
    end

    local u43 = "ButtonBCloseMenu" .. tostring(a1)

    local function screenGui2() -- Line: 237; upvalues: u43 (val), a1 (val)
        local ContextActionService = game:GetService("ContextActionService")
        local v1 = u43
        local ButtonB = Enum.KeyCode.ButtonB

        ContextActionService:BindAction(
            v1,
            function(a1_2, a2, a3) -- Line: 240; upvalues: a1 (upval)
                if a2 ~= Enum.UserInputState.Begin then
                    return Enum.ContextActionResult.Pass
                end

                a1.Close()
            end,
            false,
            ButtonB
        )

        local Content = a1.Frame:FindFirstChild("Content")
        local u28 = if not Content then
            nil
        else
            (Content:GetPropertyChangedSignal("CanvasPosition")):Connect(function()
                -- Line: 250
                -- upvalues: Content (val)
                Content.CanvasPosition = Vector2.new(0, Content.CanvasPosition.Y)
            end)
        local GamepadUtil = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").GamepadUtil)

        if not GamepadUtil.UseGamepadUI() then
            local badgeData2

            function badgeData2()
                -- Line: 295
                -- upvalues: ContextActionService (val), u43 (upval), badgeData2 (ref), a1 (upval), u28 (ref)
                ContextActionService:UnbindAction(u43)

                if badgeData2 then
                    a1.RemoveOnClose(badgeData2)

                    badgeData2 = nil
                end

                if u28 then
                    u28:Disconnect()

                    u28 = nil
                end

                a1.GamepadDoOnClose = nil
            end

            a1.DoOnClose(badgeData2)

            a1.GamepadDoOnClose = badgeData2

            return
        end

        if not game.GamepadService.GamepadCursorEnabled then
            local itemData23
            GamepadUtil.EnableCursor(a1.Tab)

            function itemData23()
                -- Line: 277
                -- upvalues: ContextActionService (val), u43 (upval), GamepadUtil (val), itemData23 (ref), a1 (upval)
                -- upvalues: u28 (ref)
                ContextActionService:UnbindAction(u43)
                GamepadUtil.DisableCursor()

                if itemData23 then
                    a1.RemoveOnClose(itemData23)

                    itemData23 = nil
                end

                if u28 then
                    u28:Disconnect()

                    u28 = nil
                end

                a1.GamepadDoOnClose = nil
            end

            a1.DoOnClose(itemData23)

            a1.GamepadDoOnClose = itemData23
        else
            local playerStats23

            function playerStats23()
                -- Line: 260
                -- upvalues: ContextActionService (val), u43 (upval), playerStats23 (ref), a1 (upval), u28 (ref)
                ContextActionService:UnbindAction(u43)

                if playerStats23 then
                    a1.RemoveOnClose(playerStats23)

                    playerStats23 = nil
                end

                if u28 then
                    u28:Disconnect()

                    u28 = nil
                end

                a1.GamepadDoOnClose = nil
            end

            a1.DoOnClose(playerStats23)

            a1.GamepadDoOnClose = playerStats23
        end
    end

    a1.DoOnOpen(screenGui2)

    a1.GamepadDoOnOpen = screenGui2

    if v2 > 0 then
        local ImageButton, ImageButton_2, ImageLabel, v3
        local v4 = a1.RowSize.X.Offset * 0.25 * 0.7
        local v5 = a1.RowSize.Y.Offset * 0.7

        UDim2.new(0, v4, 0, v5)

        local Frame = Instance.new("Frame")
        Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        Frame.BackgroundTransparency = 1
        Frame.BorderSizePixel = 0
        Frame.Size = UDim2.new(0, v4 * 6, 0, v5)
        Frame.Parent = v1.ChildTabs
        Frame.Position = UDim2.new(0, 0, 0, a1.RowSize.Y.Offset * 0.15000000000000002)
        local v6 = 0

        for i2, i3 in ipairs(a1.Children) do
            if i3.HasTab then
                ImageButton = Instance.new("ImageButton")
                ImageButton.BorderSizePixel = 0
                ImageButton.AutoButtonColor = false
                ImageButton.AnchorPoint = Vector2.new(0.5, 1)
                ImageButton.Size = u100
                ImageButton.BackgroundColor3 = i3.Color
                ImageButton.BackgroundTransparency = 0.5
                ImageButton.BackgroundTransparency = 1
                ImageButton.ImageTransparency = 1
                v3 = (v6 + 0.5) * v4

                if a1.TabsRightToLeft then
                    v3 = -v3
                end

                ImageButton.Position = UDim2.new(0, v3, 0, v5 * 1.15)
                ImageButton.Parent = v1.ChildTabs

                ImageButton.MouseButton1Click:Connect(function(a1) -- Line: 344; upvalues: i3 (val)
                    i3.Toggle()
                end)

                ImageLabel = Instance.new("ImageLabel")
                ImageLabel.Name = "Icon"
                ImageLabel.Parent = ImageButton
                ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
                ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
                ImageLabel.Size = UDim2.new(1, 0, 1, 0)
                ImageButton_2 = Instance.new("ImageButton")
                ImageButton_2.Name = "Alert"
                ImageButton_2.AnchorPoint = Vector2.new(0.45, 0.45)
                ImageButton_2.Parent = ImageButton
                ImageButton_2.Size = UDim2.new(0, 0, 0, 0)
                ImageButton_2.Image = script:FindFirstChild("AlertDecal")
                    and script.AlertDecal.Texture
                    or ""
                ImageButton_2.Position = UDim2.new(0.9, 0, 0.15, 0)
                ImageButton_2.BackgroundTransparency = 1
                ImageButton_2.BorderSizePixel = 0
                i3.Tab = ImageButton

                if i3.Decal ~= nil then
                    ImageButton.Icon.Image = i3.Decal
                    ImageButton.Icon.BackgroundTransparency = 1
                end

                v6 = v6 + 1
                MouseoverBox.Register(ImageButton, "   " .. (i3.DisplayName or i3.Name))
            end
        end
    end

    v2 = v1:WaitForChild("Children")

    for i4, j in ipairs(a1.Children) do
        j.Construct().Parent = v2
    end

    if a1.Parent == nil then
        a1.Close(true)
    end

    if a1.OnConstruct then
        for k, k2 in pairs(a1.OnConstruct) do
            k2()
        end
    end

    return v1
end

function u159.ConstructContent(a1) -- Line: 388; upvalues: TitleBar (ref)
    local playerStats32, v1

    if not a1.ContentVisible then
        if a1.Frame then
            a1.Frame.Active = false
        end

        return
    end

    if not a1.Frame then
        return
    end

    a1.Frame.Active = true
    local Content = a1.Frame:FindFirstChild("Content")
    a1.Canvas = Content
    Content.ScrollBarThickness = a1.ScrollBarThickness
    Content.ScrollingEnabled = true
    Content.ScrollingDirection = Enum.ScrollingDirection.Y

    Content:ClearAllChildren()

    local RowPadY = a1.RowPadY
    local u65 = RowPadY
    local u18 = 0
    local Offset = Content.Size.X.Offset

    if a1.ForceVerticalScrollBarVisible then
        Offset = Offset - a1.ScrollBarThickness
    end

    local u32 = if not a1.RowsUnsized then
        function(a1_2) -- Line: 424; upvalues: a1 (val), u65 (ref), u18 (ref), RowPadY (val)
            a1_2.Size = a1.RowSize
            a1_2.Position = UDim2.new(0, 0, 0, u65)
            u18 = u18 + 1
            local Offset = a1.RowSize.Y.Offset

            if not a1_2:FindFirstChild("SkipPadY") then
                Offset = Offset + RowPadY
            end

            u65 = u65 + Offset
        end
    else
        function(a1) -- Line: 408; upvalues: Offset (ref), u65 (ref), RowPadY (val)
            local MenuCenterX = a1:FindFirstChild("MenuCenterX")

            if not MenuCenterX or not MenuCenterX.Value then
                a1.Position = UDim2.new(0, 0, 0, u65)
            else
                a1.Position = UDim2.new(0, (Offset - a1.Size.X.Offset) * 0.5, 0, u65)
            end

            local Offset_2 = a1.Size.Y.Offset

            if not a1:FindFirstChild("SkipPadY") then
                Offset_2 = Offset_2 + RowPadY
            end

            u65 = u65 + Offset_2
        end

    function playerStats32(a1_2)
        -- Line: 436
        -- upvalues: u65 (ref), RowPadY (val), TitleBar (upval), a1 (val), playerStats32 (val), Content (val), u32 (ref)
        -- upvalues: u18 (ref)
        local Color, v1

        if typeof(a1_2) ~= "table" then
            local success, err = pcall(function() -- Line: 462; upvalues: a1_2 (val), Content (upval)
                a1_2.Parent = Content
            end)

            if not success then
                print("Menu error: " .. err)
                print("Suspect: " .. a1_2.Name)
            end

            u32(a1_2)

            u18 = u18 + 1

            return
        end

        for k, v in pairs(a1_2) do
            if k == "TitleBar" then
                u65 = u65 - RowPadY
                v1 = TitleBar:Clone()
                Color = v.Color or a1.Color
                v1.BackgroundColor3 = Color
                v1.TextLabel.BackgroundColor3 = Color
                v1.TextLabel.Text = v.Name

                if not v.TextSize then
                    v1.TextLabel.TextScaled = 18 <= (string.len(v.Name))
                else
                    v1.TextLabel.TextSize = v.TextSize
                end

                v1.MouseButton1Click:Connect(function(a1_2) -- Line: 454; upvalues: a1 (upval)
                    a1.Toggle()
                end)

                playerStats32(v1)
            end
        end
    end

    for i, v in ipairs(a1.Rows) do
        v1 = v(Content)

        if v1 then
            playerStats32(v1)
        end
    end

    if a1.ForcedContentCanvasSize ~= nil then
        Content.CanvasSize = a1.ForcedContentCanvasSize
    else
        if a1.ForceVerticalScrollBarVisible and u65 < Content.Size.Y.Offset then
            u65 = Content.Size.Y.Offset + 1
        end

        Content.CanvasSize = UDim2.new(1, 0, 0, u65)
    end
end

function u159.ClearContent(a1) -- Line: 498
    if not a1.ContentVisible then
        return
    end

    if a1.Frame ~= nil then
        local Content = a1.Frame:FindFirstChild("Content")

        if not a1.PreserveScrollPosition then
            Content.CanvasPosition = Vector2.new(0, 0)
        end

        Content:ClearAllChildren()

        if a1.OnClearContent then
            for i, v in ipairs(a1.OnClearContent) do
                v(a1)
            end
        end
    end
end

function u159.CreateFrame(a1) -- Line: 516; upvalues: u81 (val), u87 (val)
    local Name = a1.Name
    local Color = a1.Color
    local v1 = if not a1.BlockMouse then "Frame" else "ImageButton"
    local MenuSize = if a1.MenuSize then
        a1.MenuSize
    else
        if not a1.SizeYScale then
            u81
        else
            UDim2.new(u81.X.Scale, u81.X.Offset, u81.Y.Scale * a1.SizeYScale, u81.Y.Offset * a1.SizeYScale)
    local v2 = Instance.new(v1)
    v2.Name = Name
    v2.Size = MenuSize
    v2.BackgroundTransparency = 1
    v2.Active = false
    v2.Selectable = a1.FrameSelectable

    if a1.BlockMouse then
        v2.AutoButtonColor = false
    end

    v1 = Instance.new("Frame")
    v1.BackgroundTransparency = 1
    v1.Size = UDim2.new(1, 0, 1, 0)
    v1.Name = "Backstage"
    v1.Parent = v2

    if a1.ContentVisible then
        v1 = Instance.new("ScrollingFrame")
        v1.BorderSizePixel = 0
        v1.Name = "Content"
        local ContentColor = a1.ContentColor or Color:lerp(Color3.new(0, 0, 0), 0.2)
        v1.BackgroundColor3 = ContentColor
        v1.BorderColor3 = ContentColor:lerp(Color3.new(0, 0, 0), 0.2)
        v1.Size = UDim2.new(0, MenuSize.Width.Offset, 0, MenuSize.Height.Offset - u87.Height.Offset)
        v1.CanvasSize = MenuSize
        v1.ScrollBarThickness = a1.ScrollBarThickness
        v1.Parent = v2
        v1.Position = UDim2.new(0, 0, 0, u87.Y.Offset)
        v1.BackgroundTransparency = a1.BackgroundTransparency
    end

    local v3 = Instance.new("Frame")
    v3.BackgroundTransparency = 1
    v3.Size = UDim2.new(1, 0, 1, 0)
    v3.Name = "Children"
    v3.Parent = v2
    local v4 = Instance.new("Frame")
    v4.BackgroundTransparency = 1
    v3.Size = UDim2.new(1, 0, 1, 0)
    v4.Name = "ChildTabs"
    v4.Parent = v2
    a1.Frame = v2

    return v2
end

function u159.ForceContentCanvasSize(a1, a2) -- Line: 570
    if not a2 then
        a1.ForcedContentCanvasSize = nil
        return
    end

    a1.ForcedContentCanvasSize = a2

    if a1.Frame and a1.Frame.Content then
        a1.Frame.Content.CanvasSize = a2
    end
end

function u159.VisibleRowSize(a1) -- Line: 580
    local RowSize = a1.RowSize
    return UDim2.new(RowSize.X.Scale, RowSize.X.Offset - a1.ScrollBarThickness, RowSize.Y.Scale, RowSize.Y.Offset)
end

function u159.SetRowHeightScale(a1, a2) -- Line: 584; upvalues: u87 (val)
    a1.RowSize = UDim2.new(u87.X.Scale, u87.X.Offset, u87.Y.Scale, (math.floor(u87.Y.Offset * a2 + 0.5)))
end

function u159.Alert(a1) -- Line: 593
    a1.ShakeTab()

    if not a1.AlertOn and not a1.IsOpen then
        a1.AlertOn = true
        a1.UpdateAlert()
    end
end

function u159.ShakeTab(a1) -- Line: 600
    local Tab = a1.Tab

    if not Tab then
        return
    end

    local Icon = Tab.Icon

    if not Icon then
        return
    end

    Icon.Size = UDim2.new(0.75, 0, 0.75, 0)
    Icon:TweenSize(UDim2.new(1, 0, 1, 0), "Out", "Elastic", 1, true)
end

function u159.UpdateAlert(a1) -- Line: 612
    if a1.Tab == nil or a1.Tab.Icon == nil then
        return
    end

    local Alert = a1.Tab.Alert

    if Alert == nil then
        return
    end

    if a1.AlertOn then
        Alert:TweenSize(UDim2.new(0.4, 0, 0.4, 0), "Out", "Elastic", 0.5, true)
        return
    end

    Alert:TweenSize(UDim2.new(0, 0, 0, 0), "Out", "Quad", 0.25, true)
end

function u159.UpdateAlerts(a1) -- Line: 628
    a1.UpdateAlert()

    for i, v in ipairs(a1.Children) do
        v.UpdateAlerts()
    end
end

function u159.MakeContentInvisible(a1) -- Line: 634
    a1.ContentVisible = false
end

function u159.ShowGuiObject(a1) -- Line: 637
    a1.Frame.Visible = true
end

function u159.HideGuiObject(a1) -- Line: 640
    a1.Frame.Visible = false
end

function u159.DoOnClearContent(a1, a2) -- Line: 643
    if a1.OnClearContent then
        table.insert(a1.OnClearContent, a2)
        return
    end

    a1.OnClearContent = {a2}
end

function u159.DoOnOpen(a1, a2) -- Line: 651
    if a1.OnOpen then
        table.insert(a1.OnOpen, a2)
        return
    end

    a1.OnOpen = {a2}
end

function u159.DoOnClose(a1, a2) -- Line: 659
    if a1.OnClose then
        table.insert(a1.OnClose, a2)
        return
    end

    a1.OnClose = {a2}
end

function u159.DoOnConstruct(a1, a2) -- Line: 667
    if a1.OnConstruct then
        table.insert(a1.OnConstruct, a2)
        return
    end

    a1.OnConstruct = {a2}
end

function u159.RemoveOnOpen(a1, a2) -- Line: 675
    if a1.OnOpen then
        local v1 = {}

        for i, v in ipairs(a1.OnOpen) do
            if v ~= a2 then
                table.insert(v1, v)
            end
        end

        a1.OnOpen = v1
    end
end

function u159.RemoveOnClose(a1, a2) -- Line: 686
    if a1.OnClose then
        local v1 = {}

        for i, v in ipairs(a1.OnClose) do
            if v ~= a2 then
                table.insert(v1, v)
            end
        end

        a1.OnClose = v1
    end
end

function u159.ChildIsOpen() -- Line: 697
end

function u0.Make(a1, a2) -- Line: 701; upvalues: u44 (val), u87 (val), u43 (val), u159 (val)
    local u2 = {
        Name = a1,
        Parent = nil,
        IsOpen = true,
        Frame = nil,
        HasTab = false,
    }
    u2.ScrollBarThickness = 12 * u44
    u2.ForceVerticalScrollBarVisible = false
    u2.RowSize = u87
    u2.RowsUnsized = true
    u2.RowPadY = u43 * 0.125
    u2.BackgroundTransparency = 0
    u2.Tab = nil
    u2.ContentVisible = true
    u2.ForcedContentCanvasSize = nil
    u2.Decal = nil
    u2.Color = a2
    u2.Rows = {}
    u2.RowsByName = {}
    u2.Children = {}
    u2.ChildrenByName = {}
    u2.PreserveScrollPosition = false
    u2.OnOpen = {}
    u2.OnClose = {}
    u2.OnClearContent = {}
    u2.AlertOn = false

    for k, v in pairs(u159) do
        u2[k] = function(...) -- Line: 731; upvalues: v (val), u2 (val)
            return v(u2, ...)
        end
    end

    return u2
end

return u0