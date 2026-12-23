--[decompiled]
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.LocalScript
-- Decompile time: 7.82 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local LocalPlayer = Players.LocalPlayer
local MyTookyMarket = ReplicatedStorage:WaitForChild("MyTookyMarket")
local u29 = MyTookyMarket:WaitForChild("GetMarket")
local Buy = MyTookyMarket:WaitForChild("Buy")
local Open = MyTookyMarket:WaitForChild("Open")
local StockChanged = MyTookyMarket:WaitForChild("StockChanged")
local u42 = {}
u42.felt = Color3.fromRGB(23, 46, 36)
u42.feltDark = Color3.fromRGB(14, 29, 22)
u42.wood = Color3.fromRGB(88, 58, 36)
u42.paper = Color3.fromRGB(244, 234, 210)
u42.paperDim = Color3.fromRGB(196, 188, 170)
u42.ink = Color3.fromRGB(56, 38, 28)
u42.mute = Color3.fromRGB(125, 112, 94)
u42.cran = Color3.fromRGB(176, 38, 48)
u42.cranDark = Color3.fromRGB(116, 22, 32)
u42.gold = Color3.fromRGB(226, 174, 60)
u42.tape = Color3.fromRGB(232, 205, 120)

local function new(a1, a2, a3) -- Line: 30
    local v1 = Instance.new(a1)

    for k, v in pairs(a2) do
        v1[k] = v
    end

    v1.Parent = a3

    return v1
end

local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local u107 = Instance.new("ScreenGui")

for k, v in pairs({
    Name = "MyTookyMarketGui",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    Enabled = false,
    DisplayOrder = 20,
}) do
    u107[k] = v
end

u107.Parent = PlayerGui
local v1 = {
    BackgroundTransparency = 0.45,
    Text = "",
    AutoButtonColor = false,
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = Color3.new(0, 0, 0),
}
local u135 = Instance.new("TextButton")

for k2, i in pairs(v1) do
    u135[k2] = i
end

u135.Parent = u107
local v2 = {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(820, 520),
    BackgroundColor3 = u42.felt,
}
local u168 = Instance.new("Frame")

for k3, j in pairs(v2) do
    u168[k3] = j
end

u168.Parent = u107
v2 = {CornerRadius = UDim.new(0, 12)}
local UICorner = Instance.new("UICorner")

for k4, k5 in pairs(v2) do
    UICorner[k4] = k5
end

UICorner.Parent = u168
v2 = {Thickness = 7, Color = u42.wood}
local UIStroke = Instance.new("UIStroke")

for k6, n in pairs(v2) do
    UIStroke[k6] = n
end

UIStroke.Parent = u168
local u229 = Instance.new("UIScale")

for k7, m in pairs({}) do
    u229[k7] = m
end

u229.Parent = u168

local function fit() -- Line: 62; upvalues: Workspace (val), u229 (val)
    local CurrentCamera = Workspace.CurrentCamera

    if not CurrentCamera then
        return
    end

    local ViewportSize = CurrentCamera.ViewportSize
    u229.Scale = math.min(1, ViewportSize.X / 880, ViewportSize.Y / 580)
end

local CurrentCamera = Workspace.CurrentCamera

if CurrentCamera then
    local ViewportSize = CurrentCamera.ViewportSize
    u229.Scale = math.min(1, ViewportSize.X / 880, ViewportSize.Y / 580)
end

;(Workspace:GetPropertyChangedSignal("CurrentCamera")):Connect(fit)

if Workspace.CurrentCamera then
    (Workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(fit)
end

local v3 = {
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(10, 10),
    Size = UDim2.new(1, -20, 1, -20),
}
local v4 = Instance.new("Frame")

for k8, i5 in pairs(v3) do
    v4[k8] = i5
end

v4.Parent = u168
v3 = {CornerRadius = UDim.new(0, 8)}
local UICorner_2 = Instance.new("UICorner")

for k9, i6 in pairs(v3) do
    UICorner_2[k9] = i6
end

UICorner_2.Parent = v4
v3 = {Thickness = 1, Transparency = 0.7, Color = u42.paper}
local UIStroke_2 = Instance.new("UIStroke")

for k10, i7 in pairs(v3) do
    UIStroke_2[k10] = i7
end

UIStroke_2.Parent = v4
v3 = {
    BorderSizePixel = 0,
    Position = UDim2.fromOffset(52, 0),
    Size = UDim2.fromOffset(2, 24),
    BackgroundColor3 = u42.gold,
}
v4 = Instance.new("Frame")

for k11, i8 in pairs(v3) do
    v4[k11] = i8
end

v4.Parent = u168
v3 = {
    Image = "",
    Position = UDim2.fromOffset(20, 22),
    Size = UDim2.fromOffset(68, 68),
    BackgroundColor3 = u42.paper,
}
local u389 = Instance.new("ImageLabel")

for k12, i9 in pairs(v3) do
    u389[k12] = i9
end

u389.Parent = u168
v3 = {CornerRadius = UDim.new(1, 0)}
local UICorner_3 = Instance.new("UICorner")

for k13, i10 in pairs(v3) do
    UICorner_3[k13] = i10
end

UICorner_3.Parent = u389
v3 = {Thickness = 3, Color = u42.gold}
local UIStroke_3 = Instance.new("UIStroke")

for k14, i11 in pairs(v3) do
    UIStroke_3[k14] = i11
end

UIStroke_3.Parent = u389
v3 = {
    BackgroundTransparency = 1,
    Text = "MyTooky's Beesmas Market",
    TextSize = 40,
    Position = UDim2.fromOffset(104, 20),
    Size = UDim2.fromOffset(460, 44),
    Font = Enum.Font.Bangers,
    TextColor3 = u42.paper,
    TextXAlignment = Enum.TextXAlignment.Left,
}
local TextLabel = Instance.new("TextLabel")

for k15, i12 in pairs(v3) do
    TextLabel[k15] = i12
end

TextLabel.Parent = u168
v3 = {
    BackgroundTransparency = 1,
    Text = "six new beequips every hour. three of each. when they're gone, they're gone.",
    TextSize = 14,
    Position = UDim2.fromOffset(106, 62),
    Size = UDim2.fromOffset(460, 22),
    Font = Enum.Font.FredokaOne,
    TextColor3 = u42.paperDim,
    TextXAlignment = Enum.TextXAlignment.Left,
}
local TextLabel_2 = Instance.new("TextLabel")

for k16, i13 in pairs(v3) do
    TextLabel_2[k16] = i13
end

TextLabel_2.Parent = u168
local v5 = {
    Rotation = -2,
    Position = UDim2.new(1, -230, 0, 24),
    Size = UDim2.fromOffset(150, 62),
    BackgroundColor3 = u42.paper,
}
v3 = Instance.new("Frame")

for k17, i14 in pairs(v5) do
    v3[k17] = i14
end

v3.Parent = u168
v5 = {CornerRadius = UDim.new(0, 4)}
local UICorner_4 = Instance.new("UICorner")

for k18, i15 in pairs(v5) do
    UICorner_4[k18] = i15
end

UICorner_4.Parent = v3
v5 = {Thickness = 2, Color = u42.ink}
local UIStroke_4 = Instance.new("UIStroke")

for k19, i16 in pairs(v5) do
    UIStroke_4[k19] = i16
end

UIStroke_4.Parent = v3
v5 = {
    BackgroundTransparency = 1,
    Text = "NEW STOCK IN",
    TextSize = 11,
    Position = UDim2.fromOffset(0, 6),
    Size = UDim2.new(1, 0, 0, 16),
    Font = Enum.Font.GothamBold,
    TextColor3 = u42.mute,
}
local TextLabel_3 = Instance.new("TextLabel")

for k20, i17 in pairs(v5) do
    TextLabel_3[k20] = i17
end

TextLabel_3.Parent = v3
local v6 = {
    BackgroundTransparency = 1,
    Text = "--:--",
    TextSize = 34,
    Position = UDim2.fromOffset(0, 22),
    Size = UDim2.new(1, 0, 0, 34),
    Font = Enum.Font.Bangers,
    TextColor3 = u42.cran,
}
local u627 = Instance.new("TextLabel")

for k21, i18 in pairs(v6) do
    u627[k21] = i18
end

u627.Parent = v3
v6 = {
    Text = "X",
    TextSize = 18,
    AutoButtonColor = true,
    Position = UDim2.new(1, -58, 0, 22),
    Size = UDim2.fromOffset(34, 34),
    BackgroundColor3 = u42.cran,
    Font = Enum.Font.FredokaOne,
    TextColor3 = u42.paper,
}
v3 = Instance.new("TextButton")

for k22, i19 in pairs(v6) do
    v3[k22] = i19
end

v3.Parent = u168
v6 = {CornerRadius = UDim.new(1, 0)}
local UICorner_5 = Instance.new("UICorner")

for k23, i20 in pairs(v6) do
    UICorner_5[k23] = i20
end

UICorner_5.Parent = v3
v6 = {Thickness = 2, Color = u42.cranDark}
local UIStroke_5 = Instance.new("UIStroke")

for k24, i21 in pairs(v6) do
    UIStroke_5[k24] = i21
end

UIStroke_5.Parent = v3
local v7 = {
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(20, 108),
    Size = UDim2.new(1, -40, 1, -128),
}
local u731 = Instance.new("Frame")

for k25, i22 in pairs(v7) do
    u731[k25] = i22
end

u731.Parent = u168
v7 = {
    CellSize = UDim2.fromOffset(250, 190),
    CellPadding = UDim2.fromOffset(15, 18),
    SortOrder = Enum.SortOrder.LayoutOrder,
    HorizontalAlignment = Enum.HorizontalAlignment.Center,
}
local UIGridLayout = Instance.new("UIGridLayout")

for k26, i23 in pairs(v7) do
    UIGridLayout[k26] = i23
end

UIGridLayout.Parent = u731
local v8 = {
    BackgroundTransparency = 1,
    TextTransparency = 1,
    Text = "",
    TextSize = 16,
    ZIndex = 10,
    AnchorPoint = Vector2.new(0.5, 1),
    Position = UDim2.new(0.5, 0, 1, -14),
    Size = UDim2.fromOffset(380, 32),
    BackgroundColor3 = u42.paper,
    Font = Enum.Font.FredokaOne,
    TextColor3 = u42.ink,
}
local u796 = Instance.new("TextLabel")

for k27, i24 in pairs(v8) do
    u796[k27] = i24
end

u796.Parent = u168
v8 = {CornerRadius = UDim.new(0, 5)}
local UICorner_6 = Instance.new("UICorner")

for k28, i25 in pairs(v8) do
    UICorner_6[k28] = i25
end

UICorner_6.Parent = u796
local u833 = 0

local function showToast(a1, a2) -- Line: 193; upvalues: u833 (ref), u796 (val), u42 (val), TweenService (val)
    u833 = u833 + 1
    local u4 = u833
    u796.Text = a1
    local v1 = u796
    local cranDark = a2 and Color3.fromRGB(30, 100, 55) or u42.cranDark
    v1.TextColor3 = cranDark
    u796.BackgroundTransparency = 0
    u796.TextTransparency = 0

    task.delay(
        2.6,
        function() -- Line: 200; upvalues: u4 (val), u833 (upval), TweenService (upval), u796 (upval)
            if u4 == u833 then
                TweenService:Create(
                    u796,
                    TweenInfo.new(0.4),
                    {BackgroundTransparency = 1, TextTransparency = 1}
                ):Play()
            end
        end
    )
end

local u837 = nil
local u838 = {}
local u839 = {-1.2, 0.8, -0.6, 1, -0.9, 1.3}
local u846 = false

local function starText(a1) -- Line: 215
    return string.format("<font color=\"#E2AE3C\">%s</font><font color=\"#BDB29C\">%s</font>", string.rep("★", a1), (string.rep("★", 5 - a1)))
end

local function setStock(a1, a2) -- Line: 221; upvalues: u838 (ref), u42 (val)
    local v1 = u838[a1]

    if not v1 then
        return
    end

    local v2 = a2 <= 0
    v1.button.Text = if not v2 then "TAKE IT   -   " .. a2 .. " left" else "SOLD OUT"
    local button_2 = v1.button
    local paperDim = v2 and u42.paperDim or u42.cran
    button_2.BackgroundColor3 = paperDim
    local button_3 = v1.button
    local mute = v2 and u42.mute or u42.paper
    button_3.TextColor3 = mute
    v1.button.Active = not v2
    local stroke = v1.stroke
    local mute_2 = v2 and u42.mute or u42.cranDark
    stroke.Color = mute_2
    v1.stamp.Visible = v2
    local card = v1.card
    local paper = v2 and Color3.fromRGB(216, 207, 187) or u42.paper
    card.BackgroundColor3 = paper
end

local function buildCard(a1, a2, a3)
    -- Line: 236
    -- upvalues: u42 (val), u839 (val), u731 (val), TweenService (val), u846 (ref), u837 (ref), Buy (val)
    -- upvalues: showToast (val), u833 (ref), u796 (val), u838 (ref), setStock (val)
    local v1 = {
        BackgroundColor3 = u42.paper,
        Rotation = u839[a1.Id] or 0,
        LayoutOrder = a1.Id,
    }
    local v2 = Instance.new("Frame")

    for k, v in pairs(v1) do
        v2[k] = v
    end

    v2.Parent = u731
    v1 = {CornerRadius = UDim.new(0, 4)}
    local UICorner = Instance.new("UICorner")

    for k2, i in pairs(v1) do
        UICorner[k2] = i
    end

    UICorner.Parent = v2
    v1 = {Thickness = 2, Color = u42.ink}
    local UIStroke = Instance.new("UIStroke")

    for k3, j in pairs(v1) do
        UIStroke[k3] = j
    end

    UIStroke.Parent = v2
    v1 = {
        BackgroundTransparency = 0.15,
        BorderSizePixel = 0,
        ZIndex = 3,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0, 0),
        Size = UDim2.fromOffset(58, 16),
        BackgroundColor3 = u42.tape,
        Rotation = 3 - a1.Id,
    }
    local Frame = Instance.new("Frame")

    for k4, k5 in pairs(v1) do
        Frame[k4] = k5
    end

    Frame.Parent = v2
    v1 = {
        BackgroundTransparency = 1,
        TextSize = 20,
        Position = UDim2.fromOffset(12, 12),
        Size = UDim2.new(1, -24, 0, 26),
        Font = Enum.Font.FredokaOne,
        Text = a1.Name,
        TextColor3 = u42.ink,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }
    local TextLabel = Instance.new("TextLabel")

    for k6, n in pairs(v1) do
        TextLabel[k6] = n
    end

    TextLabel.Parent = v2
    v1 = {
        BackgroundTransparency = 1,
        TextSize = 11,
        Position = UDim2.fromOffset(12, 38),
        Size = UDim2.new(1, -24, 0, 14),
        Font = Enum.Font.GothamBold,
        Text = (string.upper(a1.Rarity)) .. "  -  POTENTIAL " .. a1.Stars .. "/5",
        TextColor3 = u42.mute,
        TextXAlignment = Enum.TextXAlignment.Left,
    }
    local TextLabel_2 = Instance.new("TextLabel")

    for k7, m in pairs(v1) do
        TextLabel_2[k7] = m
    end

    TextLabel_2.Parent = v2
    v1 = {
        BackgroundTransparency = 1,
        RichText = true,
        TextSize = 22,
        Position = UDim2.fromOffset(10, 52),
        Size = UDim2.new(1, -20, 0, 24),
        Font = Enum.Font.FredokaOne,
    }
    local Stars = a1.Stars
    v1.Text = string.format("<font color=\"#E2AE3C\">%s</font><font color=\"#BDB29C\">%s</font>", string.rep("★", Stars), (string.rep("★", 5 - Stars)))
    v1.TextXAlignment = Enum.TextXAlignment.Left
    local TextLabel_3 = Instance.new("TextLabel")

    for k8, i5 in pairs(v1) do
        TextLabel_3[k8] = i5
    end

    TextLabel_3.Parent = v2
    v1 = {
        BackgroundTransparency = 1,
        TextSize = 12,
        TextWrapped = true,
        Position = UDim2.fromOffset(12, 78),
        Size = UDim2.new(1, -24, 0, 48),
        Font = Enum.Font.GothamMedium,
        Text = a1.Description,
        TextColor3 = u42.ink,
        TextTruncate = Enum.TextTruncate.AtEnd,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
    }
    local TextLabel_4 = Instance.new("TextLabel")

    for k9, i6 in pairs(v1) do
        TextLabel_4[k9] = i6
    end

    TextLabel_4.Parent = v2
    v1 = {
        BackgroundTransparency = 1,
        TextSize = 11,
        Position = UDim2.fromOffset(12, 130),
        Size = UDim2.new(1, -24, 0, 14),
        Font = Enum.Font.GothamBold,
        Text = a3,
        TextColor3 = u42.mute,
        TextXAlignment = Enum.TextXAlignment.Left,
    }
    local TextLabel_5 = Instance.new("TextLabel")

    for k10, i7 in pairs(v1) do
        TextLabel_5[k10] = i7
    end

    TextLabel_5.Parent = v2
    local v3 = {
        Text = "",
        TextSize = 15,
        AutoButtonColor = false,
        Position = UDim2.fromOffset(10, 150),
        Size = UDim2.new(1, -20, 0, 30),
        BackgroundColor3 = u42.cran,
        Font = Enum.Font.FredokaOne,
        TextColor3 = u42.paper,
    }
    local u318 = Instance.new("TextButton")

    for k11, i8 in pairs(v3) do
        u318[k11] = i8
    end

    u318.Parent = v2
    v3 = {CornerRadius = UDim.new(0, 4)}
    local UICorner_2 = Instance.new("UICorner")

    for k12, i9 in pairs(v3) do
        UICorner_2[k12] = i9
    end

    UICorner_2.Parent = u318
    local v4 = {Thickness = 2, Color = u42.cranDark}
    v3 = Instance.new("UIStroke")

    for k13, i10 in pairs(v4) do
        v3[k13] = i10
    end

    v3.Parent = u318
    local v5 = {
        BackgroundTransparency = 1,
        Text = "SOLD OUT",
        TextSize = 40,
        Rotation = -12,
        Visible = false,
        ZIndex = 5,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.45),
        Size = UDim2.fromOffset(170, 44),
        Font = Enum.Font.Bangers,
        TextColor3 = u42.cran,
    }
    v4 = Instance.new("TextLabel")

    for k14, i11 in pairs(v5) do
        v4[k14] = i11
    end

    v4.Parent = v2
    v5 = {Thickness = 2, Color = u42.cran}
    local UIStroke_2 = Instance.new("UIStroke")

    for k15, i12 in pairs(v5) do
        UIStroke_2[k15] = i12
    end

    UIStroke_2.Parent = v4
    u318.MouseEnter:Connect(function() -- Line: 341; upvalues: u318 (val), TweenService (upval)
        if u318.Active then
            TweenService:Create(
                u318,
                TweenInfo.new(0.12),
                {BackgroundColor3 = Color3.fromRGB(198, 52, 64)}
            ):Play()
        end
    end)

    u318.MouseLeave:Connect(function() -- Line: 346; upvalues: u318 (val), TweenService (upval), u42 (upval)
        if u318.Active then
            TweenService:Create(
                u318,
                TweenInfo.new(0.12),
                {BackgroundColor3 = u42.cran}
            ):Play()
        end
    end)

    u318.Activated:Connect(function()
        -- Line: 351
        -- upvalues: u846 (upval), u837 (upval), u318 (val), Buy (upval), a1 (val), showToast (upval), u833 (upval)
        -- upvalues: u796 (upval), u42 (upval), TweenService (upval)
        if not u846 and u837 and u318.Active then
            u846 = true
            local success, err, v1 = pcall(Buy.InvokeServer, Buy, u837.HourKey, a1.Id)

            if not success then
                u833 = u833 + 1
                local u22 = u833
                u796.Text = "Couldn't reach the market"
                u796.TextColor3 = u42.cranDark
                u796.BackgroundTransparency = 0
                u796.TextTransparency = 0

                task.delay(
                    2.6,
                    function() -- Line: 200; upvalues: u22 (val), u833 (upval), TweenService (upval), u796 (upval)
                        if u22 == u833 then
                            TweenService:Create(
                                u796,
                                TweenInfo.new(0.4),
                                {BackgroundTransparency = 1, TextTransparency = 1}
                            ):Play()
                        end
                    end
                )
            else
                showToast(v1 or "Something went wrong", err)
            end

            u846 = false
        end
    end)

    u838[a1.Id] = {card = v2, button = u318, stroke = v3, stamp = v4}
    setStock(a1.Id, a2)
end

local u852 = false

local function apply(a1)
    -- Line: 374
    -- upvalues: u837 (ref), setStock (val), u838 (ref), buildCard (val), u852 (ref), Players (val), u389 (val)
    local v1

    if u837 and u837.HourKey == a1.HourKey then
        u837 = a1

        for i, v in ipairs(a1.Stock) do
            setStock(i, v)
        end

        return
    end

    u837 = a1

    for k, i2 in pairs(u838) do
        i2.card:Destroy()
    end

    u838 = {}

    for i3, j in ipairs(a1.Listings) do
        v1 = a1.Stock[j.Id]
        buildCard(j, v1, a1.PriceText)
    end

    if not u852 and a1.ShopkeeperId and 0 < a1.ShopkeeperId then
        local success, err = pcall(Players.GetUserThumbnailAsync, Players, a1.ShopkeeperId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)

        if success then
            u389.Image = err
            u852 = true
        end
    end
end

local function refresh() -- Line: 399; upvalues: u29 (val), apply (val)
    local success, err = pcall(u29.InvokeServer, u29)

    if success and err then
        apply(err)
    end
end

StockChanged.OnClientEvent:Connect(function(a1, a2, a3) -- Line: 406; upvalues: u837 (ref), setStock (val)
    if u837 and u837.HourKey == a1 then
        u837.Stock[a2] = a3
        setStock(a2, a3)
    end
end)

local function shut() -- Line: 428; upvalues: u107 (val)
    u107.Enabled = false
end

Open.OnClientEvent:Connect(function()
    -- Line: 416
    -- upvalues: u107 (val), u135 (val), u168 (val), TweenService (val), u29 (val), apply (val)
    if u107.Enabled then
        return
    end

    u107.Enabled = true
    u135.BackgroundTransparency = 1
    u168.Position = UDim2.new(0.5, 0, 0.5, 40)

    TweenService:Create(
        u135,
        TweenInfo.new(0.25),
        {BackgroundTransparency = 0.45}
    ):Play()

    TweenService:Create(
        u168,
        TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
        {Position = UDim2.fromScale(0.5, 0.5)}
    ):Play()

    local success, err = pcall(u29.InvokeServer, u29)

    if success and err then
        apply(err)
    end
end)

v3.Activated:Connect(shut)
u135.Activated:Connect(shut)

task.spawn(function()
    -- Line: 436
    -- upvalues: u107 (val), u837 (ref), Workspace (val), u627 (val), u29 (val), apply (val)
    local err, success, v1
    local v2 = 0

    while true do
        task.wait(1)

        if u107.Enabled and u837 then
            v2 = v2 + 1
            v1 = math.floor((math.max(u837.EndsAt - Workspace:GetServerTimeNow(), 0)))
            u627.Text = string.format("%02d:%02d", v1 // 60, v1 % 60)

            if v1 <= 0 or v2 % 15 == 0 then
                success, err = pcall(u29.InvokeServer, u29)

                if success and err then
                    apply(err)
                end
            end
        end
    end
end)