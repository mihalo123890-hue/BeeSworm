--[decompiled]
-- Script path: game:GetService("StarterGui").Camera.Controllers.XmasTree
-- Decompile time: 2.60 ms

local u0 = {}
local CameraTools = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("CameraTools"))
local TweenService = game:GetService("TweenService")
local XmasTreeTools = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Cosmetics")):WaitForChild("XmasTreeTools"))
local XmasOrnamentTypes = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Cosmetics")):WaitForChild("XmasOrnamentTypes"))
local Init = script:WaitForChild("Init")
local Update = script:WaitForChild("Update")
local Close = script:WaitForChild("Close")
local LocalPlayer = game:GetService("Players").LocalPlayer
local ScreenGui = (LocalPlayer:WaitForChild("PlayerGui")):WaitForChild("ScreenGui")

LocalPlayer:WaitForChild("PlayerScripts")

local XmasTree = ScreenGui:WaitForChild("XmasTree")
require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("ScreenInfo")).ResizeGui(XmasTree)

local v1 = XmasTree:WaitForChild("Scroller")
local LeftButton = v1:WaitForChild("LeftButton")
local RightButton = v1:WaitForChild("RightButton")
local IndexLabel = v1:WaitForChild("IndexLabel")
v1 = XmasTree:WaitForChild("OrnamentInfo")
local SourceLabel = v1:WaitForChild("SourceLabel")
local DescLabel = v1:WaitForChild("DescLabel")
local NameLabel = v1:WaitForChild("NameLabel")
local u156 = nil
local u160 = Instance.new("CFrameValue")
local u165 = TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local u166 = nil
local u168 = XmasTreeTools.GetSlots()
local u169 = -1
local u170 = {}

LeftButton.MouseButton1Click:Connect(function(a1) -- Line: 29; upvalues: u169 (ref), u168 (val), u0 (val)
    local v1 = u169 + -1

    if v1 < 0 then
        v1 = v1 + #u168
    end

    u0.ViewSlot(math.floor((v1 - 1) % #u168) + 1)
end)

RightButton.MouseButton1Click:Connect(function(a1) -- Line: 39; upvalues: u169 (ref), u168 (val), u0 (val)
    local v1 = u169 + 1

    if v1 < 0 then
        v1 = v1 + #u168
    end

    u0.ViewSlot(math.floor((v1 - 1) % #u168) + 1)
end)

function u0.ViewSlot(a1, a2)
    -- Line: 49
    -- upvalues: u169 (ref), IndexLabel (val), u168 (val), XmasOrnamentTypes (val), XmasTreeTools (val)
    -- upvalues: SourceLabel (val), DescLabel (val), NameLabel (val), u160 (val), CameraTools (val), u166 (ref)
    -- upvalues: TweenService (val), u165 (val)
    if a1 == u169 then
        return
    end

    u169 = a1
    IndexLabel.Text = (tostring(a1)) .. " / " .. tostring(#u168)
    local v1 = XmasOrnamentTypes.GetBySlotIndex(a1)
    local v2 = XmasTreeTools.LocalPlayerHasOrnament(v1.Name)
    local v3 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("NPCs")).Get(v1.Source)
    SourceLabel.Text = "From: "
        .. (if v2 then
            if not v3 then
                v1.Source
            else
                if not v3.DisplayName then v3.Name else v3.DisplayName
        else
            if v1.SourceHidden then
                "???"
            else
                if not v3 then
                    v1.Source
                else
                    if not v3.DisplayName then v3.Name else v3.DisplayName)
    DescLabel.TextScaled = false

    if not v2 then
        local DisplayName
        NameLabel.Text = "???"

        if DisplayName ~= "???" then
            DescLabel.Text = "Talk to " .. DisplayName .. " to learn more."
        else
            DescLabel.Text = "???"
        end
    else
        NameLabel.Text = v1.Name
        v3 = v1.Desc .. "\n\n- Boosts -"
        local StatModifiers = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("StatModifiers"))

        for i, v in ipairs(v1.Buffs) do
            v3 = v3 .. "\n" .. StatModifiers.Description(v)
        end

        DescLabel.Text = v3 .. "\n"
        DescLabel.TextScaled = not DescLabel.TextFits
    end

    local CamCFrame = u168[a1].CamCFrame

    if a2 then
        u160.Value = CamCFrame
        CameraTools.CFrame = CamCFrame

        return
    end

    u166 = TweenService:Create(
        u160,
        u165,
        {Value = CamCFrame}
    )
    u166:Play()
end

function u0.Update(a1, a2) -- Line: 107; upvalues: CameraTools (val), u160 (val)
    CameraTools.CFrame = u160.Value
end

function Init.OnInvoke(a1, a2)
    -- Line: 111
    -- upvalues: LocalPlayer (ref), XmasTree (val), u168 (val), XmasOrnamentTypes (val), XmasTreeTools (val), u170 (ref)
    -- upvalues: CameraTools (val), u156 (ref), u169 (ref), u0 (val)
    local v1, v2
    LocalPlayer = a1
    XmasTree.Visible = true

    require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("MenuTools")).HideRoot()

    local v3 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").PlayerActivesGui).GetActive()

    if v3 then
        v3:Hide()
    end

    local v4 = #u168

    for i = 1, v4 do
        if not XmasTreeTools.LocalPlayerHasOrnament((XmasOrnamentTypes.GetBySlotIndex(i)).Name) then
            v2 = (((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Cosmetics")):WaitForChild("XmasTreeTools").BlankOrnament:Clone()
            XmasTreeTools.PlaceModelAtSlot(v2, i)
            table.insert(u170, v2)
        end
    end

    CameraTools.CameraType = "Scriptable"
    u156 = v1
    u169 = -1

    u0.ViewSlot(1, true)
    require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("LocalCameraTools")).DisablePlayerMovement()
end

function Update.OnInvoke(a1, a2) -- Line: 135; upvalues: u156 (ref), u0 (val)
    u156 = a2
    return u0.Update(a1, a2)
end

function Close.OnInvoke(a1, a2) -- Line: 140; upvalues: u166 (ref), u170 (ref), XmasTree (val)
    local Character = a1.Character
    local Humanoid = false

    if Character ~= nil then
        Humanoid = Character:FindFirstChild("Humanoid")
    end

    if Humanoid then
        Humanoid:ChangeState(Enum.HumanoidStateType.PlatformStanding)
    end

    require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("LocalCameraTools")).EnablePlayerMovement()

    if u166 ~= nil then
        u166:Cancel()

        u166 = nil
    end

    for i, v in ipairs(u170) do
        v:Destroy()
    end

    u170 = {}
    local v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").PlayerActivesGui).GetActive()

    if v1 then
        v1:Reveal()
    end

    require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("MenuTools")).ShowRoot()

    XmasTree.Visible = false
end