--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Systems.LocalNectarPots
-- Decompile time: 4.36 ms

local u0 = {}
local u1 = nil
local NumberTween = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("NumberTween"))
local u21 = false
local u22 = nil
local u23 = nil
local u24 = {}

local function player(a1, a2, a3, a4) -- Line: 8; upvalues: NumberTween (val)
    local Size = a1.Size
    local Position = a1.Position
    local v1 = 1 - a1.Transparency

    NumberTween.new({
        Start = 0,
        Goal = 1,
        Dur = a4 or 2,
        EasingStyle = Enum.EasingStyle.Quint,
        EasingDir = Enum.EasingDirection.Out,
        OnUpdate = function(a1_2) -- Line: 19; upvalues: a1 (val), Size (val), a3 (val), Position (val), a2 (val)
            a1.Size = Size:Lerp(a3, a1_2)
            a1.Position = Position:Lerp(a2, a1_2)
        end,
    }):Play()
end

function u0.GetTagPotData(a1) -- Line: 26; upvalues: u1 (ref)
    return u1[a1].PotData
end

function u0.ClaimPotByTag(a1) -- Line: 30
    require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events")).ClientCall("NectarPotClaim", a1)
end

function u0.InitAppearance(a1, a2, a3, a4) -- Line: 33; upvalues: u1 (ref), player (val)
    local v1
    local v2 = u1[a1]
    local Toy = u1[a1].Toy

    if not Toy then
        return
    end

    local Nectar = Toy.NectarJar.Nectar
    local NectarTypes = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("NectarTypes"))

    if a2 and a2.Type then
        local v3 = NectarTypes.GetType(a2.Type)

        if not v3 then
            print("ERROR no nectar type " .. a2.Type)
        end

        local NectarIcon = Toy.Screen.SurfaceGui.NectarIcon
        NectarIcon.Image = v3.Icon
        NectarIcon.ImageColor3 = v3.Color
        local Nectar_2 = Toy.NectarJar.Nectar
        Nectar_2.Color = v3.Color

        if a4 then
            v3 = Toy.Platform.Position + Vector3.new(0, 3, 0)
            local Position = Toy.NectarJar.Lid.Handle.Position

            require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").ScreenParticles).DrawNectar(a2.Type, v3, a2.Time, Position)
        end

        v1 = a2.Time / 86400
        local Value = Nectar_2.ParamsMin.Size.Value
        local Value_2 = Nectar_2.ParamsMin.Position.Value
        local Value_3 = Nectar_2.ParamsMax.Size.Value
        local Value_4 = Nectar_2.ParamsMax.Position.Value
        local v4 = Value:Lerp(Value_3, v1)
        local v5 = Value_2:Lerp(Value_4, v1)

        if not a3 then
            Nectar_2.Size = v4
            Nectar_2.Position = v5
        else
            player(Nectar_2, v5, v4, 2)
        end

        u1[a1].LastSize = v4
        u1[a1].LastPos = v5
        u1[a1].PotData = a2

        return
    end

    local Value_5 = Nectar.ParamsEmpty.Size.Value
    local Value_6 = Nectar.ParamsEmpty.Position.Value

    if v2.LastSize then
        player(Nectar, Value_6, Value_5, 1)
    end

    v1 = if not v2.PotData then
        NectarTypes.GetRandomType()
    else
        if not v2.PotData.Type then
            NectarTypes.GetRandomType()
        else
            NectarTypes.GetType(v2.PotData.Type)
    local NectarIcon_2 = Toy.Screen.SurfaceGui.NectarIcon
    NectarIcon_2.Image = v1.Icon
    NectarIcon_2.ImageColor3 = v1.Color
    Nectar.Color = v1.Color
    v2.LastSize = Value_5
    v2.LastPos = Value_6
    v2.PotData = a2
end

function u0.Init() -- Line: 95; upvalues: u1 (ref), u0 (val)
    local v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache")):Get()
    u1 = {["30Zone"] = {Toy = game.Workspace.Toys:FindFirstChild("Nectar Pot")}}
    local NectarPots = v1 and v1.MiscInfo and v1.MiscInfo.NectarPots or {}

    for k, v in pairs(u1) do
        u0.InitAppearance(k, NectarPots[k], false)
    end

    local Events = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))
    Events.ClientListen(
        "NectarPotStore",
        function(a1, a2) -- Line: 108; upvalues: u0 (upval)
            u0.InitAppearance(a1, a2, true, true)
        end
    )

    Events.ClientListen(
        "NectarPotClaim",
        function(a1, a2) -- Line: 112; upvalues: u0 (upval)
            u0.InitAppearance(a1, nil, true)
        end
    )

    require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("LocalNectarCondenser")).Init()
end

function u0.CloseGui() -- Line: 118; upvalues: u22 (ref), u23 (ref)
    if not u22 or not u22.Visible then
        return
    end

    u22.Visible = false
    u22.Parent = script
    u23 = nil

    if game:GetService("UserInputService").GamepadEnabled then
        (game:GetService("ContextActionService")):UnbindAction("NectarPotGamepadCloseButton")

        local GuiService = game:GetService("GuiService")
        GuiService:RemoveSelectionGroup("NectarPotSelection")

        GuiService.GuiNavigationEnabled = false
        GuiService.SelectedObject = nil
    end

    local CameraTools = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("CameraTools"))
    CameraTools.EnablePlayerMovement()
    CameraTools.DisableBlur("NectarPot")
    require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").GamepadUtil).EnableYMenuSelect()
end

function u0.UpdateButtonVisuals() -- Line: 141; upvalues: u24 (val)
    if require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache")):Get() then
        local v1, v2, v3
        local TimeString = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("TimeString"))

        for k, v in pairs(u24) do
            v1 = k .. " Nectar"
            v2 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").TileDisplay.BuffTile).GetBuffTile(v1)

            if not v2 then
                v3 = 0
            else
                v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("OsTime"))()
                v3 = v2.TimerStart + v2.TimerDur - v1
            end

            if not (v3 < 30) then
                v.Shade.Visible = false
                v2 = TimeString(v3, true)
                v.TextTime.Text = v2
                v.Selectable = true
            else
                v.Shade.Visible = true
                v.TextTime.Text = "Empty"
                v.Selectable = false
            end
        end
    end
end

function u0.OpenGui(a1) -- Line: 168; upvalues: u0 (val), u22 (ref), u23 (ref)
    u0.InitGui()

    if not u22.Visible then
        u23 = a1
        u22.Parent = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("ScreenInfo")).GetScreenGui():FindFirstChild("MiscPopUpFrame", true)
        u22.Visible = true

        if game:GetService("UserInputService").GamepadEnabled then
            local ContextActionService = game:GetService("ContextActionService")
            local ButtonB = Enum.KeyCode.ButtonB

            ContextActionService:BindAction(
                "NectarPotGamepadCloseButton",
                function(a1, a2, a3) -- Line: 176; upvalues: u22 (upval), u0 (upval)
                    if a2 ~= Enum.UserInputState.Begin or not u22.Visible then
                        return Enum.ContextActionResult.Pass
                    end

                    u0.CloseGui()
                end,
                false,
                ButtonB
            )
        end

        local CameraTools = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("CameraTools"))
        CameraTools.DisablePlayerMovement()

        CameraTools.EnableBlur(
            "NectarPot",
            function() -- Line: 189; upvalues: u0 (upval)
                u0.CloseGui()
            end
        )

        require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").GamepadUtil).DisableYMenuSelect()
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache")):Update()
        u0.UpdateButtonVisuals()

        task.spawn(function() -- Line: 196; upvalues: u23 (upval), u0 (upval)
            while u23 do
                wait(1)

                if not u23 then
                    return
                end

                u0.UpdateButtonVisuals()
            end
        end)
    end
end

function u0.StoreNectarType(a1) -- Line: 208; upvalues: u23 (ref), u0 (val)
    local v1

    if not u23
        or not require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache")):Get() then
        return
    end

    local v2 = a1 .. " Nectar"
    local v3 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").TileDisplay.BuffTile).GetBuffTile(v2)

    if not v3 then
        v1 = 0
    else
        local v4 = require(((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("OsTime")))()
        v1 = v3.TimerStart + v3.TimerDur - v4
    end

    if v1 <= 30
        or not (require(((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui")).QuestionBox)).Ask("Store your " .. v2 .. " in the Pot for 5 Tickets?", true) then
        return
    end

    require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events")).ClientCall("NectarPotStore", u23, a1)
    u0.CloseGui()
end

function u0.InitGui() -- Line: 234; upvalues: u21 (ref), u22 (ref), u0 (val), u24 (val)
    if not u21 then
        local v1
        u21 = true
        local ScreenInfo = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("ScreenInfo"))

        ScreenInfo.GetScreenGui()

        local NectarPotGui = script.NectarPotGui
        NectarPotGui.Visible = true

        ScreenInfo.ResizeGui(NectarPotGui)

        NectarPotGui.Visible = false
        u22 = NectarPotGui

        NectarPotGui.CloseButton.MouseButton1Click:connect(function() -- Line: 245; upvalues: u0 (upval)
            u0.CloseGui()
        end)

        local v2 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("NectarTypes"))
        local MainScreen = NectarPotGui:WaitForChild("MainScreen")

        for k, v in pairs(v2.GetTypes()) do
            v1 = MainScreen:WaitForChild(k .. "Button")
            u24[k] = v1

            v1.MouseButton1Click:Connect(function() -- Line: 254; upvalues: u0 (upval), k (val)
                u0.StoreNectarType(k)
            end)
        end
    end
end

return u0