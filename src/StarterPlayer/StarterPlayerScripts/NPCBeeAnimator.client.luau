--[decompiled]
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.NPCBeeAnimator
-- Decompile time: 5.00 ms

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local NPCs = Workspace:WaitForChild("NPCs")
local NPCBeeClientVisuals = Workspace:FindFirstChild("NPCBeeClientVisuals")

if not NPCBeeClientVisuals then
    NPCBeeClientVisuals = Instance.new("Folder")
    NPCBeeClientVisuals.Name = "NPCBeeClientVisuals"
    NPCBeeClientVisuals.Parent = Workspace
end

local LocalPlayer = Players.LocalPlayer
local u30 = {}
local u31 = nil

local function smoothStep(a1) -- Line: 26
    local v1 = math.clamp(a1, 0, 1)
    return v1 * v1 * (3 - 2 * v1)
end

local function randomOffset() -- Line: 31
    local v1 = math.random() * 3.141592653589793 * 2
    local v2 = math.random() * 3.25

    return (Vector3.new(math.cos(v1) * v2, -0.35 + math.random() * 0.9, (math.sin(v1)) * v2))
end

local function getActiveNpcValue() -- Line: 38; upvalues: u31 (ref), LocalPlayer (val)
    if u31 and u31.Parent then
        return u31
    end

    local PlayerGui = LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui")
    local Camera = PlayerGui and PlayerGui:FindFirstChild("Camera")
    local v1 = Camera and Camera:FindFirstChild("Controllers")
    local NPC = v1 and v1:FindFirstChild("NPC")
    u31 = NPC and NPC:FindFirstChild("ActiveNPC")

    return u31
end

local function getPlayerLookDirection(a1) -- Line: 50; upvalues: LocalPlayer (val)
    local Character = LocalPlayer and LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if not HumanoidRootPart then
        return nil
    end

    local v1 = Vector3.new(HumanoidRootPart.Position.X - a1.X, 0, HumanoidRootPart.Position.Z - a1.Z)

    if v1.Magnitude <= 0.01 then
        return nil
    end

    return v1.Unit
end

local function getDefaultBeeRoll(a1) -- Line: 63
    local v1 = math.floor(a1 * 9.090909090909092)
    return (math.rad(math.sqrt((math.max((a1 - v1 * 0.11) * 9.090909090909092, 0))) * 11 * (1 - v1 % 2 * 2)))
end

local function stripServerOnlyObjects(a1) -- Line: 71
    for i, v in ipairs(a1:GetDescendants()) do
        if v:IsA("Script")
            or v:IsA("LocalScript")
            or v:IsA("BodyMover")
            or v:IsA("Weld")
            or v:IsA("ManualWeld")
            or v:IsA("WeldConstraint") then
            v:Destroy()
        end
    end
end

local function setLocalHidden(a1, a2) -- Line: 82
    local v1 = if not a2 then 0 else 1
    local v2, v3 = a1, a2

    for i, v in ipairs(a1:GetDescendants()) do
        if v:IsA("BasePart") then
            v.LocalTransparencyModifier = v1
        elseif v:IsA("Decal") or v:IsA("Texture") then
            v.Transparency = v1
        elseif v:IsA("ParticleEmitter") then
            v.Enabled = not v3
        end
    end

    if v2:IsA("BasePart") then
        v2.LocalTransparencyModifier = v1
    end
end

local function prepareClone(a1) -- Line: 98; upvalues: stripServerOnlyObjects (val), NPCBeeClientVisuals (ref)
    local v1 = a1:Clone()
    v1.Name = a1.Name .. " ClientVisual"

    stripServerOnlyObjects(v1)

    local CFrame_2 = a1.CFrame
    local u11 = {}

    local function addVisualPart(a1) -- Line: 105; upvalues: u11 (val), CFrame_2 (val)
        if not a1:IsA("BasePart") then
            return
        end

        a1.Anchored = true
        a1.CanCollide = false
        a1.CanTouch = false
        a1.CanQuery = false
        a1.Massless = true
        a1.CastShadow = false

        table.insert(
            u11,
            {
                Part = a1,
                LocalCFrame = CFrame_2:ToObjectSpace(a1.CFrame),
                IsWing = a1.Name:lower():find("wing") ~= nil,
            }
        )
    end

    addVisualPart(v1)

    for i, v in ipairs(v1:GetDescendants()) do
        addVisualPart(v)
    end

    v1.Anchored = true
    v1.CanCollide = false
    v1.CanTouch = false
    v1.CanQuery = false
    v1.Parent = NPCBeeClientVisuals

    return v1, u11
end

local u41 = {
    ["Honey Bee"] = true,
    ["Bucko Bee"] = true,
    ["Riley Bee"] = true,
    ["Gummy Bee"] = true,
    Festive = true,
    ["Reindeer Puppy"] = true,
    CrimboltNPC = true,
}
local u49 = {["Honey Bee"] = true, ["Bucko Bee"] = true, ["Riley Bee"] = true}
local u53 = {["Gummy Bee"] = true, Festive = true, ["Reindeer Puppy"] = true, CrimboltNPC = true}

local function isInActiveGummySiege(a1) -- Line: 157
    local Parent = a1.Parent

    while Parent do
        if Parent.Name == "ActiveGummySiege" then
            return true
        end

        Parent = Parent.Parent
    end

    return false
end

local function shouldAnimateNpcBee(a1) -- Line: 168; upvalues: u41 (val)
    if a1:IsA("BasePart") and u41[a1.Name] == true then
        if a1:FindFirstChild("BeeController") ~= nil or a1.Name == "CrimboltNPC" then
            return true
        end

        local v1 = false

        if a1.Name == "Gummy Bee" then
            local Parent = a1.Parent

            while Parent do
                if Parent.Name == "ActiveGummySiege" then
                    return true
                end

                Parent = Parent.Parent
            end

            v1 = false
        end

        return v1
    end

    return false
end

local function addNpcBee(a1)
    -- Line: 181
    -- upvalues: u30 (val), shouldAnimateNpcBee (val), prepareClone (val), setLocalHidden (val)
    if not u30[a1] and shouldAnimateNpcBee(a1) then
        local v1, v2 = prepareClone(a1)
        local CFrame_2 = a1.CFrame
        local Position = CFrame_2.Position
        local v3 = os.clock()
        u30[a1] = {
            InDialogueLastFrame = false,
            Source = a1,
            Clone = v1,
            Parts = v2,
            Home = CFrame_2,
            HomePosition = Position,
            StartPosition = Position,
            TargetPosition = Position,
            CurrentPosition = Position,
            MoveStart = v3,
            MoveEnd = v3,
            NextTargetAt = v3,
            LastDirection = Vector3.new(CFrame_2.LookVector.X, 0, CFrame_2.LookVector.Z),
            Phase = math.random() * 3.141592653589793 * 2,
        }

        setLocalHidden(a1, true)
    end
end

local function removeNpcBee(a1) -- Line: 210; upvalues: u30 (val), setLocalHidden (val)
    local v1 = u30[a1]

    if not v1 then
        return
    end

    if v1.Clone then
        v1.Clone:Destroy()
    end

    if a1.Parent then
        setLocalHidden(a1, false)
    end

    u30[a1] = nil
end

local function scanNpcBees(a1) -- Line: 224; upvalues: shouldAnimateNpcBee (val), addNpcBee (val)
    for i, v in ipairs(a1:GetDescendants()) do
        if shouldAnimateNpcBee(v) then
            addNpcBee(v)
        end
    end
end

local u63 = {}

local function watchRoot(a1)
    -- Line: 234
    -- upvalues: u63 (val), scanNpcBees (val), shouldAnimateNpcBee (val), addNpcBee (val), u30 (val)
    -- upvalues: setLocalHidden (val)
    if a1 and not u63[a1] then
        u63[a1] = true
        scanNpcBees(a1)

        a1.DescendantAdded:Connect(function(a1) -- Line: 240; upvalues: shouldAnimateNpcBee (upval), addNpcBee (upval)
            if shouldAnimateNpcBee(a1) then
                task.defer(addNpcBee, a1)
            end
        end)

        a1.DescendantRemoving:Connect(function(a1) -- Line: 245; upvalues: u30 (upval), setLocalHidden (upval)
            if u30[a1] then
                local v1 = u30[a1]

                if not v1 then
                    return
                end

                if v1.Clone then
                    v1.Clone:Destroy()
                end

                if a1.Parent then
                    setLocalHidden(a1, false)
                end

                u30[a1] = nil
            end
        end)
    end
end

watchRoot(NPCs)
watchRoot(Workspace:FindFirstChild("Happenings"))

local v1 = Workspace:FindFirstChild("CrimboltNPC")

if v1 then
    task.defer(addNpcBee, v1)
end

Workspace.ChildAdded:Connect(function(a1) -- Line: 258; upvalues: watchRoot (val), addNpcBee (val)
    if a1.Name == "Happenings" then
        watchRoot(a1)
        return
    end

    if a1.Name == "CrimboltNPC" then
        task.defer(addNpcBee, a1)
    end
end)

RunService.RenderStepped:Connect(function()
    -- Line: 266
    -- upvalues: u30 (val), setLocalHidden (val), getActiveNpcValue (val), u49 (val), LocalPlayer (val), u53 (val)
    -- upvalues: randomOffset (val)
    local Angles, Character, CurrentPosition, HomePosition, HumanoidRootPart, LastDirection, MoveEnd, Unit, Unit_2,
        v1, v2, v3, v4, v5, v6
    local v7 = os.clock()

    for k, v in pairs(u30) do
        if not k.Parent then
            v5 = u30[k]

            if v5 then
                if v5.Clone then
                    v5.Clone:Destroy()
                end

                if k.Parent then
                    setLocalHidden(k, false)
                end

                u30[k] = nil
            end
        elseif v.Clone.Parent then
            v5 = getActiveNpcValue()
            v6 = false

            if u49[k.Name] == true then
                v6 = v5 and v5.Value == k.Parent
            end

            if v6 then
                v.InDialogueLastFrame = true
                HomePosition = v.HomePosition
                v.CurrentPosition = HomePosition
                Character = LocalPlayer and LocalPlayer.Character
                HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

                if HumanoidRootPart then
                    v5 = Vector3.new(HumanoidRootPart.Position.X - HomePosition.X, 0, HumanoidRootPart.Position.Z - HomePosition.Z)
                    Unit = if not (v5.Magnitude <= 0.01) then v5.Unit else nil
                else
                    Unit = nil
                end

                if not Unit then
                    Unit = v.LastDirection
                end

                LastDirection = Unit
            else
                if u53[k.Name] ~= true then
                    if v.InDialogueLastFrame then
                        v.InDialogueLastFrame = false
                        v.StartPosition = v.HomePosition
                        v.TargetPosition = v.HomePosition
                        v.CurrentPosition = v.HomePosition
                        v.MoveStart = v7
                        v.MoveEnd = v7
                        v.NextTargetAt = v7
                    end

                    if v.NextTargetAt <= v7 then
                        CurrentPosition = v.CurrentPosition or v.HomePosition
                        v.StartPosition = CurrentPosition
                        v.TargetPosition = v.HomePosition + randomOffset()
                        v1 = Vector3.new(v.TargetPosition.X - v.StartPosition.X, 0, v.TargetPosition.Z - v.StartPosition.Z)

                        if 0.01 < v1.Magnitude then
                            v.LastDirection = v1.Unit
                        end

                        v.MoveStart = v7
                        v.MoveEnd = v7 + 1
                        v.NextTargetAt = v7 + 5
                    end

                    v1 = 1
                    MoveEnd = v.MoveEnd

                    if v.MoveStart < MoveEnd then
                        v2 = math.clamp((v7 - v.MoveStart) / (v.MoveEnd - v.MoveStart), 0, 1)
                        v1 = v2 * v2 * (3 - 2 * v2)
                    end

                    HomePosition = v.StartPosition:Lerp(v.TargetPosition, v1)
                else
                    v.InDialogueLastFrame = false
                    HomePosition = v.HomePosition
                end

                v.CurrentPosition = HomePosition
                LastDirection = v.LastDirection
            end

            if not LastDirection or LastDirection.Magnitude <= 0.01 then
                LastDirection = Vector3.new(v.Home.LookVector.X, 0, v.Home.LookVector.Z)
            end

            if not (LastDirection.Magnitude <= 0.01) then
                Unit_2 = LastDirection.Unit
                v.LastDirection = Unit_2
            else
                Unit_2 = Vector3.new(0, 0, -1)
            end

            v1 = CFrame.new(HomePosition, HomePosition + Unit_2)
            Angles = CFrame.Angles
            v3 = v7 + v.Phase
            v4 = math.floor(v3 * 9.090909090909092)
            v6 = v1
                * Angles(0, 0, (math.rad(math.sqrt((math.max((v3 - v4 * 0.11) * 9.090909090909092, 0))) * 11 * (1 - v4 % 2 * 2))))

            for i, i2 in ipairs(v.Parts) do
                i2.Part.CFrame = v6 * i2.LocalCFrame
            end
        else
            v5 = u30[k]

            if v5 then
                if v5.Clone then
                    v5.Clone:Destroy()
                end

                if k.Parent then
                    setLocalHidden(k, false)
                end

                u30[k] = nil
            end
        end
    end
end)