--[decompiled]
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.FrogVisibilityController
-- Decompile time: 2.37 ms

local applyFrogVisibility
game:GetService("ReplicatedStorage")

local Workspace = game:GetService("Workspace")
local ClientStatCache = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache"))
local PerformanceVisibility = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("PerformanceVisibility"))
local u48 = nil
local u49 = nil
local u50 = nil
local u54 = setmetatable(
    {},
    {__mode = "k"}
)
local u58 = setmetatable(
    {},
    {__mode = "k"}
)
local u62 = setmetatable(
    {},
    {__mode = "k"}
)
local u66 = setmetatable(
    {},
    {__mode = "k"}
)

local function getFrogVisibilityMode() -- Line: 17; upvalues: PerformanceVisibility (val)
    return PerformanceVisibility.GetMode("Frogs")
end

local function shouldHideFrog(a1) -- Line: 21; upvalues: PerformanceVisibility (val)
    local v1 = false

    if a1 ~= nil then
        v1 = a1:IsA("Model")
            and PerformanceVisibility.ShouldHide("Frogs", a1:GetAttribute("OwnerUserId"))
    end

    return v1
end

local function hasEnabledProperty(a1) -- Line: 27
    return (pcall(function() -- Line: 28; upvalues: a1 (val)
        return a1.Enabled
    end))
end

local function setEnabledIfPresent(a1, a2) -- Line: 34
    pcall(function() -- Line: 35; upvalues: a1 (val), a2 (val)
        a1.Enabled = a2
    end)
end

function applyFrogVisibility(a1)
    -- Line: 40
    -- upvalues: u54 (val), applyFrogVisibility (val), PerformanceVisibility (val), u58 (val), u62 (val), u66 (val)
    if a1 and a1:IsA("Model") then
        local v1, v2

        if not u54[a1] then
            u54[a1] = (a1.DescendantAdded:Connect(function()
                -- Line: 46
                -- upvalues: a1 (val), applyFrogVisibility (upval)
                task.defer(function() -- Line: 47; upvalues: a1 (upval), applyFrogVisibility (upval)
                    if a1.Parent then
                        applyFrogVisibility(a1)
                    end
                end)
            end))
            a1.Destroying:Once(function() -- Line: 53; upvalues: u54 (upval), a1 (val)
                local v1 = u54[a1]

                if v1 then
                    v1:Disconnect()

                    u54[a1] = nil
                end
            end)
        end

        local v3 = false

        if a1 ~= nil then
            v3 = a1:IsA("Model")
                and PerformanceVisibility.ShouldHide("Frogs", a1:GetAttribute("OwnerUserId"))
        end

        for i, v in ipairs(a1:GetDescendants()) do
            if not v:IsA("BasePart") then
                if v:IsA("Decal") then
                    if not v3 then
                        v1 = u62[v]

                        if v1 ~= nil then
                            v.Transparency = v1
                            u62[v] = nil
                        end
                    else
                        if u62[v] == nil then
                            u62[v] = v.Transparency
                        end

                        v.Transparency = 1
                    end
                elseif not v:IsA("Texture") then
                    if v:IsA("BillboardGui")
                        or v:IsA("ParticleEmitter")
                        or v:IsA("Beam")
                        or v:IsA("Trail")
                        or v:IsA("Sparkles") then
                        if v3 then
                            if u66[v] == nil
                                and pcall(function() -- Line: 28; upvalues: v (val)
                                    return v.Enabled
                                end) then
                                u66[v] = v.Enabled
                            end

                            local u111 = false
                            pcall(function() -- Line: 35; upvalues: v (val), u111 (val)
                                v.Enabled = u111
                            end)
                        elseif u66[v] ~= nil then
                            local u119 = u66[v]
                            pcall(function() -- Line: 35; upvalues: v (val), u119 (val)
                                v.Enabled = u119
                            end)

                            u66[v] = nil
                        end
                    end
                elseif not v3 then
                    v1 = u62[v]

                    if v1 ~= nil then
                        v.Transparency = v1
                        u62[v] = nil
                    end
                else
                    if u62[v] == nil then
                        u62[v] = v.Transparency
                    end

                    v.Transparency = 1
                end
            elseif not v3 then
                v1 = u58[v]
                v2 = u62[v]

                if v1 ~= nil then
                    v.LocalTransparencyModifier = v1
                    u58[v] = nil
                end

                if v2 ~= nil then
                    v.Transparency = v2
                    u62[v] = nil
                end
            else
                if u58[v] == nil then
                    u58[v] = v.LocalTransparencyModifier
                end

                if u62[v] == nil then
                    u62[v] = v.Transparency
                end

                v.LocalTransparencyModifier = 1
                v.Transparency = 1
            end
        end
    end
end

local function applyAllFrogs() -- Line: 113; upvalues: Workspace (val), applyFrogVisibility (val)
    local Frogs = Workspace:FindFirstChild("Frogs")

    if not Frogs then
        return
    end

    for i, v in ipairs(Frogs:GetChildren()) do
        applyFrogVisibility(v)
    end
end

local function trackFolder(a1)
    -- Line: 123
    -- upvalues: u48 (ref), u50 (ref), applyFrogVisibility (val), applyAllFrogs (val)
    if u48 == a1 then
        return
    end

    if u50 then
        u50:Disconnect()

        u50 = nil
    end

    u48 = a1

    if a1 then
        u50 = a1.ChildAdded:Connect(function(a1) -- Line: 133; upvalues: applyFrogVisibility (upval)
            task.defer(applyFrogVisibility, a1)
        end)
        applyAllFrogs()
    end
end

Workspace.ChildAdded:Connect(function(a1) -- Line: 140; upvalues: trackFolder (val)
    if a1.Name == "Frogs" then
        trackFolder(a1)
    end
end)

ClientStatCache:OnRefresh(
    function() -- Line: 146; upvalues: PerformanceVisibility (val), u49 (ref), applyAllFrogs (val)
        local Frogs = PerformanceVisibility.GetMode("Frogs")

        if Frogs ~= u49 then
            u49 = Frogs
            applyAllFrogs()
        end
    end,
    "FrogVisibilityController"
)

PerformanceVisibility.Changed:Connect(function(a1)
    -- Line: 154
    -- upvalues: u49 (ref), PerformanceVisibility (val), applyAllFrogs (val)
    if a1 == nil or a1 == "Frogs" then
        u49 = PerformanceVisibility.GetMode("Frogs")
        applyAllFrogs()
    end
end)

trackFolder(Workspace:FindFirstChild("Frogs"))

u49 = (PerformanceVisibility.GetMode("Frogs"))
applyAllFrogs()