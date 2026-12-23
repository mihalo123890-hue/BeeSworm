--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Systems.LocalAmulets
-- Decompile time: 3.31 ms

local u0 = {}
require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Amulets")).InitiateModels()

local u22 = {}
local u27 = Color3.fromRGB(38, 255, 31)

local function getArchPosition(a1, a2, a3) -- Line: 5
    if a3 <= 0 then
        return a1.Position + Vector3.new(0, 2, 0)
    end

    return a1:pointToWorldSpace((CFrame.Angles(0, 0, 3.1415 * ((a2 - 1 + 0.5) / a3))) * Vector3.new(5, 0, 0) + Vector3.new(0, 2, 0))
end

local function getAmuletOrientation(a1, a2) -- Line: 12
    if a2 and string.find(a2.Name, "Cog", 1, true) then
        return a1 * CFrame.Angles(1.5707963267948966, 0, 0)
    end

    local Rotate = a2 and a2:FindFirstChild("Rotate")

    return Rotate and a1 * Rotate.Value or a1
end

local function moduleTable(a1) -- Line: 19; upvalues: u27 (val)
    local v1 = (tick() + (a1 or 0)) * 0.25
    local v2 = (math.sin(v1 * 25 + 11.1) + 1) * 127.5
    local v3 = (math.cos(v1 * 11.5213) + 1) * 127.5
    v1 = (math.sin(v1 * 6.1415) + 1) * 127.5

    return (Color3.fromRGB(v2, v3, v1)):Lerp(u27, 0.6)
end

function u0.Init() -- Line: 30; upvalues: u0 (val)
    local Events = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))
    local u19 = {
        Create = u0.CreatePlayerAmulets,
        Destroy = u0.DestroyForPlayer,
        InitChar = u0.InitPlayerCharacter,
    }

    Events.ClientListen(
        "LocalAmuletEvent",
        function(a1, a2) -- Line: 38; upvalues: u19 (val)
            local v1 = u19[a1]

            if v1 then
                v1(unpack(a2))
            end
        end
    )

    ;(game:GetService("Players")).PlayerRemoving:Connect(u0.DestroyForPlayer)

    local v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("UpdateLoop")).new()
    v1:Register(10, (((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("LocalAmulets"), "UpdateAnimation", true)
    v1:Register(20, (((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("LocalAmulets"), "UpdateColors", true)
    v1:Run()
end

function u0.CreatePlayerAmulets(a1, a2) -- Line: 51; upvalues: u0 (val), u22 (val), getAmuletOrientation (val)
    local BodyGyro, BodyPosition, v1, v2
    u0.DestroyForPlayer(a1)

    local v3 = {}
    u22[a1] = v3
    local Amulets = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Amulets"))
    local v4 = a1

    for i, v in ipairs(a2) do
        v2 = Amulets.CreateModel(v)

        if v2 then
            v1 = Amulets.GetGroup(v)

            if v1 then
                v2:SetAttribute("AmuletGroup", v1)
            end

            v2:SetAttribute("AmuletType", v)
            v2:SetAttribute("OwnerUserId", v4.UserId)

            v2.Parent = game.Workspace.Amulets
            v3[i] = v2

            if v2.PrimaryPart then
                BodyPosition = v2.PrimaryPart:FindFirstChildOfClass("BodyPosition")

                if BodyPosition then
                    BodyPosition.MaxForce = Vector3.new((1 / 0), (1 / 0), (1 / 0))
                end

                BodyGyro = v2.PrimaryPart:FindFirstChildOfClass("BodyGyro")

                if BodyGyro then
                    BodyGyro.MaxTorque = Vector3.new((1 / 0), (1 / 0), (1 / 0))
                end
            end
        end
    end

    local Character = v4.Character
    local v5 = if not Character then nil else Character:GetPrimaryPartCFrame()

    if v5 then
        local v6, v7

        for i2, i3 in ipairs(v3) do
            v7 = #v3
            v6 = CFrame.new(if not (v7 <= 0) then v5:pointToWorldSpace((CFrame.Angles(0, 0, 3.1415 * ((i2 - 1 + 0.5) / v7))) * Vector3.new(5, 0, 0) + Vector3.new(0, 2, 0)) else v5.Position + Vector3.new(0, 2, 0))

            i3:SetPrimaryPartCFrame(v6)

            i3.PrimaryPart.BodyPosition.Position = v1

            if i3.PrimaryPart:FindFirstChild("BodyGyro") then
                i3.PrimaryPart.BodyGyro.CFrame = getAmuletOrientation(v5, i3)
            end

            if i3.PrimaryPart:FindFirstChild("ColorChange") then
                v1 = math.random() * 4
                v7 = Instance.new("NumberValue")
                v7.Name = "ColorTimeOffset"
                v7.Value = v1
                v7.Parent = i3
            end
        end
    end
end

function u0.DestroyForPlayer(a1) -- Line: 106; upvalues: u22 (val)
    local v1 = u22[a1]

    if v1 then
        for i, v in ipairs(v1) do
            v:Destroy()
        end

        u22[a1] = nil
    end
end

function u0.InitPlayerCharacter(a1, a2) -- Line: 116; upvalues: u22 (val), getAmuletOrientation (val)
    local v1 = u22[a1]

    if v1 ~= nil and not (#v1 <= 0) then
        local v2, v3, v4
        local Character = a2 or a1.Character

        if not Character or not Character.PrimaryPart then
            return
        end

        local PrimaryPartCFrame = Character:GetPrimaryPartCFrame()

        for i, v in ipairs(v1) do
            if v.PrimaryPart then
                v2 = #v1
                v4 = CFrame.new(if not (v2 <= 0) then PrimaryPartCFrame:pointToWorldSpace((CFrame.Angles(0, 0, 3.1415 * ((i - 1 + 0.5) / v2))) * Vector3.new(5, 0, 0) + Vector3.new(0, 2, 0)) else PrimaryPartCFrame.Position + Vector3.new(0, 2, 0))

                v:SetPrimaryPartCFrame(v4)

                v.PrimaryPart.BodyPosition.Position = v3
                v.PrimaryPart.BodyGyro.CFrame = getAmuletOrientation(PrimaryPartCFrame, v)
            end
        end
    end
end

function u0.UpdatePlayerAnimation(a1) -- Line: 141; upvalues: u22 (val), getAmuletOrientation (val)
    local v1 = u22[a1]

    if v1 ~= nil and not (#v1 <= 0) then
        local Character = a1.Character

        if Character and Character.PrimaryPart then
            local v2, v3
            local PrimaryPartCFrame = Character:GetPrimaryPartCFrame()

            for i, v in ipairs(v1) do
                if v.PrimaryPart then
                    v3 = #v1
                    v2 = if not (v3 <= 0) then
                        PrimaryPartCFrame:pointToWorldSpace((CFrame.Angles(0, 0, 3.1415 * ((i - 1 + 0.5) / v3))) * Vector3.new(5, 0, 0) + Vector3.new(0, 2, 0))
                    else
                        PrimaryPartCFrame.Position + Vector3.new(0, 2, 0)

                    if 300 < (math.abs(PrimaryPartCFrame.Y - (v:GetPrimaryPartCFrame()).Y)) then
                        v.PrimaryPart.CFrame = CFrame.new(v2)
                    end

                    v.PrimaryPart.BodyPosition.Position = v2
                    v.PrimaryPart.BodyGyro.CFrame = getAmuletOrientation(PrimaryPartCFrame, v)
                end
            end
        end
    end
end

function u0.UpdatePlayerColors(a1) -- Line: 166; upvalues: u22 (val), moduleTable (val)
    local v1 = u22[a1]

    if v1 ~= nil and not (#v1 <= 0) then
        local Character = a1.Character

        if Character and Character.PrimaryPart then
            local ColorTimeOffset, v2
            Character:GetPrimaryPartCFrame()

            for i, v in ipairs(v1) do
                if v.PrimaryPart then
                    ColorTimeOffset = v:FindFirstChild("ColorTimeOffset")

                    if ColorTimeOffset then
                        v2 = moduleTable(ColorTimeOffset.Value)
                        v.PrimaryPart.Color = v2

                        for i2, i3 in ipairs(v:GetDescendants()) do
                            if i3:IsA("Beam") or i3:IsA("Trail") then
                                i3.Color = ColorSequence.new(v2)
                            end
                        end
                    end
                end
            end
        end
    end
end

function u0.UpdateAnimation() -- Line: 195; upvalues: u0 (val)
    for k, v in pairs((game:GetService("Players"):GetPlayers())) do
        u0.UpdatePlayerAnimation(v)
    end
end

function u0.UpdateColors() -- Line: 202; upvalues: u0 (val)
    for k, v in pairs((game:GetService("Players"):GetPlayers())) do
        u0.UpdatePlayerColors(v)
    end
end

return u0