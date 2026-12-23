--[decompiled]
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.LocalScript
-- Decompile time: 10.69 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local MarketplaceService = game:GetService("MarketplaceService")
local ProximityPromptService = game:GetService("ProximityPromptService")
local LocalPlayer = Players.LocalPlayer
local v1 = LocalPlayer:WaitForChild("PlayerGui")
local SpinSystemFunction = ReplicatedStorage:WaitForChild("SpinSystemFunction")
local SpinSystemResult = ReplicatedStorage:WaitForChild("SpinSystemResult")
local u771 = {}
u771.Wax = Color3.fromRGB(255, 190, 70)
u771.Bq4 = Color3.fromRGB(176, 120, 255)
u771.Bq5 = Color3.fromRGB(255, 220, 100)
u771.Panel = Color3.fromRGB(34, 24, 18)
u771.Ember = Color3.fromRGB(255, 150, 40)
u771.Green = Color3.fromRGB(88, 190, 70)
u771.Text = Color3.fromRGB(255, 244, 225)
u771.Muted = Color3.fromRGB(205, 185, 160)
local u772 = nil
local u773 = false
local u774 = Random.new()

local function new(a1, a2, a3) -- Line: 43
    local v1 = Instance.new(a1)
    local _pairs = pairs

    for k, v in _pairs(
        a2 or {}
    ) do
        v1[k] = v
    end

    local _ipairs = ipairs

    for i, i2 in _ipairs(
        a3 or {}
    ) do
        i2.Parent = v1
    end

    return v1
end

local function corner(a1) -- Line: 54; upvalues: new (val)
    return (new(
        "UICorner",
        {CornerRadius = UDim.new(0, a1)}
    ))
end

local function stroke(a1, a2, a3) -- Line: 58; upvalues: new (val)
    return (new(
        "UIStroke",
        {
            Color = a1,
            Thickness = a2,
            Transparency = a3 or 0,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }
    ))
end

local u776 = {}

local function getIcon(a1) -- Line: 71; upvalues: u776 (val), ReplicatedStorage (val)
    local v1 = a1.Kind .. ":" .. (a1.Name or "")

    if u776[v1] ~= nil then
        return u776[v1] or nil
    end

    local u11 = nil
    pcall(function() -- Line: 77; upvalues: a1 (val), ReplicatedStorage (upval), u11 (ref)
        if a1.Kind == "Beequip" then
            local v1 = require(ReplicatedStorage.Game.Equipment.Beequips.BeequipTypes).Get(a1.Name)
            u11 = v1 and v1.Icon

            return
        end

        local EggTypes = require(ReplicatedStorage.Game.ItemsAndEconomy.EggTypes)
        local Get = EggTypes.Get and EggTypes.Get("DebugWax")
        u11 = Get and (Get.Icon or Get.Image)
    end)

    u776[v1] = u11 or false

    return u11
end

local function entryColor(a1) -- Line: 92; upvalues: u771 (val)
    if a1.Kind == "Wax" then
        return u771.Wax
    end

    return a1.Potential and 5 <= a1.Potential and u771.Bq5 or u771.Bq4
end

local function stars(a1) -- Line: 99
    return (string.rep("★", a1)) .. string.rep("☆", 5 - a1)
end

local function entryTitle(a1) -- Line: 103
    if a1.Kind == "Wax" then
        return a1.Amount and 1 < a1.Amount and "Debug Wax x" .. a1.Amount or "Debug Wax"
    end

    return a1.Name
end

local function pickDecoy() -- Line: 110; upvalues: u772 (ref), u774 (val)
    local v1 = 0

    for i, v in ipairs(u772.Rewards) do
        v1 = v1 + v.Percent
    end

    local v2 = u774:NextNumber(0, v1)
    v1 = 0
    local v3 = u772.Rewards[#u772.Rewards]

    for i2, i3 in ipairs(u772.Rewards) do
        v1 = v1 + i3.Percent

        if v2 <= v1 then
            v3 = i3
            break
        end
    end

    if v3.Kind == "Wax" then
        return {Kind = "Wax", Name = "Debug Wax", Amount = v3.Amount}
    end

    local BeequipNames = u772.BeequipNames

    return {
        Kind = "Beequip",
        Name = BeequipNames[u774:NextInteger(1, #BeequipNames)],
        Potential = v3.Potential,
    }
end

local u778 = new(
    "ScreenGui",
    {
        Name = "BeequipForgeGui",
        ResetOnSpawn = false,
        DisplayOrder = 60,
        IgnoreGuiInset = true,
        Enabled = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    }
)
local v2 = new(
    "Frame",
    {
        Name = "Dim",
        BackgroundTransparency = 0.4,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(10, 6, 3),
        Parent = u778,
    }
)
local u780 = new(
    "Frame",
    {
        Name = "Panel",
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.62, 0.8),
        BackgroundColor3 = u771.Panel,
        Parent = v2,
    },
    {
        new(
            "UICorner",
            {CornerRadius = UDim.new(0, 18)}
        ),
        new(
            "UIStroke",
            {
                Thickness = 2.5,
                Transparency = 0,
                Color = u771.Ember,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            }
        ),
        new(
            "UISizeConstraint",
            {MinSize = Vector2.new(360, 420), MaxSize = Vector2.new(760, 560)}
        ),
        (new(
            "UIGradient",
            {
                Rotation = 90,
                Color = ColorSequence.new(Color3.fromRGB(58, 38, 26), Color3.fromRGB(26, 18, 14)),
            }
        )),
    }
)

new(
    "TextLabel",
    {
        Name = "Title",
        BackgroundTransparency = 1,
        Text = "BEEQUIP FORGE",
        TextScaled = true,
        Position = UDim2.fromScale(0.05, 0.02),
        Size = UDim2.fromScale(0.8, 0.09),
        Font = Enum.Font.FredokaOne,
        TextColor3 = u771.Ember,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = u780,
    },
    {
        (new(
            "UITextSizeConstraint",
            {MaxTextSize = 38}
        )),
    }
)

new(
    "TextLabel",
    {
        Name = "Subtitle",
        BackgroundTransparency = 1,
        Text = "Attune the core for Debug Waxes or 4/5 - 5/5 Potential Beequips.",
        TextScaled = true,
        Position = UDim2.fromScale(0.05, 0.105),
        Size = UDim2.fromScale(0.9, 0.06),
        Font = Enum.Font.GothamMedium,
        TextColor3 = u771.Muted,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = u780,
    },
    {
        (new(
            "UITextSizeConstraint",
            {MaxTextSize = 16}
        )),
    }
)

local u781 = new(
    "TextButton",
    {
        Name = "Close",
        Text = "X",
        TextSize = 18,
        AutoButtonColor = true,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(0.97, 0, 0.025, 0),
        Size = UDim2.fromOffset(38, 38),
        BackgroundColor3 = Color3.fromRGB(150, 60, 45),
        Font = Enum.Font.GothamBlack,
        TextColor3 = Color3.new(1, 1, 1),
        Parent = u780,
    },
    {
        (new(
            "UICorner",
            {CornerRadius = UDim.new(0, 10)}
        )),
    }
)
local u782 = new(
    "Frame",
    {
        Name = "Reel",
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Position = UDim2.fromScale(0.04, 0.2),
        Size = UDim2.fromScale(0.92, 0.3),
        BackgroundColor3 = Color3.fromRGB(18, 12, 9),
        Parent = u780,
    },
    {
        new(
            "UICorner",
            {CornerRadius = UDim.new(0, 14)}
        ),
        new(
            "UIStroke",
            {
                Thickness = 2,
                Transparency = 0,
                Color = Color3.fromRGB(120, 80, 40),
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            }
        ),
        (new(
            "UISizeConstraint",
            {MinSize = Vector2.new(300, 150)}
        )),
    }
)
local u783 = new(
    "Frame",
    {
        Name = "Strip",
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(5460, 150),
        Parent = u782,
    }
)

new(
    "Frame",
    {
        Name = "Marker",
        BorderSizePixel = 0,
        ZIndex = 5,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, 0),
        Size = UDim2.new(0, 3, 1, 0),
        BackgroundColor3 = u771.Ember,
        Parent = u782,
    },
    {
        (new(
            "UIGradient",
            {
                Rotation = 90,
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0.6),
                    NumberSequenceKeypoint.new(0.5, 0),
                    (NumberSequenceKeypoint.new(1, 0.6)),
                }),
            }
        )),
    }
)

for i, v in ipairs({0, 1}) do
    new(
        "Frame",
        {
            BorderSizePixel = 0,
            ZIndex = 4,
            AnchorPoint = Vector2.new(v, 0),
            Position = UDim2.fromScale(v, 0),
            Size = UDim2.fromScale(0.14, 1),
            BackgroundColor3 = Color3.fromRGB(18, 12, 9),
            Parent = u782,
        },
        {
            (new(
                "UIGradient",
                {
                    Rotation = if v ~= 0 then 180 else 0,
                    Transparency = NumberSequence.new(0, 1),
                }
            )),
        }
    )
end

local u382 = new(
    "TextLabel",
    {
        Name = "Status",
        BackgroundTransparency = 1,
        Text = "The core is warm and ready.",
        TextScaled = true,
        Position = UDim2.fromScale(0.04, 0.515),
        Size = UDim2.fromScale(0.92, 0.055),
        Font = Enum.Font.GothamMedium,
        TextColor3 = u771.Text,
        Parent = u780,
    },
    {
        (new(
            "UITextSizeConstraint",
            {MaxTextSize = 17}
        )),
    }
)

local function makeButton(a1, a2, a3, a4, a5) -- Line: 278; upvalues: new (val), u780 (val)
    local v1 = new(
        "TextButton",
        {
            Text = "",
            AutoButtonColor = true,
            Name = a1,
            Position = UDim2.fromScale(a2, 0.585),
            Size = UDim2.fromScale(0.45, 0.17),
            BackgroundColor3 = a3,
            Parent = u780,
        },
        {
            new(
                "UICorner",
                {CornerRadius = UDim.new(0, 14)}
            ),
            (new(
                "UIStroke",
                {
                    Thickness = 2,
                    Transparency = 0.6,
                    Color = Color3.fromRGB(0, 0, 0),
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                }
            )),
        }
    )
    new(
        "TextLabel",
        {
            Name = "Line1",
            BackgroundTransparency = 1,
            TextScaled = true,
            Position = UDim2.fromScale(0.05, 0.1),
            Size = UDim2.fromScale(0.9, 0.5),
            Font = Enum.Font.FredokaOne,
            Text = a4,
            TextColor3 = Color3.new(1, 1, 1),
            Parent = v1,
        },
        {
            (new(
                "UITextSizeConstraint",
                {MaxTextSize = 24}
            )),
        }
    )

    new(
        "TextLabel",
        {
            Name = "Line2",
            BackgroundTransparency = 1,
            TextTransparency = 0.1,
            TextScaled = true,
            Position = UDim2.fromScale(0.05, 0.6),
            Size = UDim2.fromScale(0.9, 0.3),
            Font = Enum.Font.GothamMedium,
            Text = a5,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            Parent = v1,
        },
        {
            (new(
                "UITextSizeConstraint",
                {MaxTextSize = 14}
            )),
        }
    )

    return v1
end

local u390 = makeButton("BeanButton", 0.04, u771.Green, "Forge with Beans", "...")
local u401 = makeButton("RobuxButton", 0.51, Color3.fromRGB(230, 150, 30), "Forge with Robux", "...")
local u423 = new(
    "TextLabel",
    {
        Name = "Odds",
        BackgroundTransparency = 1,
        Text = "",
        TextScaled = true,
        TextWrapped = true,
        Position = UDim2.fromScale(0.05, 0.775),
        Size = UDim2.fromScale(0.9, 0.2),
        Font = Enum.Font.Gotham,
        TextColor3 = u771.Muted,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        Parent = u780,
    },
    {
        (new(
            "UITextSizeConstraint",
            {MaxTextSize = 14}
        )),
    }
)
local u445 = new(
    "Frame",
    {
        Name = "Reveal",
        BackgroundTransparency = 0.12,
        Visible = false,
        ZIndex = 20,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(12, 8, 5),
        Parent = u780,
    },
    {
        (new(
            "UICorner",
            {CornerRadius = UDim.new(0, 18)}
        )),
    }
)
local u483 = new(
    "Frame",
    {
        ZIndex = 21,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.55, 0.7),
        BackgroundColor3 = Color3.fromRGB(44, 30, 22),
        Parent = u445,
    },
    {
        new(
            "UICorner",
            {CornerRadius = UDim.new(0, 16)}
        ),
        (new(
            "UISizeConstraint",
            {MinSize = Vector2.new(240, 280)}
        )),
    }
)
local u490 = new(
    "UIStroke",
    {
        Thickness = 3,
        Transparency = 0,
        Color = u771.Ember,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }
)
u490.Parent = u483

new(
    "TextLabel",
    {
        BackgroundTransparency = 1,
        Text = "FORGED!",
        TextScaled = true,
        ZIndex = 22,
        Position = UDim2.fromScale(0.05, 0.03),
        Size = UDim2.fromScale(0.9, 0.1),
        Font = Enum.Font.FredokaOne,
        TextColor3 = u771.Ember,
        Parent = u483,
    }
)

local u526 = new(
    "ImageLabel",
    {
        BackgroundTransparency = 1,
        ZIndex = 22,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, 0.15),
        Size = UDim2.fromScale(0.5, 0.35),
        ScaleType = Enum.ScaleType.Fit,
        Parent = u483,
    },
    {
        (new(
            "UIAspectRatioConstraint",
            {AspectRatio = 1}
        )),
    }
)
local u543 = new(
    "TextLabel",
    {
        BackgroundTransparency = 1,
        Text = "",
        TextScaled = true,
        ZIndex = 22,
        Visible = false,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, 0.15),
        Size = UDim2.fromScale(0.5, 0.35),
        Font = Enum.Font.GothamBlack,
        Parent = u483,
    }
)
local u557 = new(
    "TextLabel",
    {
        BackgroundTransparency = 1,
        Text = "",
        TextScaled = true,
        ZIndex = 22,
        Position = UDim2.fromScale(0.05, 0.52),
        Size = UDim2.fromScale(0.9, 0.12),
        Font = Enum.Font.FredokaOne,
        TextColor3 = u771.Text,
        Parent = u483,
    }
)
local u571 = new(
    "TextLabel",
    {
        BackgroundTransparency = 1,
        Text = "",
        TextScaled = true,
        ZIndex = 22,
        Position = UDim2.fromScale(0.05, 0.65),
        Size = UDim2.fromScale(0.9, 0.09),
        Font = Enum.Font.GothamBold,
        TextColor3 = u771.Bq5,
        Parent = u483,
    }
)

new(
    "TextLabel",
    {
        BackgroundTransparency = 1,
        Text = "Added to your inventory",
        TextScaled = true,
        ZIndex = 22,
        Position = UDim2.fromScale(0.05, 0.75),
        Size = UDim2.fromScale(0.9, 0.06),
        Font = Enum.Font.Gotham,
        TextColor3 = u771.Muted,
        Parent = u483,
    }
)

local v3 = new(
    "TextButton",
    {
        Text = "Collect",
        TextScaled = true,
        ZIndex = 23,
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.fromScale(0.5, 0.96),
        Size = UDim2.fromScale(0.6, 0.11),
        BackgroundColor3 = u771.Green,
        Font = Enum.Font.FredokaOne,
        TextColor3 = Color3.new(1, 1, 1),
        Parent = u483,
    },
    {
        new(
            "UICorner",
            {CornerRadius = UDim.new(0, 12)}
        ),
        (new(
            "UITextSizeConstraint",
            {MaxTextSize = 22}
        )),
    }
)
local u643 = new(
    "Frame",
    {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 30,
        Active = false,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.new(1, 1, 1),
        Parent = u780,
    },
    {
        (new(
            "UICorner",
            {CornerRadius = UDim.new(0, 18)}
        )),
    }
)
local u648 = new(
    "Sound",
    {SoundId = "rbxasset://sounds/button.wav", Volume = 0.35, Parent = u778}
)
local u652 = new(
    "Sound",
    {SoundId = "rbxasset://sounds/electronicpingshort.wav", Volume = 0.6, Parent = u778}
)
u778.Parent = v1

local function makeTile(a1, a2)
    -- Line: 450
    -- upvalues: u771 (val), new (val), u783 (val), u776 (val), ReplicatedStorage (val)
    local v1
    local Wax = if a1.Kind ~= "Wax" then
        a1.Potential and 5 <= a1.Potential and u771.Bq5 or u771.Bq4
    else
        u771.Wax
    local v2 = new(
        "Frame",
        {
            BorderSizePixel = 0,
            Name = "Tile" .. a2,
            Position = UDim2.fromOffset((a2 - 1) * 130, 15),
            Size = UDim2.fromOffset(120, 120),
            BackgroundColor3 = Color3.fromRGB(46, 32, 24),
            Parent = u783,
        },
        {
            new(
                "UICorner",
                {CornerRadius = UDim.new(0, 12)}
            ),
            (new(
                "UIStroke",
                {
                    Thickness = 2.5,
                    Transparency = 0,
                    Color = Wax,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                }
            )),
        }
    )

    new(
        "UIGradient",
        {
            Rotation = 90,
            Color = ColorSequence.new(Wax:Lerp(Color3.new(0, 0, 0), 0.55), Color3.fromRGB(30, 22, 16)),
            Parent = v2,
        }
    )

    local v3 = a1.Kind .. ":" .. (a1.Name or "")

    if u776[v3] == nil then
        local u83 = nil
        pcall(function() -- Line: 77; upvalues: a1 (val), ReplicatedStorage (upval), u83 (ref)
            if a1.Kind == "Beequip" then
                local v1 = require(ReplicatedStorage.Game.Equipment.Beequips.BeequipTypes).Get(a1.Name)
                u83 = v1 and v1.Icon

                return
            end

            local EggTypes = require(ReplicatedStorage.Game.ItemsAndEconomy.EggTypes)
            local Get = EggTypes.Get and EggTypes.Get("DebugWax")
            u83 = Get and (Get.Icon or Get.Image)
        end)

        u776[v3] = u83 or false
        v1 = u83
    else
        v1 = u776[v3] or nil
    end

    if not v1 then
        new(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                TextScaled = true,
                AnchorPoint = Vector2.new(0.5, 0),
                Position = UDim2.fromScale(0.5, 0.08),
                Size = UDim2.fromScale(0.62, 0.55),
                Font = Enum.Font.GothamBlack,
                Text = if a1.Kind ~= "Wax" then "✦" else "🕯",
                TextColor3 = Wax,
                Parent = v2,
            }
        )
    else
        new(
            "ImageLabel",
            {
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0),
                Position = UDim2.fromScale(0.5, 0.08),
                Size = UDim2.fromScale(0.62, 0.62),
                Image = v1,
                ScaleType = Enum.ScaleType.Fit,
                Parent = v2,
            }
        )
    end

    local v4 = {
        BackgroundTransparency = 1,
        TextScaled = true,
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.fromScale(0.5, 0.97),
        Size = UDim2.fromScale(0.92, 0.2),
        Font = Enum.Font.GothamBold,
    }
    v4.Text = if a1.Kind ~= "Wax" then
        a1.Name
    else
        a1.Amount and 1 < a1.Amount and "Debug Wax x" .. a1.Amount or "Debug Wax"
    v4.TextColor3 = u771.Text
    v4.Parent = v2

    new(
        "TextLabel",
        v4,
        {
            (new(
                "UITextSizeConstraint",
                {MaxTextSize = 13}
            )),
        }
    )

    if a1.Potential then
        new(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                TextScaled = true,
                Position = UDim2.fromScale(0.05, 0.02),
                Size = UDim2.fromScale(0.9, 0.16),
                Font = Enum.Font.GothamBold,
                Text = a1.Potential .. "/5",
                TextColor3 = Wax,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = v2,
            },
            {
                (new(
                    "UITextSizeConstraint",
                    {MaxTextSize = 14}
                )),
            }
        )
    end

    return v2
end

local function showIdleTiles() -- Line: 519; upvalues: u783 (val), u772 (ref), makeTile (val), pickDecoy (val)
    u783:ClearAllChildren()

    u783.Position = UDim2.fromOffset(10, 0)

    if not u772 then
        return
    end

    for i = 1, 12 do
        makeTile(pickDecoy(), i)
    end
end

local function setStatus(a1) -- Line: 533; upvalues: u382 (val)
    u382.Text = a1
end

local function setBusy(a1) -- Line: 537; upvalues: u773 (ref), u390 (val), u401 (val), u781 (val)
    u773 = a1
    u390.Active = not a1
    u401.Active = not a1
    u390.AutoButtonColor = not a1
    u401.AutoButtonColor = not a1
    u390.BackgroundTransparency = if not a1 then 0 else 0.5
    u401.BackgroundTransparency = if not a1 then 0 else 0.5
    u781.Visible = not a1
end

local function refreshTexts() -- Line: 548; upvalues: u772 (ref), u390 (val), u401 (val), u423 (val)
    if not u772 then
        return
    end

    u390.Line2.Text = u772.BeanCostText
    u401.Line2.Text = "R$ " .. tostring(u772.RobuxPrice)
    local v1 = {}

    for i, v in ipairs(u772.Rewards) do
        table.insert(v1, (if v.Kind ~= "Wax" then v.Potential .. "/5 Potential Beequip" else 1 < v.Amount and "Debug Wax x" .. v.Amount or "Debug Wax") .. ": " .. (tostring(v.Percent)) .. "%")
    end

    u423.Text = "Chances per forge  -  " .. table.concat(v1, "   |   ")
end

local function showReveal(a1)
    -- Line: 571
    -- upvalues: u771 (val), u490 (val), u557 (val), u571 (val), u776 (val), ReplicatedStorage (val), u526 (val)
    -- upvalues: u543 (val), u445 (val), u483 (val), TweenService (val), u652 (val)
    local Wax = if a1.Kind ~= "Wax" then
        a1.Potential and 5 <= a1.Potential and u771.Bq5 or u771.Bq4
    else
        u771.Wax
    u490.Color = Wax
    local v1 = u557
    v1.Text = if a1.Kind ~= "Wax" then
        a1.Name
    else
        a1.Amount and 1 < a1.Amount and "Debug Wax x" .. a1.Amount or "Debug Wax"

    if not a1.Potential then
        u571.Text = "Guaranteed boost"
        u571.TextColor3 = u771.Wax
    else
        local Potential = a1.Potential
        u571.Text = ((string.rep("★", Potential)) .. string.rep("☆", 5 - Potential))
            .. "  " .. a1.Potential .. "/5 Potential"
        u571.TextColor3 = Wax
    end

    local v2 = a1.Kind .. ":" .. (a1.Name or "")

    if u776[v2] == nil then
        local u65 = nil
        pcall(function() -- Line: 77; upvalues: a1 (val), ReplicatedStorage (upval), u65 (ref)
            if a1.Kind == "Beequip" then
                local v1 = require(ReplicatedStorage.Game.Equipment.Beequips.BeequipTypes).Get(a1.Name)
                u65 = v1 and v1.Icon

                return
            end

            local EggTypes = require(ReplicatedStorage.Game.ItemsAndEconomy.EggTypes)
            local Get = EggTypes.Get and EggTypes.Get("DebugWax")
            u65 = Get and (Get.Icon or Get.Image)
        end)

        u776[v2] = u65 or false
        v1 = u65
    else
        v1 = u776[v2] or nil
    end

    u526.Visible = v1 ~= nil
    u543.Visible = v1 == nil

    if not v1 then
        u543.Text = if a1.Kind ~= "Wax" then "✦" else "🕯"
        u543.TextColor3 = Wax
    else
        u526.Image = v1
    end

    u445.BackgroundTransparency = 1
    u445.Visible = true
    u483.Size = UDim2.fromScale(0.4, 0.5)

    TweenService:Create(
        u445,
        TweenInfo.new(0.25),
        {BackgroundTransparency = 0.12}
    ):Play()

    TweenService:Create(
        u483,
        TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
        {Size = UDim2.fromScale(0.55, 0.7)}
    ):Play()

    u652:Play()
end

local u668 = false

local function playReel(a1)
    -- Line: 605
    -- upvalues: u668 (ref), u778 (val), u445 (val), u773 (ref), u390 (val), u401 (val), u781 (val), u382 (val)
    -- upvalues: u772 (ref), SpinSystemFunction (val), showReveal (val), u783 (val), makeTile (val), pickDecoy (val)
    -- upvalues: u782 (val), u774 (val), RunService (val), u648 (val), TweenService (val), u643 (val)
    local v1

    if u668 then
        return
    end

    u668 = true
    u778.Enabled = true
    u445.Visible = false
    u773 = true
    u390.Active = false
    u401.Active = false
    u390.AutoButtonColor = false
    u401.AutoButtonColor = false
    u390.BackgroundTransparency = 0.5
    u401.BackgroundTransparency = 0.5
    u781.Visible = false
    u382.Text = "The core is humming..."

    if not u772 then
        local success, err = pcall(function() -- Line: 616; upvalues: SpinSystemFunction (upval)
            return SpinSystemFunction:InvokeServer("Info")
        end)

        if success and type(err) == "table" then
            u772 = err
        end
    end

    if not u772 then
        u668 = false
        u773 = true
        u390.Active = false
        u401.Active = false
        u390.AutoButtonColor = false
        u401.AutoButtonColor = false
        u390.BackgroundTransparency = 0.5
        u401.BackgroundTransparency = 0.5
        u781.Visible = false

        showReveal(a1)

        return
    end

    u783:ClearAllChildren()

    local u57 = {}

    for i = 1, 42 do
        v1 = not (i ~= 36) and a1 or pickDecoy()
        u57[i] = (makeTile(v1, i))
    end

    local X = u782.AbsoluteSize.X
    local v2 = u774:NextInteger(-36, 36)
    local v3 = X / 2 - 60
    local v4 = X / 2 - 4610 + v2
    u783.Position = UDim2.fromOffset(v3, 0)
    local u108 = 0
    local u115 = RunService.RenderStepped:Connect(function()
        -- Line: 644
        -- upvalues: X (val), u783 (upval), u108 (ref), u648 (upval), u774 (upval)
        local v1 = math.floor((X / 2 - u783.Position.X.Offset) / 130) + 1

        if v1 ~= u108 then
            u108 = v1
            u648.PlaybackSpeed = 0.9 + u774:NextNumber(0, 0.2)

            u648:Play()
        end
    end)
    v2 = TweenService:Create(
        u783,
        TweenInfo.new(6.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
        {Position = UDim2.fromOffset(v4, 0)}
    )

    v2.Completed:Connect(function()
        -- Line: 658
        -- upvalues: u115 (val), u57 (val), TweenService (upval), u643 (upval), showReveal (upval), a1 (val)
        -- upvalues: u382 (upval), u668 (upval)
        u115:Disconnect()

        local v1 = u57[36]

        if v1 then
            local UIStroke = v1:FindFirstChildOfClass("UIStroke")

            if UIStroke then
                TweenService:Create(
                    UIStroke,
                    TweenInfo.new(0.3),
                    {Thickness = 6}
                ):Play()
            end
        end

        u643.BackgroundTransparency = 0.4
        TweenService:Create(
            u643,
            TweenInfo.new(0.6),
            {BackgroundTransparency = 1}
        ):Play()

        task.wait(0.55)
        showReveal(a1)

        u382.Text = "Forge complete!"
        u668 = false
    end)

    v2:Play()
end

local function openGui()
    -- Line: 680
    -- upvalues: u778 (val), u772 (ref), SpinSystemFunction (val), u382 (val), refreshTexts (val), u668 (ref)
    -- upvalues: showIdleTiles (val)
    u778.Enabled = true

    if u772 then
        refreshTexts()

        if not u668 then
            showIdleTiles()
        end

        return
    end

    local success, err = pcall(function() -- Line: 683; upvalues: SpinSystemFunction (upval)
        return SpinSystemFunction:InvokeServer("Info")
    end)

    if success and err then
        u772 = err
        refreshTexts()

        if not u668 then
            showIdleTiles()
        end

        return
    end

    u382.Text = "The forge isn't responding. Try again in a moment."
end

u781.MouseButton1Click:Connect(function() -- Line: 699; upvalues: u773 (ref), u668 (ref), u778 (val)
    if not u773 and not u668 then
        u778.Enabled = false
    end
end)

v2.InputBegan:Connect(function(a1) -- Line: 707; upvalues: u780 (val), u773 (ref), u668 (ref), u778 (val)
    if a1.UserInputType ~= Enum.UserInputType.MouseButton1
        and a1.UserInputType ~= Enum.UserInputType.Touch then
        return
    end

    local Position = a1.Position
    local AbsolutePosition = u780.AbsolutePosition
    local AbsoluteSize = u780.AbsoluteSize
    local v1 = false

    if AbsolutePosition.X <= Position.X then
        v1 = false

        if Position.X <= AbsolutePosition.X + AbsoluteSize.X then
            v1 = false

            if AbsolutePosition.Y <= Position.Y then
                v1 = Position.Y <= AbsolutePosition.Y + AbsoluteSize.Y
            end
        end
    end

    if not v1 and not u773 then
        if u668 then
            return
        end

        u778.Enabled = false
    end
end)

v3.MouseButton1Click:Connect(function()
    -- Line: 719
    -- upvalues: u445 (val), u773 (ref), u390 (val), u401 (val), u781 (val), u382 (val), showIdleTiles (val)
    u445.Visible = false
    u773 = false
    u390.Active = true
    u401.Active = true
    u390.AutoButtonColor = true
    u401.AutoButtonColor = true
    u390.BackgroundTransparency = 0
    u401.BackgroundTransparency = 0
    u781.Visible = true
    u382.Text = "The core is warm and ready."

    showIdleTiles()
end)

u390.MouseButton1Click:Connect(function()
    -- Line: 726
    -- upvalues: u773 (ref), u390 (val), u401 (val), u781 (val), u382 (val), SpinSystemFunction (val)
    if u773 then
        return
    end

    u773 = true
    u390.Active = false
    u401.Active = false
    u390.AutoButtonColor = false
    u401.AutoButtonColor = false
    u390.BackgroundTransparency = 0.5
    u401.BackgroundTransparency = 0.5
    u781.Visible = false
    u382.Text = "Feeding the core..."
    local success, err = pcall(function() -- Line: 732; upvalues: SpinSystemFunction (upval)
        return SpinSystemFunction:InvokeServer("Beans")
    end)

    if not success or not err or not err.ok then
        u773 = false
        u390.Active = true
        u401.Active = true
        u390.AutoButtonColor = true
        u401.AutoButtonColor = true
        u390.BackgroundTransparency = 0
        u401.BackgroundTransparency = 0
        u781.Visible = true
        u382.Text = success and err and err.err or "Something went wrong. Nothing was spent."
    end
end)

local u697 = false
u401.MouseButton1Click:Connect(function()
    -- Line: 743
    -- upvalues: u773 (ref), u390 (val), u401 (val), u781 (val), u382 (val), SpinSystemFunction (val), u697 (ref)
    if u773 then
        return
    end

    u773 = true
    u390.Active = false
    u401.Active = false
    u390.AutoButtonColor = false
    u401.AutoButtonColor = false
    u390.BackgroundTransparency = 0.5
    u401.BackgroundTransparency = 0.5
    u781.Visible = false
    u382.Text = "Waiting for your purchase..."
    local success, err = pcall(function() -- Line: 749; upvalues: SpinSystemFunction (upval)
        return SpinSystemFunction:InvokeServer("Robux")
    end)

    if success and err and err.ok then
        u697 = true
        return
    end

    u773 = false
    u390.Active = true
    u401.Active = true
    u390.AutoButtonColor = true
    u401.AutoButtonColor = true
    u390.BackgroundTransparency = 0
    u401.BackgroundTransparency = 0
    u781.Visible = true
    u382.Text = success and err and err.err or "Couldn't open the purchase window."
end)

MarketplaceService.PromptProductPurchaseFinished:Connect(function(a1, a2, a3)
    -- Line: 760
    -- upvalues: LocalPlayer (val), u697 (ref), u382 (val), u773 (ref), u668 (ref), u445 (val), u390 (val), u401 (val)
    -- upvalues: u781 (val)
    if a1 == LocalPlayer.UserId and u697 then
        u697 = false

        if a3 then
            u382.Text = "Purchase received - lighting the forge..."
            task.delay(
                30,
                function()
                    -- Line: 768
                    -- upvalues: u773 (upval), u668 (upval), u445 (upval), u390 (upval), u401 (upval), u781 (upval)
                    -- upvalues: u382 (upval)
                    if u773 and not u668 and not u445.Visible then
                        u773 = false
                        u390.Active = true
                        u401.Active = true
                        u390.AutoButtonColor = true
                        u401.AutoButtonColor = true
                        u390.BackgroundTransparency = 0
                        u401.BackgroundTransparency = 0
                        u781.Visible = true
                        u382.Text = "If your reward didn't show, check your inventory."
                    end
                end
            )

            return
        end

        u773 = false
        u390.Active = true
        u401.Active = true
        u390.AutoButtonColor = true
        u401.AutoButtonColor = true
        u390.BackgroundTransparency = 0
        u401.BackgroundTransparency = 0
        u781.Visible = true
        u382.Text = "Purchase canceled."
    end
end)

SpinSystemResult.OnClientEvent:Connect(function(a1) -- Line: 780; upvalues: u697 (ref), playReel (val)
    if type(a1) ~= "table" then
        return
    end

    u697 = false
    playReel(a1)
end)

ProximityPromptService.PromptTriggered:Connect(function(a1, a2)
    -- Line: 788
    -- upvalues: LocalPlayer (val), openGui (val)
    if a2 == LocalPlayer and a1.Name == "BeequipForgePrompt" then
        openGui()
    end
end)