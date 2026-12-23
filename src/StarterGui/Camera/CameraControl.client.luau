--[decompiled]
-- Script path: game:GetService("StarterGui").Camera.CameraControl
-- Decompile time: 2.04 ms

local BindableFunction, BindableFunction_2, ObjectValue, ObjectValue_2, ObjectValue_3
local CameraTools = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("CameraTools"))
local ContextActionService = game:GetService("ContextActionService")
local Parent = script.Parent
local u162 = "Default"
local Controllers = Parent:WaitForChild("Controllers")

if not Parent:FindFirstChild("CamState") then
    local StringValue = Instance.new("StringValue")
    StringValue.Name = "CamState"
    StringValue.Value = "Default"
    StringValue.Parent = Parent
end

for i, v in ipairs(Controllers:GetChildren()) do
    for i2, i3 in ipairs({"Init", "Update", "Close"}) do
        if not v:FindFirstChild(i3) then
            BindableFunction_2 = Instance.new("BindableFunction")
            BindableFunction_2.Name = i3

            function BindableFunction_2.OnInvoke() -- Line: 17
            end

            BindableFunction_2.Parent = v
        end
    end

    if v.Name ~= "Shop" then
        if v.Name == "NPC" then
            if not v:FindFirstChild("ActiveNPC") then
                ObjectValue_2 = Instance.new("ObjectValue")
                ObjectValue_2.Name = "ActiveNPC"
                ObjectValue_2.Parent = v
            end

            if not v:FindFirstChild("IncrementDialogue") then
                BindableFunction = Instance.new("BindableFunction")
                BindableFunction.Name = "IncrementDialogue"
                BindableFunction.Parent = v
            end
        elseif v.Name == "XmasTree" and not v:FindFirstChild("ActiveTree") then
            ObjectValue_3 = Instance.new("ObjectValue")
            ObjectValue_3.Name = "ActiveTree"
            ObjectValue_3.Parent = v
        end
    elseif not v:FindFirstChild("ActiveShop") then
        ObjectValue = Instance.new("ObjectValue")
        ObjectValue.Name = "ActiveShop"
        ObjectValue.Parent = v
    elseif v.Name == "NPC" then
        if not v:FindFirstChild("ActiveNPC") then
            ObjectValue_2 = Instance.new("ObjectValue")
            ObjectValue_2.Name = "ActiveNPC"
            ObjectValue_2.Parent = v
        end

        if not v:FindFirstChild("IncrementDialogue") then
            BindableFunction = Instance.new("BindableFunction")
            BindableFunction.Name = "IncrementDialogue"
            BindableFunction.Parent = v
        end
    elseif v.Name == "XmasTree" and not v:FindFirstChild("ActiveTree") then
        ObjectValue_3 = Instance.new("ObjectValue")
        ObjectValue_3.Name = "ActiveTree"
        ObjectValue_3.Parent = v
    end
end

local u55 = false

local function v_u_10(a1) -- Line: 44; upvalues: u55 (ref), ContextActionService (val)
    if u55 == a1 then
        return
    end

    u55 = a1

    if not a1 then
        ContextActionService:UnbindAction("freezeMovement")
        return
    end

    local v1 = {}

    for i, v in ipairs(Enum.PlayerActions:GetEnumItems()) do
        if v ~= Enum.PlayerActions.CharacterJump then
            table.insert(v1, v)
        end
    end

    local v2 = table.unpack(v1)
    ContextActionService:BindAction(
        "freezeMovement",
        function() -- Line: 59
            return Enum.ContextActionResult.Sink
        end,
        false,
        v2
    )
end

local function v1() -- Line: 67; upvalues: Parent (val), u162 (ref), Controllers (val)
    local v1, v2
    local CurrentCamera = workspace.CurrentCamera
    local LocalPlayer = game.Players.LocalPlayer

    if LocalPlayer == nil then
        return
    end

    local Value = Parent.CamState.Value

    if Value ~= u162 then
        v2 = Controllers:FindFirstChild(u162)

        if v2 ~= nil then
            local Close = v2:FindFirstChild("Close")

            if Close ~= nil then
                Close:Invoke(LocalPlayer, CurrentCamera)
            end
        end

        u162 = Value
        v1 = "Init"
    else
        v1 = "Update"
    end

    local v3 = Controllers:FindFirstChild(u162)

    if v3 == nil then
        Parent.CamState.Value = "Default"
        return
    end

    v2 = v3:FindFirstChild(v1)

    if v2 ~= nil then
        local v4 = v2:Invoke(LocalPlayer, CurrentCamera)

        if v4 ~= nil then
            Parent.CamState.Value = v4
        end
    end
end

require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("LocalCameraTools")).Init(script)

local function v2() -- Line: 105; upvalues: CameraTools (val), v_u_10 (val), u55 (ref), ContextActionService (val)
    local CurrentCamera = workspace.CurrentCamera
    local v1 = CameraTools.Cutscenes.Update()

    if v1 then
        CurrentCamera.CameraType = "Scriptable"
        CurrentCamera.CoordinateFrame = v1

        v_u_10(true)

        return
    end

    CurrentCamera.CameraType = CameraTools.CameraType

    if CameraTools.CameraType == "Scriptable" and CameraTools.CFrame then
        CurrentCamera.CoordinateFrame = CameraTools.CFrame
    end

    local v2 = CameraTools.GetActiveCamState()

    if v2 ~= "Default" and v2 ~= nil then
        v_u_10(CameraTools.PlayerFrozen)
        return
    end

    if CameraTools.PlayerFrozen then
        CameraTools.ForceEnableMovement()
    end

    if u55 == false then
        return
    end

    u55 = false
    ContextActionService:UnbindAction("freezeMovement")
end

while wait() do
    v1()
    v2()
end