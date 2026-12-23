--[decompiled]
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.Controls
-- Decompile time: 2.62 ms

local Events = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))
local Parachutes = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Parachutes"))
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = game.Players.LocalPlayer
local u46 = nil
local u47 = nil
local u48 = false
local u49 = false
local JumpPower = nil
local ClientStatCache = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache"))
local u70 = 0
local u71 = 0
local u72 = nil

local function v_u_31(a1, a2, a3) -- Line: 14; upvalues: u72 (ref), Parachutes (val)
    local EquippedParachute = a2.EquippedParachute

    if EquippedParachute ~= nil and EquippedParachute ~= "None" then
        local Character = a1.Character

        if not Character then
            return
        end

        local Humanoid = Character:FindFirstChildOfClass("Humanoid")

        if not Humanoid then
            return
        end

        if not Humanoid:FindFirstChild("InitiatedStateChange") then
            local BoolValue = Instance.new("BoolValue")
            BoolValue.Name = "InitiatedStateChange"
            BoolValue.Parent = Humanoid

            Humanoid.StateChanged:connect(function(a1, a2) -- Line: 28; upvalues: Character (val), u72 (upval)
                if a2 ~= Enum.HumanoidStateType.Freefall
                    and a2 ~= Enum.HumanoidStateType.Jumping then
                    u72 = nil
                    local SteeringVelocity = Character.PrimaryPart:FindFirstChild("SteeringVelocity")

                    if SteeringVelocity then
                        SteeringVelocity:Destroy()
                    end
                end
            end)
        end

        if a3 == "Close" then
            u72 = nil
            local SteeringVelocity_2 = Character.PrimaryPart:FindFirstChild("SteeringVelocity")

            if not SteeringVelocity_2 then
                return
            end

            SteeringVelocity_2:Destroy()

            return
        end

        if a3 ~= "Open" then
            return
        end

        u72 = Parachutes.Get(a2.EquippedParachute)
        local SteeringVelocity = Character.PrimaryPart:FindFirstChild("SteeringVelocity")

        if not SteeringVelocity then
            SteeringVelocity = Instance.new("BodyVelocity")
            SteeringVelocity.Name = "SteeringVelocity"
            SteeringVelocity.Velocity = Vector3.new()
            SteeringVelocity.MaxForce = Vector3.new(99999, 99999, 99999)
            SteeringVelocity.P = 1250
            SteeringVelocity.Parent = Character.PrimaryPart
        end

        task.spawn(function() -- Line: 57; upvalues: u72 (upval), SteeringVelocity (ref), Character (val)
            local PrimaryPart, v1

            while task.wait(0.1) do
                if u72 == nil or SteeringVelocity == nil then
                    break
                end

                PrimaryPart = Character.PrimaryPart and Character:GetPrimaryPartCFrame()

                if PrimaryPart then
                    v1 = PrimaryPart.lookVector * u72.Speed
                    SteeringVelocity.Velocity = Vector3.new(v1.X, u72.Float, v1.Z)
                end
            end
        end)
    end
end

function onJumpRequest()
    -- Line: 79
    -- upvalues: u49 (ref), u46 (ref), u47 (ref), u72 (ref), ClientStatCache (val), u70 (ref), u71 (ref), u48 (ref)
    -- upvalues: v_u_31 (val), LocalPlayer (val), Events (val)
    if u49 then
        return
    end

    if u46 and u47 then
        local v1 = u46

        if v1:IsDescendantOf(workspace) and (u47:GetState()) ~= Enum.HumanoidStateType.Dead then
            if not u72 then
                local State_2 = u47:GetState()

                if State_2 ~= Enum.HumanoidStateType.Freefall
                    and State_2 ~= Enum.HumanoidStateType.Jumping then
                    u49 = true
                    u47:ChangeState(Enum.HumanoidStateType.Jumping)

                    u49 = false
                end
            end

            v1 = ClientStatCache:Get()
            local EquippedParachute = v1 and v1.EquippedParachute
            local v2 = EquippedParachute and EquippedParachute ~= "None"

            if not v2 then
                return
            end

            u70 = u70 + 1

            if 0.15 <= tick() - u71 and u48 and u70 > 1 then
                v_u_31(LocalPlayer, v1, if not u72 then "Open" else "Close")
                Events.ClientCall("ParachuteCommand", v2)

                u71 = tick()
            end
        end
    end
end

if LocalPlayer.Character then
    local Character = LocalPlayer.Character
    u46 = Character
    u47 = Character:WaitForChild("Humanoid")
    u49 = false
    u48 = false
    JumpPower = u47.JumpPower

    u47.StateChanged:connect(function(a1, a2)
        -- Line: 175
        -- upvalues: u47 (ref), ClientStatCache (val), u48 (ref), LocalPlayer (val), Events (val), u70 (ref)
        local v1

        if a2 ~= Enum.HumanoidStateType.Freefall and a2 ~= Enum.HumanoidStateType.Jumping then
            if u48 then
                local v2
                u48 = false
                v1 = ClientStatCache:Get("EquippedParachute")

                if not v1 then
                    v2 = nil
                elseif v1 ~= "None" then
                    local Character = LocalPlayer.Character
                    v2 = if Character ~= nil then Character:FindFirstChild(v1) else nil
                else
                    v2 = nil
                end

                if v2 then
                    Events.ClientCall("ParachuteCommand", "Close")
                end
            end

            u70 = 0

            return
        end

        if a2 == Enum.HumanoidStateType.Freefall then
            wait(0.2)

            local State = u47 and u47:GetState()

            if State ~= Enum.HumanoidStateType.Freefall
                and State ~= Enum.HumanoidStateType.Jumping then
                return
            end

            v1 = ClientStatCache:Get()

            if v1 and v1.EquippedParachute and v1.EquippedParachute ~= "None" then
                u48 = true
            end
        end
    end)
end

LocalPlayer.CharacterAdded:connect(function(a1)
    -- Line: 123
    -- upvalues: u46 (ref), u47 (ref), u49 (ref), u48 (ref), JumpPower (ref), ClientStatCache (val), LocalPlayer (val)
    -- upvalues: Events (val), u70 (ref)
    u46 = a1
    u47 = a1:WaitForChild("Humanoid")
    u49 = false
    u48 = false
    JumpPower = u47.JumpPower

    u47.StateChanged:connect(function(a1, a2)
        -- Line: 130
        -- upvalues: u47 (upval), ClientStatCache (upval), u48 (upval), LocalPlayer (upval), Events (upval), u70 (upval)
        local v1

        if a2 ~= Enum.HumanoidStateType.Freefall and a2 ~= Enum.HumanoidStateType.Jumping then
            if u48 then
                local v2
                u48 = false
                local v3 = LocalPlayer
                v1 = ClientStatCache:Get("EquippedParachute")

                if not v1 then
                    v2 = nil
                elseif v1 ~= "None" then
                    local Character = v3.Character
                    v2 = if Character ~= nil then Character:FindFirstChild(v1) else nil
                else
                    v2 = nil
                end

                if v2 then
                    Events.ClientCall("ParachuteCommand", "Close")
                end
            end

            u70 = 0

            return
        end

        if a2 == Enum.HumanoidStateType.Freefall then
            wait(0.2)

            local State = u47 and u47:GetState()

            if State ~= Enum.HumanoidStateType.Freefall
                and State ~= Enum.HumanoidStateType.Jumping then
                return
            end

            v1 = ClientStatCache:Get()

            if v1 and v1.EquippedParachute and v1.EquippedParachute ~= "None" then
                u48 = true
            end
        end
    end)
end)

UserInputService.JumpRequest:connect(onJumpRequest)