--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Shared.Utils.CCRocketUtil
-- Decompile time: 0.22 ms

return {
    GetDelayTime = function() -- Line: 2
        return 0.1
    end,
    GetLaunchTime = function(a1) -- Line: 5
        return math.pow(a1, 0.7) / 15 + 0.2
    end,
}