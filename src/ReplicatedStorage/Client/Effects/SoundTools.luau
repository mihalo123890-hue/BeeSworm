--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Effects.SoundTools
-- Decompile time: 0.41 ms

local v1 = {}
local Baseplate = game.Workspace:WaitForChild("Baseplate")
local Position = Baseplate.Position
local Debris = game:GetService("Debris")

function v1:Play(a2, a3, a4, a5) -- Line: 5; upvalues: Debris (val), Baseplate (val), Position (val)
    local u22 = nil

    if not a5 then
        if not a4 then
            u22 = Instance.new("Attachment")
        else
            u22 = Instance.new("Part")
            u22.Transparency = 1
            u22.Anchored = true
            u22.CanCollide = false
        end

        u22.Parent = Baseplate
        u22.Position = a2 - Position
        self.Parent = u22

        if a3 then
            Debris:AddItem(u22, a3)
        end
    else
        self.Parent = a5

        if a3 then
            Debris:AddItem(self, a3)
        end
    end

    if not a3 then
        self.Ended:connect(function() -- Line: 30; upvalues: u22 (ref), self (val)
            if u22 then
                u22:Destroy()
                return
            end

            self:Destroy()
        end)
    end

    self:Play()
end

return v1