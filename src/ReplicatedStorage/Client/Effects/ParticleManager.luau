--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Effects.ParticleManager
-- Decompile time: 3.39 ms

local u0 = {}
local RunService = game:GetService("RunService")
local BuffSparkles = script:FindFirstChild("BuffSparkles")

if not BuffSparkles then
    BuffSparkles = Instance.new("ParticleEmitter")
    BuffSparkles.Name = "BuffSparkles"
    BuffSparkles.Enabled = false
    BuffSparkles.Parent = script
end

local Rate = BuffSparkles.Rate
local u20 = {}
local u21 = {}
local u22 = {}
local Folder = Instance.new("Folder")
Folder.Name = "BuffSparkleEmitterPool"
Folder.Archivable = false

if not RunService:IsServer() then
    Folder.Parent = script
else
    Folder.Parent = game:GetService("ServerStorage")
end

local u38 = 0
local u39 = 0
local u40 = nil

local function getColorKey(a1) -- Line: 37
    if a1 == nil then
        return "default"
    end

    return string.format("color:%.9g,%.9g,%.9g", a1.R, a1.G, a1.B)
end

local function heapPush(a1, a2) -- Line: 44
    local v1, v2
    local v3 = #a1 + 1

    while v3 > 1 do
        v1 = math.floor(v3 / 2)
        v2 = a1[v1]

        if v2 <= a2 then
            break
        end

        a1[v3] = v2
        v3 = v1
    end

    a1[v3] = a2
end

local function heapPop(a1) -- Line: 58
    local v1 = a1[1]
    local v2 = table.remove(a1)

    if #a1 > 0 then
        local v3
        local v4 = 1
        local v5 = a1

        while true do
            v3 = v4 * 2

            if #v5 < v3 then
                break
            end

            if v3 < #v5 and v5[v3 + 1] < v5[v3] then
                v3 = v3 + 1
            end

            if v2 <= v5[v3] then
                break
            end

            v5[v4] = v5[v3]
            v4 = v3
        end

        v5[v4] = v2
    end

    return v1
end

local function parkEmitter(a1) -- Line: 82; upvalues: Folder (val), u22 (val), u21 (val)
    if not a1 then
        return false
    end

    if not pcall(function() -- Line: 87; upvalues: a1 (val), Folder (upval)
        a1.Enabled = false
        a1.Rate = 0

        a1:Clear()

        a1.Parent = Folder
    end) then
        u22[a1] = nil
        return false
    end

    if u22[a1] then
        return true
    end

    if not (#u21 < 128) then
        a1:Destroy()
        return false
    end

    u21[#u21 + 1] = a1
    u22[a1] = true

    return true
end

local function acquireEmitter()
    -- Line: 111
    -- upvalues: u21 (val), u22 (val), Folder (val), BuffSparkles (ref), Rate (val)
    while true do
        if not (#u21 > 0) then
            break
        end

        local u5 = table.remove(u21)
        u22[u5] = nil

        if pcall(function() -- Line: 115; upvalues: u5 (val), Folder (upval), BuffSparkles (upval), Rate (upval)
            u5.Parent = Folder
            u5.Color = BuffSparkles.Color
            u5.Rate = Rate
            u5.Enabled = BuffSparkles.Enabled
        end) then
            return u5
        end
    end

    local v1 = BuffSparkles:Clone()
    v1.Color = BuffSparkles.Color
    v1.Rate = Rate
    v1.Enabled = BuffSparkles.Enabled

    return v1
end

local function removeGroup(a1, a2) -- Line: 133; upvalues: u20 (val), u39 (ref), u38 (ref), parkEmitter (val)
    local v1 = u20[a1.Parent]

    if v1 then
        v1[a1.ColorKey] = nil

        if next(v1) == nil then
            u20[a1.Parent] = nil
        end
    end

    u39 = math.max(0, u39 - 1)

    if a2 then
        u38 = math.max(0, u38 - #a1.Retirements)
    end

    local Emitter = a1.Emitter
    a1.Emitter = nil

    parkEmitter(Emitter)
end

local function createGroup(a1, a2, a3)
    -- Line: 152
    -- upvalues: acquireEmitter (val), parkEmitter (val), u20 (val), u39 (ref)
    local u4 = acquireEmitter()

    if a2 ~= nil then
        u4.Color = ColorSequence.new(a2)
    end

    if not pcall(function() -- Line: 157; upvalues: u4 (val), a1 (val)
        u4.Parent = a1
    end) then
        parkEmitter(u4)
        return nil
    end

    local v1 = u20[a1]

    if not v1 then
        u20[a1] = {}
    end

    local v2 = {
        ActiveCount = 0,
        LastRequestAt = (-1 / 0),
        Parent = a1,
        ColorKey = a3,
        Emitter = u4,
        Expirations = {},
        Retirements = {},
    }
    v1[a3] = v2
    u39 = u39 + 1

    return v2
end

function u0.InitUpdateLoop() -- Line: 185; upvalues: u40 (ref), RunService (val), u0 (val), u39 (ref)
    if u40 and u40.Connected then
        return
    end

    u40 = nil
    local u4 = 0
    u40 = RunService.Stepped:Connect(function(a1, a2)
        -- Line: 192
        -- upvalues: u4 (ref), u0 (upval), u39 (upval), u40 (upval)
        u4 = u4 + a2

        if u4 < 0.2 then
            return
        end

        u4 = u4 % 0.2
        u0.UpdateSparkles()

        if u39 <= 0 then
            u40:Disconnect()

            u40 = nil
        end
    end)
end

function u0.CreateSparkles(a1, a2, a3)
    -- Line: 206
    -- upvalues: u38 (ref), u20 (val), u39 (ref), parkEmitter (val), createGroup (val), heapPush (val)
    -- upvalues: BuffSparkles (ref), Rate (val), u0 (val)
    if a1 and not (u38 >= 2500) then
        local v1 = if a2 ~= nil then
            string.format("color:%.9g,%.9g,%.9g", a2.R, a2.G, a2.B)
        else
            "default"
        local v2 = u20[a1]
        local v3 = v2 and v2[v1]

        if v3 then
            if not v3.Emitter or v3.Emitter.Parent ~= a1 then
                v2 = u20[v3.Parent]

                if v2 then
                    v2[v3.ColorKey] = nil

                    if next(v2) == nil then
                        u20[v3.Parent] = nil
                    end
                end

                u39 = math.max(0, u39 - 1)
                u38 = math.max(0, u38 - #v3.Retirements)
                local Emitter = v3.Emitter
                v3.Emitter = nil

                parkEmitter(Emitter)

                v3 = nil
            end
        end

        if not v3 and not (createGroup(a1, a2, v1)) then
            return nil
        end

        v1 = time()

        if v1 - v3.LastRequestAt <= 0.05 then
            return v3.Emitter
        end

        v3.LastRequestAt = v1
        local v4 = v1 + (if a3 ~= nil then a3 else 1)

        heapPush(v3.Expirations, v4)
        heapPush(v3.Retirements, v4 + 1)

        v3.ActiveCount = v3.ActiveCount + 1
        u38 = u38 + 1
        v3.Emitter.Enabled = BuffSparkles.Enabled
        v3.Emitter.Rate = Rate * math.min(v3.ActiveCount, 6)

        u0.InitUpdateLoop()

        return v3.Emitter
    end

    return nil
end

function u0.UpdateSparkles()
    -- Line: 243
    -- upvalues: u20 (val), u39 (ref), u38 (ref), parkEmitter (val), heapPop (val), Rate (val)
    local Emitter, Emitter_2, Emitter_3, v1, v2
    local v3 = time()

    for k, v in pairs(u20) do
        for k2, i in pairs(v) do
            Emitter = i.Emitter

            if not Emitter then
                v1 = u20[i.Parent]

                if v1 then
                    v1[i.ColorKey] = nil

                    if next(v1) == nil then
                        u20[i.Parent] = nil
                    end
                end

                u39 = math.max(0, u39 - 1)
                u38 = math.max(0, u38 - #i.Retirements)
                Emitter_3 = i.Emitter
                i.Emitter = nil

                parkEmitter(Emitter_3)
            elseif Emitter.Parent ~= nil then
                v1 = false

                while i.Expirations[1] do
                    if not (i.Expirations[1] <= v3) then
                        break
                    end

                    heapPop(i.Expirations)

                    v2 = i.ActiveCount - 1
                    i.ActiveCount = math.max(0, v2)
                    v1 = true
                end

                if v1 then
                    Emitter.Rate = Rate * math.min(i.ActiveCount, 6)
                end

                while i.Retirements[1] do
                    if not (i.Retirements[1] < v3) then
                        break
                    end

                    heapPop(i.Retirements)

                    u38 = math.max(0, u38 - 1)
                end

                if #i.Retirements == 0 then
                    v1 = u20[i.Parent]

                    if v1 then
                        v1[i.ColorKey] = nil

                        if next(v1) == nil then
                            u20[i.Parent] = nil
                        end
                    end

                    u39 = math.max(0, u39 - 1)
                    Emitter_2 = i.Emitter
                    i.Emitter = nil

                    parkEmitter(Emitter_2)
                end
            else
                v1 = u20[i.Parent]

                if v1 then
                    v1[i.ColorKey] = nil

                    if next(v1) == nil then
                        u20[i.Parent] = nil
                    end
                end

                u39 = math.max(0, u39 - 1)
                u38 = math.max(0, u38 - #i.Retirements)
                Emitter_3 = i.Emitter
                i.Emitter = nil

                parkEmitter(Emitter_3)
            end
        end
    end
end

function u0.Update() -- Line: 274; upvalues: u0 (val)
    u0.UpdateSparkles()
end

return u0