--[decompiled]
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.LocalCubs
-- Decompile time: 2.23 ms

local v_u_26, v_u_57
local Cubs = workspace:WaitForChild("Cubs")
local PerfDebug = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("PerfDebug"))

PerfDebug.StartLoop()

local function perfEnabled() -- Line: 5
    return workspace:GetAttribute("PerfDebugEnabled") == true
end

local u27 = nil

local function v_u_13() -- Line: 10; upvalues: u27 (ref), PerfDebug (val)
    local u0 = 0
    local u5 = CFrame.Angles(0, 0, 0)
    local u10 = CFrame.Angles(0, 0, 0)
    local u11 = 0

    ;(game:GetService("RunService")).RenderStepped:Connect(function(a1)
        -- Line: 16
        -- upvalues: u11 (ref), u0 (ref), u5 (ref), u10 (ref), u27 (upval), PerfDebug (upval)
        local v1
        local v2 = os.clock()
        local v3 = workspace:GetAttribute("PerfDebugEnabled") == true
        local v4 = 0
        u11 = u11 + a1
        u0 = u0 + u11
        local v5 = u0 * 1.5707963267948966
        u5 = CFrame.Angles(0, v5, 0)
        u10 = CFrame.Angles(0, -v5, 0)
        u11 = 0

        for k, v in pairs(u27) do
            if v3 then
                v4 = v4 + 1
            end

            v5 = v.Attach.WorldCFrame * v.Rot
            v1 = if not (0 < v.RotDir) then v5 * u10 else v5 * u5
            k.CFrame = v1
        end

        if v3 then
            PerfDebug.Sample("LocalCubs.ActiveCogVisuals", v4)
        end

        PerfDebug.Time("LocalCubs.RenderUpdate", v2)
    end)
end

function v_u_26(a1) -- Line: 46; upvalues: u27 (ref), v_u_13 (val), v_u_26 (val)
    if a1.Name == "CogAttach" then
        if not u27 then
            u27 = {}
            v_u_13()
        end

        local u19 = script.Cogs:FindFirstChild((a1:WaitForChild("CogName")).Value):Clone()
        u19.Parent = workspace
        local Value_2 = a1:WaitForChild("CogRotation").Value
        u27[u19] = {
            Attach = a1,
            Rot = CFrame.Angles(math.rad(Value_2.X), math.rad(Value_2.Y), (math.rad(Value_2.Z))),
            RotDir = if a1:FindFirstChild("CogRotDir") then a1:FindFirstChild("CogRotDir").Value else 1,
        }

        a1.AncestryChanged:connect(function() -- Line: 69; upvalues: a1 (val), u27 (upval), u19 (val)
            if not a1:IsDescendantOf(game) then
                if not u27[u19] then
                    return
                end

                u19:Destroy()

                u27[u19] = nil
            end
        end)
    end

    for i, v in ipairs(a1:GetChildren()) do
        v_u_26(v)
    end
end

local u30 = nil

local function v_u_53() -- Line: 85; upvalues: u30 (ref), PerfDebug (val)
    if not u30 then
        u30 = {}
        local u2 = 0

        ;(game:GetService("RunService")).RenderStepped:Connect(function(a1)
            -- Line: 90
            -- upvalues: u2 (ref), u30 (upval), PerfDebug (upval)
            local v1 = os.clock()
            local v2 = workspace:GetAttribute("PerfDebugEnabled") == true
            local v3 = 0
            u2 = u2 + a1

            local function v4(a1_2, a2) -- Line: 96; upvalues: u2 (upval), a1 (val)
                local Attachment = a2.Attachment

                if Attachment and Attachment.Parent and Attachment:IsDescendantOf(game.Workspace) then
                    local v1 = (math.sin(u2 * 2.5)) * 0.4 + 1.5
                    local WorldPosition = Attachment.WorldPosition
                    local v2 = WorldPosition + Vector3.new(0, v1, 0)
                    local Position = a1_2.CFrame.Position
                    local v3 = WorldPosition - Position
                    local v4 = v3:Dot(v3)
                    local v5 = math.clamp(a1 * 6, 0, 1)

                    if v4 <= 2500 then
                        v2 = Position + (v2 - Position) * v5
                    end

                    local LookVector = Attachment.Parent.CFrame.LookVector
                    v5 = CFrame.new(v2, v2 + Vector3.new(LookVector.X, 0, LookVector.Z))
                    a1_2.CFrame = (CFrame.new(v2, v2 + a1_2.CFrame.LookVector)):Lerp(v5, (math.clamp(a1 * 2, 0, 1)))

                    return true
                end

                a1_2:Destroy()

                return false
            end

            for k, v in pairs(u30) do
                if v2 then
                    v3 = v3 + 1
                end

                if not v4(k, v) then
                    u30[k] = nil
                end
            end

            if v2 then
                PerfDebug.Sample("LocalCubs.ActiveCloudVisuals", v3)
            end

            PerfDebug.Time("LocalCubs.RenderUpdate", v1)
        end)
    end
end

function v_u_57(a1) -- Line: 140; upvalues: v_u_53 (val), u30 (ref), v_u_57 (val)
    if a1.Name ~= "CloudAttach" then
        for i, v in ipairs(a1:GetChildren()) do
            v_u_57(v)
        end

        return
    end

    local v1 = script.CloudPart:Clone()
    v1.Parent = workspace

    v_u_53()

    u30[v1] = {Attachment = a1}
end

Cubs.ChildAdded:Connect(function(a1) -- Line: 155; upvalues: Cubs (val), v_u_26 (val), v_u_57 (val)
    wait(0.1)

    if a1.Parent == Cubs then
        v_u_26(a1)
        v_u_57(a1)
    end
end)

wait(0.1)

for i, v in ipairs(Cubs:GetChildren()) do
    v_u_26(v)
    v_u_57(v)
end