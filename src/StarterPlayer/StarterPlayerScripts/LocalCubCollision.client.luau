--[decompiled]
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.LocalCubCollision
-- Decompile time: 1.58 ms

local u0 = nil
local u1 = nil
local u2 = {}

local function disconnectPart(a1) -- Line: 6; upvalues: u2 (val)
    local v1 = u2[a1]

    if not v1 then
        return
    end

    u2[a1] = nil

    for i, v in ipairs(v1) do
        v:Disconnect()
    end
end

local function applyPartPhysics(a1) -- Line: 17
    if not a1:IsA("BasePart") then
        return
    end

    if a1.CanCollide then
        a1.CanCollide = false
    end

    if a1.CanTouch then
        a1.CanTouch = false
    end

    pcall(function() -- Line: 27; upvalues: a1 (val)
        if a1.CollisionGroup ~= "CubBuddies" then
            a1.CollisionGroup = "CubBuddies"
        end
    end)
end

local function trackPart(a1) -- Line: 34; upvalues: u2 (val)
    if not a1:IsA("BasePart") then
        return
    end

    if a1:IsA("BasePart") then
        if a1.CanCollide then
            a1.CanCollide = false
        end

        if a1.CanTouch then
            a1.CanTouch = false
        end

        pcall(function() -- Line: 27; upvalues: a1 (val)
            if a1.CollisionGroup ~= "CubBuddies" then
                a1.CollisionGroup = "CubBuddies"
            end
        end)
    end

    if u2[a1] then
        return
    end

    u2[a1] = {
        (a1:GetPropertyChangedSignal("CanCollide")):Connect(function() -- Line: 43; upvalues: a1 (val)
            local u0 = a1

            if not u0:IsA("BasePart") then
                return
            end

            if u0.CanCollide then
                u0.CanCollide = false
            end

            if u0.CanTouch then
                u0.CanTouch = false
            end

            pcall(function() -- Line: 27; upvalues: u0 (val)
                if u0.CollisionGroup ~= "CubBuddies" then
                    u0.CollisionGroup = "CubBuddies"
                end
            end)
        end),
        (a1:GetPropertyChangedSignal("CanTouch")):Connect(function() -- Line: 46; upvalues: a1 (val)
            local u0 = a1

            if not u0:IsA("BasePart") then
                return
            end

            if u0.CanCollide then
                u0.CanCollide = false
            end

            if u0.CanTouch then
                u0.CanTouch = false
            end

            pcall(function() -- Line: 27; upvalues: u0 (val)
                if u0.CollisionGroup ~= "CubBuddies" then
                    u0.CollisionGroup = "CubBuddies"
                end
            end)
        end),
        (a1:GetPropertyChangedSignal("CollisionGroup")):Connect(function() -- Line: 49; upvalues: a1 (val)
            local u0 = a1

            if not u0:IsA("BasePart") then
                return
            end

            if u0.CanCollide then
                u0.CanCollide = false
            end

            if u0.CanTouch then
                u0.CanTouch = false
            end

            pcall(function() -- Line: 27; upvalues: u0 (val)
                if u0.CollisionGroup ~= "CubBuddies" then
                    u0.CollisionGroup = "CubBuddies"
                end
            end)
        end),
        (a1.Destroying:Connect(function() -- Line: 52; upvalues: a1 (val), u2 (upval)
            local v1 = u2[a1]

            if not v1 then
                return
            end

            u2[a1] = nil

            for i, v in ipairs(v1) do
                v:Disconnect()
            end
        end)),
    }
end

local function clearTrackedParts() -- Line: 58; upvalues: u2 (val)
    local v1

    for k in pairs(u2) do
        v1 = u2[k]

        if v1 then
            u2[k] = nil

            for i, v in ipairs(v1) do
                v:Disconnect()
            end
        end
    end
end

local function applyModelPhysics(a1) -- Line: 64; upvalues: trackPart (val)
    for i, v in ipairs(a1:GetDescendants()) do
        trackPart(v)
    end
end

local function hookCubsFolder(a1) -- Line: 70; upvalues: u1 (ref), u2 (val), u0 (ref), trackPart (val)
    local v1

    if u1 then
        u1:Disconnect()

        u1 = nil
    end

    for k in pairs(u2) do
        v1 = u2[k]

        if v1 then
            u2[k] = nil

            for i, v in ipairs(v1) do
                v:Disconnect()
            end
        end
    end

    u0 = a1

    if not u0 then
        return
    end

    for i2, i3 in ipairs(u0:GetDescendants()) do
        trackPart(i3)
    end

    u1 = u0.DescendantAdded:Connect(function(a1) -- Line: 81; upvalues: trackPart (upval)
        trackPart(a1)
    end)
end

hookCubsFolder(workspace:FindFirstChild("Cubs"))

workspace.ChildAdded:Connect(function(a1) -- Line: 87; upvalues: hookCubsFolder (val)
    if a1.Name == "Cubs" then
        hookCubsFolder(a1)
    end
end)

workspace.ChildRemoved:Connect(function(a1) -- Line: 92; upvalues: u0 (ref), hookCubsFolder (val)
    if a1 == u0 then
        hookCubsFolder(nil)
    end
end)