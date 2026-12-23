--[decompiled]
-- Script path: game:GetService("StarterGui").Camera.Controllers.NPC
-- Decompile time: 8.53 ms

local u197, v1, v2, v_u_48, v_u_67, v_u_79
local CameraTools = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("CameraTools"))
local NPCs = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("NPCs"))
local ClientStatCache = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache"))
local StatReqs = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("StatReqs"))

require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("Quests"))

local Events = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))
local Translate = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Utils")):WaitForChild("Translate"))
local Init = script:WaitForChild("Init")
local Update = script:WaitForChild("Update")

script:WaitForChild("Close")

local LocalPlayer = game:GetService("Players").LocalPlayer
local ScreenGui = (LocalPlayer:WaitForChild("PlayerGui")):WaitForChild("ScreenGui")
local ActivateButton = ScreenGui:WaitForChild("ActivateButton")
local NPC = ScreenGui:WaitForChild("NPC")
local u175 = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")

if not u175:IsTenFootInterface() then
    u197 = if not UserInputService.TouchEnabled then "Click to continue" else "Tap to continue"
else
    NPC.GamepadButtonIcon.Image = UserInputService:GetImageForKeyCode(Enum.KeyCode.ButtonX)
    NPC.GamepadButtonIcon.Visible = true
    u197 = "Press to continue"
end

NPC.CommandTag.Text = u197
local u202 = {}
local OptionFrame = NPC.OptionFrame
local u204 = {}

for i = 1, 3 do
    v1 = OptionFrame:WaitForChild("Option" .. i)
    v2 = {Size = v1.Size, Position = v1.Position, TextSize = v1.TextSize}
    u204[i] = v2

    table.insert(u202, v1)
end

local Option4 = OptionFrame:FindFirstChild("Option4")

if not Option4 then
    Option4 = u202[3]:Clone()
    Option4.Name = "Option4"
    Option4.Parent = OptionFrame
end

Option4.Visible = false
table.insert(u202, Option4)

local u251 = 0
local u271 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("ScreenInfo"))
local u279 = NPC:WaitForChild("NameTag")

LocalPlayer:WaitForChild("PlayerScripts")

local u289 = nil
local u290 = nil
local u291 = nil
local u292 = false
local u293 = nil
local u294 = nil
local u295 = nil
local u296 = nil
local u297 = false
local u298 = nil
local u299 = nil
local u300 = nil
local u301 = false
local u302 = nil
local u303 = 0
local u304 = nil

local function v_u_44(a1) -- Line: 71; upvalues: u296 (ref)
    u296 = {Index = 1}

    if type(a1) ~= "string" then
        u296.Text = a1
    else
        u296.Text = {a1}
    end

    function u296.Get() -- Line: 81; upvalues: u296 (upval)
        local Index = u296.Index

        if #u296.Text < Index then
            return nil
        end

        local v1 = u296.Text[u296.Index]
        u296.Index = u296.Index + 1

        return v1
    end
end

function v_u_48(a1) -- Line: 91; upvalues: v_u_48 (val), u300 (ref), u303 (ref), NPC (val), ClientStatCache (val)
    if not a1 then
        return nil
    end

    if typeof(a1) == "function" then
        a1 = a1()
        v_u_48(a1)

        if not a1 then
            return nil
        end
    end

    local v1 = typeof(a1)

    if v1 == "string" then
        return a1
    end

    if v1 ~= "table" then
        return (tostring(a1))
    end

    if a1.Cutscene then
        local u20 = a1.Cutscene()

        if u300 then
            u300:Destroy()
        end

        u300 = u20

        if u20 then
            u20:DoOnComplete(function() -- Line: 114; upvalues: u300 (upval), u20 (val)
                if u300 == u20 then
                    u300 = nil
                end
            end)
        end
    end

    if a1.EndCutscene then
        if u300 then
            u300:Destroy()
        end

        u300 = nil
    end

    if a1.Action then
        a1.Action()
    end

    if a1.DelayPresses then
        local DelayPresses = a1.DelayPresses

        if DelayPresses and DelayPresses > 0 then
            u303 = os.clock() + DelayPresses
            NPC.CommandTag.Text = ""
        end
    end

    if a1.IfHasMet then
        if ClientStatCache:Get().NPCs[a1.IfHasMet.NPC] ~= nil then
            return v_u_48(a1.IfHasMet.Say)
        end

        return v_u_48(a1.Otherwise)
    end

    if a1.IfHasQuest then
        if (require(((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("Quests")))):ActivatedQuests(a1.IfHasQuest.Quest, (ClientStatCache:Get())) then
            return v_u_48(a1.IfHasQuest.Say)
        end

        return v_u_48(a1.Otherwise)
    end

    if a1.Text then
        return v_u_48(a1.Text)
    end

    return nil
end

local function v_u_55()
    -- Line: 160
    -- upvalues: u298 (ref), u202 (val), u204 (val), ClientStatCache (val), StatReqs (val), v_u_48 (val)
    if u298 then
        local v1, v2
        local v3 = #u298 > 3

        for i, v in ipairs(u202) do
            if v3 then
                v2 = u204[math.min(i, 3)]
                v.Size = UDim2.new(v2.Size.X.Scale, v2.Size.X.Offset, 0, 23)
                v.Position = UDim2.new(v2.Position.X.Scale, v2.Position.X.Offset, 0, 2 + (i - 1) * 25)
                v.TextSize = 18
            elseif i <= 3 then
                v2 = u204[i]
                v.Size = v2.Size
                v.Position = v2.Position
                v.TextSize = v2.TextSize
            end
        end

        for i2, i3 in ipairs(u298) do
            v3 = ClientStatCache:Get()
            v2 = not i3.Requirements or StatReqs.Check(v3, i3.Requirements)
            v3 = u202[i2]

            if not v3 then
                break
            end

            if not v2 then
                v3.TextTransparency = 0.65
                v3.AutoButtonColor = false
            else
                v3.TextTransparency = 0
                v3.AutoButtonColor = true
            end

            v3.Visible = true
            v3.Text = "   • " .. v_u_48(i3.Text)
        end

        local v4 = #u298 + 1
        local v5 = #u202

        for j = v4, v5 do
            v1 = u202[j]
            v1.Visible = false
        end
    end
end

local function v_u_63()
    -- Line: 200
    -- upvalues: u298 (ref), NPC (val), v_u_55 (val), u251 (ref), u202 (val), u292 (ref), u299 (ref), Events (val)
    -- upvalues: u294 (ref), u293 (ref), u295 (ref)
    if u298 then
        local Visible = NPC.OptionFrame.Visible
        NPC.OptionFrame.Visible = true

        v_u_55()

        if not Visible then
            u251 = os.clock()

            if require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").GamepadUtil).UseGamepadUI() then
                game.GamepadService:DisableGamepadCursor()

                local GuiService = game:GetService("GuiService")
                GuiService.GuiNavigationEnabled = true

                GuiService:AddSelectionTuple("NPCDialogueOptions", (unpack(u202)))

                GuiService.SelectedObject = u202[1]
            end
        end

        u292 = false

        return
    end

    if u299 then
        Events.ClientCall("SelectNPCOption", u299)

        u299 = nil
    end

    if u294 ~= nil then
        if u294.GiveQuest then
            Events.ClientCall("GiveQuest", u294.GiveQuest)
        elseif u294.GiveQuestFromPool then
            Events.ClientCall("GiveQuestFromPool", u294.GiveQuestFromPool)
        elseif u294.CompleteQuestFromPool then
            Events.ClientCall("CompleteQuestFromPool", u294.CompleteQuestFromPool)
        elseif u294.CompleteQuest then
            Events.ClientCall("CompleteQuest", u294.CompleteQuest)
        elseif u294.Action then
            u294.Action()
        end
    end

    u292 = true
    u293 = nil
    u295 = nil
end

function v_u_67()
    -- Line: 244
    -- upvalues: u292 (ref), u295 (ref), u293 (ref), u296 (ref), v_u_63 (val), v_u_48 (val), NPC (val), v_u_67 (val)
    local v1

    if u292 or u295 == nil or u293 == nil then
        return
    end

    local v2 = u296 and u296.Get()

    if not v2 then
        u296 = nil
    end

    if not v2 then
        u295 = u295 + 1
        v1 = u295

        if #u293 < v1 then
            return v_u_63()
        end

        v2 = u293[u295]
    end

    v1 = v_u_48(v2)

    if not v1 then
        v_u_67()
        return
    end

    if v1 == "#Invisible" then
        NPC.Visible = false
        return
    end

    NPC.Visible = true
    v2 = NPC:WaitForChild("TextBox")
    v2.TextScaled = false
    v2.Text = v1
    v2.TextScaled = not v2.TextFits
end

local u327 = nil
local u328 = nil
local u329 = 0

local function v_u_72(a1)
    -- Line: 284
    -- upvalues: u301 (ref), u303 (ref), u329 (ref), u327 (ref), NPC (val), u328 (ref), v_u_67 (val)
    if u301 then
        return
    end

    if u303 and os.clock() < u303 then
        return
    end

    local v1 = os.clock()

    if 0.05 <= v1 - u329 then
        u329 = v1

        if not u327 then
            u327 = NPC.Position
            u328 = u327 + UDim2.new(0, 0, 0, NPC.Size.Y.Offset * 0.065)
        end

        v_u_67()

        NPC.Position = u328
        NPC:TweenPosition(u327, Enum.EasingDirection.Out, Enum.EasingStyle.Sine, 0.12)
    end
end

;(NPC:WaitForChild("ButtonOverlay")).MouseButton1Click:Connect(function(a1) -- Line: 304; upvalues: v_u_72 (val)
    v_u_72(a1)
end)

function v_u_79(a1, a2, a3)
    -- Line: 308
    -- upvalues: v_u_79 (val), u293 (ref), u295 (ref), u294 (ref), v_u_48 (val), NPC (val), u298 (ref)
    local v1, v2, v3
    local v4 = typeof(a1)

    if v4 == "function" then
        return v_u_79(a1(), a2, a3)
    end

    if v4 == "string" then
        a1 = {a1}
    elseif v4 ~= "table" then
        a1 = {"..."}
    end

    if typeof(a1) ~= "table" then
        v1 = a2
    else
        v4 = {}
        v3 = 0

        for k, v in pairs(a1) do
            if type(k) == "number" and v3 < k then
                v3 = k
            end
        end

        for i = 1, v3 do
            if a1[i] ~= nil then
                table.insert(v4, a1[i])
            end
        end

        a1 = v4
    end

    u295 = 1
    u294 = v1
    v3 = v_u_48(a1[1]) or "nil"
    NPC.TextBox.TextScaled = false
    NPC.TextBox.Text = v3
    NPC.TextBox.TextScaled = not NPC.TextBox.TextFits

    if v2 then
        u298 = v2
    end
end

local u341 = nil

local function v_u_84(a1)
    -- Line: 349
    -- upvalues: u298 (ref), ClientStatCache (val), StatReqs (val), u299 (ref), u297 (ref), NPC (val), u175 (val)
    -- upvalues: v_u_79 (val), u341 (ref), u302 (ref)
    if u298 == nil then
        return
    end

    local v1 = u298[a1]

    if not v1 then
        return
    end

    if v1.Requirements and not StatReqs.Check(ClientStatCache:Get(), v1.Requirements) then
        return
    end

    if v1.SafeSelectionText
        and not require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").QuestionBox).Ask(v1.SafeSelectionText) then
        return
    end

    u299 = v1.ActionTag
    u297 = false
    u298 = nil

    if NPC.OptionFrame.Visible then
        NPC.OptionFrame.Visible = false
        u175:RemoveSelectionGroup("NPCDialogueOptions")

        u175.GuiNavigationEnabled = false
        u175.SelectedObject = nil
    end

    if v1.Response then
        v_u_79(v1.Response.Say)
        return
    end

    u341(false, u302)
end

for i2, v in ipairs(u202) do
    v.MouseButton1Click:Connect(function(a1) -- Line: 386; upvalues: u251 (ref), v_u_84 (val), i2 (val)
        if 0.2 <= os.clock() - u251 then
            v_u_84(i2)
        end
    end)
end

local function v_u_117(a1, a2)
    -- Line: 393
    -- upvalues: NPCs (val), u289 (ref), u290 (ref), u302 (ref), v_u_79 (val), u299 (ref)
    local v1, v2 = NPCs.ResolveEventPhase(u289)
    local v3 = u290.Events[v1]
    local Type = v3 and v3.Type
    local v4, v5 = NPCs.ResolveOverrideEvent(u289, a2)

    if v2 == "Finish" and not (if not v4 then v4 else v4.Type == "Dialogue") then
        if Type == "Single Quest" then
            u302 = nil
            v_u_79(
                v3.Finish.Say,
                {CompleteQuest = v3.Quest}
            )

            return
        end

        if Type == "Repeat Quest" then
            u302 = nil
            v_u_79(
                v3.Finish.Say,
                {CompleteQuestFromPool = v3.QuestPool}
            )

            return
        end
    end

    if not a1 and v4 then
        if v4.Type ~= "Single Quest" then
            local Start = v4.Start

            if Start.ActionTag then
                u299 = Start.ActionTag
            end

            u302 = v4
            v_u_79(Start.Say, nil, v4.Options)

            return
        end

        if v5 == "Start" then
            u302 = v4
            v_u_79(
                v4.Start.Say,
                {GiveQuest = v4.Quest}
            )

            return
        end

        if v5 ~= "Ongoing" then
            u302 = v4
            v_u_79(
                v4.Finish.Say,
                {CompleteQuest = v4.Quest}
            )

            return
        end

        if v4.Ongoing then
            u302 = v4
            v_u_79(v4.Ongoing.Say)

            return
        end
    end

    if not v3 then
        u302 = nil
        v_u_79({"Hmm..."})

        return
    end

    u302 = nil

    if Type == "Single Quest" then
        if v2 == "Unready" then
            local Unready = v3.Unready
            v_u_79(
                (not (Unready ~= nil) and {Say = {"Hmm..."}} or Unready).Say
            )

            return
        end

        if v2 == "Start" then
            v_u_79(
                v3.Start.Say,
                {GiveQuest = v3.Quest}
            )
            return
        end

        if v2 == "Ongoing" then
            v_u_79(v3.Ongoing.Say)
            return
        end

        v_u_79(
            v3.Finish.Say,
            {CompleteQuest = v3.Quest}
        )

        return
    end

    if Type == "Repeat Quest" then
        if v2 == "Unready" then
            v_u_79(v3.Unready.Say)
            return
        end

        if v2 == "Start" then
            v_u_79(
                v3.Start.Say,
                {GiveQuestFromPool = v3.QuestPool}
            )
            return
        end

        if v2 == "Ongoing" then
            v_u_79(v3.Ongoing.Say)
            return
        end

        if v2 == "Cooldown" then
            v_u_79(v3.Cooldown.Say)
            return
        end

        v_u_79(
            v3.Finish.Say,
            {CompleteQuestFromPool = v3.QuestPool}
        )

        return
    end

    if Type ~= "Options" then
        warn("in dialogue")

        local Ongoing = v3.Ongoing

        if Ongoing.ActionTag then
            u299 = Ongoing.ActionTag
        end

        v_u_79(
            v3.Ongoing.Say,
            v3.Ongoing.OnComplete and {Action = v3.Ongoing.OnComplete} or nil
        )

        return
    end

    if v2 == "Unready" then
        v_u_79(v3.Unready.Say)
        return
    end

    if v2 == "Start" then
        v_u_79(v3.Start.Say, nil, v3.Options)
        return
    end

    if v2 == "Ongoing" then
        v_u_79(v3.Ongoing.Say, nil, v3.Options)
        return
    end

    if v2 ~= "Finish" then
        return
    end

    v_u_79(v3.Finish.Say, nil, v3.Options)
end

u341 = v_u_117
local u368 = false

function Init.OnInvoke(a1, a2)
    -- Line: 531
    -- upvalues: LocalPlayer (ref), u291 (ref), u289 (ref), u290 (ref), NPCs (val), u279 (val), Translate (val)
    -- upvalues: u304 (ref), CameraTools (val), u292 (ref), ActivateButton (val), v_u_117 (val), NPC (val), u368 (ref)
    -- upvalues: u271 (val), UserInputService (val), v_u_72 (val)
    LocalPlayer = a1
    u291 = script.ActiveNPC.Value

    if u291 == nil then
        LocalPlayer:SetAttribute("SuppressShiftLockForDialogue", false)
        return "Default"
    end

    LocalPlayer:SetAttribute("SuppressShiftLockForDialogue", true)

    u289 = u291.NPC.Value
    u290 = NPCs.Get(u289)

    if not pcall(function() -- Line: 542; upvalues: u290 (upval), u279 (upval), Translate (upval), u289 (upval)
        if not u290.DisplayName then
            u279.Text = Translate(u289)
        else
            u279.Text = Translate(u290.DisplayName)
        end
    end) then
        u279.Text = Translate(u289)
    end

    u304 = CameraTools.GetActiveCFrame()
    local Platform = u291.Platform
    u292 = false
    CameraTools.CFrame = CFrame.new(Platform.CamPos.WorldPosition, Platform.CamTarget.WorldPosition)
    CameraTools.CameraType = "Scriptable"
    ActivateButton.Visible = false
    ActivateButton.ForceInvisible.Value = true

    v_u_117()

    NPC.Visible = true

    if not u368 then
        u368 = true
        u271.ResizeGui(NPC)
    end

    local Size = NPC.NameTag.Size
    require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("LocalCameraTools")).DisablePlayerMovement()

    local v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").PlayerActivesGui).GetActive()

    if v1 then
        v1:Hide()
    end

    if UserInputService.GamepadEnabled then
        local ContextActionService = game:GetService("ContextActionService")
        local ButtonX = Enum.KeyCode.ButtonX
        local ButtonB = Enum.KeyCode.ButtonB
        local ButtonA = Enum.KeyCode.ButtonA

        ContextActionService:BindAction(
            "NPCDialogueGamepadAdvance",
            function(a1, a2, a3) -- Line: 572; upvalues: NPC (upval), v_u_72 (upval)
                if a2 ~= Enum.UserInputState.Begin or not NPC.Visible then
                    return Enum.ContextActionResult.Pass
                end

                v_u_72()
            end,
            false,
            ButtonX,
            ButtonB,
            ButtonA
        )
    end
end

local u383 = 0

function Update.OnInvoke(a1, a2)
    -- Line: 585
    -- upvalues: u303 (ref), NPC (val), u197 (ref), u383 (ref), v_u_55 (val), u291 (ref), u292 (ref), u293 (ref)
    -- upvalues: u294 (ref), u295 (ref), u297 (ref), u296 (ref), u298 (ref), u299 (ref), u290 (ref), u289 (ref)
    -- upvalues: u302 (ref), CameraTools (val), u300 (ref), u301 (ref)
    local v1 = os.clock()

    if u303 and u303 <= v1 then
        u303 = nil
        NPC.CommandTag.Text = u197
    end

    if 0.25 < v1 - u383 then
        u383 = v1
        v_u_55()
    end

    if u291 and u291:FindFirstChild("Available") and not u291.Available.Value then
        u292 = true
    end

    if not u292 then
        return
    end

    script.ActiveNPC.Value = nil
    u293 = nil
    u294 = nil
    u295 = nil
    u297 = false
    u296 = nil
    u298 = nil
    u299 = nil
    u291 = nil
    u290 = nil
    u289 = nil
    u302 = nil
    CameraTools.CFrame = nil

    if u300 then
        u300:Destroy()

        u300 = nil
        NPC.CommandTag.Text = u197
    end

    if u301 then
        u301 = false
        NPC.CommandTag.Text = u197
    end

    return "Default"
end

function script.IncrementDialogue.OnInvoke(a1, a2, a3) -- Line: 625; upvalues: v_u_44 (val), v_u_67 (val)
    if a3 then
        v_u_44(a3)
    end

    v_u_67()
end

function script.Close.OnInvoke(a1, a2)
    -- Line: 632
    -- upvalues: LocalPlayer (ref), NPC (val), ActivateButton (val), u304 (ref), CameraTools (val)
    -- upvalues: UserInputService (val)
    LocalPlayer:SetAttribute("SuppressShiftLockForDialogue", false)

    NPC.Visible = false
    require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("LocalCameraTools")).EnablePlayerMovement()

    ActivateButton.Visible = true
    ActivateButton.ForceInvisible.Value = false

    if u304 then
        CameraTools.GetActiveCamera().CFrame = u304
    end

    local v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").PlayerActivesGui).GetActive()

    if v1 then
        v1:Reveal()
    end

    if UserInputService.GamepadEnabled then
        (game:GetService("ContextActionService")):UnbindAction("NPCDialogueGamepadAdvance")
    end
end