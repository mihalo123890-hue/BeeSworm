--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Systems.ParticleVisibility
-- Decompile time: 2.03 ms

local v1 = {}
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local PerformanceVisibility = require(((ReplicatedStorage:WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("PerformanceVisibility"))
local u25 = false
local u30 = setmetatable(
    {},
    {__mode = "k"}
)
local u34 = setmetatable(
    {},
    {__mode = "k"}
)
local u35 = {
    ParticleEmitter = true,
    Beam = true,
    Trail = true,
    Smoke = true,
    Fire = true,
    Sparkles = true,
}
local u36 = {"warning", "target", "crosshair", "precise", "hitbox", "flame", "fireant", "fire ant"}
local u47 = NumberSequence.new(1)

local function isVisual(a1) -- Line: 36; upvalues: u35 (val)
    return u35[a1.ClassName] == true
end

local function hasTransparency(a1) -- Line: 40
    return a1:IsA("ParticleEmitter") or a1:IsA("Beam") or a1:IsA("Trail")
end

local function isExempt(a1) -- Line: 44; upvalues: Workspace (val), u36 (val)
    local v1
    local Parent = a1

    while Parent do
        if Parent == Workspace then
            break
        end

        if a1:IsA("Beam") and Parent:IsA("Model") and Parent:FindFirstChildOfClass("Humanoid") then
            return true
        end

        v1 = string.lower(Parent.Name)

        for i, v in ipairs(u36) do
            if string.find(v1, v, 1, true) then
                return true
            end
        end

        Parent = Parent.Parent
    end

    return false
end

local function isHidden() -- Line: 64; upvalues: PerformanceVisibility (val)
    return PerformanceVisibility.GetBoolean("HideParticles", false)
end

local function captureState(a1) -- Line: 68
    local v1 = {}
    local success, err = pcall(function() -- Line: 70; upvalues: a1 (val)
        return a1.Enabled
    end)

    if success then
        v1.Enabled = err
    end

    local v2 = a1:IsA("ParticleEmitter") or a1:IsA("Beam") or a1:IsA("Trail")

    if v2 then
        local success_2, err_2 = pcall(function() -- Line: 77; upvalues: a1 (val)
            return a1.Transparency
        end)

        if success_2 then
            v1.Transparency = err_2
        end
    end

    return v1
end

local function hide(a1) -- Line: 87; upvalues: u47 (val)
    pcall(function() -- Line: 88; upvalues: a1 (val)
        a1.Enabled = false
    end)

    local v1 = a1:IsA("ParticleEmitter") or a1:IsA("Beam") or a1:IsA("Trail")

    if v1 then
        pcall(function() -- Line: 92; upvalues: a1 (val), u47 (upval)
            a1.Transparency = u47
        end)
    end
end

local function restore(a1, a2) -- Line: 98
    if a2.Enabled ~= nil then
        pcall(function() -- Line: 100; upvalues: a1 (val), a2 (val)
            a1.Enabled = a2.Enabled
        end)
    end

    if a2.Transparency ~= nil then
        pcall(function() -- Line: 105; upvalues: a1 (val), a2 (val)
            a1.Transparency = a2.Transparency
        end)
    end
end

local function applyTo(a1, a2)
    -- Line: 111
    -- upvalues: u35 (val), isExempt (val), u34 (val), u30 (val), captureState (val), hide (val), restore (val)
    if a1 and a1.Parent then
        local v1 = u35[a1.ClassName] == true

        if v1 and not isExempt(a1) then
            u34[a1] = true

            if a2 then
                if u30[a1] == nil then
                    u30[a1] = (captureState(a1))
                end

                hide(a1)

                return
            end

            v1 = u30[a1]

            if v1 ~= nil then
                restore(a1, v1)

                u30[a1] = nil
            end
        end
    end
end

local function refresh() -- Line: 132; upvalues: PerformanceVisibility (val), u34 (val), applyTo (val), u30 (val)
    local v1 = PerformanceVisibility.GetBoolean("HideParticles", false)

    for k in pairs(u34) do
        if not k.Parent then
            u34[k] = nil
            u30[k] = nil
        else
            applyTo(k, v1)
        end
    end
end

function v1.Init()
    -- Line: 144
    -- upvalues: u25 (ref), PerformanceVisibility (val), Workspace (val), u35 (val), applyTo (val), isHidden (val)
    -- upvalues: refresh (val)
    if u25 then
        return
    end

    u25 = true
    local v1 = PerformanceVisibility.GetBoolean("HideParticles", false)

    for i, v in ipairs(Workspace:GetDescendants()) do
        if u35[v.ClassName] == true then
            applyTo(v, v1)
        end
    end

    Workspace.DescendantAdded:Connect(function(a1)
        -- Line: 157
        -- upvalues: u35 (upval), applyTo (upval), isHidden (upval)
        if u35[a1.ClassName] == true then
            applyTo(a1, isHidden())
        end
    end)

    PerformanceVisibility.Changed:Connect(function(a1) -- Line: 163; upvalues: refresh (upval)
        if a1 == nil or a1 == "HideParticles" then
            refresh()
        end
    end)
end

return v1