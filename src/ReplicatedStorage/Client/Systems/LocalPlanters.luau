--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Systems.LocalPlanters
-- Decompile time: 3.78 ms

local u0 = {}
local Players = game:GetService("Players")
local Folder = Instance.new("Folder")
Folder.Name = "Planters"
Folder.Parent = workspace
local PlanterBulbStart = script:WaitForChild("PlanterBulbStart")
local PlanterBulb = script:WaitForChild("PlanterBulb")
local Size = PlanterBulbStart.Size
local Size_2 = PlanterBulb.Size
local u27 = Color3.fromRGB(112, 79, 54)
local Color = PlanterBulb.Color
local u34 = Color3.fromRGB(67, 43, 27)
local u35 = {}
local u36 = {}

function u0.AlignPlanterBulb(a1) -- Line: 15
    local WorldPosition = a1.PotModel.Soil.BulbAttach.WorldPosition
    local BulbPart = a1.BulbPart
    local v1 = WorldPosition + Vector3.new(0, BulbPart.Size.Y * 0.5, 0)
    BulbPart.CFrame = CFrame.new(v1, v1 + BulbPart.CFrame.LookVector)
end

function u0.MovePlanter(a1, a2) -- Line: 23; upvalues: u0 (val)
    if a1.Active then
        local BoundingBox_2
        a1.Pos = a2
        _, BoundingBox_2 = a1.PotModel:GetBoundingBox()
        local v1 = a1.PotModel:FindFirstChild("Soil")
        local v2 = a2 + Vector3.new(0, 1 + BoundingBox_2.Y, 0)

        a1.PotModel:SetPrimaryPartCFrame((CFrame.new(v2, v2 + v1.CFrame.LookVector)))
        u0.AlignPlanterBulb(a1)
    end
end

function u0.SetPlanterGrowthPercent(a1, a2, a3) -- Line: 36; upvalues: Size_2 (val), Size (val), u0 (val)
    if not a1.Active then
        return
    end

    a1.GrowthPercent = math.clamp(a2, 0, 1)
    local GrowthPercent = a1.GrowthPercent
    local PlanterTypes = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("PlanterTypes"))
    local v1 = PlanterTypes.Get(a1.Type)
    local v2 = math.pow(GrowthPercent, 1.8)
    v1 = Size:Lerp(Size_2 * (v1.BulbSizeFactor or 1), v2)
    a1.BulbPart.Size = v1

    u0.AlignPlanterBulb(a1)
    u0.UpdatePlanterColor(a1)

    if a1.IsMine then
        v2 = math.floor(GrowthPercent * 1000) * 0.1
        local v3 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Utils")):WaitForChild("Utils").FloatRound)(v2, 2)
        local Parent = a1.Gui.Parent
        local GuiAttachBasePosition = a1.GuiAttachBasePosition

        if GuiAttachBasePosition then
            Parent.Position = Vector3.new(GuiAttachBasePosition.X * v1.X / Size_2.X, GuiAttachBasePosition.Y * v1.Y / Size_2.Y, GuiAttachBasePosition.Z * v1.Z / Size_2.Z)
        end

        local v4 = tostring(v3)

        if math.floor(v3) == v3 then
            v4 = v4 .. ".0"
        end

        a1.Gui.Bar.TextLabel.Text = PlanterTypes.Get(a1.Type).DisplayName
            .. " (" .. v4 .. "%)"
        a1.Gui.Bar.FillBar.Size = UDim2.new(a2, 0, 1, 0)

        if a2 >= 1 then
            a1.Gui.Bar.FillBar.BackgroundColor3 = Color3.fromRGB(31, 231, 68)
        end
    end
end

function u0.UpdatePlanterColor(a1) -- Line: 77; upvalues: u27 (val), u34 (val), Color (val)
    if a1.Active then
        local v1 = math.clamp(a1.GrowthPercent or 0, 0, 1)
        local v2 = u27:Lerp(u34, (math.min(math.pow(math.clamp(tonumber(a1.FieldDeg) or 0, 0, 1), 0.4), 0.8)))
        local v3 = math.pow(v1, 0.7)
        a1.BulbPart.Color = v2:Lerp(Color, v3)
    end
end

function u0.LoadPlanter(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 88
    -- upvalues: u35 (val), u0 (val), Size_2 (val), Players (val), u36 (ref), Folder (val)
    local v1, v2

    if u35[a1] then
        u0.UnloadPlanter(a1)
    end

    local u14 = {
        Active = true,
        Pos = nil,
        IsMine = false,
        ActorID = a1,
        Owner = a2,
        Type = a4,
        GrowthPercent = -1,
        FieldDeg = a6 or 0,
        Glittered = a7 or false,
        Puffshroom = a8 or false,
        PotModel = nil,
        BulbPart = nil,
        Gui = nil,
    }
    u14.PotModel = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("PlanterTypes")).Get(a4).PotModel:Clone()
    u14.PotModel.PrimaryPart = u14.PotModel.Soil
    local RainbowTag = u14.PotModel:FindFirstChild("RainbowTag", true)

    if RainbowTag then
        local Parent = RainbowTag.Parent
        ;(require(((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Animation")):WaitForChild("RainbowPartAnimator")))).AddPart(
            Parent,
            {SkipParticles = true}
        )
    end

    local PlanterBulb = script:FindFirstChild("PlanterBulb")

    if not PlanterBulb then
        v2 = Instance.new("Part")
        v2.Name = "PlanterBulb"
        v2.Shape = Enum.PartType.Ball
        v2.Material = Enum.Material.Plastic
        v1 = Instance.new("Attachment", v2)
        v1.Name = "Gui Attach"
    else
        v2 = PlanterBulb:Clone()
    end

    v2.Size = Size_2
    u14.BulbPart = v2
    v1 = v2:FindFirstChild("Gui Attach")
    u14.GuiAttachBasePosition = v1 and v1.Position or nil
    local NumberValue = Instance.new("NumberValue")
    NumberValue.Name = "GrowthPercent"
    NumberValue.Value = a5

    ;(NumberValue:GetPropertyChangedSignal("Value")):Connect(function()
        -- Line: 137
        -- upvalues: u0 (upval), u14 (val), NumberValue (val)
        u0.SetPlanterGrowthPercent(u14, NumberValue.Value)
    end)

    NumberValue.Parent = u14.BulbPart
    u14.IsMine = Players.LocalPlayer == a2

    if not u14.IsMine then
        v2["Gui Attach"]:Destroy()
    else
        u14.Gui = u14.BulbPart["Gui Attach"]["Planter Gui"]
        table.insert(u36, u14)
    end

    u0.MovePlanter(u14, a3)
    u0.SetPlanterGrowthPercent(u14, a5)

    u14.PotModel.Parent = Folder
    u14.BulbPart.Parent = Folder

    if a7 then
        u14.BulbPart.Sparkles.Enabled = true
    end

    if a8 then
        u14.BulbPart.PuffshroomSpores.Enabled = true
    end

    u35[a1] = u14
end

function u0.UnloadPlanter(a1) -- Line: 162; upvalues: u35 (val), u36 (ref)
    local v1 = u35[a1]

    if not v1 or not v1.Active then
        return
    end

    v1.Active = nil
    v1.BulbPart:Destroy()
    v1.PotModel:Destroy()

    u35[v1.ActorID] = nil
    local v2 = {}

    for i, v in ipairs(u36) do
        if v.ActorID ~= a1 then
            table.insert(v2, v)
        end
    end

    u36 = v2
end

function u0.UpdatePlanter(a1, a2, a3) -- Line: 183; upvalues: u35 (val), u0 (val)
    local v1 = u35[a1]

    if not v1 or not v1.Active then
        return
    end

    v1.Glittered = v1.Glittered or a3
    u0.SetPlanterGrowthPercent(v1, a2)
end

function u0.RegisterListeners() -- Line: 195; upvalues: u0 (val), u35 (val)
    local Events = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))
    Events.ClientListen(
        "PlanterModelLoad",
        function(a1, a2, a3, a4, a5, a6, a7, a8) -- Line: 198; upvalues: u0 (upval)
            u0.LoadPlanter(a1, a2, a3, a4, a5, a6, a7, a8)
        end
    )

    Events.ClientListen(
        "PlanterModelUnload",
        function(a1) -- Line: 202; upvalues: u0 (upval)
            u0.UnloadPlanter(a1)
        end
    )

    local TweenService = game:GetService("TweenService")
    local u36 = TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)

    Events.ClientListen(
        "PlanterModelGrow",
        function(a1, a2, a3, a4, a5) -- Line: 208; upvalues: u35 (upval), TweenService (val), u36 (val)
            local v1 = u35[a1]

            if v1 and v1.Active then
                if a3 and not v1.BulbPart.Sparkles.Enabled then
                    v1.BulbPart.Sparkles.Enabled = true
                end

                if a5 then
                    v1.BulbPart.PuffshroomSpores.Enabled = true
                end

                if not a2 then
                    return
                end

                v1.FieldDeg = a4
                TweenService:Create(
                    v1.BulbPart.GrowthPercent,
                    u36,
                    {Value = a2}
                ):Play()
            end
        end
    )
end

function u0.AnimatePlacement(a1) -- Line: 229
end

function u0.AnimateCollection(a1) -- Line: 230
end

function u0.CheckForNearbyHarvestablePlanters(a1, a2) -- Line: 231; upvalues: u36 (ref)
    local v1
    local v2 = if a2 then a2 * a2 else 144

    for i, v in ipairs(u36) do
        if v.Active and not v.Collected and 5e-05 <= v.GrowthPercent then
            v1 = a1 - v.Pos

            if v1:Dot(v1) <= v2 then
                return v
            end
        end
    end

    return nil
end

function u0.PromptCollect(a1) -- Line: 244; upvalues: u35 (val)
    local v1 = u35[a1]

    if v1 and v1.Active then
        if v1.Collected then
            return false
        end

        if require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatTools")).CheckIfRoboBearChallengeRoundIsRunning() then
            return
        end

        if not (1 <= v1.GrowthPercent)
            and not require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").QuestionBox).Ask("Harvest the Planter before it's done growing?") then
            return
        end

        v1.Collected = true
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events")).ClientCall("PlanterModelCollect", a1)

        return
    end

    return false
end

return u0