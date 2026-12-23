--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Gui.GuiTools
-- Decompile time: 3.93 ms

local uiElement2
local u0 = {}

UDim2.new(0, 0, 0, 32)

local u12 = UDim2.new(0, 256, 0, 384)
local u18 = UDim2.new(0, 256, 0, 64)

UDim2.new(0, 384, 0, 256)

function u0.GetMenuSize(a1) -- Line: 6; upvalues: u12 (val)
    return u12 + UDim2.new(0, 0, 0, 0)
end

local u26 = {}

function u0.ArrangeCenter(a1, a2) -- Line: 11
    local Size, Size_2, v1, v2
    local Parent = a2.Parent

    while Parent ~= nil do
        if not Parent:IsA("GuiObject") then
            Parent = Parent.Parent
            continue
        end

        if not Parent then
            v1 = nil
        else
            Size = a2.Size
            v2 = UDim2.new(0, a2.Size.X.Offset * 0.5, 0, a2.Size.Y.Offset * 0.5)
            Size_2 = Parent.Size
            v1 = UDim2.new(0, Parent.Size.X.Offset * 0.5, 0, Parent.Size.Y.Offset * 0.5)
                - v2
        end

        a2.Position = v1

        return
    end

    Parent = nil

    if not Parent then
        v1 = nil
    else
        Size = a2.Size
        v2 = UDim2.new(0, a2.Size.X.Offset * 0.5, 0, a2.Size.Y.Offset * 0.5)
        Size_2 = Parent.Size
        v1 = UDim2.new(0, Parent.Size.X.Offset * 0.5, 0, Parent.Size.Y.Offset * 0.5)
            - v2
    end

    a2.Position = v1
end

function u0.ArrangeCenterX(a1, a2) -- Line: 38
    local Size, Size_2, v1, v2
    local Parent = a2.Parent

    while Parent ~= nil do
        if not Parent:IsA("GuiObject") then
            Parent = Parent.Parent
            continue
        end

        if not Parent then
            v1 = nil
        else
            Size = a2.Size
            v2 = UDim2.new(0, a2.Size.X.Offset * 0.5, 0, a2.Size.Y.Offset * 0)
            Size_2 = Parent.Size
            v1 = UDim2.new(0, Parent.Size.X.Offset * 0.5, 0, Parent.Size.Y.Offset * 0)
                - v2
        end

        a2.Position = UDim2.new(0, v1.X.Offset, 0, a2.Position.Y.Offset)

        return
    end

    Parent = nil

    if not Parent then
        v1 = nil
    else
        Size = a2.Size
        v2 = UDim2.new(0, a2.Size.X.Offset * 0.5, 0, a2.Size.Y.Offset * 0)
        Size_2 = Parent.Size
        v1 = UDim2.new(0, Parent.Size.X.Offset * 0.5, 0, Parent.Size.Y.Offset * 0)
            - v2
    end

    a2.Position = UDim2.new(0, v1.X.Offset, 0, a2.Position.Y.Offset)
end

function u0.ArrangeCenterY(a1, a2) -- Line: 65
    local Size, Size_2, v1, v2
    local Parent = a2.Parent

    while Parent ~= nil do
        if not Parent:IsA("GuiObject") then
            Parent = Parent.Parent
            continue
        end

        if not Parent then
            v1 = nil
        else
            Size = a2.Size
            v2 = UDim2.new(0, a2.Size.X.Offset * 0.5, 0, a2.Size.Y.Offset * 0)
            Size_2 = Parent.Size
            v1 = UDim2.new(0, Parent.Size.X.Offset * 0.5, 0, Parent.Size.Y.Offset * 0)
                - v2
        end

        a2.Position = UDim2.new(0, a2.Position.X.Offset, 0, v1.Y.Offset)

        return
    end

    Parent = nil

    if not Parent then
        v1 = nil
    else
        Size = a2.Size
        v2 = UDim2.new(0, a2.Size.X.Offset * 0.5, 0, a2.Size.Y.Offset * 0)
        Size_2 = Parent.Size
        v1 = UDim2.new(0, Parent.Size.X.Offset * 0.5, 0, Parent.Size.Y.Offset * 0)
            - v2
    end

    a2.Position = UDim2.new(0, a2.Position.X.Offset, 0, v1.Y.Offset)
end

function u0.ArrangePoints(a1, a2, a3, a4, a5, a6) -- Line: 92
    local Size, Size_2, v1, v2
    local Parent = a2.Parent

    while Parent ~= nil do
        if not Parent:IsA("GuiObject") then
            Parent = Parent.Parent
            continue
        end

        if not Parent then
            v2 = nil
        else
            Size = a2.Size
            v1 = UDim2.new(0, a2.Size.X.Offset * a3, 0, a2.Size.Y.Offset * a4)
            Size_2 = Parent.Size
            v2 = UDim2.new(0, Parent.Size.X.Offset * a5, 0, Parent.Size.Y.Offset * a6)
                - v1
        end

        a2.Position = v2

        return
    end

    Parent = nil

    if not Parent then
        v2 = nil
    else
        Size = a2.Size
        v1 = UDim2.new(0, a2.Size.X.Offset * a3, 0, a2.Size.Y.Offset * a4)
        Size_2 = Parent.Size
        v2 = UDim2.new(0, Parent.Size.X.Offset * a5, 0, Parent.Size.Y.Offset * a6)
            - v1
    end

    a2.Position = v2
end

function uiElement2(a1, a2) -- Line: 119; upvalues: uiElement2 (val)
    a1.IsOpen.Value = false

    if not a2 then
        a1:TweenPosition(UDim2.new(-1, 0, 0, 0), "Out", "Quint", 0.15, true)
    else
        a1.Position = UDim2.new(-1, 0, 0, 0)
    end

    for k, v in pairs((a1.ChildMenus:GetChildren())) do
        uiElement2(v)
    end
end

local function descriptionText2(a1, a2) -- Line: 132; upvalues: uiElement2 (val), u26 (val)
    a1.IsOpen.Value = true

    if not a2 then
        a1:TweenPosition(UDim2.new(0, 0, 0, 0), "Out", "Quint", 0.25, true)
    else
        a1.Position = UDim2.new(0, 0, 0, 0)
    end

    local Parent = a1.Parent
    a1.Parent = nil
    a1.Parent = Parent

    if Parent ~= nil and Parent.Name == "ChildMenus" then
        for k, v in pairs((Parent:GetChildren())) do
            if v.Name ~= a1.Name then
                uiElement2(v)
            end
        end
    end

    local v1 = u26[a1.Name]

    if v1 ~= nil then
        for i, i2 in ipairs(v1) do
            i2()
        end
    end
end

local function guiToolsModule3(a1, a2)
    -- Line: 158
    -- upvalues: u12 (val), u18 (val), uiElement2 (val), descriptionText2 (val)
    local ImageButton = Instance.new("ImageButton")
    ImageButton.Name = a1
    ImageButton.Size = u12
    ImageButton.BackgroundTransparency = 1
    local IntValue = Instance.new("IntValue")
    IntValue.Name = "NumRows"
    IntValue.Value = 0
    IntValue.Parent = ImageButton
    local Folder = Instance.new("Folder")
    Folder.Name = "ChildMenus"
    local Folder_2 = Instance.new("Folder")
    Folder_2.Name = "ChildTabs"
    local BoolValue = Instance.new("BoolValue")
    BoolValue.Name = "IsOpen"
    BoolValue.Value = true
    BoolValue.Parent = ImageButton
    local BoolValue_2 = Instance.new("BoolValue")
    BoolValue_2.Name = "IsMenu"
    BoolValue_2.Value = true
    BoolValue_2.Parent = ImageButton
    local TextButton = Instance.new("TextButton")
    TextButton.BorderSizePixel = 2
    TextButton.Name = "Bar"
    TextButton.BackgroundColor3 = a2
    TextButton.BorderColor3 = a2:lerp(Color3.new(0, 0, 0), 0.2)
    TextButton.Size = u18
    TextButton.Parent = ImageButton
    TextButton.Position = UDim2.new(0, 0, 0, 0)
    TextButton.Text = a1
    TextButton.AutoButtonColor = false

    TextButton.MouseButton1Click:Connect(function(a1)
        -- Line: 190
        -- upvalues: ImageButton (val), uiElement2 (upval), descriptionText2 (upval)
        if ImageButton.IsOpen.Value then
            uiElement2(ImageButton)
            return
        end

        descriptionText2(ImageButton)
    end)

    local ScrollingFrame = Instance.new("ScrollingFrame")
    ScrollingFrame.BorderSizePixel = 2
    ScrollingFrame.Name = "Content"
    local v1 = a2:lerp(Color3.new(0, 0, 0), 0.2)
    ScrollingFrame.BackgroundColor3 = v1
    ScrollingFrame.BorderColor3 = v1:lerp(Color3.new(0, 0, 0), 0.2)
    ScrollingFrame.Size = UDim2.new(0, u12.Width.Offset, 0, u12.Height.Offset - u18.Height.Offset)
    ScrollingFrame.CanvasSize = u12
    ScrollingFrame.Parent = ImageButton
    ScrollingFrame.Position = UDim2.new(0, 0, 0, u18.Y.Offset)
    ScrollingFrame.BackgroundTransparency = 0
    Folder_2.Parent = ImageButton
    Folder.Parent = ImageButton

    return ImageButton
end

local function lookupTable2(a1, a2) -- Line: 214; upvalues: uiElement2 (val), descriptionText2 (val)
    local ChildMenus = a1.ChildMenus
    local v1 = #ChildMenus:GetChildren()
    a2.Parent = ChildMenus
    a2.Position = UDim2.new(0, 0, 0, 0)
    local v2 = v1 * 64
    local ImageButton = Instance.new("ImageButton")
    ImageButton.BorderSizePixel = 0
    ImageButton.Size = UDim2.new(0, 64, 0, 64)
    ImageButton.BackgroundColor3 = a2.Bar.BackgroundColor3
    ImageButton.Parent = a1.ChildTabs
    ImageButton.Position = UDim2.new(0, 0, 0, v2)

    ImageButton.MouseButton1Click:Connect(function(a1)
        -- Line: 227
        -- upvalues: a2 (val), uiElement2 (upval), descriptionText2 (upval)
        if a2.IsOpen.Value then
            uiElement2(a2)
            return
        end

        descriptionText2(a2)
    end)

    a2.IsOpen.Value = false
    a2.Position = UDim2.new(-1, 0, 0, 0)

    for k, v in pairs((a2.ChildMenus:GetChildren())) do
        uiElement2(v)
    end
end

function u0.MakeMenu(a1, a2, a3) -- Line: 238; upvalues: guiToolsModule3 (val)
    return (guiToolsModule3(a2, a3))
end

function u0.MenuAddRow(a1, a2, a3) -- Line: 242; upvalues: u18 (val)
    local NumRows = a2.NumRows
    local Value = NumRows.Value
    local v1 = 8 + Value * (8 + u18.Y.Offset)
    a3.Parent = a2.Content
    a3.Position = UDim2.new(0, 0, 0, v1)
    NumRows.Value = Value + 1
end

function u0.MenuAddChild(a1, a2, a3) -- Line: 251; upvalues: lookupTable2 (val)
    lookupTable2(a2, a3)
end

function u0.MenuMakeIsolatedSelfInvisible(a1, a2) -- Line: 255
    a2.Bar.Visible = false
    a2.Content.Visible = false
end

function u0.GetMenus(a1) -- Line: 259
    return ((game.Players.LocalPlayer:WaitForChild("PlayerGui")):WaitForChild("ScreenGui")):WaitForChild("Menus")
end

function u0.GetMenu(a1, a2) -- Line: 262
    return ((game.Players.LocalPlayer:WaitForChild("PlayerGui")):WaitForChild("ScreenGui")):WaitForChild("Menus").ChildMenus:FindFirstChild(a2)
end

function u0.ToggleMenu(a1, a2) -- Line: 265; upvalues: u0 (val), uiElement2 (val), descriptionText2 (val)
    local Menu = u0:GetMenu(a2)

    if Menu then
        if Menu.IsOpen.Value then
            uiElement2(Menu)
            return
        end

        descriptionText2(Menu)
    end
end

function u0.OnMenuOpen(a1, a2, a3) -- Line: 276; upvalues: u26 (val)
    if u26[a2] == nil then
        u26[a2] = {}
    end

    table.insert(u26[a2], a3)
end

return u0