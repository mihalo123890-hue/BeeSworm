--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Shared.Core.Shuffle
-- Decompile time: 0.29 ms

return function(a1) -- Line: 1
    local v1, v2, v3
    local v4 = #a1

    for i = v4, 1, -1 do
        v1 = math.random(v4)
        v2 = a1[v1]
        v3 = a1[i]
        a1[i] = v2
        a1[v1] = v3
    end

    return a1
end