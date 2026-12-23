--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Progression.NPCs
-- Decompile time: 6.46 ms

local u0 = {}
local Quests = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("Quests"))
local ClientStatCache = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache"))

require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))

local u58 = {}
local u59 = {}

local function removeObtainToGiveTasks(a1) -- Line: 8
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

function u0.Make(a1) -- Line: 21; upvalues: u59 (val), Quests (val), removeObtainToGiveTasks (val), u58 (val)
    local u1 = {Name = a1, Model = nil, Alert = nil, Expiration = nil}
    u1.Events = {}
    u1.OverrideEvents = {}
    local u7 = nil

    function u1.AddEvent(a1, a2)
        -- Line: 32
        -- upvalues: u59 (upval), Quests (upval), u1 (val), u7 (ref), removeObtainToGiveTasks (upval)
        if not a2.Type then
            if a2.Quest then
                a2.Type = "Single Quest"
            elseif not a2.QuestPool then
                a2.Type = "Repeat Dialogue"
            else
                a2.Type = "Repeat Quest"
            end
        end

        if a2.Type == "Options" then
            local v1

            for i, v in ipairs(a2.Options) do
                if v.ActionTag then
                    v1 = {Requirements = v.Requirements, Action = v.Action}
                    u59[v.ActionTag] = v1
                end
            end
        else
            local v2

            if a2.Type ~= "Dialogue" then
                if a2.Type == "Repeat Dialogue" and a2.Ongoing and a2.Ongoing.ActionTag then
                    v2 = {
                        Requirements = a2.Ongoing.Requirements,
                        Action = a2.Ongoing.Action,
                    }
                    u59[a2.Ongoing.ActionTag] = v2
                end
            elseif a2.Start and a2.Start.ActionTag then
                v2 = {Requirements = a2.Start.Requirements, Action = a2.Start.Action}
                u59[a2.Start.ActionTag] = v2
            end
        end

        if a2.Quest then
            if type(a2.Quest) ~= "string" then
                local Quest_3 = a2.Quest
                removeObtainToGiveTasks(Quest_3)

                if not Quest_3.Requirements then
                    if not u7 then
                        Quest_3.Requirements = {}
                    else
                        Quest_3.Requirements = {{Type = "Completed Quests", Quests = {u7}}}
                    end
                end

                if a2.StartReqs then
                    for i2, i3 in ipairs(a2.StartReqs) do
                        table.insert(Quest_3.Requirements, i3)
                    end
                end

                Quest_3.NPC = u1.Name
                Quests:Create(Quest_3)

                a2.Quest = Quest_3.Name
                u7 = Quest_3.Name
            else
                local v3 = Quests:Get(a2.Quest)

                if not v3 then
                    error("npc " .. questParamRef1 .. " references nil quest " .. questParamRef2.Quest)
                end

                v3.NPC = u1.Name
                u7 = a2.Quest
            end
        end

        table.insert(u1.Events, a2)
    end

    function u1.AddOverrideEvent(a1, a2)
        -- Line: 107
        -- upvalues: u59 (upval), Quests (upval), removeObtainToGiveTasks (upval), u1 (val)
        if not a2.Type then
            if a2.Quest then
                a2.Type = "Single Quest"
            elseif not a2.QuestPool then
                a2.Type = "Repeat Dialogue"
            else
                a2.Type = "Repeat Quest"
            end
        end

        if a2.Type == "Options" then
            local v1

            for i, v in ipairs(a2.Options) do
                if v.ActionTag then
                    v1 = {Requirements = v.Requirements, Action = v.Action}
                    u59[v.ActionTag] = v1
                end
            end
        else
            local v2

            if a2.Type ~= "Dialogue" then
                if a2.Type == "Repeat Dialogue" and a2.Ongoing and a2.Ongoing.ActionTag then
                    v2 = {
                        Requirements = a2.Ongoing.Requirements,
                        Action = a2.Ongoing.Action,
                    }
                    u59[a2.Ongoing.ActionTag] = v2
                end
            elseif a2.Start and a2.Start.ActionTag then
                v2 = {Requirements = a2.Start.Requirements, Action = a2.Start.Action}
                u59[a2.Start.ActionTag] = v2
            end
        end

        if a2.Quest then
            if type(a2.Quest) ~= "string" then
                local Quest = a2.Quest
                removeObtainToGiveTasks(Quest)

                if not Quest.Requirements then
                    Quest.Requirements = {}
                end

                if a2.StartReqs then
                    for i2, i3 in ipairs(a2.StartReqs) do
                        table.insert(Quest.Requirements, i3)
                    end
                end

                Quest.NPC = u1.Name
                local success, err = pcall(function() -- Line: 162; upvalues: Quests (upval), Quest (val)
                    Quests:Create(Quest)
                end)

                if not success then
                    print("[NPC.AddOverrideEvent] FAILED TO CREATE QUEST:", Quest.Name, err)
                end

                a2.Quest = Quest.Name
            elseif not Quests:Get(a2.Quest) then
                error("npc " .. questParamRef1 .. " references nil quest " .. questParamRef3.Quest)
            end
        end

        table.insert(u1.OverrideEvents, a2)
    end

    u58[a1] = u1

    return u1
end

local v1 = u0.Make("Black Bear")

require(script.BlackBearInit)(v1)

v1 = u0.Make("Panda Bear")
require(script.PandaBearInit)(v1)
require(script.BrownBearInit)(u0.Make("Brown Bear"))
require(script.PolarBearInit)(u0.Make("Polar Bear"))

v1 = u0.Make("Science Bear")
require(script.ScienceBearInit)(v1)

v1 = u0.Make("Mother Bear")
require(script.MotherBearInit)(v1)

v1 = u0.Make("Spirit Bear")
require(script.SpiritBearInit)(v1)

local Onett = u0.Make("Onett")
require(script.Onett1Init)(Onett)
require(script.DapperBearInit)(u0.Make("Dapper Bear"))

v1 = u0.Make("Gummy Bear")
require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("Quests").Beesmas2025Quests).InitGummyBear(v1)

v1 = u0.Make("Sun Bear 5")
require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("Quests").Beesmas2025Quests).InitSunBear(v1)
require(script.SunBear_Crimbolt).Init(v1)
require(script.BeeBear2025Init)(u0.Make("Bee Bear 2025"))
require(script.BubbleBeeMan4Init)(u0.Make("Bubble Bee Man 2"))
require(script.RileyBeeInit)(u0.Make("Riley Bee"))
require(script.BuckoBeeInit)(u0.Make("Bucko Bee"))
require(script.HoneyBeeInit)(u0.Make("Honey Bee"))
require(script.StickBugInit)(u0.Make("Stick Bug"))
require(script.RoboBearInit)(u0.Make("Robo Bear"))

v1 = u0.Make("Ant Challenge Info")
require(script.AntChallengeSignInit)(v1)

v1 = u0.Make("Egg Hunt Info")
require(script.EggHuntInfoInit)(v1)
require(script.WindShrineInit)(u0.Make("Wind Shrine"))

local function questState11(a1) -- Line: 212
    local v1 = ((game:GetService("Workspace")):WaitForChild("NPCs")):FindFirstChild(a1.Name)

    if not v1 then
        a1.Model = nil
        a1.Alert = nil

        return
    end

    a1.Model = v1

    if v1:FindFirstChild("Platform") then
        a1.Alert = v1.Platform.AlertPos.AlertGui.ImageLabel
        return
    end

    a1.Alert = nil
end

function u0.Get(a1) -- Line: 227; upvalues: u58 (val)
    return u58[a1]
end

function u0.GetEventPhase(a1, a2) -- Line: 231; upvalues: u0 (val), Quests (val)
    if a2 == nil then
        return nil, nil
    end

    local v1 = u0.Get(a1)

    if v1 and type(a2.Quests) == "table" then
        local ActiveRepeatable, v2

        for i, v in ipairs(v1.Events) do
            if v.Type == "Repeat Quest" and type(v.QuestPool) == "string" then
                ActiveRepeatable = Quests:GetActiveRepeatable(v.QuestPool, a2)

                if ActiveRepeatable then
                    v2 = if not Quests:CanComplete(ActiveRepeatable.Name, a2) then
                        "Ongoing"
                    else
                        "Finish"
                    return i, v2
                end
            end
        end
    end

    v1 = not (type(a2.NPCs) ~= "table") and a2.NPCs[a1] or nil

    if type(v1) == "table"
        and type(v1.Event) == "number"
        and type(v1.Phase) == "string" then
        return v1.Event, v1.Phase
    end

    return 1, "Start"
end

function u0.ReresolveEventPhase(a1, a2) -- Line: 257; upvalues: u0 (val)
    local v1, v2 = u0.UpdateEventPhase(a1, a2, 1, "Start", true)
    return v1, v2
end

function u0.SetEventPhase(a1, a2, a3, a4) -- Line: 262
    if not a2 then
        return
    end

    a2.NPCs = not (type(a2.NPCs) ~= "table") and a2.NPCs or {}
    a2.NPCs[a1] = {Event = a3, Phase = a4}

    if game:GetService("RunService"):IsClient() then
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events")).ClientCall("UpdatePlayerNPCState", a1, a3, a4)
    end
end

function u0.UpdateEventPhase(a1, a2, a3, a4, a5) -- Line: 277; upvalues: u0 (val), Quests (val)
    local v1 = u0.Get(a1).Events[a3]

    if not v1 then
        return a3, "Unready"
    end

    local Type = v1.Type

    if Type == "Single Quest" then
        local Quest = v1.Quest

        if Quests:FlaggedComplete(Quest, a2) then
            return u0.UpdateEventPhase(a1, a2, a3 + 1, "Start")
        end

        if Quests:GetActiveData(Quest, a2) == nil then
            if Quests:CheckRequirements(Quest, a2) then
                return a3, "Start"
            end

            return a3, "Unready"
        end

        if Quests:CanComplete(Quest, a2) then
            return a3, "Finish"
        end

        return a3, "Ongoing"
    end

    if Type == "Repeat Quest" then
        local QuestPool = v1.QuestPool
        local Cooldown = v1.Cooldown
        local PoolState, PoolState_2 = Quests:GetPoolState(QuestPool, a2)

        if PoolState_2 == "Unqualified" then
            return a3, "Unready"
        end

        if PoolState_2 == "Cooldown" then
            return a3, "Cooldown"
        end

        if PoolState_2 == "New" then
            return a3, "Start"
        end

        if Quests:CanComplete(PoolState, a2) then
            return a3, "Finish"
        end

        return a3, "Ongoing"
    end

    if Type == "Dialogue" then
        if a4 == "Start" and not a5 then
            return a3, "Ongoing"
        end

        return a3 + 1, "Start"
    end

    if Type ~= "Options" then
        if Type == "Repeat Dialogue" then
            return a3, "Ongoing"
        end

        return
    end

    local StatTools = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("StatTools"))

    if v1.FinishReqs and StatTools.CheckReqs(a2, v1.FinishReqs) then
        return u0.UpdateEventPhase(a1, a2, a3 + 1, "Start")
    end

    if v1.StartReqs and not StatTools.CheckReqs(a2, v1.StartReqs) then
        return a3, "Unready"
    end

    return a3, "Start"
end

function u0.GetNextEventPhase(a1, a2) -- Line: 337; upvalues: u0 (val)
    local v1, v2 = u0.GetEventPhase(a1, a2)
    return u0.UpdateEventPhase(a1, a2, v1, v2)
end

function u0.ResolveEventPhase(a1) -- Line: 342; upvalues: ClientStatCache (val), u0 (val)
    local v1 = ClientStatCache:Get()
    local v2, v3 = u0.GetEventPhase(a1, v1)
    local v4, v5 = u0.UpdateEventPhase(a1, v1, v2, v3)

    if v4 ~= v2 or v5 ~= v3 then
        u0.SetEventPhase(a1, v1, v4, v5)
    end

    return v4, v5
end

function u0.ResolveOverrideEvent(a1, a2) -- Line: 352; upvalues: u0 (val), ClientStatCache (val), Quests (val)
    local Quest_3, v1, v2, v3, v4
    local v5 = u0.Get(a1)

    if #v5.OverrideEvents <= 0 then
        return nil
    end

    local v6 = ClientStatCache:Get()
    local StatTools = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("StatTools"))

    for i, v in ipairs(v5.OverrideEvents) do
        if v.Type == "Single Quest"
            and v.Quest ~= nil
            and Quests:GetActiveData(v.Quest, v6) ~= nil
            and Quests:CanComplete(v.Quest, v6) then
            return v, "Finish"
        end
    end

    for i2, i3 in ipairs(v5.OverrideEvents) do
        v1 = false

        if i3.Type == "Single Quest" then
            v1 = false

            if i3.Quest ~= nil then
                v1 = Quests:GetActiveData(i3.Quest, v6) ~= nil
            end
        end

        if i3.IsRebirthQuest == true and v1 and not Quests:CanComplete(i3.Quest, v6) then
            continue
        end

        if i3 == v7 and not v1 then
            continue
        end

        v2 = false

        if i3.FinishReqs ~= nil then
            v2 = StatTools.CheckReqs(v6, i3.FinishReqs)
        end

        if not v2 then
            if i3.Type ~= "Single Quest" then
                if i3.StartReqs ~= nil and not StatTools.CheckReqs(v6, i3.StartReqs) then
                    continue
                end

                return i3, "Start"
            end

            Quest_3 = i3.Quest
            v3 = Quests:Get(Quest_3)

            if v3 and not v3.Hidden and not Quests:FlaggedComplete(Quest_3, v6) then
                if Quests:GetActiveData(Quest_3, v6) ~= nil then
                    v4 = i3

                    if Quests:CanComplete(Quest_3, v6) then
                        return v4, "Finish"
                    end

                    return v4, "Ongoing"
                end

                if i3.StartReqs ~= nil and not StatTools.CheckReqs(v6, i3.StartReqs) then
                    continue
                end

                if Quests:CheckRequirements(Quest_3, v6) then
                    return i3, "Start"
                end
            end
        end
    end

    return nil
end

function u0.GetAlertType(a1, a2) -- Line: 417; upvalues: u0 (val)
    local v1, v2 = u0.GetNextEventPhase(a1, a2)
    local v3 = u0.Get(a1).Events[v1]

    if v2 == "Finish" then
        return "Exclamation"
    end

    local v4, v5 = u0.ResolveOverrideEvent(a1)

    if v4 and v4.Type == "Single Quest" then
        if v5 ~= "Start" and v5 ~= "Finish" then
            if v4.Ongoing or not v3 then
                return nil
            end

            if v3.Type == "Single Quest" then
                if v2 ~= "Start" and v2 ~= "Finish" then
                    return nil
                end

                return "Exclamation"
            end

            if v3.Type ~= "Repeat Quest" then
                return nil
            end

            if v2 ~= "Start" and v2 ~= "Finish" then
                return nil
            end

            return "Exclamation"
        end

        return "Exclamation"
    end

    if not v3 then
        return nil
    end

    if v3.Type == "Single Quest" then
        if v2 ~= "Start" and v2 ~= "Finish" then
            return nil
        end

        return "Exclamation"
    end

    if v3.Type ~= "Repeat Quest" then
        return nil
    end

    if v2 ~= "Start" and v2 ~= "Finish" then
        return nil
    end

    return "Exclamation"
end

function u0.GetOptionActionByTag(a1) -- Line: 447; upvalues: u59 (val)
    return u59[a1]
end

function u0.UpdateAlerts(a1) -- Line: 451; upvalues: u58 (val), questState11 (val), ClientStatCache (val), u0 (val)
    for k, v in pairs(u58) do
        questState11(v)
    end

    if game:GetService("Players").LocalPlayer ~= nil then
        local v1, v2, v3
        local v4 = ClientStatCache:Get()

        for k2, i in pairs(u58) do
            if a1 then
                v2 = u0.GetEventPhase(k2, v4)
                v3, v1 = u0.ReresolveEventPhase(k2, v4)

                if type(v3) ~= "string"
                    and type(v2) ~= "string"
                    and v2 ~= nil
                    and v3 ~= nil
                    and v3 < v2 then
                    u0.SetEventPhase(k2, v4, v3, v1)
                end
            end

            if i.Alert ~= nil then
                if u0.GetAlertType(k2, v4) ~= nil then
                    i.Alert.ImageTransparency = 0
                else
                    i.Alert.ImageTransparency = 1
                end
            end
        end
    end
end

return u0