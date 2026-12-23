--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Cosmetics.BeesmasDecorations2020
-- Decompile time: 5.43 ms

local collectBoundsParts, v1
local u36 = {}
local v2 = {}

for k, v in pairs({
    MotherBearXmas25 = {Toy = "Gingerbread House"},
    BrownBearXmas25 = {Toy = "Stockings"},
    PolarBearXmas25 = {Toy = "Beesmas Feast", OrbRadius = 25},
    ScienceBearXmas25 = {
        Toy = "Beesmas Lights Switch",
        OrbRadius = 100,
        OnComplete = function() -- Line: 15
            require(script.BeesmasLightsScript)()
        end,
    },
    BuckoXmas25 = {Toy = "Snow Machine"},
    RileyXmas25 = {Toy = "Honeyday Candles"},
    BlackBearXmas25 = {Toy = "Honey Wreath"},
    PandaBearXmas25 = {Toy = "Snowbear"},
    OnettXmas25 = {Toy = "Onett's Lid Art"},
    GummyBearXmas25 = {Toy = "Gummy Beacon"},
    HoneyBeeXmas25 = {Toy = "Honey Bee Wreath"},
    SpiritBearXmas25 = {Toy = "Galentines Shrine"},
    StickBugXmas25 = {Toy = "Festive Nymphs"},
    BBMXmas25 = {Toy = "Naughty List"},
    DapperBearXmas25 = {Toy = "Samovar"},
    RoboBearXmas25 = {Toy = "Robo Party Cake"},
}) do
    v1 = game.Workspace.Toys:FindFirstChild(v.Toy)

    if v1 then
        v.Toy = v1
        u36[k] = v
    end
end

local u50 = {}
local u51 = {
    MotherBearXmas25 = "HouseAfter",
    BrownBearXmas25 = "StockingsAfter",
    PolarBearXmas25 = "FeastAfter",
    ScienceBearXmas25 = "LightswitchAfter",
    BuckoXmas25 = "SnowMachineAfter",
    RileyXmas25 = "CandlesAfter",
    BlackBearXmas25 = "RegularwreathAfter",
    PandaBearXmas25 = "SnowbearAfter",
    OnettXmas25 = "OnettLidAfter",
    GummyBearXmas25 = "GummyAfter",
    HoneyBeeXmas25 = "HoneybeeWreathAfter",
    SpiritBearXmas25 = "ShrineAfter",
    StickBugXmas25 = "NymphsAfter",
    BBMXmas25 = "ListAfter",
    DapperBearXmas25 = "SamovarAfter",
    RoboBearXmas25 = "CakeAfter",
}
local u68 = {
    ModelBefore = true,
    ModelAfter = true,
    Platform = true,
    PlatformUnder = true,
    ModelStand = true,
    SnowmanStand = true,
    CameraTarget = true,
    CameraTargetBaby = true,
    QuestName = true,
    IsBeesmasToy = true,
    RBCDisable = true,
    Cooldown = true,
    CooldownReal = true,
    PlaytimeCooldown = true,
    CostCategory = true,
    CostType = true,
    CostAmount = true,
    Requirements = true,
    Busy = true,
    BusyMessage = true,
    ServerEffect = true,
    ClientEffect = true,
    PresentRewards = true,
}

local function setOriginalWindShrineHidden(a1) -- Line: 109
    local v1 = (game:GetService("Workspace")):FindFirstChild("Wind Shrine Model")

    if not v1 then
        return
    end

    local v2 = a1

    for i, v in ipairs(v1:GetDescendants()) do
        if v:IsA("BasePart") then
            v.LocalTransparencyModifier = if not v2 then 0 else 1
            v.CastShadow = not v2
        elseif v:IsA("Decal") or v:IsA("Texture") then
            v.Transparency = if not v2 then 0 else 1
        elseif v:IsA("ParticleEmitter") or v:IsA("Beam") or v:IsA("Trail") then
            v.Enabled = not v2
        end
    end
end

local function onAfterModelShown(a1) -- Line: 125; upvalues: setOriginalWindShrineHidden (val)
    if a1 == "SpiritBearXmas25" then
        setOriginalWindShrineHidden(true)
    end
end

local function isImplicitAfterChild(a1) -- Line: 130; upvalues: u68 (val)
    if a1 and not u68[a1.Name] then
        if a1:IsA("BasePart") then
            return a1.Transparency < 1
        end

        if not a1:IsA("Model") and not a1:IsA("Folder") then
            return false
        end

        return a1:FindFirstChildWhichIsA("BasePart", true) ~= nil
    end

    return false
end

local function cacheImplicitModelAfter(a1) -- Line: 142; upvalues: isImplicitAfterChild (val)
    if not a1 then
        return nil
    end

    local Model = Instance.new("Model")
    Model.Name = "ModelAfter"

    for i, v in ipairs(a1:GetChildren()) do
        if isImplicitAfterChild(v) then
            v.Parent = Model
        end
    end

    if not (#Model:GetChildren() <= 0) then
        return Model
    end

    Model:Destroy()

    return nil
end

local function getAfterTemplate(a1, a2) -- Line: 159; upvalues: u51 (val)
    local BeesmasAfterModels = script:FindFirstChild("BeesmasAfterModels")
    local v1 = u51[a1]

    if BeesmasAfterModels and v1 then
        local v2 = BeesmasAfterModels:FindFirstChild(v1)

        if v2 then
            return v2, false
        end
    end

    local ModelAfter = a2 and a2:FindFirstChild("ModelAfter")

    if ModelAfter then
        return ModelAfter, true
    end

    return nil, false
end

local function withPositionAndOriginalRotation(a1, a2) -- Line: 174
    local Components_10, Components_2, Components_3, Components_4, Components_5, Components_6, Components_7,
        Components_8, Components_9
    _, _, _, Components_2, Components_3, Components_4, Components_5, Components_6, Components_7, Components_8,
        Components_9, Components_10 = a1:GetComponents()

    return CFrame.new(a2.X, a2.Y, a2.Z, Components_2, Components_3, Components_4, Components_5, Components_6, Components_7, Components_8, Components_9, Components_10)
end

local function shouldSkipAfterAnchorChild(a1) -- Line: 178; upvalues: u68 (val)
    if not u68[a1.Name] and a1.Name ~= "SparkleBox" then
        return string.sub(a1.Name, -10) == "ModelAfter"
    end

    return true
end

function collectBoundsParts(a1, a2, a3, a4) -- Line: 184; upvalues: u68 (val), collectBoundsParts (val)
    if a1:IsA("BasePart") then
        if not a2 or a1.Transparency < 0.99 then
            table.insert(a3, a1)
        end
    end

    for i, v in ipairs(a1:GetChildren()) do
        if not a4 then
            collectBoundsParts(v, a2, a3, false)
        elseif not (if u68[v.Name] then
            true
        else
            if v.Name ~= "SparkleBox" then
                string.sub(v.Name, -10) == "ModelAfter"
            else
                true) then
            collectBoundsParts(v, a2, a3, false)
        end
    end
end

local function getBoundsCenter(a1, a2) -- Line: 194; upvalues: collectBoundsParts (val)
    local v1, v2
    local v3 = {}

    collectBoundsParts(a1, true, v3, a2)

    if #v3 <= 0 then
        collectBoundsParts(a1, false, v3, a2)
    end

    if #v3 <= 0 then
        return nil
    end

    local v4 = Vector3.new((1 / 0), (1 / 0), (1 / 0))
    local v5 = Vector3.new((-1 / 0), (-1 / 0), (-1 / 0))

    for i, v in ipairs(v3) do
        v1 = v.Size * 0.5

        for i2 = -1, 1, 2 do
            for j = -1, 1, 2 do
                for k = -1, 1, 2 do
                    v2 = v.CFrame:PointToWorldSpace((Vector3.new(v1.X * i2, v1.Y * j, v1.Z * k)))
                    v4 = Vector3.new(math.min(v4.X, v2.X), math.min(v4.Y, v2.Y), (math.min(v4.Z, v2.Z)))
                    v5 = Vector3.new(math.max(v5.X, v2.X), math.max(v5.Y, v2.Y), (math.max(v5.Z, v2.Z)))
                end
            end
        end
    end

    return (v4 + v5) * 0.5
end

local function getAfterTargetPosition(a1) -- Line: 219; upvalues: getBoundsCenter (val)
    local ModelBefore = a1:FindFirstChild("ModelBefore")

    if ModelBefore then
        local v1 = getBoundsCenter(ModelBefore, false)

        if v1 then
            return v1
        end
    end

    local v2 = getBoundsCenter(a1, true)

    if v2 then
        return v2
    end

    local success, err = pcall(function() -- Line: 231; upvalues: a1 (val)
        return a1:GetPivot()
    end)

    return success and err.Position or Vector3.new()
end

local function alignAfterModel(a1, a2) -- Line: 236
end

local function prepareAfterModel(a1, a2) -- Line: 239; upvalues: u50 (val), u51 (val), cacheImplicitModelAfter (val)
    local ModelAfter, v1, v2
    local v3 = u50[a1] or script:FindFirstChild(a1 .. "ModelAfter")

    if v3 then
        return v3
    end

    local BeesmasAfterModels = script:FindFirstChild("BeesmasAfterModels")
    local v4 = u51[a1]

    if not BeesmasAfterModels or not v4 then
        ModelAfter = a2 and a2:FindFirstChild("ModelAfter")

        if not ModelAfter then
            v1 = nil
            v2 = false
        else
            v1 = ModelAfter
            v2 = true
        end
    else
        local v5 = BeesmasAfterModels:FindFirstChild(v4)

        if not v5 then
            ModelAfter = a2 and a2:FindFirstChild("ModelAfter")

            if not ModelAfter then
                v1 = nil
                v2 = false
            else
                v1 = ModelAfter
                v2 = true
            end
        else
            v1 = v5
            v2 = false
        end
    end

    if not v1 then
        v3 = cacheImplicitModelAfter(a2)

        if v3 then
            v3.Name = a1 .. "ModelAfter"
            v3.Parent = script
            u50[a1] = v3
        end

        return v3
    end

    v3 = v1:Clone()
    v3.Name = a1 .. "ModelAfter"
    v3.Parent = script
    u50[a1] = v3

    if v2 then
        v1:Destroy()
    end

    return v3
end

local function showAfterModel(a1, a2)
    -- Line: 264
    -- upvalues: prepareAfterModel (val), setOriginalWindShrineHidden (val)
    local v1 = prepareAfterModel(a1, a2)

    if v1 then
        v1.Parent = a2

        if a1 == "SpiritBearXmas25" then
            setOriginalWindShrineHidden(true)
        end
    end

    return v1
end

local function getToyCenter(a1) -- Line: 273
    if not a1 then
        return (Vector3.new())
    end

    if a1:IsA("BasePart") then
        return a1.Position
    end

    local success, err = pcall(function() -- Line: 280; upvalues: a1 (val)
        return a1:GetPivot().Position
    end)

    if success then
        return err
    end

    local BasePart = a1:FindFirstChildWhichIsA("BasePart", true)

    return BasePart and BasePart.Position or Vector3.new()
end

local function ensureSparkleBox(a1, a2) -- Line: 289; upvalues: getToyCenter (val)
    local v1
    local SparkleBox = a1 and a1:FindFirstChild("SparkleBox")

    if SparkleBox then
        return SparkleBox
    end

    if a2 then
        v1 = a2:FindFirstChild("SparkleBox", true)

        if v1 then
            return v1
        end
    end

    if not a1 then
        return nil
    end

    v1 = Instance.new("Part")
    v1.Name = "SparkleBox"
    v1.Anchored = true
    v1.CanCollide = false
    v1.CanTouch = false
    v1.CanQuery = false
    v1.Transparency = 1
    v1.Size = Vector3.new(2, 2, 2)
    v1.Position = (getToyCenter(a1)) + Vector3.new(0, 4, 0)
    local ParticleEmitter = Instance.new("ParticleEmitter")
    ParticleEmitter.Name = "Sparkles"
    ParticleEmitter.Rate = 0
    ParticleEmitter.Lifetime = NumberRange.new(0.6, 1)
    ParticleEmitter.Speed = NumberRange.new(1, 3)
    ParticleEmitter.SpreadAngle = Vector2.new(180, 180)
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(255, 244, 138))
    ParticleEmitter.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.35),
        NumberSequenceKeypoint.new(0.5, 0.7),
        (NumberSequenceKeypoint.new(1, 0)),
    })
    ParticleEmitter.Parent = v1

    return v1
end

function v2.ClientInit() -- Line: 328; upvalues: u36 (val), prepareAfterModel (val), setOriginalWindShrineHidden (val)
    local v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache")):Get()

    if v1 then
        local Toy, v2, v3
        local StatReqs = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("StatReqs"))

        for k, v in pairs(u36) do
            v3 = {Type = "Completed Quests", Quests = {k}}
            v2 = StatReqs.Check(v1, v3)
            Toy = v.Toy

            if not v2 then
                prepareAfterModel(k, Toy)
            else
                v3 = prepareAfterModel(k, Toy)

                if v3 then
                    v3.Parent = Toy

                    if k == "SpiritBearXmas25" then
                        setOriginalWindShrineHidden(true)
                    end
                end

                if Toy:FindFirstChild("ModelBefore") then
                    Toy.ModelBefore:Destroy()
                end

                if v.OnComplete then
                    v.OnComplete()
                end
            end
        end
    end
end

function v2.AnimateAnticipation(a1, a2)
    -- Line: 353
    -- upvalues: u36 (val), prepareAfterModel (val), ensureSparkleBox (val)
    local v1 = u36[a1]

    if v1 then
        local Toy = v1.Toy
        local u8 = prepareAfterModel(a1, Toy)

        if u8 then
            pcall(function() -- Line: 360; upvalues: u8 (val)
                (game:GetService("ContentProvider")):PreloadAsync({u8})
            end)
        end

        local v2 = ensureSparkleBox(Toy, u8)

        if v2 then
            v2.Parent = Toy
            local Sparkles = v2:FindFirstChild("Sparkles")

            if Sparkles then
                if Sparkles:IsA("ParticleEmitter") then
                    Sparkles.Rate = 30
                elseif Sparkles:IsA("Sparkles") then
                    Sparkles.Enabled = true
                end
            end
        end

        local Sleighbells = script:FindFirstChild("Sleighbells")

        if Sleighbells then
            Sleighbells:Play()
        end
    end
end

function v2.AnimateCompletion(a1, a2)
    -- Line: 382
    -- upvalues: u36 (val), prepareAfterModel (val), setOriginalWindShrineHidden (val), ensureSparkleBox (val)
    local v1 = u36[a1]

    if v1 then
        local Toy = v1.Toy
        local v2 = prepareAfterModel(a1, Toy)

        if v2 then
            v2.Parent = Toy

            if a1 == "SpiritBearXmas25" then
                setOriginalWindShrineHidden(true)
            end
        end

        local XmasBell = script:FindFirstChild("XmasBell")

        if XmasBell then
            XmasBell:Play()
        end

        local v3 = ensureSparkleBox(Toy, v2)

        if v3 then
            v3.Parent = Toy
            ;(require(((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("LocalFX")))).ClientRun(
                "OrbExplode",
                {
                    Pos = v3.Position,
                    Radius = v1.OrbRadius or 16,
                    Color = Color3.fromRGB(239, 241, 150),
                    Dur = 0.9,
                }
            )
        end

        if Toy:FindFirstChild("ModelBefore") then
            Toy.ModelBefore:Destroy()
        end

        if v2 then
            v2.Parent = Toy
        end

        if v1.OnComplete then
            v1.OnComplete()
        end
    end
end

return v2