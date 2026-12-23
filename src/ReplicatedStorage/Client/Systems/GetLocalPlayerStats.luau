--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Systems.GetLocalPlayerStats
-- Decompile time: 0.29 ms

local ClientStatCache = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache"))
return function() -- Line: 2; upvalues: ClientStatCache (val)
    local v1 = ClientStatCache:Get()

    if v1 then
        return v1
    end

    while v1 == nil do
        v1 = ClientStatCache:Get()
    end

    return v1
end