--[decompiled]
-- Script path: game:GetService("Workspace").NPCs.Onett.Onett.Animate
-- Decompile time: 6.07 ms

local v1
local Parent = script.Parent
local Humanoid = Parent:WaitForChild("Humanoid")
local u6 = "Standing"
local success, err = pcall(function() -- Line: 5
    return UserSettings():IsUserFeatureEnabled("UserNoUpdateOnLoop")
end)
local u11 = success and err
local u12 = ""
local u13 = nil
local u14 = nil
local u15 = nil
local u16 = 1
local u17 = nil
local u18 = nil
local u19 = {}
local u20 = {
    idle = {
        {id = "http://www.roblox.com/asset/?id=507766666", weight = 1},
        {id = "http://www.roblox.com/asset/?id=507766951", weight = 1},
        {id = "http://www.roblox.com/asset/?id=507766388", weight = 9},
    },
    walk = {{id = "http://www.roblox.com/asset/?id=507777826", weight = 10}},
    run = {{id = "http://www.roblox.com/asset/?id=507767714", weight = 10}},
    swim = {{id = "http://www.roblox.com/asset/?id=507784897", weight = 10}},
    swimidle = {{id = "http://www.roblox.com/asset/?id=507785072", weight = 10}},
    jump = {{id = "http://www.roblox.com/asset/?id=507765000", weight = 10}},
    fall = {{id = "http://www.roblox.com/asset/?id=507767968", weight = 10}},
    climb = {{id = "http://www.roblox.com/asset/?id=507765644", weight = 10}},
    sit = {{id = "http://www.roblox.com/asset/?id=507768133", weight = 10}},
    toolnone = {{id = "http://www.roblox.com/asset/?id=507768375", weight = 10}},
    toolslash = {{id = "http://www.roblox.com/asset/?id=522635514", weight = 10}},
    toollunge = {{id = "http://www.roblox.com/asset/?id=522638767", weight = 10}},
    wave = {{id = "http://www.roblox.com/asset/?id=507770239", weight = 10}},
    point = {{id = "http://www.roblox.com/asset/?id=507770453", weight = 10}},
    dance = {
        {id = "http://www.roblox.com/asset/?id=507771019", weight = 10},
        {id = "http://www.roblox.com/asset/?id=507771955", weight = 10},
        {id = "http://www.roblox.com/asset/?id=507772104", weight = 10},
    },
    dance2 = {
        {id = "http://www.roblox.com/asset/?id=507776043", weight = 10},
        {id = "http://www.roblox.com/asset/?id=507776720", weight = 10},
        {id = "http://www.roblox.com/asset/?id=507776879", weight = 10},
    },
    dance3 = {
        {id = "http://www.roblox.com/asset/?id=507777268", weight = 10},
        {id = "http://www.roblox.com/asset/?id=507777451", weight = 10},
        {id = "http://www.roblox.com/asset/?id=507777623", weight = 10},
    },
    laugh = {{id = "http://www.roblox.com/asset/?id=507770818", weight = 10}},
    cheer = {{id = "http://www.roblox.com/asset/?id=507770677", weight = 10}},
}
local u121 = {
    wave = false,
    point = false,
    dance = true,
    dance2 = true,
    dance3 = true,
    laugh = false,
    cheer = false,
}
local u134 = false

if not (pcall(function() -- Line: 175; upvalues: u134 (ref)
    u134 = UserSettings():IsUserFeatureEnabled("UserPreloadAnimations")
end)) then
    u134 = false
end

math.randomseed(tick())

function configureAnimationSet(a1, a2) -- Line: 183; upvalues: u19 (val), u134 (ref), Humanoid (val)
    if u19[a1] ~= nil then
        for k, v in pairs(u19[a1].connections) do
            v:disconnect()
        end
    end

    u19[a1] = {}
    local v1 = u19[a1]
    v1.count = 0
    v1 = u19[a1]
    v1.totalWeight = 0
    v1 = u19[a1]
    v1.connections = {}
    local u47 = true
    local u35 = false

    pcall(function() -- Line: 196; upvalues: u35 (ref)
        u35 = UserSettings():IsUserFeatureEnabled("UserAllowDisableCustomAnims2")
    end)

    if u35 then
        u47 = if (pcall(function() -- Line: 201; upvalues: u47 (ref)
            u47 = game:GetService("StarterPlayer").AllowCustomAnimations
        end)) then
            u47
        else
            true
    end

    local v2 = script:FindFirstChild(a1)

    if u47 and v2 ~= nil then
        local Weight, v3
        table.insert(
            u19[a1].connections,
            (v2.ChildAdded:connect(function(a1_2) -- Line: 211; upvalues: a1 (val), a2 (val)
                configureAnimationSet(a1, a2)
            end))
        )

        table.insert(
            u19[a1].connections,
            (v2.ChildRemoved:connect(function(a1_2) -- Line: 217; upvalues: a1 (val), a2 (val)
                configureAnimationSet(a1, a2)
            end))
        )

        local v4 = 1

        for k2, i in pairs(v2:GetChildren()) do
            if i:IsA("Animation") then
                table.insert(
                    u19[a1].connections,
                    (i.Changed:connect(function(a1_2) -- Line: 226; upvalues: a1 (val), a2 (val)
                        configureAnimationSet(a1, a2)
                    end))
                )

                v3 = u19[a1]
                v3[v4] = {}
                u19[a1][v4].anim = i
                Weight = i:FindFirstChild("Weight")

                if Weight ~= nil then
                    v3 = u19[a1][v4]
                    v3.weight = Weight.Value
                else
                    v3 = u19[a1][v4]
                    v3.weight = 1
                end

                v3 = u19[a1]
                v3.count = u19[a1].count + 1
                v3 = u19[a1]
                v3.totalWeight = u19[a1].totalWeight + u19[a1][v4].weight
                v4 = v4 + 1
            end
        end
    end

    if u19[a1].count <= 0 then
        local v5

        for k3, j in pairs(a2) do
            v5 = u19[a1]
            v5[k3] = {}
            v5 = u19[a1][k3]
            v5.anim = Instance.new("Animation")
            u19[a1][k3].anim.Name = a1
            u19[a1][k3].anim.AnimationId = j.id
            v5 = u19[a1][k3]
            v5.weight = j.weight
            v5 = u19[a1]
            v5.count = u19[a1].count + 1
            v5 = u19[a1]
            v5.totalWeight = u19[a1].totalWeight + j.weight
        end
    end

    if u134 then
        local count

        for k4, k5 in pairs(u19) do
            count = k5.count

            for n = 1, count do
                Humanoid:LoadAnimation(k5[n].anim)
            end
        end
    end
end

function scriptChildModified(a1) -- Line: 263; upvalues: u20 (val)
    local v1 = u20[a1.Name]

    if v1 ~= nil then
        configureAnimationSet(a1.Name, v1)
    end
end

script.ChildAdded:connect(scriptChildModified)
script.ChildRemoved:connect(scriptChildModified)

for k, v in pairs(u20) do
    configureAnimationSet(k, v)
end

local u169 = "None"
local u170 = 0
local u171 = 0

function stopAllAnimations()
    -- Line: 278
    -- upvalues: u12 (ref), u121 (val), u13 (ref), u15 (ref), u14 (ref), u18 (ref), u17 (ref)
    local v1 = u12
    local v2 = if u121[v1] == nil then v1 else if u121[v1] ~= false then v1 else "idle"
    u12 = ""
    u13 = nil

    if u15 ~= nil then
        u15:disconnect()
    end

    if u14 ~= nil then
        u14:Stop()
        u14:Destroy()

        u14 = nil
    end

    if u18 ~= nil then
        u18:disconnect()
    end

    if u17 ~= nil then
        u17:Stop()
        u17:Destroy()

        u17 = nil
    end

    return v2
end

function getHeightScale() -- Line: 302; upvalues: Humanoid (val)
    if Humanoid then
        local BodyHeightScale = Humanoid:FindFirstChild("BodyHeightScale")

        if BodyHeightScale and BodyHeightScale:IsA("NumberValue") then
            return BodyHeightScale.Value
        end
    end

    return 1
end

function setRunSpeed(a1) -- Line: 312; upvalues: u14 (ref), u17 (ref)
    local v1

    if a1 < 0.33 then
        u14:AdjustWeight(1)
        u17:AdjustWeight(0.0001)
    elseif not (a1 < 0.66) then
        u14:AdjustWeight(0.0001)
        u17:AdjustWeight(1)
    else
        v1 = (a1 - 0.33) / 0.33
        u14:AdjustWeight(1 - v1 + 0.0001)
        u17:AdjustWeight(v1 + 0.0001)
    end

    v1 = a1 * 1.25
    local v2 = getHeightScale()

    u17:AdjustSpeed(v1 / v2)
    u14:AdjustSpeed(v1 / v2)
end

function setAnimationSpeed(a1) -- Line: 330; upvalues: u16 (ref), u12 (ref), u14 (ref)
    if a1 ~= u16 then
        if u12 == "walk" then
            setRunSpeed(a1)
            return
        end

        u14:AdjustSpeed(a1)
    end
end

function keyFrameReachedFunc(a1)
    -- Line: 341
    -- upvalues: u12 (ref), u11 (val), u17 (ref), u14 (ref), u121 (val), u16 (ref), Humanoid (val)
    if a1 == "End" then
        if u12 ~= "walk" then
            local v1 = u12
            local v2 = if u121[v1] == nil then v1 else if u121[v1] ~= false then v1 else "idle"
            v1 = u16

            playAnimation(v2, 0.15, Humanoid)
            setAnimationSpeed(v1)
        else
            if u11 ~= true then
                u17.TimePosition = 0
                u14.TimePosition = 0

                return
            end

            if u17.Looped ~= true then
                u17.TimePosition = 0
            end

            if u14.Looped ~= true then
                u14.TimePosition = 0
            end
        end
    end
end

function rollAnimation(a1) -- Line: 366; upvalues: u19 (val)
    local v1 = math.random(1, u19[a1].totalWeight)
    local v2 = 1

    while u19[a1][v2].weight < v1 do
        v1 = v1 - u19[a1][v2].weight
        v2 = v2 + 1
    end

    return v2
end

function playAnimation(a1, a2, a3)
    -- Line: 376
    -- upvalues: u19 (val), u13 (ref), u14 (ref), u17 (ref), u11 (val), u16 (ref), u12 (ref), u15 (ref), u18 (ref)
    local v1 = rollAnimation(a1)
    local anim = u19[a1][v1].anim

    if anim ~= u13 then
        if u14 ~= nil then
            u14:Stop(a2)
            u14:Destroy()
        end

        if u17 ~= nil then
            u17:Stop(a2)
            u17:Destroy()

            if u11 == true then
                u17 = nil
            end
        end

        u16 = 1
        u14 = a3:LoadAnimation(anim)
        u14.Priority = Enum.AnimationPriority.Core

        u14:Play(a2)

        u12 = a1
        u13 = anim

        if u15 ~= nil then
            u15:disconnect()
        end

        u15 = u14.KeyframeReached:connect(keyFrameReachedFunc)

        if a1 == "walk" then
            u17 = a3:LoadAnimation(u19.run[(rollAnimation("run"))].anim)
            u17.Priority = Enum.AnimationPriority.Core

            u17:Play(a2)

            if u18 ~= nil then
                u18:disconnect()
            end

            u18 = u17.KeyframeReached:connect(keyFrameReachedFunc)
        end
    end
end

local u190 = ""
local u191 = nil
local u192 = nil
local u193 = nil

function toolKeyFrameReachedFunc(a1) -- Line: 418; upvalues: u190 (ref), Humanoid (val)
    if a1 == "End" then
        playToolAnimation(u190, 0, Humanoid)
    end
end

function playToolAnimation(a1, a2, a3, a4)
    -- Line: 424
    -- upvalues: u19 (val), u192 (ref), u191 (ref), u190 (ref), u193 (ref)
    local v1 = rollAnimation(a1)
    local anim = u19[a1][v1].anim

    if u192 ~= anim then
        if u191 ~= nil then
            u191:Stop()
            u191:Destroy()

            a2 = 0
        end

        u191 = a3:LoadAnimation(anim)

        if a4 then
            u191.Priority = a4
        end

        u191:Play(a2)

        u190 = a1
        u192 = anim
        u193 = u191.KeyframeReached:connect(toolKeyFrameReachedFunc)
    end
end

function stopToolAnimations() -- Line: 444; upvalues: u190 (ref), u193 (ref), u192 (ref), u191 (ref)
    local v1 = u190

    if u193 ~= nil then
        u193:disconnect()
    end

    u190 = ""
    u192 = nil

    if u191 ~= nil then
        u191:Stop()
        u191:Destroy()

        u191 = nil
    end

    return v1
end

function onRunning(a1) -- Line: 459; upvalues: Humanoid (val), u6 (ref), u121 (val), u12 (ref)
    if a1 > 0.5 then
        playAnimation("walk", 0.2, Humanoid)
        setAnimationSpeed(a1 / 16)

        u6 = "Running"

        return
    end

    if u121[u12] == nil then
        playAnimation("idle", 0.2, Humanoid)

        u6 = "Standing"
    end
end

function onDied() -- Line: 470; upvalues: u6 (ref)
    u6 = "Dead"
end

function onJumping() -- Line: 474; upvalues: Humanoid (val), u171 (ref), u6 (ref)
    playAnimation("jump", 0.1, Humanoid)

    u171 = 0.31
    u6 = "Jumping"
end

function onClimbing(a1) -- Line: 480; upvalues: Humanoid (val), u6 (ref)
    playAnimation("climb", 0.1, Humanoid)
    setAnimationSpeed(a1 / 5)

    u6 = "Climbing"
end

function onGettingUp() -- Line: 486; upvalues: u6 (ref)
    u6 = "GettingUp"
end

function onFreeFall() -- Line: 490; upvalues: u171 (ref), Humanoid (val), u6 (ref)
    if u171 <= 0 then
        playAnimation("fall", 0.2, Humanoid)
    end

    u6 = "FreeFall"
end

function onFallingDown() -- Line: 497; upvalues: u6 (ref)
    u6 = "FallingDown"
end

function onSeated() -- Line: 501; upvalues: u6 (ref)
    u6 = "Seated"
end

function onPlatformStanding() -- Line: 505; upvalues: u6 (ref)
    u6 = "PlatformStanding"
end

function onSwimming(a1) -- Line: 509; upvalues: Humanoid (val), u6 (ref)
    if not (a1 > 1) then
        playAnimation("swimidle", 0.4, Humanoid)

        u6 = "Standing"

        return
    end

    playAnimation("swim", 0.4, Humanoid)
    setAnimationSpeed(a1 / 10)

    u6 = "Swimming"
end

function animateTool() -- Line: 520; upvalues: u169 (ref), Humanoid (val)
    if u169 == "None" then
        playToolAnimation("toolnone", 0.1, Humanoid, Enum.AnimationPriority.Idle)
        return
    end

    if u169 == "Slash" then
        playToolAnimation("toolslash", 0, Humanoid, Enum.AnimationPriority.Action)
        return
    end

    if u169 == "Lunge" then
        playToolAnimation("toollunge", 0, Humanoid, Enum.AnimationPriority.Action)
    end
end

function getToolAnim(a1) -- Line: 532
    for i, v in ipairs(a1:GetChildren()) do
        if v.Name == "toolanim" and v.className == "StringValue" then
            return v
        end
    end

    return nil
end

local u210 = 0

function stepAnimate(a1)
    -- Line: 541
    -- upvalues: u210 (ref), u171 (ref), u6 (ref), Humanoid (val), Parent (val), u169 (ref), u170 (ref), u192 (ref)
    local Tool, v1
    local v2 = a1 - u210
    u210 = a1

    if u171 > 0 then
        u171 = u171 - v2
    end

    if u6 == "FreeFall" and u171 <= 0 then
        playAnimation("fall", 0.2, Humanoid)

        Tool = Parent:FindFirstChildOfClass("Tool")

        if Tool and Tool:FindFirstChild("Handle") then
            v1 = getToolAnim(Tool)

            if v1 then
                u169 = v1.Value
                v1.Parent = nil
                u170 = a1 + 0.3
            end

            if u170 < a1 then
                u170 = 0
                u169 = "None"
            end

            animateTool()

            return
        end

        stopToolAnimations()

        u169 = "None"
        u192 = nil
        u170 = 0

        return
    end

    if u6 == "Seated" then
        playAnimation("sit", 0.5, Humanoid)
        return
    end

    if u6 == "Running" then
        playAnimation("walk", 0.2, Humanoid)
    elseif u6 == "Dead"
        or u6 == "GettingUp"
        or u6 == "FallingDown"
        or u6 == "Seated"
        or u6 == "PlatformStanding" then
        stopAllAnimations()
    end

    Tool = Parent:FindFirstChildOfClass("Tool")

    if Tool and Tool:FindFirstChild("Handle") then
        v1 = getToolAnim(Tool)

        if v1 then
            u169 = v1.Value
            v1.Parent = nil
            u170 = a1 + 0.3
        end

        if u170 < a1 then
            u170 = 0
            u169 = "None"
        end

        animateTool()

        return
    end

    stopToolAnimations()

    u169 = "None"
    u192 = nil
    u170 = 0
end

Humanoid.Died:connect(onDied)
Humanoid.Running:connect(onRunning)
Humanoid.Jumping:connect(onJumping)
Humanoid.Climbing:connect(onClimbing)
Humanoid.GettingUp:connect(onGettingUp)
Humanoid.FreeFalling:connect(onFreeFall)
Humanoid.FallingDown:connect(onFallingDown)
Humanoid.Seated:connect(onSeated)
Humanoid.PlatformStanding:connect(onPlatformStanding)
Humanoid.Swimming:connect(onSwimming)

;(game:GetService("Players")).LocalPlayer.Chatted:connect(function(a1)
    -- Line: 591
    -- upvalues: u6 (ref), u121 (val), Humanoid (val)
    local v1 = ""

    if string.sub(a1, 1, 3) == "/e " then
        v1 = string.sub(a1, 4)
    elseif string.sub(a1, 1, 7) == "/emote " then
        v1 = string.sub(a1, 8)
    end

    if u6 == "Standing" and u121[v1] ~= nil then
        playAnimation(v1, 0.1, Humanoid)
    end
end)

playAnimation("idle", 0.1, Humanoid)

while Parent.Parent ~= nil do
    _, v1 = wait(0.1)
    stepAnimate(v1)
end