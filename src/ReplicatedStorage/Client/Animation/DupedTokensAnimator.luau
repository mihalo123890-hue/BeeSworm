--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Animation.DupedTokensAnimator
-- Decompile time: 4.02 ms

local u0 = {CHARGE_TIME = 1}
local Folder = Instance.new("Folder")
Folder.Name = "DupedTokens"
Folder.Parent = game.Workspace.Camera
local Folder_2 = Instance.new("Folder")
Folder_2.Name = "HiddenDupedTokens"
Folder_2.Parent = game:GetService("ReplicatedStorage")
local TokenVisualAnimator = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Animation")):WaitForChild("TokenVisualAnimator"))
local PerformanceVisibility = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("PerformanceVisibility"))
local PerfDebug = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("PerfDebug"))

PerfDebug.StartLoop()

local u77 = nil
local u78 = {}
local u79 = {}
local u80 = 0

local function applyRecordVisibility(a1)
    -- Line: 22
    -- upvalues: PerformanceVisibility (val), Folder_2 (val), Folder (val)
    if not a1 then
        return
    end

    local v1 = PerformanceVisibility.ShouldHideDupedToken(a1.IsSmileToken)
    a1.Hidden = v1

    if a1.Body then
        local v2 = v1 and Folder_2 or Folder

        if a1.Body.Parent ~= v2 then
            a1.Body.Parent = v2
        end
    end
end

local function refreshDupedTokenVisibility()
    -- Line: 36
    -- upvalues: u78 (val), PerformanceVisibility (val), Folder_2 (val), Folder (val)
    local v1, v2

    for k, v in pairs(u78) do
        if v then
            v1 = PerformanceVisibility.ShouldHideDupedToken(v.IsSmileToken)
            v.Hidden = v1

            if v.Body then
                v2 = v1 and Folder_2 or Folder

                if v.Body.Parent ~= v2 then
                    v.Body.Parent = v2
                end
            end
        end
    end
end

PerformanceVisibility.Changed:Connect(function(a1)
    -- Line: 42
    -- upvalues: u78 (val), PerformanceVisibility (val), Folder_2 (val), Folder (val)
    local v1, v2

    if a1 == nil then
        for k, v in pairs(u78) do
            if v then
                v1 = PerformanceVisibility.ShouldHideDupedToken(v.IsSmileToken)
                v.Hidden = v1

                if v.Body then
                    v2 = v1 and Folder_2 or Folder

                    if v.Body.Parent ~= v2 then
                        v.Body.Parent = v2
                    end
                end
            end
        end
    elseif a1 == "Duped Tokens" then
        for k2, i in pairs(u78) do
            if i then
                v1 = PerformanceVisibility.ShouldHideDupedToken(i.IsSmileToken)
                i.Hidden = v1

                if i.Body then
                    v2 = v1 and Folder_2 or Folder

                    if i.Body.Parent ~= v2 then
                        i.Body.Parent = v2
                    end
                end
            end
        end
    end
end)

local function sampleLiveDupedTokens() -- Line: 48; upvalues: u78 (val), u79 (val), PerfDebug (val), Folder (val)
    if workspace:GetAttribute("PerfDebugEnabled") ~= true then
        return
    end

    local v1 = 0

    for k in pairs(u78) do
        v1 = v1 + 1
    end

    local v2 = 0

    for k2 in pairs(u79) do
        v2 = v2 + 1
    end

    PerfDebug.Sample("DupedTokens.Live", v1)
    PerfDebug.Sample("DupedTokens.Charging", v2)
    PerfDebug.Sample("DupedTokens.CameraChildren", #Folder:GetChildren())
end

local function getServerTime() -- Line: 62
    return workspace.ServerTime.Value
end

function u0.Init() -- Line: 65; upvalues: u0 (val)
    local Events = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))
    Events.ClientListen(
        "DupedTokenCreate",
        function(a1) -- Line: 68; upvalues: u0 (upval)
            u0.Spawn(a1)
        end
    )

    Events.ClientListen(
        "DupedTokenDestroy",
        function(a1, a2) -- Line: 72; upvalues: u0 (upval)
            u0.Destroy(a1, a2)
        end
    )

    Events.ClientListen(
        "DupedTokenCharge",
        function(a1, a2) -- Line: 76; upvalues: u0 (upval)
            u0.Charge(a1)
        end
    )

    Events.ClientListen(
        "DupedTokenUncharge",
        function(a1) -- Line: 80; upvalues: u0 (upval)
            u0.Uncharge(a1)
        end
    )
end

function u0.InitAnim() -- Line: 85; upvalues: u77 (ref), u80 (ref), u79 (val), u0 (val), PerfDebug (val)
    if not u77 then
        local RunService = game:GetService("RunService")
        local u6 = 0
        u77 = RunService.RenderStepped:Connect(function(a1)
            -- Line: 90
            -- upvalues: u6 (ref), u80 (upval), u77 (upval), u79 (upval), u0 (upval), PerfDebug (upval)
            u6 = u6 + a1

            if u6 < 0.006944444444444444 then
                return
            end

            u6 = 0
            local v1 = os.clock()

            if not (u80 <= 0) then
                local v2
                local v3 = time()

                for k, v in pairs(u79) do
                    v2 = math.clamp((v3 - k.ChargeStartTime) * 1, 0, 1)
                    u0.SetChargePercent(k, v2)
                end

                PerfDebug.Sample("DupedTokens.RenderCharging", u80)
            else
                u77:Disconnect()

                u77 = nil
            end

            PerfDebug.Time("DupedTokens.RenderStep", v1)
        end)
    end
end

local u96 = Color3.fromRGB(255, 0, 255)
local u101 = Color3.fromRGB(0, 0, 0)
local u106 = Color3.fromRGB(0, 0, 0)

function u0.SetChargePercent(a1, a2) -- Line: 119; upvalues: u106 (val), u101 (val)
    local Gui = a1.Gui
    local FrontCircle1 = Gui.FrontCircle1
    local FrontCircle2 = Gui.FrontCircle2
    a1.FrontGui.Smile.ImageTransparency = 1 - a2

    if a2 < 0.5 then
        FrontCircle2.ImageColor3 = u106
        FrontCircle2.Rotation = 180
        FrontCircle1.Rotation = 180 + 180 * (a2 * 2)

        return
    end

    FrontCircle2.ImageColor3 = u101
    FrontCircle2.Rotation = 0
    FrontCircle1.Rotation = 180 - 180 * ((a2 - 0.5) * 2)
end

function u0.Spawn(a1)
    -- Line: 135
    -- upvalues: PerfDebug (val), PerformanceVisibility (val), Folder (val), u78 (val), Folder_2 (val)
    -- upvalues: TokenVisualAnimator (val), u0 (val), sampleLiveDupedTokens (val)
    PerfDebug.Inc("DupedTokens.Spawn")

    local v1 = PerformanceVisibility.ShouldHideDupedToken(a1.IsSmileToken == true)
    local SourcePos = a1.SourcePos

    if SourcePos and not v1 then
        (require(((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("ParticleTools")))):MakeGlichTrail(SourcePos, a1.Pos, 0.1)
    end

    local v2 = script.C:Clone()
    v2.Anchored = true
    v2.Color = a1.Color
    v2.FrontDecal.Texture = a1.Icon
    v2.BackDecal.Texture = a1.Icon
    v2.CFrame = (CFrame.new(a1.Pos))
        * CFrame.fromEulerAnglesXYZ(0, math.rad((math.random()) * 360), 0)

    if a1.Glow then
        v2.Material = Enum.Material.Neon
    end

    if a1.IconColor then
        v2.FrontDecal.Color3 = a1.IconColor
        v2.BackDecal.Color3 = a1.IconColor
    end

    v2.Parent = Folder
    local v3 = math.max(0, a1.EndTime - workspace.ServerTime.Value)
    local FrontDecal = v2:FindFirstChild("FrontDecal")
    v1 = v2:FindFirstChild("BackDecal")
    local v4 = {
        Body = v2,
        Gui = v2.Attachment.BillboardGuiBack,
        FrontGui = v2.Attachment.BillboardGuiFront,
        Dur = a1.Dur,
        SpawnTime = a1.SpawnTime,
        ChargeStartTime = nil,
        Front = FrontDecal,
        Back = v1,
    }
    v4.IsSmileToken = a1.IsSmileToken == true
    u78[a1.ID] = v4

    if v4 then
        local v5 = PerformanceVisibility.ShouldHideDupedToken(v4.IsSmileToken)
        v4.Hidden = v5

        if v4.Body then
            local v6 = v5 and Folder_2 or Folder

            if v4.Body.Parent ~= v6 then
                v4.Body.Parent = v6
            end
        end
    end

    local Register = TokenVisualAnimator.Register
    local v7 = {
        SpinDuration = 2,
        BodyFadeTo = 0.75,
        FrontFadeTo = 0.4,
        BackFadeTo = 0.4,
        Front = FrontDecal,
        Back = v1,
        BaseCFrame = v2.CFrame,
        FadeDuration = v3,
        BodyFadeFrom = v2.Transparency,
    }
    v7.FrontFadeFrom = FrontDecal and FrontDecal.Transparency or 0
    v7.BackFadeFrom = v1 and v1.Transparency or 0

    Register(v4, v2, v7)
    u0.SetChargePercent(v4, 0)
    sampleLiveDupedTokens()

    if not v4.Hidden then
        PerfDebug.Inc("DupedTokens.GlitchAura")
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("GlitchFX")).AuraAroundToken(v4.Body, 2, nil, 10)
    end
end

function u0.Destroy(a1, a2)
    -- Line: 197
    -- upvalues: u78 (val), u79 (val), u80 (ref), PerfDebug (val), TokenVisualAnimator (val)
    -- upvalues: sampleLiveDupedTokens (val), u96 (val)
    local u3 = u78[a1]

    if not u3 then
        return
    end

    u78[a1] = nil
    local v1 = u79[u3] ~= nil
    u79[u3] = nil

    if v1 then
        u80 = math.max(0, u80 - 1)
    end

    PerfDebug.Inc("DupedTokens.Destroy")

    if not a2 or u3.Hidden then
        TokenVisualAnimator.Unregister(u3)
        u3.Body:Destroy()
        sampleLiveDupedTokens()

        return
    end

    u3.Body.Transparency = 0

    if u3.Body:FindFirstChild("FrontDecal") then
        u3.Body.FrontDecal.Transparency = 0
    end

    if u3.Body:FindFirstChild("BackDecal") then
        u3.Body.BackDecal.Transparency = 0
    end

    PerfDebug.Inc("DupedTokens.GlitchAura")
    ;(require(((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("GlitchFX")))).AuraAroundToken(u3.Body:Clone(), 2, nil, 10)

    u3.Gui.BackCircle.ImageColor3 = u96
    u3.Gui.FrontCircle1.ImageTransparency = 1
    u3.Gui.FrontCircle2.ImageTransparency = 1
    u3.FrontGui.Smile.ImageColor3 = u96
    u3.FrontGui.Smile.ImageTransparency = 0

    if TokenVisualAnimator.PlayDestroy(
        u3,
        0.25,
        0.75,
        function() -- Line: 233; upvalues: u3 (val), sampleLiveDupedTokens (upval)
            u3.Body:Destroy()
            sampleLiveDupedTokens()
        end
    ) then
        return
    end

    u3.Body:Destroy()
    sampleLiveDupedTokens()
end

function u0.Charge(a1)
    -- Line: 251
    -- upvalues: u78 (val), u79 (val), u80 (ref), PerfDebug (val), sampleLiveDupedTokens (val), u0 (val)
    local v1 = u78[a1]

    if not v1 or v1.ChargeStartTime then
        return
    end

    v1.ChargeStartTime = time()
    u79[v1] = true
    u80 = u80 + 1

    PerfDebug.Inc("DupedTokens.Charge")
    sampleLiveDupedTokens()
    u0.InitAnim()
end

function u0.Uncharge(a1)
    -- Line: 267
    -- upvalues: u78 (val), u79 (val), u80 (ref), PerfDebug (val), sampleLiveDupedTokens (val), u0 (val)
    local v1 = u78[a1]

    if not v1 or not v1.ChargeStartTime then
        return
    end

    v1.ChargeStartTime = nil
    u79[v1] = nil
    u80 = math.max(0, u80 - 1)

    PerfDebug.Inc("DupedTokens.Uncharge")
    sampleLiveDupedTokens()
    u0.SetChargePercent(v1, 0)
end

return u0