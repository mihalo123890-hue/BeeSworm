--[decompiled]
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.JellyBeanTossListener
-- Decompile time: 0.41 ms

local Events = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))
local JellyBeanToss = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("LocalFX").JellyBeanToss)

Events.ClientListen(
    "JellyBeanTossEvent",
    function(a1) -- Line: 4; upvalues: JellyBeanToss (val)
        if type(a1) ~= "table" then
            return
        end

        if type(a1.Batch) ~= "table" then
            if a1.Start and a1.End and a1.Type then
                JellyBeanToss(a1)
            end

            return
        end

        for i, v in ipairs(a1.Batch) do
            if v.Start and v.End and v.Type then
                task.delay(
                    tonumber(v.Delay) or 0,
                    function() -- Line: 12; upvalues: JellyBeanToss (upval), v (val)
                        JellyBeanToss(v)
                    end
                )
            end
        end
    end
)