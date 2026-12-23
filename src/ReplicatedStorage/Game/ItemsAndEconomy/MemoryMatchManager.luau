--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.ItemsAndEconomy.MemoryMatchManager
-- Decompile time: 0.48 ms

local u0 = {}
require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("MemoryMatchGameTypes"))

local Events = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))
local u39 = false
local u40 = nil

function u0.SetActiveGame(a1) -- Line: 6; upvalues: u0 (val), u40 (ref)
    u0.InitListeners()

    u40 = a1
end

function u0.InitListeners() -- Line: 11; upvalues: u39 (ref), u40 (ref), Events (val)
    if not u39 then
        u39 = true
        local u2 = {}

        function u2.RevealTile(a1) -- Line: 16; upvalues: u40 (upval)
            if u40 then
                u40:RegisterTileRevealed(a1.TileIndex, a1.TileType)
            end
        end

        Events.ClientListen(
            "MemoryMatchEvent",
            function(a1) -- Line: 23; upvalues: u2 (val)
                u2[a1.Action](a1)
            end
        )
    end
end

return u0