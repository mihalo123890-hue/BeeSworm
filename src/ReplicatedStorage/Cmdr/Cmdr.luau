--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Cmdr.Cmdr
-- Decompile time: 0.69 ms

local RunService = game:GetService("RunService")
local Util = require(script.Shared:WaitForChild("Util"))

if RunService:IsServer() == false then
    error("Cmdr server module is somehow running on a client!")
end

local v1 = {Util = Util, DefaultCommandsFolder = script.BuiltInCommands}
local v2 = {
    __index = function(a1, a2) -- Line: 16
        local u3 = a1.Registry[a2]

        if u3 and type(u3) == "function" then
            return function(a1_2, ...) -- Line: 19; upvalues: u3 (val), a1 (val)
                return u3(a1.Registry, ...)
            end
        end
    end,
}
local u28 = setmetatable(v1, v2)
local Registry = require(script.Shared.Registry)
u28.Registry = Registry(u28)
local Dispatcher = require(script.Shared.Dispatcher)
u28.Dispatcher = Dispatcher(u28)

require(script.Initialize)(u28)

function u28.RemoteFunction.OnServerInvoke(a1, a2, a3) -- Line: 33; upvalues: u28 (ref)
    if #a2 > 100000 then
        return "Input too long"
    end

    return u28.Dispatcher:EvaluateAndRun(a2, a1, a3)
end

return u28