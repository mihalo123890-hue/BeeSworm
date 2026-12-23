--[decompiled]
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.CameraAlignmentKeys
-- Decompile time: 1.63 ms

local ContextActionService = game:GetService("ContextActionService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local v1 = Enum.ContextActionPriority.High.Value + 1
local u28 = Players.LocalPlayer:WaitForChild("PlayerGui")
local u29 = 0

local function isDefaultCameraState() -- Line: 16; upvalues: u28 (val)
    local Camera = u28:FindFirstChild("Camera")
    local CamState = Camera and Camera:FindFirstChild("CamState")

    return not CamState or CamState.Value == "Default"
end

local function canAlignCamera() -- Line: 22; upvalues: UserInputService (val), u28 (val)
    local CurrentCamera = workspace.CurrentCamera
    local v1 = false

    if CurrentCamera ~= nil then
        v1 = false

        if CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
            v1 = false

            if UserInputService:GetFocusedTextBox() == nil then
                local Camera = u28:FindFirstChild("Camera")
                local CamState = Camera and Camera:FindFirstChild("CamState")
                v1 = not CamState or CamState.Value == "Default"
            end
        end
    end

    return v1
end

RunService:BindToRenderStep(
    "BSSCameraAlignmentApply",
    Enum.RenderPriority.Camera.Value + 1,
    function() -- Line: 30; upvalues: u29 (ref), UserInputService (val), u28 (val)
        if u29 == 0 then
            return
        end

        local v1 = u29
        u29 = 0
        local CurrentCamera = workspace.CurrentCamera
        local v2 = false

        if CurrentCamera ~= nil then
            v2 = false

            if CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
                v2 = false

                if UserInputService:GetFocusedTextBox() == nil then
                    local Camera = u28:FindFirstChild("Camera")
                    local CamState = Camera and Camera:FindFirstChild("CamState")
                    v2 = not CamState or CamState.Value == "Default"
                end
            end
        end

        if not v2 then
            return
        end

        local CurrentCamera_2 = workspace.CurrentCamera
        local LookVector = CurrentCamera_2.CFrame.LookVector
        local v3 = Vector3.new(LookVector.X, 0, LookVector.Z)

        if v3.Magnitude < 0.0001 then
            return
        end

        local Unit = v3.Unit
        local v4 = math.atan2(-Unit.X, -Unit.Z)
        v3 = v4 / 0.7853981633974483
        local v5 = if not (v1 > 0) then
            math.ceil(v3 - 0.0001) + v1
        else
            math.floor(v3 + 0.0001) + v1
        v3 = v5 * 0.7853981633974483 - v4
        v4 = CFrame.new(CurrentCamera_2.Focus.Position)
        CurrentCamera_2.CFrame = v4 * CFrame.Angles(0, v3, 0)
            * v4:ToObjectSpace(CurrentCamera_2.CFrame)
    end
)

local Comma = Enum.KeyCode.Comma
local Period = Enum.KeyCode.Period

ContextActionService:BindActionAtPriority(
    "BSSCameraAlignment",
    function(a1, a2, a3) -- Line: 66; upvalues: UserInputService (val), u28 (val), u29 (ref)
        if UserInputService:GetFocusedTextBox() == nil then
            local Camera = u28:FindFirstChild("Camera")
            local CamState = Camera and Camera:FindFirstChild("CamState")

            if not CamState or CamState.Value == "Default" then
                if a2 == Enum.UserInputState.Begin then
                    if a3.KeyCode == Enum.KeyCode.Comma then
                        u29 = u29 + 1
                    elseif a3.KeyCode == Enum.KeyCode.Period then
                        u29 = u29 - 1
                    end
                end

                return Enum.ContextActionResult.Sink
            end
        end

        return Enum.ContextActionResult.Pass
    end,
    false,
    v1,
    Comma,
    Period
)