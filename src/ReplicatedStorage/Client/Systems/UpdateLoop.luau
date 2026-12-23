--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Systems.UpdateLoop
-- Decompile time: 1.35 ms

local v1 = {}
local u1 = {}

function u1.Register(a1, a2, a3, a4, a5) -- Line: 3
    if a5 == nil then
        a5 = a1.SafeCall
    end

    local v1 = a1.FpsGroups[a2]

    if v1 == nil then
        v1 = {NextTime = 0, TimeStep = 1 / a2, Calls = {}, SafeCalls = {}}
        a1.FpsGroups[a2] = v1
    end

    local v2 = {Script = a3, Module = require(a3), FuncName = a4}
    table.insert(if not a5 then v1.Calls else v1.SafeCalls, v2)
end

local function runLoop(a1, a2) -- Line: 31
    local TimeStep, err, success, v1
    local v2 = 1 / a2
    local v3 = a1

    while true do
        task.wait(v2)

        if not v3.Active then
            break
        end

        v1 = os.clock()

        for k, v in pairs(v3.FpsGroups) do
            if v.NextTime <= v1 then
                TimeStep = v.TimeStep
                v.NextTime = os.clock() + TimeStep

                for i, i2 in ipairs(v.Calls) do
                    i2.Module[i2.FuncName](i2.Module, TimeStep)
                end

                for i3, j in ipairs(v.SafeCalls) do
                    success, err = pcall(j.Module[j.FuncName], j.Module, TimeStep)

                    if not success then
                        warn("UpdateLoopError: " .. j.Script.Name .. "::" .. j.FuncName .. ": \"" .. tostring(err))
                    end
                end
            end
        end
    end
end

function u1.Run(a1, a2) -- Line: 56; upvalues: runLoop (val)
    local u2 = a2 or 60
    a1.Active = true

    task.spawn(function() -- Line: 60; upvalues: runLoop (upval), a1 (val), u2 (val)
        runLoop(a1, u2)

        local Critical = a1.Critical
    end)
end

function v1.new(a1) -- Line: 66; upvalues: u1 (val)
    local v1 = {Active = false, SafeCall = true, FpsGroups = {}, Critical = a1}

    for k, v in pairs(u1) do
        v1[k] = v
    end

    return v1
end

return v1