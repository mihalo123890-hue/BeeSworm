--[decompiled]
-- Script path: game:GetService("StarterGui").Camera.Controllers.XmasTreeCutscene
-- Decompile time: 2.02 ms

local u0 = {}
local CameraTools = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("CameraTools"))
local TweenService = game:GetService("TweenService")
local XmasTreeTools = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Cosmetics")):WaitForChild("XmasTreeTools"))

require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Cosmetics")):WaitForChild("XmasOrnamentTypes"))

local Init = script:WaitForChild("Init")
local Update = script:WaitForChild("Update")
local Close = script:WaitForChild("Close")
local LocalPlayer = game:GetService("Players").LocalPlayer
local ScreenGui = (LocalPlayer:WaitForChild("PlayerGui")):WaitForChild("ScreenGui")

LocalPlayer:WaitForChild("PlayerScripts")

local XmasTree = ScreenGui:WaitForChild("XmasTree")
require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("ScreenInfo")).ResizeGui(XmasTree)

local v1 = XmasTree:WaitForChild("Scroller")
v1:WaitForChild("LeftButton")
v1:WaitForChild("RightButton")
v1:WaitForChild("IndexLabel")

v1 = XmasTree:WaitForChild("OrnamentInfo")
v1:WaitForChild("SourceLabel")
v1:WaitForChild("DescLabel")
v1:WaitForChild("NameLabel")

local u156 = nil
local u160 = Instance.new("CFrameValue")

TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

local u166 = nil
local u169 = XmasTreeTools.GetSlots()
local u170 = false

function u0.Update(a1, a2) -- Line: 28; upvalues: u170 (ref), CameraTools (val), u160 (val)
    if u170 then
        u170 = false
        return "Default"
    end

    CameraTools.CFrame = u160.Value
end

function Init.OnInvoke(a1, a2)
    -- Line: 36
    -- upvalues: LocalPlayer (ref), u170 (ref), CameraTools (val), u156 (ref), XmasTreeTools (val), u160 (val)
    -- upvalues: u169 (val), u166 (ref), TweenService (val)
    LocalPlayer = a1
    u170 = false

    require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("MenuTools")).HideRoot()

    local v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").PlayerActivesGui).GetActive()

    if v1 then
        v1:Hide()
    end

    require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").TileDisplay).Hide()
    require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("WorldAndToys")):WaitForChild("Activatables")).HideButton()

    CameraTools.CameraType = "Scriptable"
    u156 = a2
    v1 = XmasTreeTools.GetTree()
    u160.Value = CFrame.new(v1.AttachFarView.WorldPosition, v1.AttachCenter.WorldPosition)
    local Value = script.ActiveSlot.Value
    local u109 = u169[Value]
    local CamCFrame = u169[Value].CamCFrame

    task.spawn(function()
        -- Line: 54
        -- upvalues: u109 (val), CamCFrame (val), u166 (upval), TweenService (upval), u160 (upval)
        -- upvalues: XmasTreeTools (upval), u170 (upval)
        script.Sleighbells:Play()

        local v1 = script.SlotSparkles:Clone()
        v1.CFrame = u109.SlotCFrame
        v1.Parent = workspace.Particles
        u166 = TweenService:Create(
            u160,
            TweenInfo.new(1.75, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
            {Value = CamCFrame}
        )

        u166:Play()
        wait(1.5)

        v1.Sparkles.Rate = 30
        wait(0.4)
        script.XmasBell:Play()

        ;(require(((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("LocalFX")))).ClientRun(
            "OrbExplode",
            {
                Pos = u109.SlotCFrame.Position,
                Radius = 8,
                Color = Color3.fromRGB(239, 241, 150),
                Dur = 0.9,
            }
        )

        wait(0.1)
        XmasTreeTools.LocalCreateActiveOrnamentModels()
        wait(1.7)
        v1:Destroy()

        u170 = true
    end)

    require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("LocalCameraTools")).DisablePlayerMovement()
end

function Update.OnInvoke(a1, a2) -- Line: 83; upvalues: u156 (ref), u0 (val)
    u156 = a2
    return u0.Update(a1, a2)
end

function Close.OnInvoke(a1, a2) -- Line: 88; upvalues: u166 (ref)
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

    local v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").PlayerActivesGui).GetActive()

    if v1 then
        v1:Reveal()
    end

    require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("MenuTools")).ShowRoot()
    require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").TileDisplay).Show()
    require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("WorldAndToys")):WaitForChild("Activatables")).ShowButton()
end