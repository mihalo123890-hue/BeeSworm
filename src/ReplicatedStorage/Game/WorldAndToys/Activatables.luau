--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.WorldAndToys.Activatables
-- Decompile time: 2.94 ms

local v1
require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))

local LocalPlayer = game.Players.LocalPlayer
local ScreenGui = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("ScreenInfo")):GetScreenGui()
local TweenService = game:GetService("TweenService")

local function tweenPosition(a1, a2, a3, a4, a5) -- Line: 5; upvalues: TweenService (val)
    TweenService:Create(
        a1,
        TweenInfo.new(a5, Enum.EasingStyle[a4], Enum.EasingDirection[a3]),
        {Position = a2}
    ):Play()
end

local function tweenSize(a1, a2, a3, a4, a5) -- Line: 8; upvalues: TweenService (val)
    TweenService:Create(
        a1,
        TweenInfo.new(a5, Enum.EasingStyle[a4], Enum.EasingDirection[a3]),
        {Size = a2}
    ):Play()
end

local Children = script:GetChildren()
local u55 = {}
local v2 = {}

for i, v in ipairs(Children) do
    v1 = require(v)

    if v1 then
        v1.Name = v.Name
        u55[v.Name] = v1
    end
end

local u69 = nil
local u70 = nil
local u71 = nil
local u72 = nil
local u78 = ScreenGui:WaitForChild("ActivateButton")

require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("ScreenInfo")).ResizeGui(u78)

local Size_4 = u78.Size
local u102 = false
local Position = u78.Position
local u116 = UDim2.new(Position.X.Scale, Position.X.Offset, 0, -(u78.Size.Y.Offset * 2 + 32))
u78.Position = u116
u78.Visible = true
local UserInputService = game:GetService("UserInputService")

if not game:GetService("GuiService"):IsTenFootInterface() then
    u78.KeyTag.GamepadButtonIcon.Visible = false

    if UserInputService.TouchEnabled then
        u78.KeyTag.Text = " Tap "
        u78.KeyTag.TextScaled = true
    end
else
    u78.KeyTag.Text = " "
    u78.KeyTag.GamepadButtonIcon.Image = UserInputService:GetImageForKeyCode(Enum.KeyCode.ButtonX)
end

local Size = u78.TextBox.Size
local Size_2 = u78.BigTextBox.Size
local Size_3 = u78.TextBox.Size
local Position_2 = u78.BigTextBox.Position
local Position_3 = u78.TextBox.Position
local u158 = false
local ContextActionService = game:GetService("ContextActionService")

local function configData(a1, a2, a3) -- Line: 51; upvalues: u158 (ref), u69 (ref), u70 (ref)
    if not u158 and u69 and u70 then
        if a2 == Enum.UserInputState.Begin and not u158 and u69 then
            if not u70 then
                return
            end

            u158 = true
            local LocalPlayer = game.Players.LocalPlayer

            u70.ButtonEffect(LocalPlayer, u69)
            wait(0.1)

            u158 = false
        end

        return
    end

    return Enum.ContextActionResult.Pass
end

u78.MouseButton1Click:Connect(function(a1) -- Line: 67; upvalues: u158 (ref), u69 (ref), u70 (ref)
    if not u158 and u69 then
        if not u70 then
            return
        end

        u158 = true
        local LocalPlayer = game.Players.LocalPlayer

        u70.ButtonEffect(LocalPlayer, u69)
        wait(0.1)

        u158 = false
    end
end)

function v2.SetTargetOverride(a1, a2) -- Line: 81; upvalues: u71 (ref), u72 (ref), u55 (val)
    u71 = a1

    if a1 == nil then
        u72 = nil
        return
    end

    u72 = u55[a2]
end

local u179 = false

function v2.HideButton() -- Line: 91; upvalues: u179 (ref)
    u179 = true
end

function v2.ShowButton() -- Line: 95; upvalues: u179 (ref)
    u179 = false
end

function v2.Update()
    -- Line: 99
    -- upvalues: u179 (ref), u69 (ref), u70 (ref), u102 (ref), tweenPosition (val), u78 (val), u116 (val)
    -- upvalues: ContextActionService (val), u71 (ref), u72 (ref), u55 (val), Size (ref), Size_2 (val), Position_2 (val)
    -- upvalues: Size_3 (val), Position_3 (val), tweenSize (val), ScreenGui (val), Position (val), configData (val)
    if u179 then
        u69 = nil
        u70 = nil

        if u102 then
            u102 = false
            tweenPosition(u78, u116, "Out", "Quad", 0.1)
            ContextActionService:UnbindAction("activatablesKeyPressE")
        end
    end

    u69 = u71
    u70 = u72
    local LocalPlayer = game.Players.LocalPlayer
    local Character = LocalPlayer.Character

    if not u69 and Character and Character.PrimaryPart then
        for k, v in pairs(u55) do
            u69 = v.Search(LocalPlayer)

            if u69 then
                u70 = v
                break
            end
        end
    end

    if not u70 then
        if u102 then
            u102 = false
            tweenPosition(u78, u116, "Out", "Quad", 0.1)
            ContextActionService:UnbindAction("activatablesKeyPressE")
        end

        return
    end

    local v1, Value, v2, v3 = u70.ButtonText(LocalPlayer, u69)

    if v1 and not ((string.len(v1)) <= 0) then
        if not v2 then
            u78.KeyTag.Visible = true
            Size = Size_3
            u78.TextBox.Position = Position_3
        else
            u78.KeyTag.Visible = false
            Size = Size_2
            u78.TextBox.Position = Position_2
        end

        if v1 then
            local Value_2
            local TextBox = u78.TextBox

            if TextBox.Text ~= v1 then
                TextBox.Text = v1

                if not v3 then
                    TextBox.Size = Size:lerp(UDim2.new(UDim.new(0, 0), Size.Y), 0.2)
                    tweenSize(TextBox, Size, "Out", "Quint", 0.15)
                else
                    TextBox.Size = Size
                end
            end

            if not Value then
                Value = ScreenGui:FindFirstChild("BoxColorBlue").Value
                Value_2 = ScreenGui:FindFirstChild("BorderColorBlue").Value
            else
                if type(Value) == "string" then
                    Value = ScreenGui:FindFirstChild("BoxColor" .. Value).Value
                end

                Value_2 = Value:lerp(Color3.new(0, 0, 0), 0.25)
            end

            u78.BackgroundColor3 = Value
            u78.BorderColor3 = Value_2
        end

        if not u78.ForceInvisible.Value then
            if u102 then
                return
            end

            u102 = true
            tweenPosition(u78, Position, "Out", "Back", 0.25)
            ContextActionService:BindAction("activatablesKeyPressE", configData, false, Enum.KeyCode.E, Enum.KeyCode.ButtonX)
        end

        return
    end

    if u102 then
        u102 = false
        tweenPosition(u78, u116, "Out", "Quad", 0.1)
        ContextActionService:UnbindAction("activatablesKeyPressE")
    end
end

function v2.GetTarget() -- Line: 181; upvalues: u69 (ref)
    return u69
end

return v2