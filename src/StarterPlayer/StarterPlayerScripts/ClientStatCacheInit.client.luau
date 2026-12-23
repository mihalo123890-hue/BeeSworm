--[decompiled]
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.ClientStatCacheInit
-- Decompile time: 0.65 ms

local ClientStatCache = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache"))
local NPCs = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("NPCs"))
local GateManager = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("WorldAndToys")):WaitForChild("GateManager"))
local u57 = true
local u58 = false

local function refreshAlertsAndGates() -- Line: 6; upvalues: NPCs (val), u57 (ref), GateManager (val)
    NPCs.UpdateAlerts(u57)

    u57 = false
    GateManager.UpdateGateColors()
end

ClientStatCache:OnRefresh(
    function(a1, a2) -- Line: 11; upvalues: u57 (ref), NPCs (val), GateManager (val), u58 (ref)
        if a2 == "StatPacket" then
            return
        end

        if u57 then
            NPCs.UpdateAlerts(u57)

            u57 = false
            GateManager.UpdateGateColors()

            return
        end

        if u58 then
            return
        end

        u58 = true
        task.delay(
            0.35,
            function() -- Line: 24; upvalues: u58 (upval), NPCs (upval), u57 (upval), GateManager (upval)
                u58 = false
                NPCs.UpdateAlerts(u57)

                u57 = false
                GateManager.UpdateGateColors()
            end
        )
    end,
    "ClientStatCacheInit"
)

ClientStatCache:Update()