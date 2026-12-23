--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Shared.Core.DeepCopyWithoutUserdata
-- Decompile time: 0.18 ms

local deepCopyWithoutUserdata

function deepCopyWithoutUserdata(a1) -- Line: 1; upvalues: deepCopyWithoutUserdata (val)
    if type(a1) ~= "table" then
        if type(a1) == "userdata" then
            warn("trying to deepcopy userdata", debug.traceback())
        end

        return a1
    end

    local v1 = {}

    for k, v in pairs(a1) do
        v1[k] = (deepCopyWithoutUserdata(v))
    end

    return v1
end

return deepCopyWithoutUserdata