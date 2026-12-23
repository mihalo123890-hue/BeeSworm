--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Progression.Quests
-- Decompile time: 5.99 ms

local v1, v2
local EconomyNumber = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Utils")):WaitForChild("Utils").EconomyNumber)
local RepeatQuests = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("RepeatQuests"))

require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("StatReqs"))

local TaskTypes = script:WaitForChild("TaskTypes")
local v3 = {"Description", "GetStat"}
local u224 = {}
local u228 = {}

for i, v in ipairs(TaskTypes:GetChildren()) do
    v1 = require(v)
    v1.Name = v.Name

    for k, i2 in pairs(v3) do
        if not v1[i2] then
            error("Task definition \"" .. v.Name .. " does not have " .. i2)
        end
    end

    u224[v.Name] = v1
end

function u228.GetTaskTypes(a1) -- Line: 18; upvalues: u224 (val)
    return u224
end

local u104 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("StatReqs"))

u104.GetTypes()

local u107 = {}
local u108 = {}
local u109 = {
    Requirements = {},
    Description = "",
    Repeatable = false,
    Tasks = {},
    Rewards = {},
}

local function removeObtainToGiveTasks(a1) -- Line: 34
    if type(a1) == "table" and type(a1.Tasks) == "table" then
        local v1
        local v2 = a1

        for i = #a1.Tasks, 1, -1 do
            v1 = v2.Tasks[i]

            if type(v1) == "table" and v1.Type == "Obtain To Give" then
                table.remove(v2.Tasks, i)
            end
        end
    end
end

local Quests = script:WaitForChild("Quests")

local function taskTypes2(a1)
    -- Line: 48
    -- upvalues: removeObtainToGiveTasks (val), u107 (val), u109 (val), u108 (val), u224 (val)
    removeObtainToGiveTasks(a1)

    if not a1.Name or not a1.Rewards or not a1.Tasks then
        error("invalid quest")
    end

    if u107[a1.Name] then
        error("there is already a quest named " .. a1.Name)
        return
    end

    for k, v in pairs(u109) do
        if not a1[k] then
            a1[k] = v
        end
    end

    a1.ID = #u108 + 1
    table.insert(u108, a1)

    u107[a1.Name] = a1

    if type(a1.Tasks) ~= "function" then
        local Amount, v1, v2, v3

        for i, i2 in ipairs(a1.Tasks) do
            local u61 = u224[i2.Type]

            if u61 == nil then
                error("No task definition with name " .. i2.Type)
            end

            v2, v3 = u61.Validate(i2)

            if not v2 then
                error(v3)
            end

            Amount = i2.Amount and type(i2.Amount) ~= "number"
                or i2.Pack and i2.Pack.Type and type(i2.Pack.Type) ~= "string"

            if Amount then
                v1 = nil
            elseif type((u61.Description(i2))) == "function" then
                Amount = true
            end

            if not Amount then
                if v1 == "function" then
                    warn("error task", i2)
                    error("the prefetched desc is a function")
                end

                i2.Description = v1
            else
                function i2.Description(a1) -- Line: 99; upvalues: u61 (val), i2 (val)
                    return u61.Description(i2, a1)
                end
            end

            if u61.ProgressDescription then
                i2.ProgressDescription = u61.ProgressDescription
            end
        end
    end

    if type(a1.Rewards) == "table" then
        for i3, j in ipairs(a1.Rewards) do
            if j.Category == "Honey" then
                j.Alert = true
                j.Logged = true
            end
        end
    end
end

for i3, j in ipairs(Quests:GetChildren()) do
    v2 = require(j)
    v2.Name = j.Name

    taskTypes2(v2)
end

for i4, k2 in ipairs((RepeatQuests.GetQuests())) do
    taskTypes2(k2)
end

function u228.Create(a1, a2) -- Line: 135; upvalues: taskTypes2 (val)
    taskTypes2(a2)
end

function u228.GetAllQuests(a1) -- Line: 139; upvalues: u108 (val)
    return u108
end

function u228.Get(a1, a2) -- Line: 143; upvalues: u107 (val)
    return u107[a2]
end

function u228.GetByID(a1, a2) -- Line: 147; upvalues: u108 (val)
    return u108[a2]
end

function u228.NameToID(a1, a2) -- Line: 151; upvalues: u107 (val)
    local v1 = u107[a2]

    if v1 == nil then
        return nil
    end

    return v1.ID
end

function u228.IDToName(a1, a2) -- Line: 160; upvalues: u108 (val)
    local v1 = u108[a2]

    if v1 == nil then
        return nil
    end

    return v1.Name
end

function u228.ResolveTasks(a1, a2) -- Line: 169
    local Tasks = a1.Tasks

    if type(Tasks) == "function" then
        Tasks = Tasks(a2)
    end

    return Tasks
end

function u228.FlaggedComplete(a1, a2, a3) -- Line: 176; upvalues: u228 (val)
    if a3 and a3.Quests and type(a3.Quests.Completed) == "table" then
        if u228:Get(a2) == nil then
            return false
        end

        for i, v in ipairs(a3.Quests.Completed) do
            if v == a2 then
                return true
            end
        end

        return false
    end

    return false
end

function u228.GetActiveData(a1, a2, a3) -- Line: 191; upvalues: u228 (val)
    if a3 and a3.Quests and type(a3.Quests.Active) == "table" then
        if u228:Get(a2) == nil then
            return nil
        end

        for i, v in ipairs(a3.Quests.Active) do
            if v.Name == a2 then
                return v
            end
        end

        return nil
    end

    return nil
end

function u228.ActivatedQuests(a1, a2, a3) -- Line: 207; upvalues: u228 (val)
    return u228:FlaggedComplete(a2, a3) or u228:GetActiveData(a2, a3) ~= nil
end

function u228.GetActiveRepeatable(a1, a2, a3) -- Line: 211; upvalues: u228 (val)
    if a3 and a3.Quests and type(a3.Quests.Active) == "table" then
        local v1

        for i, v in ipairs(a3.Quests.Active) do
            v1 = u228:Get(v.Name)

            if v1 and v1.Pool == a2 then
                return v
            end
        end

        return nil
    end

    return nil
end

function u228.GetProgression(a1, a2, a3, a4, a5) -- Line: 224; upvalues: u224 (val), EconomyNumber (val)
    local Amount, StartValue, v1, v2, v3, v4, v5, v6, v7, v8, v9
    local v10 = {}

    if type(a2) == "function" then
        a2 = a2(a3)
    end

    local v11 = a4

    for i, v in ipairs(a2) do
        StartValue = if not v11 then v.StartValue else v11[i]

        if not StartValue then
            if v.Type ~= "Catch Falling Beesmas Lights" then
                StartValue = u224[v.Type].GetStat(v, v8, true)
            else
                v11[i] = 0
                StartValue = 0
            end
        end

        if v.Type == "Get Score" then
            if v11 then
                v11[i] = 0
            end

            StartValue = 0
        end

        v2 = u224[v.Type]

        if not v2 then
            warn("No quest task type of name " .. tostring(v.Type))
        end

        v3 = v2.GetStat(v, v8) or 0
        v2 = EconomyNumber.Subtract(v3, StartValue)

        if (EconomyNumber.Compare(v2, 0)) < 0 then
            if v11 then
                v11[i] = v3
            end

            v2 = "0"

            if game:GetService("RunService"):IsClient() and v9 then
                require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events")).ClientCall("CompleteQuest", v9)
            end
        end

        Amount = v.Amount

        if not Amount then
            v1 = u224[v.Type]
            Amount = if v1.GetGoal then v1.GetGoal(v, v8) else 1
        elseif type(Amount) ~= "number" then
            Amount = Amount(v8)
        end

        v4 = EconomyNumber.Normalize(Amount or 1)

        if (EconomyNumber.Compare(v4, 1)) < 0 then
            v4 = "1"
        end

        v5 = 0 <= (EconomyNumber.Compare(v2, v4))
        v6 = EconomyNumber.ToNumber(v2)
        v7 = math.max(1, (EconomyNumber.ToNumber(v4)))
        v4 = if not v5 then math.clamp(v6 / v7, 0, 0.999999) else 1
        v7 = EconomyNumber.IsExactSafeNumber(v2) and v6 or v2
        v10[i] = {v4, v7, Amount}
    end

    return v10
end

function u228.Progress(a1, a2, a3) -- Line: 292; upvalues: u228 (val)
    local ActiveData = u228:GetActiveData(a2, a3)

    if ActiveData == nil then
        return nil
    end

    local v1 = u228:Get(a2)

    if not v1 then
        return nil
    end

    local Progression = u228:GetProgression(v1.Tasks, a3, ActiveData.StartValues, a2)

    if ActiveData.FreeStuffPromptCompleteV2 == true then
        for i, v in ipairs(Progression) do
            v[1] = 1
            v[2] = v[3]
        end
    end

    return Progression
end

function u228.CanComplete(a1, a2, a3) -- Line: 313; upvalues: u228 (val)
    local v1 = u228:Get(a2)

    if not v1 or v1.Hidden then
        return false
    end

    if not v1.Repeatable and u228:FlaggedComplete(v1.Name, a3) then
        return false
    end

    local ActiveData = u228:GetActiveData(v1.Name, a3)

    if ActiveData and ActiveData.FreeStuffPromptCompleteV2 == true then
        return true
    end

    local v2 = u228:Progress(v1.Name, a3)

    if v2 == nil then
        return false
    end

    for i, v in ipairs(v2) do
        if v[1] < 1 then
            return false
        end
    end

    return true
end

function u228.CheckRequirements(a1, a2, a3) -- Line: 340; upvalues: u228 (val), u104 (val)
    local v1 = u228:Get(a2)

    if v1 ~= nil then
        return u104.Check(a3, v1.Requirements)
    end

    warn("there is no quest ", a2, debug.traceback())

    return false
end

function u228.Activate(a1, a2, a3, a4) -- Line: 349; upvalues: u228 (val), u224 (val)
    local v1 = u228:Get(a2)

    if not v1 then
        return false
    end

    if not v1.Repeatable and u228:FlaggedComplete(a2, a3) then
        return false
    end

    if u228:GetActiveData(a2, a3) then
        return false
    end

    if not a4 and not u228:CheckRequirements(a2, a3) then
        return false
    end

    local v2 = {Name = a2, StartValues = {}}

    for i, v in ipairs((u228.ResolveTasks(v1, a3))) do
        v2.StartValues[i] = (u224[v.Type].GetStat(v, a3, true))
    end

    table.insert(a3.Quests.Active, v2)

    if v1.Pool then
        if not a3.Quests.PoolTimers then
            a3.Quests.PoolTimers = {}
        end

        a3.Quests.PoolTimers[v1.Pool] = (require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("OsTime"))())
    end

    return true
end

function u228.GetStartStatForTask(a1, a2) -- Line: 382; upvalues: u224 (val)
    return u224[a2.Type].GetStat(a2, a1, true)
end

function u228.GetTaskDescription(a1, a2) -- Line: 386; upvalues: u224 (val)
    return u224[a2.Type].Description(a2, a1)
end

function u228.GetPoolTimer(a1, a2, a3) -- Line: 390
    if not a3.Quests.PoolTimers then
        a3.Quests.PoolTimers = {}
    end

    return a3.Quests.PoolTimers[a2] or 0
end

function u228.GetPoolState(a1, a2, a3) -- Line: 396; upvalues: RepeatQuests (val), u228 (val)
    if not RepeatQuests.GetPool(a2) then
        print("no such pool: ", a2)
        return nil, "Unqualified"
    end

    local ActiveRepeatable = u228:GetActiveRepeatable(a2, a3)

    if ActiveRepeatable then
        return ActiveRepeatable.Name, "Ongoing"
    end

    local v1 = RepeatQuests.GetPoolCooldown(a2)

    if v1 > 0.01 then
        local PoolTimer = u228:GetPoolTimer(a2, a3)
        local v2 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("OsTime"))()
            - PoolTimer

        if v2 < v1 then
            return nil, "Cooldown", v1 - v2
        end
    end

    for i, v in ipairs((RepeatQuests.GetPool(a2))) do
        if u228:CheckRequirements(v, a3) then
            return nil, "New"
        end
    end

    return nil, "Unqualified"
end

function u228.GiveQuestFromPool(a1, a2, a3) -- Line: 422; upvalues: u228 (val), RepeatQuests (val)
    local PoolState_2, v1
    _, PoolState_2 = u228:GetPoolState(a2, a3)

    if PoolState_2 ~= "New" then
        return false
    end

    local v2 = {}

    for i, v in ipairs((RepeatQuests.GetPool(a2))) do
        if u228:CheckRequirements(v, a3) then
            table.insert(v2, v)
        end
    end

    local v3 = #v2

    if v3 ~= 1 then
        if not a3.Quests.PoolLastQuests then
            a3.Quests.PoolLastQuests = {}
        end

        local v4 = a3.Quests.PoolLastQuests[a2] or "none"

        repeat
            v1 = v2[math.random(v3)]
        until v1 ~= v4
    else
        v1 = v2[1]
    end

    return (u228:Activate(v1, a3, true)), (u228:NameToID(v1)), v1
end

function u228.FulfillTasks(a1, a2, a3) -- Line: 453; upvalues: u228 (val), u224 (val)
    local v1
    local v2 = nil

    if type(a2) == "string" then
        v2 = u228:Get(a2)
    elseif type(a2) == "number" then
        v2 = u228:GetByID(a2)
    end

    if not v2 then
        return
    end

    local v3 = require(game.ServerStorage.PlayerDataManager).GetStats(a3)

    if not v3 then
        return
    end

    for i, v in ipairs((u228.ResolveTasks(v2, v3))) do
        v1 = u224[v.Type]

        if v1.Fulfill then
            v1.Fulfill(v, a3)
        end
    end
end

function u228.FulfillQuests(a1, a2) -- Line: 476; upvalues: u228 (val)
    print("fulfill quests for player " .. questParamRef1.Name)

    local v1 = require(game.ServerStorage.PlayerDataManager).GetStats(a2)

    for i, v in ipairs(v1.Quests.Active) do
        u228:FulfillTasks(v.Name, a2)
    end

    require(game.ServerStorage.PlayerDataManager).SaveStats(a2, v1)
end

function u228.ConvertFileIDsToNames(a1, a2) -- Line: 486; upvalues: u228 (val)
    local Quests = a2.Quests

    for i, v in ipairs(Quests.Active) do
        v.Name = u228:IDToName(v.ID)
        v.ID = nil
    end

    local v1 = {}

    for i2, i3 in ipairs(Quests.Completed) do
        table.insert(v1, (u228:IDToName(i3)))
    end

    Quests.Completed = v1
end

function u228.CleanStats(a1, a2) -- Line: 500
end

return u228