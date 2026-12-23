--[decompiled]
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.NPCBearAnimator
-- Decompile time: 2.53 ms

local v1
local Workspace = game:GetService("Workspace")
local u5 = {NPCs = true, Happenings = true}
local u6 = {}
local u10 = setmetatable(
    {},
    {__mode = "k"}
)

local function isSupportedNpcModel(a1) -- Line: 11
    if not a1:IsA("Model") then
        return false
    end

    if a1:GetFullName():lower():find("bear", 1, true) ~= nil then
        return true
    end

    local v1 = false

    if a1.Name == "Stick Bug" then
        v1 = a1:FindFirstAncestor("NPCs") ~= nil
    end

    return v1
end

local function collectAnimations(a1, a2) -- Line: 26
    local v1 = {}

    for i, v in ipairs(a1:GetDescendants()) do
        if v:IsA("Animation")
            and v.Parent
            and v.Parent.Name:lower() == a2
            and v.AnimationId
            and v.AnimationId ~= "" then
            table.insert(v1, v)
        end
    end

    table.sort(
        v1,
        function(a1, a2) -- Line: 35
            return (a1:GetFullName()) < a2:GetFullName()
        end
    )

    return v1
end

local function findAnimationRoot(a1)
    -- Line: 41
    -- upvalues: Workspace (val), isSupportedNpcModel (val), collectAnimations (val)
    local v1
    local Parent = a1.Parent

    while Parent do
        if Parent == Workspace then
            break
        end

        if isSupportedNpcModel(Parent) then
            v1 = collectAnimations(Parent, "idle")

            if #v1 > 0 then
                return Parent, v1
            end

            v1 = collectAnimations(Parent, "pose")

            if #v1 > 0 then
                return Parent, v1
            end
        end

        Parent = Parent.Parent
    end

    return nil, nil
end

local function getAnimator(a1) -- Line: 60
    if a1 and a1.Parent then
        local Animator = a1:FindFirstChildOfClass("Animator")

        if not Animator then
            local success, err = pcall(function() -- Line: 66; upvalues: a1 (val)
                local Animator = Instance.new("Animator")
                Animator.Parent = a1

                return Animator
            end)

            if not success then
                return nil
            end

            Animator = err
        end

        return Animator
    end

    return nil
end

local function stopTrack(a1, a2) -- Line: 79
    if not a1 then
        return
    end

    pcall(function() -- Line: 83; upvalues: a1 (val), a2 (val)
        a1:Stop(a2 or 0.1)
    end)
end

local function destroyCachedTracks(a1) -- Line: 88; upvalues: u10 (val)
    local v1 = u10[a1]

    if not v1 then
        return
    end

    u10[a1] = nil

    for k, v in pairs(v1) do
        pcall(function() -- Line: 95; upvalues: v (val)
            v:Stop(0.1)
            v:Destroy()
        end)
    end
end

local function getCachedTrack(a1, a2, a3) -- Line: 102; upvalues: u10 (val)
    if a1 and a1.Parent and a2 and a2.Parent then
        local v1 = u10[a1]

        if not v1 then
            u10[a1] = {}
        end

        local v2 = v1[a3]

        if v2 then
            return v2
        end

        local success, err = pcall(function() -- Line: 117; upvalues: a2 (val), a3 (val)
            return a2:LoadAnimation(a3)
        end)

        if success and err then
            err.Priority = Enum.AnimationPriority.Idle
            err.Looped = true
            v1[a3] = err

            return err
        end

        return nil
    end

    return nil
end

local function playBearIdle(a1)
    -- Line: 129
    -- upvalues: u6 (val), findAnimationRoot (val), getAnimator (val), getCachedTrack (val), destroyCachedTracks (val)
    if not u6[a1] and a1.Parent then
        local u6_2, u7 = findAnimationRoot(a1)

        if u6_2 and u7 and #u7 ~= 0 then
            u6[a1] = true
            task.spawn(function()
                -- Line: 140
                -- upvalues: getAnimator (upval), a1 (val), u6 (upval), u7 (val), u6_2 (val), getCachedTrack (upval)
                -- upvalues: destroyCachedTracks (upval)
                local v1, v2, v3
                local v4 = getAnimator(a1)

                if not v4 then
                    u6[a1] = nil
                    return
                end

                local u29 = nil
                local v5 = math.random(1, #u7)

                while a1.Parent do
                    if not u6_2.Parent then
                        break
                    end

                    v1 = u7[v5]
                    v5 = v5 % #u7 + 1
                    v2 = getCachedTrack(a1, v4, v1)

                    if not v2 then
                        if a1.Parent and u6_2.Parent then
                            warn("[NPCBearAnimator] Failed to load idle animation for", u6_2:GetFullName(), v1 and v1.AnimationId)
                        end

                        task.wait(5)
                    else
                        u29 = v2

                        if not u29.IsPlaying then
                            pcall(function() -- Line: 158; upvalues: u29 (ref)
                                u29:Play(0.25, 1, 1)
                            end)
                        end

                        v3 = os.clock() + math.random(12, 20)

                        while a1.Parent do
                            if not u6_2.Parent or not (os.clock() < v3) then
                                break
                            end

                            task.wait(1)
                        end

                        local u54 = u29

                        if u54 then
                            local u55 = 0.25
                            pcall(function() -- Line: 83; upvalues: u54 (val), u55 (val)
                                u54:Stop(u55 or 0.1)
                            end)
                        end

                        u29 = nil
                    end
                end

                local u99 = u29

                if u99 then
                    local u100 = 0.1
                    pcall(function() -- Line: 83; upvalues: u99 (val), u100 (val)
                        u99:Stop(u100 or 0.1)
                    end)
                end

                destroyCachedTracks(a1)

                u6[a1] = nil
            end)
        end
    end
end

local function scan(a1) -- Line: 184; upvalues: playBearIdle (val)
    for i, v in ipairs(a1:GetDescendants()) do
        if v:IsA("Humanoid") then
            playBearIdle(v)
        end
    end
end

local u20 = {}

local function watchRoot(a1)
    -- Line: 194
    -- upvalues: u20 (val), scan (val), playBearIdle (val), destroyCachedTracks (val), u6 (val)
    if u20[a1] then
        return
    end

    u20[a1] = true
    scan(a1)

    a1.DescendantAdded:Connect(function(a1) -- Line: 200; upvalues: playBearIdle (upval)
        if a1:IsA("Humanoid") then
            task.defer(playBearIdle, a1)
        end
    end)

    a1.DescendantRemoving:Connect(function(a1) -- Line: 205; upvalues: destroyCachedTracks (upval), u6 (upval)
        if a1:IsA("Humanoid") then
            destroyCachedTracks(a1)

            u6[a1] = nil
        end
    end)
end

for k in pairs(u5) do
    v1 = Workspace:FindFirstChild(k)

    if v1 then
        watchRoot(v1)
    end
end

Workspace.ChildAdded:Connect(function(a1) -- Line: 220; upvalues: u5 (val), watchRoot (val)
    if u5[a1.Name] then
        watchRoot(a1)
    end
end)