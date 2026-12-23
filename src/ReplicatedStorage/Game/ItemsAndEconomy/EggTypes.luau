--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.ItemsAndEconomy.EggTypes
-- Decompile time: 17.19 ms

local Description, InventoryCapacity, PromoDescription, PurchaseLimit, stateData, v1, v2, v3, v4, v5
local v6 = {}
local BeeTypes = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeTypes"))
local HCCellTypes = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("HCCellTypes"))
local PlaceInfo = require(game.ReplicatedFirst.PlaceInfo)
local u2117 = {}
local u2121 = {}
local v7 = {
    Common = 8.333333333333333e-05,
    Rare = 0.000125,
    Epic = 0.0001,
    Legendary = 8.333333333333333e-05,
    Mythic = 4.1666666666666665e-05,
}

local function eggTypesModule3(a1, a2) -- Line: 14
    local v1, v2 = (require(game.ServerStorage.GameEffectsServer)).Run({Type = "ItemBuff", Player = a1, Buff = a2})
    return v1, v2
end

local u53 = {}

function stateData(a1, a2, a3)
    -- Line: 23
    -- upvalues: BeeTypes (val), u2121 (val), u2117 (val), PlaceInfo (val), u53 (val), stateData (val)
    local v1, v2

    if a2 ~= nil then
        v1 = a1
        a1 = a2
    else
        v1 = nil
    end

    local v3 = nil

    if a1.Buff then
        local Buff = a1.Buff
        local StickerUseEffect = a1.StickerUseEffect

        function a1.UseEffect(a1) -- Line: 36; upvalues: Buff (val), StickerUseEffect (val)
            local v1, v2 = (require(game.ServerStorage.GameEffectsServer)).Run({Type = "ItemBuff", Player = a1, Buff = Buff})
            local v3 = v1

            if v3 ~= false and StickerUseEffect then
                StickerUseEffect(a1)
            end

            return v3, v2
        end
    end

    if a1.Usable and not a1.Pressable then
        a1.Pressable = true
        local u19 = v1

        function a1.PressEffect(a1_2, a2) -- Line: 48; upvalues: a1 (ref), u19 (val)
            if game:GetService("RunService"):IsClient() then
                local PlayerActive = a1.PlayerActive

                if PlayerActive and not PlayerActive:CanActivate() then
                    return
                end

                if not a2 then
                    local DisplayName = a1.DisplayName or u19

                    if not require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").QuestionBox).Ask("Use " .. DisplayName .. "?") then
                        return
                    end
                end

                ;(require(((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events")))).ClientCall(
                    "ItemPackageEvent",
                    "Take",
                    {Category = "Eggs", Amount = 1, Type = u19}
                )

                if PlayerActive then
                    PlayerActive:ClientRegisterUse()
                end
            end
        end
    end

    if a1.BeeType and not a1.Transform and not a3 then
        local v4
        local BeeType = a1.BeeType
        v2 = BeeTypes:Get(a1.BeeType)

        if not v2 then
            error("invalid bee type specified for egg type " .. v1)
        end

        a1.Unique = false
        a1.TrueEgg = true
        v1 = BeeType .. "Bee"

        if v2.PromoDescription then
            a1.PromoDescription = v2.PromoDescription
        end

        if v2.PurchaseDeadline then
            a1.PurchaseDeadline = v2.PurchaseDeadline
        end

        if v2.Sale then
            a1.Sale = v2.Sale
        end

        a1.DisplayName = BeeType .. " Bee Egg"
        a1.Description = "Always hatches into a " .. BeeType .. " Bee!"

        if v2.TicketCost then
            a1.TicketCost = v2.TicketCost
        end

        if v2.Unique then
            a1.Unique = false
            v4 = {{Category = "Eggs", Type = BeeType .. "BeeJelly", Amount = 1, Alert = true}}
            a1.GiveOnHatch = v4
        end

        local _require = require
        local BeesAndHive = ((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")
        a1.CellType = _require(BeesAndHive:WaitForChild("HCCellTypes")):GetByBeeType(BeeType)
        v3 = {}
        v4 = if not v2.Permanent then
            "Always transforms a bee into a " .. BeeType .. " Bee!"
        else
            "A permanent item that always transforms bees into a " .. BeeType .. " Bee!"
        local v5 = false

        if v2.Permanent == true then
            v5 = false

            if v2.Rarity == "Event" then
                v5 = v2.Unique == true
            end
        end

        local v6 = {
            Name = BeeType .. "BeeJelly",
            DisplayName = BeeType .. " Bee Jelly",
            Description = v4,
            Transform = true,
            BeeType = a1.BeeType,
            CellType = a1.CellType,
            Permanent = v2.Permanent,
            CopyLimitedPermanent = v5,
            AlwaysShowInventory = v5,
            Unique = false,
        }
        v6.OnGive = v5
            and function(a1, a2) -- Line: 126; upvalues: BeeType (val)
                if game:GetService("RunService"):IsServer() then
                    require(game.ServerStorage.PermanentEventBeeJellies).RegisterJellyGrant(a1, BeeType, a2)
                end
            end
            or nil

        table.insert(v3, v6)

        table.insert(
            v3,
            {
                Name = "Gifted" .. BeeType .. "Bee",
                DisplayName = "Gifted " .. BeeType .. " Bee Egg",
                Description = "Always hatches into a Gifted " .. BeeType .. " Bee!",
                TrueEgg = true,
                BeeType = a1.BeeType,
                CellType = a1.CellType,
                Permanent = v2.Permanent,
                Unique = false,
                TraitRates = {Gifted = 1},
            }
        )
    end

    local Name = v1 or a1.Name
    a1.Name = Name

    if a1.RarityRates == nil then
        a1.RarityRates = {
            Common = 0,
            Rare = 0,
            Epic = 0,
            Legendary = 0,
            Event = 0,
        }
    end

    a1.Order = #u2121 + 1
    u2121[a1.Order] = a1.Name
    u2117[Name] = a1

    if not a1.PluralDisplayName then
        a1.PluralDisplayName = a1.DisplayName .. "s"
    end

    if a1.RBCDisable and a1.UseEffect then
        local UseEffect = a1.UseEffect

        function a1.UseEffect(a1) -- Line: 167; upvalues: UseEffect (val)
            if require(game.ServerStorage.PlayerTools).CheckIfRoboBearChallengeRoundIsRunning(a1) then
                return false, "Can't be used during a Robo Bear Challenge Round"
            end

            return UseEffect(a1)
        end
    end

    if PlaceInfo.PlaceType == "Classic Minigame" then
        if a1.TrueEgg
            or a1.BeeType
            or a1.Transform
            or a1.TreatValue
            or a1.WaxEffect then
            a1.Draggable = false
            a1.Pressable = false
        end
    end

    if a1.ClassicTool then
        a1.Unhatchable = true
        a1.Currency = true
        a1.DonatableToWindShrine = false
        a1.RetroChallenge = true
        a1.Usable = true
        a1.HideCooldown = true
        a1.HideQuantity = true
        a1.UseCooldown = 1
        a1.FreeUse = true

        function a1.UseEffect(a1_2) -- Line: 190; upvalues: a1 (ref)
            require(game.ServerStorage.ClassicToolManager).PlayerEquip(a1_2, a1.ClassicTool)
            return true, nil, true
        end

        function a1.UseAction() -- Line: 195; upvalues: a1 (ref)
            local v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatTools")).GetCache()

            if not v1 then
                return "error"
            end

            if v1.EquippedClassicTool == a1.ClassicTool then
                return "Unequip " .. a1.DisplayName .. "?"
            end

            return "Equip " .. a1.DisplayName .. "?"
        end

        function a1.OnGive(a1_2, a2, a3) -- Line: 208; upvalues: a1 (ref)
            if a3 then
                require(game.ServerStorage.ClassicToolManager).PlayerEquip(a3, a1.ClassicTool)
            end
        end
    end

    if a1.RetroChallenge then
        v2 = PlaceInfo.PlaceType ~= "Classic Minigame"
        a1.HideRow = v2

        table.insert(u53, a1.Name)
    end

    if not a3 and v3 then
        for i, v in ipairs(v3) do
            stateData(v.Name, v, true)
        end
    end
end

v6.RetroChallengeTypes = u53

stateData(
    "Brick",
    {
        DisplayName = "Brick",
        PluralDisplayName = "Bricks",
        Description = "Used for purchases during the Retro Challenge.",
        Unhatchable = true,
        Currency = true,
        AlwaysShowInventory = true,
        DonatableToWindShrine = false,
        CollectSound = "rbxassetid://12222054",
        OnGive = function(a1, a2, a3) -- Line: 237
            if not a3 then
                local Brick = a1 and a1.Eggs and a1.Eggs.Brick or 0
                local success, err = pcall(require, ((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui")).RetroChallengeGui)

                if success and err and err.UpdateBrickDisplay then
                    err.UpdateBrickDisplay(Brick)
                end
            end
        end,
        OnTake = function(a1, a2, a3) -- Line: 246
            if not a3 then
                local Brick = a1 and a1.Eggs and a1.Eggs.Brick or 0
                local success, err = pcall(require, ((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui")).RetroChallengeGui)

                if success and err and err.UpdateBrickDisplay then
                    err.UpdateBrickDisplay(Brick)
                end
            end
        end,
        RetroChallenge = true,
    }
)

stateData(
    "ClassicSword",
    {
        DisplayName = "Classic Sword",
        PluralDisplayName = "Swords",
        Description = "Swing to deal damage to monsters.",
        ClassicTool = "ClassicSword",
    }
)

stateData(
    "ClassicFirebrand",
    {
        DisplayName = "Firebrand",
        PluralDisplayName = "Firebrands",
        Description = "Swing to deal heavy damage to monsters.",
        ClassicTool = "ClassicFirebrand",
    }
)

stateData(
    "ClassicIllumina",
    {
        DisplayName = "Illumina",
        PluralDisplayName = "Illumina",
        Description = "Swing to deal damage to monsters. Always crits!",
        ClassicTool = "ClassicIllumina",
    }
)

stateData(
    "ClassicTrowel",
    {
        DisplayName = "Trowel",
        PluralDisplayName = "Trowel",
        Description = "Spend a Brick to build a wall that lasts up to 5 minutes.",
        ClassicTool = "ClassicTrowel",
    }
)

stateData(
    "ClassicSlingshot",
    {
        DisplayName = "Slingshot",
        PluralDisplayName = "Slingshots",
        Description = "Shoot to deal damage to monsters from a distance.",
        ClassicTool = "ClassicSlingshot",
    }
)

stateData(
    "ClassicTimebomb",
    {
        DisplayName = "Timebomb",
        PluralDisplayName = "Timebombs",
        Description = "Explodes to deal 100 damage to all enemies in an area.",
        Unhatchable = true,
        DonatableToWindShrine = false,
        RetroChallenge = true,
        BrickCost = 100,
    }
)

stateData(
    "ClassicRocketLauncher",
    {
        DisplayName = "Rocket Launcher",
        PluralDisplayName = "Rocket Launchers",
        Description = "Shoot to deal 250 damage to monsters from a distance.",
        ClassicTool = "ClassicRocketLauncher",
    }
)

stateData(
    "Cog",
    {
        DisplayName = "Cog",
        PluralDisplayName = "Cogs",
        Description = "Used for purchases during Robo Bear's Challenge. Removed when the challenge ends.",
        Unhatchable = true,
        Currency = true,
        DonatableToWindShrine = false,
        OnGive = function(a1, a2, a3) -- Line: 309
            local v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("StatTools")).GetActiveRoboBearChallenge(a1)

            if v1 then
                v1.TotalCogs = (v1.TotalCogs or 0) + (a2 or 1)
            end
        end,
    }
)

stateData(
    "ResearchPoint",
    {
        DisplayName = "Research Points",
        PluralDisplayName = "Research Points",
        Description = "Available points used to unlock upgrades in the Melittology Tree.",
        Icon = "rbxassetid://106608651204802",
        Unhatchable = true,
        Currency = true,
        Draggable = false,
        DonatableToWindShrine = false,
    }
)

stateData(
    "Ticket",
    {
        DisplayName = "Ticket",
        Description = "Used to activate and purchase special things!",
        Unhatchable = true,
        Currency = true,
        PurchaseLimit = 100000,
        DonatableToWindShrine = true,
    }
)

stateData(
    "SprinklerBuilder",
    {
        DisplayName = "Sprinkler Builder",
        Description = "Use while standing in flowers to place a Sprinkler.",
        Unhatchable = true,
        Permanent = true,
        HiveHubDisable = true,
        BannedPlaceTypes = {["Hive Hub"] = true},
        DonatableToWindShrine = false,
        Usable = true,
        HideCooldown = true,
        HideQuantity = true,
        UseCooldown = 0,
        FreeUse = true,
        UseEffect = function(a1) -- Line: 349
            require(game.ServerStorage.SprinklerManager).Rig(a1)
            return true, nil, true
        end,
    }
)

stateData(
    "BeequipCase",
    {
        DisplayName = "Beequip Case",
        Description = "Holds accessories for your bees to wear!",
        Unhatchable = true,
        Permanent = true,
        DonatableToWindShrine = false,
        HideRow = true,
        HideCooldown = true,
        HideQuantity = true,
        UseCooldown = 1,
        FreeUse = true,
        Usable = false,
        Pressable = true,
        PressEffect = function() -- Line: 367
            require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").BeequipMenus.BeequipMenuManager).GetByName("Beequip Case"):Open()
        end,
        OnGive = function(a1) -- Line: 370
            local Beequips = a1.Beequips
            Beequips.CaseSize = Beequips.CaseSize + 5
        end,
    }
)

stateData(
    "BeequipCaseSlot",
    {
        DisplayName = "Beequip Case Slot",
        Description = "Expands the capacity of your Beequip Case by 1.",
        Unhatchable = true,
        HideRow = true,
        DonatableToWindShrine = false,
        Usable = false,
        OnGive = function(a1, a2) -- Line: 382
            local Beequips = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Beequips"))
            local v1 = a1.Beequips.CaseSize + a2
            a1.Beequips.CaseSize = math.min(v1, Beequips.STORAGE_SIZE_MAX)
        end,
    }
)

stateData(
    "BeequipStorageSlot",
    {
        DisplayName = "Beequip Storage Slot",
        Description = "Expands the capacity of your Beequip Storage by 1.",
        Unhatchable = true,
        HideRow = true,
        DonatableToWindShrine = false,
        Usable = false,
        OnGive = function(a1, a2) -- Line: 397
            local Beequips = a1.Beequips
            Beequips.StorageSize = Beequips.StorageSize + a2
        end,
    }
)

stateData(
    "AuraStorageSlot",
    {
        DisplayName = "Aura Storage Slot",
        Description = "Expands the capacity of your Bee Aura Storage by 1.",
        Unhatchable = true,
        HideRow = true,
        DonatableToWindShrine = false,
        Usable = false,
        OnGive = function(a1, a2) -- Line: 409
            local BeeAuras = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("BeeAuras"))
            local BeeAuras_3 = not (type(a1.BeeAuras) ~= "table") and a1.BeeAuras
                or BeeAuras.GetDefaultData()
            a1.BeeAuras = BeeAuras_3
            BeeAuras_3.StorageCapacity = math.clamp((math.floor(tonumber(BeeAuras_3.StorageCapacity) or BeeAuras.START_STORAGE_SLOTS)) + math.max(0, (math.floor((tonumber(a2)) or 0))), BeeAuras.START_STORAGE_SLOTS, BeeAuras.MAX_STORAGE_SLOTS)
        end,
    }
)

stateData(
    "PlasticEgg",
    {
        DisplayName = "Plastic Egg",
        Description = "Turn in 3 to Brown Bear for a prize!",
        Capacity = 3,
        Unhatchable = true,
        Currency = true,
        Hidden = true,
    }
)

stateData(
    "Gumdrops",
    {
        DisplayName = "Gumdrops",
        PluralDisplayName = "Gumdrops",
        Description = "Use while standing in a field to cover flowers in goo. Goo grants bonus honey.",
        Unhatchable = true,
        Usable = true,
        UseCooldown = 0.5,
        CanAutoPress = true,
        HideCooldown = true,
        DonatableToWindShrine = true,
        UseEffect = function(a1, a2) -- Line: 438
            local Character = a1.Character

            if not Character then
                return false
            end

            local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

            if not HumanoidRootPart then
                HumanoidRootPart = Character.PrimaryPart
            end

            if not HumanoidRootPart then
                return false
            end

            local v1 = require(game.ServerStorage.PlayerTools)
            local u20 = v1.GetStats(a1)

            if u20 then
                local Transient = u20.Transient or {}
                u20.Transient = Transient
                local Totals = u20.Totals or {}
                u20.Totals = Totals
            end

            local function value() -- Line: 453; upvalues: HumanoidRootPart (val), u20 (val)
                local Toys = game.Workspace:FindFirstChild("Toys")
                local v1 = Toys and Toys:FindFirstChild("Gummy Bee Claimer")
                local v2 = v1 and v1:FindFirstChild("GummyModel")

                if v2 and v2:IsA("BasePart") then
                    v1 = v2.CFrame:PointToObjectSpace(HumanoidRootPart.Position)
                    local v3 = v2.Size * 0.5
                    local v4 = false

                    if (math.abs(v1.X)) <= v3.X + 6 then
                        v4 = false

                        if (math.abs(v1.Y)) <= v3.Y + 8 then
                            v4 = (math.abs(v1.Z)) <= v3.Z + 6
                        end
                    end

                    local GummyBeeTouchTime = u20
                        and u20.Transient.GummyBeeTouchTime
                            and tick() - u20.Transient.GummyBeeTouchTime < 2

                    return v4 or GummyBeeTouchTime
                end

                return u20
                    and u20.Transient.GummyBeeTouchTime
                        and tick() - u20.Transient.GummyBeeTouchTime < 2
            end

            if u20 and value() then
                if u20.Badges then
                    local v2 = u20.Badges.Goo or 0

                    if v2 >= 3 then
                        v2 = (u20.Totals.GumdropsFedToStatue or 0) + 1
                        u20.Totals.GumdropsFedToStatue = v2
                        u20.Transient.GummyBeeTouchTime = nil
                        local GummyBox = game.Workspace:FindFirstChild("GummyBox")
                        local PortPos = GummyBox and GummyBox:FindFirstChild("PortPos")

                        if PortPos and PortPos:IsA("BasePart") then
                            if require(game.ServerStorage:WaitForChild("MovementAuthority")).Teleport(
                                a1,
                                PortPos.CFrame,
                                "Gummy Lair",
                                {Radius = 35, SettleTime = 1.25}
                            ) then
                                return true
                            end

                            return false
                        end

                        return false
                    end
                end

                v1.Alert(a1, "Only Goo Hotshots can hear Gummy Bee...", "Teal")

                u20.Transient.GummyBeeTouchTime = nil

                return false
            end

            local Position = HumanoidRootPart.Position
            task.spawn(function() -- Line: 492; upvalues: a1 (val), Position (val)
                require(game.ServerStorage.FlowerGoo).GumdropFall(a1, Position, 15, 5, 5)
            end)

            v1 = require(game.ServerStorage.StatModManager).Get(a1, "FreeGumdrops")

            return true, nil, if v1 ~= nil then v1 > 0 else false
        end,
    }
)

stateData(
    "Coconut",
    {
        DisplayName = "Coconut",
        PluralDisplayName = "Coconuts",
        Description = "Drops a huge Coconut into the field. Catch it to convert Pollen to Honey Tokens.",
        DonatableToWindShrine = true,
        Unhatchable = true,
        HideCooldown = true,
        Usable = true,
        UseCooldown = 3,
        CanAutoPress = true,
        UseEffect = function(a1) -- Line: 516
            local v1, v2 = (require(game.ServerStorage.GameEffectsServer)).Run({Type = "FallingCoconut", Player = a1})
            local v3 = v1

            if not v1 then
                return v3, "Must be standing in a field to use a Coconut."
            end

            return v3, v2
        end,
    }
)

stateData(
    "Stinger",
    {
        DisplayName = "Stinger",
        Description = "Grants your bees x1.5 attack for 30 seconds.",
        Unhatchable = true,
        Usable = true,
        UseCooldown = 0,
        AutoCooldown = 10,
        CanAutoPress = {RequiredAbility = "Star Saw"},
        TicketCost = 10,
        HiveHubDisable = true,
        BannedPlaceTypes = {["Hive Hub"] = true},
        Buff = "Stinger",
        DonatableToWindShrine = true,
    }
)

stateData(
    "Snowflake",
    {
        DisplayName = "Snowflake",
        Description = "Sends a cool, soothing breeze to all players on the server.",
        Unhatchable = true,
        Usable = true,
        CollectSound = "rbxassetid://87406342565058",
        UseCooldown = 3,
        CanAutoPress = true,
        HiveHubDisable = true,
        BannedPlaceTypes = {["Hive Hub"] = true},
        DonatableToWindShrine = false,
        UseEffect = function(a1) -- Line: 555
            return (require(((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("GameEffectsClient")))).Run({Type = "SnowflakeBreeze", Player = a1, Stacks = 1, Duration = 9})
        end,
    }
)

stateData(
    "Micro-Converter",
    {
        DisplayName = "Micro-Converter",
        Description = "Instantly converts all Pollen in your bag to Honey.",
        Unhatchable = true,
        Usable = true,
        HideCooldown = true,
        UseCooldown = 4,
        DonatableToWindShrine = true,
        UseEffect = function(a1) -- Line: 572; upvalues: PlaceInfo (val)
            local PlayerTools = require(game.ServerStorage.PlayerTools)
            local v1 = PlayerTools.GetStats(a1)

            if not v1 then
                return false
            end

            local StatReqs = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("StatReqs"))

            if StatReqs.Check(
                v1,
                {Type = "Have Pollen"}
            ) then
                task.spawn(function()
                    -- Line: 581
                    -- upvalues: a1 (val), PlayerTools (val), StatReqs (val), PlaceInfo (upval)
                    if a1.Parent and a1.Character and a1.Character.PrimaryPart then
                        local Sound = Instance.new("Sound")
                        Sound.SoundId = "rbxassetid://2828170553"
                        Sound.Parent = a1.Character.PrimaryPart
                        Sound.EmitterSize = 10
                        Sound.MaxDistance = 3000
                        Sound.PlaybackSpeed = 0.9
                        Sound.Volume = 0.1

                        Sound:Play()
                        wait(0.5)

                        if a1.Parent and a1.Character and a1.Character.PrimaryPart then
                            local Sound_2 = Instance.new("Sound")
                            Sound_2.SoundId = "rbxassetid://359623376"
                            Sound_2.Parent = a1.Character.PrimaryPart
                            Sound_2.EmitterSize = 10
                            Sound_2.MaxDistance = 3000
                            Sound_2.Volume = 1
                            Sound_2.PlaybackSpeed = 1.25

                            Sound_2:Play()

                            if StatReqs.Check(
                                PlayerTools.GetStats(a1),
                                {Type = "Have Pollen"}
                            ) then
                                require(game.ServerStorage.PollenTools).InstantConvert(a1, nil, "Micro-Converter")
                            end

                            if PlaceInfo.IsHiveHub then
                                pcall(function() -- Line: 609; upvalues: a1 (upval)
                                    local GameEffectsServer = require(game.ServerStorage.GameEffectsServer)
                                    GameEffectsServer.Run({
                                        Type = "StickerTokenEvent",
                                        Chance = 0.002,
                                        Sticker = "Panicked Science Bear",
                                        Target = a1,
                                        Zone = "Hub Field",
                                        Dur = 30,
                                        Source = "Micro-Converter",
                                        Msg = "Oh! That Micro-Converter had something on it.",
                                    })

                                    GameEffectsServer.Run({
                                        Type = "StickerTokenEvent",
                                        Chance = 0.0004,
                                        Sticker = "Robot Head",
                                        Target = a1,
                                        Zone = "Hub Field",
                                        Dur = 30,
                                        Source = "Micro-Converter",
                                        Msg = "Oh! That Micro-Converter had something on it.",
                                    })
                                end)
                            end

                            wait(4)
                            Sound:Destroy()
                            Sound_2:Destroy()
                        end
                    end
                end)
                return true
            end

            PlayerTools.Alert(a1, "You need Pollen to use a Micro-Converter", "Red")

            return false
        end,
    }
)

stateData(
    "Honeysuckle",
    {
        DisplayName = "Honeysuckle",
        Description = "Makes bees instantly convert some Pollen into Honey when your bag becomes full. (Cooldown: 30s)",
        Unhatchable = true,
        Usable = true,
        HideCooldown = true,
        UseCooldown = 1,
        DonatableToWindShrine = true,
        DisplaySetting = "HoneysuckleOn",
        Draggable = false,
        Pressable = true,
        PressEffect = function(a1) -- Line: 665
            local ClientStatTools = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatTools"))
            ClientStatTools.SetSetting("HoneysuckleOn", not ClientStatTools.GetSetting("HoneysuckleOn", true))

            if a1 and a1.UpdateSettingDisplay then
                a1.UpdateSettingDisplay()
            end

            return true, nil, true
        end,
    }
)

stateData(
    "Whirligig",
    {
        DisplayName = "Whirligig",
        Description = "Teleports you and your bees back to your hive and briefly increases Convert Rate. (Cooldown: 5s)",
        Unhatchable = true,
        Usable = true,
        HideCooldown = true,
        UseCooldown = 5,
        Capacity = 100,
        DonatableToWindShrine = true,
        HiveHubDisable = true,
        BannedPlaceTypes = {["Hive Hub"] = true},
        UseEffect = function(a1) -- Line: 688
            return (require(game.ServerStorage.GameEffectsServer)).Run({Type = "Whirligig", Player = a1})
        end,
    }
)

stateData(
    "FieldDice",
    {
        DisplayName = "Field Dice",
        PluralDisplayName = "Field Dice",
        Description = "Boosts a random field, granting +100% pollen for 15 minutes.",
        Unhatchable = true,
        Usable = true,
        UseCooldown = 1,
        HideCooldown = true,
        DonatableToWindShrine = true,
        HiveHubDisable = true,
        BannedPlaceTypes = {["Hive Hub"] = true, ["Classic Minigame"] = true},
        UseEffect = function(a1) -- Line: 709
            return (require(((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("GameEffectsClient")))).Run({Type = "FieldDice", DiceType = "Normal", Player = a1})
        end,
    }
)

stateData(
    "SmoothDice",
    {
        DisplayName = "Smooth Dice",
        PluralDisplayName = "Smooth Dice",
        Description = "Boosts 2 random fields with +200% pollen for 15 minutes.",
        Unhatchable = true,
        Usable = true,
        UseCooldown = 2,
        HideCooldown = true,
        DonatableToWindShrine = true,
        HiveHubDisable = true,
        BannedPlaceTypes = {["Hive Hub"] = true, ["Classic Minigame"] = true},
        UseEffect = function(a1) -- Line: 731
            return (require(((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("GameEffectsClient")))).Run({Type = "FieldDice", DiceType = "Smooth", Player = a1})
        end,
    }
)

stateData(
    "LoadedDice",
    {
        DisplayName = "Loaded Dice",
        PluralDisplayName = "Loaded Dice",
        Description = "Boosts 3 random fields with +300% pollen for 15m. A bit biased towards the field you're in...",
        Unhatchable = true,
        Usable = true,
        Capacity = 25,
        UseCooldown = 3,
        HideCooldown = true,
        DonatableToWindShrine = true,
        HiveHubDisable = true,
        BannedPlaceTypes = {["Hive Hub"] = true, ["Classic Minigame"] = true},
        UseEffect = function(a1) -- Line: 754
            return (require(((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("GameEffectsClient")))).Run({Type = "FieldDice", DiceType = "Loaded", Player = a1})
        end,
    }
)

stateData(
    "JellyBeans",
    {
        DisplayName = "Jelly Beans",
        PluralDisplayName = "Jelly Beans",
        Description = "Scatters various buff-granting beans on nearby flowers. Works best when shared.",
        Unhatchable = true,
        Usable = true,
        Pressable = true,
        CanAutoPress = true,
        UseCooldown = 30,
        DonatableToWindShrine = true,
        PressEffect = function(a1, a2) -- Line: 772; upvalues: u2117 (val)
            local JellyBeans = u2117.JellyBeans
            local PlayerActive = JellyBeans and JellyBeans.PlayerActive

            if game:GetService("RunService"):IsClient() then
                if PlayerActive and not PlayerActive:CanActivate() then
                    return
                end

                if not a2
                    and not require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").QuestionBox).Ask("Use Jelly Beans?") then
                    return
                end

                if PlayerActive then
                    PlayerActive:ClientActivate()
                end
            end
        end,
        UseEffect = function(a1) -- Line: 787
            local v1, v2 = require(game.ServerStorage.JellyBeanService).HandleUse(a1)

            if v1 then
                return true
            end

            require(game.ServerStorage.PlayerTools).Alert(a1, v2 or "Must be standing in a field to use Jelly Beans.", "Red")

            return false
        end,
    }
)

stateData(
    "RedExtract",
    {
        DisplayName = "Red Extract",
        Description = "Grants x1.25 Red Pollen for 10 minutes.",
        Unhatchable = true,
        Usable = true,
        UseCooldown = 600,
        DonatableToWindShrine = true,
        Buff = "Red Extract",
        StickerUseEffect = function(a1) -- Line: 804
            if require((game:GetService("ReplicatedFirst")):WaitForChild("PlaceInfo")).IsHiveHub then
                local Character = a1.Character and a1.Character:FindFirstChild("HumanoidRootPart")
                require((game:GetService("ServerStorage")):WaitForChild("StickerDiscoveryService")).Roll(
                    a1,
                    "Red Doodle Person",
                    0.001,
                    {
                        Source = "Red Extract",
                        Message = "Oh! Something was inside that Red Extract.",
                        Pos = Character and Character.Position,
                    }
                )
            end
        end,
    }
)

stateData(
    "BlueExtract",
    {
        DisplayName = "Blue Extract",
        Description = "Grants x1.25 Blue Pollen for 10 minutes.",
        Unhatchable = true,
        Usable = true,
        UseCooldown = 600,
        DonatableToWindShrine = true,
        Buff = "Blue Extract",
    }
)

stateData(
    "Glitter",
    {
        DisplayName = "Glitter",
        Description = "Boosts the field you're standing in, granting +100% pollen for 15 minutes.",
        Unhatchable = true,
        Usable = true,
        UseCooldown = 0,
        DonatableToWindShrine = true,
        UseEffect = function(a1) -- Line: 827
            local v1, v2 = require(game.ServerStorage.FlowerTools).ApplyBuffToPlayerField(a1, 1, true)

            if v1 == false then
                require(game.ServerStorage.PlayerTools).Alert(a1, v2, "Red")
                return false
            end

            task.spawn(function() -- Line: 833; upvalues: a1 (val)
                local Character = a1.Character
                local PrimaryPart = Character and Character.PrimaryPart

                if not PrimaryPart then
                    return
                end

                local v1 = script:FindFirstChild("GlitterSound")
                local Sound = v1 and v1:Clone() or Instance.new("Sound")

                if not v1 then
                    Sound.SoundId = "rbxassetid://106168242686643"
                    Sound.Volume = 0.5
                    Sound.RollOffMaxDistance = 10000
                    Sound.RollOffMinDistance = 10
                end

                Sound.Parent = PrimaryPart
                Sound:Play()
                ;(game:GetService("Debris")):AddItem(Sound, 5)
            end)

            local StickerDiscoveryService = require((game:GetService("ServerStorage")):WaitForChild("StickerDiscoveryService"))
            local Character = a1.Character and a1.Character:FindFirstChild("HumanoidRootPart")

            if Character and StickerDiscoveryService.GetZoneName(Character.Position) == "Hub Field" then
                StickerDiscoveryService.Roll(
                    a1,
                    "Sideways Spirit Bear",
                    0.002,
                    {
                        Zone = "Hub Field",
                        Source = "Glitter",
                        Message = "Oh! Something was inside that Glitter.",
                        Pos = Character.Position,
                    }
                )
            end

            return true
        end,
    }
)

stateData(
    "Glue",
    {
        DisplayName = "Glue",
        Description = "Grants x1.25 Pollen From Bee Gathering and Tools for 10 minutes.",
        Unhatchable = true,
        Usable = true,
        UseCooldown = 600,
        DonatableToWindShrine = true,
        Buff = "Glue",
        StickerUseEffect = function(a1) -- Line: 870
            if require((game:GetService("ReplicatedFirst")):WaitForChild("PlaceInfo")).IsHiveHub then
                local Character = a1.Character and a1.Character:FindFirstChild("HumanoidRootPart")
                require((game:GetService("ServerStorage")):WaitForChild("StickerDiscoveryService")).Roll(
                    a1,
                    "Yellow Sticky Hand",
                    0.01,
                    {
                        Source = "Glue",
                        VisibleSource = "Glue",
                        Message = "Oh! Something was stuck to that Glue.",
                        Pos = Character and Character.Position,
                    }
                )
            end
        end,
    }
)

stateData(
    "Oil",
    {
        DisplayName = "Oil",
        Description = "Grants x1.2 Bee and Player Movespeed for 10 minutes.",
        Unhatchable = true,
        Usable = true,
        UseCooldown = 600,
        DonatableToWindShrine = true,
        Buff = "Oil",
    }
)

stateData(
    "Enzymes",
    {
        DisplayName = "Enzymes",
        PluralDisplayName = "Enzymes",
        Description = "Grants +10% Instant Conversion and x1.25 Convert Rate for 10 minutes.",
        Unhatchable = true,
        Usable = true,
        UseCooldown = 600,
        DonatableToWindShrine = true,
        Buff = "Enzymes",
    }
)

stateData(
    "TropicalDrink",
    {
        DisplayName = "Tropical Drink",
        PluralDisplayName = "Tropical Drinks",
        Description = "Grants x1.25 White Pollen, +10% Instant Conversion, and +5% Critical Chance for 10 minutes.",
        Unhatchable = true,
        Usable = true,
        UseCooldown = 600,
        DonatableToWindShrine = true,
        Buff = "Tropical Drink",
    }
)

stateData(
    "PurplePotion",
    {
        DisplayName = "Purple Potion",
        Description = "Grants x1.25 capacity and the improved boosts of Red and Blue Extracts and Glue for 15m.",
        Usable = true,
        Unhatchable = true,
        UseCooldown = 0,
        DonatableToWindShrine = true,
        Buff = "Purple Potion",
        StickerUseEffect = function(a1) -- Line: 915
            if require((game:GetService("ReplicatedFirst")):WaitForChild("PlaceInfo")).IsHiveHub then
                local Character = a1.Character and a1.Character:FindFirstChild("HumanoidRootPart")
                require((game:GetService("ServerStorage")):WaitForChild("StickerDiscoveryService")).Roll(
                    a1,
                    "Purple 4-Point Flower",
                    0.004,
                    {
                        Source = "Purple Potion",
                        Message = "Oh! Something was inside that Purple Potion.",
                        Pos = Character and Character.Position,
                    }
                )
            end
        end,
    }
)

stateData(
    "SuperSmoothie",
    {
        DisplayName = "Super Smoothie",
        PluralDisplayName = "Super Smoothies",
        Description = "Grants the improved boosts of many consumable items combined for 20 minutes!",
        Unhatchable = true,
        Usable = true,
        UseCooldown = 0,
        Buff = "Super Smoothie",
    }
)

stateData(
    "NectarTester",
    {
        DisplayName = "Nectar Tester",
        Description = "This test item grants 24 hours of all Nectars.",
        Unhatchable = true,
        Usable = true,
        UseCooldown = 10,
        UseEffect = function(a1) -- Line: 937
            local PlayerTools = require(game.ServerStorage.PlayerTools)
            local NectarTypes = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("NectarTypes"))
            local v1 = PlayerTools.GetPosition(a1) or Vector3.new(0, 0, 0)

            for i, v in ipairs({"Comforting", "Invigorating", "Motivating", "Refreshing", "Satisfying"}) do
                if not PlayerTools.IsActive(a1) then
                    break
                end

                if NectarTypes.GetType(v) then
                    PlayerTools.RemoveBuff(a1, v .. " Nectar")
                    PlayerTools.GiveNectar(a1, v, 86400, v1)
                end
            end

            return true
        end,
    }
)

stateData(
    "MarshmallowBee",
    {
        DisplayName = "Marshmallow Bee",
        Description = "+50% White Pollen, +50% Capacity, and +250% Convert Rate for 30 minutes.",
        Unhatchable = true,
        Usable = true,
        UseCooldown = 1,
        UseAction = "Eat",
        DonatableToWindShrine = true,
        Capacity = 25,
        Buff = "Marshmallow Bee",
    }
)

stateData(
    "MagicBean",
    {
        DisplayName = "Magic Bean",
        Description = "Plants a random Sprout in the field you're standing in.",
        Unhatchable = true,
        Usable = true,
        UseCooldown = 3,
        CanAutoPress = true,
        AutoCooldown = 5,
        AutoInterval = 5,
        DonatableToWindShrine = true,
        TicketCost = 20,
        RBCDisable = true,
        BannedPlaceTypes = {["Classic Minigame"] = true},
        UseEffect = function(a1) -- Line: 981
            return require(game.ServerStorage.Happenings.SproutManager).UseMagicBean(a1)
        end,
    }
)

stateData(
    "FestiveBean",
    {
        DisplayName = "Festive Bean",
        Description = "Plants a Festive Sprout in the field you're standing in.",
        Unhatchable = true,
        Usable = true,
        UseCooldown = 3,
        CarefulUsage = true,
        DonatableToWindShrine = true,
        RBCDisable = true,
        SaveOnUse = true,
        BannedPlaceTypes = {["Classic Minigame"] = true},
        UseEffect = function(a1) -- Line: 998
            return require(game.ServerStorage.Happenings.SproutManager).UseMagicBean(a1, "Festive")
        end,
    }
)

stateData(
    "CloudVial",
    {
        DisplayName = "Cloud Vial",
        Description = "Summons a Cloud in the field you're standing in. Lasts for 3 minutes.",
        Unhatchable = true,
        Usable = true,
        UseCooldown = 1,
        HiveHubDisable = true,
        BannedPlaceTypes = {["Hive Hub"] = true},
        DonatableToWindShrine = true,
        UseEffect = function(a1) -- Line: 1013
            local v1 = require(game.ServerStorage.CloudManager).UseCloudVial(a1)

            if v1 then
                local StickerDiscoveryService = require((game:GetService("ServerStorage")):WaitForChild("StickerDiscoveryService"))
                local Character = a1.Character and a1.Character:FindFirstChild("HumanoidRootPart")

                if Character
                    and StickerDiscoveryService.GetZoneName(Character.Position) == "Clover Field" then
                    StickerDiscoveryService.Roll(
                        a1,
                        "Grey Raining Cloud",
                        0.004,
                        {
                            Zone = "Clover Field",
                            Source = "Cloud Vial",
                            VisibleSource = "Cloud Vial",
                            Message = "Oh! Something was inside that Cloud Vial.",
                            Pos = Character.Position,
                        }
                    )
                end
            end

            return v1
        end,
    }
)

stateData(
    "BloomShaker",
    {
        DisplayName = "Bloom Shaker",
        Description = "Grows Blooms in the field you're standing in. Catch their Petals for Honey and boosts.",
        Capacity = 100,
        Unhatchable = true,
        Usable = true,
        UseCooldown = 60,
        CanAutoPress = true,
        DonatableToWindShrine = false,
        UseEffect = function(a1) -- Line: 1034
            local Attribute = a1:GetAttribute("CurrentZone")
                or require(game.ServerStorage.FlowerTools).PlayerToFlowerZone(a1)
            local PlayerTools = require(game.ServerStorage.PlayerTools)

            if not Attribute then
                PlayerTools.Alert(a1, "You must be standing in a field to use a Bloom Shaker", "Red")
                return false
            end

            if require(game.ServerStorage.Happenings.NaturalBloomManager).UseBloomShaker(Attribute, a1) then
                return true
            end

            PlayerTools.Alert(a1, "There are too many Blooms in this field", "Red")

            return false
        end,
    }
)

stateData(
    "Amber",
    {
        DisplayName = "Amber",
        Description = "A rare shard of fossilized resin. It has a brilliant, honey-colored shine.",
        Unhatchable = true,
        Usable = false,
        Hidden = true,
        DonatableToWindShrine = false,
        UseEffect = function(a1) -- Line: 1055
        end,
    }
)

stateData(
    "NightBell",
    {
        DisplayName = "Night Bell",
        Description = "Summons nighttime.",
        Unhatchable = true,
        Usable = true,
        UseCooldown = 1,
        CarefulUsage = true,
        DonatableToWindShrine = true,
        RBCDisable = true,
        HiveHubDisable = true,
        BannedPlaceTypes = {["Hive Hub"] = true, ["Classic Minigame"] = true},
        SaveOnUse = true,
        UseEffect = function(a1) -- Line: 1072
            return (require(game.ServerStorage.GameEffectsServer)).Run({Type = "NightBell", Player = a1})
        end,
    }
)

stateData(
    "Box-O-Frogs",
    {
        DisplayName = "Box-O-Frogs",
        PluralDisplayName = "Box-O-Frogs",
        Description = "Summons 3 Frogs that last for 3 minutes.",
        Unhatchable = true,
        Usable = true,
        UseCooldown = 60,
        CanAutoPress = true,
        RBCDisable = true,
        DonatableToWindShrine = true,
        UseEffect = function(a1) -- Line: 1089
            local PlayerTools = require(game.ServerStorage.PlayerTools)

            if not PlayerTools.PlayerToFlowerZone(a1) then
                PlayerTools.Alert(a1, "You must be standing in a field to use Box-O-Frogs", "Red")
                return false
            end

            task.spawn(function() -- Line: 1095; upvalues: PlayerTools (val), a1 (val)
                local v1, v2
                local GameEffectsClient = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("GameEffectsClient"))

                for i = 1, 3 do
                    v1 = PlayerTools.GetPosition(a1)

                    if v1 then
                        v2 = Vector3.new(v1.X + (6 - math.random() * 12), v1.Y + 8, v1.Z + (6 - math.random() * 12))
                        GameEffectsClient.Run({
                            Type = "SpawnFrog",
                            Owner = a1,
                            Gifted = true,
                            BoxOFrogs = true,
                            Lifespan = 180 + math.random() * 4,
                            Pos = v2,
                        })
                    end

                    wait(0.25)
                end
            end)

            return true
        end,
    }
)

stateData(
    "AntPass",
    {
        DisplayName = "Ant Pass",
        PluralDisplayName = "Ant Passes",
        Description = "Grants you 1 admission to the Ant Challenge.",
        Unhatchable = true,
        Currency = true,
        DonatableToWindShrine = true,
        Capacity = 10,
    }
)

stateData(
    "7ProngedCog",
    {
        DisplayName = "7-Pronged Cog",
        PluralDisplayName = "7-Pronged Cogs",
        Description = "A component used in mysterious electronics.",
        Unhatchable = true,
        Currency = true,
        DonatableToWindShrine = false,
        HideRow = true,
    }
)

stateData(
    "BrokenDrive",
    {
        DisplayName = "Broken Drive",
        Description = "Looks like a poorly preserved computer part. Maybe someone can fix it...",
        Unhatchable = true,
        Currency = true,
        DonatableToWindShrine = false,
    }
)

stateData(
    "RoboPass",
    {
        DisplayName = "Robo Pass",
        PluralDisplayName = "Robo Passes",
        Description = "Used to activate Robo Bear's Challenge.",
        Unhatchable = true,
        Currency = true,
        DonatableToWindShrine = false,
        Capacity = 10,
    }
)

stateData(
    "Translator",
    {
        DisplayName = "Translator",
        Description = "A device used to decipher languages you don't understand.",
        Unhatchable = true,
        Currency = true,
    }
)

stateData(
    "SpiritPetal",
    {
        DisplayName = "Spirit Petal",
        Description = "A delicate flower petal used in rituals.",
        Unhatchable = true,
        DonatableToWindShrine = true,
        Currency = true,
    }
)

stateData(
    "Present",
    {
        DisplayName = "Present",
        Description = "A festively wrapped gift. Exchange it with an NPC for prizes!",
        Unhatchable = true,
        Hidden = not game.ReplicatedFirst.IsBeesmas.Value,
        Currency = true,
    }
)

stateData(
    "Treat",
    {
        DisplayName = "Treat",
        Description = "Increases your bond with a\nbee by 10.",
        TreatValue = 10,
        DonatableToWindShrine = true,
        HoneyCost = 10000,
    }
)

stateData(
    "StarTreat",
    {
        DisplayName = "Star Treat",
        Description = "Turns a bee into a Gifted bee!",
        DonatableToWindShrine = true,
        PromoDescription = "Turns a bee into a Gifted Bee! Gifted Bees have many perks, including increased stats and bonuses for your entire swarm.",
        TreatValue = 1000,
        TicketCost = 1000,
        AlwaysUse1 = true,
        TraitRates = {Gifted = 1},
    }
)

stateData(
    "AtomicTreat",
    {
        DisplayName = "Atomic Treat",
        Description = "Always causes a random Mutation in a bee! Mutations grant bonus stats.",
        DonatableToWindShrine = true,
        RadioactiveRate = 0,
        PersistentMutationRate = 1,
        MutationRate = 1,
        AlwaysUse1 = true,
        TreatValue = 1000,
    }
)

stateData(
    "GatherAtomicTreat",
    {
        DisplayName = "Gathering Atomic Treat",
        Description = "Always gives a bee a Gathering Mutation.",
        DonatableToWindShrine = true,
        RadioactiveRate = 0,
        PersistentMutationRate = 1,
        MutationRate = 1,
        TargetMutationGroup = "Gather Amount",
        TopMutationValueChance = 0.07,
        AlwaysUse1 = true,
        TreatValue = 1000,
        SpecialMutationIcon = "Gather",
    }
)

stateData(
    "EnergyAtomicTreat",
    {
        DisplayName = "Energized Atomic Treat",
        Description = "Always gives a bee an Energy Mutation.",
        DonatableToWindShrine = true,
        RadioactiveRate = 0,
        PersistentMutationRate = 1,
        MutationRate = 1,
        TargetMutationGroup = "Energy",
        TopMutationValueChance = 0.07,
        AlwaysUse1 = true,
        TreatValue = 1000,
        SpecialMutationIcon = "Energy",
    }
)

stateData(
    "CritChanceAtomicTreat",
    {
        DisplayName = "Critical Atomic Treat",
        Description = "Always gives a bee a Critical Chance Mutation.",
        DonatableToWindShrine = true,
        RadioactiveRate = 0,
        PersistentMutationRate = 1,
        MutationRate = 1,
        TargetMutationGroup = "Critical Chance",
        TopMutationValueChance = 0.07,
        AlwaysUse1 = true,
        TreatValue = 1000,
        SpecialMutationIcon = "CritChance",
    }
)

stateData(
    "ConversionAtomicTreat",
    {
        DisplayName = "Conversion Atomic Treat",
        Description = "Always gives a bee a Conversion Mutation.",
        DonatableToWindShrine = true,
        RadioactiveRate = 0,
        PersistentMutationRate = 1,
        MutationRate = 1,
        TargetMutationGroup = "Convert Rate",
        TopMutationValueChance = 0.07,
        AlwaysUse1 = true,
        TreatValue = 1000,
        SpecialMutationIcon = "Conversion",
    }
)

stateData(
    "BeeMovespeedAtomicTreat",
    {
        DisplayName = "Swift Atomic Treat",
        Description = "Always gives a bee a Movespeed Mutation.",
        DonatableToWindShrine = true,
        RadioactiveRate = 0,
        PersistentMutationRate = 1,
        MutationRate = 1,
        TargetMutationGroup = "Movespeed",
        TopMutationValueChance = 0.07,
        AlwaysUse1 = true,
        TreatValue = 1000,
        SpecialMutationIcon = "BeeMovespeed",
    }
)

stateData(
    "AttackAtomicTreat",
    {
        DisplayName = "Fierce Atomic Treat",
        Description = "Always gives a bee an Attack Mutation.",
        DonatableToWindShrine = true,
        RadioactiveRate = 0,
        PersistentMutationRate = 1,
        MutationRate = 1,
        TargetMutationGroup = "Attack",
        TopMutationValueChance = 0.07,
        AlwaysUse1 = true,
        TreatValue = 1000,
        SpecialMutationIcon = "Attack",
    }
)

stateData(
    "AbilityRateAtomicTreat",
    {
        DisplayName = "Ability Atomic Treat",
        Description = "Always gives a bee an Ability Rate Mutation.",
        DonatableToWindShrine = true,
        RadioactiveRate = 0,
        PersistentMutationRate = 1,
        MutationRate = 1,
        TargetMutationGroup = "Ability Rate",
        TopMutationValueChance = 0.07,
        AlwaysUse1 = true,
        TreatValue = 1000,
        SpecialMutationIcon = "AbilityRate",
    }
)

stateData(
    "InstantConvAtomicTreat",
    {
        DisplayName = "IC Atomic Treat",
        Description = "Always gives a bee an Instant Conversion Mutation.",
        DonatableToWindShrine = true,
        RadioactiveRate = 0,
        PersistentMutationRate = 1,
        MutationRate = 1,
        TargetMutationGroup = "Instant Conversion",
        TopMutationValueChance = 0.07,
        AlwaysUse1 = true,
        TreatValue = 1000,
        SpecialMutationIcon = "InstantConv",
    }
)

stateData(
    "SunflowerSeed",
    {
        DisplayName = "Sunflower Seed",
        Description = "Increases your bond with a\nbee by " .. 25 .. ".",
        TreatValue = 25,
        DonatableToWindShrine = true,
        MutationRate = 4e-05,
        FavoriteTraitRates = {Gifted = v7},
    }
)

stateData(
    "Strawberry",
    {
        DisplayName = "Strawberry",
        PluralDisplayName = "Strawberries",
        Description = "Increases your bond with a\nbee by " .. 25 .. ".",
        TreatValue = 25,
        DonatableToWindShrine = true,
        MutationRate = 4e-05,
        FavoriteTraitRates = {Gifted = v7},
    }
)

stateData(
    "Pineapple",
    {
        DisplayName = "Pineapple",
        Description = "Increases your bond with a\nbee by " .. 25 .. ".",
        TreatValue = 25,
        DonatableToWindShrine = true,
        MutationRate = 4e-05,
        FavoriteTraitRates = {Gifted = v7},
    }
)

stateData(
    "Blueberry",
    {
        DisplayName = "Blueberry",
        PluralDisplayName = "Blueberries",
        Description = "Increases your bond with a\nbee by " .. 25 .. ".",
        TreatValue = 25,
        DonatableToWindShrine = true,
        MutationRate = 4e-05,
        FavoriteTraitRates = {Gifted = v7},
    }
)

stateData(
    "Bitterberry",
    {
        DisplayName = "Bitterberry",
        PluralDisplayName = "Bitterberries",
        Description = "Increases bond with a bee by 100. Small chance to cause Mutations.",
        DonatableToWindShrine = true,
        MutationRate = 0.01,
        PersistentMutationRate = 0.001,
        TreatValue = 100,
    }
)

stateData(
    "Neonberry",
    {
        DisplayName = "Neonberry",
        PluralDisplayName = "Neonberries",
        Description = "Increases bond with a bee by 500 and makes it Radioactive for a while.",
        DonatableToWindShrine = true,
        RadioactiveRate = 1,
        TreatValue = 500,
    }
)

stateData(
    "MoonCharm",
    {
        DisplayName = "Moon Charm",
        Description = "Increases your bond with a\nbee by 250.",
        DonatableToWindShrine = true,
        MutationRate = 0.0004,
        TreatValue = 250,
    }
)

stateData(
    "GingerbreadBear",
    {
        DisplayName = "Gingerbread Bear",
        Description = "A cookie shaped like a bear!\nGrants 250 bond and has a 1% chance to turn a bee Gifted.",
        DonatableToWindShrine = false,
        TreatValue = 250,
        TraitRates = {Gifted = 0.01},
    }
)

stateData(
    "AgedGingerbreadBear",
    {
        DisplayName = "Aged Gingerbread Bear",
        Description = "This cookie has aged by a year or more!\nGrants 500 bond and has a 1.1% chance to turn a bee Gifted.",
        DonatableToWindShrine = false,
        TreatValue = 500,
        TraitRates = {Gifted = 0.011},
    }
)

stateData(
    "WhiteDrive",
    {
        DisplayName = "White Drive",
        Description = "Boosts White pollen, capacity, and attack for a round of Robo Bear's Challenge.",
        Unhatchable = true,
        Usable = true,
        Capacity = 5,
        UseCooldown = 1,
        DonatableToWindShrine = false,
        HiveHubDisable = true,
        BannedPlaceTypes = {["Hive Hub"] = true, ["Classic Minigame"] = true},
        UseEffect = function(a1) -- Line: 1404
            local v1, v2 = (require(game.ServerStorage.GameEffectsServer)).Run({Type = "UseDriveItem", Player = a1, Color = "White"})
            return v1, v2
        end,
    }
)

stateData(
    "RedDrive",
    {
        DisplayName = "Red Drive",
        Description = "Boosts Red pollen, capacity, and attack for a round of Robo Bear's Challenge.",
        Unhatchable = true,
        Usable = true,
        Capacity = 5,
        UseCooldown = 1,
        DonatableToWindShrine = false,
        HiveHubDisable = true,
        BannedPlaceTypes = {["Hive Hub"] = true, ["Classic Minigame"] = true},
        UseEffect = function(a1) -- Line: 1426
            local v1, v2 = (require(game.ServerStorage.GameEffectsServer)).Run({Type = "UseDriveItem", Player = a1, Color = "Red"})
            return v1, v2
        end,
    }
)

stateData(
    "BlueDrive",
    {
        DisplayName = "Blue Drive",
        Description = "Boosts Blue pollen, capacity, and attack for a round of Robo Bear's Challenge.",
        Unhatchable = true,
        Usable = true,
        Capacity = 5,
        UseCooldown = 1,
        DonatableToWindShrine = false,
        HiveHubDisable = true,
        BannedPlaceTypes = {["Hive Hub"] = true, ["Classic Minigame"] = true},
        UseEffect = function(a1) -- Line: 1448
            local v1, v2 = (require(game.ServerStorage.GameEffectsServer)).Run({Type = "UseDriveItem", Player = a1, Color = "Blue"})
            return v1, v2
        end,
    }
)

stateData(
    "GlitchedDrive",
    {
        DisplayName = "Glitched Drive",
        Description = "Boosts pollen, capacity, and attack for a round of Robo Bear's Challenge.",
        Unhatchable = true,
        Usable = true,
        Capacity = 10,
        UseCooldown = 1,
        DonatableToWindShrine = false,
        HiveHubDisable = true,
        BannedPlaceTypes = {["Hive Hub"] = true, ["Classic Minigame"] = true},
        UseEffect = function(a1) -- Line: 1470
            local v1, v2 = (require(game.ServerStorage.GameEffectsServer)).Run({Type = "UseDriveItem", Player = a1, Color = "Glitched"})
            return v1, v2
        end,
    }
)

stateData(
    "ComfortingVial",
    {
        DisplayName = "Comforting Vial",
        Description = "Grants 4 hours of Comforting Nectar. (Boosts: Blue Pollen, Convert Rate, Convert Rate at Hive)",
        DonatableToWindShrine = false,
        Capacity = 10,
        Usable = true,
        UseCooldown = 1,
        UseEffect = function(a1) -- Line: 1486
            local PlayerTools = require(game.ServerStorage.PlayerTools)

            if not PlayerTools.IsActive(a1) then
                return false
            end

            PlayerTools.GiveNectar(a1, "Comforting", 14400, PlayerTools.GetPosition(a1) or Vector3.new(0, 0, 0))

            return true
        end,
    }
)

stateData(
    "InvigoratingVial",
    {
        DisplayName = "Invigorating Vial",
        Description = "Grants 4 hours of Invigorating Nectar. (Boosts: Red Pollen, Convert Rate, Bee Attack)",
        DonatableToWindShrine = false,
        Capacity = 10,
        Usable = true,
        UseCooldown = 1,
        UseEffect = function(a1) -- Line: 1503
            local PlayerTools = require(game.ServerStorage.PlayerTools)

            if not PlayerTools.IsActive(a1) then
                return false
            end

            PlayerTools.GiveNectar(a1, "Invigorating", 14400, PlayerTools.GetPosition(a1) or Vector3.new(0, 0, 0))

            return true
        end,
    }
)

stateData(
    "MotivatingVial",
    {
        DisplayName = "Motivating Vial",
        Description = "Grants 4 hours of Motivating Nectar. (Boosts: Blue Pollen, Convert Rate, Bee Ability Rate)",
        DonatableToWindShrine = false,
        Capacity = 10,
        Usable = true,
        UseCooldown = 1,
        UseEffect = function(a1) -- Line: 1520
            local PlayerTools = require(game.ServerStorage.PlayerTools)

            if not PlayerTools.IsActive(a1) then
                return false
            end

            PlayerTools.GiveNectar(a1, "Motivating", 14400, PlayerTools.GetPosition(a1) or Vector3.new(0, 0, 0))

            return true
        end,
    }
)

stateData(
    "RefreshingVial",
    {
        DisplayName = "Refreshing Vial",
        Description = "Grants 4 hours of Refreshing Nectar. (Boosts: Red Pollen, Blue Convert Rate, Unique Instant Conversion)",
        DonatableToWindShrine = false,
        Capacity = 10,
        Usable = true,
        UseCooldown = 1,
        UseEffect = function(a1) -- Line: 1537
            local PlayerTools = require(game.ServerStorage.PlayerTools)

            if not PlayerTools.IsActive(a1) then
                return false
            end

            PlayerTools.GiveNectar(a1, "Refreshing", 14400, PlayerTools.GetPosition(a1) or Vector3.new(0, 0, 0))

            return true
        end,
    }
)

stateData(
    "SatisfyingVial",
    {
        DisplayName = "Satisfying Vial",
        Description = "Grants 4 hours of Satisfying Nectar. (Boosts: White Pollen, Red Convert Rate, Honey at Hive)",
        DonatableToWindShrine = false,
        Capacity = 10,
        Usable = true,
        UseCooldown = 1,
        UseEffect = function(a1) -- Line: 1554
            local PlayerTools = require(game.ServerStorage.PlayerTools)

            if not PlayerTools.IsActive(a1) then
                return false
            end

            PlayerTools.GiveNectar(a1, "Satisfying", 14400, PlayerTools.GetPosition(a1) or Vector3.new(0, 0, 0))

            return true
        end,
    }
)

stateData(
    "NectarShowerVial",
    {
        DisplayName = "Nectar Shower Vial",
        Description = "Grants 4 hours of all Nectar types to every player in the server!",
        DonatableToWindShrine = false,
        Capacity = 10,
        Usable = true,
        UseCooldown = 5,
        UseEffect = function(a1) -- Line: 1571
            local PlayerTools = require(game.ServerStorage.PlayerTools)

            if not PlayerTools.IsActive(a1) then
                return false
            end

            PlayerTools.AlertAll(a1.Name .. " popped open a Nectar Shower Vial!", "Rainbow")

            local u36 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("NectarTypes")).GetTypes()

            for k, v in pairs((PlayerTools.GetPlayers())) do
                task.spawn(function() -- Line: 1580; upvalues: u36 (val), PlayerTools (val), v (val)
                    local v1

                    for k, i in pairs(u36) do
                        if not PlayerTools.IsActive(v) then
                            break
                        end

                        v1 = PlayerTools.GetPosition(v) or Vector3.new(0, 0, 0)
                        PlayerTools.GiveNectar(v, k, 14400, v1, nil, "Nectar Shower Vial")
                        wait(1.25)
                    end
                end)
            end

            return true
        end,
    }
)

stateData(
    "PinkBalloon",
    {
        DisplayName = "Pink Balloon",
        Description = "Floats on the field for 3 minutes, storing and doubling pollen you collect beneath it. Then it floats to your hive!",
        Unhatchable = true,
        Usable = true,
        Capacity = 25,
        UseCooldown = 300,
        DonatableToWindShrine = false,
        HiveHubDisable = true,
        BannedPlaceTypes = {["Hive Hub"] = true, ["Classic Minigame"] = true},
        UseEffect = function(a1) -- Line: 1608
            return (require(((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("GameEffectsClient")))).Run({Type = "BalloonItem", BalloonType = "Pink", Player = a1})
        end,
    }
)

stateData(
    "RedBalloon",
    {
        DisplayName = "Red Balloon",
        Description = "Floats over the field for 3 minutes. Stores up to 5x your capacity and works best with Red flowers.",
        Unhatchable = true,
        Usable = true,
        Capacity = 25,
        UseCooldown = 300,
        DonatableToWindShrine = false,
        HiveHubDisable = true,
        BannedPlaceTypes = {["Hive Hub"] = true, ["Classic Minigame"] = true},
        UseEffect = function(a1) -- Line: 1629
            return (require(((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("GameEffectsClient")))).Run({Type = "BalloonItem", BalloonType = "Red", Player = a1})
        end,
    }
)

stateData(
    "WhiteBalloon",
    {
        DisplayName = "White Balloon",
        Description = "Floats over the field for 5m. Stores up to 10x your capacity and works best with White flowers.",
        Unhatchable = true,
        Usable = true,
        Capacity = 25,
        UseCooldown = 600,
        DonatableToWindShrine = false,
        HiveHubDisable = true,
        BannedPlaceTypes = {["Hive Hub"] = true, ["Classic Minigame"] = true},
        UseEffect = function(a1) -- Line: 1650
            return (require(((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("GameEffectsClient")))).Run({Type = "BalloonItem", BalloonType = "White", Player = a1})
        end,
    }
)

stateData(
    "BlackBalloon",
    {
        DisplayName = "Black Balloon",
        Description = "Floats over the field for 5m. Stores up to 25x your capacity and increases pollen inside x4.",
        Unhatchable = true,
        Usable = true,
        Capacity = 25,
        UseCooldown = 900,
        DonatableToWindShrine = false,
        HiveHubDisable = true,
        BannedPlaceTypes = {["Hive Hub"] = true, ["Classic Minigame"] = true},
        UseEffect = function(a1) -- Line: 1671
            return (require(((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("GameEffectsClient")))).Run({Type = "BalloonItem", BalloonType = "Black", Player = a1})
        end,
    }
)

stateData(
    "SoftWax",
    {
        DisplayName = "Soft Wax",
        PluralDisplayName = "Soft Waxes",
        WaxQuantityMax = 5,
        Description = "A squishy hunk of beeswax. Has a 100% chance to slightly improve a bee's Beequip.",
        DonatableToWindShrine = true,
        WaxEffect = function(a1, a2, a3) -- Line: 1685
            local Soft = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("WaxTypes")).Get("Soft")
            return require(game.ServerStorage.BeequipManager).UpgradeWaxEffect(a1, a2, Soft.ID, Soft.Upgrades, Soft.SuccessRate, Soft.DestroyOnFail, a3)
        end,
    }
)

stateData(
    "HardWax",
    {
        DisplayName = "Hard Wax",
        PluralDisplayName = "Hard Waxes",
        WaxQuantityMax = 5,
        Description = "A firm hunk of beeswax. Has a 60% chance to improve a bee's Beequip.",
        DonatableToWindShrine = true,
        WaxEffect = function(a1, a2, a3) -- Line: 1696
            local Hard = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("WaxTypes")).Get("Hard")
            return require(game.ServerStorage.BeequipManager).UpgradeWaxEffect(a1, a2, Hard.ID, Hard.Upgrades, Hard.SuccessRate, Hard.DestroyOnFail, a3)
        end,
    }
)

stateData(
    "CausticWax",
    {
        DisplayName = "Caustic Wax",
        PluralDisplayName = "Caustic Waxes",
        Description = "A glowing hunk of beeswax. Has a 25% chance to greatly improve a Beequip - but a 75% chance to DESTROY it!",
        DonatableToWindShrine = true,
        WaxEffect = function(a1, a2, a3) -- Line: 1706
            local Caustic = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("WaxTypes")).Get("Caustic")
            return require(game.ServerStorage.BeequipManager).UpgradeWaxEffect(a1, a2, Caustic.ID, Caustic.Upgrades, Caustic.SuccessRate, Caustic.DestroyOnFail, a3)
        end,
    }
)

stateData(
    "DebugWax",
    {
        DisplayName = "Debug Wax",
        PluralDisplayName = "Debug Waxes",
        WaxQuantityMax = 5,
        Description = "100% chance to greatly improve a Beequip.",
        DonatableToWindShrine = true,
        WaxEffect = function(a1, a2, a3) -- Line: 1717
            local Debug = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("WaxTypes")).Get("Debug")
            return require(game.ServerStorage.BeequipManager).UpgradeWaxEffect(a1, a2, Debug.ID, Debug.Upgrades, Debug.SuccessRate, Debug.DestroyOnFail, a3)
        end,
    }
)

stateData(
    "SwirledWax",
    {
        DisplayName = "Swirled Wax",
        PluralDisplayName = "Swirled Waxes",
        Description = "A spiraled hunk of beeswax. Used to redetermine the stats of a bee's Beequip.",
        DonatableToWindShrine = true,
        WaxEffect = function(a1, a2) -- Line: 1727
            return require(game.ServerStorage.BeequipManager).SwirledWaxEffect(a1, a2)
        end,
    }
)

stateData(
    "Turpentine",
    {
        DisplayName = "Turpentine",
        Description = "A strong solvent that can remove all Waxes from a bee's Beequip.",
        RemovesWaxes = true,
        DonatableToWindShrine = true,
        Capacity = 25,
        WaxEffect = function(a1, a2) -- Line: 1737
            return require(game.ServerStorage.BeequipManager).RemoveWaxes(a1, a2)
        end,
    }
)

v7 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("PlanterTypes"))

for k, v in pairs(v7.INVENTORY_ORDER) do
    v1 = v7.Get(v)
    InventoryCapacity = if not v1.Reusable then v1.InventoryCapacity or 10 else 1
    v3 = {DisplayName = v1.DisplayName, Title = v1.DisplayName, PlanterTypeDef = v1}
    PurchaseLimit = v1.PurchaseLimit or 0
    v3.PurchaseLimit = PurchaseLimit
    v3.PurchaseRequirements = v1.PurchaseRequirements
    v3.Ingredients = v1.Cost
    v3.HiveHubDisable = true
    v3.BannedPlaceTypes = {["Hive Hub"] = true, ["Classic Minigame"] = true}
    Description = v1.Description or "Planter test."
    v3.Description = Description
    PromoDescription = v1.PromoDescription or v1.Description or "Planter test"
    v3.PromoDescription = PromoDescription
    v3.Unhatchable = true
    v3.Usable = true
    v3.CarefulUsage = true
    v3.UseAction = "Place"
    v3.UseCooldown = 3
    v3.Capacity = InventoryCapacity
    v3.DonatableToWindShrine = false

    function v3.UseEffect(a1) -- Line: 1766; upvalues: v (val)
        return require(game.ServerStorage.Planters.PlanterManager).PlayerUsePlanterType(a1, v)
    end

    stateData(v .. "Planter", v3)
end

stateData(
    "Basic",
    {
        DisplayName = "Basic Egg",
        Description = "An ordinary bee egg. Usually hatches into a Basic Bee.",
        TrueEgg = true,
        RestrictedBeeTypes = {"Basic"},
        RarityRates = {
            Common = 0.87,
            Rare = 0.1,
            Epic = 0.025,
            Legendary = 0.005,
            Mythic = 0,
            Event = 0,
        },
        TraitRates = {Gifted = 0.004},
        DonatableToWindShrine = true,
    }
)

stateData(
    "Silver",
    {
        DisplayName = "Silver Egg",
        Description = "Hatches into a Rare, Epic, Legendary or Mythic Bee!",
        PromoDescription = "Usually hatches into a Rare Bee (64.9% chance). May be Epic (30%), Legendary (5%), or Mythic (0.1%).",
        DonatableToWindShrine = true,
        TrueEgg = true,
        TicketCost = 50,
        RarityRates = {
            Common = 0,
            Rare = 0.649,
            Epic = 0.3,
            Legendary = 0.05,
            Mythic = 0.001,
            Event = 0,
        },
        TraitRates = {Gifted = 0.004},
    }
)

stateData(
    "Gold",
    {
        DisplayName = "Gold Egg",
        Description = "Hatches into an Epic, Legendary, or Mythic bee!",
        PromoDescription = "Usually hatches into an Epic Bee (79% chance). May be Legendary (20%) or Mythic (1%).",
        DonatableToWindShrine = true,
        TrueEgg = true,
        TicketCost = 100,
        RarityRates = {
            Common = 0,
            Rare = 0,
            Epic = 0.79,
            Legendary = 0.2,
            Mythic = 0.01,
            Event = 0,
        },
        TraitRates = {Gifted = 0.004},
    }
)

stateData(
    "Diamond",
    {
        DisplayName = "Diamond Egg",
        Description = "Hatches into a Legendary or Mythic bee!",
        PromoDescription = "Usually hatches into a Legendary Bee (95% chance). Has a 5% chance to be Mythic.",
        DonatableToWindShrine = true,
        TicketCost = 400,
        TrueEgg = true,
        RarityRates = {
            Common = 0,
            Rare = 0,
            Epic = 0,
            Legendary = 0.95,
            Mythic = 0.05,
            Event = 0,
        },
        TraitRates = {Gifted = 0.004},
    }
)

stateData(
    "Mythic",
    {
        DisplayName = "Mythic Egg",
        Description = "Always hatches into a Mythic Bee!",
        DonatableToWindShrine = true,
        TicketCost = 2500,
        TrueEgg = true,
        RarityRates = {
            Common = 0,
            Rare = 0,
            Epic = 0,
            Legendary = 0,
            Mythic = 1,
            Event = 0,
        },
        TraitRates = {Gifted = 0.004},
    }
)

stateData(
    "Star",
    {
        DisplayName = "Star Egg",
        Description = "Hatches into a Gifted bee you don't currently have in your hive!",
        DonatableToWindShrine = true,
        TrueEgg = true,
        UnownedGifted = true,
        RarityRates = {
            Common = 0,
            Rare = 0,
            Epic = 0,
            Legendary = 0,
            Mythic = 0,
            Event = 0,
        },
        TraitRates = {Gifted = 1},
    }
)

stateData(
    "GiftedSilver",
    {
        DisplayName = "Gifted Silver Egg",
        Description = "Always hatches into a Gifted Rare, Epic, Legendary or Mythic bee!",
        DonatableToWindShrine = true,
        TrueEgg = true,
        RarityRates = {
            Common = 0,
            Rare = 0.649,
            Epic = 0.3,
            Legendary = 0.05,
            Mythic = 0.001,
            Event = 0,
        },
        TraitRates = {Gifted = 1},
    }
)

stateData(
    "GiftedGold",
    {
        DisplayName = "Gifted Gold Egg",
        Description = "Always hatches into a Gifted Epic, Legendary, or Mythic bee!",
        DonatableToWindShrine = true,
        TrueEgg = true,
        RarityRates = {
            Common = 0,
            Rare = 0,
            Epic = 0.79,
            Legendary = 0.2,
            Mythic = 0.01,
            Event = 0,
        },
        TraitRates = {Gifted = 1},
    }
)

stateData(
    "GiftedDiamond",
    {
        DisplayName = "Gifted Diamond Egg",
        Description = "Always hatches into a Gifted Legendary or Mythic bee!",
        DonatableToWindShrine = true,
        TrueEgg = true,
        RarityRates = {
            Common = 0,
            Rare = 0,
            Epic = 0,
            Legendary = 0.95,
            Mythic = 0.05,
            Event = 0,
        },
        TraitRates = {Gifted = 1},
    }
)

stateData(
    "GiftedMythic",
    {
        DisplayName = "Gifted Mythic Egg",
        Description = "Always hatches into a Gifted Mythic bee!",
        DonatableToWindShrine = true,
        TrueEgg = true,
        RarityRates = {
            Common = 0,
            Rare = 0,
            Epic = 0,
            Legendary = 0,
            Mythic = 1,
            Event = 0,
        },
        TraitRates = {Gifted = 1},
    }
)

stateData(
    "Choose-A-Mythic",
    {
        DisplayName = "Choose-A-Mythic Egg",
        Description = "Always hatches into a Mythic Bee of your choice!",
        DonatableToWindShrine = true,
        TrueEgg = true,
        RarityChoice = "Mythic",
        RarityRates = {
            Common = 0,
            Rare = 0,
            Epic = 0,
            Legendary = 0,
            Mythic = 1,
            Event = 0,
        },
        TraitRates = {Gifted = 0.004},
    }
)

stateData(
    "RoyalJelly",
    {
        DisplayName = "Royal Jelly",
        PluralDisplayName = "Royal Jellies",
        Description = "Transforms a bee into a random Rare, Epic, or Legendary.",
        DonatableToWindShrine = true,
        Transform = true,
        CanReroll = true,
        AutoJelly = true,
        RarityRates = {
            Common = 0,
            Rare = 0.6999599999999999,
            Epic = 0.27,
            Legendary = 0.03,
            Mythic = 4e-05,
            Event = 0,
        },
        MutationRate = 0.01,
        PersistentMutationRate = 0.0002,
        TraitRates = {Gifted = 0.004},
    }
)

stateData(
    "StarJelly",
    {
        DisplayName = "Star Jelly",
        PluralDisplayName = "Star Jellies",
        Description = "Transforms a bee into a random Gifted Rare, Epic, or Legendary.",
        DonatableToWindShrine = true,
        Transform = true,
        CanReroll = true,
        AutoJelly = true,
        RarityRates = {
            Common = 0,
            Rare = 0.6999599999999999,
            Epic = 0.27,
            Legendary = 0.03,
            Mythic = 4e-05,
            Event = 0,
        },
        MutationRate = 0.01,
        PersistentMutationRate = 0.0002,
        TraitRates = {Gifted = 1},
        OnUse = function(a1, a2) -- Line: 2012
            pcall(function() -- Line: 2013; upvalues: a2 (ref), a1 (val)
                a2 = a2
                    * (((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Config")):WaitForChild("StickerChanceMultiplier").Value
                local v1 = 0.001

                if a2 and a2 > 1 then
                    v1 = 1 - math.pow(1 - v1, a2)
                end

                if math.random() < v1 then
                    local v2 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Utils")):WaitForChild("Utils").DateToStarSign)()
                    local Character = a1.Character and a1.Character:FindFirstChild("HumanoidRootPart")
                    local Spawn = require(game.ServerStorage:WaitForChild("StickerDiscoveryService")).Spawn
                    local v3 = {
                        Source = "Star Jelly Beam",
                        VisibleSource = "Star Jelly",
                        Message = "Oh! Something was in that Star Jelly.",
                        Pos = Character and Character.Position,
                    }

                    Spawn(a1, v2 .. " Star Sign", v3)
                end
            end)
        end,
    }
)

stateData(
    "MythicJelly",
    {
        DisplayName = "Mythic Jelly",
        PluralDisplayName = "Mythic Jellies",
        Description = "Always transforms a bee into a random Mythic!",
        DonatableToWindShrine = true,
        Transform = true,
        CanReroll = true,
        RarityRates = {
            Common = 0,
            Rare = 0,
            Epic = 0,
            Legendary = 0,
            Mythic = 1,
            Event = 0,
        },
        MutationRate = 0.01,
        PersistentMutationRate = 0.0002,
        TraitRates = {Gifted = 0.004},
    }
)

for i, i2 in ipairs((BeeTypes:GetSorted())) do
    v1 = {BeeType = i2}

    if i2 == "Honey" then
        v1.DonatableToWindShrine = true
    end

    stateData(v1)
end

stateData(
    "Eviction",
    {
        DisplayName = "Eviction",
        Description = "Removes a bee from the hive.",
        Transform = true,
        Hidden = false,
        HideRow = true,
        RBCDisable = true,
        CellType = "Empty",
    }
)

stateData(
    "CheaterFlag",
    {
        DisplayName = "Cheater Flag",
        Description = "This account has been marked for cheating. If you feel this was a false flag please message hkgkhjifkol.",
        Hidden = true,
        System = true,
        Unhatchable = true,
    }
)

stateData(
    "AccountWipe",
    {
        DisplayName = "Account Wipe",
        Description = "This account has been wiped for cheating. If you feel this was a false flag please message hkgkhjifkol.",
        Hidden = true,
        System = true,
        Unhatchable = true,
    }
)

stateData(
    "SysHoney",
    {
        DisplayName = "Honey",
        Description = "",
        Hidden = false,
        System = true,
        Unhatchable = true,
    }
)

stateData(
    "Xmas2020Tracker",
    {
        DisplayName = "Xmas 2020 Quest Tracker",
        Description = "",
        Hidden = true,
        System = true,
        Unhatchable = true,
    }
)

stateData(
    "Xmas2020GiftBox",
    {
        DisplayName = "Xmas 2020 Quest Tracker",
        Description = "",
        Hidden = true,
        System = true,
        Unhatchable = true,
    }
)

stateData(
    "Xmas2020BundleTrack",
    {
        DisplayName = "Xmas 2020 Bundle Tracker",
        Description = "",
        Hidden = true,
        System = true,
        Unhatchable = true,
    }
)

stateData(
    "Xmas2021Tracker",
    {
        DisplayName = "Xmas 2021 Quest Tracker",
        Description = "",
        Hidden = true,
        System = true,
        Unhatchable = true,
    }
)

stateData(
    "Xmas2021GiftBox",
    {
        DisplayName = "Xmas 2021 Quest Tracker",
        Description = "",
        Hidden = true,
        System = true,
        Unhatchable = true,
    }
)

stateData(
    "Xmas2021BundleTrack",
    {
        DisplayName = "Xmas 2021 Bundle Tracker",
        Description = "",
        Hidden = true,
        System = true,
        Unhatchable = true,
    }
)

stateData(
    "Xmas2022Tracker",
    {
        DisplayName = "Xmas 2021 Quest Tracker",
        Description = "",
        Hidden = true,
        System = true,
        Unhatchable = true,
    }
)

stateData(
    "Xmas2022GiftBox",
    {
        DisplayName = "Xmas 2022 Quest Tracker",
        Description = "",
        Hidden = true,
        System = true,
        Unhatchable = true,
    }
)

stateData(
    "Xmas2022BundleTrack",
    {
        DisplayName = "Xmas 2021 Bundle Tracker",
        Description = "",
        Hidden = true,
        System = true,
        Unhatchable = true,
    }
)

stateData(
    "Xmas2024Tracker",
    {
        DisplayName = "Quest Tracker",
        Description = "",
        Hidden = true,
        System = true,
        Unhatchable = true,
    }
)

stateData(
    "Xmas2024GiftBox",
    {
        DisplayName = "Quest Tracker",
        Description = "",
        Hidden = true,
        System = true,
        Unhatchable = true,
    }
)

stateData(
    "Xmas2024BundleTrack",
    {
        DisplayName = "Bundle Tracker",
        Description = "",
        Hidden = true,
        System = true,
        Unhatchable = true,
    }
)

stateData(
    "Xmas2024BTracker",
    {
        DisplayName = "Quest Tracker",
        Description = "",
        Hidden = true,
        System = true,
        Unhatchable = true,
    }
)

stateData(
    "Xmas2025Tracker",
    {
        DisplayName = "Quest Tracker",
        Description = "",
        Hidden = true,
        System = true,
        Unhatchable = true,
    }
)

stateData(
    "GamesEventSilver",
    {
        DisplayName = "\"The Games\" Silver",
        HideRow = true,
        System = true,
        Unhatchable = true,
        OnGive = function(a1, a2, a3) -- Line: 2197
            if not a3 then
                return
            end

            require(game.ServerStorage.PlayerTools).Alert(a3, "⛳ You've earned a ROBLOX \"The Games\" Silver! 🏆")

            local u12 = {2405942858278797, 2319866042256962, 1542941371970028}
            local u18 = a1.Eggs.GamesEventSilver or 0

            if u18 >= 1 and u18 <= #u12 then
                local BadgeService = game:GetService("BadgeService")
                pcall(function() -- Line: 2204; upvalues: BadgeService (val), a3 (val), u12 (val), u18 (val)
                    BadgeService:AwardBadge(a3.userId, u12[u18])
                end)

                warn("should award badge", u12[u18])
            end
        end,
    }
)

stateData(
    "GamesEventShine",
    {
        DisplayName = "ROBLOX \"The Games\" Shine",
        HideRow = true,
        System = true,
        Unhatchable = true,
        TokenColor = Color3.fromRGB(138, 138, 138),
        OnGive = function(a1, a2, a3) -- Line: 2221
            if not a3 then
                return
            end

            local u3 = {3192957900724803, 832007155053848, 818810142005219, 734800433228557, 1781056303372269}
            local u11 = a1.Eggs.GamesEventShine or 0

            if u11 >= 1 and u11 <= #u3 then
                local BadgeService = game:GetService("BadgeService")
                pcall(function() -- Line: 2233; upvalues: BadgeService (val), a3 (val), u3 (val), u11 (val)
                    BadgeService:AwardBadge(a3.userId, u3[u11])
                end)

                print("should award badge", u3[u11])
            end
        end,
    }
)

stateData(
    "HolidayEventToken",
    {
        DisplayName = "Roblox Winter Spotlight Standard Token",
        HideRow = true,
        System = true,
        Unhatchable = true,
        TokenColor = Color3.fromRGB(138, 138, 138),
        OnGive = function(a1, a2, a3) -- Line: 2250
            task.spawn(function() -- Line: 2251; upvalues: a3 (val)
                if a3 then
                    local BadgeService = game:GetService("BadgeService")
                    pcall(function() -- Line: 2255; upvalues: BadgeService (val), a3 (upval)
                        BadgeService:AwardBadge(a3.userId, 1059976926838216)
                    end)
                end
            end)
        end,
    }
)

for k2, j in pairs(u2117) do
    j.Name = k2
    v7 = script:FindFirstChild(k2 .. "Icon")

    if j.SpecialMutationIcon and script:FindFirstChild("SpecialMutaTreats") then
        v1 = script.SpecialMutaTreats:FindFirstChild(j.SpecialMutationIcon)

        if v1 and v1:IsA("Decal") then
            j.Icon = v1.Texture
        end
    end

    if j.Icon then
        if j.Icon then
            if not j.Icon then
                j.Icon = "rbxassetid://1471846464"
            end
        elseif j.Transform then
            j.Icon = "rbxassetid://1471882621"
        elseif not j.Icon then
            j.Icon = "rbxassetid://1471846464"
        end
    elseif v7 then
        j.Icon = v7.Texture
    elseif j.Icon then
        if not j.Icon then
            j.Icon = "rbxassetid://1471846464"
        end
    elseif j.Transform then
        j.Icon = "rbxassetid://1471882621"
    elseif not j.Icon then
        j.Icon = "rbxassetid://1471846464"
    end

    v7 = script:FindFirstChild(k2 .. "IconSquare")

    if not v7 then
        j.ProportionateIcon = j.Icon
    else
        j.ProportionateIcon = j.Icon
        j.Icon = v7.Texture
    end
end

local PlayerActives = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("PlayerActives"))
local RunService = game:GetService("RunService")
local v8 = {}

for k3 in pairs(u2117) do
    table.insert(v8, k3)
end

for i3, k4 in ipairs(v8) do
    v2 = u2117[k4]

    if v2 and v2.Usable then
        v3 = v2.UseEffect
            and RunService:IsServer()
                and function(a1) -- Line: 2296; upvalues: k4 (val)
                    local v1, v2, v3 = require(game.ServerStorage.ItemUseUtil).PlayerUse(a1, k4)
                    return v1, v2, v3
                end
            or nil
        v4 = if not v2.FreeUse then
            not v2.UseCost and {
                Category = "Eggs",
                Type = k4,
                Amount = 1,
                Alert = false,
                Logged = false,
            }
                or v2.UseCost
        else
            nil
        v5 = PlayerActives.new({
            Name = v2.DisplayName,
            Type = k4,
            Cooldown = v2.UseCooldown,
            AutoCooldown = v2.AutoCooldown,
            AutoInterval = v2.AutoInterval,
            CanAutoPress = v2.CanAutoPress,
            Action = v3,
            Cost = v4,
            SaveOnUse = v2.SaveOnUse,
            HiveHubDisable = v2.HiveHubDisable,
            BannedPlaceTypes = v2.BannedPlaceTypes,
            Icon = v2.Icon,
        })

        if v2.ClientUseEffect then
            v5.ClientEffect = v2.ClientUseEffect
        end

        v2.PlayerActive = v5

        if RunService:IsClient() then
            v5:ClientLoad()
        end
    end
end

function v6.GetOrderedNames(a1) -- Line: 2336; upvalues: u2121 (val)
    return u2121
end

function v6.PickRandomCellType(a1, a2, a3, a4) -- Line: 2340; upvalues: u2117 (val), HCCellTypes (val)
    local v1 = u2117[a2]

    if not v1 then
        return nil
    end

    if v1.CellType then
        return v1.CellType
    end

    if not a4 then
        local v2
        local RarityRates = v1.RarityRates
        local v3 = math.random()
        a4 = "Legendary"

        for i, v in ipairs({"Common", "Rare", "Epic", "Legendary", "Mythic", "Event"}) do
            v2 = RarityRates[v]

            if v2 and v2 > 0 then
                v3 = v3 - v2

                if v3 <= 0 then
                    a4 = v
                    break
                end
            end
        end
    end

    local RarityPool = HCCellTypes:GetRarityPool(a4)

    return RarityPool[math.random(1, #RarityPool)]
end

function v6.GetTypes(a1) -- Line: 2369; upvalues: u2117 (val)
    return u2117
end

function v6.GetType(a1, a2) -- Line: 2373; upvalues: u2117 (val)
    return u2117[a2]
end

function v6.Get(a1) -- Line: 2377; upvalues: u2117 (val)
    return u2117[a1]
end

function v6.Exists(a1) -- Line: 2381; upvalues: u2117 (val)
    return u2117[a1] ~= nil
end

return v6