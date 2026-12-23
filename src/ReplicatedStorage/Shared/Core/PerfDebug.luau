--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Shared.Core.PerfDebug
-- Decompile time: 5.83 ms

local startFlushLoop
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local u10 = {}
local u11 = {}
local u12 = {}
local u13 = {}
local u14 = false
local u16 = os.clock()
local u17 = false
local u18 = nil
local u19 = false
local u20 = {
    Count = 0,
    TotalMs = 0,
    LastMs = 0,
    WorstMs = 0,
    Hitches33 = 0,
    Hitches50 = 0,
    Hitches100 = 0,
}
local u27 = workspace:GetAttribute("PerfDebugEnabled") == true
local u35 = tonumber((workspace:GetAttribute("PerfDebugInterval"))) or 5
local u43 = tostring((workspace:GetAttribute("PerfDebugFocusPrefixes")) or "")
local u44 = nil
local u45 = nil

;(workspace:GetAttributeChangedSignal("PerfDebugEnabled")):Connect(function()
    -- Line: 34
    -- upvalues: u27 (ref), u45 (ref), u44 (ref)
    u27 = workspace:GetAttribute("PerfDebugEnabled") == true

    if u45 then
        u45()
    end

    if u44 then
        u44()
    end
end)

;(workspace:GetAttributeChangedSignal("PerfDebugInterval")):Connect(function()
    -- Line: 44
    -- upvalues: u35 (ref), u44 (ref)
    u35 = tonumber((workspace:GetAttribute("PerfDebugInterval"))) or 5

    if u44 then
        u44()
    end
end)

;(workspace:GetAttributeChangedSignal("PerfDebugWorkspaceScanEvery")):Connect(function()
    -- Line: 51
    -- upvalues: u44 (ref)
    if u44 then
        u44()
    end
end)

;(workspace:GetAttributeChangedSignal("PerfDebugFocusPrefixes")):Connect(function()
    -- Line: 57
    -- upvalues: u43 (ref), u44 (ref)
    u43 = tostring((workspace:GetAttribute("PerfDebugFocusPrefixes")) or "")

    if u44 then
        u44()
    end
end)

local function isEnabled() -- Line: 64; upvalues: u27 (ref)
    return u27
end

function u10.IsEnabled() -- Line: 68; upvalues: u27 (ref)
    return u27
end

local function getInterval() -- Line: 72; upvalues: u35 (ref)
    if u35 and u35 > 0 then
        return u35
    end

    return 5
end

local function getSideLabel() -- Line: 79; upvalues: RunService (val)
    if RunService:IsServer() then
        return "Server"
    end

    return "Client"
end

local function shouldIncludeKey(a1) -- Line: 86; upvalues: u43 (ref)
    if u43 == "" then
        return true
    end

    local v1 = tostring(a1 or "")

    for i in string.gmatch(u43, "[^,%s]+") do
        if string.sub(v1, 1, #i) == i then
            return true
        end
    end

    return false
end

local function ensureSnapshotFolder() -- Line: 99; upvalues: RunService (val), ReplicatedStorage (val)
    if not RunService:IsServer() then
        return ReplicatedStorage:FindFirstChild("PerfDebugSnapshots")
    end

    local PerfDebugSnapshots = ReplicatedStorage:FindFirstChild("PerfDebugSnapshots")

    if not PerfDebugSnapshots then
        PerfDebugSnapshots = Instance.new("Folder")
        PerfDebugSnapshots.Name = "PerfDebugSnapshots"
        PerfDebugSnapshots.Parent = ReplicatedStorage
    end

    return PerfDebugSnapshots
end

local function writeSnapshot(a1, a2) -- Line: 113; upvalues: RunService (val), ReplicatedStorage (val)
    if RunService:IsServer() and type(a2) == "string" then
        local PerfDebugSnapshots

        if RunService:IsServer() then
            local PerfDebugSnapshots_2 = ReplicatedStorage:FindFirstChild("PerfDebugSnapshots")

            if not PerfDebugSnapshots_2 then
                PerfDebugSnapshots_2 = Instance.new("Folder")
                PerfDebugSnapshots_2.Name = "PerfDebugSnapshots"
                PerfDebugSnapshots_2.Parent = ReplicatedStorage
            end

            PerfDebugSnapshots = PerfDebugSnapshots_2
        else
            PerfDebugSnapshots = ReplicatedStorage:FindFirstChild("PerfDebugSnapshots")
        end

        local v1 = PerfDebugSnapshots:FindFirstChild(a1)

        if not v1 then
            v1 = Instance.new("StringValue")
            v1.Name = a1
            v1.Parent = PerfDebugSnapshots
        end

        v1.Value = a2
        v1:SetAttribute("UpdatedAt", (os.clock()))
    end
end

local function ensureRemote() -- Line: 129; upvalues: RunService (val), ReplicatedStorage (val)
    if not RunService:IsServer() then
        return ReplicatedStorage:FindFirstChild("PerfDebugRemote")
    end

    local PerfDebugRemote = ReplicatedStorage:FindFirstChild("PerfDebugRemote")

    if not PerfDebugRemote then
        PerfDebugRemote = Instance.new("RemoteEvent")
        PerfDebugRemote.Name = "PerfDebugRemote"
        PerfDebugRemote.Parent = ReplicatedStorage
    end

    return PerfDebugRemote
end

function u44() -- Line: 142; upvalues: RunService (val), ReplicatedStorage (val)
    if not RunService:IsServer() and RunService:IsStudio() then
        local PerfDebugRemote

        if not RunService:IsServer() then
            PerfDebugRemote = ReplicatedStorage:FindFirstChild("PerfDebugRemote")
        else
            local PerfDebugRemote_2 = ReplicatedStorage:FindFirstChild("PerfDebugRemote")

            if not PerfDebugRemote_2 then
                PerfDebugRemote_2 = Instance.new("RemoteEvent")
                PerfDebugRemote_2.Name = "PerfDebugRemote"
                PerfDebugRemote_2.Parent = ReplicatedStorage
            end

            PerfDebugRemote = PerfDebugRemote_2
        end

        if not PerfDebugRemote then
            return
        end

        pcall(function() -- Line: 152; upvalues: PerfDebugRemote (val)
            PerfDebugRemote:FireServer({
                Type = "PerfDebugConfig",
                Enabled = workspace:GetAttribute("PerfDebugEnabled") == true,
                Interval = tonumber((workspace:GetAttribute("PerfDebugInterval"))),
                WorkspaceScanEvery = tonumber((workspace:GetAttribute("PerfDebugWorkspaceScanEvery"))),
                FocusPrefixes = tostring((workspace:GetAttribute("PerfDebugFocusPrefixes")) or ""),
            })
        end)
    end
end

local function storeOrSendSnapshot(a1, a2)
    -- Line: 163
    -- upvalues: RunService (val), writeSnapshot (val), ReplicatedStorage (val)
    local PerfDebugRemote

    if RunService:IsServer() then
        writeSnapshot(a1, a2)
        return
    end

    if not RunService:IsServer() then
        PerfDebugRemote = ReplicatedStorage:FindFirstChild("PerfDebugRemote")
    else
        local PerfDebugRemote_2 = ReplicatedStorage:FindFirstChild("PerfDebugRemote")

        if not PerfDebugRemote_2 then
            PerfDebugRemote_2 = Instance.new("RemoteEvent")
            PerfDebugRemote_2.Name = "PerfDebugRemote"
            PerfDebugRemote_2.Parent = ReplicatedStorage
        end

        PerfDebugRemote = PerfDebugRemote_2
    end

    if PerfDebugRemote then
        pcall(function() -- Line: 171; upvalues: PerfDebugRemote (val), a2 (val)
            PerfDebugRemote:FireServer(a2)
        end)
    end
end

local function connectServerRemote()
    -- Line: 177
    -- upvalues: RunService (val), u17 (ref), ReplicatedStorage (val), u27 (ref), writeSnapshot (val)
    if RunService:IsServer() and not u17 then
        local PerfDebugRemote_2
        u17 = true

        if not RunService:IsServer() then
            ReplicatedStorage:FindFirstChild("PerfDebugSnapshots")
        elseif not ReplicatedStorage:FindFirstChild("PerfDebugSnapshots") then
            local v1 = Instance.new("Folder")
            v1.Name = "PerfDebugSnapshots"
            v1.Parent = ReplicatedStorage
        end

        if not RunService:IsServer() then
            PerfDebugRemote_2 = ReplicatedStorage:FindFirstChild("PerfDebugRemote")
        else
            local PerfDebugRemote = ReplicatedStorage:FindFirstChild("PerfDebugRemote")

            if not PerfDebugRemote then
                PerfDebugRemote = Instance.new("RemoteEvent")
                PerfDebugRemote.Name = "PerfDebugRemote"
                PerfDebugRemote.Parent = ReplicatedStorage
            end

            PerfDebugRemote_2 = PerfDebugRemote
        end

        PerfDebugRemote_2.OnServerEvent:Connect(function(a1, a2)
            -- Line: 184
            -- upvalues: RunService (upval), u27 (upval), writeSnapshot (upval)
            if RunService:IsStudio() and type(a2) == "table" and a2.Type == "PerfDebugConfig" then
                workspace:SetAttribute("PerfDebugEnabled", a2.Enabled == true)

                if tonumber(a2.Interval) then
                    workspace:SetAttribute("PerfDebugInterval", (math.max(0.5, (tonumber(a2.Interval)))))
                end

                if tonumber(a2.WorkspaceScanEvery) then
                    workspace:SetAttribute("PerfDebugWorkspaceScanEvery", (math.max(0, (math.floor((tonumber(a2.WorkspaceScanEvery)))))))
                end

                if type(a2.FocusPrefixes) == "string" then
                    workspace:SetAttribute("PerfDebugFocusPrefixes", a2.FocusPrefixes)
                end

                return
            end

            if u27 and type(a2) == "string" then
                writeSnapshot("Client_" .. a1.UserId, a2)
            end
        end)
    end
end

function u10.Inc(a1, a2) -- Line: 206; upvalues: u27 (ref), u11 (val)
    if u27 and type(a1) == "string" then
        u11[a1] = (u11[a1] or 0) + (a2 or 1)
    end
end

function u10.Sample(a1, a2) -- Line: 213; upvalues: u27 (ref), u13 (val)
    if u27 and type(a1) == "string" then
        u13[a1] = a2
    end
end

function u10.Time(a1, a2) -- Line: 220; upvalues: u27 (ref), u12 (val)
    if u27 and type(a1) == "string" and type(a2) == "number" then
        local v1 = math.max(0, (os.clock()) - a2)
        local v2 = u12[a1]

        if not v2 then
            u12[a1] = {Count = 0, Total = 0, Max = 0}
        end

        v2.Count = v2.Count + 1
        v2.Total = v2.Total + v1
        v2.Max = math.max(v2.Max, v1)
    end
end

local function sortedKeys(a1) -- Line: 235
    local v1 = {}

    for k in pairs(a1) do
        table.insert(v1, k)
    end

    table.sort(v1)

    return v1
end

local function resetFrameProbe() -- Line: 244; upvalues: u20 (val)
    u20.Count = 0
    u20.TotalMs = 0
    u20.LastMs = 0
    u20.WorstMs = 0
    u20.Hitches33 = 0
    u20.Hitches50 = 0
    u20.Hitches100 = 0
end

local function publishFrameProbe() -- Line: 254; upvalues: u20 (val), u13 (val), u11 (val)
    if u20.Count <= 0 then
        return
    end

    u13["Frame.LastMs"] = string.format("%.2f", u20.LastMs)
    u13["Frame.AvgMs"] = string.format("%.2f", u20.TotalMs / u20.Count)
    u13["Frame.WorstMs"] = string.format("%.2f", u20.WorstMs)
    u13["Frame.Count"] = u20.Count
    u11["Frame.Hitches33ms"] = (u11["Frame.Hitches33ms"] or 0) + u20.Hitches33
    u11["Frame.Hitches50ms"] = (u11["Frame.Hitches50ms"] or 0) + u20.Hitches50
    u11["Frame.Hitches100ms"] = (u11["Frame.Hitches100ms"] or 0) + u20.Hitches100
end

local function startFrameProbe() -- Line: 267; upvalues: u18 (ref), RunService (val), u20 (val)
    if u18 then
        return
    end

    u18 = RunService.Heartbeat:Connect(function(a1) -- Line: 271; upvalues: u20 (upval)
        local v1 = math.max(0, ((tonumber(a1)) or 0) * 1000)
        local v2 = u20
        v2.Count = v2.Count + 1
        v2 = u20
        v2.TotalMs = v2.TotalMs + v1
        u20.LastMs = v1
        u20.WorstMs = math.max(u20.WorstMs, v1)

        if v1 >= 33 then
            v2 = u20
            v2.Hitches33 = v2.Hitches33 + 1
        end

        if v1 >= 50 then
            v2 = u20
            v2.Hitches50 = v2.Hitches50 + 1
        end

        if v1 >= 100 then
            v2 = u20
            v2.Hitches100 = v2.Hitches100 + 1
        end
    end)
end

local function stopFrameProbe() -- Line: 289; upvalues: u18 (ref), u20 (val)
    if u18 then
        u18:Disconnect()

        u18 = nil
    end

    u20.Count = 0
    u20.TotalMs = 0
    u20.LastMs = 0
    u20.WorstMs = 0
    u20.Hitches33 = 0
    u20.Hitches50 = 0
    u20.Hitches100 = 0
end

function u10.Flush(a1)
    -- Line: 297
    -- upvalues: u27 (ref), u16 (ref), u35 (ref), publishFrameProbe (val), sortedKeys (val), u11 (val)
    -- upvalues: shouldIncludeKey (val), u12 (val), u13 (val), RunService (val), storeOrSendSnapshot (val), u20 (val)
    local Count, format, format_2, format_3, v1, v2, v3, v4, v5

    if not u27 then
        return
    end

    local v6 = os.clock()

    if not a1 then
        v3 = v6 - u16

        if v3 < (if not u35 then 5 else if not (u35 > 0) then 5 else u35) then
            return
        end
    end

    u16 = v6
    publishFrameProbe()

    v6 = {}

    for i, v in ipairs((sortedKeys(u11))) do
        if shouldIncludeKey(v) then
            v1 = tostring(u11[v])
            table.insert(v6, v .. "=" .. v1)
        end
    end

    for i2, i3 in ipairs((sortedKeys(u12))) do
        if shouldIncludeKey(i3) then
            v4 = u12[i3]
            v5 = 0 < v4.Count and v4.Total / v4.Count or 0
            format = string.format
            Count = v4.Count

            table.insert(v6, (format("%s.count=%d", i3, Count)))

            format_2 = string.format
            v2 = v5 * 1000

            table.insert(v6, (format_2("%s.avgMs=%.3f", i3, v2)))

            format_3 = string.format
            v2 = v4.Max * 1000

            table.insert(v6, (format_3("%s.maxMs=%.3f", i3, v2)))
        end
    end

    for i4, j in ipairs((sortedKeys(u13))) do
        if shouldIncludeKey(j) then
            v1 = tostring(u13[j])
            table.insert(v6, j .. "=" .. v1)
        end
    end

    if #v6 > 0 then
        local v7 = "[PerfDebug:"
            .. (if not RunService:IsServer() then "Client" else "Server")
                .. "] " .. table.concat(v6, " | ")
        print(v7)
        storeOrSendSnapshot(v3, v7)
    end

    table.clear(u11)
    table.clear(u12)
    table.clear(u13)

    u20.Count = 0
    u20.TotalMs = 0
    u20.LastMs = 0
    u20.WorstMs = 0
    u20.Hitches33 = 0
    u20.Hitches50 = 0
    u20.Hitches100 = 0
end

function startFlushLoop() -- Line: 344; upvalues: u19 (ref), u14 (ref), u27 (ref), u10 (val), startFlushLoop (val)
    if u19 then
        return
    end

    u19 = true
    task.spawn(function()
        -- Line: 349
        -- upvalues: u14 (upval), u27 (upval), u10 (upval), u19 (upval), startFlushLoop (upval)
        while u14 do
            if not u27 then
                break
            end

            task.wait(0.5)

            if not u14 or not u27 then
                break
            end

            u10.Flush(false)
        end

        u19 = false

        if u14 and u27 then
            startFlushLoop()
        end
    end)
end

function u45()
    -- Line: 364
    -- upvalues: u14 (ref), u27 (ref), u18 (ref), RunService (val), u20 (val), u19 (ref), u10 (val)
    -- upvalues: startFlushLoop (val), u11 (val), u12 (val), u13 (val)
    if not u14 then
        return
    end

    if u27 then
        if not u18 then
            u18 = RunService.Heartbeat:Connect(function(a1) -- Line: 271; upvalues: u20 (upval)
                local v1 = math.max(0, ((tonumber(a1)) or 0) * 1000)
                local v2 = u20
                v2.Count = v2.Count + 1
                v2 = u20
                v2.TotalMs = v2.TotalMs + v1
                u20.LastMs = v1
                u20.WorstMs = math.max(u20.WorstMs, v1)

                if v1 >= 33 then
                    v2 = u20
                    v2.Hitches33 = v2.Hitches33 + 1
                end

                if v1 >= 50 then
                    v2 = u20
                    v2.Hitches50 = v2.Hitches50 + 1
                end

                if v1 >= 100 then
                    v2 = u20
                    v2.Hitches100 = v2.Hitches100 + 1
                end
            end)
        end

        if u19 then
            return
        end

        u19 = true
        task.spawn(function()
            -- Line: 349
            -- upvalues: u14 (upval), u27 (upval), u10 (upval), u19 (upval), startFlushLoop (upval)
            while u14 do
                if not u27 then
                    break
                end

                task.wait(0.5)

                if not u14 or not u27 then
                    break
                end

                u10.Flush(false)
            end

            u19 = false

            if u14 and u27 then
                startFlushLoop()
            end
        end)

        return
    end

    if u18 then
        u18:Disconnect()

        u18 = nil
    end

    u20.Count = 0
    u20.TotalMs = 0
    u20.LastMs = 0
    u20.WorstMs = 0
    u20.Hitches33 = 0
    u20.Hitches50 = 0
    u20.Hitches100 = 0

    table.clear(u11)
    table.clear(u12)
    table.clear(u13)
end

function u10.StartLoop() -- Line: 379; upvalues: u14 (ref), connectServerRemote (val), u44 (ref), u45 (ref)
    if u14 then
        return
    end

    u14 = true
    connectServerRemote()

    if u44 then
        task.defer(u44)
    end

    u45()
end

return u10