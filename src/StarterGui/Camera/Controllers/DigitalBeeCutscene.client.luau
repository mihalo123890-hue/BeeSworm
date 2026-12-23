--[decompiled]
-- Script path: game:GetService("StarterGui").Camera.Controllers.DigitalBeeCutscene
-- Decompile time: 1.23 ms

local u0 = {}
local CameraTools = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("CameraTools"))
local TweenService = game:GetService("TweenService")
local XmasTreeTools = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Cosmetics")):WaitForChild("XmasTreeTools"))

require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Cosmetics")):WaitForChild("XmasOrnamentTypes"))

local Init = script:WaitForChild("Init")
local Update = script:WaitForChild("Update")
local Close = script:WaitForChild("Close")
local LocalPlayer = game:GetService("Players").LocalPlayer

;(LocalPlayer:WaitForChild("PlayerGui")):WaitForChild("ScreenGui")
LocalPlayer:WaitForChild("PlayerScripts")

local u96 = nil
local CFrameValue = Instance.new("CFrameValue")

TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

local u105 = nil
XmasTreeTools.GetSlots()

local u108 = false

function u0.Update(a1, a2) -- Line: 18; upvalues: u108 (ref), CameraTools (val), CFrameValue (val)
    if u108 then
        u108 = false
        return "Default"
    end

    CameraTools.CFrame = CFrameValue.Value
end

function Init.OnInvoke(a1, a2)
    -- Line: 26
    -- upvalues: LocalPlayer (ref), u108 (ref), CameraTools (val), u96 (ref), CFrameValue (val), u105 (ref)
    -- upvalues: TweenService (val)
    LocalPlayer = a1
    u108 = false

    require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").GuiTools).HideAll()

    CameraTools.CameraType = "Scriptable"
    u96 = a2
    local DBCave = workspace.Map.Buildings.DBCave
    local v1 = CFrame.new(DBCave.DBCamPos.Position, DBCave.DBCamTarget.Position)
    CFrameValue.Value = CameraTools.GetActiveCFrame()
    u105 = TweenService:Create(
        CFrameValue,
        TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
        {Value = v1}
    )

    u105:Play()
    require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("LocalCameraTools")).DisablePlayerMovement()
end

function Update.OnInvoke(a1, a2) -- Line: 44; upvalues: u96 (ref), u0 (val)
    u96 = a2
    return u0.Update(a1, a2)
end

function Close.OnInvoke(a1, a2) -- Line: 49; upvalues: u105 (ref)
    local Character = a1.Character
    local Humanoid = false

    if Character ~= nil then
        Humanoid = Character:FindFirstChild("Humanoid")
    end

    if Humanoid then
        Humanoid:ChangeState(Enum.HumanoidStateType.PlatformStanding)
    end

    require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("LocalCameraTools")).EnablePlayerMovement()

    if u105 ~= nil then
        u105:Cancel()

        u105 = nil
    end

    require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").GuiTools).ShowAll()
end