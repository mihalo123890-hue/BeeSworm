--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Shared.Core.ProfileStore
-- Decompile time: 23.64 ms

local DeepCopyTable, ReconcileTable, SaveProfileAsync
local u0 = 300
local u1 = 10
local u2 = 5
local u3 = 40
local u4 = 630
local u5 = 120
local u6 = 5
local u7 = 120
local u8 = 120
local u9 = 1000
local u11 = nil

local function AcquireRunnerThreadAndCallEventHandler(a1, ...) -- Line: 199; upvalues: u11 (ref)
    local v1 = u11
    u11 = nil

    a1(...)

    u11 = v1
end

local function RunEventHandlerInFreeThread(...) -- Line: 207; upvalues: AcquireRunnerThreadAndCallEventHandler (val)
    AcquireRunnerThreadAndCallEventHandler(...)

    while true do
        AcquireRunnerThreadAndCallEventHandler(coroutine.yield())
    end
end

local u14 = {}
u14.__index = u14
local u15 = {}
u15.__index = u15

function u14:Disconnect() -- Line: 220
    if self.is_connected == false then
        return
    end

    local signal = self.signal
    self.is_connected = false
    signal.listener_count = signal.listener_count - 1

    if signal.head == self then
        signal.head = self.next
        return
    end

    local head = signal.head

    while head ~= nil do
        if head.next == self then
            break
        end

        head = head.next
    end

    if head ~= nil then
        head.next = self.next
    end
end

function u15.New() -- Line: 244; upvalues: u15 (val)
    local v1 = {listener_count = 0}
    setmetatable(v1, u15)

    return v1
end

function u15:Connect(a2) -- Line: 256; upvalues: u14 (val); types: self: table, a2: function
    if type(a2) ~= "function" then
        error((("[%*]: \"listener\" must be a function; Received %*"):format(script.Name, (typeof(a2)))))
    end

    local v1 = {is_connected = true, listener = a2, signal = self, next = self.head}
    setmetatable(v1, u14)

    self.head = v1
    self.listener_count = self.listener_count + 1

    return v1
end

function u15.GetListenerCount(a1) -- Line: 277
    return a1.listener_count
end

function u15:Fire(...) -- Line: 281; upvalues: u11 (ref), RunEventHandlerInFreeThread (val)
    local head = self.head

    while head ~= nil do
        if head.is_connected == true then
            if not u11 then
                u11 = coroutine.create(RunEventHandlerInFreeThread)
            end

            task.spawn(u11, head.listener, ...)
        end

        head = head.next
    end
end

function u15.Wait(a1) -- Line: 294
    local u2 = coroutine.running()
    local u3 = nil
    u3 = (a1:Connect(function(...) -- Line: 297; upvalues: u3 (ref), u2 (val)
        u3:Disconnect()
        task.spawn(u2, ...)
    end))

    return (coroutine.yield())
end

local u26 = table.freeze({New = u15.New})
local u27 = {}
local u28 = {}
local u29 = {}
local DataStoreService = game:GetService("DataStoreService")
local MessagingService = game:GetService("MessagingService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local PlaceId = game.PlaceId
local JobId = game.JobId
local u54 = 1
local u56 = os.clock()
local u57 = 0
local u58 = 0
local u59 = 0
local u60 = 0
local u63 = RunService:IsStudio()
local u119 = "NotReady"
local u65 = {}
local u66 = {}
local u67 = false
local u69 = u26.New()
local u71 = u26.New()
local u72 = {}

local function WaitInUpdateQueue(a1) -- Line: 353; upvalues: u72 (val)
    local v1 = false

    if u72[a1] == nil then
        v1 = true
        u72[a1] = {}
    end

    local u9 = u72[a1]

    if not v1 then
        table.insert(u9, (coroutine.running()))
        coroutine.yield()
    end

    return function() -- Line: 369; upvalues: u9 (val), u72 (upval), a1 (val)
        local v1 = table.remove(u9, 1)

        if v1 ~= nil then
            coroutine.resume(v1)
            return
        end

        u72[a1] = nil
    end
end

local function SessionToken(a1, a2, a3) -- Line: 380; upvalues: u119 (ref)
    local v1 = "L_"

    if a3 == true then
        v1 = "U_"
    elseif u119 ~= "Access" then
        v1 = "M_"
    end

    return v1 .. a1 .. "\000" .. a2
end

function DeepCopyTable(a1) -- Line: 396; upvalues: DeepCopyTable (val)
    local v1 = {}

    for k, v in pairs(a1) do
        if type(v) ~= "table" then
            v1[k] = v
        else
            v1[k] = (DeepCopyTable(v))
        end
    end

    return v1
end

function ReconcileTable(a1, a2) -- Line: 408; upvalues: DeepCopyTable (val), ReconcileTable (val)
    for k, v in pairs(a2) do
        if type(k) == "string" then
            if a1[k] ~= nil then
                if type(a1[k]) == "table" and type(v) == "table" then
                    ReconcileTable(a1[k], v)
                end
            elseif type(v) ~= "table" then
                a1[k] = v
            else
                a1[k] = (DeepCopyTable(v))
            end
        end
    end
end

local function RegisterError(a1, a2, a3) -- Line: 424; upvalues: u29 (val), u69 (val)
    warn((("[%*]: DataStore API error (STORE:%*; KEY:%*) - %*"):format(script.Name, a2, a3, (tostring(a1)))))
    table.insert(u29, (os.clock()))
    u69:Fire(tostring(a1), a2, a3)
end

local function RegisterOverwrite(a1, a2) -- Line: 430; upvalues: u71 (val)
    warn((("[%*]: Invalid profile was overwritten (STORE:%*; KEY:%*)"):format(script.Name, a1, a2)))
    u71:Fire(a1, a2)
end

local function NewMockDataStoreKeyInfo(a1) -- Line: 435; upvalues: DeepCopyTable (val)
    local v1 = tostring(a1.VersionId or 0)
    local MetaData = a1.MetaData

    if not MetaData then
        MetaData = {}
    end

    local UserIds = a1.UserIds

    if not UserIds then
        UserIds = {}
    end

    return {
        CreatedTime = a1.CreatedTime,
        UpdatedTime = a1.UpdatedTime,
        Version = (string.rep("0", 16))
            .. "."
                .. (string.rep("0", 10 - string.len(v1)))
                    .. v1 .. "." .. (string.rep("0", 16)) .. ".01",
        GetMetadata = function() -- Line: 448; upvalues: DeepCopyTable (upval), MetaData (val)
            return (DeepCopyTable(MetaData))
        end,
        GetUserIds = function() -- Line: 452; upvalues: DeepCopyTable (upval), UserIds (val)
            return (DeepCopyTable(UserIds))
        end,
    }
end

local function MockUpdateAsync(a1, a2, a3, a4, a5)
    -- Line: 459
    -- upvalues: NewMockDataStoreKeyInfo (val), DeepCopyTable (val)
    local v1 = a1[a2]

    if v1 == nil then
        a1[a2] = {}
    end

    local v2 = math.floor((os.time()) * 1000)
    local v3 = v1[a3]
    local v4 = false

    if v3 == nil then
        v4 = true

        if a5 ~= true then
            v1[a3] = {
                VersionId = 0,
                CreatedTime = v2,
                UpdatedTime = v2,
                UserIds = {},
                MetaData = {},
            }
        end
    end

    local v5, v6, v7 = a4(v3 and v3.Data, not v4 and NewMockDataStoreKeyInfo(v3) or nil)

    if v5 == nil then
        return nil
    end

    if v3 ~= nil and a5 ~= true then
        v3.Data = DeepCopyTable(v5)
        v3.UserIds = DeepCopyTable(
            v6 or {}
        )
        v3.MetaData = DeepCopyTable(
            v7 or {}
        )
        v3.VersionId = v3.VersionId + 1
        v3.UpdatedTime = v2
    end

    local v8 = DeepCopyTable(v5)

    return v8, not (v3 == nil) and NewMockDataStoreKeyInfo(v3) or nil
end

local function UpdateAsync(a1, a2, a3, a4, a5, a6)
    -- Line: 507
    -- upvalues: WaitInUpdateQueue (val), u119 (ref), MockUpdateAsync (val), u66 (val), u65 (val), u71 (val), u29 (val)
    -- upvalues: u69 (val)
    local u6 = nil
    local u7 = nil
    local Name = a1.Name
    local v1 = "L_"

    if a4 == true then
        v1 = "U_"
    elseif u119 ~= "Access" then
        v1 = "M_"
    end

    local v2 = WaitInUpdateQueue(v1 .. Name .. "\000" .. a2)
    local success, err = pcall(function()
        -- Line: 520
        -- upvalues: a3 (val), a4 (val), u6 (ref), u7 (ref), MockUpdateAsync (upval), u66 (upval), a1 (val), a2 (val)
        -- upvalues: a5 (val), u119 (upval), u65 (upval), a6 (val)
        local v1, v2, v3

        local function v4(a1) -- Line: 521; upvalues: a3 (upval)
            local v1 = false
            local v2 = false
            local GlobalUpdates_2 = {0, {}}

            if a1 == nil then
                v1 = true
            elseif type(a1) ~= "table" then
                v1 = true
                v2 = true
            elseif type(a1.Data) ~= "table" or type(a1.MetaData) ~= "table" then
                if a1.Data ~= nil
                    or a1.MetaData ~= nil
                    or type(a1.GlobalUpdates) ~= "table" then
                    v1 = true
                    v2 = true
                else
                    a1.WasOverwritten = false
                    GlobalUpdates_2 = a1.GlobalUpdates or GlobalUpdates_2
                    v1 = true
                end
            elseif type(a1.GlobalUpdates) == "table" then
                a1.WasOverwritten = false
                GlobalUpdates_2 = a1.GlobalUpdates

                if a3.ExistingProfileHandle ~= nil then
                    a3.ExistingProfileHandle(a1)
                end
            elseif a1.Data ~= nil or a1.MetaData ~= nil or type(a1.GlobalUpdates) ~= "table" then
                v1 = true
                v2 = true
            else
                a1.WasOverwritten = false
                GlobalUpdates_2 = a1.GlobalUpdates or GlobalUpdates_2
                v1 = true
            end

            if v1 then
                a1 = {GlobalUpdates = GlobalUpdates_2}

                if a3.MissingProfileHandle ~= nil then
                    a3.MissingProfileHandle(a1)
                end
            end

            if a3.EditProfile ~= nil then
                a3.EditProfile(a1)
            end

            if v2 then
                a1.WasOverwritten = true
            end

            return a1, a1.UserIds, a1.RobloxMetaData
        end

        if a4 == true then
            v1, v2 = MockUpdateAsync(u66, a1.Name, a2, v4, a5)
            u6 = v1
            u7 = v2

            task.wait()

            return
        end

        if u119 ~= "Access" then
            v1, v2 = MockUpdateAsync(u65, a1.Name, a2, v4, a5)
            u6 = v1
            u7 = v2

            task.wait()

            return
        end

        if a5 ~= true then
            v3 = a2
            v1, v2 = a1.data_store:UpdateAsync(v3, v4)
            u6 = v1
            u7 = v2

            return
        end

        if a6 == nil then
            v3 = a2
            local Async, Async_2 = a1.data_store:GetAsync(v3)
            u6 = Async
            u7 = Async_2
        else
            local success, err = pcall(function()
                -- Line: 607
                -- upvalues: u6 (upval), u7 (upval), a1 (upval), a2 (upval), a6 (upval)
                local v1 = a6
                local VersionAsync, VersionAsync_2 = a1.data_store:GetVersionAsync(a2, v1)
                u6 = VersionAsync
                u7 = VersionAsync_2
            end)

            if success == false
                and type(err) == "string"
                and string.find(err, "not valid") ~= nil then
                warn((("[%*]: Passed version argument is not valid; Traceback:\n"):format(script.Name)) .. debug.traceback())
            end
        end

        u6 = v4(u6)
    end)

    v2()

    if success == true then
        local v3 = u6

        if type(v3) == "table" then
            if u6.WasOverwritten == true and a5 ~= true then
                local Name_2 = a1.Name
                warn((("[%*]: Invalid profile was overwritten (STORE:%*; KEY:%*)"):format(script.Name, Name_2, a2)))
                u71:Fire(Name_2, a2)
            end

            return u6, u7
        end
    end

    local v4 = err or "Undefined error"
    local Name_4 = a1.Name

    warn((("[%*]: DataStore API error (STORE:%*; KEY:%*) - %*"):format(script.Name, Name_4, a2, (tostring(v4)))))
    table.insert(u29, (os.clock()))
    u69:Fire(tostring(v4), Name_4, a2)

    return nil
end

local function IsThisSession(a1) -- Line: 658; upvalues: PlaceId (val), JobId (val)
    local v1 = false

    if a1[1] == PlaceId then
        v1 = a1[2] == JobId
    end

    return v1
end

local function ReadMockFlag() -- Line: 662; upvalues: u67 (ref)
    local v1 = u67
    u67 = false

    return v1
end

local function WaitForStoreReady(a1) -- Line: 668
    while a1.is_ready == false do
        task.wait()
    end
end

local function AddProfileToAutoSave(a1) -- Line: 674; upvalues: u27 (val), u28 (val), u54 (ref), u56 (ref)
    u27[a1.session_token] = a1
    table.insert(u28, u54, a1)

    if #u28 > 1 then
        u54 = u54 + 1
        return
    end

    if #u28 == 1 then
        u56 = os.clock()
    end
end

local function RemoveProfileFromAutoSave(a1) -- Line: 691; upvalues: u27 (val), u28 (val), u54 (ref)
    u27[a1.session_token] = nil
    local v1 = table.find(u28, a1)

    if v1 ~= nil then
        table.remove(u28, v1)

        if v1 < u54 then
            u54 = u54 - 1
        end

        if u28[u54] == nil then
            u54 = 1
        end
    end
end

function SaveProfileAsync(a1, a2, a3, a4)
    -- Line: 709
    -- upvalues: u27 (val), u28 (val), u54 (ref), u59 (ref), UpdateAsync (val), PlaceId (val), JobId (val)
    -- upvalues: SaveProfileAsync (val), DeepCopyTable (val)
    local ActiveSession, ForceLoadSession, Key_2, ProfileStore, received_global_updates, v1, v2, v3, v4, v5, v6, v7,
        v8, v9, v10, v11, v12, v13

    if type(a1.Data) ~= "table" then
        error((("[%*]: Developer code likely set \"Profile.Data\" to a non-table value! (STORE:%*; KEY:%*)"):format(script.Name, a1.ProfileStore.Name, a1.Key)))
    end

    a1.OnSave:Fire()

    if a2 == true then
        a1.OnLastSave:Fire(a4 or "Manual")
    end

    if a2 == true and a3 ~= true then
        if a1.roblox_message_subscription ~= nil then
            a1.roblox_message_subscription:Disconnect()
        end

        u27[a1.session_token] = nil
        v9 = table.find(u28, a1)

        if v9 ~= nil then
            table.remove(u28, v9)

            if v9 < u54 then
                u54 = u54 - 1
            end

            if u28[u54] == nil then
                u54 = 1
            end
        end

        a1.OnSessionEnd:Fire()
    end

    u59 = u59 + 1
    v9 = true
    local v14 = 1

    while v9 == true do
        if a2 ~= true then
            v9 = false
        end

        ProfileStore = a1.ProfileStore
        Key_2 = a1.Key
        v13 = {
            EditProfile = function(a1_2) -- Line: 747; upvalues: a3 (val), PlaceId (upval), JobId (upval), a1 (val), a2 (val)
                local v1
                local v2 = false

                if a3 == true then
                    v2 = true
                else
                    local ActiveSession = a1_2.MetaData.ActiveSession
                    local SessionLoadCount = a1_2.MetaData.SessionLoadCount

                    if type(ActiveSession) == "table" then
                        v1 = false

                        if ActiveSession[1] == PlaceId then
                            v1 = ActiveSession[2] == JobId
                        end

                        if v1 then
                            v1 = SessionLoadCount == a1.load_index
                        end

                        v2 = v1
                    end
                end

                if v2 == true then
                    local locked_global_updates = a1.locked_global_updates
                    local v3 = a1_2.GlobalUpdates[2]

                    if next(locked_global_updates) ~= nil then
                        v1 = 1

                        while v1 <= #v3 do
                            if locked_global_updates[v3[v1][1]] ~= true then
                                v1 = v1 + 1
                            else
                                table.remove(v3, v1)
                            end
                        end
                    end

                    a1_2.Data = a1.Data
                    a1_2.RobloxMetaData = a1.RobloxMetaData
                    a1_2.UserIds = a1.UserIds

                    if a3 == true then
                        a1_2.MetaData.ActiveSession = nil
                        a1_2.MetaData.ForceLoadSession = nil
                    else
                        a1_2.MetaData.LastUpdate = os.time()

                        if a2 == true then
                            a1_2.MetaData.ActiveSession = nil
                        end
                    end
                end
            end,
        }
        v10, v11 = UpdateAsync(ProfileStore, Key_2, v13, a1.is_mock)

        if v10 ~= nil and v11 ~= nil then
            if a3 == true then
                break
            end

            v9 = false
            ActiveSession = v10.MetaData.ActiveSession
            v1 = false

            if type(ActiveSession) == "table" then
                v2 = false

                if ActiveSession[1] == PlaceId then
                    v2 = ActiveSession[2] == JobId
                end

                if v2 then
                    v2 = v10.MetaData.SessionLoadCount == a1.load_index
                end

                v1 = v2
            end

            ForceLoadSession = v10.MetaData.ForceLoadSession
            v12 = false

            if type(ForceLoadSession) == "table" then
                v2 = false

                if ForceLoadSession[1] == PlaceId then
                    v2 = ForceLoadSession[2] == JobId
                end

                v12 = not v2
            end

            v13 = a1:IsActive()

            if v12 and v1 == true then
                if v13 ~= true then
                    break
                end

                SaveProfileAsync(a1, true, false, "External")
                break
            end

            local locked_global_updates = a1.locked_global_updates
            received_global_updates = a1.received_global_updates
            v4 = {}
            v5 = {}

            for i, v in ipairs(v10.GlobalUpdates[2]) do
                if locked_global_updates[v[1]] == true then
                    v5[v[1]] = true
                elseif received_global_updates[v[1]] ~= true then
                    received_global_updates[v[1]] = true
                    table.insert(v4, v)
                end
            end

            for k in pairs(locked_global_updates) do
                if v5[k] ~= true then
                    locked_global_updates[k] = nil
                end
            end

            a1.KeyInfo = v11
            a1.LastSavedData = v10.Data
            v6 = v10.GlobalUpdates and v10.GlobalUpdates[2] or {}
            a1.global_updates = v6

            if v1 ~= true then
                if a1.roblox_message_subscription ~= nil then
                    a1.roblox_message_subscription:Disconnect()
                end

                if v13 == true then
                    u27[a1.session_token] = nil
                    v6 = table.find(u28, a1)

                    if v6 ~= nil then
                        table.remove(u28, v6)

                        if v6 < u54 then
                            u54 = u54 - 1
                        end

                        if u28[u54] == nil then
                            u54 = 1
                        end
                    end

                    a1.OnSessionEnd:Fire()
                end
            elseif v13 == true and a2 ~= true then
                for i2, i3 in ipairs(v4) do
                    local u213 = i3[1]
                    v3 = i3[#i3]

                    for i4, j in ipairs(a1.message_handlers) do
                        local u229 = false
                        v7 = DeepCopyTable(v3)

                        task.spawn(
                            j,
                            v7,
                            function() -- Line: 893; upvalues: u229 (ref), locked_global_updates (val), u213 (val)
                                u229 = true
                                locked_global_updates[u213] = true
                            end
                        )

                        if u229 then
                            break
                        end
                    end
                end
            end

            a1.OnAfterSave:Fire(a1.LastSavedData)
            continue
        end

        if v9 == true then
            task.wait(v14)

            v1 = v14 * 2
            v14 = math.min(if v8 ~= "Shutdown" then 20 else 8, v1)
        end
    end

    u59 = u59 - 1
end

local u88 = {}
u88.__index = u88

function u88.New(a1, a2, a3, a4, a5, a6) -- Line: 1033; upvalues: DeepCopyTable (val), u26 (ref), u88 (val)
    local Data = a1.Data or {}
    local ActiveSession = a1.MetaData and a1.MetaData.ActiveSession or nil
    local v1 = a1.GlobalUpdates and a1.GlobalUpdates[2] or {}
    local v2 = {}

    for i, v in ipairs(v1) do
        v2[v[1]] = true
    end

    local v3 = {Data = Data, LastSavedData = DeepCopyTable(Data)}
    v3.FirstSessionTime = a1.MetaData and a1.MetaData.ProfileCreateTime or 0
    v3.SessionLoadCount = a1.MetaData and a1.MetaData.SessionLoadCount or 0
    v3.Session = ActiveSession and {PlaceId = ActiveSession[1], JobId = ActiveSession[2]}
    local RobloxMetaData = a1.RobloxMetaData or {}
    v3.RobloxMetaData = RobloxMetaData
    local UserIds = a1.UserIds or {}
    v3.UserIds = UserIds
    v3.KeyInfo = a2
    v3.OnAfterSave = u26.New()
    v3.OnSave = u26.New()
    v3.OnLastSave = u26.New()
    v3.OnSessionEnd = u26.New()
    v3.ProfileStore = a3
    v3.Key = a4
    v3.load_timestamp = os.clock()
    v3.is_mock = a5
    v3.session_token = a6 or ""
    v3.load_index = a1.MetaData and a1.MetaData.SessionLoadCount or 0
    v3.locked_global_updates = {}
    v3.received_global_updates = v2
    v3.message_handlers = {}
    v3.global_updates = v1

    setmetatable(v3, u88)

    return v3
end

function u88:IsActive() -- Line: 1082; upvalues: u27 (val)
    return u27[self.session_token] == self
end

function u88.Reconcile(a1) -- Line: 1086; upvalues: ReconcileTable (val)
    ReconcileTable(a1.Data, a1.ProfileStore.template)
end

function u88.EndSession(a1) -- Line: 1090; upvalues: SaveProfileAsync (val)
    if a1:IsActive() == true then
        task.spawn(SaveProfileAsync, a1, true, nil, "Manual")
    end
end

function u88.AddUserId(a1, a2) -- Line: 1096; upvalues: u119 (ref)
    if type(a2) == "number" and a2 % 1 == 0 then
        if a2 < 0 and a1.is_mock ~= true and u119 == "Access" then
            return
        end

        if table.find(a1.UserIds, a2) == nil then
            table.insert(a1.UserIds, a2)
        end

        return
    end

    warn((("[%*]: Invalid UserId argument for :AddUserId() (%*); Traceback:\n"):format(script.Name, (tostring(a2)))) .. debug.traceback())
end

function u88.RemoveUserId(a1, a2) -- Line: 1113
    if type(a2) == "number" and a2 % 1 == 0 then
        local v1 = table.find(a1.UserIds, a2)

        if v1 ~= nil then
            table.remove(a1.UserIds, v1)
        end

        return
    end

    warn((("[%*]: Invalid UserId argument for :RemoveUserId() (%*); Traceback:\n"):format(script.Name, (tostring(a2)))) .. debug.traceback())
end

function u88:SetAsync() -- Line: 1128; upvalues: SaveProfileAsync (val)
    if self.view_mode ~= true then
        error((("[%*]: :SetAsync() can only be used in view mode"):format(script.Name)))
    end

    SaveProfileAsync(self, nil, true)
end

function u88.MessageHandler(a1, a2) -- Line: 1138; upvalues: DeepCopyTable (val)
    local v1

    if type(a2) ~= "function" then
        error((("[%*]: fn argument is not a function"):format(script.Name)))
    end

    if a1.view_mode ~= true and a1:IsActive() ~= true then
        return
    end

    local locked_global_updates = a1.locked_global_updates
    table.insert(a1.message_handlers, a2)

    for i, v in ipairs(a1.global_updates) do
        local u38 = v[1]
        v1 = v[#v]

        if locked_global_updates[u38] ~= true then
            task.spawn(
                a2,
                DeepCopyTable(v1),
                function() -- Line: 1158; upvalues: locked_global_updates (val), u38 (val)
                    locked_global_updates[u38] = true
                end
            )
        end
    end
end

function u88:Save() -- Line: 1172; upvalues: u27 (val), u28 (val), u54 (ref), u56 (ref), SaveProfileAsync (val)
    if self.view_mode == true then
        error((("[%*]: Can't save profile in view mode; Should you be calling :SetAsync() instead?"):format(script.Name)))
    end

    if self:IsActive() == false then
        warn((("[%*]: Attempted saving an inactive profile (STORE:%*; KEY:%*);"):format(script.Name, self.ProfileStore.Name, self.Key)) .. " Traceback:\n" .. debug.traceback())
        return
    end

    u27[self.session_token] = nil
    local v1 = table.find(u28, self)

    if v1 ~= nil then
        table.remove(u28, v1)

        if v1 < u54 then
            u54 = u54 - 1
        end

        if u28[u54] == nil then
            u54 = 1
        end
    end

    u27[self.session_token] = self
    table.insert(u28, u54, self)

    if #u28 > 1 then
        u54 = u54 + 1
    elseif #u28 == 1 then
        u56 = os.clock()
    end

    task.spawn(SaveProfileAsync, self)
end

local u98 = {
    IsClosing = false,
    IsCriticalState = false,
    DataStoreState = "NotReady",
    OnError = u69,
    OnOverwrite = u71,
}
u98.OnCriticalToggle = u26.New()
u98.__index = u98

function u98.SetConstant(a1, a2)
    -- Line: 1205
    -- upvalues: u0 (ref), u1 (ref), u2 (ref), u3 (ref), u4 (ref), u5 (ref), u6 (ref), u7 (ref), u8 (ref), u9 (ref)
    if type(a2) ~= "number" then
        error((("[%*]: Invalid value type"):format(script.Name)))
    end

    if a1 == "AUTO_SAVE_PERIOD" then
        u0 = a2
        return
    end

    if a1 == "LOAD_REPEAT_PERIOD" then
        u1 = a2
        return
    end

    if a1 == "FIRST_LOAD_REPEAT" then
        u2 = a2
        return
    end

    if a1 == "SESSION_STEAL" then
        u3 = a2
        return
    end

    if a1 == "ASSUME_DEAD" then
        u4 = a2
        return
    end

    if a1 == "START_SESSION_TIMEOUT" then
        u5 = a2
        return
    end

    if a1 == "CRITICAL_STATE_ERROR_COUNT" then
        u6 = a2
        return
    end

    if a1 == "CRITICAL_STATE_ERROR_EXPIRE" then
        u7 = a2
        return
    end

    if a1 == "CRITICAL_STATE_EXPIRE" then
        u8 = a2
        return
    end

    if a1 == "MAX_MESSAGE_QUEUE" then
        u9 = a2
        return
    end

    error((("[%*]: Invalid constant name was provided"):format(script.Name)))
end

function u98.Test()
    -- Line: 1237
    -- upvalues: u27 (val), u28 (val), u58 (ref), u59 (ref), u65 (val), u66 (val), u72 (val)
    return {
        ActiveSessionCheck = u27,
        AutoSaveList = u28,
        ActiveProfileLoadJobs = u58,
        ActiveProfileSaveJobs = u59,
        MockStore = u65,
        UserMockStore = u66,
        UpdateQueue = u72,
    }
end

function u98.New(a1, a2) -- Line: 1249; upvalues: u67 (ref), u98 (val), u119 (ref), DataStoreService (val)
    local v1 = a2 or {}

    if type(a1) ~= "string" then
        error((("[%*]: Invalid or missing \"store_name\""):format(script.Name)))
    elseif string.len(a1) == 0 then
        error((("[%*]: store_name cannot be an empty string"):format(script.Name)))
    elseif 50 < (string.len(a1)) then
        error((("[%*]: store_name is too long"):format(script.Name)))
    end

    if type(v1) ~= "table" then
        error((("[%*]: Invalid template argument"):format(script.Name)))
    end

    local u53 = nil
    u53 = {
        is_ready = true,
        Mock = {
            Name = a1,
            StartSessionAsync = function(a1, a2) -- Line: 1272; upvalues: u67 (upval), u53 (ref)
                u67 = true
                return u53:StartSessionAsync(a2)
            end,
            MessageAsync = function(a1, a2, a3) -- Line: 1276; upvalues: u67 (upval), u53 (ref)
                u67 = true
                return u53:MessageAsync(a2, a3)
            end,
            GetAsync = function(a1, a2, a3) -- Line: 1280; upvalues: u67 (upval), u53 (ref)
                u67 = true
                return u53:GetAsync(a2, a3)
            end,
            VersionQuery = function(a1, a2, a3, a4, a5) -- Line: 1284; upvalues: u67 (upval), u53 (ref)
                u67 = true
                return u53:VersionQuery(a2, a3, a4, a5)
            end,
            RemoveAsync = function(a1, a2) -- Line: 1288; upvalues: u67 (upval), u53 (ref)
                u67 = true
                return u53:RemoveAsync(a2)
            end,
        },
        Name = a1,
        template = v1,
        load_jobs = {},
        mock_load_jobs = {},
    }
    local v2 = u53

    setmetatable(v2, u98)

    local DataStoreOptions = Instance.new("DataStoreOptions")
    DataStoreOptions:SetExperimentalFeatures({v2 = true})

    if u119 == "NotReady" then
        u53.is_ready = false
        task.spawn(function()
            -- Line: 1314
            -- upvalues: u119 (upval), u53 (ref), DataStoreService (upval), a1 (val), DataStoreOptions (val)
            repeat
                task.wait()
            until u119 ~= "NotReady"

            if u119 == "Access" then
                u53.data_store = DataStoreService:GetDataStore(a1, nil, DataStoreOptions)
            end

            u53.is_ready = true
        end)
    elseif u119 == "Access" then
        u53.data_store = DataStoreService:GetDataStore(a1, nil, DataStoreOptions)
    end

    return u53
end

local function RobloxMessageSubscription(a1, a2)
    -- Line: 1336
    -- upvalues: MessagingService (val), SaveProfileAsync (val)
    local u2 = 0
    local v1 = MessagingService:SubscribeAsync(
        "PS_" .. a2,
        function(a1_2) -- Line: 1340; upvalues: a1 (val), u2 (ref), SaveProfileAsync (upval)
            if type(a1_2.Data) == "table"
                and a1_2.Data.LoadCount == a1.SessionLoadCount
                and 6 < os.clock() - u2 then
                u2 = os.clock()

                if a1:IsActive() == true then
                    if a1_2.Data.EndSession == true then
                        SaveProfileAsync(a1, true, false, "External")
                        return
                    end

                    a1:Save()
                end
            end
        end
    )

    if a1:IsActive() ~= true then
        v1:Disconnect()
    else
        a1.roblox_message_subscription = v1
    end
end

function u98:StartSessionAsync(a2, a3)
    -- Line: 1364
    -- upvalues: u67 (ref), u98 (val), u119 (ref), u27 (val), u58 (ref), u57 (ref), HttpService (val), UpdateAsync (val)
    -- upvalues: PlaceId (val), JobId (val), u4 (ref), DeepCopyTable (val), u88 (val), u28 (val), u54 (ref), u56 (ref)
    -- upvalues: RobloxMessageSubscription (val), SaveProfileAsync (val), u3 (ref), u1 (ref), MessagingService (val)
    -- upvalues: u2 (ref), u5 (ref)
    local ActiveSession, ForceLoadSession, mock_load_jobs, v1, v2, v3, v4, v5, v6, v7
    local v8 = u67
    u67 = false

    if type(a2) ~= "string" then
        error((("[%*]: profile_key must be a string"):format(script.Name)))
    elseif string.len(a2) == 0 then
        error((("[%*]: Invalid profile_key"):format(script.Name)))
    elseif 50 < (string.len(a2)) then
        error((("[%*]: profile_key is too long"):format(script.Name)))
    end

    if a3 ~= nil and type(a3) ~= "table" then
        error((("[%*]: Invalid params"):format(script.Name)))
    end

    local u568 = a3 or {}

    if u98.IsClosing == true then
        return nil
    end

    while self.is_ready == false do
        task.wait()
    end

    local Name_5 = self.Name
    local v9 = "L_"

    if v8 == true then
        v9 = "U_"
    elseif u119 ~= "Access" then
        v9 = "M_"
    end

    v9 = v9 .. Name_5 .. "\000" .. a2

    if u27[v9] ~= nil then
        error((("[%*]: Profile (STORE:%*; KEY:%*) is already loaded in this session"):format(script.Name, self.Name, a2)))
    end

    u58 = u58 + 1
    local u606 = false

    local function cancel_condition() -- Line: 1398; upvalues: u606 (ref), u568 (ref)
        if u606 ~= false then
            return true
        end

        if u568.Cancel ~= nil then
            u606 = u568.Cancel() == true
        end

        return u606
    end

    local u628 = u568.Steal == true
    local v10 = 0
    local u644 = true
    local u663 = false
    local v11 = os.clock()
    local v12 = 1
    local v13 = a2

    while u98.IsClosing == false do
        if u606 ~= false then
            v1 = true
        else
            if u568.Cancel ~= nil then
                u606 = u568.Cancel() == true
            end

            v1 = u606
        end

        if v1 ~= false then
            break
        end

        u57 = u57 + 1
        v1 = u57
        mock_load_jobs = not (v8 ~= true) and self.mock_load_jobs or self.load_jobs
        v3 = mock_load_jobs[v13]
        local u525 = HttpService:GenerateGUID(false)

        if v3 ~= nil then
            v3[1] = v1

            while v3[2] == nil do
                task.wait()
            end

            if v3[1] ~= v1 then
                u58 = u58 - 1
                return nil
            end

            v6, v7 = table.unpack(v3[2])
            v4 = v6
            v5 = v7
            mock_load_jobs[v13] = nil

            if v4 ~= nil and v5 ~= nil then
                ActiveSession = v4.MetaData.ActiveSession

                if type(ActiveSession) ~= "table" then
                    u58 = u58 - 1
                    return nil
                end

                v6 = false

                if ActiveSession[1] == PlaceId then
                    v6 = ActiveSession[2] == JobId
                end

                if v6 then
                    v2 = u88.New(v4, v5, self, v13, v8, v9)
                    u27[v2.session_token] = v2

                    table.insert(u28, u54, v2)

                    if #u28 > 1 then
                        u54 = u54 + 1
                    elseif #u28 == 1 then
                        u56 = os.clock()
                    end

                    if v8 ~= true and u119 == "Access" then
                        task.spawn(RobloxMessageSubscription, v2, u525)
                    end

                    if u98.IsClosing == true then
                        SaveProfileAsync(v2, true)

                        v2 = nil
                    else
                        if u606 ~= false then
                            v6 = true
                        else
                            if u568.Cancel ~= nil then
                                u606 = u568.Cancel() == true
                            end

                            v6 = u606
                        end

                        if v6 == true then
                            SaveProfileAsync(v2, true)

                            v2 = nil
                        end
                    end

                    u58 = u58 - 1

                    return v2
                end

                if u98.IsClosing ~= true then
                    if u606 ~= false then
                        v6 = true
                    else
                        if u568.Cancel ~= nil then
                            u606 = u568.Cancel() == true
                        end

                        v6 = u606
                    end

                    if v6 ~= true then
                        ForceLoadSession = v4.MetaData.ForceLoadSession

                        if ForceLoadSession == nil then
                            v6 = true
                        else
                            v7 = false

                            if ForceLoadSession[1] == PlaceId then
                                v7 = ForceLoadSession[2] == JobId
                            end

                            v6 = not v7
                        end

                        if v6 then
                            u58 = u58 - 1
                            return nil
                        end

                        if u644 == false then
                            v10 = v10 + 1

                            if math.ceil(u3 / u1) <= v10 then
                                u663 = true
                            end
                        end

                        if type(ActiveSession[3]) == "string" then
                            v1 = v4.MetaData.SessionLoadCount or 0
                            task.spawn(
                                MessagingService.PublishAsync,
                                MessagingService,
                                "PS_" .. ActiveSession[3],
                                {EndSession = true, LoadCount = v1}
                            )
                        end

                        v7 = (os.clock()) + (if u644 ~= true then u1 else u2)

                        repeat
                            task.wait()
                        until v7 <= os.clock() or u98.IsClosing == true

                        u644 = false
                        continue
                    end
                end

                u58 = u58 - 1

                return nil
            end

            v6 = false

            if u568.Cancel == nil then
                v7 = os.clock() - v11
                v6 = u5 <= v7
            end

            if not v6 and u98.IsClosing ~= true then
                if u606 ~= false then
                    v7 = true
                else
                    if u568.Cancel ~= nil then
                        u606 = u568.Cancel() == true
                    end

                    v7 = u606
                end

                if v7 ~= true then
                    task.wait(v12)

                    v12 = math.min(20, v12 * 2)
                    continue
                end
            end

            u58 = u58 - 1

            return nil
        end

        v3 = {v1, nil}
        mock_load_jobs[v13] = v3
        v3[2] = (table.pack(
            UpdateAsync(
                self,
                v13,
                {
                    ExistingProfileHandle = function(a1)
                        -- Line: 1456
                        -- upvalues: u98 (upval), u606 (ref), u568 (ref), PlaceId (upval), JobId (upval), u525 (val)
                        -- upvalues: u4 (upval), u663 (ref), u628 (val), u644 (ref)
                        if u98.IsClosing ~= true then
                            local v1

                            if u606 ~= false then
                                v1 = true
                            else
                                if u568.Cancel ~= nil then
                                    u606 = u568.Cancel() == true
                                end

                                v1 = u606
                            end

                            if v1 ~= true then
                                local ActiveSession = a1.MetaData.ActiveSession
                                local ForceLoadSession = a1.MetaData.ForceLoadSession

                                if ActiveSession == nil then
                                    a1.MetaData.ActiveSession = {PlaceId, JobId, u525}
                                    a1.MetaData.ForceLoadSession = nil

                                    return
                                end

                                if type(ActiveSession) == "table" then
                                    local v2 = false

                                    if ActiveSession[1] == PlaceId then
                                        v2 = ActiveSession[2] == JobId
                                    end

                                    if not v2 then
                                        local v3
                                        local LastUpdate = a1.MetaData.LastUpdate

                                        if LastUpdate ~= nil then
                                            v3 = os.time() - LastUpdate

                                            if u4 < v3 then
                                                a1.MetaData.ActiveSession = {PlaceId, JobId, u525}
                                                a1.MetaData.ForceLoadSession = nil

                                                return
                                            end
                                        end

                                        if u663 ~= true and u628 ~= true then
                                            if u644 ~= true then
                                                return
                                            end

                                            a1.MetaData.ForceLoadSession = {PlaceId, JobId}

                                            return
                                        end

                                        if ForceLoadSession == nil then
                                            v2 = true
                                        else
                                            v3 = false

                                            if ForceLoadSession[1] == PlaceId then
                                                v3 = ForceLoadSession[2] == JobId
                                            end

                                            v2 = not v3
                                        end

                                        if v2 and u628 ~= true then
                                            return
                                        end

                                        a1.MetaData.ActiveSession = {PlaceId, JobId, u525}
                                        a1.MetaData.ForceLoadSession = nil

                                        return
                                    end

                                    a1.MetaData.ForceLoadSession = nil
                                end
                            end
                        end
                    end,
                    MissingProfileHandle = function(a1)
                        -- Line: 1493
                        -- upvalues: u98 (upval), u606 (ref), u568 (ref), DeepCopyTable (upval), self (val)
                        -- upvalues: PlaceId (upval), JobId (upval), u525 (val)
                        local v1 = true

                        if u98.IsClosing ~= true then
                            local v2

                            if u606 ~= false then
                                v2 = true
                            else
                                if u568.Cancel ~= nil then
                                    u606 = u568.Cancel() == true
                                end

                                v2 = u606
                            end

                            v1 = v2 == true
                        end

                        a1.Data = DeepCopyTable(self.template)
                        a1.MetaData = {
                            SessionLoadCount = 0,
                            ProfileCreateTime = os.time(),
                            ActiveSession = if v1 then nil else {PlaceId, JobId, u525},
                            MetaTags = {},
                        }
                    end,
                    EditProfile = function(a1)
                        -- Line: 1507
                        -- upvalues: u98 (upval), u606 (ref), u568 (ref), PlaceId (upval), JobId (upval)
                        if u98.IsClosing ~= true then
                            local v1

                            if u606 ~= false then
                                v1 = true
                            else
                                if u568.Cancel ~= nil then
                                    u606 = u568.Cancel() == true
                                end

                                v1 = u606
                            end

                            if v1 ~= true then
                                local ActiveSession = a1.MetaData.ActiveSession

                                if ActiveSession ~= nil then
                                    local v2 = false

                                    if ActiveSession[1] == PlaceId then
                                        v2 = ActiveSession[2] == JobId
                                    end

                                    if v2 then
                                        a1.MetaData.SessionLoadCount = a1.MetaData.SessionLoadCount + 1
                                        a1.MetaData.LastUpdate = os.time()
                                    end
                                end
                            end
                        end
                    end,
                },
                v8
            )
        ))

        if v3[1] ~= v1 then
            u58 = u58 - 1
            return nil
        end

        v6, v7 = table.unpack(v3[2])
        v4 = v6
        v5 = v7
        mock_load_jobs[v13] = nil

        if v4 ~= nil and v5 ~= nil then
            ActiveSession = v4.MetaData.ActiveSession

            if type(ActiveSession) ~= "table" then
                u58 = u58 - 1
                return nil
            end

            v6 = false

            if ActiveSession[1] == PlaceId then
                v6 = ActiveSession[2] == JobId
            end

            if v6 then
                v2 = u88.New(v4, v5, self, v13, v8, v9)
                u27[v2.session_token] = v2

                table.insert(u28, u54, v2)

                if #u28 > 1 then
                    u54 = u54 + 1
                elseif #u28 == 1 then
                    u56 = os.clock()
                end

                if v8 ~= true and u119 == "Access" then
                    task.spawn(RobloxMessageSubscription, v2, u525)
                end

                if u98.IsClosing == true then
                    SaveProfileAsync(v2, true)

                    v2 = nil
                else
                    if u606 ~= false then
                        v6 = true
                    else
                        if u568.Cancel ~= nil then
                            u606 = u568.Cancel() == true
                        end

                        v6 = u606
                    end

                    if v6 == true then
                        SaveProfileAsync(v2, true)

                        v2 = nil
                    end
                end

                u58 = u58 - 1

                return v2
            end

            if u98.IsClosing ~= true then
                if u606 ~= false then
                    v6 = true
                else
                    if u568.Cancel ~= nil then
                        u606 = u568.Cancel() == true
                    end

                    v6 = u606
                end

                if v6 ~= true then
                    ForceLoadSession = v4.MetaData.ForceLoadSession

                    if ForceLoadSession == nil then
                        v6 = true
                    else
                        v7 = false

                        if ForceLoadSession[1] == PlaceId then
                            v7 = ForceLoadSession[2] == JobId
                        end

                        v6 = not v7
                    end

                    if v6 then
                        u58 = u58 - 1
                        return nil
                    end

                    if u644 == false then
                        v10 = v10 + 1

                        if math.ceil(u3 / u1) <= v10 then
                            u663 = true
                        end
                    end

                    if type(ActiveSession[3]) == "string" then
                        v1 = v4.MetaData.SessionLoadCount or 0
                        task.spawn(
                            MessagingService.PublishAsync,
                            MessagingService,
                            "PS_" .. ActiveSession[3],
                            {EndSession = true, LoadCount = v1}
                        )
                    end

                    v7 = (os.clock()) + (if u644 ~= true then u1 else u2)

                    repeat
                        task.wait()
                    until v7 <= os.clock() or u98.IsClosing == true

                    u644 = false
                    continue
                end
            end

            u58 = u58 - 1

            return nil
        end

        v6 = false

        if u568.Cancel == nil then
            v7 = os.clock() - v11
            v6 = u5 <= v7
        end

        if not v6 and u98.IsClosing ~= true then
            if u606 ~= false then
                v7 = true
            else
                if u568.Cancel ~= nil then
                    u606 = u568.Cancel() == true
                end

                v7 = u606
            end

            if v7 ~= true then
                task.wait(v12)

                v12 = math.min(20, v12 * 2)
                continue
            end
        end

        u58 = u58 - 1

        return nil
    end

    u58 = u58 - 1

    return nil
end

function u98:MessageAsync(a2, a3)
    -- Line: 1633
    -- upvalues: u67 (ref), u98 (val), UpdateAsync (val), u9 (ref), u119 (ref), u27 (val), MessagingService (val)
    local ActiveSession, MetaData, Name_5, v1, v2, v3, v4
    local v5 = u67
    u67 = false

    if type(a2) ~= "string" then
        error((("[%*]: profile_key must be a string"):format(script.Name)))
    elseif string.len(a2) == 0 then
        error((("[%*]: Invalid profile_key"):format(script.Name)))
    elseif 50 < (string.len(a2)) then
        error((("[%*]: profile_key is too long"):format(script.Name)))
    end

    if type(a3) ~= "table" then
        error((("[%*]: message must be a table"):format(script.Name)))
    end

    if u98.IsClosing == true then
        return false
    end

    while self.is_ready == false do
        task.wait()
    end

    local v6 = 1

    while u98.IsClosing == false do
        v1 = UpdateAsync(
            self,
            a2,
            {
                EditProfile = function(a1) -- Line: 1667; upvalues: a3 (val), u9 (upval)
                    local v1
                    local GlobalUpdates = a1.GlobalUpdates
                    local v2 = GlobalUpdates[2]
                    GlobalUpdates[1] = GlobalUpdates[1] + 1

                    table.insert(
                        v2,
                        {GlobalUpdates[1], a3}
                    )

                    while true do
                        v1 = #v2

                        if not (u9 < v1) then
                            break
                        end

                        table.remove(v2, 1)
                    end
                end,
            },
            v5
        )

        if v1 ~= nil then
            Name_5 = self.Name
            v2 = "L_"

            if v5 == true then
                v2 = "U_"
            elseif u119 ~= "Access" then
                v2 = "M_"
            end

            v2 = v2 .. Name_5 .. "\000" .. a2
            v3 = u27[v2]

            if v3 == nil then
                MetaData = v1.MetaData or {}
                ActiveSession = MetaData.ActiveSession
                v4 = MetaData.SessionLoadCount or 0

                if type(ActiveSession) == "table" and type(ActiveSession[3]) == "string" then
                    task.spawn(
                        MessagingService.PublishAsync,
                        MessagingService,
                        "PS_" .. ActiveSession[3],
                        {LoadCount = v4}
                    )
                end
            else
                v3:Save()
            end

            return true
        end

        task.wait(v6)

        v6 = math.min(20, v6 * 2)
    end

    return false
end

function u98:GetAsync(a2, a3)
    -- Line: 1731
    -- upvalues: u67 (ref), u98 (val), u119 (ref), UpdateAsync (val), DeepCopyTable (val), u88 (val)
    local v1, v2, v3, v4
    local v5 = u67
    u67 = false

    if type(a2) ~= "string" then
        error((("[%*]: profile_key must be a string"):format(script.Name)))
    elseif string.len(a2) == 0 then
        error((("[%*]: Invalid profile_key"):format(script.Name)))
    elseif 50 < (string.len(a2)) then
        error((("[%*]: profile_key is too long"):format(script.Name)))
    end

    if u98.IsClosing == true then
        return nil
    end

    while self.is_ready == false do
        task.wait()
    end

    if a3 == nil then
        v1 = 1

        while u98.IsClosing == false do
            v2, v3 = UpdateAsync(
                self,
                a2,
                {
                    MissingProfileHandle = function(a1) -- Line: 1764; upvalues: DeepCopyTable (upval), self (val)
                        a1.Data = DeepCopyTable(self.template)
                        a1.MetaData = {SessionLoadCount = 0, ProfileCreateTime = os.time(), MetaTags = {}}
                    end,
                },
                v5,
                true,
                a3
            )

            if v2 ~= nil then
                if v3 == nil then
                    return nil
                end

                v4 = u88.New(v2, v3, self, a2, v5)
                v4.view_mode = true

                return v4
            end

            task.wait(v1)

            v1 = math.min(20, v1 * 2)
        end

        return nil
    end

    if not v5 and u119 == "Access" then
        v1 = 1

        while u98.IsClosing == false do
            v2, v3 = UpdateAsync(
                self,
                a2,
                {
                    MissingProfileHandle = function(a1) -- Line: 1764; upvalues: DeepCopyTable (upval), self (val)
                        a1.Data = DeepCopyTable(self.template)
                        a1.MetaData = {SessionLoadCount = 0, ProfileCreateTime = os.time(), MetaTags = {}}
                    end,
                },
                v5,
                true,
                a3
            )

            if v2 ~= nil then
                if v3 == nil then
                    return nil
                end

                v4 = u88.New(v2, v3, self, a2, v5)
                v4.view_mode = true

                return v4
            end

            task.wait(v1)

            v1 = math.min(20, v1 * 2)
        end

        return nil
    end

    return nil
end

function u98:RemoveAsync(a2)
    -- Line: 1809
    -- upvalues: u67 (ref), u98 (val), WaitInUpdateQueue (val), u119 (ref), u66 (val), u65 (val)
    local v1
    local v2 = u67
    u67 = false

    if type(a2) ~= "string" or string.len(a2) == 0 then
        error((("[%*]: Invalid profile_key"):format(script.Name)))
    end

    if u98.IsClosing == true then
        return false
    end

    while self.is_ready == false do
        task.wait()
    end

    local Name_2 = self.Name
    local v3 = "L_"

    if v2 == true then
        v3 = "U_"
    elseif u119 ~= "Access" then
        v3 = "M_"
    end

    local v4 = WaitInUpdateQueue(v3 .. Name_2 .. "\000" .. a2)

    if v2 == true then
        v3 = u66[self.Name]

        if v3 ~= nil then
            v3[a2] = nil

            if next(v3) == nil then
                u66[self.Name] = nil
            end
        end

        v1 = true
        task.wait()
    elseif u119 == "Access" then
        v1 = pcall(function() -- Line: 1857; upvalues: self (val), a2 (val)
            self.data_store:RemoveAsync(a2)
        end)
    else
        v3 = u65[self.Name]

        if v3 ~= nil then
            v3[a2] = nil

            if next(v3) == nil then
                u65[self.Name] = nil
            end
        end

        v1 = true
        task.wait()
    end

    v4()

    return v1
end

local u109 = {}
u109.__index = u109

function u109.New(a1, a2, a3, a4, a5, a6) -- Line: 1872; upvalues: u109 (val)
    local v1 = {
        query_index = 0,
        query_failure = false,
        is_query_yielded = false,
        profile_store = a1,
        profile_key = a2,
        sort_direction = a3,
        min_date = a4,
        max_date = a5,
        query_queue = {},
        is_mock = a6,
    }
    setmetatable(v1, u109)

    return v1
end

function MoveVersionQueryQueue(a1) -- Line: 1896
    repeat
        if not (#a1.query_queue > 0) then
            break
        end

        task.spawn((table.remove(a1.query_queue, 1)))
    until a1.is_query_yielded == true
end

local u112 = false
local u113 = false

function u109:NextAsync() -- Line: 1913; upvalues: u112 (ref), u98 (val), u119 (ref), u63 (val), u113 (ref)
    local v1 = u112 == true
    u112 = false
    local profile_store = self.profile_store

    while profile_store.is_ready == false do
        task.wait()
    end

    if u98.IsClosing == true then
        return nil
    end

    if self.is_mock ~= true and u119 == "Access" then
        local u17 = nil
        local u18 = false

        local function query_job() -- Line: 1935; upvalues: self (val), u18 (ref), u112 (upval), u17 (ref)
            if self.query_failure == true then
                u18 = true
                return
            end

            if self.query_pages == nil then
                self.is_query_yielded = true
                task.spawn(function() -- Line: 1948; upvalues: u112 (upval), u17 (upval), self (upval), u18 (upval)
                    u112 = true
                    u17 = self:NextAsync()
                    u18 = true
                end)

                local success, err = pcall(function() -- Line: 1954; upvalues: self (upval)
                    self.query_pages = self.profile_store.data_store:ListVersionsAsync(self.profile_key, self.sort_direction, self.min_date, self.max_date)
                    self.query_index = 0
                end)

                if success == false or self.query_pages == nil then
                    warn((("[%*]: Version query fail - %*"):format(script.Name, (tostring(err)))))

                    self.query_failure = true
                end

                self.is_query_yielded = false
                MoveVersionQueryQueue(self)

                return
            end

            local v1 = self.query_pages:GetCurrentPage()[self.query_index + 1]

            if self.query_pages.IsFinished == true and v1 == nil then
                u18 = true
                return
            end

            if v1 ~= nil then
                local v2 = self
                v2.query_index = v2.query_index + 1
                u17 = self.profile_store:GetAsync(self.profile_key, v1.Version)
                u18 = true

                return
            end

            self.is_query_yielded = true
            task.spawn(function() -- Line: 1992; upvalues: u112 (upval), u17 (upval), self (upval), u18 (upval)
                u112 = true
                u17 = self:NextAsync()
                u18 = true
            end)

            if (pcall(function() -- Line: 1998; upvalues: self (upval)
                    self.query_pages:AdvanceToNextPageAsync()

                    self.query_index = 0
                end))
                    == false
                or #self.query_pages:GetCurrentPage() == 0 then
                self.query_failure = true
            end

            self.is_query_yielded = false
            MoveVersionQueryQueue(self)
        end

        if self.is_query_yielded == false then
            query_job()
        elseif not v1 then
            table.insert(self.query_queue, query_job)
        else
            table.insert(self.query_queue, 1, query_job)
        end

        while not u18 do
            task.wait()
        end

        return u17
    end

    if u63 == true and u113 == false then
        u113 = true
        warn((("[%*]: :VersionQuery() is not supported in mock mode!"):format(script.Name)))
    end

    return nil
end

function u98.VersionQuery(a1, a2, a3, a4, a5) -- Line: 2040; upvalues: u67 (ref), u109 (val)
    local v1 = u67
    u67 = false

    if type(a2) ~= "string" or string.len(a2) == 0 then
        error((("[%*]: Invalid profile_key"):format(script.Name)))
    end

    if a3 ~= nil then
        if typeof(a3) ~= "EnumItem" or a3.EnumType ~= Enum.SortDirection then
            error((("[%*]: Invalid sort_direction (%*)"):format(script.Name, (tostring(a3)))))
        end
    end

    if a4 ~= nil and typeof(a4) ~= "DateTime" and typeof(a4) ~= "number" then
        error((("[%*]: Invalid min_date (%*)"):format(script.Name, (tostring(a4)))))
    end

    if a5 ~= nil and typeof(a5) ~= "DateTime" and typeof(a5) ~= "number" then
        error((("[%*]: Invalid max_date (%*)"):format(script.Name, (tostring(a5)))))
    end

    return u109.New(a1, a2, a3, not (typeof(a4) ~= "DateTime") and a4.UnixTimestampMillis or a4, not (typeof(a5) ~= "DateTime") and a5.UnixTimestampMillis or a5, v1)
end

if u63 ~= true then
    u119 = "Access"
    u98.DataStoreState = "Access"
else
    task.spawn(function() -- Line: 2074; upvalues: DataStoreService (val), u119 (ref), u98 (val)
        local v1
        local success, err = pcall(function() -- Line: 2078; upvalues: DataStoreService (upval)
            (DataStoreService:GetDataStore("____PS")):SetAsync("____PS", (os.time()))
        end)
        local v2 = false

        if success == false then
            v2 = string.find(err, "ConnectFail", 1, true) ~= nil
        end

        if v2 then
            warn((("[%*]: No internet access - check your network connection"):format(script.Name)))
        end

        if success ~= false then
            v1 = "Access"
            print((("[%*]: Roblox API services available - data will be saved"):format(script.Name)))
        elseif string.find(err, "403", 1, true) ~= nil
            or string.find(err, "must publish", 1, true) ~= nil then
            v1 = if not v2 then "NoAccess" else "NoInternet"
            print((("[%*]: Roblox API services unavailable - data will not be saved"):format(script.Name)))
        elseif not v2 then
            v1 = "Access"
            print((("[%*]: Roblox API services available - data will be saved"):format(script.Name)))
        else
            v1 = if not v2 then "NoAccess" else "NoInternet"
            print((("[%*]: Roblox API services unavailable - data will not be saved"):format(script.Name)))
        end

        u119 = v1
        u98.DataStoreState = v1
    end)
end

RunService.Heartbeat:Connect(function()
    -- Line: 2115
    -- upvalues: u28 (val), u0 (ref), u56 (ref), u54 (ref), SaveProfileAsync (val), u98 (val), u29 (val), u6 (ref)
    -- upvalues: u60 (ref), u8 (ref), u7 (ref)
    local v1
    local v2 = #u28

    if v2 > 0 then
        local v3, v4, v5
        v1 = u0 / v2
        local v6 = os.clock()

        while v1 < v6 - u56 do
            u56 = u56 + v1
            v3 = u28[u54]
            v4 = v6 - v3.load_timestamp

            if v4 < u0 / 2 then
                v3 = nil
                v4 = v2 - 1

                for i = 1, v4 do
                    u54 = u54 + 1

                    if v2 < u54 then
                        u54 = 1
                    end

                    v3 = u28[u54]
                    v5 = v6 - v3.load_timestamp

                    if u0 / 2 <= v5 then
                        break
                    end

                    v3 = nil
                end
            end

            u54 = u54 + 1

            if v2 < u54 then
                u54 = 1
            end

            if v3 ~= nil then
                task.spawn(SaveProfileAsync, v3)
            end
        end
    end

    if u98.IsCriticalState ~= false then
        v1 = #u29

        if not (u6 <= v1) then
            v1 = os.clock() - u60

            if u8 < v1 then
                u98.IsCriticalState = false
                u98.OnCriticalToggle:Fire(false)
                warn((("[%*]: Critical state ended"):format(script.Name)))
            end
        else
            u60 = os.clock()
        end
    else
        v1 = #u29

        if u6 <= v1 then
            u98.IsCriticalState = true
            u98.OnCriticalToggle:Fire(true)

            u60 = os.clock()
            warn((("[%*]: Entered critical state"):format(script.Name)))
        end
    end

    while true do
        v2 = u29[1]

        if v2 == nil then
            break
        end

        v1 = os.clock() - v2

        if not (u7 < v1) then
            return
        else
            table.remove(u29, 1)
        end
    end
end)

task.spawn(function()
    -- Line: 2191
    -- upvalues: u119 (ref), u98 (val), u28 (val), SaveProfileAsync (val), u58 (ref), u59 (ref)
    while u119 == "NotReady" do
        task.wait()
    end

    if u119 ~= "Access" then
        game:BindToClose(function() -- Line: 2199; upvalues: u98 (upval)
            u98.IsClosing = true
            task.wait()
        end)
        return
    end

    game:BindToClose(function()
        -- Line: 2208
        -- upvalues: u98 (upval), u28 (upval), SaveProfileAsync (upval), u58 (upval), u59 (upval)
        u98.IsClosing = true
        local u42 = 0
        local v1 = {}

        for i, v in ipairs(u28) do
            v1[i] = v
        end

        for i2, i3 in ipairs(v1) do
            if i3:IsActive() == true then
                u42 = u42 + 1
                task.spawn(function() -- Line: 2225; upvalues: SaveProfileAsync (upval), i3 (val), u42 (ref)
                    SaveProfileAsync(i3, true, nil, "Shutdown")

                    u42 = u42 - 1
                end)
            end
        end

        while true do
            if u42 > 0 or u58 > 0 then
                task.wait()
                continue
            end

            if not (u59 > 0) then
                break
            end

            task.wait()
        end
    end)
end)

return u98