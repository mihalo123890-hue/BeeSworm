--[decompiled]
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.ClientUpdate
-- Decompile time: 0.55 ms

require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("WorldAndToys")):WaitForChild("Activatables"))
require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))

local NPCs = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("NPCs"))
local MonsterTimers = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientScripts").MonsterTimers)
local GuideArrows = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("GuideArrows"))

require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("ParticleTools"))

spawn(function() -- Line: 7; upvalues: MonsterTimers (val), NPCs (val), GuideArrows (val)
    require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache")):WaitUntilLoad()

    local v1 = 0

    while wait(0.1) do
        if v1 % 10 == 0 then
            MonsterTimers.Update()
            NPCs.UpdateAlerts()
        end

        GuideArrows.Update()

        v1 = v1 + 1
    end
end)