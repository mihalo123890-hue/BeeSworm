--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Systems.LocalBalloons
-- Decompile time: 3.82 ms

local u0 = {}
local Balloons = workspace:WaitForChild("Balloons")
local FieldBalloons = Balloons:WaitForChild("FieldBalloons")
local HiveBalloons = Balloons:WaitForChild("HiveBalloons")
local u19 = game:GetService("RunService")
local NumberCommas = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("NumberCommas"))
local PerformanceVisibility = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("PerformanceVisibility"))
local u62 = Color3.fromRGB(91, 91, 91)

local function applyBalloonVisibility(a1) -- Line: 10; upvalues: PerformanceVisibility (val)
    if not a1 then
        return
    end

    local PlayerName = a1:FindFirstChild("PlayerName")
    PerformanceVisibility.SetTreeVisible(a1, not (PerformanceVisibility.ShouldHide("Balloons", PlayerName and PlayerName.Value or nil)))
end

local function applyAllBalloonVisibility()
    -- Line: 20
    -- upvalues: FieldBalloons (val), PerformanceVisibility (val), HiveBalloons (val)
    local PlayerName, PlayerName_2, v1

    for i, v in ipairs(FieldBalloons:GetChildren()) do
        if v then
            PlayerName_2 = v:FindFirstChild("PlayerName")
            v1 = PerformanceVisibility.ShouldHide("Balloons", PlayerName_2 and PlayerName_2.Value or nil)

            PerformanceVisibility.SetTreeVisible(v, not v1)
        end
    end

    for i2, i3 in ipairs(HiveBalloons:GetChildren()) do
        if i3 then
            PlayerName = i3:FindFirstChild("PlayerName")
            v1 = PerformanceVisibility.ShouldHide("Balloons", PlayerName and PlayerName.Value or nil)

            PerformanceVisibility.SetTreeVisible(i3, not v1)
        end
    end
end

function u0.InitFieldBalloons()
    -- Line: 29
    -- upvalues: FieldBalloons (val), u62 (val), PerformanceVisibility (val), u0 (val)
    FieldBalloons.ChildAdded:Connect(function(a1) -- Line: 31; upvalues: u62 (upval), PerformanceVisibility (upval)
        local LocalPlayer = (game:GetService("Players")).LocalPlayer
        local PlayerName = a1:WaitForChild("PlayerName", 3)
        local BalloonBody = a1:WaitForChild("BalloonBody", 3)

        if a1.Parent and PlayerName and BalloonBody then
            if PlayerName.Value ~= LocalPlayer.Name then
                local GuiAttach = BalloonBody:FindFirstChild("GuiAttach")

                if GuiAttach then
                    GuiAttach:Destroy()
                end

                BalloonBody.Transparency = 0.6
                BalloonBody.Color = BalloonBody.Color:Lerp(u62, 0.5)
            end

            if not a1 then
                return
            end

            local PlayerName_2 = a1:FindFirstChild("PlayerName")
            local Value = PlayerName_2 and PlayerName_2.Value or nil
            local v1 = PerformanceVisibility.ShouldHide("Balloons", Value)

            PerformanceVisibility.SetTreeVisible(a1, not v1)
        end
    end)

    for i, v in ipairs(FieldBalloons:GetChildren()) do
        task.defer(function() -- Line: 50; upvalues: v (val), PerformanceVisibility (upval)
            v:WaitForChild("PlayerName", 3)

            local v1 = v

            if not v1 then
                return
            end

            local PlayerName_2 = v1:FindFirstChild("PlayerName")
            local Value = PlayerName_2 and PlayerName_2.Value or nil
            local v2 = PerformanceVisibility.ShouldHide("Balloons", Value)

            PerformanceVisibility.SetTreeVisible(v1, not v2)
        end)
    end

    ;(require(((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events")))).ClientListen(
        "BalloonInflate",
        function(a1) -- Line: 55; upvalues: u0 (upval)
            u0.AnimateInflation(a1)
        end
    )
end

local function getHivePollenLabel(a1) -- Line: 60
    local BalloonBody = a1
        and (a1:FindFirstChild("BalloonBody", true) or a1:FindFirstChild("Balloon", true))
    local GuiAttach = BalloonBody
        and (BalloonBody:FindFirstChild("GuiAttach") or BalloonBody:FindFirstChild("BillboardGui"))
    local v1 = nil

    if not GuiAttach then
        if GuiAttach and GuiAttach:IsA("BillboardGui") then
            v1 = GuiAttach
        end
    elseif GuiAttach:IsA("Attachment") then
        v1 = GuiAttach:FindFirstChild("Gui") or GuiAttach:FindFirstChildWhichIsA("BillboardGui")
    elseif GuiAttach and GuiAttach:IsA("BillboardGui") then
        v1 = GuiAttach
    end

    if not v1 then
        return nil
    end

    local v2 = v1:FindFirstChild("Bar", true)
    local v3 = v1:FindFirstChild("Frame", true)

    return v2 and v2:FindFirstChild("TextLabel")
        or v3 and v3:FindFirstChild("#InBalloon") or v1:FindFirstChild("#InBalloon", true)
end

local function updateHiveBalloonNumber(a1) -- Line: 79; upvalues: getHivePollenLabel (val), NumberCommas (val)
    local Attribute = a1:GetAttribute("HiveBalloonPollenExact")

    if type(Attribute) == "string" and Attribute ~= "" then
        local v1 = getHivePollenLabel(a1)

        if v1 and v1:IsA("TextLabel") then
            v1.Text = NumberCommas(Attribute)
        end
    end
end

function u0.InitHiveBalloons()
    -- Line: 90
    -- upvalues: HiveBalloons (val), PerformanceVisibility (val), u19 (val), getHivePollenLabel (val)
    -- upvalues: NumberCommas (val)
    HiveBalloons.ChildAdded:Connect(function(a1) -- Line: 91; upvalues: PerformanceVisibility (upval)
        task.defer(function() -- Line: 92; upvalues: a1 (val), PerformanceVisibility (upval)
            a1:WaitForChild("PlayerName", 3)

            local v1 = a1

            if not v1 then
                return
            end

            local PlayerName_2 = v1:FindFirstChild("PlayerName")
            local Value = PlayerName_2 and PlayerName_2.Value or nil
            local v2 = PerformanceVisibility.ShouldHide("Balloons", Value)

            PerformanceVisibility.SetTreeVisible(v1, not v2)
        end)
    end)

    for i, v in ipairs(HiveBalloons:GetChildren()) do
        task.defer(function() -- Line: 98; upvalues: v (val), PerformanceVisibility (upval)
            v:WaitForChild("PlayerName", 3)

            local v1 = v

            if not v1 then
                return
            end

            local PlayerName_2 = v1:FindFirstChild("PlayerName")
            local Value = PlayerName_2 and PlayerName_2.Value or nil
            local v2 = PerformanceVisibility.ShouldHide("Balloons", Value)

            PerformanceVisibility.SetTreeVisible(v1, not v2)
        end)
    end

    local u21 = 0
    u19.Heartbeat:Connect(function(a1)
        -- Line: 105
        -- upvalues: u21 (ref), HiveBalloons (upval), getHivePollenLabel (upval), NumberCommas (upval)
        local Attribute, v1
        u21 = u21 + a1

        if u21 < 0.1 then
            return
        end

        u21 = 0

        for i, v in ipairs(HiveBalloons:GetChildren()) do
            Attribute = v:GetAttribute("HiveBalloonPollenExact")

            if type(Attribute) == "string" and Attribute ~= "" then
                v1 = getHivePollenLabel(v)

                if v1 and v1:IsA("TextLabel") then
                    v1.Text = NumberCommas(Attribute)
                end
            end
        end
    end)
end

function u0.Init() -- Line: 117; upvalues: u0 (val), PerformanceVisibility (val), applyAllBalloonVisibility (val)
    u0.InitFieldBalloons()
    u0.InitHiveBalloons()

    PerformanceVisibility.Changed:Connect(function(a1) -- Line: 121; upvalues: applyAllBalloonVisibility (upval)
        if a1 == nil or a1 == "Balloons" then
            applyAllBalloonVisibility()
        end
    end)

    applyAllBalloonVisibility()
end

local u74 = Color3.fromRGB(255, 255, 255)

function u0.AnimateInflation(a1) -- Line: 129; upvalues: FieldBalloons (val), u74 (val)
    local u56, u64
    local v1 = FieldBalloons:FindFirstChild("Balloon" .. a1)

    if not v1 then
        return
    end

    local BalloonBody = v1:FindFirstChild("BalloonBody")

    if not BalloonBody then
        return
    end

    local u14 = BalloonBody:Clone()

    if not u14:FindFirstChild("GuiAttach")
        or not u14:FindFirstChild("CenterAttach")
        or not u14:FindFirstChild("AlignOrientation") then
        return
    end

    u14.GuiAttach:Destroy()
    u14.CenterAttach:Destroy()
    u14.AlignOrientation:Destroy()
    u14.RopeAttach:Destroy()

    u14.Anchored = true
    u14.CanCollide = false
    u14.Parent = game.Workspace.Particles
    local Mesh = u14:FindFirstChild("Mesh")

    if not Mesh then
        u56 = u14.Size * 1.05
    else
        u56 = Mesh.Scale * 1.05

        if not u56 then
            u56 = u14.Size * 1.05
        end
    end

    if not Mesh then
        u64 = u14.Size * 3
    else
        u64 = Mesh.Scale * 3

        if not u64 then
            u64 = u14.Size * 3
        end
    end

    local v2 = 1 - u14.Transparency
    ;(require(((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("NumberTween")))).new({
        Dur = 0.3,
        EasingStyle = Enum.EasingStyle.Linear,
        EasingDir = Enum.EasingDirection.Out,
        OnUpdate = function(a1)
            -- Line: 154
            -- upvalues: BalloonBody (val), Mesh (val), u64 (val), u56 (val), u14 (val), u74 (upval)
            if BalloonBody.Parent then
                if not Mesh then
                    u14.Size = u64:Lerp(u56, (math.pow(a1, 0.25)))
                else
                    Mesh.Scale = u64:Lerp(u56, (math.pow(a1, 0.25)))
                end

                local v1 = 0.3
                    + 0.7
                        * (if not (a1 < 0.75) then
                            math.pow((a1 - 0.75) / 0.25, 0.5)
                        else
                            1 - math.pow(a1 / 0.75, 0.5))
                u14.CFrame = BalloonBody.CFrame
                u14.Color = BalloonBody.Color:Lerp(u74, 0.6 * (1 - a1))
            end
        end,
        OnComplete = function() -- Line: 175; upvalues: u14 (val)
            u14:Destroy()
        end,
    }):Play()
end

return u0