--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Systems.LocalNectarCondenser
-- Decompile time: 3.76 ms

local u0 = {NECTAR_COST = 43200, USE_COOLDOWN = 5}
local u3 = nil
local u4 = nil
local u5 = {}
u5.Refreshing = Color3.fromRGB(42, 193, 90)
u5.Motivating = Color3.fromRGB(165, 60, 240)
u5.Invigorating = Color3.fromRGB(240, 60, 60)
u5.Satisfying = Color3.fromRGB(228, 137, 240)
u5.Comforting = Color3.fromRGB(93, 157, 240)

function u0.SetModelToNectarType(a1, a2) -- Line: 14; upvalues: u5 (val)
    local v1 = game.Workspace.Toys:FindFirstChild("Nectar Condenser")

    if not v1 then
        return
    end

    local v2 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("NectarTypes")).GetType(a1)

    if v2 then
        local FluidModel = v1:FindFirstChild("FluidModel", true)

        if FluidModel then
            FluidModel.Color = u5[a1]
        end

        local NectarIcon = v1:FindFirstChild("NectarIcon", true)

        if NectarIcon then
            NectarIcon.ImageColor3 = v2.Color
            NectarIcon.Image = v2.Icon
        end

        if a2 then
            local v3 = v1.Platform.Position + Vector3.new(0, 3, 0)
            local WorldPosition = (v1:FindFirstChild("NectarPos", true)).WorldPosition

            require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").ScreenParticles).DrawNectar(a1, v3, 43200, WorldPosition)
        end
    end
end

function u0.Init() -- Line: 39; upvalues: u0 (val)
    local v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache")):Get()

    if v1 and v1.MiscInfo then
        local LastNectarCondenserType = v1.MiscInfo.LastNectarCondenserType

        if not LastNectarCondenserType then
            return
        end

        u0.SetModelToNectarType(LastNectarCondenserType, false)
    end
end

function u0.OpenGui() -- Line: 51; upvalues: u3 (ref), u4 (ref), u0 (val)
    if not u3 then
        local v1
        u3 = script.NectarCondenserGui:Clone()
        local ScreenInfo = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("ScreenInfo"))

        ScreenInfo.ResizeGui(u3)

        u3.Parent = ScreenInfo.GetScreenGui():FindFirstChild("MiscPopUpFrame", true)
        u4 = {}
        local ClientStatCache = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache"))

        for k, v in pairs((require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("NectarTypes"))).GetTypes()) do
            v1 = u3:FindFirstChild(k .. "Button", true)
            u4[k] = v1
            v1.Visible = false

            v1.MouseButton1Click:Connect(function() -- Line: 65; upvalues: k (val), ClientStatCache (val), u0 (upval)
                local v1 = k .. "Vial"
                local v2 = ClientStatCache:Get()

                if not v2 then
                    return
                end

                local Eggs = v2.Eggs or {}

                if not ((Eggs[v1] or 0) >= 10) then
                    u0.CondenseNectarType(k)
                    return
                end

                local v3 = "You already have 10 or more " .. k .. " Vials"
                require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").MessagePromptBox).Show(v3)
            end)
        end

        u3.CloseButton.MouseButton1Click:connect(function() -- Line: 82; upvalues: u0 (upval)
            u0.CloseGui()
        end)

        local UserInputService = game:GetService("UserInputService")

        if UserInputService.GamepadEnabled then
            local ContextActionService = game:GetService("ContextActionService")
            local ButtonB = Enum.KeyCode.ButtonB

            ContextActionService:BindAction(
                "NectarCondenserGamepadCloseButton",
                function(a1, a2, a3) -- Line: 88; upvalues: u3 (upval), u0 (upval)
                    if a2 ~= Enum.UserInputState.Begin or not u3 then
                        return Enum.ContextActionResult.Pass
                    end

                    u0.CloseGui()
                end,
                false,
                ButtonB
            )

            if require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Config")):WaitForChild("TestingConsts")).GAMEPAD
                or not UserInputService.MouseEnabled then
                game.GamepadService:DisableGamepadCursor()

                local GuiService = game:GetService("GuiService")
                GuiService.GuiNavigationEnabled = true

                GuiService:AddSelectionParent("NectarCondenserSelection", u3)

                u3.SelectionGroup = true
                GuiService:Select(u3)
            end
        end

        local CameraTools = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("CameraTools"))
        CameraTools.DisablePlayerMovement()

        CameraTools.EnableBlur(
            "NectarCondenser",
            function() -- Line: 109; upvalues: u0 (upval)
                u0.CloseGui()
            end
        )

        require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").GamepadUtil).DisableYMenuSelect()
        ClientStatCache:Update()
        u0.UpdateButtonVisuals()

        task.spawn(function() -- Line: 116; upvalues: u3 (upval), u0 (upval)
            while u3 do
                wait(1)

                if not u3 then
                    return
                end

                u0.UpdateButtonVisuals()
            end
        end)
    end
end

function u0.UpdateButtonVisuals() -- Line: 128; upvalues: u4 (ref)
    local v1, v2, v3

    if not u4
        or not require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache")):Get() then
        return
    end

    local TimeString = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("TimeString"))
    require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("NectarTypes")).GetTypes()

    for k, v in pairs(u4) do
        v.Visible = true
        v1 = k .. " Nectar"
        v2 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").TileDisplay.BuffTile).GetBuffTile(v1)

        if not v2 then
            v3 = 0
        else
            v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("OsTime"))()
            v3 = v2.TimerStart + v2.TimerDur - v1
        end

        v2 = TimeString(v3, true)
        v.TextTime.Text = v2

        if not (v3 < 43200) then
            v.Shade.Visible = false
            v.Selectable = true
        else
            v.Shade.Visible = true
            v.Selectable = false

            if v3 < 1 then
                v.TextTime.Text = "Empty"
            end
        end
    end
end

function u0.CloseGui() -- Line: 163; upvalues: u3 (ref), u4 (ref)
    if u3 then
        u3:Destroy()

        u3 = nil
        u4 = nil
        local CameraTools = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("CameraTools"))

        CameraTools.EnablePlayerMovement()
        CameraTools.DisableBlur("NectarCondenser")
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").GamepadUtil).EnableYMenuSelect()
    end
end

function u0.ToggleGui() -- Line: 175; upvalues: u3 (ref), u0 (val)
    if u3 then
        u0.CloseGui()
        return
    end

    u0.OpenGui()
end

function u0.CondenseNectarType(a1) -- Line: 183; upvalues: u0 (val)
    local v1
    local v2 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache")):Get()

    if not v2
        or not require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("NectarTypes")).GetType(a1) then
        return
    end

    local v3 = a1 .. " Nectar"
    local v4 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").TileDisplay.BuffTile).GetBuffTile(v3)

    if not v4 then
        v1 = 0
    else
        local v5 = require(((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("OsTime")))()
        v1 = v4.TimerStart + v4.TimerDur - v5
    end

    if v1 < 43200 then
        return
    end

    local MiscInfo = v2.MiscInfo or {}
    v2.MiscInfo = MiscInfo
    v2.MiscInfo.LastNectarCondenserType = a1

    u0.SetModelToNectarType(a1, true)

    if not (require(((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui")).QuestionBox)).Ask("Convert 12 hours of " .. v3 .. " into a " .. a1 .. " Vial?", true) then
        return
    end

    require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events")).ClientCall("NectarCondenser", a1)
    u0.CloseGui()
end

return u0