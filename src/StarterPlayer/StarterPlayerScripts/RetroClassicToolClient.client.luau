--[decompiled]
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.RetroClassicToolClient
-- Decompile time: 4.10 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local u34 = require((((ReplicatedStorage:WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Collectors")):WaitForChild("LocalCollect"))

;(LocalPlayer:GetAttributeChangedSignal("RetroCollectorSuspended")):Connect(function()
    -- Line: 7
    -- upvalues: u34 (val), LocalPlayer (val)
    u34.SetSuspended(LocalPlayer:GetAttribute("RetroCollectorSuspended") == true)
end)

u34.SetSuspended(LocalPlayer:GetAttribute("RetroCollectorSuspended") == true)

local Events = require(((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))
local u73 = LocalPlayer:GetMouse()
local u77 = setmetatable(
    {},
    {__mode = "k"}
)
local u81 = setmetatable(
    {},
    {__mode = "k"}
)
local u85 = setmetatable(
    {},
    {__mode = "k"}
)
local u89 = setmetatable(
    {},
    {__mode = "k"}
)
local u90 = nil
local u91 = {ClassicSword = true, ClassicFirebrand = true, ClassicIllumina = true}
local u92 = {
    ClassicSword = {Primary = 0.7, Secondary = 0.7},
    ClassicFirebrand = {Primary = 0.7, Secondary = 1.15},
    ClassicIllumina = {Primary = 0.65, Secondary = 1.05},
}
local u96 = {}
u96.Up = CFrame.new(0, 0, -1.7, 0, 0, 1, 1, 0, 0, 0, 1, 0)
u96.Out = CFrame.new(0, 0, -1.7, 0, 1, 0, 1, 0, 0, 0, 0, -1)
local u125 = {}
u125.ClassicFirebrand = {
    Up = CFrame.new(0, 0, -2, 0, 0, 1, 1, 0, 0, 0, 1, 0),
    Out = CFrame.new(0, 0, -2, 0, -1, 0, -1, 0, 0, 0, 0, -1),
}
u125.ClassicIllumina = {
    Up = CFrame.new(0, 0, -1.5, 0, 0, 1, 1, 0, 0, 0, 1, 0),
    Out = CFrame.new(0, 0, -1.5, 0, -1, 0, -1, 0, 0, 0, 0, -1),
}

local function getAimPosition() -- Line: 47; upvalues: u73 (val)
    local Hit = u73.Hit

    if Hit then
        return Hit.Position
    end

    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        return CurrentCamera.CFrame.Position + CurrentCamera.CFrame.LookVector * 100
    end

    return (Vector3.new(0, 0, 0))
end

local function isEquipped(a1) -- Line: 59; upvalues: LocalPlayer (val)
    local v1 = a1

    if v1 then
        v1 = false

        if a1.Parent == LocalPlayer.Character then
            v1 = false

            if a1:GetAttribute("RetroManagedTool") == true then
                v1 = type((a1:GetAttribute("RetroToolType"))) == "string"
            end
        end
    end

    return v1
end

local function sendAction(a1, a2) -- Line: 66; upvalues: LocalPlayer (val), Events (val), u73 (val)
    local Position
    local v1 = a1

    if v1 then
        v1 = false

        if a1.Parent == LocalPlayer.Character then
            v1 = false

            if a1:GetAttribute("RetroManagedTool") == true then
                v1 = type((a1:GetAttribute("RetroToolType"))) == "string"
            end
        end
    end

    if not v1 then
        return
    end

    local ClientCall = Events.ClientCall
    local Attribute_2 = a1:GetAttribute("RetroToolType")
    local Hit = u73.Hit

    if not Hit then
        local CurrentCamera = workspace.CurrentCamera
        Position = if not CurrentCamera then
            Vector3.new(0, 0, 0)
        else
            CurrentCamera.CFrame.Position + CurrentCamera.CFrame.LookVector * 100
    else
        Position = Hit.Position
    end

    ClientCall("RetroClassicToolAction", Attribute_2, Position, a2 == true)
end

local function playAnimation(a1, a2) -- Line: 78
    if a1 and a1.RigType == Enum.HumanoidRigType.R15 then
        local Animator = a1:FindFirstChildOfClass("Animator")

        if not Animator then
            Animator = Instance.new("Animator")
            Animator.Parent = a1
        end

        local Animation = Instance.new("Animation")
        Animation.AnimationId = "rbxassetid://" .. tostring(a2)
        local v1 = Animator:LoadAnimation(Animation)

        Animation:Destroy()
        v1:Play(0)
    end
end

local function animateSword(a1, a2)
    -- Line: 94
    -- upvalues: LocalPlayer (val), u125 (val), u96 (val), playAnimation (val)
    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local v1 = a1:FindFirstChild("Handle")
    local v2 = if not a2 then "Slash" else "Lunge"
    local v3 = v1
        and (v1:FindFirstChild(if not a2 then "SwordSlash" else "SwordLunge") or v1:FindFirstChild(v2))
    local u44 = u125[a1:GetAttribute("RetroToolType")]

    if not u44 then
        u44 = u96
    end

    if v3 and v3:IsA("Sound") then
        v3:Play()
    end

    if Humanoid then
        if Humanoid.RigType ~= Enum.HumanoidRigType.R6 then
            playAnimation(Humanoid, if not a2 then 522635514 else 522638767)
        else
            local StringValue = Instance.new("StringValue")
            StringValue.Name = "toolanim"
            StringValue.Value = if not a2 then "Slash" else "Lunge"
            StringValue.Parent = a1

            ;(game:GetService("Debris")):AddItem(StringValue, 1)
        end
    end

    if a2 then
        task.delay(
            0.2,
            function() -- Line: 117; upvalues: a1 (val), u44 (val)
                if a1.Parent then
                    a1.Grip = u44.Out
                end
            end
        )

        task.delay(
            0.8,
            function() -- Line: 122; upvalues: a1 (val), u44 (val)
                if a1.Parent then
                    a1.Grip = u44.Up
                end
            end
        )
    end
end

local function playToolFeedback(a1, a2) -- Line: 130; upvalues: u91 (val), animateSword (val)
    local Attribute = a1:GetAttribute("RetroToolType")

    if u91[Attribute] then
        animateSword(a1, a2)
        return
    end

    if Attribute == "ClassicSlingshot" then
        local Handle = a1:FindFirstChild("Handle")
        local SlingshotSound = Handle and Handle:FindFirstChild("SlingshotSound")

        if SlingshotSound and SlingshotSound:IsA("Sound") then
            SlingshotSound:Play()
        end
    end
end

local function activateTool(a1, a2)
    -- Line: 143
    -- upvalues: LocalPlayer (val), u91 (val), u81 (val), u92 (val), u89 (val), u85 (val), playToolFeedback (val)
    -- upvalues: Events (val), u73 (val)
    local Position, v1
    local v2 = a1

    if v2 then
        v2 = false

        if a1.Parent == LocalPlayer.Character then
            v2 = false

            if a1:GetAttribute("RetroManagedTool") == true then
                v2 = type((a1:GetAttribute("RetroToolType"))) == "string"
            end
        end
    end

    if not v2 then
        return
    end

    v2 = os.clock()
    local Attribute_2 = a1:GetAttribute("RetroToolType")
    local v3 = a2 == true

    if a2 == nil and u91[Attribute_2] then
        v3 = v2 - (u81[a1] or (-1 / 0)) <= 0.25
    end

    if u91[Attribute_2] then
        local v4 = u92[Attribute_2]
        v1 = v3

        if v1 then
            v1 = false

            if v2 - (u81[a1] or (-1 / 0)) <= 0.25 then
                v1 = not u89[a1]
            end
        end

        if not v1 and v2 < (u85[a1] or 0) then
            return
        end

        if not v3 then
            u81[a1] = v2
            u89[a1] = false
            u85[a1] = v2 + v4.Primary
        else
            u89[a1] = true
            u85[a1] = (math.max(u85[a1] or 0, v2 + v4.Secondary))
        end
    end

    playToolFeedback(a1, v3)

    v1 = a1

    if v1 then
        v1 = false

        if a1.Parent == LocalPlayer.Character then
            v1 = false

            if a1:GetAttribute("RetroManagedTool") == true then
                v1 = type((a1:GetAttribute("RetroToolType"))) == "string"
            end
        end
    end

    if not v1 then
        return
    end

    local ClientCall = Events.ClientCall
    local Attribute_4 = a1:GetAttribute("RetroToolType")
    local Hit = u73.Hit

    if not Hit then
        local CurrentCamera = workspace.CurrentCamera
        Position = if not CurrentCamera then
            Vector3.new(0, 0, 0)
        else
            CurrentCamera.CFrame.Position + CurrentCamera.CFrame.LookVector * 100
    else
        Position = Hit.Position
    end

    ClientCall("RetroClassicToolAction", Attribute_4, Position, if v3 then true else false)
end

local function disconnectTool(a1) -- Line: 179; upvalues: u77 (val), u90 (ref)
    local v1 = u77[a1]
    u77[a1] = nil
    local _ipairs = ipairs

    for i, v in _ipairs(
        v1 or {}
    ) do
        v:Disconnect()
    end

    if u90 == a1 then
        u90 = nil
    end
end

local function watchTool(a1)
    -- Line: 190
    -- upvalues: u77 (val), u90 (ref), activateTool (val), disconnectTool (val), LocalPlayer (val)
    if a1:IsA("Tool") and a1:GetAttribute("RetroManagedTool") == true and not u77[a1] then
        local v1 = {}
        u77[a1] = v1

        table.insert(
            v1,
            (a1.Equipped:Connect(function() -- Line: 199; upvalues: u90 (upval), a1 (val)
                u90 = a1
                local Handle = a1:FindFirstChild("Handle")
                local Unsheath = Handle and Handle:FindFirstChild("Unsheath")

                if Unsheath and Unsheath:IsA("Sound") then
                    Unsheath:Play()
                end
            end))
        )

        table.insert(
            v1,
            (a1.Unequipped:Connect(function() -- Line: 207; upvalues: u90 (upval), a1 (val)
                if u90 == a1 then
                    u90 = nil
                end
            end))
        )

        table.insert(
            v1,
            (a1.Activated:Connect(function() -- Line: 212; upvalues: activateTool (upval), a1 (val)
                activateTool(a1, nil)
            end))
        )

        table.insert(
            v1,
            (a1.AncestryChanged:Connect(function(a1_2, a2) -- Line: 215; upvalues: disconnectTool (upval), a1 (val)
                if not a2 then
                    disconnectTool(a1)
                end
            end))
        )

        local v2 = a1

        if v2 then
            v2 = false

            if a1.Parent == LocalPlayer.Character then
                v2 = false

                if a1:GetAttribute("RetroManagedTool") == true then
                    v2 = type((a1:GetAttribute("RetroToolType"))) == "string"
                end
            end
        end

        if v2 then
            u90 = a1
        end
    end
end

local function scan(a1) -- Line: 225; upvalues: watchTool (val)
    if not a1 then
        return
    end

    for i, v in ipairs(a1:GetChildren()) do
        watchTool(v)
    end

    a1.ChildAdded:Connect(watchTool)
end

scan(LocalPlayer:WaitForChild("Backpack"))

if LocalPlayer.Character then
    scan(LocalPlayer.Character)
end

LocalPlayer.CharacterAdded:Connect(function(a1) -- Line: 239; upvalues: u90 (ref), scan (val)
    u90 = nil
    scan(a1)
end)

UserInputService.InputBegan:Connect(function(a1, a2)
    -- Line: 244
    -- upvalues: UserInputService (val), u90 (ref), activateTool (val)
    if not a2 and not UserInputService:GetFocusedTextBox() then
        if a1.UserInputType == Enum.UserInputType.MouseButton2 and u90 then
            activateTool(u90, true)
        end
    end
end)