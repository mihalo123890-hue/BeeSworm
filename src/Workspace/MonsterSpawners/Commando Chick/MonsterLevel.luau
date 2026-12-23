--[decompiled]
-- Script path: game:GetService("Workspace").MonsterSpawners["Commando Chick"].MonsterLevel
-- Decompile time: 0.34 ms

return function(a1) -- Line: 2
    local PlayerTools = require(game.ServerStorage.PlayerTools)
    local v1 = PlayerTools.ModelToPlayer(a1)
    local v2 = v1 and PlayerTools.GetStats(v1)
    v1 = math.max(0, (tonumber(v2 and v2.Totals and v2.Totals.Kills and v2.Totals.Kills["Commando Chick"] or 0)) or 0)

    if v1 < 2 then
        return 3
    end

    return (math.clamp((math.floor(((math.sqrt(0.390625 + 1.5 * v1)) + -1.375) / 0.75 + 1)) + 3, 3, 25))
end