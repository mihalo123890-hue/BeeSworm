--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Gui.ClickManager
-- Decompile time: 2.38 ms

local u0 = {}
local UserInputService = game:GetService("UserInputService")
local v1 = 10
    * require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("ScreenInfo")).GetTileScale()
local u29 = v1 * v1
local u30 = 0
local u31 = {}
local u32 = {}
local u33 = {}
local v2 = RaycastParams.new()
v2.FilterType = Enum.RaycastFilterType.Include
v2.FilterDescendantsInstances = {}
v2.IgnoreWater = true
v2 = RaycastParams.new()
v2.RespectCanCollide = true
v2.CollisionGroup = "Players"

function u0._ClickUpdate(a1) -- Line: 16
end

function u0._ClickEnd(a1) -- Line: 17; upvalues: u29 (val), u0 (val)
    local Input = a1.Input

    if a1.OnEnds then
        for i, v in ipairs(a1.OnEnds) do
            v(a1)
        end
    end

    local v1 = time() - a1.StartTime

    if v1 < 0.3 then
        v1 = Input.Position - a1.StartPos

        if (v1:Dot(v1)) < u29 then
            u0._DoOnPress()
        end
    end
end

function u0._PressRaycast(a1) -- Line: 32
end

function u0._DoOnPress(a1) -- Line: 33; upvalues: u31 (val)
    for i, v in ipairs(u31) do
        if not v.Parts and v.Action and v.Action(a1) then
            print("processed click action ", v)
            return
        end
    end
end

local u47 = {}
u47.__index = u47

function u47.OnEnd(a1, a2) -- Line: 44
    if a1.OnEnds then
        table.insert(a1.OnEnds, a2)
        return
    end

    a1.OnEnds = {a2}
end

local function amuletData(a1) -- Line: 52
    local UserInputType = a1.UserInputType

    if UserInputType == Enum.UserInputType.MouseButton1
        or UserInputType == Enum.UserInputType.Touch then
        return true
    end

    if not (UserInputType.Value < Enum.UserInputType.Gamepad1.Value)
        and not (Enum.UserInputType.Gamepad8.Value < UserInputType.Value) then
        if a1.KeyCode == Enum.KeyCode.ButtonR2 then end

        return true
    end

    return false
end

function u0._ProcessInputBegan(a1, a2) -- Line: 66; upvalues: amuletData (val), u47 (val), u33 (val), u0 (val)
    if a2 then
        return
    end

    if amuletData(a1) then
        local u5 = {Input = a1, Type = a1.UserInputType, StartPos = a1.Position}
        u5.StartTime = time()

        setmetatable(u5, u47)

        u5[a1] = u5

        for i, v in ipairs(u33) do
            v(u5)
        end

        local u27 = nil
        u27 = (a1.Changed:Connect(function(a1_2) -- Line: 84; upvalues: a1 (val), u0 (upval), u5 (val), u27 (ref)
            if a1.UserInputState == Enum.UserInputState.Change then
                u0._ClickUpdate(u5)
                return
            end

            if a1.UserInputState == Enum.UserInputState.End then
                u0._ClickEnd(u5)

                if u27 then
                    u27:Disconnect()

                    u27 = nil
                end

                u5[a1] = nil
            end
        end))
    end
end

local u51 = false

function u0.Init() -- Line: 100; upvalues: u51 (ref), UserInputService (val), u0 (val)
    if not u51 then
        u51 = true
        UserInputService.InputBegan:Connect(u0._ProcessInputBegan)
    end
end

u0.Init()

function u0.AddClickablePart(a1, a2, a3) -- Line: 108
end

function u0.GetActionByTag(a1) -- Line: 109; upvalues: u31 (val)
    for i, v in ipairs(u31) do
        if v.Tag == a1 then
            return v, i
        end
    end

    return nil
end

function u0.GetActionByID(a1) -- Line: 118; upvalues: u31 (val)
    for i, v in ipairs(u31) do
        if v.ID == a1 then
            return v, i
        end
    end

    return nil
end

function u0.AddAction(a1) -- Line: 127; upvalues: u30 (ref), u33 (val), u0 (val), u31 (val)
    if type(a1) ~= "table" then
        error("invalid click action params")
    end

    local v1 = a1.Priority or 1
    local v2 = u30 + 1
    u30 = v2
    local v3 = {ID = v2}
    local Action = a1.Action or a1.Func
    v3.Action = Action
    v3.Priority = v1
    v3.Tag = a1.Tag
    v3.OnStart = a1.OnStart

    if v3.OnStart then
        table.insert(u33, v3.OnStart)
    end

    if a1.Parts then
        u0.AddParts(v3, a1.Parts)
    end

    local v4 = #u31 + 1

    for i, v in ipairs(u31) do
        if v.Priority < v1 then
            v4 = i
            break
        end
    end

    table.insert(u31, v4, v3)

    return v3
end

function u0.RemoveAction(a1) -- Line: 161; upvalues: u0 (val), u31 (val), u33 (val)
    local v1, v2
    local v3 = type(a1)
    local v4 = nil

    if v3 == "string" then
        v1, v2 = u0.GetActionByTag(a1)
        v4 = v2
    elseif v3 ~= "number" then
        for i, v in ipairs(u31) do
            if v == v then
                v4 = i
                break
            end
        end
    else
        v1, v2 = u0.GetActionByID(a1)
        v4 = v2
    end

    if not v4 then
        return false
    end

    v3 = u31[v4]

    if v3.Parts then
        u0.RemoveParts(v3.Parts)
    end

    if v3.OnStart then
        for i2, i3 in ipairs(u33) do
            if i3 == v3.OnStart then
                table.remove(u33, i2)
                break
            end
        end
    end

    table.remove(u31, v4)

    return true, v4
end

function u0.AddParts(a1, a2) -- Line: 197; upvalues: u32 (val)
    if not a1.Parts then
        a1.Parts = {}
    end

    for i, v in ipairs(a2) do
        u32[v] = a1
    end
end

function u0.RemoveParts(a1) -- Line: 206; upvalues: u32 (val)
    for i, v in ipairs(a1) do
        u32[v] = nil
    end
end

return u0