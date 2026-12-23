--[decompiled]
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.ShiftGUI
-- Decompile time: 3.17 ms

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ContextActionService = game:GetService("ContextActionService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local TouchEnabled = UserInputService.TouchEnabled
local Character = LocalPlayer.Character

if not Character then
    Character = LocalPlayer.CharacterAdded:Wait()
end

local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
local Humanoid = Character:WaitForChild("Humanoid")
local CurrentCamera = workspace.CurrentCamera
local ShiftLockButton = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("ShiftLockButton", 10)

if not ShiftLockButton then
    return
end

local u54 = ShiftLockButton:WaitForChild("MouseLockLabel", 10)

if not u54 then
    return
end

local u55 = {OFF = "rbxasset://textures/ui/mouseLock_off@2x.png", ON = "rbxasset://textures/ui/mouseLock_on@2x.png"}
CFrame.new(1.7, 0, 0)
CFrame.new(-1.7, 0, 0)

local u66 = nil
local u67 = false
local u73 = LocalPlayer:GetAttribute("SuppressShiftLockForDialogue") == true
local u74 = false

local function updateButton() -- Line: 30; upvalues: u54 (val), TouchEnabled (val), u73 (ref), u67 (ref)
    u54.Visible = TouchEnabled and not u73
    u54.Image = if not u67 then
        "rbxasset://textures/ui/mouseLock_off@2x.png"
    else
        "rbxasset://textures/ui/mouseLock_on@2x.png"
end

local function stopShiftLock(a1)
    -- Line: 35
    -- upvalues: u66 (ref), u67 (ref), Humanoid (ref), CurrentCamera (ref), u54 (val), TouchEnabled (val), u73 (ref)
    -- upvalues: u55 (val)
    if u66 ~= nil then end

    if u66 then
        u66:Disconnect()

        u66 = nil
    end

    u67 = false

    if Humanoid then
        Humanoid.AutoRotate = true
        Humanoid.CameraOffset = Vector3.new(0, 0, 0)
    end

    CurrentCamera = workspace.CurrentCamera
    u54.Visible = TouchEnabled and not u73
    local ON = u67 and u55.ON or u55.OFF
    u54.Image = ON
end

local function startShiftLock()
    -- Line: 50
    -- upvalues: CurrentCamera (ref), u73 (ref), u66 (ref), u54 (val), TouchEnabled (val), u67 (ref), u55 (val)
    -- upvalues: Humanoid (ref), RunService (val), HumanoidRootPart (ref)
    local ON_2, v1
    CurrentCamera = workspace.CurrentCamera

    if not u73 and not u66 then
        if CurrentCamera and CurrentCamera.CameraType == Enum.CameraType.Scriptable then
            u54.Visible = TouchEnabled and not u73
            v1 = u54
            ON_2 = u67 and u55.ON or u55.OFF
            v1.Image = ON_2

            return
        end

        u67 = true

        if Humanoid then
            Humanoid.CameraOffset = Vector3.new(1.7000000476837158, 0, 0)
        end

        u66 = RunService.RenderStepped:Connect(function()
            -- Line: 60
            -- upvalues: CurrentCamera (upval), u73 (upval), u66 (upval), u67 (upval), Humanoid (upval), u54 (upval)
            -- upvalues: TouchEnabled (upval), u55 (upval), HumanoidRootPart (upval)
            local ON, v1
            CurrentCamera = workspace.CurrentCamera

            if u73 then
                if u66 ~= nil then end

                if u66 then
                    u66:Disconnect()

                    u66 = nil
                end

                u67 = false

                if Humanoid then
                    Humanoid.AutoRotate = true
                    Humanoid.CameraOffset = Vector3.new(0, 0, 0)
                end

                CurrentCamera = workspace.CurrentCamera
                u54.Visible = TouchEnabled and not u73
                v1 = u54
                ON = u67 and u55.ON or u55.OFF
                v1.Image = ON

                return
            end

            if CurrentCamera and CurrentCamera.CameraType == Enum.CameraType.Scriptable then
                if u66 ~= nil then end

                if u66 then
                    u66:Disconnect()

                    u66 = nil
                end

                u67 = false

                if Humanoid then
                    Humanoid.AutoRotate = true
                    Humanoid.CameraOffset = Vector3.new(0, 0, 0)
                end

                CurrentCamera = workspace.CurrentCamera
                u54.Visible = TouchEnabled and not u73
                v1 = u54
                ON = u67 and u55.ON or u55.OFF
                v1.Image = ON

                return
            end

            if Humanoid then
                Humanoid.AutoRotate = false
            end

            u54.Image = "rbxasset://textures/ui/mouseLock_on@2x.png"

            if HumanoidRootPart and CurrentCamera then
                local LookVector = CurrentCamera.CFrame.LookVector
                v1 = Vector3.new(LookVector.X, 0, LookVector.Z)

                if 0.001 < v1.Magnitude then
                    HumanoidRootPart.CFrame = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart.Position + v1.Unit)
                end
            end
        end)
        u54.Visible = TouchEnabled and not u73
        v1 = u54
        local ON = u67 and u55.ON or u55.OFF
        v1.Image = ON

        return
    end

    u54.Visible = TouchEnabled and not u73
    v1 = u54
    ON_2 = u67 and u55.ON or u55.OFF
    v1.Image = ON_2
end

local function toggleShiftLock(a1, a2)
    -- Line: 81
    -- upvalues: u73 (ref), u67 (ref), u66 (ref), Humanoid (ref), CurrentCamera (ref), u54 (val), TouchEnabled (val)
    -- upvalues: u55 (val), startShiftLock (val)
    if a2 and a2 ~= Enum.UserInputState.Begin then
        return Enum.ContextActionResult.Pass
    end

    if u73 then
        return Enum.ContextActionResult.Sink
    end

    if not u67 then
        startShiftLock()
    else
        if u66 ~= nil then end

        if u66 then
            u66:Disconnect()

            u66 = nil
        end

        u67 = false

        if Humanoid then
            Humanoid.AutoRotate = true
            Humanoid.CameraOffset = Vector3.new(0, 0, 0)
        end

        CurrentCamera = workspace.CurrentCamera
        u54.Visible = TouchEnabled and not u73
        local ON = u67 and u55.ON or u55.OFF
        u54.Image = ON
    end

    return Enum.ContextActionResult.Sink
end

local function setSuppressed(a1)
    -- Line: 96
    -- upvalues: u73 (ref), u54 (val), TouchEnabled (val), u67 (ref), u55 (val), u74 (ref), u66 (ref), Humanoid (ref)
    -- upvalues: CurrentCamera (ref), startShiftLock (val)
    local v1 = a1 == true

    if u73 == v1 then
        u54.Visible = TouchEnabled and not u73
        local ON = u67 and u55.ON or u55.OFF
        u54.Image = ON

        return
    end

    u73 = v1

    if not u73 then
        local v2 = u74
        u74 = false
        u54.Visible = TouchEnabled and not u73
        local ON_3 = u67 and u55.ON or u55.OFF
        u54.Image = ON_3

        if v2 then
            task.defer(function() -- Line: 111; upvalues: u73 (upval), startShiftLock (upval)
                if not u73 then
                    startShiftLock()
                end
            end)
        end
    else
        u74 = u67

        if u66 ~= nil then end

        if u66 then
            u66:Disconnect()

            u66 = nil
        end

        u67 = false

        if Humanoid then
            Humanoid.AutoRotate = true
            Humanoid.CameraOffset = Vector3.new(0, 0, 0)
        end

        CurrentCamera = workspace.CurrentCamera
        u54.Visible = TouchEnabled and not u73
        local ON_2 = u67 and u55.ON or u55.OFF
        u54.Image = ON_2
    end

    u54.Visible = TouchEnabled and not u73
    local ON_4 = u67 and u55.ON or u55.OFF
    u54.Image = ON_4
end

LocalPlayer.CharacterAdded:Connect(function(a1)
    -- Line: 121
    -- upvalues: Character (ref), HumanoidRootPart (ref), Humanoid (ref), u73 (ref), u67 (ref), u66 (ref)
    -- upvalues: CurrentCamera (ref), u54 (val), TouchEnabled (val), u55 (val), startShiftLock (val)
    Character = a1
    HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
    Humanoid = Character:WaitForChild("Humanoid")

    if not u73 and u67 then
        if u66 ~= nil then end

        if u66 then
            u66:Disconnect()

            u66 = nil
        end

        u67 = false

        if Humanoid then
            Humanoid.AutoRotate = true
            Humanoid.CameraOffset = Vector3.new(0, 0, 0)
        end

        CurrentCamera = workspace.CurrentCamera
        u54.Visible = TouchEnabled and not u73
        local ON = u67 and u55.ON or u55.OFF
        u54.Image = ON

        startShiftLock()
    end
end)

u54.Image = "rbxasset://textures/ui/mouseLock_off@2x.png"
u54.Visible = TouchEnabled and not u73
local ON = u67 and u55.ON or u55.OFF
u54.Image = ON

setSuppressed(u73)

;(LocalPlayer:GetAttributeChangedSignal("SuppressShiftLockForDialogue")):Connect(function()
    -- Line: 134
    -- upvalues: setSuppressed (val), LocalPlayer (val)
    setSuppressed(LocalPlayer:GetAttribute("SuppressShiftLockForDialogue") == true)
end)

u54.MouseButton1Click:Connect(function()
    -- Line: 141
    -- upvalues: u73 (ref), u67 (ref), u66 (ref), Humanoid (ref), CurrentCamera (ref), u54 (val), TouchEnabled (val)
    -- upvalues: u55 (val), startShiftLock (val)
    local Begin = Enum.UserInputState.Begin

    if Begin and Begin ~= Enum.UserInputState.Begin then
        local Pass = Enum.ContextActionResult.Pass
        return
    end

    if u73 then
        local Sink = Enum.ContextActionResult.Sink
        return
    end

    if not u67 then
        startShiftLock()
    else
        if u66 ~= nil then end

        if u66 then
            u66:Disconnect()

            u66 = nil
        end

        u67 = false

        if Humanoid then
            Humanoid.AutoRotate = true
            Humanoid.CameraOffset = Vector3.new(0, 0, 0)
        end

        CurrentCamera = workspace.CurrentCamera
        u54.Visible = TouchEnabled and not u73
        local ON = u67 and u55.ON or u55.OFF
        u54.Image = ON
    end

    local Sink_2 = Enum.ContextActionResult.Sink
end)

ContextActionService:BindAction("XboxShiftLockL3", toggleShiftLock, false, Enum.KeyCode.ButtonL3)