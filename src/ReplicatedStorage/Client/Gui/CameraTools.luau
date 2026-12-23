--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Gui.CameraTools
-- Decompile time: 1.94 ms

local u0 = {}
u0.Cutscenes = require(script.CameraCutScenes)
u0.CameraType = "Custom"
u0.CFrame = nil
u0.PlayerFrozen = false
local u8 = {}

function u0.Init(a1) -- Line: 8; upvalues: u8 (val)
    local v1

    for i, v in ipairs((a1.Parent:WaitForChild("Controllers"):GetChildren())) do
        v1 = {}

        for i2, i3 in ipairs(v:GetChildren()) do
            if i3:IsA("BindableFunction") then
                local CurrentCamera = workspace.CurrentCamera
                local LocalPlayer = game.Players.LocalPlayer

                v1[i3.Name] = function(a1) -- Line: 17; upvalues: i3 (val), LocalPlayer (val), CurrentCamera (val)
                    i3:Invoke(LocalPlayer, CurrentCamera, a1)
                end
            end
        end

        u8[v.Name] = v1
    end
end

function u0.GetActiveCamState() -- Line: 26
    local LocalPlayer = game:GetService("Players").LocalPlayer

    if LocalPlayer then
        return LocalPlayer.PlayerGui.Camera.CamState.Value
    end

    return nil
end

function u0.SetActiveCamState(a1) -- Line: 34
    local LocalPlayer = game:GetService("Players").LocalPlayer

    if not LocalPlayer then
        return nil
    end

    LocalPlayer.PlayerGui.Camera.CamState.Value = a1
end

local u12 = 0

local function getPlayerControls() -- Line: 42
    local LocalPlayer = game:GetService("Players").LocalPlayer

    if LocalPlayer and LocalPlayer.Character then
        local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts")
        local v1 = PlayerScripts and PlayerScripts:FindFirstChild("PlayerModule")

        if not v1 then
            return nil
        end

        local success, err = pcall(require, v1)

        if not success then
            warn("[CameraTools] Failed to require PlayerModule:", err)
            return nil
        end

        if type(err) == "table" and type(err.GetControls) == "function" then
            local success_2, err_2 = pcall(err.GetControls, err)

            if success_2 then
                return err_2
            end

            warn("[CameraTools] PlayerModule:GetControls() failed:", err_2)

            return nil
        end

        return nil
    end

    return nil
end

local function setPlayerControlsEnabled(a1) -- Line: 67; upvalues: getPlayerControls (val)
    local v1 = getPlayerControls()

    if not v1 then
        return
    end

    if not a1 then
        if type(v1.Disable) == "function" then
            local success_2, err_2 = pcall(v1.Disable, v1)

            if not success_2 then
                warn("[CameraTools] Player controls Disable failed:", err_2)
            end
        end

        return
    end

    if type(v1.Enable) == "function" then
        local success, err = pcall(v1.Enable, v1, true)

        if not success then
            warn("[CameraTools] Player controls Enable failed:", err)
        end
    end
end

function u0.DisablePlayerMovement() -- Line: 86; upvalues: u12 (ref), getPlayerControls (val), u0 (val)
    u12 = u12 + 1

    if u12 > 0 then
        if u12 == 1 then
            local v1 = getPlayerControls()

            if v1 and type(v1.Disable) == "function" then
                local success, err = pcall(v1.Disable, v1)

                if not success then
                    warn("[CameraTools] Player controls Disable failed:", err)
                end
            end
        end

        u0.PlayerFrozen = true
    end
end

function u0.EnablePlayerMovement() -- Line: 96; upvalues: u12 (ref), u0 (val), getPlayerControls (val)
    u12 = math.max(0, u12 - 1)

    if u12 <= 0 then
        u0.PlayerFrozen = false
        local v1 = getPlayerControls()

        if not v1 then
            return
        end

        if type(v1.Enable) == "function" then
            local success, err = pcall(v1.Enable, v1, true)

            if not success then
                warn("[CameraTools] Player controls Enable failed:", err)
            end
        end
    end
end

function u0.ForceEnableMovement() -- Line: 107; upvalues: u12 (ref), u0 (val), getPlayerControls (val)
    u12 = 0
    u0.PlayerFrozen = false
    local v1 = getPlayerControls()

    if not v1 then
        return
    end

    if type(v1.Enable) == "function" then
        local success, err = pcall(v1.Enable, v1, true)

        if not success then
            warn("[CameraTools] Player controls Enable failed:", err)
        end
    end
end

function u0.EnableBlur(a1, a2) -- Line: 112
    local CameraBlur = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("CameraBlur"))
    CameraBlur.Enable(
        a1,
        a2
            and function() -- Line: 114; upvalues: a2 (val), CameraBlur (val)
                a2()
                CameraBlur.RemoveCloseCallback(wrappedCloseCallback)
            end
            or nil
    )
end

function u0.DisableBlur(a1) -- Line: 121
    require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("CameraBlur")).Disable(a1)
end

function u0.Call(a1, a2, a3) -- Line: 124; upvalues: u8 (val)
    local v1 = u8[a1]

    if not v1 then
        return nil
    end

    local v2 = v1[a2]

    if v2 then
        return v2(a3)
    end

    return nil
end

function u0.UpdateCutscenes() -- Line: 138; upvalues: u0 (val)
    return u0.Cutscenes.Update()
end

function u0.GetActiveCamera() -- Line: 142
    return workspace.Camera
end

function u0.GetActiveCFrame() -- Line: 145
    return workspace.CurrentCamera.CFrame
end

return u0