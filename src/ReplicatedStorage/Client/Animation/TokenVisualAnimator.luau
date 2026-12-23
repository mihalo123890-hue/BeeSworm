--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Animation.TokenVisualAnimator
-- Decompile time: 4.64 ms

local u0 = {}
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Elastic = Enum.EasingStyle.Elastic
local Out = Enum.EasingDirection.Out
local Elastic_2 = Enum.EasingStyle.Elastic
local Out_2 = Enum.EasingDirection.Out
local Quart = Enum.EasingStyle.Quart
local Out_3 = Enum.EasingDirection.Out
local u17 = {}
local u18 = {}
local u19 = {}
local u20 = nil
local u21 = {}
local u22 = {}

local function lerpNumber(a1, a2, a3) -- Line: 22
    return a1 + (a2 - a1) * a3
end

local function getEasedAlpha(a1, a2, a3) -- Line: 26; upvalues: TweenService (val)
    if a1 <= 0 then
        return 0
    end

    if a1 >= 1 then
        return 1
    end

    return TweenService:GetValue(a1, a2, a3)
end

local function setTransparency(a1, a2) -- Line: 35
    if a1 and a1.Parent and a1.Transparency ~= a2 then
        a1.Transparency = a2
    end
end

local function removeState(a1) -- Line: 41; upvalues: u17 (val), u18 (val), u20 (ref), u19 (val)
    local Index = a1 and a1.Index

    if Index and u17[Index] == a1 then
        local v1 = #u17
        local v2 = u17[v1]
        u17[v1] = nil

        if Index < v1 then
            u17[Index] = v2
            v2.Index = Index
        end

        a1.Index = nil

        if u18[a1.Key] == a1 then
            u18[a1.Key] = nil
        end

        if #u17 == 0 and u20 then
            u20:Disconnect()

            u20 = nil
        end

        table.clear(a1)

        if #u19 < 256 then
            u19[#u19 + 1] = a1
        end
    end
end

local function finishState(a1) -- Line: 71; upvalues: removeState (val)
    local OnComplete = a1.OnComplete
    removeState(a1)

    if OnComplete then
        local success, err = pcall(OnComplete)

        if not success then
            warn("[TokenVisualAnimator] Completion callback failed:", err)
        end
    end
end

local function updateIdle(a1, a2, a3) -- Line: 82; upvalues: u21 (val), u22 (val), TweenService (val)
    local v1, v2
    local v3 = a3 - a1.StartTime

    if a1.SpinDuration and 0 < a1.SpinDuration then
        v1 = v3 % a1.SpinDuration / a1.SpinDuration
        u21[#u21 + 1] = a2
        u22[#u22 + 1] = a1.BaseCFrame * CFrame.Angles(0, a1.SpinAngle * v1, 0)
    end

    if not a1.SpawnFinished and a1.SpawnTargetSize then
        v1 = a1.SpawnDuration or 0

        if v1 <= 0 then
            if a2.Size ~= a1.SpawnTargetSize then
                a2.Size = a1.SpawnTargetSize
            end

            a1.SpawnFinished = true
        elseif not (v1 <= v3) then
            v2 = v3 / v1
            a2.Size = a1.SpawnStartSize:Lerp(a1.SpawnTargetSize, if not (v2 <= 0) then if not (v2 >= 1) then TweenService:GetValue(v2, a1.SpawnEasingStyle, a1.SpawnEasingDirection) else 1 else 0)
        else
            if a2.Size ~= a1.SpawnTargetSize then
                a2.Size = a1.SpawnTargetSize
            end

            a1.SpawnFinished = true
        end
    end

    if a1.FadeDuration and not a1.FadeFinished then
        local FadeDuration = a1.FadeDuration
        v1 = if not (FadeDuration <= 0) then
            math.clamp((a3 - a1.FadeStartTime) / FadeDuration, 0, 1)
        else
            1
        local BodyFadeFrom = a1.BodyFadeFrom
        local v4 = BodyFadeFrom + (a1.BodyFadeTo - BodyFadeFrom) * v1

        if a2 and a2.Parent and a2.Transparency ~= v4 then
            a2.Transparency = v4
        end

        local Front = a1.Front
        local FrontFadeFrom = a1.FrontFadeFrom
        v2 = FrontFadeFrom + (a1.FrontFadeTo - FrontFadeFrom) * v1

        if Front and Front.Parent and Front.Transparency ~= v2 then
            Front.Transparency = v2
        end

        local Back = a1.Back
        local BackFadeFrom = a1.BackFadeFrom
        v2 = BackFadeFrom + (a1.BackFadeTo - BackFadeFrom) * v1

        if Back and Back.Parent and Back.Transparency ~= v2 then
            Back.Transparency = v2
        end

        if v1 >= 1 then
            a1.FadeFinished = true
        end
    end
end

local function updateCollect(a1, a2, a3)
    -- Line: 127
    -- upvalues: Elastic_2 (val), Out_2 (val), TweenService (val), Quart (val), Out_3 (val), removeState (val)
    local v1, v2
    local v3 = a3 - a1.AnimationStartTime
    local LiftDuration = a1.LiftDuration

    if v3 < LiftDuration then
        v2 = v3 / LiftDuration
        a2.CFrame = a1.AnimationStartCFrame:Lerp(a1.AnimationTargetCFrame, if not (v2 <= 0) then if not (v2 >= 1) then TweenService:GetValue(v2, Elastic_2, Out_2) else 1 else 0)
        a2.Size = a1.AnimationStartSize:Lerp(a1.AnimationTargetSize, v1)

        return
    end

    if not a1.LiftFinished then
        a2.CFrame = a1.AnimationTargetCFrame
        a2.Size = a1.AnimationTargetSize
        a1.LiftFinished = true
    end

    v1 = v3 - LiftDuration
    local AnimationFadeDuration = a1.AnimationFadeDuration

    if v1 < AnimationFadeDuration then
        v2 = v1 / AnimationFadeDuration
        v3 = if not (v2 <= 0) then
            if not (v2 >= 1) then TweenService:GetValue(v2, Quart, Out_3) else 1
        else
            0
        a2.Size = a1.AnimationTargetSize:Lerp(Vector3.new(0, 0, 0), v3)
        local AnimationStartTransparency = a1.AnimationStartTransparency
        v2 = AnimationStartTransparency + (1 - AnimationStartTransparency) * v3

        if a2 and a2.Parent and a2.Transparency ~= v2 then
            a2.Transparency = v2
        end

        return
    end

    a2.Size = Vector3.new(0, 0, 0)

    if a2 and a2.Parent and a2.Transparency ~= 1 then
        a2.Transparency = 1
    end

    local OnComplete = a1.OnComplete
    removeState(a1)

    if OnComplete then
        local success, err = pcall(OnComplete)

        if not success then
            warn("[TokenVisualAnimator] Completion callback failed:", err)
        end
    end
end

local function updateDestroy(a1, a2, a3)
    -- Line: 157
    -- upvalues: Quart (val), Out_3 (val), TweenService (val), removeState (val)
    local v1 = a3 - a1.AnimationStartTime

    if v1 < a1.AnimationDuration then
        local v2 = v1 / a1.AnimationDuration
        local v3 = if not (v2 <= 0) then
            if not (v2 >= 1) then TweenService:GetValue(v2, Quart, Out_3) else 1
        else
            0
        a2.Size = a1.AnimationStartSize:Lerp(Vector3.new(0, 0, 0), v3)
    elseif not a1.DestroySizeFinished then
        a2.Size = Vector3.new(0, 0, 0)
        a1.DestroySizeFinished = true
    end

    if a1.AnimationHoldDuration <= v1 then
        local OnComplete = a1.OnComplete
        removeState(a1)

        if OnComplete then
            local success, err = pcall(OnComplete)

            if not success then
                warn("[TokenVisualAnimator] Completion callback failed:", err)
            end
        end
    end
end

local function step()
    -- Line: 172
    -- upvalues: u21 (val), u22 (val), u17 (val), removeState (val), updateCollect (val), updateDestroy (val)
    -- upvalues: updateIdle (val)
    local Body, v1
    local v2 = time()

    table.clear(u21)
    table.clear(u22)

    for i = #u17, 1, -1 do
        v1 = u17[i]
        Body = v1.Body

        if not Body or not Body:IsDescendantOf(workspace) then
            removeState(v1)
        elseif v1.Mode == "Collect" then
            updateCollect(v1, Body, v2)
        elseif v1.Mode ~= "Destroy" then
            updateIdle(v1, Body, v2)
        else
            updateDestroy(v1, Body, v2)
        end
    end

    if #u21 > 0 then
        workspace:BulkMoveTo(u21, u22, Enum.BulkMoveMode.FireCFrameChanged)
    end
end

local function ensureRenderLoop() -- Line: 196; upvalues: u20 (ref), RunService (val), step (val)
    if u20 and not u20.Connected then
        u20 = nil
    end

    if not u20 then
        u20 = RunService.RenderStepped:Connect(step)
    end
end

function u0.Register(a1, a2, a3)
    -- Line: 205
    -- upvalues: u0 (val), u19 (val), Elastic (val), Out (val), u17 (val), u18 (val), u20 (ref), RunService (val)
    -- upvalues: step (val)
    u0.Unregister(a1)

    local v1 = a3 or {}
    local Front = v1.Front or a2:FindFirstChild("FrontDecal")
    local Back = v1.Back or a2:FindFirstChild("BackDecal")
    local v2 = time()
    local v3 = table.remove(u19) or {}
    v3.Key = a1
    v3.Body = a2
    v3.Front = Front
    v3.Back = Back
    v3.Mode = "Idle"
    v3.StartTime = v2
    local BaseCFrame = v1.BaseCFrame or a2.CFrame
    v3.BaseCFrame = BaseCFrame
    v3.SpinDuration = v1.SpinDuration
    v3.SpinAngle = v1.SpinAngle or 3.141592653589793
    v3.SpawnDuration = v1.SpawnDuration
    local SpawnStartSize = v1.SpawnStartSize or a2.Size
    v3.SpawnStartSize = SpawnStartSize
    v3.SpawnTargetSize = v1.SpawnTargetSize
    local SpawnEasingStyle = v1.SpawnEasingStyle or Elastic
    v3.SpawnEasingStyle = SpawnEasingStyle
    local SpawnEasingDirection = v1.SpawnEasingDirection or Out
    v3.SpawnEasingDirection = SpawnEasingDirection
    v3.SpawnFinished = v1.SpawnTargetSize == nil
    v3.FadeStartTime = v2
    v3.FadeDuration = v1.FadeDuration
    local BodyFadeFrom = v1.BodyFadeFrom or a2.Transparency
    v3.BodyFadeFrom = BodyFadeFrom
    local BodyFadeTo = v1.BodyFadeTo or a2.Transparency
    v3.BodyFadeTo = BodyFadeTo
    local FrontFadeFrom = v1.FrontFadeFrom or Front and Front.Transparency or 0
    v3.FrontFadeFrom = FrontFadeFrom
    local FrontFadeTo = v1.FrontFadeTo or Front and Front.Transparency or 0
    v3.FrontFadeTo = FrontFadeTo
    local BackFadeFrom = v1.BackFadeFrom or Back and Back.Transparency or 0
    v3.BackFadeFrom = BackFadeFrom
    local BackFadeTo = v1.BackFadeTo or Back and Back.Transparency or 0
    v3.BackFadeTo = BackFadeTo
    v3.FadeFinished = v1.FadeDuration == nil
    u17[#u17 + 1] = v3
    v3.Index = #u17
    u18[a1] = v3

    if u20 and not u20.Connected then
        u20 = nil
    end

    if not u20 then
        u20 = RunService.RenderStepped:Connect(step)
    end

    return v3
end

function u0.PlayCollect(a1, a2, a3, a4, a5, a6)
    -- Line: 245
    -- upvalues: u18 (val), u0 (val), u20 (ref), RunService (val), step (val)
    local v1 = u18[a1]
    local Body = v1 and v1.Body

    if Body and Body.Parent then
        v1.Mode = "Collect"
        v1.AnimationStartTime = time()
        v1.AnimationStartCFrame = Body.CFrame
        v1.AnimationTargetCFrame = a2
        v1.AnimationStartSize = Body.Size
        v1.AnimationTargetSize = a3
        v1.AnimationStartTransparency = Body.Transparency
        v1.LiftDuration = a4
        v1.AnimationFadeDuration = a5
        v1.LiftFinished = false
        v1.OnComplete = a6

        if u20 and not u20.Connected then
            u20 = nil
        end

        if not u20 then
            u20 = RunService.RenderStepped:Connect(step)
        end

        return true
    end

    u0.Unregister(a1)

    return false
end

function u0.PlayDestroy(a1, a2, a3, a4)
    -- Line: 268
    -- upvalues: u18 (val), u0 (val), u20 (ref), RunService (val), step (val)
    local v1 = u18[a1]
    local Body = v1 and v1.Body

    if Body and Body.Parent then
        v1.Mode = "Destroy"
        v1.AnimationStartTime = time()
        v1.AnimationStartSize = Body.Size
        v1.AnimationDuration = a2
        v1.AnimationHoldDuration = math.max(a2, a3 or a2)
        v1.DestroySizeFinished = false
        v1.OnComplete = a4

        if u20 and not u20.Connected then
            u20 = nil
        end

        if not u20 then
            u20 = RunService.RenderStepped:Connect(step)
        end

        return true
    end

    u0.Unregister(a1)

    return false
end

function u0.Unregister(a1) -- Line: 287; upvalues: u18 (val), removeState (val)
    local v1 = u18[a1]

    if v1 then
        v1.OnComplete = nil
        removeState(v1)
    end
end

function u0.GetActiveCount() -- Line: 295; upvalues: u17 (val)
    return #u17
end

return u0