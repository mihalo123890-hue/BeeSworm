--[decompiled]
-- Script path: game:GetService("StarterGui").ShiftLockButton.MouseLockLabel.ShiftGUI
-- Decompile time: 1.14 ms

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ContextActionService = game:GetService("ContextActionService")
local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
local Humanoid = Character.Humanoid
local CurrentCamera = workspace.CurrentCamera
local Parent = script.Parent
uis = game:GetService("UserInputService")
ismobile = uis.TouchEnabled
Parent.Visible = ismobile
local u48 = CFrame.new(1.7, 0, 0)
local u53 = CFrame.new(-1.7, 0, 0)
Parent.Image = "rbxasset://textures/ui/mouseLock_off@2x.png"
local u55 = false

function ShiftLock()
    -- Line: 22
    -- upvalues: u55 (ref), Humanoid (val), Parent (val), CurrentCamera (val), u53 (val), RunService (val)
    -- upvalues: HumanoidRootPart (val), u48 (val)
    if not u55 then
        u55 = RunService.RenderStepped:Connect(function()
            -- Line: 34
            -- upvalues: Humanoid (upval), Parent (upval), HumanoidRootPart (upval), CurrentCamera (upval), u48 (upval)
            Humanoid.AutoRotate = false
            Parent.Image = "rbxasset://textures/ui/mouseLock_on@2x.png"
            local v1 = CurrentCamera
            HumanoidRootPart.CFrame = CFrame.new(HumanoidRootPart.Position, (Vector3.new(v1.CFrame.LookVector.X * 900000, HumanoidRootPart.Position.Y, v1.CFrame.LookVector.Z * 900000)))
            CurrentCamera.CFrame = CurrentCamera.CFrame * u48
        end)
        return
    end

    Humanoid.AutoRotate = true
    Parent.Image = "rbxasset://textures/ui/mouseLock_off@2x.png"
    CurrentCamera.CFrame = CurrentCamera.CFrame * u53

    pcall(function() -- Line: 28; upvalues: u55 (upval)
        u55:Disconnect()

        u55 = nil
    end)
end

ContextActionService:BindAction("ShiftLOCK", ShiftLock, false, "On")
ContextActionService:SetPosition("ShiftLOCK", (UDim2.new(0.8, 0, 0.8, 0)))

Parent.MouseButton1Click:Connect(function()
    -- Line: 52
    -- upvalues: u55 (ref), Humanoid (val), Parent (val), CurrentCamera (val), u53 (val), RunService (val)
    -- upvalues: HumanoidRootPart (val), u48 (val)
    if not u55 then
        u55 = RunService.RenderStepped:Connect(function()
            -- Line: 64
            -- upvalues: Humanoid (upval), Parent (upval), HumanoidRootPart (upval), CurrentCamera (upval), u48 (upval)
            Humanoid.AutoRotate = false
            Parent.Image = "rbxasset://textures/ui/mouseLock_on@2x.png"
            local v1 = CurrentCamera
            HumanoidRootPart.CFrame = CFrame.new(HumanoidRootPart.Position, (Vector3.new(v1.CFrame.LookVector.X * 900000, HumanoidRootPart.Position.Y, v1.CFrame.LookVector.Z * 900000)))
            CurrentCamera.CFrame = CurrentCamera.CFrame * u48
        end)
        return
    end

    Humanoid.AutoRotate = true
    Parent.Image = "rbxasset://textures/ui/mouseLock_off@2x.png"
    CurrentCamera.CFrame = CurrentCamera.CFrame * u53

    pcall(function() -- Line: 58; upvalues: u55 (upval)
        u55:Disconnect()

        u55 = nil
    end)
end)

return {}