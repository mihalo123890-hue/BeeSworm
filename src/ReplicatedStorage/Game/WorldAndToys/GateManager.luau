--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.WorldAndToys.GateManager
-- Decompile time: 0.78 ms

local v1 = {}
local u1 = nil

function v1.UpdateGateColors() -- Line: 3; upvalues: u1 (ref)
    if u1 == nil then
        local Gates = (game:GetService("Workspace")):FindFirstChild("Gates")
        u1 = Gates and Gates:GetChildren() or {}
    end

    local v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache")):Get()

    if v1 then
        local Door, LockDisplay, Requirements, v2
        local StatReqs = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("StatReqs"))
        local GateRequirements = (((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("WorldAndToys")):WaitForChild("GateRequirements")

        for i, v in ipairs(u1) do
            Requirements = GateRequirements and GateRequirements:FindFirstChild(v.Name)
                or v:FindFirstChild("Requirements")

            if Requirements then
                v2 = StatReqs.Check(v1, (require(Requirements)))

                if v:FindFirstChild("Door") then
                    Door = v.Door
                    Door.CanCollide = not v2

                    if not Door:FindFirstChild("DefaultTransparency") then
                        if not v2 then
                            Door.Color = Color3.fromRGB(255, 0, 0)
                            Door.Transparency = 0.1
                        else
                            Door.Color = Color3.fromRGB(0, 255, 0)
                            Door.Transparency = 0.5
                        end
                    end
                end

                LockDisplay = v:FindFirstChild("LockDisplay")

                if LockDisplay then
                    if not v2 then
                        LockDisplay.Decal.Transparency = 0
                    else
                        LockDisplay.Decal.Transparency = 1
                    end
                end
            end
        end
    end
end

return v1