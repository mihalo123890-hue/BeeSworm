--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Animation.RainbowPartAnimator
-- Decompile time: 1.75 ms

local u0 = {}
local u1 = nil
local u2 = nil
local u7 = Color3.fromRGB(255, 255, 124)
local u8 = 0
local u9 = false

function u0.Init() -- Line: 7; upvalues: u9 (ref), u0 (val)
    local Parent, v1

    if u9 then
        return
    end

    u9 = true
    ;(require(((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events")))).ClientListen(
        "AddRainbowPart",
        function(a1, a2) -- Line: 13; upvalues: u0 (upval)
            u0.AddPart(a1, a2)
        end
    )

    local Sprouts = workspace:WaitForChild("Sprouts")
    Sprouts.DescendantAdded:Connect(function(a1) -- Line: 17; upvalues: u0 (upval)
        if a1.Name == "RainbowTag" then
            local Parent = a1.Parent

            if Parent and Parent:IsA("BasePart") then
                u0.AddPart(
                    Parent,
                    {
                        SkipParticles = false,
                        RainbowSpeed = tonumber((a1:GetAttribute("RainbowSpeed"))) or 1,
                    }
                )
            end
        end
    end)

    for i, v in ipairs(Sprouts:GetChildren()) do
        v1 = v:FindFirstChild("RainbowTag", true)
        Parent = v1 and v1.Parent

        if Parent and Parent:IsA("BasePart") then
            u0.AddPart(
                Parent,
                {
                    SkipParticles = false,
                    RainbowSpeed = tonumber((v1:GetAttribute("RainbowSpeed"))) or 1,
                }
            )
        end
    end
end

function u0.Update(a1) -- Line: 42; upvalues: u1 (ref), u8 (ref), u7 (val), u2 (ref)
    if u1 then
        local RainbowPhase, v1, v2
        local AnimSpeed = script:FindFirstChild("AnimSpeed")
        local v3 = (AnimSpeed and AnimSpeed.Value or 1) * a1

        if require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatTools")).GetSetting("HideGlitchFX", false) then
            v3 = v3 * 0.2
        end

        u8 = (u8 + v3) % 1
        local Intensity = script:FindFirstChild("Intensity")
        local Value_2 = Intensity and Intensity.Value or 1
        v3 = u7:Lerp(Color3.fromHSV(u8, Value_2, Value_2), 0.9)
        local v4 = 0

        for k, v in pairs(u1) do
            v2 = v3
            v1 = tonumber(v.RainbowSpeed)

            if v1 then
                RainbowPhase = v.RainbowPhase or u8
                v.RainbowPhase = (RainbowPhase + v1 * a1) % 1
                v2 = u7:Lerp(Color3.fromHSV(v.RainbowPhase, Value_2, Value_2), 0.9)
            end

            if k:IsA("BasePart") then
                k.Color = v2
            elseif k:IsA("Decal") or k:IsA("Texture") or k:IsA("GuiObject") then
                k.Color3 = v2
            end

            v4 = v4 + 1
        end

        if v4 <= 0 then
            u1 = nil
            u2:Disconnect()
        end
    end
end

function u0.AddPart(a1, a2) -- Line: 75; upvalues: u1 (ref), u2 (ref), u0 (val)
    if u1 == nil then
        u1 = {}
        u2 = (game:GetService("RunService")).RenderStepped:Connect(u0.Update)
        u1[a1] = a2 or {}

        if a1:IsA("BasePart") then
            if not a2 then
                for i4, j in ipairs(script.Particles:GetChildren()) do
                    j:Clone().Parent = a1
                end
            elseif not a2.SkipParticles then
                for i5, k in ipairs(script.Particles:GetChildren()) do
                    k:Clone().Parent = a1
                end
            end
        end

        a1.Destroying:Connect(function() -- Line: 89; upvalues: u0 (upval), a1 (val)
            u0.RemovePart(a1)
        end)

        return
    end

    if u1[a1] then
        return
    end

    u1[a1] = a2 or {}

    if a1:IsA("BasePart") then
        if not a2 then
            for i, v in ipairs(script.Particles:GetChildren()) do
                v:Clone().Parent = a1
            end
        elseif not a2.SkipParticles then
            for i2, i3 in ipairs(script.Particles:GetChildren()) do
                i3:Clone().Parent = a1
            end
        end
    end

    a1.Destroying:Connect(function() -- Line: 89; upvalues: u0 (upval), a1 (val)
        u0.RemovePart(a1)
    end)
end

function u0.RemovePart(a1) -- Line: 94; upvalues: u1 (ref)
    if u1 then
        u1[a1] = nil
    end
end

return u0