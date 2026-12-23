--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Shared.Core.RandomBias
-- Decompile time: 0.14 ms

return function(a1, a2, a3, a4, a5) -- Line: 1
    local random = a5 or math.random
    local v1 = random() * (a2 - a1) + a1
    local v2 = random() * a4

    return v1 * (1 - v2) + a3 * v2
end