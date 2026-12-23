--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Shared.Core.DeepCopy
-- Decompile time: 0.20 ms

local deepCopy

function deepCopy(a1) -- Line: 1; upvalues: deepCopy (val)
    if type(a1) ~= "table" then
        return a1
    end

    local v1 = {}

    for k, v in pairs(a1) do
        v1[k] = (deepCopy(v))
    end

    return v1
end

return deepCopy