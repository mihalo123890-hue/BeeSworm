--[decompiled]
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.ShiftLockLocalScript
-- Decompile time: 2.55 ms

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local GameSettings = UserSettings().GameSettings
local u13 = {}

while not Players.LocalPlayer do
    task.wait()
end

local LocalPlayer = Players.LocalPlayer
local u22 = LocalPlayer:GetMouse()

LocalPlayer:WaitForChild("PlayerGui")

local u27 = nil
local u133 = false
local u29 = false
u13.OnShiftLockToggled = Instance.new("BindableEvent")
local DevEnableMouseLock = not UserInputService.TouchEnabled

if DevEnableMouseLock then
    DevEnableMouseLock = LocalPlayer.DevEnableMouseLock
end

if DevEnableMouseLock then
    DevEnableMouseLock = if GameSettings.ControlMode ~= Enum.ControlMode.MouseLockSwitch then
        false
    else
        if LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.ClickToMove then
            false
        else
            if GameSettings.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove then
                false
            else
                LocalPlayer.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable
end

function u13.IsShiftLocked(a1) -- Line: 24; upvalues: DevEnableMouseLock (ref)
    return DevEnableMouseLock and true
end

function u13.SetIsInFirstPerson(a1, a2) -- Line: 32; upvalues: u29 (ref)
    u29 = a2
end

local function v_u_16(a1, a2) -- Line: 36
    if not a2
        and a1.UserInputType == Enum.UserInputType.Keyboard
        and a1.KeyCode ~= Enum.KeyCode.LeftShift
        and a1.KeyCode == Enum.KeyCode.RightShift then end
end

GameSettings.Changed:connect(function(a1)
    -- Line: 43
    -- upvalues: GameSettings (val), DevEnableMouseLock (ref), u22 (val), u27 (ref), u133 (ref), u13 (val)
    -- upvalues: LocalPlayer (val), UserInputService (val), v_u_16 (val)
    if a1 == "ControlMode" then
        if GameSettings.ControlMode ~= Enum.ControlMode.MouseLockSwitch then
            DevEnableMouseLock = false
            u22.Icon = ""

            if u27 then
                u27:disconnect()

                u27 = nil
            end

            u133 = false
            u13.OnShiftLockToggled:Fire()

            return
        end

        DevEnableMouseLock = LocalPlayer.DevEnableMouseLock
            and (if GameSettings.ControlMode ~= Enum.ControlMode.MouseLockSwitch then
                false
            else
                if LocalPlayer.DevComputerMovementMode
                    == Enum.DevComputerMovementMode.ClickToMove then
                    false
                else
                    if GameSettings.ComputerMovementMode
                        == Enum.ComputerMovementMode.ClickToMove then
                        false
                    else
                        LocalPlayer.DevComputerMovementMode
                            ~= Enum.DevComputerMovementMode.Scriptable)

        if DevEnableMouseLock then
            u13.OnShiftLockToggled:Fire()

            if not u133 then
                u27 = UserInputService.InputBegan:connect(v_u_16)
                u133 = true

                return
            end
        end

        return
    end

    if a1 == "ComputerMovementMode" then
        if GameSettings.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove then
            DevEnableMouseLock = false
            u22.Icon = ""

            if u27 then
                u27:disconnect()

                u27 = nil
            end

            u133 = false
            u13.OnShiftLockToggled:Fire()

            return
        end

        DevEnableMouseLock = LocalPlayer.DevEnableMouseLock
            and (if GameSettings.ControlMode ~= Enum.ControlMode.MouseLockSwitch then
                false
            else
                if LocalPlayer.DevComputerMovementMode
                    == Enum.DevComputerMovementMode.ClickToMove then
                    false
                else
                    if GameSettings.ComputerMovementMode
                        == Enum.ComputerMovementMode.ClickToMove then
                        false
                    else
                        LocalPlayer.DevComputerMovementMode
                            ~= Enum.DevComputerMovementMode.Scriptable)

        if DevEnableMouseLock then
            u13.OnShiftLockToggled:Fire()

            if not u133 then
                u27 = UserInputService.InputBegan:connect(v_u_16)
                u133 = true
            end
        end
    end
end)

LocalPlayer.Changed:connect(function(a1)
    -- Line: 108
    -- upvalues: LocalPlayer (val), DevEnableMouseLock (ref), u22 (val), u27 (ref), u133 (ref), u13 (val)
    -- upvalues: GameSettings (val), UserInputService (val), v_u_16 (val)
    if a1 == "DevEnableMouseLock" then
        if not LocalPlayer.DevEnableMouseLock then
            DevEnableMouseLock = false
            u22.Icon = ""

            if u27 then
                u27:disconnect()

                u27 = nil
            end

            u133 = false
            u13.OnShiftLockToggled:Fire()

            return
        end

        DevEnableMouseLock = LocalPlayer.DevEnableMouseLock
            and (if GameSettings.ControlMode ~= Enum.ControlMode.MouseLockSwitch then
                false
            else
                if LocalPlayer.DevComputerMovementMode
                    == Enum.DevComputerMovementMode.ClickToMove then
                    false
                else
                    if GameSettings.ComputerMovementMode
                        == Enum.ComputerMovementMode.ClickToMove then
                        false
                    else
                        LocalPlayer.DevComputerMovementMode
                            ~= Enum.DevComputerMovementMode.Scriptable)

        if DevEnableMouseLock then
            u13.OnShiftLockToggled:Fire()

            if not u133 then
                u27 = UserInputService.InputBegan:connect(v_u_16)
                u133 = true

                return
            end
        end

        return
    end

    if a1 ~= "DevComputerMovementMode" then
        return
    end

    if LocalPlayer.DevComputerMovementMode ~= Enum.DevComputerMovementMode.ClickToMove
        and LocalPlayer.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable then
        DevEnableMouseLock = LocalPlayer.DevEnableMouseLock
            and (if GameSettings.ControlMode ~= Enum.ControlMode.MouseLockSwitch then
                false
            else
                if LocalPlayer.DevComputerMovementMode
                    == Enum.DevComputerMovementMode.ClickToMove then
                    false
                else
                    if GameSettings.ComputerMovementMode
                        == Enum.ComputerMovementMode.ClickToMove then
                        false
                    else
                        LocalPlayer.DevComputerMovementMode
                            ~= Enum.DevComputerMovementMode.Scriptable)

        if DevEnableMouseLock then
            u13.OnShiftLockToggled:Fire()

            if not u133 then
                u27 = UserInputService.InputBegan:connect(v_u_16)
                u133 = true
            end
        end

        return
    end

    DevEnableMouseLock = false
    u22.Icon = ""

    if u27 then
        u27:disconnect()

        u27 = nil
    end

    u133 = false
    u13.OnShiftLockToggled:Fire()
end)

LocalPlayer.CharacterAdded:connect(function(a1) -- Line: 173; upvalues: UserInputService (val)
    local TouchEnabled = UserInputService.TouchEnabled
end)

if not UserInputService.TouchEnabled then
    local DevEnableMouseLock_2 = LocalPlayer.DevEnableMouseLock
        and (if GameSettings.ControlMode ~= Enum.ControlMode.MouseLockSwitch then
            false
        else
            if LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.ClickToMove then
                false
            else
                if GameSettings.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove then
                    false
                else
                    LocalPlayer.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable)

    if DevEnableMouseLock_2 then
        UserInputService.InputBegan:connect(v_u_16)

        u133 = true
    end
end

DevEnableMouseLock = LocalPlayer.DevEnableMouseLock

if DevEnableMouseLock then
    DevEnableMouseLock = false

    if GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch then
        DevEnableMouseLock = false

        if LocalPlayer.DevComputerMovementMode ~= Enum.DevComputerMovementMode.ClickToMove then
            DevEnableMouseLock = false

            if GameSettings.ComputerMovementMode ~= Enum.ComputerMovementMode.ClickToMove then
                DevEnableMouseLock = LocalPlayer.DevComputerMovementMode
                    ~= Enum.DevComputerMovementMode.Scriptable
            end
        end
    end
end

if DevEnableMouseLock then
    u13.OnShiftLockToggled:Fire()

    if not u133 then
        UserInputService.InputBegan:connect(v_u_16)
    end
end

return u13