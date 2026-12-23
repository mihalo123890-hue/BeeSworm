--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Animation.FieldCorruptionAnimator
-- Decompile time: 1.22 ms

local u0 = {}
local GlitchFX = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("GlitchFX"))
local u20 = 0
local u21 = {}

function u0.Init() -- Line: 5; upvalues: u0 (val)
    (require(((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events")))).ClientListen(
        "FieldCorruptionSet",
        function(a1, a2) -- Line: 7; upvalues: u0 (upval)
            u0.SetCorruption(a1, a2)
        end
    )

    task.spawn(function() -- Line: 11; upvalues: u0 (upval)
        while true do
            wait(0.5)
            u0.Update()
        end
    end)
end

function u0.SetCorruption(a1, a2) -- Line: 19; upvalues: u21 (ref), u20 (ref), GlitchFX (val)
    local v1 = u21[a1]

    if not v1 then
        if a2 <= 0 then
            return
        end

        v1 = {Amount = 0, NextFXTime = time() + 1 + math.random() * 2}
        local v2 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("LocalFlowerTools")).GetZone(a1)

        if not v2 then
            return
        end

        local v3 = v2.SourceRect:Clone()
        v3.Size = Vector3.new(v3.Size.X, 26, v3.Size.Z)
        v3.Position = Vector3.new(v3.Position.X, v3.Position.Y + 13, v3.Position.Z)
        v1.GlitchRect = v3
        u21[a1] = v1
        u20 = u20 + 1
    end

    if v1.Amount ~= a2 then
        if v1.Amount < a2 then
            GlitchFX.AuraAroundZonePart(v1.GlitchRect, 1, 2, nil, 10)
        end

        v1.Amount = a2

        if a2 <= 0 then
            u21[a1] = nil
            u20 = u20 - 1
        end
    end
end

function u0.UpdateZone(a1, a2) -- Line: 57; upvalues: GlitchFX (val)
    if a1.NextFXTime <= a2 then
        local v1 = math.clamp(a1.Amount * 0.001, 0, 1)
        GlitchFX.AuraAroundZonePart(a1.GlitchRect, 1, 2, nil, (math.floor(v1 * 3 + 10 + 0.5)))

        a1.NextFXTime = a2 + (v1 * -2.5 + 4 - 0.5 + math.random())
    end
end

function u0.Update() -- Line: 68; upvalues: u20 (ref), u21 (ref), u0 (val)
    if u20 > 0 then
        local v1 = time()
        local v2 = {}

        for k, v in pairs(u21) do
            if 0 < v.Amount then
                u0.UpdateZone(v, v1)

                v2[k] = v
            end
        end

        u21 = v2
    end
end

return u0