--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Progression.DigitalBeeQuests
-- Decompile time: 8.58 ms

local u0 = {}
local u1 = {
    ["&"] = "rbxassetid://5892392292",
    ["*"] = "rbxassetid://5892394733",
    ["{"] = "rbxassetid://5892395910",
    ["?"] = "rbxassetid://5892396760",
    ["~"] = "rbxassetid://5892397746",
}
u1.S = script:FindFirstChild("LetterS") and script.LetterS.Texture or ""
u1.D = script:FindFirstChild("LetterD") and script.LetterD.Texture or ""
u1.C = script:FindFirstChild("LetterC") and script.LetterC.Texture or ""
u1.M = script:FindFirstChild("LetterM") and script.LetterM.Texture or ""

spawn(function() -- Line: 13; upvalues: u1 (val)
    local v1
    local ContentProvider = game:GetService("ContentProvider")
    local Sounds = script:FindFirstChild("Sounds")
    local v2 = Sounds and {Sounds} or {}

    for k, v in pairs(u1) do
        v1 = Instance.new("Decal")
        v1.Texture = v

        table.insert(v2, v1)
    end

    ContentProvider:PreloadAsync(v2)
end)

local GlitchFX = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("GlitchFX"))
local MusicPlayer = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("MusicPlayer"))
local Events = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))

function u0.AnimateBookReward() -- Line: 28
    local v1 = script.HowToProgramBASIC:Clone()
    local v2 = v1.Size * 1.5
    local v3 = v1.Orientation + Vector3.new(0, 360, 0)
    v1.Size = v2 * 0.01
    v1.Parent = game.Workspace
    local TweenService = game:GetService("TweenService")

    TweenService:Create(
        v1,
        TweenInfo.new(2.5, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out),
        {Size = v2}
    ):Play()

    TweenService:Create(
        v1,
        TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
        {Orientation = v3}
    ):Play()
end

function u0.UserIDToPassword(a1) -- Line: 42
    local v1
    local v2 = (1 + (a1 % 65536 * 65536 + math.floor(a1 / 65536))) * (1 + a1) % 4294967296
    local v3 = Random.new(v2)
    v2 = {"&", "*", "{", "?", "~"}
    local v4 = ""

    for i = 1, 4 do
        v1 = v3:NextInteger(1, #v2)
        v4 = v4 .. v2[v1]

        table.remove(v2, v1)
    end

    return v4
end

function u0.GetLocalPlayerPassword() -- Line: 62; upvalues: u0 (val)
    local LocalPlayer = game:GetService("Players").LocalPlayer

    if LocalPlayer then
        return u0.UserIDToPassword(LocalPlayer.UserId)
    end

    return nil
end

local u126 = {}

u126["Dandelion Field"] = function() -- Line: 72; upvalues: GlitchFX (val)
    local Stem = game.Workspace.Decorations.Dandelion1.Stem
    local Stem_2 = game.Workspace.Decorations["Big Dandelion"].Stem
    local v1 = game.Workspace.FlowerZones["Dandelion Field"]

    GlitchFX.GlitchPartColor(Stem)
    GlitchFX.GlitchPartColor(Stem_2)
    GlitchFX.AuraAroundPart(Stem, 1, 2)
    GlitchFX.AuraAroundPart(Stem_2, 1, 2)
    GlitchFX.AuraAroundPart(v1, 1, 5)
end

u126["Blue Flower Field"] = function() -- Line: 83; upvalues: GlitchFX (val)
    local Color3Value
    GlitchFX.AuraAroundPart(game.Workspace.FlowerZones["Blue Flower Field"], 1, 5, nil, 12)

    for i = 1, 5 do
        if math.random() < 0.4 then
            for i2, v in ipairs(game.Workspace.Decorations.Misc["Blue Flower " .. i]:GetChildren()) do
                if not v:FindFirstChild("ColorTag") then
                    Color3Value = Instance.new("Color3Value")
                    Color3Value.Name = "ColorTag"
                    Color3Value.Value = v.Color
                    Color3Value.Parent = v
                end

                GlitchFX.GlitchPartColor(v, v.ColorTag.Value)
            end
        end
    end
end

local u129 = nil

function u0.GetScene() -- Line: 104; upvalues: u129 (ref)
    return u129
end

function u0.LoadScene() -- Line: 108; upvalues: u129 (ref), GlitchFX (val), Events (val), u1 (val), u0 (val)
    local Color3Value

    if u129 then
        return u129
    end

    local v1 = {}
    u129 = v1
    v1.PCPlatform = workspace.Toys.DBScreenShow.Platform
    v1.DBCave = workspace.Map.Buildings.DBCave
    v1.PCScreen = v1.DBCave.DBCWindow
    v1.PCFrame = v1.DBCave.Frame
    v1.PCRevealed = true
    v1.DBSpawnPos = workspace.Map.Buildings.DBCave.DBSpawn

    function v1:RevealPC() -- Line: 121
        self.PCScreen.Glass.Transparency = 0.5

        for i, v in ipairs(self.PCScreen:GetChildren()) do
            if v.Name == "Dot" then
                v.Transparency = 1
            end
        end

        self.PCPlatform.Transparency = 0
        self.PCPlatform.Circle.Transparency = 0
        self.PCPlatform.Circle.SurfaceGui.TextLabel.Visible = true
    end

    function v1:HidePC() -- Line: 132
        if self.PCRevealed then
            self.PCRevealed = false
            self.PCScreen.Glass.Transparency = 0

            for i, v in ipairs(self.PCScreen:GetChildren()) do
                if v.Name == "Dot" then
                    v.Transparency = 0
                end
            end

            self.PCPlatform.Transparency = 1
            self.PCPlatform.Circle.Transparency = 1
            self.PCPlatform.Circle.SurfaceGui.TextLabel.Visible = false
        end
    end

    v1.Walls = {
        v1.DBCave.DBCaveLeft,
        v1.DBCave.DBCaveTop2,
        v1.DBCave.DBCaveRight,
        v1.DBCave.DBCaveFloor,
        v1.DBCave.DBCaveBack,
    }
    v1.WallSmilies = {
        v1.DBCave.DBCaveLeftSmiley,
        v1.DBCave.DBCaveTopSmiley,
        v1.DBCave.DBCaveRightSmiley,
    }

    for i, v in ipairs(v1.Walls) do
        Color3Value = Instance.new("Color3Value")
        Color3Value.Name = "OGColor"
        Color3Value.Value = v.Color
        Color3Value.Parent = v
    end

    local Texture = script.SadFace.Texture
    local Texture_2 = script.HappyFace.Texture

    function v1:SetVisibleSmileyCount(a2) -- Line: 162; upvalues: Texture_2 (val), Texture (val)
        local Decal, Decal_2
        local v1 = 1

        while v1 <= a2 do
            Decal = self.WallSmilies[v1].Decal
            Decal.Texture = Texture_2
            Decal.Color3 = Color3.fromRGB(255, 0, 255)
            v1 = v1 + 1
        end

        v1 = a2 + 1

        while v1 <= #self.WallSmilies do
            Decal_2 = self.WallSmilies[v1].Decal
            Decal_2.Texture = Texture
            Decal_2.Color3 = Color3.fromRGB(255, 255, 255)
            v1 = v1 + 1
        end
    end

    function v1:AnimSmileyInit(a2) -- Line: 179; upvalues: Texture (val)
        local Decal
        local v1 = Color3.fromRGB(12, 23, 95)
        self.Walls[4].Color = v1
        self.Walls[5].Color = v1

        if not a2 then
            wait(0.15)
        end

        local v2 = 1
        local v3, v4 = self, a2

        while v2 <= #v3.WallSmilies do
            Decal = v3.WallSmilies[v2].Decal
            Decal.Texture = Texture
            v3.Walls[v2].Color = v1
            Decal.Color3 = Color3.fromRGB(255, 255, 255)

            if not v4 then
                if v2 == 2 then
                    v3:PlaySound("Error")
                end

                wait(0.15)
            end

            v2 = v2 + 1
        end
    end

    function v1.ShowGlitchAuraAroundPlayer(a1, a2) -- Line: 205; upvalues: GlitchFX (upval)
        local LocalPlayer = a2 or game:GetService("Players").LocalPlayer

        if not LocalPlayer.Character then
            return false
        end

        local PrimaryPart = LocalPlayer.Character.PrimaryPart

        if not PrimaryPart then
            return false
        end

        GlitchFX.AuraAroundPart(PrimaryPart, 3, nil, nil, 13)

        return true
    end

    function v1.PCViewStart(a1) -- Line: 218
        local LocalCameraTools = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("LocalCameraTools"))

        if LocalCameraTools.GetActiveCamState() ~= "DigitalBeeCutscene" then
            if not game:GetService("Players").LocalPlayer then
                return nil
            end

            LocalCameraTools.SetActiveCamState("DigitalBeeCutscene")
        end
    end

    function v1.PCViewStop(a1) -- Line: 227
        local LocalCameraTools = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("LocalCameraTools"))

        if LocalCameraTools.GetActiveCamState() == "DigitalBeeCutscene" then
            if not game:GetService("Players").LocalPlayer then
                return nil
            end

            LocalCameraTools.SetActiveCamState("Default")
        end
    end

    function v1.PlaySound(a1, a2) -- Line: 236
        script.Sounds["Sound" .. a2]:Play()
    end

    function v1:DBSpawnInCave(a2) -- Line: 239; upvalues: Events (upval), GlitchFX (upval)
        Events.ClientCall("DigitalBeeEvent", "CreateBee")

        self.Bee = Events.ClientCall("FetchDigitalBeeModel")
        task.spawn(function() -- Line: 243; upvalues: self (val), GlitchFX (upval)
            while wait(2 + math.random() * 2) do
                if not self.Bee or not self.Bee.Parent then
                    break
                end

                GlitchFX.GlitchImageGui(self.Bee.FaceGui.Frame.ImageLabel)
            end
        end)
    end

    function v1.DBAnimateSpin(a1, a2) -- Line: 250; upvalues: Events (upval)
        Events.ClientCall(
            "DigitalBeeEvent",
            "AnimateSpin",
            {Dur = a2 or 1}
        )
    end

    function v1:DBGlitchColors() -- Line: 256; upvalues: GlitchFX (upval)
        if self.Bee then
            GlitchFX.GlitchDigitalColors(self.Bee)
        end
    end

    function v1:DBShowChar(a2) -- Line: 262; upvalues: u1 (upval)
        local v1 = if a2 then u1[a2] else "http://www.roblox.com/asset/?id=5837382928"

        if self.Bee then
            self.Bee.FaceGui.Frame.ImageLabel.Image = v1
        end
    end

    function v1:DBShowPassword(a2) -- Line: 269; upvalues: u0 (upval), GlitchFX (upval)
        local v1 = a2 or u0.GetLocalPlayerPassword()
        GlitchFX.AuraAroundPart(self.DBSpawnPos, 2, 2, nil, 13)
        wait(1)
        self:PlaySound("Melody1")

        for i = 1, (string.len(v1)) do
            self:DBShowChar((string.sub(v1, i, i)))
            wait(1.2)
        end

        self:DBShowChar(nil)
        GlitchFX.AuraAroundPart(self.DBSpawnPos, 2, 2, nil, 13)
    end

    function v1:DBShowFieldInitials(a2) -- Line: 282; upvalues: GlitchFX (upval)
        local v1
        _, v1 = require(script.DBQFinalPuzzle).GetLocalUserPassword()

        GlitchFX.AuraAroundPart(self.DBSpawnPos, 2, 2, nil, 13)
        wait(1)
        self:PlaySound("Melody2")

        local v2 = #v1

        for i = 1, v2 do
            self:DBShowChar((string.sub(v1[i], 1, 1)))
            wait(1.2)
        end

        self:DBShowChar(nil)
        GlitchFX.AuraAroundPart(self.DBSpawnPos, 2, 2, nil, 13)
    end

    function v1.DBBeginDBQ3FieldPuzzle(a1) -- Line: 296; upvalues: Events (upval), u0 (upval)
        Events.ClientCall(
            "DigitalBeeEvent",
            "BeginDBQ3FieldPuzzle",
            {}
        )

        task.spawn(function() -- Line: 299; upvalues: a1 (val), u0 (upval)
            local v1 = require(script.DBQ3FieldPuzzle).GetLocalUserPassword()
            local v2 = {}

            table.insert(v2, (string.sub(v1, 1, 1)))
            table.insert(v2, (string.sub(v1, 2, 2)))
            table.insert(v2, (string.sub(v1, 3, 3)))

            local v3 = 1

            repeat
                v3 = (v3 + 1 - 1) % #v2 + 1
                a1:DBShowChar(v2[v3])
                wait(0.75 + math.random() * 0.75)
            until u0.GetStep() ~= 4

            a1:DBShowChar()
        end)
    end
end

local u132 = {}
u132[0] = {
    ReloadClient = function() -- Line: 321; upvalues: u129 (ref)
        u129:HidePC()
    end,
}
u132[1] = {
    InitClient = function() -- Line: 327; upvalues: u129 (ref), GlitchFX (val)
        local v1 = u129
        GlitchFX.AuraAroundPart(workspace.Shops.BasicShop.Items["Strange Goggles"], 2, nil, nil, 20)
        v1:RevealPC()
    end,
    InitServer = function(a1) -- Line: 334
    end,
    ReloadClient = function() -- Line: 335; upvalues: u129 (ref)
        u129:RevealPC()
    end,
    ReloadServer = function(a1) -- Line: 339
    end,
    CompleteClient = function() -- Line: 340
    end,
    CompleteServer = function(a1) -- Line: 341
    end,
    RevealARClient = function() -- Line: 342; upvalues: u129 (ref)
        u129:RevealPC()
    end,
    RevealARServer = function(a1) -- Line: 346
    end,
    HideARClient = function() -- Line: 347
    end,
}
u132[2] = {
    InitClient = function() -- Line: 350; upvalues: MusicPlayer (val), u129 (ref), GlitchFX (val), u0 (val)
        MusicPlayer.SetSilence(true)

        local v1 = u129
        local DBSpawnPos = v1.DBSpawnPos

        v1:RevealPC()
        GlitchFX.AuraAroundPart(DBSpawnPos, 2, 2, nil, 13)
        v1:PCViewStart()
        wait(0.25)
        GlitchFX.AuraAroundPart(DBSpawnPos, 2, 2, nil, 13)
        wait(0.4)
        v1:PlaySound("Startup")
        v1:DBSpawnInCave()
        require(script.DBQPasswordPuzzle).InitializeGlyphs()
        v1:DBGlitchColors()
        v1:DBAnimateSpin(1.75)
        wait(1)
        GlitchFX.AuraAroundPart(DBSpawnPos, 2, 2, nil, 13)
        wait(1)
        GlitchFX.AuraAroundPart(DBSpawnPos, 2, 2, nil, 13)
        wait(1.2)
        v1:AnimSmileyInit()
        GlitchFX.AuraAroundPart(DBSpawnPos, 2, 2, nil, 13)
        wait(1)
        v1:DBShowPassword()
        GlitchFX.AuraAroundPart(DBSpawnPos, 2, 2, nil, 13)
        wait(2)
        v1:PCViewStop()
        MusicPlayer.SetSilence(false)

        task.spawn(function() -- Line: 379; upvalues: u0 (upval)
            while wait(2 + math.random() * 6) do
                if u0.GetStep() ~= 2 then
                    return
                end

                u0.GlitchFieldFX("Dandelion Field")
            end
        end)
    end,
    InitServer = function(a1) -- Line: 389
    end,
    ReloadClient = function() -- Line: 390; upvalues: u129 (ref), u0 (val)
        local v1 = u129
        v1:RevealPC()
        v1:DBSpawnInCave(true)
        v1:AnimSmileyInit(true)
        require(script.DBQPasswordPuzzle).InitializeGlyphs()

        task.spawn(function() -- Line: 397; upvalues: u0 (upval)
            while wait(2 + math.random() * 6) do
                if u0.GetStep() ~= 2 then
                    return
                end

                u0.GlitchFieldFX("Dandelion Field")
            end
        end)
    end,
    ReloadServer = function(a1) -- Line: 407
    end,
    CompleteClient = function() -- Line: 408
    end,
    CompleteServer = function(a1) -- Line: 409
    end,
    RevealARClient = function() -- Line: 410; upvalues: u129 (ref)
        u129:RevealPC()
    end,
    RevealARServer = function(a1) -- Line: 414
    end,
    HideARClient = function() -- Line: 415
    end,
}
u132[3] = {
    InitClient = function() -- Line: 418; upvalues: GlitchFX (val)
        GlitchFX.AuraAroundPart(script.DBRoyalJellyPos, 3, nil, nil, 13)
    end,
    InitServer = function(a1) -- Line: 422
        local LootRing = require(game.ServerStorage.LootRing)
        local v1 = {}

        for i = 1, 8 do
            table.insert(
                v1,
                {Category = "Honey", Amount = 64, BufferMsg = true, VisibleSource = "?NULL"}
            )
        end

        LootRing.Spawn(
            v1,
            script.DBRoyalJellyPos.Position,
            {a1},
            false,
            60
        )

        wait(0.25)

        v1 = {
            Dur = 60,
            Pos = script.DBRoyalJellyPos.Position,
            Item = {Category = "Eggs", Type = "RoyalJelly", Amount = 1, VisibleSource = "?NULL"},
            Targets = {a1},
            Unlinkable = true,
        }
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("Collectibles")).Make(v1)
    end,
    ReloadClient = function() -- Line: 449; upvalues: u129 (ref)
        local v1 = u129
        v1:RevealPC()
        v1:DBSpawnInCave(true)
        v1:AnimSmileyInit(true)
    end,
}
u132[4] = {
    InitClient = function() -- Line: 458; upvalues: MusicPlayer (val), u129 (ref), GlitchFX (val)
        require(script.DBQ3FieldPuzzle).InitializeGlyphs()
        MusicPlayer.SetSilence(true)

        local v1 = u129
        v1:PCViewStart()
        wait(0.6)
        GlitchFX.AuraAroundPart(v1.Walls[1], 1.5, 2, nil, 13)
        wait(0.4)
        v1:PlaySound("Glitch")
        wait(0.2)
        GlitchFX.AuraAroundPart(v1.Walls[1], 1.5, 2, nil, 13)
        GlitchFX.AuraAroundPart(v1.WallSmilies[1], 1.5, 2, nil, 13)
        wait(0.5)
        GlitchFX.AuraAroundPart(v1.WallSmilies[1], 1.5, 2, nil, 13)
        v1:SetVisibleSmileyCount(1)
        wait(1.3)
        GlitchFX.AuraAroundPart(v1.DBSpawnPos, 2, 2, nil, 13)
        v1:DBGlitchColors()
        v1:PlaySound("Melody1")
        v1:DBAnimateSpin(1.75)
        wait(0.5)
        v1:DBBeginDBQ3FieldPuzzle()
        wait(1.25)
        GlitchFX.AuraAroundPart(v1.DBSpawnPos, 2, 2, nil, 13)
        wait(2)
        MusicPlayer.SetSilence(false)
        v1:PCViewStop()
    end,
    ReloadClient = function() -- Line: 487; upvalues: u129 (ref)
        local u0 = u129
        u0:RevealPC()
        u0:DBSpawnInCave(true)
        u0:AnimSmileyInit(true)
        u0:SetVisibleSmileyCount(1)
        require(script.DBQ3FieldPuzzle).InitializeGlyphs()

        task.spawn(function() -- Line: 495; upvalues: u0 (val)
            wait(3)
            u0:DBBeginDBQ3FieldPuzzle()
        end)
    end,
}
u132[5] = {
    InitClient = function() -- Line: 503; upvalues: GlitchFX (val), u129 (ref)
        GlitchFX.AuraAroundPart(script.TFCenter1, 3, nil, nil, 13)
        GlitchFX.AuraAroundPart(script.TFCenter2, 3, nil, nil, 13)
        GlitchFX.AuraAroundPart(script.TFCenter3, 3, nil, nil, 13)

        local v1 = u129
        v1:DBShowChar()
        GlitchFX.AuraAroundPart(v1.Bee, 2, 2, nil, 13)
    end,
    InitServer = function(a1) -- Line: 512
        local Zone = require(game.ServerStorage.PlayerTools).PlayerToFlowerZone(a1)
            or require(game.ServerStorage.FlowerTools):GetZone("Clover Field")
        local CenterPoint = Zone.CenterPoint
        local LootRing = require(game.ServerStorage.LootRing)
        local v1 = {}

        for i = 1, 8 do
            table.insert(
                v1,
                {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 1,
                    BufferMsg = true,
                    VisibleSource = "0x4C4F4C",
                }
            )
        end

        LootRing.Spawn(
            v1,
            CenterPoint,
            {a1},
            false,
            60
        )

        wait(0.25)

        ;(require(((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("Collectibles")))).Make({
            Dur = 60,
            Pos = CenterPoint,
            Item = {Category = "Eggs", Type = "RoyalJelly", Amount = 1, VisibleSource = "0x4C4F4C"},
            Targets = {a1},
            Unlinkable = true,
        })

        v1 = require(game.ServerStorage.DigitalBeeManager).FetchBee(a1)

        if v1 then
            v1.Phase = "Step6"
            v1:AnimateSpin({Dur = 1})
            v1:TeleportToSpawn()
        end
    end,
    ReloadClient = function() -- Line: 548; upvalues: u129 (ref)
        local v1 = u129
        v1:RevealPC()
        v1:DBSpawnInCave(true)
        v1:AnimSmileyInit(true)
        v1:SetVisibleSmileyCount(1)
    end,
}
u132[6] = {
    InitClient = function() -- Line: 558; upvalues: MusicPlayer (val), u129 (ref), GlitchFX (val), u0 (val)
        require(script.DBQFinalPuzzle).InitializeGlyphs()
        MusicPlayer.SetSilence(true)

        local v1 = u129
        v1:PCViewStart()
        wait(0.6)
        GlitchFX.AuraAroundPart(v1.Walls[2], 1.5, 2, nil, 13)
        wait(0.6)
        GlitchFX.AuraAroundPart(v1.Walls[2], 1.5, 2, nil, 13)
        GlitchFX.AuraAroundPart(v1.WallSmilies[2], 1.5, 2, nil, 13)
        wait(0.3)
        v1:PlaySound("Glitch")
        wait(0.2)
        GlitchFX.AuraAroundPart(v1.WallSmilies[2], 1.5, 2, nil, 13)
        v1:SetVisibleSmileyCount(2)
        wait(1.3)
        v1:DBShowFieldInitials()
        wait(2)
        MusicPlayer.SetSilence(false)
        v1:PCViewStop()

        task.spawn(function() -- Line: 579; upvalues: u0 (upval)
            while wait(2 + math.random() * 6) do
                if u0.GetStep() ~= 6 then
                    return
                end

                u0.GlitchFieldFX("Blue Flower Field")
            end
        end)
    end,
    ReloadClient = function() -- Line: 589; upvalues: u129 (ref), u0 (val)
        local v1 = u129
        v1:RevealPC()
        v1:DBSpawnInCave(true)
        v1:AnimSmileyInit(true)
        v1:SetVisibleSmileyCount(2)
        require(script.DBQFinalPuzzle).InitializeGlyphs()

        task.spawn(function() -- Line: 597; upvalues: u0 (upval)
            while wait(2 + math.random() * 6) do
                if u0.GetStep() ~= 6 then
                    return
                end

                u0.GlitchFieldFX("Blue Flower Field")
            end
        end)
    end,
}
u132[7] = {
    InitClient = function() -- Line: 609; upvalues: GlitchFX (val)
        GlitchFX.AuraAroundPart(script.DBRewardPos3, 3, nil, nil, 13)
    end,
    InitServer = function(a1) -- Line: 613
        local LootRing = require(game.ServerStorage.LootRing)
        local v1 = {}

        for i = 1, 8 do
            table.insert(
                v1,
                {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1,
                    BufferMsg = true,
                    VisibleSource = ">> ☺",
                }
            )
        end

        LootRing.Spawn(
            v1,
            script.DBRewardPos3.Position,
            {a1},
            false,
            60
        )

        v1 = {
            Dur = 60,
            Pos = script.DBRewardPos3.Position,
            Item = {Category = "Eggs", Type = "AtomicTreat", Amount = 1, VisibleSource = ">> ☺"},
            Targets = {a1},
            Unlinkable = true,
        }
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("Collectibles")).Make(v1)
    end,
    ReloadClient = function() -- Line: 640; upvalues: u129 (ref)
        local v1 = u129
        v1:RevealPC()
        v1:DBSpawnInCave(true)
        v1:AnimSmileyInit(true)
        v1:SetVisibleSmileyCount(2)
    end,
}
u132[8] = {
    InitClient = function() -- Line: 650; upvalues: MusicPlayer (val), u129 (ref), GlitchFX (val), u0 (val)
        require(script.DBQFinalPuzzle).InitializeGlyphs()
        MusicPlayer.SetSilence(true)

        local v1 = u129
        v1:PCViewStart()
        wait(0.6)
        GlitchFX.AuraAroundPart(v1.Walls[3], 1.5, 2, nil, 13)
        wait(0.4)
        v1:PlaySound("Glitch")
        wait(0.2)
        GlitchFX.AuraAroundPart(v1.Walls[3], 1.5, 2, nil, 13)
        GlitchFX.AuraAroundPart(v1.WallSmilies[3], 1.5, 2, nil, 13)
        wait(0.5)
        GlitchFX.AuraAroundPart(v1.WallSmilies[3], 1.5, 2, nil, 13)
        v1:SetVisibleSmileyCount(3)
        wait(0.5)
        v1:PlaySound("Startup")

        v1.Walls[1].Color = Color3.fromRGB(140, 140, 140)
        v1.Walls[2].Color = Color3.fromRGB(0, 0, 0)
        v1.Walls[3].Color = Color3.fromRGB(140, 140, 140)
        v1.Walls[4].Color = Color3.fromRGB(0, 0, 0)
        v1.Walls[5].Color = Color3.fromRGB(0, 0, 0)

        wait(0.15)
        GlitchFX.AuraAroundPart(v1.DBSpawnPos, 2, 2, nil, 13)
        v1:DBGlitchColors()
        v1:DBAnimateSpin(1.75)
        wait(1)
        GlitchFX.AuraAroundPart(v1.DBSpawnPos, 2, 2, nil, 13)
        wait(2)
        v1:DBGlitchColors()
        v1:PlaySound("Melody1")
        v1:DBAnimateSpin(1)
        wait(0.75)
        GlitchFX.AuraAroundPart(script.DBSJPos, 3, nil, nil, 13)
        wait(0.15)
        u0.AnimateBookReward()
        wait(0.5)
        v1:PlaySound("GB")
        wait(2)
        MusicPlayer.SetSilence(false)
        v1:PCViewStop()

        v1.PCScreen.Glass.CanCollide = false
        v1.PCScreen.Glass.Transparency = 1
    end,
    InitServer = function(a1) -- Line: 695
        wait(4)

        local v1 = {
            Dur = 60,
            Pos = script.DBSJPos.Position,
            Item = {Category = "Eggs", Type = "StarJelly", Amount = 1, VisibleSource = "Digital Bee"},
            Targets = {a1},
            Unlinkable = true,
        }
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("Collectibles")).Make(v1)
        wait(2.4)

        local DigitalBeeManager = require(game.ServerStorage.DigitalBeeManager)

        if DigitalBeeManager.FetchBee(a1) then
            DigitalBeeManager.RemovePlayer(a1)
            wait(1.85)

            local PlayerTools = require(game.ServerStorage.PlayerTools)
            pcall(function() -- Line: 716; upvalues: a1 (val)
                (game:GetService("BadgeService")):AwardBadge(a1.userId, 2124634293)
            end)

            PlayerTools.Alert(a1, "☺ You completed Digital Bee's Ready Player 2 Puzzle! ☺", "TaDah")
            PlayerTools.Alert(a1, "☺ You've obtained \"How To Program BASIC\" ☺")
            PlayerTools.SetFlag(a1, "CompletedRP2")
        end
    end,
    ReloadClient = function() -- Line: 725; upvalues: u129 (ref)
        local v1 = u129
        v1:RevealPC()
        v1:SetVisibleSmileyCount(3)

        v1.PCScreen.Glass.CanCollide = false
        v1.PCScreen.Glass.Transparency = 1
        v1.Walls[1].Color = Color3.fromRGB(140, 140, 140)
        v1.Walls[2].Color = Color3.fromRGB(0, 0, 0)
        v1.Walls[3].Color = Color3.fromRGB(140, 140, 140)
        v1.Walls[4].Color = Color3.fromRGB(0, 0, 0)
        v1.Walls[5].Color = Color3.fromRGB(0, 0, 0)
    end,
}

function u0.GlitchFieldFX(a1) -- Line: 740; upvalues: u126 (val)
    local v1 = u126[a1]

    if v1 then
        v1()
    end
end

function u0.ShowPasswordCutscene() -- Line: 747; upvalues: u0 (val), u129 (ref), MusicPlayer (val), GlitchFX (val)
    u0.LoadScene()
    u129:PCViewStart()
    MusicPlayer.SetSilence(true)
    wait(0.25)
    GlitchFX.AuraAroundPart(u129.DBSpawnPos, 2, 2, nil, 13)
    u129:DBShowPassword()
    MusicPlayer.SetSilence(false)
    wait(0.5)
    u129:PCViewStop()
end

function u0.ShowFieldInitialCutscene() -- Line: 759; upvalues: u0 (val), u129 (ref), MusicPlayer (val), GlitchFX (val)
    u0.LoadScene()
    u129:PCViewStart()
    MusicPlayer.SetSilence(true)
    wait(0.25)
    GlitchFX.AuraAroundPart(u129.DBSpawnPos, 2, 2, nil, 13)
    u129:DBShowFieldInitials()
    MusicPlayer.SetSilence(false)
    wait(0.5)
    u129:PCViewStop()
end

function u0.GetStepDefinition(a1) -- Line: 771; upvalues: u132 (val)
    return u132[a1]
end

function u0.RevealAR() -- Line: 775
end

function u0.HideAR() -- Line: 776
end

function u0.GetStep() -- Line: 777
    local v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache")):Get()

    if not v1 then
        return 0
    end

    local DBQuest = v1.DBQuest

    if not DBQuest then
        v1.DBQuest = {Step = 0}
    end

    return DBQuest.Step or 0
end

function u0.InitStep(a1, a2) -- Line: 791; upvalues: Events (val), u132 (val)
    local v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache")):Get()
    local DBQuest = v1.DBQuest

    if not DBQuest then
        v1.DBQuest = {Step = 0}
    end

    if a1 <= DBQuest.Step then
        return
    end

    DBQuest.Step = a1

    if not a2 then
        Events.ClientCall(
            "DigitalBeeEvent",
            "InitStep",
            {Step = a1}
        )
    end

    v1 = u132[a1]

    if not v1 then
        error("no dbq step def " .. a1)
        return
    end

    if not v1.InitClient then
        return
    end

    v1.InitClient()
end

function u0.IncrementStep() -- Line: 820; upvalues: u0 (val)
    u0.InitStep((u0.GetStep()) + 1)
end

function u0.LoadPlayer() -- Line: 825; upvalues: u132 (val), u0 (val)
    if require(game.ReplicatedFirst.PlaceInfo).TypeInfo ~= "Main" then
        return
    end

    local v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache")):Get()
    local DBQuest = v1.DBQuest

    if not DBQuest then
        v1.DBQuest = {Step = 0}
    end

    local Step = DBQuest.Step
    local v2 = u132[Step]

    if not v2 then
        error("no dbq step def " .. Step)
        return
    end

    u0.LoadScene()

    if not v2.ReloadClient then
        return
    end

    v2.ReloadClient()
end

return u0