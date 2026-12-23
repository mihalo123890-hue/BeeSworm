--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Shared.Network.ReplicaClient
-- Decompile time: 8.82 ms

local CreationScan, DestroyReplica, Parent, ReplicaFromBindBuffer, ReplicaToBindBuffer, Value, v1
local ReplicaShared = game.ReplicatedStorage.ReplicaShared
local Remote = require(ReplicaShared.Remote)
local Signal = require(ReplicaShared.Signal)
local Maid = require(ReplicaShared.Maid)
local u12 = {}
local CollectionService = game:GetService("CollectionService")

game:GetService("ReplicatedStorage")
game:GetService("Players")

local u28 = false
local u29 = {}
local u30 = {}
local u31 = {}
local u32 = {}
local u33 = {}
local ReplicaRequestData = Remote.New("ReplicaRequestData")
local ReplicaSet = Remote.New("ReplicaSet")
local ReplicaSetValues = Remote.New("ReplicaSetValues")
local ReplicaTableInsert = Remote.New("ReplicaTableInsert")
local ReplicaTableRemove = Remote.New("ReplicaTableRemove")
local ReplicaWrite = Remote.New("ReplicaWrite")
local ReplicaSignal = Remote.New("ReplicaSignal")
local ReplicaParent = Remote.New("ReplicaParent")
local ReplicaCreate = Remote.New("ReplicaCreate")
local ReplicaBind = Remote.New("ReplicaBind")
local ReplicaDestroy = Remote.New("ReplicaDestroy")
local u70 = Remote.New("ReplicaSignalUnreliable", true)
local u71 = {}
local u72 = false

local function LoadWriteLib(a1) -- Line: 112; upvalues: u71 (val); types: a1: userdata
    local v1
    local v2 = u71[a1]

    if v2 ~= nil then
        return v2
    end

    local v3 = {}

    for k, v in pairs((require(a1))) do
        table.insert(
            v3,
            {k, v}
        )
    end

    table.sort(
        v3,
        function(a1, a2) -- Line: 128
            return a1[1] < a2[1]
        end
    )

    v2 = {}

    for i, i2 in ipairs(v3) do
        v1 = {Name = i2[1], Id = i, fn = i2[2]}
        v2[i2[1]] = v1
        v2[i] = v1
    end

    u71[a1] = v2

    return v2
end

local u74 = nil

local function AcquireRunnerThreadAndCallEventHandler(a1, ...) -- Line: 178; upvalues: u74 (ref)
    local v1 = u74
    u74 = nil

    a1(...)

    u74 = v1
end

local function RunEventHandlerInFreeThread(...) -- Line: 186; upvalues: AcquireRunnerThreadAndCallEventHandler (val)
    AcquireRunnerThreadAndCallEventHandler(...)

    while true do
        AcquireRunnerThreadAndCallEventHandler(coroutine.yield())
    end
end

local u77 = {IsReady = false}
u77.OnLocalReady = Signal.New()
u77.__index = u77

local function ReplicaNew(a1, a2)
    -- Line: 199
    -- upvalues: LoadWriteLib (val), u31 (val), u30 (val), Signal (val), Maid (val), u12 (val), u77 (val)
    -- types: a1: number, a2: table
    local v1 = nil

    if a2[5] ~= nil then
        v1 = LoadWriteLib(a2[5])
    end

    local v2 = a2[1]
    local v3 = u31[a2[4]] or u30[a2[4]]
    local v4 = {
        Tags = a2[2],
        Data = a2[3],
        Id = a1,
        Token = v2,
        Parent = v3,
        Children = {},
        OnClientEvent = Signal.New(),
        Maid = Maid.New(u12),
        self_creation = a2,
        write_lib = v1,
        set_listeners = {},
        write_listeners = {},
        changed_listeners = Signal.New(),
    }
    local v5 = setmetatable(v4, u77)

    if v3 ~= nil then
        v3.Children[v5] = true
    end

    return v5
end

function u77.RequestData() -- Line: 238; upvalues: u28 (ref), ReplicaRequestData (val), u77 (val)
    if u28 == true then
        return
    end

    u28 = true
    task.spawn(function() -- Line: 246; upvalues: ReplicaRequestData (upval), u77 (upval)
        ReplicaRequestData:FireServer()

        while task.wait(2) do
            if u77.IsReady == true then
                break
            end

            ReplicaRequestData:FireServer()
        end
    end)
end

function u77.OnNew(a1, a2)
    -- Line: 261
    -- upvalues: u33 (val), Signal (val), u29 (val), u74 (ref), RunEventHandlerInFreeThread (val)
    -- types: a1: string, a2: function
    if type(a1) ~= "string" then
        error((("[%*]: \"token\" must be a string"):format(script.Name)))
    end

    local v1 = u33[a1]

    if v1 == nil then
        u33[a1] = (Signal.New())
    end

    local v2 = u29[a1]
    local u30 = v1:Connect(a2)

    if v2 ~= nil then
        local u31 = {}

        for k in pairs(v2) do
            u31[k] = true
        end

        task.defer(function()
            -- Line: 285
            -- upvalues: u31 (val), u30 (val), u74 (upval), RunEventHandlerInFreeThread (upval), a2 (val)
            for k in pairs(u31) do
                if u30.IsConnected ~= true then
                    break
                end

                if not u74 then
                    u74 = coroutine.create(RunEventHandlerInFreeThread)
                end

                task.spawn(u74, a2, k)
            end
        end)
    end

    return u30
end

function u77.FromId(a1) -- Line: 303; upvalues: u30 (val); types: a1: number
    return u30[a1]
end

function u77.Test() -- Line: 307; upvalues: u29 (val), u30 (val), u31 (val), u32 (val)
    return {TokenReplicas = u29, Replicas = u30, BindReplicas = u31, BindInstances = u32}
end

function u77.OnSet(a1, a2, a3) -- Line: 316; upvalues: Signal (val); types: a1: table, a2: table, a3: function
    local v1 = table.concat(a2, ".")
    local v2 = a1.set_listeners[v1]

    if v2 == nil then
        v2 = Signal.New()
        a1.set_listeners[v1] = v2
    end

    return v2:Connect(a3)
end

function u77.OnWrite(a1, a2, a3) -- Line: 327; upvalues: Signal (val); types: a1: table, a2: string, a3: function
    local v1 = a1.write_listeners[a2]

    if v1 == nil then
        v1 = Signal.New()
        a1.write_listeners[a2] = v1
    end

    return v1:Connect(a3)
end

function u77.OnChange(a1, a2) -- Line: 337; types: a1: table, a2: function
    return a1.changed_listeners:Connect(a2)
end

function u77.GetChild(a1, a2) -- Line: 341; types: a1: table, a2: string
    if type(a2) ~= "string" then
        error((("[%*]: \"token\" must be a string"):format(script.Name)))
    end

    for k in pairs(a1.Children) do
        if k.Token == a2 then
            return k
        end
    end

    return nil
end

function u77:FireServer(...) -- Line: 353; upvalues: ReplicaSignal (val)
    ReplicaSignal:FireServer(self.Id, ...)
end

function u77.UFireServer(a1, ...) -- Line: 357; upvalues: u70 (val)
    u70:FireServer(a1.Id, ...)
end

function u77:Identify() -- Line: 361
    local v1 = ""
    local v2 = true
    local v3 = self

    for k, v in pairs(self.Tags) do
        v1 = v1 .. ("%*%*=%*"):format(if not v2 then ";" else "", tostring(k), (tostring(v)))
        v2 = false
    end

    return (("[Id:%*;Token:%*;Tags:[%*]]"):format(v3.Id, v3.Token, v1))
end

function u77:IsActive() -- Line: 371
    return self.Maid:IsActive()
end

function u77.Set(a1, a2, a3) -- Line: 375; upvalues: u72 (ref); types: a1: table, a2: table
    if u72 ~= true then
        error((("[%*]: \"Set()\" can't be called outside of WriteLibs client-side"):format(script.Name)))
    end

    local Data = a1.Data
    local v1 = #a2 - 1

    for i = 1, v1 do
        Data = Data[a2[i]]
    end

    v1 = a2[#a2]
    local v2 = Data[v1]
    Data[v1] = a3

    if next(a1.set_listeners) ~= nil then
        v1 = a1.set_listeners[table.concat(a2, ".")]

        if v1 ~= nil then
            v1:Fire(a3, v2)
        end
    end

    a1.changed_listeners:Fire("Set", a2, a3, v2)
end

function u77.SetValues(a1, a2, a3) -- Line: 403; upvalues: u72 (ref); types: a1: table, a2: table, a3: table
    if u72 ~= true then
        error((("[%*]: \"SetValues()\" can't be called outside of WriteLibs client-side"):format(script.Name)))
    end

    local Data = a1.Data

    for i, v in ipairs(a2) do
        Data = Data[v]
    end

    for k, i2 in pairs(a3) do
        Data[k] = i2
    end

    a1.changed_listeners:Fire("SetValues", a2, a3)
end

function u77.TableInsert(a1, a2, a3, a4) -- Line: 425; upvalues: u72 (ref); types: a1: table, a2: table, a4: number?
    local v1

    if u72 ~= true then
        error((("[%*]: \"TableInsert()\" can't be called outside of WriteLibs client-side"):format(script.Name)))
    end

    local Data = a1.Data

    for i, v in ipairs(a2) do
        Data = Data[v]
    end

    if a4 == nil then
        table.insert(Data, a3)

        v1 = #Data
    else
        table.insert(Data, a4, a3)

        v1 = a4
    end

    a1.changed_listeners:Fire("TableInsert", a2, a3, v1)

    return v1
end

function u77.TableRemove(a1, a2, a3) -- Line: 452; upvalues: u72 (ref); types: a1: table, a2: table, a3: number
    if u72 ~= true then
        error((("[%*]: \"TableRemove()\" can't be called outside of WriteLibs client-side"):format(script.Name)))
    end

    local Data = a1.Data

    for i, v in ipairs(a2) do
        Data = Data[v]
    end

    local v1 = table.remove(Data, a3)
    a1.changed_listeners:Fire("TableRemove", a2, v1, a3)

    return v1
end

function u77.Write(a1, a2, ...) -- Line: 474; upvalues: u72 (ref); types: a1: table, a2: string
    if u72 ~= true then
        error((("[%*]: \"Write()\" can't be called outside of WriteLibs client-side"):format(script.Name)))
    end

    local v1 = table.pack(a1.write_lib[a2].fn(a1, ...))
    local v2 = a1.write_listeners[a2]

    if v2 ~= nil then
        v2:Fire(...)
    end

    return table.unpack(v1)
end

function DestroyReplica(a1, a2)
    -- Line: 496
    -- upvalues: DestroyReplica (val), u29 (val), u30 (val), u31 (val), u12 (val)
    for k in pairs(a1.Children) do
        DestroyReplica(k, true)
    end

    if a2 ~= true and a1.Parent ~= nil then
        a1.Parent.Children[a1] = nil
    end

    local Id = a1.Id
    local v1 = u29[a1.Token]

    if v1 ~= nil then
        v1[a1] = nil
    end

    if u30[Id] == a1 then
        u30[Id] = nil
    end

    if u31[Id] == a1 then
        u31[Id] = nil
    end

    a1.Maid:Unlock(u12)
    a1.Maid:Cleanup()

    a1.BoundInstance = nil
end

function ReplicaToBindBuffer(a1, a2)
    -- Line: 528
    -- upvalues: ReplicaNew (val), u31 (val), ReplicaToBindBuffer (val), DestroyReplica (val)
    local v1 = ReplicaNew(a1.Id, a1.self_creation)
    u31[a1.Id] = v1

    for k in pairs(a1.Children) do
        ReplicaToBindBuffer(k, true)
    end

    if a2 ~= true then
        DestroyReplica(a1)
    end

    return v1
end

function ReplicaFromBindBuffer(a1, a2)
    -- Line: 549
    -- upvalues: u31 (val), u29 (val), u30 (val), ReplicaFromBindBuffer (val), u33 (val)
    local v1 = false

    if a2 == nil then
        v1 = true
        a2 = {}
    end

    u31[a1.Id] = nil
    local Token = a1.Token
    local v2 = u29[Token]

    if v2 == nil then
        u29[Token] = {}
    end

    v2[a1] = true
    u30[a1.Id] = a1

    table.insert(a2, a1)

    for k in pairs(a1.Children) do
        ReplicaFromBindBuffer(k, a2)
    end

    if v1 then
        for i, v in ipairs(a2) do
            v2 = u33[v.Token]

            if v2 ~= nil then
                v2:Fire(v)
            end
        end
    end
end

function CreationScan(a1, a2, a3) -- Line: 588; upvalues: CreationScan (val)
    local v1 = a1[a3]

    if v1 ~= nil then
        table.sort(
            v1,
            function(a1, a2) -- Line: 592
                return a1.Id < a2.Id
            end
        )

        for i, v in ipairs(v1) do
            a2(v.Id, v.SelfCreation)
            CreationScan(a1, a2, v.Id)
        end
    end
end

local function BreadthCreationSort(a1, a2, a3)
    -- Line: 604
    -- upvalues: CreationScan (val)
    -- types: a1: table, a2: number?, a3: function
    local v1, v2, v3, v4
    local v5 = {}
    local v6 = {}
    local v7 = {}

    if type(a1[1]) ~= "table" then
        local v8, v9
        v4, v1, v8 = a3, a2, a1

        for k, v in pairs(a1) do
            v2 = {Id = tonumber(k), SelfCreation = v}
            v3 = v[4]

            if v3 == 0 or v2.Id == v1 then
                table.insert(v5, v2)
            elseif v8[tostring(v3)] == nil then
                table.insert(v7, v2)
            else
                v9 = v6[v3]

                if v9 == nil then
                    v6[v3] = {}
                end

                table.insert(v9, v2)
            end
        end
    else
        local v10, v11, v12
        v1, v4 = a2, a3

        for i, i2 in ipairs(a1) do
            for k2, j in pairs(i2) do
                v10 = {Id = tonumber(k2), SelfCreation = j}
                v11 = j[4]

                if v11 == 0 or v10.Id == v1 then
                    table.insert(v5, v10)
                elseif i2[tostring(v11)] == nil then
                    table.insert(v7, v10)
                else
                    v12 = v6[v11]

                    if v12 == nil then
                        v6[v11] = {}
                    end

                    table.insert(v12, v10)
                end
            end
        end
    end

    table.sort(
        v5,
        function(a1, a2) -- Line: 655
            return a1.Id < a2.Id
        end
    )

    local v13 = {}

    for i3, k3 in ipairs(v5) do
        v4(k3.Id, k3.SelfCreation)
        CreationScan(v6, v4, k3.Id)
    end

    if #v7 ~= 0 then
        local SelfCreation
        v6 = ("[%*]: GROUP REPLICATION ERROR - Missing parents for:\n"):format(script.Name)

        for n = 1, (math.min(#v7, 50)) do
            v5 = v7[n]
            SelfCreation = v5.SelfCreation
            v2 = ""
            v3 = true

            for k4, m in pairs(SelfCreation[2]) do
                v2 = v2
                    .. ("%*%*=%*"):format(if not v3 then ";" else "", tostring(k4), (tostring(m)))
                v3 = false
            end

            v6 = v6
                .. ("[Id:%*;ParentId:%*;Token:%*;Tags:[%*]]\n"):format(v5.Id, SelfCreation[4], SelfCreation[1], v2)
        end

        if #v7 > 50 then
            v6 = v6 .. ("(hiding %* more)\n"):format(50 - #v7)
        end

        v6 = v6 .. "Traceback:\n" .. debug.traceback()
        warn(v6)
    end

    return v13
end

local function GetInternalReplica(a1) -- Line: 696; upvalues: u30 (val), u31 (val)
    local v1 = u30[a1] or u31[a1]

    if v1 == nil then
        error((("[%*]: Received update for missing replica [Id:%*]"):format(script.Name, a1)))
    end

    return v1
end

ReplicaRequestData.OnClientEvent:Connect(function() -- Line: 706; upvalues: u77 (val)
    if u77.IsReady == true then
        return
    end

    u77.IsReady = true
    print((("[%*]: Initial data received"):format(script.Name)))
    u77.OnLocalReady:Fire()
end)

ReplicaSet.OnClientEvent:Connect(function(a1, a2, a3)
    -- Line: 718
    -- upvalues: u30 (val), u31 (val), u72 (ref)
    -- types: a1: number, a2: table
    local v1 = u30[a1] or u31[a1]

    if v1 == nil then
        error((("[%*]: Received update for missing replica [Id:%*]"):format(script.Name, a1)))
    end

    u72 = true
    local success, err = pcall(v1.Set, v1, a2, a3)
    u72 = false

    if success ~= true then
        error((("[%*]: Error while updating replica:\n%*\n"):format(script.Name, (v1:Identify()))) .. err)
    end
end)

ReplicaSetValues.OnClientEvent:Connect(function(a1, a2, a3)
    -- Line: 728
    -- upvalues: u30 (val), u31 (val), u72 (ref)
    -- types: a1: number, a2: table, a3: table
    local v1 = u30[a1] or u31[a1]

    if v1 == nil then
        error((("[%*]: Received update for missing replica [Id:%*]"):format(script.Name, a1)))
    end

    u72 = true
    local success, err = pcall(v1.SetValues, v1, a2, a3)
    u72 = false

    if success ~= true then
        error((("[%*]: Error while updating replica:\n%*\n"):format(script.Name, (v1:Identify()))) .. err)
    end
end)

ReplicaTableInsert.OnClientEvent:Connect(function(a1, a2, a3, a4)
    -- Line: 738
    -- upvalues: u30 (val), u31 (val), u72 (ref)
    -- types: a1: number, a2: table, a4: number?
    local v1 = u30[a1] or u31[a1]

    if v1 == nil then
        error((("[%*]: Received update for missing replica [Id:%*]"):format(script.Name, a1)))
    end

    u72 = true
    local success, err = pcall(v1.TableInsert, v1, a2, a3, a4)
    u72 = false

    if success ~= true then
        error((("[%*]: Error while updating replica:\n%*\n"):format(script.Name, (v1:Identify()))) .. err)
    end
end)

ReplicaTableRemove.OnClientEvent:Connect(function(a1, a2, a3)
    -- Line: 748
    -- upvalues: u30 (val), u31 (val), u72 (ref)
    -- types: a1: number, a2: table, a3: number
    local v1 = u30[a1] or u31[a1]

    if v1 == nil then
        error((("[%*]: Received update for missing replica [Id:%*]"):format(script.Name, a1)))
    end

    u72 = true
    local success, err = pcall(v1.TableRemove, v1, a2, a3)
    u72 = false

    if success ~= true then
        error((("[%*]: Error while updating replica:\n%*\n"):format(script.Name, (v1:Identify()))) .. err)
    end
end)

ReplicaWrite.OnClientEvent:Connect(function(a1, a2, ...)
    -- Line: 758
    -- upvalues: u30 (val), u31 (val), u72 (ref)
    -- types: a1: number, a2: number
    local v1 = u30[a1] or u31[a1]

    if v1 == nil then
        error((("[%*]: Received update for missing replica [Id:%*]"):format(script.Name, a1)))
    end

    local Name_2 = v1.write_lib[a2].Name
    u72 = true
    local success, err = pcall(v1.Write, v1, Name_2, ...)
    u72 = false

    if success ~= true then
        error((("[%*]: Error while updating replica:\n%*\n"):format(script.Name, (v1:Identify()))) .. err)
    end
end)

local function RemoteSignalHandle(a1, ...) -- Line: 769; upvalues: u30 (val), u31 (val); types: a1: number
    local v1 = u30[a1] or u31[a1]

    if v1 == nil then
        error((("[%*]: Received update for missing replica [Id:%*]"):format(script.Name, a1)))
    end

    v1.OnClientEvent:Fire(...)
end

ReplicaSignal.OnClientEvent:Connect(RemoteSignalHandle)
u70.OnClientEvent:Connect(RemoteSignalHandle)

ReplicaParent.OnClientEvent:Connect(function(a1, a2)
    -- Line: 777
    -- upvalues: u30 (val), u31 (val), ReplicaFromBindBuffer (val), ReplicaToBindBuffer (val)
    -- types: a1: number, a2: number
    local v1 = u30[a1] or u31[a1]

    if v1 == nil then
        error((("[%*]: Received update for missing replica [Id:%*]"):format(script.Name, a1)))
    end

    local Parent = v1.Parent
    local v2 = u30[a2] or u31[a2]

    if v2 == nil then
        error((("[%*]: Received update for missing replica [Id:%*]"):format(script.Name, a2)))
    end

    Parent.Children[v1] = nil
    v2.Children[v1] = true
    v1.Parent = v2
    v1.self_creation[4] = a2

    if u31[Parent.Id] ~= nil and u30[a2] ~= nil then
        ReplicaFromBindBuffer(v1)
        return
    end

    if u30[Parent.Id] ~= nil and u31[a2] ~= nil then
        ReplicaToBindBuffer(v1)
    end
end)

ReplicaCreate.OnClientEvent:Connect(function(a1, a2)
    -- Line: 798
    -- upvalues: BreadthCreationSort (val), ReplicaNew (val), u32 (val), u31 (val), u29 (val), u30 (val), u33 (val)
    -- types: a1: table, a2: number?
    local v1
    local u2 = {}

    BreadthCreationSort(
        a1,
        a2,
        function(a1, a2)
            -- Line: 802
            -- upvalues: ReplicaNew (upval), u32 (upval), u31 (upval), u29 (upval), u30 (upval), u2 (val)
            -- types: a1: number, a2: table
            local v1
            local v2 = a2[4]
            local v3 = ReplicaNew(a1, a2)
            local v4 = false

            if v2 ~= 0 then
                if u31[v2] ~= nil then
                    v4 = true
                end
            elseif v3.Tags.Bind == true then
                v1 = u32[a1]
                v3.BoundInstance = v1

                if v1 == nil then
                    v4 = true
                end
            end

            if v4 then
                u31[a1] = v3
                return
            end

            local Token = v3.Token
            v1 = u29[Token]

            if v1 == nil then
                u29[Token] = {}
            end

            v1[v3] = true
            u30[a1] = v3

            table.insert(u2, v3)
        end
    )

    for i, v in ipairs(u2) do
        v1 = u33[v.Token]

        if v1 ~= nil then
            v1:Fire(v)
        end
    end
end)

ReplicaBind.OnClientEvent:Connect(function(a1)
    -- Line: 857
    -- upvalues: u30 (val), u31 (val), u32 (val), ReplicaToBindBuffer (val)
    -- types: a1: number
    local v1 = u30[a1] or u31[a1]

    if v1 == nil then
        error((("[%*]: Received update for missing replica [Id:%*]"):format(script.Name, a1)))
    end

    v1.Tags.Bind = true
    local v2 = u32[a1]
    v1.BoundInstance = v2

    if v2 == nil then
        ReplicaToBindBuffer(v1)
    end
end)

ReplicaDestroy.OnClientEvent:Connect(function(a1)
    -- Line: 871
    -- upvalues: u30 (val), u31 (val), DestroyReplica (val)
    -- types: a1: number
    local v1 = u30[a1] or u31[a1]

    if v1 == nil then
        error((("[%*]: Received update for missing replica [Id:%*]"):format(script.Name, a1)))
    end

    DestroyReplica(v1)
end)

local function OnBindInstanceAdded(a1)
    -- Line: 878
    -- upvalues: u32 (val), u31 (val), ReplicaFromBindBuffer (val)
    -- types: a1: userdata
    local Value = a1.Value
    local Parent = a1.Parent
    u32[Value] = Parent
    local v1 = u31[Value]

    if v1 ~= nil then
        v1.BoundInstance = Parent
        ReplicaFromBindBuffer(v1)
    end
end

local function OnBindInstanceRemoved(a1)
    -- Line: 893
    -- upvalues: u32 (val), u30 (val), ReplicaToBindBuffer (val)
    -- types: a1: userdata
    local Value = a1.Value
    u32[Value] = nil
    local v1 = u30[Value]

    if v1 ~= nil then
        ReplicaToBindBuffer(v1)
    end
end

;(CollectionService:GetInstanceAddedSignal("REPLICA")):Connect(function(a1)
    -- Line: 906
    -- upvalues: u32 (val), u31 (val), ReplicaFromBindBuffer (val)
    -- types: a1: userdata
    if a1:IsA("NumberValue") == true then
        local Value = a1.Value
        local Parent = a1.Parent
        u32[Value] = Parent
        local v1 = u31[Value]

        if v1 ~= nil then
            v1.BoundInstance = Parent
            ReplicaFromBindBuffer(v1)
        end
    end
end)

;(CollectionService:GetInstanceRemovedSignal("REPLICA")):Connect(function(a1)
    -- Line: 912
    -- upvalues: u32 (val), u30 (val), ReplicaToBindBuffer (val)
    -- types: a1: userdata
    if a1:IsA("NumberValue") == true then
        local Value = a1.Value
        u32[Value] = nil
        local v1 = u30[Value]

        if v1 ~= nil then
            ReplicaToBindBuffer(v1)
        end
    end
end)

for k, v in pairs(CollectionService:GetTagged("REPLICA")) do
    if v:IsA("NumberValue") == true then
        Value = v.Value
        Parent = v.Parent
        u32[Value] = Parent
        v1 = u31[Value]

        if v1 ~= nil then
            v1.BoundInstance = Parent
            ReplicaFromBindBuffer(v1)
        end
    end
end

return u77