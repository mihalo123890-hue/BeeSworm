--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Effects.GameEffectsClient
-- Decompile time: 0.26 ms

local v1
local v2 = {}
local u1 = {}

for i, v in ipairs(script:GetChildren()) do
    v1 = require(v)
    v1.Name = v.Name
    v2[v.Name] = v2
end

function u1.Run(a1) -- Line: 7
    return require(game.ServerStorage.GameEffectsServer).Run(a1)
end

function u1.PlayerRun(a1, a2) -- Line: 10; upvalues: u1 (val)
    local v1 = {}

    for k, v in pairs(a2) do
        v1[k] = v
    end

    v1.Player = a1
    u1.Run(v1)
end

return u1