--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Shared.Core.Class
-- Decompile time: 0.39 ms

return function(a1) -- Line: 1
    local v1 = a1 or {}
    local u3 = {__metatable = v1, __index = v1}
    local new = v1.new
        or function(a1, a2) -- Line: 7; upvalues: u3 (val)
            return (setmetatable(
                a2 or {},
                u3
            ))
        end
    v1.new = new
    local copy = v1.copy
        or function(a1, ...) -- Line: 10
            local v1 = a1:new((unpack(...)))

            for k, v in pairs(a1) do
                v1[k] = v
            end

            return v1
        end
    v1.copy = copy

    return u3
end