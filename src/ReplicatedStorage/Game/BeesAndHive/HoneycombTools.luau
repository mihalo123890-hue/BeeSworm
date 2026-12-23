--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.BeesAndHive.HoneycombTools
-- Decompile time: 15.35 ms

local u0 = {}
local ClientStatCache = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache"))
local HCCellTypes = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("HCCellTypes"))

require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Utils")):WaitForChild("CellTools"))

local Events = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))
local EggTypes = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("EggTypes"))

HCCellTypes:NameToID("Empty")

local IsHiveHub = require(game.ReplicatedFirst.PlaceInfo).IsHiveHub
local HiveSlotId = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("HiveSlotId"))

function u0.GetUnlockedCellCount() -- Line: 10
    return 25
end

function u0.GetSizeX() -- Line: 13
    return 5
end

local function getCellMaxY(a1) -- Line: 16; upvalues: u0 (val), ClientStatCache (val)
    local v1 = 10
    local v2 = a1 or u0.GetLocalPlayerHoneycomb()
    local Cells = v2 and v2:FindFirstChild("Cells")

    if Cells then
        for i, v in ipairs(Cells:GetChildren()) do
            v2 = tonumber((string.match(v.Name, "^C%d+,(%d+)$")))

            if v2 and v1 < v2 then
                v1 = v2
            end
        end
    end

    local v3 = nil

    if game:GetService("RunService"):IsClient() then
        local success, err = pcall(function() -- Line: 30; upvalues: ClientStatCache (upval)
            return ClientStatCache:Get()
        end)

        if success then
            v3 = err
        end
    end

    local v4 = v3 and tonumber(v3.UnlockedCells)

    if v4 then
        v1 = math.max(v1, (math.ceil((math.max(25, v4)) / (u0.GetSizeX()))))
    end

    return v1
end

function u0.GetSizeY(a1) -- Line: 43; upvalues: getCellMaxY (val)
    return (getCellMaxY(a1))
end

function u0.GetSlotIndex(a1, a2) -- Line: 46; upvalues: HiveSlotId (val)
    return HiveSlotId.GetSlotIndex(a1, a2)
end

function u0.GetFlyingEntityID(a1, a2, a3) -- Line: 49; upvalues: HiveSlotId (val)
    return HiveSlotId.GetFlyingEntityID(a1, a2, a3)
end

function u0.FlyingEntityIDToCell(a1, a2) -- Line: 52; upvalues: HiveSlotId (val)
    return HiveSlotId.FlyingEntityIDToCell(a1, a2)
end

function u0.GetLocalPlayerHoneycomb() -- Line: 55
    local LocalPlayer = game:GetService("Players").LocalPlayer

    if LocalPlayer == nil then
        return nil
    end

    local Honeycomb = LocalPlayer:FindFirstChild("Honeycomb")

    if Honeycomb == nil then
        return nil
    end

    return Honeycomb.Value
end

function u0.PartToCellModel(a1, a2) -- Line: 68; upvalues: u0 (val)
    local v1 = a2 or u0.GetLocalPlayerHoneycomb()

    if not v1 or a1 == nil then
        return nil
    end

    local Parent = a1.Parent

    if Parent == nil then
        return nil
    end

    local Parent_2 = Parent.Parent

    if Parent_2 == nil or Parent_2 ~= v1.Cells or Parent.CellLocked.Value then
        return nil
    end

    return Parent
end

function u0.GetLocalPlayerCell(a1, a2) -- Line: 97; upvalues: u0 (val), ClientStatCache (val)
    local v1 = u0.GetLocalPlayerHoneycomb()

    if v1 == nil then
        return nil
    end

    local v2 = ClientStatCache:Get("Honeycomb")
    game.Workspace:WaitForChild("Bees")

    local v3 = v1.Cells:FindFirstChild("C" .. a1 .. "," .. a2 .. "")

    if v3 == nil then
        return nil
    end

    v1 = v2["x" .. a1]

    if v1 ~= nil then
        v1 = v1["y" .. a2]
    end

    return {
        Body = v3,
        Type = if v1 then v1.Type .. "Bee" else "Empty",
        File = v1,
        X = a1,
        Y = a2,
        Locked = v3.CellLocked.Value,
    }
end

function u0.ForEachLocalCell(a1, a2) -- Line: 122; upvalues: u0 (val), ClientStatCache (val)
    local v1 = u0.GetLocalPlayerHoneycomb()

    if v1 == nil then
        return
    end

    local v2 = ClientStatCache:Get("Honeycomb")

    if v2 then
        local v3, v4
        local v5, v6 = a1, a2

        for i = 1, 5 do
            for j = 1, (u0.GetSizeY(v1)) do
                v3 = v1.Cells:FindFirstChild("C" .. i .. "," .. j .. "")

                if v3 == nil then
                    return nil
                end

                v4 = v2["x" .. i]

                if v4 ~= nil then
                    v4 = v4["y" .. j]
                end

                v5({
                    Body = v3,
                    Type = if v4 then v4.Type .. "Bee" else "Empty",
                    File = v4,
                    X = i,
                    Y = j,
                    Locked = v3.CellLocked.Value,
                })

                if v6 and v6.Break then
                    return
                end
            end
        end
    end
end

function u0.RevertLocalHiveAppearance() -- Line: 156; upvalues: u0 (val), HCCellTypes (val)
    u0.ForEachLocalCell(function(a1) -- Line: 158; upvalues: HCCellTypes (upval)
        if not a1.Locked then
            local Value = a1.Body.CellType.Value
            a1.Body.Backplate.Material = "Plastic"
            a1.Body.Backplate.Transparency = HCCellTypes:GetTransparency(Value)
            a1.Body.Backplate.Color = HCCellTypes:GetColor(Value)
        end
    end)
end

function u0.BuildEditor(a1, a2)
    -- Line: 168
    -- upvalues: u0 (val), EggTypes (val), ClientStatCache (val), HCCellTypes (val), Events (val)
    local u17, u82
    local u4 = u0.GetLocalPlayerHoneycomb()
    local u8 = EggTypes.Get(a1)

    if not u8 then
        u17 = false
    else
        u17 = true

        if u8.TrueEgg ~= true then
            u17 = true

            if u8.Transform ~= true then
                u17 = true

                if u8.TreatValue == nil then
                    u17 = true

                    if u8.WaxEffect == nil then
                        u17 = false
                    end
                end
            end
        end
    end

    local v1 = ClientStatCache:Get() or {}
    local Honeycomb = v1.Honeycomb

    if not Honeycomb then
        Honeycomb = {}
    end

    local u32 = game.Workspace:WaitForChild("Bees")

    local function planterData(a1, a2) -- Line: 181; upvalues: u4 (val), Honeycomb (val)
        local v1 = u4.Cells:FindFirstChild("C" .. a1 .. "," .. a2 .. "")

        if v1 == nil then
            return nil
        end

        local v2 = Honeycomb["x" .. a1]

        if v2 ~= nil then
            v2 = v2["y" .. a2]
        end

        return {
            Body = v1,
            Type = if v2 then v2.Type .. "Bee" else "Empty",
            X = a1,
            Y = a2,
            Locked = v1.CellLocked.Value,
        }
    end

    local function descriptionText(a1, a2) -- Line: 199; upvalues: planterData (val)
        local v1 = {}
        local v2 = planterData(a1 + 0, a2 + 1)

        if v2 ~= nil then
            table.insert(v1, v2)
        end

        v2 = planterData(a1 + 0, a2 + -1)

        if v2 ~= nil then
            table.insert(v1, v2)
        end

        v2 = planterData(a1 + -1, a2 + 0)

        if v2 ~= nil then
            table.insert(v1, v2)
        end

        v2 = planterData(a1 + 1, a2 + 0)

        if v2 ~= nil then
            table.insert(v1, v2)
        end

        v2 = if (a1 - 1) % 2 ~= 1 then -1 else 1
        local v3 = planterData(a1 + -1, a2 + v2)

        if v3 ~= nil then
            table.insert(v1, v3)
        end

        v3 = planterData(a1 + 1, a2 + v2)

        if v3 ~= nil then
            table.insert(v1, v3)
        end

        return v1
    end

    if u8.Transform or u8.TreatValue then
        function u82(a1, a2, a3) -- Line: 231; upvalues: u8 (val)
            if not u8.ValidBees then
                return a1 ~= "Empty"
            end

            for i, v in ipairs(u8.ValidBees) do
                if v .. "Bee" == a1 then
                    return true
                end
            end

            return false
        end
    elseif not u8.WaxEffect then
        u82 = u8.TrueEgg
            and function(a1, a2, a3) -- Line: 254; upvalues: descriptionText (val)
                if a1 ~= "Empty" or a3 == 1 then
                    return true
                end

                for i, v in ipairs((descriptionText(a2, a3))) do
                    if v.Type ~= "Empty" then
                        return true
                    end
                end

                return false
            end
            or function(a1, a2, a3) -- Line: 269; upvalues: descriptionText (val)
                if a1 ~= "Empty" then
                    return false
                end

                if a3 == 1 then
                    return true
                end

                for i, v in ipairs((descriptionText(a2, a3))) do
                    if v.Type ~= "Empty" then
                        return true
                    end
                end

                return false
            end
    else
        local BeeStats = require(((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeStats")))

        function u82(a1, a2, a3) -- Line: 246; upvalues: Honeycomb (val), BeeStats (val)
            if a1 == "Empty" then
                return false
            end

            return BeeStats.GetBeequip((require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("HoneycombFileTools")).GetBeeFile(Honeycomb, a2, a3)))
                ~= nil
        end
    end

    if u8.RestrictedBeeTypes then
        local u81 = u82

        function u82(a1, a2, a3) -- Line: 291; upvalues: u81 (val), u8 (val), Honeycomb (val)
            local v1

            if not u81(a1, a2, a3) then
                return false
            end

            local v2, v3, v4 = a1, a2, a3

            for i, v in ipairs(u8.RestrictedBeeTypes) do
                if v2 == v .. "Bee" then
                    if not u8.RestrictOnlyIfGifted then
                        return false
                    end

                    v1 = Honeycomb["x" .. v3] and Honeycomb["x" .. v3]["y" .. v4]

                    if v1 and v1.Traits then
                        for i2, i3 in ipairs(v1.Traits) do
                            if i3 == "Gifted" then
                                return false
                            end
                        end
                    end
                end
            end

            return true
        end
    end

    local u87 = {DragStartTime = 0}
    local u89 = nil
    local u90 = nil
    local u91 = nil
    local u92 = nil
    local u93 = true

    function u87.EggDragStart(a1)
        -- Line: 321
        -- upvalues: u87 (val), u8 (val), u17 (val), u4 (val), u0 (upval), planterData (val), u82 (ref)
        u87.DragStartTime = os.clock()

        if u8.PlayerActive then
            local v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").PlayerActivesGui).GetActive()

            if not v1 then
                return
            end

            v1:Highlight()

            return
        end

        if u17 and not u8.Unhatchable then
            local v2

            if u4 == nil then
                return
            end

            for i = 1, 5 do
                for j = 1, (u0.GetSizeY(u4)) do
                    v2 = planterData(i, j)

                    if not v2.Locked and u82(v2.Type, i, j) then
                        v2.Body.Backplate.Transparency = 0
                        v2.Body.Backplate.Material = "Neon"
                        v2.Body.Backplate.Color = BrickColor.Green().Color
                    end
                end
            end
        end
    end

    local PAGuiGrid = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").PlayerActivesGui.PAGuiGrid)

    function u87.EggDragUpdate()
        -- Line: 346
        -- upvalues: a2 (val), u93 (ref), PAGuiGrid (val), u8 (val), u90 (ref), u89 (ref), u91 (ref), u92 (ref)
        -- upvalues: u17 (val), u4 (val), u32 (val), u0 (upval), u82 (ref)
        local Mouse = game:GetService("Players").LocalPlayer:GetMouse()

        if Mouse == nil then
            return
        end

        local X = Mouse.X
        local Y = Mouse.Y
        local AbsolutePosition = a2.AbsolutePosition
        local v1 = AbsolutePosition + a2.AbsoluteSize
        u93 = if not (AbsolutePosition.X < X) then
            false
        else
            if not (X < v1.X) then
                false
            else
                if not (AbsolutePosition.Y < Y) then false else Y < v1.Y
        local v2 = PAGuiGrid.GetActive()

        if v2 then
            v1 = v2:CheckDepositSlot(u8.PlayerActive, Mouse.X, Mouse.Y)
            v2:GetBoundingBox()

            if v1 then
                u90 = v1

                if u89 then
                    u89.Body.Backplate.Transparency = u91
                    u89.Body.Backplate.Color = u92
                end

                u89 = nil

                return
            end
        end

        u90 = nil

        if not u17 then
            if u89 then
                u89.Body.Backplate.Transparency = u91
                u89.Body.Backplate.Color = u92
                u89 = nil
            end

            return
        end

        if u4 == nil then
            return
        end

        Mouse.TargetFilter = u32
        local Target = Mouse.Target
        local v3 = u0.PartToCellModel(Target, u4)

        if u89 ~= nil and v3 ~= u89.Body and u89 then
            u89.Body.Backplate.Transparency = u91
            u89.Body.Backplate.Color = u92
        end

        if v3 == nil then
            u89 = nil
            return
        end

        if u89 ~= nil and u89.Body == v3 then
            return
        end

        u91 = v3.Backplate.Transparency
        u92 = v3.Backplate.Color
        local Value = v3.CellX.Value
        local Value_2 = v3.CellY.Value
        local Value_3 = v3.CellType.Value
        local v4 = false

        if not u82(Value_3, Value, Value_2) then
            v3.Backplate.Color = BrickColor.Red().Color
        else
            v3.Backplate.Color = BrickColor.White().Color
            v4 = true
        end

        v3.Backplate.Transparency = 0
        u89 = {
            Body = v3,
            Type = Value_3,
            X = Value,
            Y = Value_2,
            Eligable = v4,
        }
    end

    function u87.ConstructCell(a1, a2, a3, a4)
        -- Line: 422
        -- upvalues: EggTypes (upval), ClientStatCache (upval), HCCellTypes (upval), Events (upval), Honeycomb (val)
        -- upvalues: u0 (upval)
        local AutoJelly, BeeType_2, BeequipFile, DisplayName, DisplayName_2, MAX_WAXES, PluralDisplayName, StatTools,
            TypeDef, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18
        local v19 = EggTypes.Get(a1)

        if not v19 then
            return nil
        end

        if v19.TrueEgg ~= true
            and v19.Transform ~= true
            and v19.TreatValue == nil
            and v19.WaxEffect == nil then
            return nil, false
        end

        local v20 = ClientStatCache:Get()
        local v21 = v20.Eggs[a1] or 0
        local v22 = false

        if not v19.TreatValue then
            v17 = 1
            v2, v13, v16, v1 = a2, a3, a4, a1

            if v19.WaxEffect then
                v17 = 0
                v18 = u0.GetLocalPlayerCell(v2, v13)

                if v18 and v18.File then
                    DisplayName = nil
                    v4 = nil
                    MAX_WAXES = nil
                    v6 = nil
                    v7 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeStats")).GetBeequip(v18.File)

                    if v7 then
                        BeequipFile = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Beequips").BeequipFile)
                        setmetatable(v7, BeequipFile)

                        TypeDef = v7:GetTypeDef()

                        if TypeDef then
                            DisplayName = TypeDef.DisplayName
                            v4 = v7:GetWaxHistory() or {}
                            MAX_WAXES = BeequipFile.MAX_WAXES
                            v6 = "Beequip"
                        end
                    end

                    if DisplayName then
                        DisplayName_2 = v19.DisplayName
                        v8 = tostring(v18.File.Type)
                        v9 = "Use the "
                            .. DisplayName_2
                                .. " on " .. v8 .. " Bee's " .. (tostring(DisplayName)) .. "?"
                        v10 = math.max(0, MAX_WAXES - #v4)
                        v11 = math.max(1, (math.floor((tonumber(v19.WaxQuantityMax)) or 1)))
                        v12 = if not v19.RemovesWaxes then
                            math.min(v21, v10, v11)
                        else
                            math.min(v21, 1)

                        if not (v12 > 0) then
                            if v12 > 0 then
                                v17 = if not require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").QuestionBox).Ask(v9) then
                                    0
                                else
                                    1
                            end
                        elseif v19.WaxQuantityMax then
                            PluralDisplayName = v19.PluralDisplayName or DisplayName_2 .. "es"
                            v10 = "How many "
                                .. PluralDisplayName
                                    .. " will you use on "
                                        .. v8 .. " Bee's " .. (tostring(DisplayName)) .. "?"
                            v14 = "  Max (" .. (tostring(v12)) .. ")  "
                            v15 = "Use all " .. (tostring(v12)) .. " " .. PluralDisplayName .. "?"
                            v17 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").QuantityBox).Ask(v10, v12, v14, false, v12, v15)
                                or 0

                            if v17 > 0 and v19.BulkWaxDestroyWarning then
                                v15 = "Use "
                                    .. (tostring(v17))
                                        .. " "
                                            .. PluralDisplayName
                                                .. "? Each failed Caustic Wax will destroy the "
                                                    .. v6 .. ", and bulk use stops immediately if that happens."

                                if not require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").QuestionBox).Ask(v15, true) then
                                    v17 = 0
                                end
                            end
                        elseif v12 > 0 then
                            v17 = if not require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").QuestionBox).Ask(v9) then
                                0
                            else
                                1
                        end
                    end
                end
            end

            v18 = nil

            if not v19.TrueEgg and not v19.Transform then
                v3, v4, v5, v6, v7, v8 = Events.ClientCall("ConstructHiveCellFromEgg", v2, v13, v1, v17, v22, v18)

                if v4 then
                    ClientStatCache:Set(
                        {"Eggs", v1},
                        v3
                    )

                    ClientStatCache:Set("DiscoveredBees", v6)
                    ClientStatCache:Set("Honeycomb", v5)

                    ClientStatCache:Set(
                        {"Totals", "EggUses"},
                        v7
                    )

                    if v8 then
                        ClientStatCache:Set("Beequips", v8)

                        v18 = ClientStatCache:Get()
                        require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Beequips")).InitializePlayerStatClasses(v18)
                        require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Beequips").BeequipHiveView).Update(true, false)
                        require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").BeequipMenus.BeequipMenuManager).UpdateAll()
                        require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").BeeInspector).UpdateStatBoxToActiveSlot()
                    end

                    require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").EggMenu).UpdateEggType(v1)
                    require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").PlayerActivesGui).UpdateEggTypeCount(v1)
                    require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("WorldAndToys")):WaitForChild("GateManager")).UpdateGateColors()
                    require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").QuestMenu).Update()
                end

                return v3, v4
            end

            StatTools = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("StatTools"))
            v4 = "Hatch " .. v19.DisplayName .. "?"

            if v16.Type then
                BeeType_2 = HCCellTypes:GetBeeType(v16.Type)

                if BeeType_2 then
                    v4 = (if v19.CellType ~= "Empty" then "Transform " else "Remove ")
                        .. BeeType_2 .. " Bee?"
                end
            end

            v5 = false
            AutoJelly = v19.AutoJelly
                and (StatTools.GetSetting(v20, "RollToEpic")
                    or StatTools.GetSetting(v20, "RollToLegendary")
                        or StatTools.GetSetting(v20, "RollToGifted")
                            or StatTools.GetSetting(v20, "RollToMythic")
                                or StatTools.GetSetting(v20, "RollToMutation"))

            if AutoJelly then
                v5 = if not StatTools.GetSetting(v20, "RollToMythic") then
                    v5
                else
                    if StatTools.GetSetting(v20, "RollToGifted") then
                        true
                    else
                        if not StatTools.GetSetting(v20, "RollToMutation") then v5 else true
                v17 = v21
                v4 = v4 .. " (Auto-Jelly is ON)"
            end

            if not require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").QuestionBox).Ask(v4) then
                return v21, false
            end

            if StatTools.CheckIfRoboBearChallengeIsActive(v20)
                and not require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").QuestionBox).Ask("⚠️ Hatching or transforming a bee will end your Robo Bear Challenge. Continue?⚠️", true) then
                return v21, false
            end

            if AutoJelly
                and v19.Name == "StarJelly"
                and not require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").QuestionBox).Ask("⚠️You are about to Auto-Jelly using Star Jellies. Continue?⚠️", true) then
                return v21, false
            end

            if v5
                and not require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").QuestionBox).Ask("⚠️The Auto-Jelly settings you have selected are extremely rare. Continue?⚠️", true) then
                return v21, false
            end

            if v19.RarityChoice and v19.RarityChoice == "Mythic" then
                v18 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").ChooseAMythicGui).Open()
            end

            v3, v4, v5, v6, v7, v8 = Events.ClientCall("ConstructHiveCellFromEgg", v2, v13, v1, v17, v22, v18)

            if v4 then
                ClientStatCache:Set(
                    {"Eggs", v1},
                    v3
                )

                ClientStatCache:Set("DiscoveredBees", v6)
                ClientStatCache:Set("Honeycomb", v5)

                ClientStatCache:Set(
                    {"Totals", "EggUses"},
                    v7
                )

                if v8 then
                    ClientStatCache:Set("Beequips", v8)

                    v18 = ClientStatCache:Get()
                    require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Beequips")).InitializePlayerStatClasses(v18)
                    require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Beequips").BeequipHiveView).Update(true, false)
                    require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").BeequipMenus.BeequipMenuManager).UpdateAll()
                    require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").BeeInspector).UpdateStatBoxToActiveSlot()
                end

                require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").EggMenu).UpdateEggType(v1)
                require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").PlayerActivesGui).UpdateEggTypeCount(v1)
                require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("WorldAndToys")):WaitForChild("GateManager")).UpdateGateColors()
                require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").QuestMenu).Update()
            end

            return v3, v4
        end

        local BeeType = HCCellTypes:GetBeeType(a4.Type)

        if v19.AlwaysUse1 then
            v3 = "Give " .. v19.DisplayName .. " to " .. BeeType .. " Bee?"
            v17 = if not require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").QuestionBox).Ask(v3) then
                0
            else
                1
            v1, v2, v13, v16 = a1, a2, a3, a4
        elseif v21 ~= 1 then
            v3 = "How many " .. v19.PluralDisplayName .. " will you feed to " .. BeeType .. " Bee?"
            v4 = nil
            v5 = nil
            v6, v7 = Events.ClientCall("GetBondToLevel", a2, a3)
            v8 = not v6 or v6 <= 0
            v9 = false
            local TreatValue = v19.TreatValue
            v10 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeTypes")):Get(BeeType)

            if v10
                and v10.Tastes
                and v10.Tastes.Treats
                and v10.Tastes.Treats.Likes then
                for i, v in ipairs(v10.Tastes.Treats.Likes) do
                    if v == a1 then
                        v9 = true
                        break
                    end
                end
            end

            v10 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("HoneycombFileTools")).GetBeeFile(Honeycomb, a2, a3)
            v11 = if v9 then
                v9
            else
                if not v19.TraitRates then
                    v9
                else
                    if not v19.TraitRates.Gifted then
                        v9
                    else
                        if not (v19.TraitRates.Gifted < 1) then v9 else true

            if v11
                and require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeStats")).HasTrait(v10, "Gifted") then
                v11 = false
            end

            v12 = v10 and tonumber(v10.RadioactiveUntil) or 0
            v10 = false

            if a1 == "Bitterberry" then
                v10 = os.time() < v12
            end

            v12 = if not v10 then if not v11 then nil else "Gifted" else "Mutated"

            if not v8 then
                local TreatValue_2 = v19.TreatValue

                if v9 then
                    TreatValue_2 = TreatValue_2 * 2
                end

                v4 = math.ceil(v6 / (TreatValue_2 * v7))

                if not (v21 < v4) then
                    v5 = "  Lvl Up (" .. v4 .. ")  "
                else
                    v8 = true
                end
            end

            if v8 then
                v5 = "  All (" .. v21 .. ")  "
                v4 = v21
            end

            repeat
                v14, v15 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").QuantityBox).Ask(v3, v4, v5, v12 ~= nil, v21, nil, v12)
                v17 = v14
                v22 = v15

                if not v22 then
                    break
                end

                v9 = if v22 ~= "Mutated" then "gifted" else "mutated"
                v8 = not (v17 ~= 1)
                    and "⚠️ Feeding until "
                        .. v9 .. " is not guaranteed to work and may use ALL your treats. Continue? ⚠️"
                    or "⚠️ Feeding until "
                        .. v9
                            .. " is not guaranteed to work and may use all "
                                .. (require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("NumberCommas"))(v17))
                                    .. " treats. Continue? ⚠️"
            until require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").QuestionBox).Ask(v8, true)

            if not v17 then
                v17 = 0
            end
        else
            v3 = "Give " .. v19.DisplayName .. " to " .. BeeType .. " Bee?"
            v17 = if not require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").QuestionBox).Ask(v3) then
                0
            else
                1
            v1, v2, v13, v16 = a1, a2, a3, a4
        end

        if v17 <= 0 then
            return v21, false
        end

        if v19.WaxEffect then
            v17 = 0
            v18 = u0.GetLocalPlayerCell(v2, v13)

            if v18 and v18.File then
                DisplayName = nil
                v4 = nil
                MAX_WAXES = nil
                v6 = nil
                v7 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeStats")).GetBeequip(v18.File)

                if v7 then
                    BeequipFile = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Beequips").BeequipFile)
                    setmetatable(v7, BeequipFile)

                    TypeDef = v7:GetTypeDef()

                    if TypeDef then
                        DisplayName = TypeDef.DisplayName
                        v4 = v7:GetWaxHistory() or {}
                        MAX_WAXES = BeequipFile.MAX_WAXES
                        v6 = "Beequip"
                    end
                end

                if DisplayName then
                    DisplayName_2 = v19.DisplayName
                    v8 = tostring(v18.File.Type)
                    v9 = "Use the "
                        .. DisplayName_2
                            .. " on " .. v8 .. " Bee's " .. (tostring(DisplayName)) .. "?"
                    v10 = math.max(0, MAX_WAXES - #v4)
                    v11 = math.max(1, (math.floor((tonumber(v19.WaxQuantityMax)) or 1)))
                    v12 = if not v19.RemovesWaxes then
                        math.min(v21, v10, v11)
                    else
                        math.min(v21, 1)

                    if not (v12 > 0) then
                        if v12 > 0 then
                            v17 = if not require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").QuestionBox).Ask(v9) then
                                0
                            else
                                1
                        end
                    elseif v19.WaxQuantityMax then
                        PluralDisplayName = v19.PluralDisplayName or DisplayName_2 .. "es"
                        v10 = "How many "
                            .. PluralDisplayName
                                .. " will you use on "
                                    .. v8 .. " Bee's " .. (tostring(DisplayName)) .. "?"
                        v14 = "  Max (" .. (tostring(v12)) .. ")  "
                        v15 = "Use all " .. (tostring(v12)) .. " " .. PluralDisplayName .. "?"
                        v17 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").QuantityBox).Ask(v10, v12, v14, false, v12, v15)
                            or 0

                        if v17 > 0 and v19.BulkWaxDestroyWarning then
                            v15 = "Use "
                                .. (tostring(v17))
                                    .. " "
                                        .. PluralDisplayName
                                            .. "? Each failed Caustic Wax will destroy the "
                                                .. v6 .. ", and bulk use stops immediately if that happens."

                            if not require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").QuestionBox).Ask(v15, true) then
                                v17 = 0
                            end
                        end
                    elseif v12 > 0 then
                        v17 = if not require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").QuestionBox).Ask(v9) then
                            0
                        else
                            1
                    end
                end
            end
        end

        v18 = nil

        if not v19.TrueEgg and not v19.Transform then
            v3, v4, v5, v6, v7, v8 = Events.ClientCall("ConstructHiveCellFromEgg", v2, v13, v1, v17, v22, v18)

            if v4 then
                ClientStatCache:Set(
                    {"Eggs", v1},
                    v3
                )

                ClientStatCache:Set("DiscoveredBees", v6)
                ClientStatCache:Set("Honeycomb", v5)

                ClientStatCache:Set(
                    {"Totals", "EggUses"},
                    v7
                )

                if v8 then
                    ClientStatCache:Set("Beequips", v8)

                    v18 = ClientStatCache:Get()
                    require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Beequips")).InitializePlayerStatClasses(v18)
                    require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Beequips").BeequipHiveView).Update(true, false)
                    require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").BeequipMenus.BeequipMenuManager).UpdateAll()
                    require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").BeeInspector).UpdateStatBoxToActiveSlot()
                end

                require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").EggMenu).UpdateEggType(v1)
                require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").PlayerActivesGui).UpdateEggTypeCount(v1)
                require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("WorldAndToys")):WaitForChild("GateManager")).UpdateGateColors()
                require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").QuestMenu).Update()
            end

            return v3, v4
        end

        StatTools = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("StatTools"))
        v4 = "Hatch " .. v19.DisplayName .. "?"

        if v16.Type then
            BeeType_2 = HCCellTypes:GetBeeType(v16.Type)

            if BeeType_2 then
                v4 = (if v19.CellType ~= "Empty" then "Transform " else "Remove ") .. BeeType_2 .. " Bee?"
            end
        end

        v5 = false
        AutoJelly = v19.AutoJelly
            and (StatTools.GetSetting(v20, "RollToEpic")
                or StatTools.GetSetting(v20, "RollToLegendary")
                    or StatTools.GetSetting(v20, "RollToGifted")
                        or StatTools.GetSetting(v20, "RollToMythic")
                            or StatTools.GetSetting(v20, "RollToMutation"))

        if AutoJelly then
            v5 = if not StatTools.GetSetting(v20, "RollToMythic") then
                v5
            else
                if StatTools.GetSetting(v20, "RollToGifted") then
                    true
                else
                    if not StatTools.GetSetting(v20, "RollToMutation") then v5 else true
            v17 = v21
            v4 = v4 .. " (Auto-Jelly is ON)"
        end

        if not require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").QuestionBox).Ask(v4) then
            return v21, false
        end

        if StatTools.CheckIfRoboBearChallengeIsActive(v20)
            and not require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").QuestionBox).Ask("⚠️ Hatching or transforming a bee will end your Robo Bear Challenge. Continue?⚠️", true) then
            return v21, false
        end

        if AutoJelly
            and v19.Name == "StarJelly"
            and not require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").QuestionBox).Ask("⚠️You are about to Auto-Jelly using Star Jellies. Continue?⚠️", true) then
            return v21, false
        end

        if v5
            and not require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").QuestionBox).Ask("⚠️The Auto-Jelly settings you have selected are extremely rare. Continue?⚠️", true) then
            return v21, false
        end

        if v19.RarityChoice and v19.RarityChoice == "Mythic" then
            v18 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").ChooseAMythicGui).Open()
        end

        v3, v4, v5, v6, v7, v8 = Events.ClientCall("ConstructHiveCellFromEgg", v2, v13, v1, v17, v22, v18)

        if v4 then
            ClientStatCache:Set(
                {"Eggs", v1},
                v3
            )

            ClientStatCache:Set("DiscoveredBees", v6)
            ClientStatCache:Set("Honeycomb", v5)

            ClientStatCache:Set(
                {"Totals", "EggUses"},
                v7
            )

            if v8 then
                ClientStatCache:Set("Beequips", v8)

                v18 = ClientStatCache:Get()
                require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Beequips")).InitializePlayerStatClasses(v18)
                require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Beequips").BeequipHiveView).Update(true, false)
                require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").BeequipMenus.BeequipMenuManager).UpdateAll()
                require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").BeeInspector).UpdateStatBoxToActiveSlot()
            end

            require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").EggMenu).UpdateEggType(v1)
            require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").PlayerActivesGui).UpdateEggTypeCount(v1)
            require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("WorldAndToys")):WaitForChild("GateManager")).UpdateGateColors()
            require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").QuestMenu).Update()
        end

        return v3, v4
    end

    function u87.EggDragEnd(a1)
        -- Line: 619
        -- upvalues: u87 (val), EggTypes (upval), PAGuiGrid (val), u90 (ref), u93 (ref), u17 (val), u4 (val), u0 (upval)
        -- upvalues: planterData (val), HCCellTypes (upval), u89 (ref)
        u87.EggDragUpdate()

        local v1 = EggTypes.Get(a1)

        if v1 then
            local v2 = PAGuiGrid.GetActive()

            if v2 then
                v2:Unhighlight()
            end

            if not u90 then
                local Value, v3, v4

                if v1.Usable then
                    local v5 = false
                    local CarefulUsage = false

                    if not u93 then
                        CarefulUsage = v1.CarefulUsage
                        v5 = true
                    elseif os.clock() - u87.DragStartTime < 0.2 then
                        v5 = true
                        CarefulUsage = true
                    end

                    if v1.BannedPlaceTypes then
                        local PlaceType = require(game.ReplicatedFirst.PlaceInfo).PlaceType

                        if v1.BannedPlaceTypes[PlaceType] then
                            v5 = false
                            v3 = "Cannot use " .. v1.DisplayName .. " in "
                            local v6 = if PlaceType ~= "HiveHub" then
                                v3 .. "this challenge"
                            else
                                v3 .. "the Hive Hub"

                            require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("AlertBoxes")):Push(v6, nil, "Red")
                        end
                    end

                    if v5 then
                        if CarefulUsage then
                            local QuestionBox = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").QuestionBox)
                            v3 = v1.UseAction or "Use"
                            v5 = if type(v3) ~= "function" then
                                QuestionBox.Ask(v3 .. " " .. v1.DisplayName .. "?")
                            else
                                QuestionBox.Ask((v3()))
                        end

                        if v5 then
                            v1.PlayerActive:ClientActivate()
                        end
                    end
                end

                if not u17 or u4 == nil then
                    return nil, false
                end

                for i = 1, 5 do
                    for j = 1, (u0.GetSizeY(u4)) do
                        v4 = planterData(i, j)

                        if not v4.Locked then
                            Value = v4.Body.CellType.Value
                            v4.Body.Backplate.Material = "Plastic"
                            v4.Body.Backplate.Transparency = HCCellTypes:GetTransparency(Value)
                            v4.Body.Backplate.Color = HCCellTypes:GetColor(Value)
                        end
                    end
                end

                if u89 ~= nil and u89.Eligable then
                    local v7
                    v7, v3 = u87.ConstructCell(a1, u89.X, u89.Y, u89)

                    return v7, v3
                end

                return nil, false
            end

            if v1.PlayerActive then
                if not v2 then
                    return
                end

                v2:AddPlayerActive(v1.PlayerActive, u90)
                v2:ClientSave()
            end

            u90 = nil
        end
    end

    return u87
end

function u0.BuildBeequipEquipEditor(a1) -- Line: 707; upvalues: u0 (val), Events (val)
    local TypeDef = a1:GetTypeDef()
    local u6 = u0.GetLocalPlayerHoneycomb()

    if not u6 then
        return nil
    end

    local Bees = game.Workspace:WaitForChild("Bees")
    local u14 = {Active = true, DragStartTime = 0}
    local u17 = nil
    local u18 = nil
    local u19 = nil

    function u14.DragStart(a1) -- Line: 722; upvalues: u14 (val), u0 (upval), TypeDef (val)
        if u14.Active then
            u14.DragStartTime = os.clock()
            u0.ForEachLocalCell(function(a1) -- Line: 726; upvalues: TypeDef (upval)
                if TypeDef:CheckReqs(a1.File) then
                    a1.Body.Backplate.Transparency = 0
                    a1.Body.Backplate.Material = "Neon"
                    a1.Body.Backplate.Color = BrickColor.Green().Color

                    return
                end

                if a1.File then
                    a1.Body.Backplate.Transparency = 0
                    a1.Body.Backplate.Material = "Neon"
                    a1.Body.Backplate.Color = Color3.fromRGB(161, 18, 20)
                end
            end)
        end
    end

    function u14.DragUpdate()
        -- Line: 740
        -- upvalues: u14 (val), Bees (val), u0 (upval), u6 (val), u17 (ref), u18 (ref), u19 (ref), TypeDef (val)
        if not u14.Active then
            return
        end

        local Mouse = game:GetService("Players").LocalPlayer:GetMouse()

        if Mouse == nil then
            return
        end

        Mouse.TargetFilter = Bees
        local Target = Mouse.Target
        local v1 = u0.PartToCellModel(Target, u6)

        if u17 ~= nil and v1 ~= u17.Body and u17 then
            u17.Body.Backplate.Transparency = u18
            u17.Body.Backplate.Color = u19
        end

        if v1 == nil then
            u17 = nil
            return
        end

        if u17 ~= nil and u17.Body == v1 then
            return
        end

        u18 = v1.Backplate.Transparency
        u19 = v1.Backplate.Color
        local v2 = u0.GetLocalPlayerCell(v1.CellX.Value, v1.CellY.Value)

        if not TypeDef:CheckReqs(v2.File) then
            v1.Backplate.Color = BrickColor.Red().Color
            v2.Eligable = false
        else
            v1.Backplate.Color = BrickColor.White().Color
            v2.Eligable = true
        end

        v1.Backplate.Transparency = 0
        u17 = v2
    end

    function u14.DragEnd() -- Line: 774; upvalues: u14 (val), u0 (upval), u17 (ref), Events (upval), a1 (val)
        if not u14.Active then
            return
        end

        u14.DragUpdate()

        u14.Active = false
        u0.RevertLocalHiveAppearance()

        if u17 and u17.Eligable then
            require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Beequips"))

            local v1, v2 = Events.ClientCall(
                "BeequipEvent",
                "Equip",
                {BeequipIDs = a1.IDs, X = u17.X, Y = u17.Y}
            )

            return v1, v2
        end

        return false
    end

    return u14
end

return u0