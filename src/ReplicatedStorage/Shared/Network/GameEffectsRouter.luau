--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Shared.Network.GameEffectsRouter
-- Decompile time: 0.10 ms

return {
    Run = function(a1) -- Line: 6
        if game:GetService("RunService"):IsServer() then
            return require(game.ServerStorage.GameEffectsServer).Run(a1)
        end
    end,
}