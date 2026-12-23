--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Gui.AlertBoxes
-- Decompile time: 8.16 ms

local u0 = {}
game:GetService("TweenService")

local Events = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))
local NumberCommas = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("NumberCommas"))
local Translate = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Utils")):WaitForChild("Translate"))
local EconomyNumber = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Utils")):WaitForChild("Utils").EconomyNumber)
local SoundLibrary = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("SoundLibrary"))
local u102 = nil
local u108 = UDim2.new(1, 0, 0.1, 0)
local u109 = {}
u109.Blue = Color3.fromRGB(50, 131, 255)
u109.ChaChing = Color3.fromRGB(50, 131, 255)
u109.Green = Color3.fromRGB(27, 119, 43)
u109.Red = Color3.fromRGB(201, 39, 28)
u109.GlassBreak = Color3.fromRGB(201, 39, 28)
u109.White = Color3.fromRGB(140, 140, 140)
u109.Yellow = Color3.fromRGB(218, 216, 31)
u109.Gold = Color3.fromRGB(254, 200, 9)
u109.Pink = Color3.fromRGB(242, 129, 255)
u109.Teal = Color3.fromRGB(33, 255, 171)
u109.ComboCoco = Color3.fromRGB(227, 227, 227)
u109.Purple = Color3.fromRGB(125, 97, 232)
u109.TaDah = Color3.fromRGB(254, 200, 9)
u109.Festive = Color3.fromRGB(197, 0, 15)
u109.Festive2 = Color3.fromRGB(197, 0, 15)
u109.Badge = Color3.fromRGB(254, 200, 9)
u109.Robo = Color3.fromRGB(34, 255, 64)
u109.EggHunt = Color3.fromRGB(236, 227, 158)
u109.Rainbow = Color3.fromRGB(50, 131, 255)
u109.RainbowWithSound = Color3.fromRGB(50, 131, 255)
u109.Vicious = Color3.fromRGB(0, 1, 5)
u109.Brown = Color3.fromRGB(82, 51, 43)
u109.Glitched = Color3.fromRGB(0, 0, 0)
local u225 = {}
u225.Rainbow = Color3.fromRGB(10, 10, 10)
u225.RainbowWithSound = Color3.fromRGB(10, 10, 10)
u225.Gold = Color3.fromRGB(10, 10, 10)
u225.Teal = Color3.fromRGB(10, 10, 10)
u225.Pink = Color3.fromRGB(10, 10, 10)
u225.EggHunt = Color3.fromRGB(10, 10, 10)
u225.Robo = Color3.fromRGB(10, 10, 10)
u225.ComboCoco = Color3.fromRGB(77, 53, 30)
u225.TaDah = Color3.fromRGB(10, 10, 10)
u225.Festive = Color3.fromRGB(245, 245, 245)
u225.Festive2 = Color3.fromRGB(245, 245, 245)
u225.Purple = Color3.fromRGB(245, 245, 245)
u225.Badge = Color3.fromRGB(10, 10, 10)
u225.Vicious = Color3.fromRGB(255, 20, 20)
u225.Brown = Color3.fromRGB(245, 245, 245)
u225.Glitched = Color3.fromRGB(255, 0, 255)
local u306 = {}
local u307 = {
    DeckTheHalls1 = "UI.Alert.DeckTheHalls1",
    DeckTheHalls2 = "UI.Alert.DeckTheHalls2",
    RainbowSound = "UI.Alert.Rainbow",
    TaDah = "UI.Alert.TaDah",
    GlassBreak = "UI.Alert.GlassBreak",
    ChaChing = "UI.Alert.ChaChing",
    Cheer = "UI.Alert.Cheer",
}

local function getSoundChild(a1) -- Line: 65; upvalues: u307 (val), SoundLibrary (val)
    local v1 = script:FindFirstChild(a1)
    local v2 = u307[a1]

    if v1 and v2 then
        SoundLibrary.Apply(v1, v2)
    end

    return v1
end

local DeckTheHalls1 = script:FindFirstChild("DeckTheHalls1")
local DeckTheHalls1_2 = u307.DeckTheHalls1

if DeckTheHalls1 and DeckTheHalls1_2 then
    SoundLibrary.Apply(DeckTheHalls1, DeckTheHalls1_2)
end

if DeckTheHalls1 then
    local DeckTheHalls1_3 = script:FindFirstChild("DeckTheHalls1")
    local DeckTheHalls1_4 = u307.DeckTheHalls1

    if DeckTheHalls1_3 and DeckTheHalls1_4 then
        SoundLibrary.Apply(DeckTheHalls1_3, DeckTheHalls1_4)
    end

    u306.Festive = DeckTheHalls1_3
end

local DeckTheHalls2 = script:FindFirstChild("DeckTheHalls2")
local DeckTheHalls2_2 = u307.DeckTheHalls2

if DeckTheHalls2 and DeckTheHalls2_2 then
    SoundLibrary.Apply(DeckTheHalls2, DeckTheHalls2_2)
end

if DeckTheHalls2 then
    local DeckTheHalls2_3 = script:FindFirstChild("DeckTheHalls2")
    local DeckTheHalls2_4 = u307.DeckTheHalls2

    if DeckTheHalls2_3 and DeckTheHalls2_4 then
        SoundLibrary.Apply(DeckTheHalls2_3, DeckTheHalls2_4)
    end

    u306.Festive2 = DeckTheHalls2_3
end

local RainbowSound = script:FindFirstChild("RainbowSound")
local RainbowSound_2 = u307.RainbowSound

if RainbowSound and RainbowSound_2 then
    SoundLibrary.Apply(RainbowSound, RainbowSound_2)
end

if RainbowSound then
    local RainbowSound_3 = script:FindFirstChild("RainbowSound")
    local RainbowSound_4 = u307.RainbowSound

    if RainbowSound_3 and RainbowSound_4 then
        SoundLibrary.Apply(RainbowSound_3, RainbowSound_4)
    end

    u306.RainbowWithSound = RainbowSound_3
end

local TaDah = script:FindFirstChild("TaDah")
local TaDah_2 = u307.TaDah

if TaDah and TaDah_2 then
    SoundLibrary.Apply(TaDah, TaDah_2)
end

if TaDah then
    local TaDah_3 = script:FindFirstChild("TaDah")
    local TaDah_4 = u307.TaDah

    if TaDah_3 and TaDah_4 then
        SoundLibrary.Apply(TaDah_3, TaDah_4)
    end

    u306.TaDah = TaDah_3
end

local GlassBreak = script:FindFirstChild("GlassBreak")
local GlassBreak_2 = u307.GlassBreak

if GlassBreak and GlassBreak_2 then
    SoundLibrary.Apply(GlassBreak, GlassBreak_2)
end

if GlassBreak then
    local GlassBreak_3 = script:FindFirstChild("GlassBreak")
    local GlassBreak_4 = u307.GlassBreak

    if GlassBreak_3 and GlassBreak_4 then
        SoundLibrary.Apply(GlassBreak_3, GlassBreak_4)
    end

    u306.GlassBreak = GlassBreak_3
end

local ChaChing = script:FindFirstChild("ChaChing")
local ChaChing_2 = u307.ChaChing

if ChaChing and ChaChing_2 then
    SoundLibrary.Apply(ChaChing, ChaChing_2)
end

if ChaChing then
    local ChaChing_3 = script:FindFirstChild("ChaChing")
    local ChaChing_4 = u307.ChaChing

    if ChaChing_3 and ChaChing_4 then
        SoundLibrary.Apply(ChaChing_3, ChaChing_4)
    end

    u306.ChaChing = ChaChing_3
end

local TaDah_5 = script:FindFirstChild("TaDah")
local TaDah_6 = u307.TaDah

if TaDah_5 and TaDah_6 then
    SoundLibrary.Apply(TaDah_5, TaDah_6)
end

if TaDah_5 then
    local Cheer = script:FindFirstChild("Cheer")
    local Cheer_2 = u307.Cheer

    if Cheer and Cheer_2 then
        SoundLibrary.Apply(Cheer, Cheer_2)
    end

    if Cheer then
        function u306.Badge() -- Line: 81; upvalues: u307 (val), SoundLibrary (val)
            local TaDah = script:FindFirstChild("TaDah")
            local TaDah_2 = u307.TaDah

            if TaDah and TaDah_2 then
                SoundLibrary.Apply(TaDah, TaDah_2)
            end

            TaDah:Play()

            task.spawn(function() -- Line: 83; upvalues: u307 (upval), SoundLibrary (upval)
                wait(0.2)

                local Cheer = script:FindFirstChild("Cheer")
                local Cheer_2 = u307.Cheer

                if Cheer and Cheer_2 then
                    SoundLibrary.Apply(Cheer, Cheer_2)
                end

                Cheer:Play()
            end)
        end
    end
end

local function parseAlertColor(a1) -- Line: 90
    if typeof(a1) == "Color3" then
        return a1
    end

    if type(a1) ~= "string" then
        return nil
    end

    local v1 = string.match(a1, "^#?(%x%x%x%x%x%x)$")

    if not v1 then
        return nil
    end

    return Color3.fromRGB(tonumber(string.sub(v1, 1, 2), 16), tonumber(string.sub(v1, 3, 4), 16), (tonumber(string.sub(v1, 5, 6), 16)))
end

local function resolveAlertStyle(a1) -- Line: 110; upvalues: parseAlertColor (val), u109 (val), u225 (val)
    if typeof(a1) == "Color3" then
        return a1, nil, nil
    end

    if type(a1) ~= "table" then
        if type(a1) == "string" then
            local v1 = u109[a1] or parseAlertColor(a1)
            return v1, u225[a1], a1
        end

        return nil, nil, nil
    end

    local Tag = a1.Tag or a1.Key or a1.Sound or a1.Effect
    local v2 = parseAlertColor(a1.BackgroundColor or a1.Background or a1.Bg or a1[1])
    local v3 = parseAlertColor(a1.TextColor or a1.Text or a1.Fg or a1[2])

    if not v2 and type(Tag) == "string" then
        v2 = u109[Tag]
    end

    if not v3 and type(Tag) == "string" then
        v3 = u225[Tag]
    end

    return v2, v3, Tag
end

local u568 = 0
local u569 = {}
local u570 = false
local u571 = {}

function u571:PopSize() -- Line: 139; upvalues: u108 (val)
    self.Obj.Size = UDim2.new(0, 0, u108.Y.Scale, 0)
    self.Obj:TweenSize(u108, "Out", "Elastic", 0.5, true)
end

function u571:SetText(a2) -- Line: 144; upvalues: Translate (val)
    self.Obj.Text = Translate(a2)
end

function u571:Destroy(a2) -- Line: 148; upvalues: u570 (ref)
    if self.Active then
        self.Active = false

        if self.OnDestroy then
            self.OnDestroy()
        end

        self.Obj:Destroy()

        u570 = true
    end
end

function u571:Reset(a2) -- Line: 159; upvalues: u568 (ref), u570 (ref)
    if a2 then
        self:SetText(a2)
    end

    u568 = u568 + 1
    self.Index = u568
    self.StartTime = tick()
    u570 = true
end

local function descriptionText(a1, a2, a3)
    -- Line: 170
    -- upvalues: u102 (ref), u108 (val), resolveAlertStyle (val), u568 (ref), u571 (val), u570 (ref)
    local v1 = u102:Clone()
    v1.Parent = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("ScreenInfo")):GetScreenGui():WaitForChild("Alerts")
    v1.Text = a1
    v1.Size = UDim2.new(0, 0, u108.Y.Scale, 0)
    v1.Position = UDim2.new(0, 0, 1 - u108.Y.Scale, 0)
    v1.BackgroundTransparency = 0.25

    if a3 == "Glitched" then
        v1.Font = "Arial"
    end

    v1.AutoLocalize = false
    local v2, v3, v4 = resolveAlertStyle(a3)

    if v2 then
        v1.BackgroundColor3 = v2
    end

    if v3 then
        v1.TextColor3 = v3
    end

    if v4 == "Rainbow" or v4 == "RainbowWithSound" then
        v3 = script.RainbowScript:Clone()
        v3.Parent = v1
        v3.Enabled = true
    end

    v4 = {StartTime = tick(), Active = true, Obj = v1, TargetPosition = nil}
    u568 = u568 + 1
    v4.Index = u568

    for k, v in pairs(u571) do
        v4[k] = v
    end

    v4:PopSize()

    u570 = true

    return v4
end

function u0.Update() -- Line: 209; upvalues: u569 (ref), u570 (ref)
    local v1, v2
    local v3 = {}

    for i, v in ipairs(u569) do
        if v.Active then
            v1 = tick() - v.StartTime

            if not (v1 > 8) then
                v2 = math.pow(v1 / 8, 2.5)
                v.Obj.Transparency = v2

                table.insert(v3, v)
            else
                v:Destroy()
            end
        end
    end

    if u570 then
        local v4
        u570 = false

        table.sort(
            v3,
            function(a1, a2) -- Line: 227
                return a2.Index < a1.Index
            end
        )

        local v5 = #v3

        for i2, i3 in ipairs(v3) do
            v4 = UDim2.new(0, 0, 1 - i2 * 0.15000000000000002, 0)

            if i3.TargetPosition ~= v4 then
                i3.TargetPosition = v4
                v2 = 0.5 + i2 / v5 * 0.5

                i3.Obj:TweenPosition(v4, "Out", "Elastic", v2, true)
            end
        end

        u569 = v3
    end
end

local function menuData2(a1, a2, a3) -- Line: 242
    local TextChatService = game:GetService("TextChatService")
    local u11 = "[" .. a1 .. "]"
    local v1 = "<font color=\"#" .. (if a2 then a2:ToHex() else "eeeeee") .. "\">" .. u11 .. "</font>"
    local u36 = "<i><mark color=\"#"
        .. (if a3 then a3:ToHex() else "3283ff") .. "\" transparency=\"0.5\">" .. v1 .. "</mark></i>"
    v1 = TextChatService:FindFirstChild("TextChannels")

    if v1 then
        local RBXSystem = v1:FindFirstChild("RBXSystem")

        if not RBXSystem then
            RBXSystem = v1:FindFirstChild("RBXGeneral")
        end

        if not RBXSystem then
            for i, v in ipairs(v1:GetChildren()) do
                if v:IsA("TextChannel") then
                    RBXSystem = v
                    break
                end
            end
        end

        if not RBXSystem then
            RBXSystem = Instance.new("TextChannel")
            RBXSystem.Name = "RBXSystem"
            RBXSystem.Parent = v1
        end

        if RBXSystem
            and RBXSystem:IsA("TextChannel")
            and pcall(function() -- Line: 264; upvalues: RBXSystem (ref), u36 (val)
                RBXSystem:DisplaySystemMessage(u36)
            end) then
            return
        end
    end

    pcall(function() -- Line: 272; upvalues: u11 (val), a2 (val)
        (game:GetService("StarterGui")):SetCore(
            "ChatMakeSystemMessage",
            {
                Text = u11,
                Color = a2 or Color3.fromRGB(238, 238, 238),
                Font = Enum.Font.SourceSansBold,
                FontSize = Enum.FontSize.Size18,
            }
        )
    end)
end

function u0.Push(a1, a2, a3, a4, a5, a6)
    -- Line: 281
    -- upvalues: Translate (val), descriptionText (val), u569 (ref), resolveAlertStyle (val), menuData2 (val)
    -- upvalues: u306 (val)
    local v1, v2
    local v3 = Translate(a2)
    local v4 = descriptionText(v3, a3, a4)
    v4.AutoLocalize = false

    table.insert(u569, v4)

    if not a5 then
        local v5
        v5, v1 = resolveAlertStyle(a4)

        menuData2(v3, v1, v5)
    end

    _, _, v2 = resolveAlertStyle(a4)
    v1 = u306[v2]

    if v1 then
        if type(v1) ~= "function" then
            v1:Play()
        else
            v1()
        end
    end

    return v4, v3
end

function u0.Init(a1) -- Line: 304; upvalues: u102 (ref), Events (val), u0 (val)
    u102 = (((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("AlertBox")
    Events.ClientListen(
        "ReceiveAlert",
        function(a1, a2, a3, a4) -- Line: 307; upvalues: u0 (upval)
            u0:Push(a1, nil, a2, a3, a4)
        end
    )

    local Alerts = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("ScreenInfo")):GetScreenGui():WaitForChild("Alerts")
    require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("ScreenInfo")).ResizeGui(Alerts)

    task.spawn(function() -- Line: 313; upvalues: u0 (upval)
        while wait(0.016666666666666666) do
            u0.Update()
        end
    end)
end

local u687 = nil
local u688 = 0

local function menuState2(a1, a2, a3, a4) -- Line: 322; upvalues: u687 (ref)
    local v1 = u687[a1]

    if not v1 then
        u687[a1] = {}
    end

    local v2 = v1[a2]

    if not v2 then
        v1[a2] = {}
    end

    v2[a3] = a4
end

local u690 = {}

local function connection2(a1, a2, a3, a4, a5) -- Line: 337; upvalues: EconomyNumber (val), NumberCommas (val)
    local v1 = EconomyNumber.ToNumber(a2 or 0)

    if v1 >= 1000 then
        a2 = NumberCommas(a2)
    end

    local v2 = (a5 or "+") .. a2
    local v3 = if not a4 then
        v2 .. " " .. a1
    else
        if v1 == 1 then v2 .. " " .. a1 else v2 .. " " .. a4

    if a3 and a3 ~= "NIL" then
        local v4 = if type(a3) == "string" then a3 else a3[1]
        v3 = v3 .. " (from " .. v4 .. ")"
    end

    return v3
end

local function lookupTable2(a1, a2)
    -- Line: 358
    -- upvalues: EconomyNumber (val), NumberCommas (val), u690 (val), connection2 (val), menuData2 (val)
    -- upvalues: Translate (val), u0 (val)
    local Source, u94, v1
    local Amount = a1.Amount
    local v2 = EconomyNumber.ToNumber(Amount or 0)

    if v2 >= 1000 then
        Amount = NumberCommas(Amount)
    end

    local v3 = a1.Operator .. Amount .. " "
    local v4 = if not a1.ItemPlural then
        v3 .. a1.Item
    else
        if v2 == 1 then v3 .. a1.Item else v3 .. a1.ItemPlural

    if a1.Source and a1.Source ~= "NIL" then
        local Source_2 = a1.Source

        if typeof(a1.Source) ~= "string" then
            Source_2 = a1.Source[1]
        end

        v4 = v4 .. " (from " .. Source_2 .. ")"
        v2 = u690[a1.Item]

        if v2 then
            v2 = v2[Source_2]
        end

        if v2 then
            local v5 = EconomyNumber.Add(v2.Amount or 0, a2 or 0)
            v2.Amount = v5

            v2:Reset((connection2(a1.Item, v5, Source_2, a1.ItemPlural, a1.Operator)))

            return v2
        end

        u94, v1 = u0:Push(v4, nil, nil, true, false)
        u94.Amount = EconomyNumber.Add(u94.Amount or 0, a2 or 0)

        if not a1.Source then
            if a1.Logged then
                menuData2(v1)
            end

            return u94
        end

        Source = a1.Source

        if typeof(a1.Source) ~= "string" then
            Source = a1.Source[1]
        end

        if not u690[a1.Item] then
            u690[a1.Item] = {}
        end

        u690[a1.Item][Source] = u94

        function u94.OnDestroy()
            -- Line: 409
            -- upvalues: u690 (upval), a1 (val), Source (ref), u94 (val), menuData2 (upval), Translate (upval)
            -- upvalues: connection2 (upval)
            local v1 = u690[a1.Item]

            if v1 then
                v1[Source] = nil
            end

            if u94.Amount then
                menuData2(Translate((connection2(a1.Item, u94.Amount, Source, a1.ItemPlural, a1.Operator))))
            end
        end

        return u94
    end

    if a1.Logged then
        menuData2(Translate(v4))
    end

    u94, v1 = u0:Push(v4, nil, nil, true, false)
    u94.Amount = EconomyNumber.Add(u94.Amount or 0, a2 or 0)

    if not a1.Source then
        if a1.Logged then
            menuData2(v1)
        end

        return u94
    end

    Source = a1.Source

    if typeof(a1.Source) ~= "string" then
        Source = a1.Source[1]
    end

    if not u690[a1.Item] then
        u690[a1.Item] = {}
    end

    u690[a1.Item][Source] = u94

    function u94.OnDestroy()
        -- Line: 409
        -- upvalues: u690 (upval), a1 (val), Source (ref), u94 (val), menuData2 (upval), Translate (upval)
        -- upvalues: connection2 (upval)
        local v1 = u690[a1.Item]

        if v1 then
            v1[Source] = nil
        end

        if u94.Amount then
            menuData2(Translate((connection2(a1.Item, u94.Amount, Source, a1.ItemPlural, a1.Operator))))
        end
    end

    return u94
end

local function displayText3() -- Line: 421; upvalues: u687 (ref), lookupTable2 (val)
    local v1 = u687
    u687 = nil

    if not v1 then
        return
    end

    local v2 = {}

    for k, v in pairs(v1) do
        for k2, i in pairs(v) do
            for k3, j in pairs(i) do
                table.insert(v2, j)
            end
        end
    end

    table.sort(
        v2,
        function(a1, a2) -- Line: 436
            return a1.LastID < a2.LastID
        end
    )

    for i2, k4 in ipairs(v2) do
        lookupTable2(k4, k4.Amount)
    end
end

local u736 = false

local function scheduleBufferedFlush() -- Line: 444; upvalues: u736 (ref), displayText3 (val)
    if u736 then
        return
    end

    u736 = true
    task.defer(function() -- Line: 449; upvalues: u736 (upval), displayText3 (upval)
        u736 = false
        displayText3()
    end)
end

function u0.PushBufferedQuantity(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 454
    -- upvalues: u687 (ref), u736 (ref), displayText3 (val), u688 (ref), menuState2 (val), EconomyNumber (val)
    local v1
    local v2 = if a5 ~= nil then a5 else true
    local v3 = a4 or "NIL"

    if not u687 then
        u687 = {}
    end

    if not u736 then
        u736 = true
        task.defer(function() -- Line: 449; upvalues: u736 (upval), displayText3 (upval)
            u736 = false
            displayText3()
        end)
    end

    local v4 = u687[a2]

    if not v4 then
        v1 = nil
    else
        local v5 = v4[v3]
        v1 = v5 and v5[v2] or nil
    end

    v4 = u688
    u688 = u688 + 1

    if not v1 then
        menuState2(
            a2,
            v3,
            v2,
            {
                Item = a2,
                ItemPlural = a6,
                Source = v3,
                Logged = v2,
                StartID = v4,
                LastID = v4,
                Operator = a7 or "+",
                Amount = 0,
            }
        )
    end

    v1.LastID = v4
    v1.LastTime = tick()
    v1.Amount = EconomyNumber.Add(v1.Amount or 0, a3 or 0)
end

return u0