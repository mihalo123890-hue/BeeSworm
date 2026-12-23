--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Cosmetics.XmasTreeTools
-- Decompile time: 4.12 ms

local u0 = {}
local XmasOrnamentTypes = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Cosmetics")):WaitForChild("XmasOrnamentTypes"))
local u20 = nil
local u21 = false
local u22 = nil

local function findTreeFromWorkspace() -- Line: 6
    local Decorations = workspace:FindFirstChild("Decorations")
    local v1 = Decorations and Decorations:FindFirstChild("Beesmas Decorations")
    local v2 = v1 and v1:FindFirstChild("Beesmas Tree")
    local XmasTree = v2 and v2:FindFirstChild("XmasTree")
    v2 = XmasTree and XmasTree:FindFirstChild("Tree")

    if v2 and v2:FindFirstChild("AttachCenter") and v2:FindFirstChild("AttachFront") then
        return v2
    end

    for i, v in ipairs(workspace:GetDescendants()) do
        if v:FindFirstChild("AttachCenter")
            and v:FindFirstChild("AttachFront")
            and v:FindFirstChild("Slot1") then
            return v
        end
    end

    return nil
end

function u0.Init(a1) -- Line: 22; upvalues: u21 (ref), u20 (ref), u22 (ref), findTreeFromWorkspace (val)
    if u21 and not a1 and u20 and u22 and u22[1] then
        return true
    end

    local TreePointer = script:FindFirstChild("TreePointer")
    u20 = TreePointer and TreePointer.Value

    if not u20 then
        u20 = findTreeFromWorkspace()

        if TreePointer and u20 then
            pcall(function() -- Line: 32; upvalues: TreePointer (val), u20 (upval)
                TreePointer.Value = u20
            end)
        end
    end

    u22 = {}

    if not u20 then
        u21 = false
        return false
    end

    local AttachCenter = u20:FindFirstChild("AttachCenter")
    local AttachFront = u20:FindFirstChild("AttachFront")

    if AttachCenter and AttachFront then
        local WorldPosition_2, v1, v2, v3, v4
        local WorldPosition = AttachCenter.WorldPosition
        local Unit = (AttachFront.WorldPosition - WorldPosition).Unit

        for i = 1, 17 do
            v3 = u20:FindFirstChild("Slot" .. i)

            if not v3 then
                u21 = false
                return false
            end

            v4 = {}
            WorldPosition_2 = v3.WorldPosition
            v3 = WorldPosition_2 - WorldPosition
            v3 = Vector3.new(v3.X, 0, v3.Z)

            if v3.Magnitude < 0.001 then
                v2 = AttachFront.WorldPosition - WorldPosition
                v3 = Vector3.new(v2.X, 0, v2.Z)
            end

            v1 = WorldPosition_2 + v3.Unit * 12
            v4.SlotCFrame = CFrame.new(WorldPosition_2, v1)
            v4.CamCFrame = CFrame.new(v1, WorldPosition_2)
            u22[i] = v4
        end

        u21 = true

        return true
    end

    u21 = false

    return false
end

u0.Init()

function u0.GetTree() -- Line: 75; upvalues: u0 (val), u20 (ref)
    u0.Init()
    return u20
end

function u0.GetSlots() -- Line: 80; upvalues: u0 (val), u22 (ref)
    u0.Init()
    return u22
end

function u0.PlaceModelAtSlot(a1, a2) -- Line: 85; upvalues: u0 (val), u22 (ref), u20 (ref)
    if not u0.Init() then
        return false
    end

    local v1 = u22 and u22[a2]

    if v1 and a1.PrimaryPart then
        a1:SetPrimaryPartCFrame(v1.SlotCFrame)

        a1.Parent = u20
        v1.Model = a1

        return true
    end

    return false
end

function u0.RemoveModelAtSlot(a1, a2) -- Line: 99; upvalues: u0 (val), u22 (ref)
    if not u0.Init() then
        return
    end

    local v1 = u22 and u22[a2]

    if v1 and v1.Model then
        v1.Model:Destroy()

        v1.Model = nil
    end
end

local u31 = {}

function u0.FillOrnamentSlot(a1) -- Line: 111; upvalues: u31 (val), XmasOrnamentTypes (val), u0 (val)
    if u31[a1] then
        return true
    end

    local DefaultOrnament = script:FindFirstChild("DefaultOrnament")

    if not DefaultOrnament then
        return false
    end

    local v1 = XmasOrnamentTypes.GetBySlotIndex(a1)

    if not v1 then
        return false
    end

    local v2 = DefaultOrnament:Clone()

    if v1.Icon and v2:FindFirstChild("Part") and v2.Part:FindFirstChild("Decal") then
        v2.Part.Decal.Texture = v1.Icon
    end

    if u0.PlaceModelAtSlot(v2, a1) then
        u31[a1] = true
        return true
    end

    v2:Destroy()

    return false
end

require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("BitFlags"))

function u0.StatsHasOrnament(a1, a2) -- Line: 132; upvalues: XmasOrnamentTypes (val)
    if a1 and type(a2) == "string" then
        local Ornaments = a1.Ornaments

        if type(Ornaments) == "table" then
            if Ornaments[a2] == true then
                return true
            end

            for i, v in ipairs(Ornaments) do
                if v == a2 then
                    return true
                end
            end
        end

        local StatTools = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("StatTools"))

        if StatTools.HasFlag(a1, "Ornament:" .. a2) then
            return true
        end

        local v1 = XmasOrnamentTypes.GetByName(a2)

        if v1 and type(v1.Source) == "string" then
            if StatTools.HasPresentRecipient then
                return StatTools.HasPresentRecipient(a1, v1.Source)
            end

            if StatTools.HasFlag(a1, "PresentGiven:" .. v1.Source) then
                return true
            end

            for i2, i3 in ipairs(StatTools.GetFlags(a1)) do
                if i3 ~= "PresentGiven:" .. v1.Source
                    and (string.match(i3, "^(.-)Xmas%d%d%d%dB?$")) ~= v1.Source then
                    continue
                end

                return true
            end
        end

        return false
    end

    return false
end

function u0.GiveStatsOrnament(a1, a2) -- Line: 168
    if a1 and type(a2) == "string" then
        local Ornaments = a1.Ornaments

        if type(Ornaments) ~= "table" then
            a1.Ornaments = {}
        end

        Ornaments[a2] = true
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("StatTools")).SetFlag(a1, "Ornament:" .. a2)

        return true
    end

    return false
end

function u0.StatsRemoveAllOrnaments(a1) -- Line: 181
    if a1 then
        a1.Ornaments = {}
    end
end

function u0.CountStatsOrnaments(a1) -- Line: 186; upvalues: XmasOrnamentTypes (val), u0 (val)
    local v1 = 0

    for k, v in pairs((XmasOrnamentTypes.GetTypes())) do
        if u0.StatsHasOrnament(a1, k) then
            v1 = v1 + 1
        end
    end

    return v1
end

function u0.LocalPlayerHasOrnament(a1) -- Line: 197; upvalues: u0 (val)
    return u0.StatsHasOrnament(require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache")):Get(), a1)
end

function u0.LocalCreateActiveOrnamentModels() -- Line: 202; upvalues: XmasOrnamentTypes (val), u0 (val)
    if require(game.ReplicatedFirst.PlaceInfo).PlaceType == "Main" then
        for k, v in pairs((XmasOrnamentTypes.GetTypes())) do
            if u0.LocalPlayerHasOrnament(k) then
                u0.FillOrnamentSlot(v.Slot)
            end
        end
    end
end

function u0.LocalInit() -- Line: 213; upvalues: u0 (val)
    u0.LocalCreateActiveOrnamentModels()
    u0.RemoveOpenedPresentLids()
end

local u59 = {
    "Blinking",
    "Confectionery",
    "Crafty",
    "Festive5",
    "Intimidating",
    "Mondo7",
    "Mythic5",
    "Playful",
    "Restful",
    "Ruby",
    "Shiny",
    "Stellar",
    "Ticket",
}

function u0.RemoveOpenedPresentLids() -- Line: 233; upvalues: u59 (val)
    local HideRequirements, Lid, ToyHideRequirements, v1
    local v2 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache")):Get()
    local StatReqs = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("StatReqs"))
    local Toys = game.Workspace.Toys

    for i, v in ipairs(u59) do
        v1 = Toys:FindFirstChild(v .. " Gift Box")

        if v1 then
            ToyHideRequirements = (((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("WorldAndToys")):WaitForChild("ToyHideRequirements")
            HideRequirements = ToyHideRequirements and ToyHideRequirements:FindFirstChild(v .. " Gift Box")
                or v1:FindFirstChild("HideRequirements")

            if HideRequirements and StatReqs.Check(v2, (require(HideRequirements))) then
                Lid = v1.Present:FindFirstChild("Lid")

                if Lid then
                    Lid:Destroy()
                end
            end
        end
    end
end

function u0.LocalQuestCompleteAnimation(a1) -- Line: 254; upvalues: XmasOrnamentTypes (val)
    local u4 = XmasOrnamentTypes.GetByName(a1)

    if u4 then
        local Progression = ((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")
        Progression:WaitForChild("NPCs").IgnoreNPCs.Value = true

        print("ignore npcs: ", (((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("NPCs").IgnoreNPCs.Value)
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("WorldAndToys")):WaitForChild("Activatables")).HideButton()

        task.spawn(function() -- Line: 261; upvalues: u4 (val)
            wait(1)

            local LocalCameraTools = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("LocalCameraTools"))
            local v1 = LocalCameraTools.GetActiveCamState()

            require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("WorldAndToys")):WaitForChild("Activatables"))

            if v1 ~= "XmasTreeCutscene" then
                local LocalPlayer = game:GetService("Players").LocalPlayer

                if not LocalPlayer then
                    return nil
                end

                LocalPlayer.PlayerGui.Camera.Controllers.XmasTreeCutscene.ActiveSlot.Value = u4.Slot
                LocalCameraTools.SetActiveCamState("XmasTreeCutscene")
            end

            local Progression = ((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")
            Progression:WaitForChild("NPCs").IgnoreNPCs.Value = false

            print("ignore npcs: ", (((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("NPCs").IgnoreNPCs.Value)
        end)
    end
end

return u0