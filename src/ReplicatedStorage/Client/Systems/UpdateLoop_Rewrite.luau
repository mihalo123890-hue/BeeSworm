--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Systems.UpdateLoop_Rewrite
-- Decompile time: 1.35 ms

local RunService = game:GetService("RunService")
local u5 = {}
u5.__index = u5

function u5.new() -- Line: 4; upvalues: u5 (val)
    local v1 = setmetatable(
        {},
        u5
    )
    v1.Active = false
    v1.DefaultSafeCall = true
    v1.FpsGroups = {}
    v1.Connection = nil

    return v1
end

function u5.Register(a1, a2, a3, a4, a5) -- Line: 14
    if a5 == nil then
        a5 = a1.DefaultSafeCall
    end

    local success, err = pcall(require, a3)

    if not success then
        warn("UpdateLoop: Failed to require module " .. a3.Name)
        return function() -- Line: 21
        end
    end

    if not a1.FpsGroups[a2] then
        a1.FpsGroups[a2] = {Interval = 1 / a2, Accumulator = 0, Listeners = {}}
    end

    local u43 = (tostring(a3)) .. "::" .. a4 .. "::" .. tostring((os.clock()))
    local v1 = {Module = err, FuncName = a4, SafeCall = a5, ScriptName = a3.Name}
    a1.FpsGroups[a2].Listeners[u43] = v1

    return function() -- Line: 40; upvalues: a1 (val), a2 (val), u43 (val)
        if a1.FpsGroups[a2] and a1.FpsGroups[a2].Listeners[u43] then
            a1.FpsGroups[a2].Listeners[u43] = nil
        end
    end
end

function u5.Run(a1) -- Line: 47; upvalues: RunService (val)
    if not a1.Active then
        a1.Active = true
        a1.Connection = RunService.Heartbeat:Connect(function(a1_2) -- Line: 51; upvalues: a1 (val)
            a1:Step(a1_2)
        end)
    end
end

function u5:Step(a2) -- Line: 57
    local Accumulator, err, success, v1

    for k, v in pairs(self.FpsGroups) do
        v.Accumulator = v.Accumulator + a2
        Accumulator = v.Accumulator

        if v.Interval <= Accumulator then
            v.Accumulator = v.Accumulator - v.Interval

            for k2, i in pairs(v.Listeners) do
                v1 = i.Module[i.FuncName]

                if v1 then
                    if not i.SafeCall then
                        task.spawn(v1, i.Module, v.Interval)
                    else
                        success, err = pcall(v1, i.Module, v.Interval)

                        if not success then
                            warn(string.format("UpdateLoop Error [%s]: %s", tostring(i.ScriptName), (tostring(err))))
                        end
                    end
                end
            end
        end
    end
end

function u5:Stop() -- Line: 81
    self.Active = false

    if self.Connection then
        self.Connection:Disconnect()

        self.Connection = nil
    end
end

function u5.Destroy(a1) -- Line: 88
    a1:Stop()

    a1.FpsGroups = {}
end

return u5