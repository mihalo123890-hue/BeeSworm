--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Shared.Core.OsDay
-- Decompile time: 0.19 ms

return function() -- Line: 1
    local v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("OsTime"))()
        - 18000
    local v2 = math.floor(v1 / 86400)

    return v2, 86400 - (v1 - v2 * 86400)
end