--[decompiled]
-- Script path: game:GetService("StarterGui").MelittologyGui.MelittologyClient
-- Decompile time: 43.97 ms

local v1, v2
local v3 = game:GetService("Players")
local v4 = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = v3.LocalPlayer
v3 = script.Parent
local v5 = v4.Game.BeesAndHive.Folder.Melittology
local MelittologyNodes = require(v5.MelittologyNodes)
local MelittologyTreeVisuals = require(v5.MelittologyTreeVisuals)
v5 = v4:WaitForChild("MelittologyRemotes")
local u821 = v5:WaitForChild("Request")
local v6 = v5:WaitForChild("Updated")
local v7, v8 = MelittologyTreeVisuals.Validate(MelittologyNodes)

assert(v7, (table.concat(v8, "\n")))

local Colors = MelittologyTreeVisuals.Colors
local CanvasSize = MelittologyTreeVisuals.CanvasSize

function v5(a1, a2) -- Line: 32
    return a1:WaitForChild(a2)
end

local v9 = v3:WaitForChild("OpenTree")
local TreeScreen = v3:WaitForChild("TreeScreen")
local u819 = TreeScreen:WaitForChild("TopBar")
local TitleLabel = u819:WaitForChild("TitleLabel")
TitleLabel.AnchorPoint = Vector2.new(0.5, 0)
TitleLabel.TextXAlignment = Enum.TextXAlignment.Center
local ActiveLabel = u819:WaitForChild("ActiveLabel")
ActiveLabel.AnchorPoint = Vector2.new(0.5, 0)
ActiveLabel.TextXAlignment = Enum.TextXAlignment.Center
ActiveLabel.RichText = true
local ResearchTotal = u819:WaitForChild("ResearchTotal")
local v10 = ResearchTotal:WaitForChild("ResearchIcon")
v10.Image = "rbxassetid://106608651204802"
local ResearchLabel = ResearchTotal:WaitForChild("ResearchLabel")
local CloseButton = u819:WaitForChild("CloseButton")
local FitButton = TreeScreen:WaitForChild("FitButton")
local RespecButton = TreeScreen:WaitForChild("RespecButton")
local Viewport = TreeScreen:WaitForChild("Viewport")
local World = Viewport:WaitForChild("World")
local WorldScale = World:WaitForChild("WorldScale")
local Connectors = World:WaitForChild("Connectors")
local Nodes = World:WaitForChild("Nodes")
World.Size = UDim2.fromOffset(CanvasSize.X, CanvasSize.Y)
local Tooltip = TreeScreen:WaitForChild("Tooltip")
local Title = Tooltip:WaitForChild("Title")
local Meta = Tooltip:WaitForChild("Meta")
local Toast = TreeScreen:WaitForChild("Toast")
local DetailPanel = TreeScreen:WaitForChild("DetailPanel")
local Pointer = DetailPanel:WaitForChild("Pointer")
local DetailStripe = DetailPanel:WaitForChild("DetailStripe")
local v11 = DetailPanel:WaitForChild("DetailClose")
local v12 = DetailPanel:WaitForChild("DetailIconBackdrop")
local v13 = v12:WaitForChild("DetailIcon")
v13.Image = ""
v13.Visible = false
v12.Visible = false
local DetailTitle = DetailPanel:WaitForChild("DetailTitle")
local u873 = DetailPanel:WaitForChild("DetailMeta")
local DetailBody = DetailPanel:WaitForChild("DetailBody")
local DetailDescription = DetailBody:WaitForChild("DetailDescription")
local DetailRequirement = DetailBody:WaitForChild("DetailRequirement")
local DetailCost = DetailBody:WaitForChild("DetailCost")
local DetailAction = DetailPanel:WaitForChild("DetailAction")

local function v14(a1, a2, a3) -- Line: 83
    local TextScaleBounds = a1:FindFirstChild("TextScaleBounds")

    if not TextScaleBounds then
        TextScaleBounds = Instance.new("UITextSizeConstraint")
        TextScaleBounds.Name = "TextScaleBounds"
        TextScaleBounds.Parent = a1
    end

    TextScaleBounds.MinTextSize = a2
    TextScaleBounds.MaxTextSize = a3
end

DetailTitle.TextScaled = true
u873.TextScaled = true
DetailAction.TextScaled = true
v11.TextScaled = true
DetailDescription.TextSize = 16
local v15 = DetailTitle:FindFirstChild("TextScaleBounds")

if not v15 then
    v15 = Instance.new("UITextSizeConstraint")
    v15.Name = "TextScaleBounds"
    v15.Parent = DetailTitle
end

v15.MinTextSize = 17
v15.MaxTextSize = 24
v15 = u873:FindFirstChild("TextScaleBounds")

if not v15 then
    v15 = Instance.new("UITextSizeConstraint")
    v15.Name = "TextScaleBounds"
    v15.Parent = u873
end

v15.MinTextSize = 12
v15.MaxTextSize = 16
v15 = DetailRequirement:FindFirstChild("TextScaleBounds")

if not v15 then
    v15 = Instance.new("UITextSizeConstraint")
    v15.Name = "TextScaleBounds"
    v15.Parent = DetailRequirement
end

v15.MinTextSize = 13
v15.MaxTextSize = 18
v15 = DetailCost:FindFirstChild("TextScaleBounds")

if not v15 then
    v15 = Instance.new("UITextSizeConstraint")
    v15.Name = "TextScaleBounds"
    v15.Parent = DetailCost
end

v15.MinTextSize = 13
v15.MaxTextSize = 18
v15 = DetailAction:FindFirstChild("TextScaleBounds")

if not v15 then
    v15 = Instance.new("UITextSizeConstraint")
    v15.Name = "TextScaleBounds"
    v15.Parent = DetailAction
end

v15.MinTextSize = 15
v15.MaxTextSize = 22
v15 = v11:FindFirstChild("TextScaleBounds")

if not v15 then
    v15 = Instance.new("UITextSizeConstraint")
    v15.Name = "TextScaleBounds"
    v15.Parent = v11
end

v15.MinTextSize = 14
v15.MaxTextSize = 18
local RespecMenu = TreeScreen:WaitForChild("RespecMenu")
v15 = RespecMenu:WaitForChild("RespecColorButton")
local v16 = RespecMenu:WaitForChild("RespecDisciplineButton")
local v17 = RespecMenu:WaitForChild("RespecAllButton")
local ConfirmShade = TreeScreen:WaitForChild("ConfirmShade")
local ConfirmPanel = ConfirmShade:WaitForChild("ConfirmPanel")
local ConfirmTitle = ConfirmPanel:WaitForChild("ConfirmTitle")
local ConfirmText = ConfirmPanel:WaitForChild("ConfirmText")
local v18 = ConfirmPanel:WaitForChild("ConfirmCancel")
local v19 = ConfirmPanel:WaitForChild("ConfirmAccept")
local ZoomControls = TreeScreen:WaitForChild("ZoomControls")
local ZoomOut = ZoomControls:WaitForChild("ZoomOut")
local ZoomTrack = ZoomControls:WaitForChild("ZoomTrack")
local ZoomFill = ZoomTrack:WaitForChild("ZoomFill")
local ZoomKnob = ZoomTrack:WaitForChild("ZoomKnob")
local ZoomIn = ZoomControls:WaitForChild("ZoomIn")
local u919 = nil
local u378 = false
local u921 = false
local u922 = 1
local u924 = Vector2.new()
local u926 = true
local u927 = nil
local u928 = nil
local u929 = nil
local u931 = nil
local u933 = 0
local u935 = false
local u937 = nil
local u939 = nil
local u941 = false
local u943 = false
local u945 = 1
local u947 = false
local u949 = 0
local u829 = {}
local u950 = nil
local u951 = {}
local u952 = {}
local u954 = {}
local u956 = {}
local v20 = {}

for k, v in pairs(MelittologyNodes.GetPaths()) do
    table.insert(v20, v)
end

table.sort(
    v20,
    function(a1, a2) -- Line: 156
        return a1.Order < a2.Order
    end
)

local function pathColor(a1) -- Line: 160; upvalues: MelittologyTreeVisuals (val)
    return MelittologyTreeVisuals.GetPathColor(a1)
end

local function accentTextColor(a1) -- Line: 164
    if 0.78 < a1.R * 0.299 + a1.G * 0.587 + a1.B * 0.114 then
        return Color3.fromRGB(31, 65, 105)
    end

    return a1:Lerp(Color3.new(1, 1, 1), 0.55)
end

local function v21(a1) -- Line: 172
    return a1:Lerp(Color3.new(0, 0, 0), 0.68)
end

local u432 = {}
u432.Blue = Color3.fromRGB(48, 255, 225)
u432.Abilities = Color3.fromRGB(105, 255, 112)

local function escapeRichText(a1) -- Line: 181
    return ((tostring(a1):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")
end

local function richPathName(a1, a2)
    -- Line: 185
    -- upvalues: escapeRichText (val), u432 (val), MelittologyTreeVisuals (val)
    if not a1 then
        return string.format("<font color=\"#AAB7C8\">%s</font>", escapeRichText(a2))
    end

    local v1 = u432[a1]
        or (MelittologyTreeVisuals.GetPathColor(a1)):Lerp(Color3.new(1, 1, 1), 0.48)

    return string.format("<font color=\"#%02X%02X%02X\">%s</font>", math.round(v1.R * 255), math.round(v1.G * 255), math.round(v1.B * 255), escapeRichText(a1))
end

local function v22(a1) -- Line: 199; upvalues: u919 (ref)
    if u919 and a1 then
        if a1.Type == "Color" then
            return u919.ActiveColorPath
        end

        return u919.ActiveDisciplinePath
    end

    return nil
end

local function v23(a1) -- Line: 209; upvalues: u919 (ref)
    if not u919 then
        return false
    end

    for i, v in ipairs(a1.Dependencies) do
        if u919.PurchasedNodes[v] ~= true then
            return false
        end
    end

    return true
end

local function getNodeState(a1) -- Line: 221; upvalues: u919 (ref), MelittologyNodes (val)
    local ActiveColorPath, v1, v2, v3
    local v4 = u919 and u919.PurchasedNodes[a1.Id] == true
    local v5 = u919 and a1.ResearchCost <= (u919.AvailableResearch or 0)

    if a1.IsCapstone then
        v1 = u919 and u919.CapstoneVisible == true
        v2 = {
            Incompatible = false,
            Purchased = v4 == true,
            PathActive = v1 == true,
            Ready = v1 == true,
            Affordable = v5 == true,
        }
        v3 = not v4

        if v3 then
            v3 = false

            if v1 == true then
                v3 = v5 == true
            end
        end

        v2.Available = v3

        return v2
    end

    v1 = MelittologyNodes.GetPath(a1.Path)
    v1 = (if not u919 then
        nil
    else
        if v1 then
            if v1.Type ~= "Color" then u919.ActiveDisciplinePath else u919.ActiveColorPath
        else
            nil)
        == a1.Path
    v3 = false

    if ActiveColorPath ~= nil then
        v3 = not v1
    end

    v2 = v1

    if v2 then
        if u919 then
            for i, v in ipairs(a1.Dependencies) do
                if u919.PurchasedNodes[v] ~= true then
                    v2 = false
                    return {
                        Purchased = v4 == true,
                        PathActive = v1,
                        Incompatible = v3,
                        Ready = v2,
                        Affordable = v5 == true,
                        Available = not v4 and v2 and v5 == true,
                    }
                end
            end

            v2 = true
        else
            v2 = false
        end
    end

    return {
        Purchased = v4 == true,
        PathActive = v1,
        Incompatible = v3,
        Ready = v2,
        Affordable = v5 == true,
        Available = not v4 and v2 and v5 == true,
    }
end

local function isNodeVisible(a1, a2) -- Line: 251; upvalues: u919 (ref)
    if a1.IsCapstone then
        return a2.Purchased or u919.CapstoneVisible == true
    end

    local Dependencies = a1.Dependencies or {}

    if #Dependencies == 0 then
        return a2.PathActive
    end

    return a2.Purchased or a2.Ready
end

local function setToast(a1, a2) -- Line: 264; upvalues: u933 (ref), Toast (val), Colors (val)
    u933 = u933 + 1
    local u4 = u933
    Toast.Text = a1 or ""
    local v1 = Toast
    local Owned = a2 and Colors.Owned or Colors.Available
    v1.TextColor3 = Owned
    v1 = Toast
    local v2 = false

    if a1 ~= nil then
        v2 = a1 ~= ""
    end

    v1.Visible = v2

    if Toast.Visible then
        task.delay(
            2.2,
            function() -- Line: 271; upvalues: u933 (upval), u4 (val), Toast (upval)
                if u933 == u4 then
                    Toast.Visible = false
                end
            end
        )
    end
end

local function invoke(a1, a2)
    -- Line: 279
    -- upvalues: u378 (ref), u821 (val), u933 (ref), Toast (val), Colors (val), u919 (ref)
    local v1

    if u378 then
        return false
    end

    u378 = true
    local success, err, v2 = pcall(function() -- Line: 284; upvalues: u821 (upval), a1 (val), a2 (val)
        return u821:InvokeServer(a1, a2)
    end)
    u378 = false

    if not success then
        u933 = u933 + 1
        local u13 = u933
        Toast.Text = "Request failed"
        Toast.TextColor3 = Colors.Available
        Toast.Visible = true

        if Toast.Visible then
            task.delay(
                2.2,
                function() -- Line: 271; upvalues: u933 (upval), u13 (val), Toast (upval)
                    if u933 == u13 then
                        Toast.Visible = false
                    end
                end
            )
        end

        return false
    end

    if err then
        if type(v2) == "table" then
            u919 = v2
        end

        u933 = u933 + 1
        local u33 = u933
        Toast.Text = "Updated"
        v1 = Toast
        local Owned = Colors.Owned or Colors.Available
        v1.TextColor3 = Owned
        Toast.Visible = true

        if Toast.Visible then
            task.delay(
                2.2,
                function() -- Line: 271; upvalues: u933 (upval), u33 (val), Toast (upval)
                    if u933 == u33 then
                        Toast.Visible = false
                    end
                end
            )
        end

        return true
    end

    v1 = tostring(v2 or "Request denied")
    u933 = u933 + 1
    local u58 = u933
    Toast.Text = v1 or ""
    Toast.TextColor3 = Colors.Available
    local v3 = Toast
    local v4 = false

    if v1 ~= nil then
        v4 = v1 ~= ""
    end

    v3.Visible = v4

    if Toast.Visible then
        task.delay(
            2.2,
            function() -- Line: 271; upvalues: u933 (upval), u58 (val), Toast (upval)
                if u933 == u58 then
                    Toast.Visible = false
                end
            end
        )
    end

    return false
end

local function getConnectionGeometry(a1, a2, a3) -- Line: 303
    local v1 = math.clamp(a3 or 1, 0, 1)
    local v2 = a2 - a1
    local v3 = (a1 + (a1 + v2 * v1)) * 0.5

    return (UDim2.fromOffset(v3.X, v3.Y)), (UDim2.fromOffset(v2.Magnitude * v1, 6)),
        (math.deg((math.atan2(v2.Y, v2.X))))
end

local function setConnectionLine(a1, a2, a3, a4, a5) -- Line: 313; upvalues: getConnectionGeometry (val)
    local v1, v2, v3 = getConnectionGeometry(a3, a4, a5)

    for i, v in ipairs({a1, a2}) do
        v.Position = v1
        v.Size = v2
        v.Rotation = v3
    end
end

local function v24(a1, a2, a3, a4, a5, a6)
    -- Line: 322
    -- upvalues: Connectors (val), setConnectionLine (val), u954 (val), u956 (val)
    local v1 = a4 .. "_" .. tostring(a5 or a3 or a6)
    local v2 = Connectors:WaitForChild(v1 .. "_Base")
    local v3 = Connectors:WaitForChild(v1 .. "_Fill")

    setConnectionLine(v2, v3, a1, a2)

    v1 = {
        Base = v2,
        Fill = v3,
        From = a1,
        To = a2,
        PathId = a3,
        Kind = a4,
        NodeId = a5,
        PathType = a6,
    }
    table.insert(u954, v1)

    if a5 then
        u956[a5] = v1
    end
end

local function v25(a1, a2) -- Line: 343; upvalues: Nodes (val)
    local v1 = Nodes:WaitForChild(if a1 ~= "MELITTOLOGY" then if a1 ~= "COLOR" then "CategoryHub_Discipline" else "CategoryHub_Color" else "CoreHub")
    v1.Position = UDim2.fromOffset(a2.X, a2.Y)
    local v2 = v1:FindFirstChild("Icon")

    if v2 and v2:IsA("ImageLabel") then
        v2.Image = ""
        v2.Visible = false
    end

    v2 = v1:FindFirstChild("Label")

    if v2 and v2:IsA("TextLabel") then
        v2.AnchorPoint = Vector2.new(0.5, 0.5)
        v2.Position = UDim2.fromScale(0.5, 0.5)
        v2.Size = UDim2.fromScale(if a1 ~= "MELITTOLOGY" then 1.08 else 0.86, 0.4)
        v2.TextScaled = false
        v2.TextSize = if a1 ~= "MELITTOLOGY" then 20 else 22
        local v3 = not (a1 ~= "COLOR") and Color3.fromRGB(88, 224, 255)
            or not (a1 ~= "DISCIPLINE") and Color3.fromRGB(105, 245, 153)
                or Color3.fromRGB(137, 220, 255)
        v2.TextColor3 = v3
        v2.TextStrokeColor3 = Color3.fromRGB(8, 28, 58)
        v2.TextStrokeTransparency = 0.2
    end

    return {Frame = v1, Stroke = v1:WaitForChild("UIStroke")}
end

v25("MELITTOLOGY", MelittologyTreeVisuals.CorePosition)

local v26 = {}

for k2, i in pairs(MelittologyTreeVisuals.Categories) do
    v26[k2] = (v25(i.Name, i.Position))
    v24(MelittologyTreeVisuals.CorePosition, i.Position, nil, "Category", nil, k2)
end

local function showTooltip(a1, a2)
    -- Line: 387
    -- upvalues: u922 (ref), TreeScreen (val), Title (val), Meta (val), Tooltip (val)
    if not (u922 >= 0.88) and TreeScreen.Visible then
        Title.Text = a1.Name
        Meta.Text = string.format("%s | Tier %d | %d Research", a1.Path, a1.Tier, a1.ResearchCost)
        local v1 = a2.AbsolutePosition - TreeScreen.AbsolutePosition
            + Vector2.new(a2.AbsoluteSize.X + 8, 0)
        local AbsoluteSize = TreeScreen.AbsoluteSize
        v1 = Vector2.new(math.clamp(v1.X, 8, (math.max(8, AbsoluteSize.X - Tooltip.AbsoluteSize.X - 8))), (math.clamp(v1.Y, 8, (math.max(8, AbsoluteSize.Y - Tooltip.AbsoluteSize.Y - 8)))))
        Tooltip.Position = UDim2.fromOffset(v1.X, v1.Y)
        Tooltip.Visible = true
    end
end

function v25(a1) -- Line: 404; upvalues: Nodes (val), MelittologyTreeVisuals (val), u952 (val)
    local v1 = Nodes:WaitForChild(a1.Id .. "Gateway")
    local Gate = MelittologyTreeVisuals.Paths[a1.Id].Gate
    local Icon = v1:WaitForChild("Icon")
    local Label = v1:WaitForChild("Label")
    v1.Position = UDim2.fromOffset(Gate.X, Gate.Y)
    v1.Size = UDim2.fromOffset(148, 148)
    Icon.Image = ""
    Icon.Visible = false
    Label.AnchorPoint = Vector2.new(0.5, 0.5)
    Label.Position = UDim2.fromScale(0.5, 0.5)
    Label.Size = UDim2.fromScale(0.78, 0.4)
    Label.Text = a1.Name
    Label.TextScaled = false
    Label.TextSize = 24
    Label.TextStrokeTransparency = 0.18
    u952[a1.Id] = {
        Button = v1,
        Label = Label,
        Badge = v1:WaitForChild("Badge"),
        Stroke = v1:WaitForChild("UIStroke"),
        Path = a1,
    }

    return u952[a1.Id]
end

local function v27(a1)
    -- Line: 430
    -- upvalues: Nodes (val), MelittologyTreeVisuals (val), u951 (val), u927 (ref), u928 (ref), u929 (ref)
    -- upvalues: DetailPanel (val), Tooltip (val), u950 (ref), showTooltip (val)
    local u5 = Nodes:WaitForChild(a1.Id)
    local v1 = MelittologyTreeVisuals.GetNodePosition(a1)
    local Icon = u5:WaitForChild("Icon")
    local Tier = u5:WaitForChild("Tier")
    u5.Position = UDim2.fromOffset(v1.X, v1.Y)
    u5.Size = UDim2.fromOffset(if not a1.IsCapstone then 128 else 154, if not a1.IsCapstone then 128 else 154)
    Icon.Image = ""
    Icon.Visible = false
    Tier.AnchorPoint = Vector2.new(0.5, 0.5)
    Tier.Position = UDim2.fromScale(0.5, 0.5)
    Tier.Size = UDim2.fromScale(if not a1.IsCapstone then 0.62 else 0.7, if not a1.IsCapstone then 0.42 else 0.34)
    Tier.BackgroundTransparency = 1
    Tier.Text = if not a1.IsCapstone then string.format("T%d", a1.Tier) else "FINAL"
    Tier.TextScaled = false
    Tier.TextSize = if not a1.IsCapstone then 30 else 26
    Tier.TextStrokeColor3 = Color3.new(0, 0, 0)
    Tier.TextStrokeTransparency = 0.18
    local v2 = u5:WaitForChild("Fill")
    v1 = u5:FindFirstChild("UIStroke") or v2:WaitForChild("UIStroke")
    v1.Parent = v2
    v1.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    v1.BorderStrokePosition = Enum.BorderStrokePosition.Inner
    local Id_2 = a1.Id
    local v3 = {Node = a1, Button = u5, Fill = v2, Tier = Tier}
    local PurchaseScale = u5:FindFirstChild("PurchaseScale") or Instance.new("UIScale")
    v3.PurchaseScale = PurchaseScale
    v3.Badge = u5:WaitForChild("Badge")
    v3.CostBadge = u5:WaitForChild("CostBadge")
    v3.NameLabel = u5:WaitForChild("NameLabel")
    v3.Stroke = v1
    u951[Id_2] = v3
    local PurchaseScale_2 = u951[a1.Id].PurchaseScale
    PurchaseScale_2.Name = "PurchaseScale"
    PurchaseScale_2.Scale = 1
    PurchaseScale_2.Parent = u5
    u951[a1.Id].NameLabel.Text = a1.Name
    u951[a1.Id].NameLabel.TextSize = 18
    u951[a1.Id].NameLabel.Size = UDim2.fromOffset(146, 46)
    u951[a1.Id].CostBadge.TextScaled = false
    u951[a1.Id].CostBadge.TextSize = 15

    u5.Activated:Connect(function()
        -- Line: 476
        -- upvalues: u927 (upval), a1 (val), u928 (upval), u929 (upval), DetailPanel (upval), Tooltip (upval)
        -- upvalues: u950 (upval)
        u927 = a1.Id
        u928 = a1.Path
        u929 = "Node"
        DetailPanel.Visible = true
        Tooltip.Visible = false

        u950()
    end)

    u5.MouseEnter:Connect(function() -- Line: 484; upvalues: showTooltip (upval), a1 (val), u5 (val)
        showTooltip(a1, u5)
    end)

    u5.MouseLeave:Connect(function() -- Line: 487; upvalues: Tooltip (upval)
        Tooltip.Visible = false
    end)

    return u951[a1.Id]
end

for i2, j in ipairs(v20) do
    v1 = MelittologyTreeVisuals.Categories[j.Type]
    v2 = MelittologyTreeVisuals.Paths[j.Id]

    v24(v1.Position, v2.Gate, j.Id, "PathGate", nil, j.Type)

    ;(v25(j)).Button.Activated:Connect(function()
        -- Line: 498
        -- upvalues: u927 (ref), u928 (ref), j (val), u929 (ref), DetailPanel (val), Tooltip (val), u950 (ref)
        u927 = nil
        u928 = j.Id
        u929 = "Path"
        DetailPanel.Visible = true
        Tooltip.Visible = false

        u950()
    end)

    v1 = v2.Gate

    for i3, k3 in ipairs(MelittologyNodes.GetNodesForPath(j.Id)) do
        v2 = MelittologyTreeVisuals.GetNodePosition(k3)
        v24(v1, v2, j.Id, "Node", k3.Id, j.Type)
        v27(k3)

        v1 = v2
    end
end

v27((MelittologyNodes.GetCapstone()))

function v27() -- Line: 518; upvalues: u922 (ref), ZoomFill (val), ZoomKnob (val)
    local v1 = math.clamp((u922 - 0.18) / 1.22, 0, 1)
    ZoomFill.Size = UDim2.fromScale(v1, 1)
    ZoomKnob.Position = UDim2.fromScale(v1, 0.5)
end

function v25() -- Line: 525; upvalues: u951 (val), u922 (ref), u927 (ref)
    local NameLabel, v1

    for k, v in pairs(u951) do
        NameLabel = v.NameLabel
        v1 = true

        if not (u922 >= 0.88) then
            v1 = u927 == k
        end

        NameLabel.Visible = v1
    end
end

function v24() -- Line: 531; upvalues: u929 (ref), u927 (ref), u951 (val), u928 (ref), u952 (val)
    local v1

    if u929 == "Node" and u927 then
        v1 = u951[u927]
        return v1 and v1.Button
    end

    if u929 == "Path" and u928 then
        v1 = u952[u928]
        return v1 and v1.Button
    end

    return nil
end

local function positionDetailPanel()
    -- Line: 543
    -- upvalues: DetailPanel (val), u929 (ref), u927 (ref), u951 (val), u928 (ref), u952 (val), TreeScreen (val)
    -- upvalues: u819 (val), Pointer (val), DetailStripe (val)
    local Button, v1

    if not DetailPanel.Visible then
        return
    end

    if u929 ~= "Node" then
        if u929 ~= "Path" or not u928 then
            Button = nil
        else
            v1 = u952[u928]
            Button = v1 and v1.Button
        end
    elseif u927 then
        v1 = u951[u927]
        Button = v1 and v1.Button
    elseif u929 ~= "Path" or not u928 then
        Button = nil
    else
        v1 = u952[u928]
        Button = v1 and v1.Button
    end

    if Button and not (Button.AbsoluteSize.X <= 0) then
        local AbsoluteSize = TreeScreen.AbsoluteSize
        local AbsoluteSize_2 = DetailPanel.AbsoluteSize
        local v2 = Button.AbsolutePosition - TreeScreen.AbsolutePosition
        local AbsoluteSize_3 = Button.AbsoluteSize
        local v3 = v2 + AbsoluteSize_3 * 0.5
        v2 = AbsoluteSize.X - (v3.X + AbsoluteSize_3.X * 0.5)
        local v4 = v3.X - AbsoluteSize_3.X * 0.5
        local v5 = true

        if not (AbsoluteSize_2.X + 14 <= v2) then
            v5 = v4 <= v2
        end

        v4 = math.clamp(v5 and v3.X + AbsoluteSize_3.X * 0.5 + 14 or v3.X - AbsoluteSize_3.X * 0.5 - 14 - AbsoluteSize_2.X, 8, (math.max(8, AbsoluteSize.X - AbsoluteSize_2.X - 8)))
        local v6 = u819.AbsoluteSize.Y + 8
        local v7 = math.max(v6, AbsoluteSize.Y - AbsoluteSize_2.Y - 8)
        v1 = math.clamp(v3.Y - AbsoluteSize_2.Y * 0.5, v6, v7)
        DetailPanel.Position = UDim2.fromOffset(v4, v1)
        v4 = math.clamp(v3.Y - v1, 22, AbsoluteSize_2.Y - 22)
        local v8 = v5 and UDim2.fromOffset(0, v4) or UDim2.new(1, 0, 0, v4)
        Pointer.Position = v8
        Pointer.BackgroundColor3 = DetailStripe.BackgroundColor3
        Pointer.Visible = true
    end
end

local function clampPan() -- Line: 579; upvalues: Viewport (val), CanvasSize (val), u922 (ref), u921 (ref), u924 (ref)
    local AbsoluteSize = Viewport.AbsoluteSize

    if not (AbsoluteSize.X <= 0) and not (AbsoluteSize.Y <= 0) then
        local v1 = CanvasSize * u922
        local v2 = if not u921 then 100 else 36
        u924 = Vector2.new(if not (v1.X <= AbsoluteSize.X) then math.clamp(u924.X, AbsoluteSize.X - v1.X - v2, v2) else (AbsoluteSize.X - v1.X) * 0.5, if not (v1.Y <= AbsoluteSize.Y) then math.clamp(u924.Y, AbsoluteSize.Y - v1.Y - v2, v2) else (AbsoluteSize.Y - v1.Y) * 0.5)
    end
end

local function v28()
    -- Line: 601
    -- upvalues: clampPan (val), WorldScale (val), u922 (ref), World (val), u924 (ref), ZoomFill (val), ZoomKnob (val)
    -- upvalues: u951 (val), u927 (ref), positionDetailPanel (val)
    local NameLabel, v1
    clampPan()

    WorldScale.Scale = u922
    World.Position = UDim2.fromOffset(u924.X, u924.Y)
    local v2 = math.clamp((u922 - 0.18) / 1.22, 0, 1)
    ZoomFill.Size = UDim2.fromScale(v2, 1)
    ZoomKnob.Position = UDim2.fromScale(v2, 0.5)

    for k, v in pairs(u951) do
        NameLabel = v.NameLabel
        v1 = true

        if not (u922 >= 0.88) then
            v1 = u927 == k
        end

        NameLabel.Visible = v1
    end

    positionDetailPanel()
end

local function v29(a1, a2)
    -- Line: 610
    -- upvalues: u922 (ref), Viewport (val), u924 (ref), clampPan (val), WorldScale (val), World (val), ZoomFill (val)
    -- upvalues: ZoomKnob (val), u951 (val), u927 (ref), positionDetailPanel (val)
    local NameLabel, v1
    local v2 = math.clamp(a1, 0.18, 1.4)

    if (math.abs(v2 - u922)) < 0.0001 then
        return
    end

    local v3 = (a2 or Viewport.AbsolutePosition + Viewport.AbsoluteSize * 0.5)
        - Viewport.AbsolutePosition
    local v4 = (v3 - u924) / u922
    u922 = v2
    u924 = v3 - v4 * u922

    clampPan()

    WorldScale.Scale = u922
    World.Position = UDim2.fromOffset(u924.X, u924.Y)
    v3 = math.clamp((u922 - 0.18) / 1.22, 0, 1)
    ZoomFill.Size = UDim2.fromScale(v3, 1)
    ZoomKnob.Position = UDim2.fromScale(v3, 0.5)

    for k, v in pairs(u951) do
        NameLabel = v.NameLabel
        v1 = true

        if not (u922 >= 0.88) then
            v1 = u927 == k
        end

        NameLabel.Visible = v1
    end

    positionDetailPanel()
end

local function v30(a1, a2)
    -- Line: 626
    -- upvalues: u922 (ref), u924 (ref), Viewport (val), clampPan (val), WorldScale (val), World (val), ZoomFill (val)
    -- upvalues: ZoomKnob (val), u951 (val), u927 (ref), positionDetailPanel (val)
    local NameLabel, v1

    if a2 then
        u922 = math.clamp(a2, 0.18, 1.4)
    end

    u924 = Viewport.AbsoluteSize * 0.5 - a1 * u922
    clampPan()

    WorldScale.Scale = u922
    World.Position = UDim2.fromOffset(u924.X, u924.Y)
    local v2 = math.clamp((u922 - 0.18) / 1.22, 0, 1)
    ZoomFill.Size = UDim2.fromScale(v2, 1)
    ZoomKnob.Position = UDim2.fromScale(v2, 0.5)

    for k, v in pairs(u951) do
        NameLabel = v.NameLabel
        v1 = true

        if not (u922 >= 0.88) then
            v1 = u927 == k
        end

        NameLabel.Visible = v1
    end

    positionDetailPanel()
end

local function fitTree()
    -- Line: 634
    -- upvalues: Viewport (val), u921 (ref), u927 (ref), MelittologyNodes (val), MelittologyTreeVisuals (val)
    -- upvalues: u922 (ref), u924 (ref), clampPan (val), WorldScale (val), World (val), ZoomFill (val), ZoomKnob (val)
    -- upvalues: u951 (val), positionDetailPanel (val), u928 (ref)
    local AbsoluteSize = Viewport.AbsoluteSize

    if not (AbsoluteSize.X <= 0) and not (AbsoluteSize.Y <= 0) then
        local NameLabel_3, v1, v2
        local v3 = if not u921 then 0.7 else 0.62

        if u927 then
            local v4 = MelittologyNodes.Get(u927)

            if v4 then
                local NameLabel
                v1 = MelittologyTreeVisuals.GetNodePosition(v4)

                if v3 then
                    u922 = math.clamp(v3, 0.18, 1.4)
                end

                u924 = Viewport.AbsoluteSize * 0.5 - v1 * u922
                clampPan()

                WorldScale.Scale = u922
                World.Position = UDim2.fromOffset(u924.X, u924.Y)
                local v5 = math.clamp((u922 - 0.18) / 1.22, 0, 1)
                ZoomFill.Size = UDim2.fromScale(v5, 1)
                ZoomKnob.Position = UDim2.fromScale(v5, 0.5)

                for k, v in pairs(u951) do
                    NameLabel = v.NameLabel
                    v2 = true

                    if not (u922 >= 0.88) then
                        v2 = u927 == k
                    end

                    NameLabel.Visible = v2
                end

                positionDetailPanel()

                return
            end
        end

        if u928 and MelittologyTreeVisuals.Paths[u928] then
            local NameLabel_2, v6
            local Gate = MelittologyTreeVisuals.Paths[u928].Gate

            if v3 then
                u922 = math.clamp(v3, 0.18, 1.4)
            end

            u924 = Viewport.AbsoluteSize * 0.5 - Gate * u922
            clampPan()

            WorldScale.Scale = u922
            World.Position = UDim2.fromOffset(u924.X, u924.Y)
            v1 = math.clamp((u922 - 0.18) / 1.22, 0, 1)
            ZoomFill.Size = UDim2.fromScale(v1, 1)
            ZoomKnob.Position = UDim2.fromScale(v1, 0.5)

            for k2, i in pairs(u951) do
                NameLabel_2 = i.NameLabel
                v6 = true

                if not (u922 >= 0.88) then
                    v6 = u927 == k2
                end

                NameLabel_2.Visible = v6
            end

            positionDetailPanel()

            return
        end

        local CorePosition = MelittologyTreeVisuals.CorePosition
        v1 = if not u921 then 0.66 else 0.58

        if v1 then
            u922 = math.clamp(v1, 0.18, 1.4)
        end

        u924 = Viewport.AbsoluteSize * 0.5 - CorePosition * u922
        clampPan()

        WorldScale.Scale = u922
        World.Position = UDim2.fromOffset(u924.X, u924.Y)
        v3 = math.clamp((u922 - 0.18) / 1.22, 0, 1)
        ZoomFill.Size = UDim2.fromScale(v3, 1)
        ZoomKnob.Position = UDim2.fromScale(v3, 0.5)

        for k3, j in pairs(u951) do
            NameLabel_3 = j.NameLabel
            v2 = true

            if not (u922 >= 0.88) then
                v2 = u927 == k3
            end

            NameLabel_3.Visible = v2
        end

        positionDetailPanel()
    end
end

function v1(a1, a2) -- Line: 656
    local AbsolutePosition = a1.AbsolutePosition
    local AbsoluteSize = a1.AbsoluteSize
    local v1 = false

    if AbsolutePosition.X <= a2.X then
        v1 = false

        if AbsolutePosition.Y <= a2.Y then
            v1 = false

            if a2.X <= AbsolutePosition.X + AbsoluteSize.X then
                v1 = a2.Y <= AbsolutePosition.Y + AbsoluteSize.Y
            end
        end
    end

    return v1
end

local function shouldStartPan(a1)
    -- Line: 663
    -- upvalues: LocalPlayer (val), u819 (val), DetailPanel (val), RespecMenu (val), ConfirmShade (val)
    -- upvalues: ZoomControls (val)
    local Position = a1.Position
    local v1 = {u819, DetailPanel, RespecMenu, ConfirmShade, ZoomControls}

    for i, v in ipairs((LocalPlayer.PlayerGui:GetGuiObjectsAtPosition(Position.X, Position.Y))) do
        for i2, i3 in ipairs(v1) do
            if v ~= i3 and not v:IsDescendantOf(i3) then
                continue
            end

            return false
        end

        if v:IsA("GuiButton") then
            return false
        end
    end

    return true
end

local function applyInspectorLayout(a1)
    -- Line: 686
    -- upvalues: TreeScreen (val), DetailPanel (val), u921 (ref), DetailTitle (val), u873 (val), DetailAction (val)
    -- upvalues: DetailBody (val), DetailDescription (val), DetailRequirement (val), DetailCost (val)
    local AbsoluteSize = TreeScreen.AbsoluteSize
    local v1 = math.max(DetailPanel.Size.X.Offset, if not u921 then 300 else 260)
    DetailTitle.Position = UDim2.fromOffset(14, 10)
    DetailTitle.Size = UDim2.new(1, -58, 0, 36)
    u873.Position = UDim2.fromOffset(14, 45)
    u873.Size = UDim2.new(1, -42, 0, 24)
    DetailAction.Position = UDim2.new(0, 14, 1, -12)
    DetailAction.Size = UDim2.new(1, -28, 0, 44)

    if a1 then
        local v2 = math.max(184, AbsoluteSize.Y - 20)
        DetailPanel.Size = UDim2.fromOffset(v1, (math.min(if not u921 then 220 else 206, v2)))
        DetailBody.Position = UDim2.fromOffset(14, 76)
        DetailBody.Size = UDim2.new(1, -28, 0, 70)
        DetailDescription.Visible = false
        DetailRequirement.AutomaticSize = Enum.AutomaticSize.None
        DetailRequirement.Size = UDim2.new(1, -8, 0, 30)
        DetailRequirement.TextScaled = true
        DetailCost.AutomaticSize = Enum.AutomaticSize.None
        DetailCost.Size = UDim2.new(1, -8, 0, 28)
        DetailCost.TextScaled = true

        return
    end

    local v3 = u921 and math.clamp(AbsoluteSize.Y * 0.58, 190, 246)
        or math.clamp(AbsoluteSize.Y * 0.46, 230, 280)
    DetailPanel.Size = UDim2.fromOffset(v1, (math.round(v3)))
    DetailBody.Position = UDim2.fromOffset(14, 78)
    local new = UDim2.new
    local v4 = v3 - 144
    DetailBody.Size = new(1, -28, 0, (math.max(if not u921 then 80 else 58, v4)))
    DetailDescription.Visible = true
    DetailRequirement.AutomaticSize = Enum.AutomaticSize.Y
    DetailRequirement.Size = UDim2.new(1, -8, 0, 0)
    DetailRequirement.TextScaled = false
    DetailRequirement.TextSize = 15
    DetailCost.AutomaticSize = Enum.AutomaticSize.Y
    DetailCost.Size = UDim2.new(1, -8, 0, 0)
    DetailCost.TextScaled = false
    DetailCost.TextSize = 15
end

local function renderInspector()
    -- Line: 729
    -- upvalues: u919 (ref), u929 (ref), DetailPanel (val), applyInspectorLayout (val), DetailBody (val)
    -- upvalues: positionDetailPanel (val), MelittologyNodes (val), u928 (ref), MelittologyTreeVisuals (val)
    -- upvalues: DetailStripe (val), DetailTitle (val), accentTextColor (val), u873 (val), DetailDescription (val)
    -- upvalues: DetailCost (val), DetailRequirement (val), DetailAction (val), Colors (val), u927 (ref)
    -- upvalues: getNodeState (val), pathColor (val)
    local ActiveColorPath, ActiveColorPath_2, Name_2, Path, SurfaceRaised, Text, Text_2, Tier, format, v1, v2, v3, v4,
        v5, v6, v7, v8, v9
    local dispatch = 0

    while true do
        if dispatch < 41 then
            if dispatch < 20 then
                if dispatch < 10 then
                    if dispatch < 5 then
                        if dispatch < 2 then
                            dispatch = if dispatch < 1 then
                                if not u919 then 2 else 1
                            else
                                if u929 then 3 else 2
                        elseif dispatch < 3 then
                            DetailPanel.Visible = false
                            return
                        elseif dispatch < 4 then
                            DetailPanel.Visible = true
                            v1 = applyInspectorLayout
                            dispatch = if u929 == "Path" then 5 else 4
                        else
                            v2 = false
                            dispatch = 6
                        end
                    elseif dispatch < 7 then
                        if dispatch < 6 then
                            v2 = true
                            dispatch = 6
                        else
                            v1(v2)

                            DetailBody.CanvasPosition = Vector2.new()
                            task.defer(positionDetailPanel)

                            dispatch = if u929 ~= "Path" then 24 else 7
                        end
                    elseif dispatch < 8 then
                        v1 = MelittologyNodes.GetPath(u928)
                        dispatch = if v1 then 9 else 8
                    elseif dispatch < 9 then
                        DetailPanel.Visible = false
                        return
                    else
                        v2 = MelittologyTreeVisuals.GetPathColor(v1.Id)
                        dispatch = if not u919 then 11 else 10
                    end
                elseif dispatch < 15 then
                    if dispatch < 12 then
                        if dispatch < 11 then
                            dispatch = if v1 then 12 else 11
                        else
                            ActiveColorPath = nil
                            dispatch = 15
                        end
                    elseif dispatch < 13 then
                        dispatch = if v1.Type ~= "Color" then 14 else 13
                    else
                        ActiveColorPath = if dispatch < 14 then
                            u919.ActiveColorPath
                        else
                            u919.ActiveDisciplinePath
                        dispatch = 15
                    end
                elseif dispatch < 17 then
                    if dispatch < 16 then
                        DetailStripe.BackgroundColor3 = v2
                        DetailTitle.Text = v1.Name .. " Path"
                        DetailTitle.TextColor3 = accentTextColor(v2)
                        u873.Text = v1.Type .. " Path | 10 upgrades"
                        u873.TextColor3 = accentTextColor(v2)
                        DetailDescription.Text = ""
                        DetailDescription.Visible = false
                        DetailCost.Text = "Path activation is free."
                        dispatch = if ActiveColorPath ~= v1.Id then 17 else 16
                    else
                        DetailRequirement.Text = "This path is currently active."
                        DetailAction.Text = "Path Active"
                        DetailAction.Active = false
                        DetailAction.BackgroundColor3 = Colors.Owned
                        dispatch = 20
                    end
                elseif dispatch < 18 then
                    dispatch = if not ActiveColorPath then 19 else 18
                else
                    if dispatch < 19 then
                        DetailRequirement.Text = "Your active "
                            .. (string.lower(v1.Type))
                                .. " path is " .. ActiveColorPath .. ". Respec it before switching."
                        DetailAction.Text = "Respec Required"
                        DetailAction.Active = false
                        DetailAction.BackgroundColor3 = Colors.Disabled
                    else
                        DetailRequirement.Text = "Activating this path locks the other "
                            .. (string.lower(v1.Type)) .. " paths until a free respec."
                        DetailAction.Text = "Activate " .. v1.Name
                        DetailAction.Active = true
                        DetailAction.BackgroundColor3 = v2
                    end

                    dispatch = 20
                end
            elseif dispatch < 30 then
                if dispatch < 25 then
                    if dispatch < 22 then
                        if dispatch < 21 then
                            DetailAction.AutoButtonColor = DetailAction.Active
                            v4 = DetailAction
                            dispatch = if v1.Id ~= "White" then 22 else 21
                        else
                            Text = Color3.fromRGB(35, 36, 39)
                            dispatch = if Text then 23 else 22
                        end
                    elseif dispatch < 23 then
                        Text = Colors.Text
                        dispatch = 23
                    elseif dispatch < 24 then
                        v4.TextColor3 = Text
                        return
                    else
                        v1 = MelittologyNodes.Get(u927)
                        dispatch = if v1 then 26 else 25
                    end
                elseif dispatch < 27 then
                    if dispatch < 26 then
                        DetailPanel.Visible = false
                        return
                    else
                        v2 = getNodeState(v1)
                        v3 = MelittologyNodes.GetPath(v1.Path)
                        v4 = MelittologyTreeVisuals.GetNodeColor(v1)
                        DetailStripe.BackgroundColor3 = v4
                        DetailTitle.Text = v1.Name
                        DetailTitle.TextColor3 = accentTextColor(v4)
                        u873.TextColor3 = accentTextColor(pathColor(v1.Path))
                        v5 = u873
                        dispatch = if not v1.IsCapstone then 28 else 27
                    end
                elseif dispatch < 28 then
                    v6 = "Dual-Path Capstone | 61st Upgrade"
                    dispatch = 32
                elseif dispatch < 29 then
                    format = string.format
                    Path = v1.Path
                    Tier = v1.Tier
                    dispatch = if not v1.IsFinale then 30 else 29
                else
                    v9 = " | FINALE"
                    dispatch = 31
                end
            elseif dispatch < 35 then
                if dispatch < 32 then
                    if dispatch < 31 then
                        v9 = ""
                        dispatch = 31
                    else
                        v6 = format("%s Path | Tier %d%s", Path, Tier, v9)
                        dispatch = 32
                    end
                elseif dispatch < 33 then
                    v5.Text = v6
                    DetailDescription.Visible = true
                    DetailDescription.Text = v1.Description
                    DetailCost.Text = string.format("Cost: %d Research", v1.ResearchCost)
                    dispatch = if not v2.Purchased then 48 else 33
                else
                    dispatch = if dispatch < 34 then
                        if not v1.IsCapstone then 47 else 34
                    else
                        if u919.EquippedCollector == "Honey Hammer" then 36 else 35
                end
            elseif dispatch < 38 then
                if dispatch < 36 then
                    v5 = false
                    dispatch = 37
                elseif dispatch < 37 then
                    v5 = true
                    dispatch = 37
                else
                    v6 = DetailRequirement
                    dispatch = if not v5 then 39 else 38
                end
            elseif dispatch < 39 then
                v7 = "The Honey Hammer is currently equipped."
                dispatch = 40
            elseif dispatch < 40 then
                v7 = "The Honey Hammer is unlocked and ready to equip."
                dispatch = 40
            else
                v6.Text = v7
                v6 = DetailAction
                dispatch = if not v5 then 42 else 41
            end
        elseif dispatch < 62 then
            if dispatch < 51 then
                if dispatch < 46 then
                    if dispatch < 43 then
                        v7 = if dispatch < 42 then "Unequip Honey Hammer" else "Equip Honey Hammer"
                        dispatch = 43
                    elseif dispatch < 44 then
                        v6.Text = v7
                        DetailAction.Active = true
                        v6 = DetailAction
                        dispatch = if not v5 then 45 else 44
                    elseif dispatch < 45 then
                        SurfaceRaised = Colors.SurfaceRaised
                        dispatch = if SurfaceRaised then 46 else 45
                    else
                        SurfaceRaised = Colors.Owned
                        dispatch = 46
                    end
                elseif dispatch < 48 then
                    if dispatch < 47 then
                        v6.BackgroundColor3 = SurfaceRaised
                    else
                        DetailRequirement.Text = "This upgrade is owned."
                        DetailAction.Text = "Owned"
                        DetailAction.Active = false
                        DetailAction.BackgroundColor3 = Colors.Owned
                    end

                    dispatch = 81
                elseif dispatch < 49 then
                    dispatch = if not v1.IsCapstone then 51 else 49
                elseif dispatch < 50 then
                    dispatch = if v2.PathActive then 51 else 50
                else
                    DetailRequirement.Text = "Complete both active paths to reveal this upgrade."
                    DetailAction.Text = "Two Completed Paths Required"
                    DetailAction.Active = false
                    DetailAction.BackgroundColor3 = Colors.Disabled
                    dispatch = 81
                end
            elseif dispatch < 56 then
                if dispatch < 53 then
                    dispatch = if dispatch < 52 then
                        if v1.IsCapstone then 62 else 52
                    else
                        if v2.PathActive then 62 else 53
                elseif dispatch < 54 then
                    dispatch = if not u919 then 55 else 54
                elseif dispatch < 55 then
                    dispatch = if v3 then 56 else 55
                else
                    ActiveColorPath_2 = nil
                    dispatch = 59
                end
            elseif dispatch < 59 then
                if dispatch < 57 then
                    dispatch = if v3.Type ~= "Color" then 58 else 57
                else
                    ActiveColorPath_2 = if dispatch < 58 then
                        u919.ActiveColorPath
                    else
                        u919.ActiveDisciplinePath
                    dispatch = 59
                end
            elseif dispatch < 60 then
                dispatch = if not ActiveColorPath_2 then 61 else 60
            else
                if dispatch < 61 then
                    DetailRequirement.Text = ActiveColorPath_2
                        .. " is your active " .. (string.lower(v3.Type)) .. " path."
                    DetailAction.Text = "Incompatible Path"
                    DetailAction.Active = false
                    DetailAction.BackgroundColor3 = Colors.Disabled
                else
                    DetailRequirement.Text = "Choose "
                        .. v3.Name
                            .. " as your active " .. (string.lower(v3.Type)) .. " path."
                    DetailAction.Text = "Activate " .. v3.Name .. " Path"
                    DetailAction.Active = true
                    DetailAction.BackgroundColor3 = v4
                end

                dispatch = 81
            end
        elseif dispatch < 75 then
            if dispatch < 70 then
                if dispatch < 64 then
                    dispatch = if dispatch < 63 then
                        if v1.IsCapstone then 75 else 63
                    else
                        if u919 then 65 else 64
                elseif dispatch < 65 then
                    v5 = false
                    dispatch = 70
                elseif dispatch < 69 then
                    local dispatchExit = nil

                    for i6, n in ipairs(v1.Dependencies) do
                        local dispatch2 = 66

                        while true do
                            if not (dispatch2 < 67) then
                                v5 = false
                                dispatchExit = 70
                                break
                            end

                            if u919.PurchasedNodes[n] == true then
                                break
                            else
                                dispatch2 = 67
                            end
                        end

                        if dispatchExit then
                            break
                        end
                    end

                    dispatch = if dispatchExit == 70 then 70 else 69
                else
                    v5 = true
                    dispatch = 70
                end
            elseif dispatch < 72 then
                if dispatch < 71 then
                    dispatch = if v5 then 75 else 71
                else
                    v5 = MelittologyNodes.Get(v1.Dependencies[1])
                    v6 = DetailRequirement
                    v8 = "Requires "
                    dispatch = if not v5 then 73 else 72
                end
            elseif dispatch < 73 then
                Name_2 = v5.Name
                dispatch = if Name_2 then 74 else 73
            elseif dispatch < 74 then
                Name_2 = "the previous upgrade"
                dispatch = 74
            else
                v6.Text = v8 .. Name_2 .. "."
                DetailAction.Text = "Previous Node Required"
                DetailAction.Active = false
                DetailAction.BackgroundColor3 = Colors.Disabled
                dispatch = 81
            end
        elseif dispatch < 80 then
            if dispatch < 77 then
                if dispatch < 76 then
                    dispatch = if v2.Affordable then 77 else 76
                else
                    DetailRequirement.Text = "You need more Research."
                    DetailAction.Text = "Need " .. (tostring(v1.ResearchCost)) .. " Research"
                    DetailAction.Active = false
                    DetailAction.BackgroundColor3 = Colors.Disabled
                    dispatch = 81
                end
            elseif dispatch < 78 then
                v5 = DetailRequirement
                dispatch = if not v1.IsCapstone then 79 else 78
            else
                v6 = if dispatch < 79 then
                    "Both paths mastered. The Honey Hammer awaits."
                else
                    "Ready to research."
                dispatch = 80
            end
        elseif dispatch < 83 then
            if dispatch < 81 then
                v5.Text = v6
                DetailAction.Text = "Research for " .. tostring(v1.ResearchCost)
                DetailAction.Active = true
                DetailAction.BackgroundColor3 = v4
                dispatch = 81
            elseif dispatch < 82 then
                DetailAction.AutoButtonColor = DetailAction.Active
                v5 = DetailAction
                dispatch = if v1.Path ~= "White" then 84 else 82
            else
                dispatch = if not v2.Available then 84 else 83
            end
        elseif dispatch < 84 then
            Text_2 = Color3.fromRGB(35, 36, 39)
            dispatch = if Text_2 then 85 else 84
        else
            if not (dispatch < 85) then
                v5.TextColor3 = Text_2
                return
            end

            Text_2 = Colors.Text
            dispatch = 85
        end
    end
end

local function renderConnections()
    -- Line: 850
    -- upvalues: u919 (ref), u954 (val), Colors (val), MelittologyTreeVisuals (val), MelittologyNodes (val)
    -- upvalues: getNodeState (val)
    local ActiveColorPath, Dependencies, PathId, Purchased, v1, v2, v3

    if not u919 then
        return
    end

    for i, v in ipairs(u954) do
        ActiveColorPath = nil

        if v.PathType == "Color" then
            ActiveColorPath = u919.ActiveColorPath
        elseif v.PathType == "Discipline" then
            ActiveColorPath = u919.ActiveDisciplinePath
        end

        PathId = v.PathId and ActiveColorPath and ActiveColorPath ~= v.PathId
        v3 = if not PathId then 0.42 else 0.86
        v.Base.BackgroundTransparency = v3
        v.Fill.BackgroundTransparency = 1

        if v.Kind == "Category" then
            if v.PathType ~= "Color" then
                v1 = false

                if v.PathType == "Discipline" then
                    v1 = u919.ActiveDisciplinePath ~= nil
                end
            else
                v1 = true

                if u919.ActiveColorPath == nil then
                    v1 = false

                    if v.PathType == "Discipline" then
                        v1 = u919.ActiveDisciplinePath ~= nil
                    end
                end
            end

            v.Fill.BackgroundColor3 = Colors.Core
            v3 = if not v1 then 1 else 0.08
            v.Fill.BackgroundTransparency = v3
        elseif v.Kind == "PathGate" then
            v.Fill.BackgroundColor3 = MelittologyTreeVisuals.GetPathColor(v.PathId)
            v.Fill.BackgroundTransparency = if ActiveColorPath ~= v.PathId then 1 else 0.08
        elseif v.Kind == "Node" then
            v2 = MelittologyNodes.Get(v.NodeId)
            v3 = v2 and getNodeState(v2)
            Purchased = false

            if v2 ~= nil then
                Purchased = false

                if v3 ~= nil then
                    if not v2.IsCapstone then
                        Dependencies = v2.Dependencies or {}
                        Purchased = if not (#Dependencies == 0) then
                            v3.Purchased or v3.Ready
                        else
                            v3.PathActive
                    else
                        Purchased = v3.Purchased or u919.CapstoneVisible == true
                    end
                end
            end

            v.Base.Visible = Purchased
            v.Fill.Visible = Purchased

            if Purchased then
                v.Fill.BackgroundColor3 = MelittologyTreeVisuals.GetPathColor(v.PathId)

                if v3.Purchased then
                    v.Fill.BackgroundTransparency = 0.04
                elseif v3.Ready then
                    v.Fill.BackgroundTransparency = 0.48
                end
            end
        end
    end
end

local function renderGateways()
    -- Line: 890
    -- upvalues: u919 (ref), u952 (val), u929 (ref), u928 (ref), MelittologyTreeVisuals (val), Colors (val)
    -- upvalues: accentTextColor (val)
    local ActiveColorPath, Badge, Owned, Path, v1, v2, v3, v4, v5, v6

    if not u919 then
        return
    end

    for k, v in pairs(u952) do
        Path = v.Path
        v3 = (if not u919 then
            nil
        else
            if Path then
                if Path.Type ~= "Color" then u919.ActiveDisciplinePath else u919.ActiveColorPath
            else
                nil)
            == k
        v5 = false

        if ActiveColorPath ~= nil then
            v5 = not v3
        end

        v4 = false

        if u929 == "Path" then
            v4 = u928 == k
        end

        v6 = MelittologyTreeVisuals.GetPathColor(k)
        v.Button.ImageColor3 = v4 and Colors.Core or v6
        v1 = if not v5 then if not v3 then 0.16 else 0.02 else 0.48
        v.Button.ImageTransparency = v1
        v2 = if not v3 then 0.34 else 0.18
        v.Button.BackgroundColor3 = v6:Lerp(Colors.Background, v2)
        v.Label.TextColor3 = accentTextColor(v6)
        v.Label.TextStrokeColor3 = v6:Lerp(Color3.new(0, 0, 0), 0.68)
        v1 = if not v5 then 0 else 0.55
        v.Label.TextTransparency = v1
        v1 = if not v4 then 0 else 4
        v.Stroke.Thickness = v1
        v.Badge.Visible = v3 or v5
        Badge = v.Badge
        Owned = v3 and Colors.Owned or Colors.Disabled
        Badge.BackgroundColor3 = Owned
        v1 = if not v3 then "LOCK" else "✓"
        v.Badge.Text = v1
        v1 = if not v3 then 9 else 15
        v.Badge.TextSize = v1
    end
end

local function renderNodes()
    -- Line: 915
    -- upvalues: u919 (ref), u951 (val), getNodeState (val), u829 (val), MelittologyTreeVisuals (val), u929 (ref)
    -- upvalues: u927 (ref), Colors (val), accentTextColor (val), u922 (ref)
    local Button, Core_3, CostBadge, CostBadge_2, Dependencies, Fill, IsFinale, Muted, NameLabel, NameLabel_2, Node,
        Purchased, v1, v2, v3, v4, v5

    if not u919 then
        return
    end

    for k, v in pairs(u951) do
        Node = v.Node
        v2 = getNodeState(Node)

        if not Node.IsCapstone then
            Dependencies = Node.Dependencies or {}
            Purchased = if not (#Dependencies == 0) then
                v2.Purchased or v2.Ready
            else
                v2.PathActive
        else
            Purchased = v2.Purchased or u919.CapstoneVisible == true
        end

        Button = v.Button
        v5 = Purchased and u829[k] == nil
        Button.Visible = v5

        if Purchased then
            v3 = MelittologyTreeVisuals.GetNodeColor(Node)
            v4 = MelittologyTreeVisuals.GetPathColor(Node.Path)
            v5 = false

            if u929 == "Node" then
                v5 = u927 == k
            end

            v.Button.ImageColor3 = v5 and Colors.Core or v3
            v.Button.ImageTransparency = if not v2.Incompatible then
                if not v2.PathActive then 0.16 else 0.02
            else
                0.48
            Fill = v.Fill
            v1 = v2.Purchased and v3:Lerp(Colors.Surface, 0.16)
                or v3:Lerp(Colors.Background, 0.42)
            Fill.BackgroundColor3 = v1
            v.Fill.BackgroundTransparency = if not v2.Incompatible then 0 else 0.28
            v.Tier.BackgroundColor3 = v3
            v.Tier.Text = if not Node.IsCapstone then
                string.format("T%d", Node.Tier)
            else
                "FINAL"
            v.Tier.TextColor3 = accentTextColor(v3)
            v.Tier.TextStrokeColor3 = v3:Lerp(Color3.new(0, 0, 0), 0.68)
            v.Tier.TextTransparency = if not v2.Incompatible then 0 else 0.35
            v.Stroke.Thickness = if not v5 then if not v2.Available then 2 else 3 else 4
            v.Stroke.Color = v5 and Colors.Core or v4
            v.Stroke.Transparency = if not v2.Incompatible then 0.08 else 0.62
            v.Badge.Visible = v2.Purchased
            v.Badge.Text = "✓"
            CostBadge = v.CostBadge
            IsFinale = Node.IsFinale and not v2.Purchased
            CostBadge.Visible = IsFinale
            CostBadge_2 = v.CostBadge
            Core_3 = v2.Affordable and Colors.Core or Colors.Disabled
            CostBadge_2.BackgroundColor3 = Core_3
            NameLabel_2 = v.NameLabel
            Muted = v2.Incompatible and Colors.Muted or accentTextColor(v3)
            NameLabel_2.TextColor3 = Muted
            v.NameLabel.TextStrokeColor3 = v3:Lerp(Color3.new(0, 0, 0), 0.68)
            v.NameLabel.TextStrokeTransparency = 0.2
        end
    end

    for k2, i in pairs(u951) do
        NameLabel = i.NameLabel
        v2 = true

        if not (u922 >= 0.88) then
            v2 = u927 == k2
        end

        NameLabel.Visible = v2
    end
end

local function v31() -- Line: 956; upvalues: u919 (ref), ResearchLabel (val), ActiveLabel (val), richPathName (val)
    if not u919 then
        ResearchLabel.Text = "..."
        ActiveLabel.Text = "Loading paths"

        return
    end

    ResearchLabel.Text = tostring(u919.AvailableResearch or 0)
    ActiveLabel.Text = string.format("%s <font color=\"#FFFFFF\">+</font> %s", richPathName(u919.ActiveColorPath, "No color path"), richPathName(u919.ActiveDisciplinePath, "No discipline path"))
end

function u950()
    -- Line: 970
    -- upvalues: u919 (ref), ResearchLabel (val), ActiveLabel (val), richPathName (val), renderConnections (val)
    -- upvalues: renderGateways (val), renderNodes (val), renderInspector (val)
    if u919 then
        ResearchLabel.Text = tostring(u919.AvailableResearch or 0)
        ActiveLabel.Text = string.format("%s <font color=\"#FFFFFF\">+</font> %s", richPathName(u919.ActiveColorPath, "No color path"), richPathName(u919.ActiveDisciplinePath, "No discipline path"))
    else
        ResearchLabel.Text = "..."
        ActiveLabel.Text = "Loading paths"
    end

    renderConnections()
    renderGateways()
    renderNodes()
    renderInspector()
end

local function pathRefund(a1) -- Line: 978; upvalues: u919 (ref), MelittologyNodes (val)
    local v1, v2

    if not u919 then
        return 0
    end

    local v3 = 0

    for k in pairs(u919.PurchasedNodes) do
        v1 = MelittologyNodes.Get(k)
        v2 = v1 and MelittologyNodes.GetPath(v1.Path)

        if not v1 then
            if v2 then
                if v4 == "All" or v2.Type == v4 then
                    v3 = v3 + v1.ResearchCost
                end
            end
        elseif v1.IsCapstone then
            v3 = v3 + v1.ResearchCost
        elseif v2 then
            if v4 == "All" or v2.Type == v4 then
                v3 = v3 + v1.ResearchCost
            end
        end
    end

    return v3
end

local function v32(a1)
    -- Line: 995
    -- upvalues: u931 (ref), RespecMenu (val), pathRefund (val), ConfirmTitle (val), ConfirmText (val)
    -- upvalues: ConfirmShade (val)
    u931 = a1
    RespecMenu.Visible = false
    local v1 = pathRefund(a1)
    ConfirmTitle.Text = if a1 ~= "All" then "Respec " .. a1 .. " Path" else "Respec All Paths"
    ConfirmText.Text = string.format("This clears the selected path%s and makes %d spent Research available again. Respecs are free and unlimited.", if a1 ~= "All" then "" else "s", v1)
    ConfirmShade.Visible = true
end

local function updateResponsive()
    -- Line: 1008
    -- upvalues: TreeScreen (val), u921 (ref), u819 (val), TitleLabel (val), ActiveLabel (val), ResearchTotal (val)
    -- upvalues: ResearchLabel (val), Viewport (val), UserInputService (val), RespecButton (val), FitButton (val)
    -- upvalues: CloseButton (val), RespecMenu (val), DetailPanel (val), DetailTitle (val), u873 (val), DetailBody (val)
    -- upvalues: DetailAction (val), ZoomControls (val), ZoomOut (val), ZoomIn (val), ZoomTrack (val), ZoomKnob (val)
    -- upvalues: Toast (val), ConfirmPanel (val), u929 (ref), applyInspectorLayout (val), u919 (ref), richPathName (val)
    -- upvalues: clampPan (val), WorldScale (val), u922 (ref), World (val), u924 (ref), ZoomFill (val), u951 (val)
    -- upvalues: u927 (ref), positionDetailPanel (val)
    local AbsoluteSize = TreeScreen.AbsoluteSize

    if not (AbsoluteSize.X <= 0) and not (AbsoluteSize.Y <= 0) then
        local v1
        local v2 = u921
        local v3 = true

        if not (AbsoluteSize.X < 900) then
            v3 = AbsoluteSize.Y < 520
        end

        u921 = v3
        v3 = math.round((math.clamp(AbsoluteSize.Y * 0.12, if not u921 then 58 else 54, 66)))
        u819.Size = UDim2.new(1, 0, 0, v3)
        TitleLabel.TextScaled = true
        TitleLabel.TextColor3 = Color3.fromRGB(137, 220, 255)
        ActiveLabel.TextScaled = true
        ResearchTotal.Size = UDim2.fromScale(if not u921 then 0.13 else 0.18, 0.92)
        ResearchLabel.TextScaled = true
        Viewport.Position = UDim2.fromOffset(0, v3)
        Viewport.Size = UDim2.new(1, 0, 1, -v3)
        ActiveLabel.Visible = true
        v3 = math.round((math.clamp(AbsoluteSize.Y * 0.025, 8, 14)))
        local TouchEnabled = UserInputService.TouchEnabled
        local v4 = if not u921 then 8 else 6
        local v5 = math.round((math.clamp(AbsoluteSize.X * 0.22, 168, 210)))
        local v6 = -(v3 + v5 + v4)
        local v7 = v6 - (if u921 then 46 else if not TouchEnabled then 44 else 46) - v4
        RespecButton.AnchorPoint = Vector2.new(1, 1)
        RespecButton.Size = UDim2.fromOffset(if not u921 then 96 else 78, v1)
        RespecButton.Position = UDim2.new(1, v7, 1, -v3)
        FitButton.AnchorPoint = Vector2.new(1, 1)
        FitButton.Size = UDim2.fromOffset(v1, v1)
        FitButton.Position = UDim2.new(1, v6, 1, -v3)
        CloseButton.Position = UDim2.new(1, -12, 0.5, 0)
        RespecMenu.AnchorPoint = Vector2.new(1, 1)
        RespecMenu.Position = UDim2.new(1, v7, 1, -(v3 + v1 + v4))
        v6 = u921 and math.clamp(AbsoluteSize.Y * 0.58, 190, 246)
            or math.clamp(AbsoluteSize.Y * 0.46, 230, 280)
        DetailPanel.AnchorPoint = Vector2.new(0, 0)
        DetailPanel.Size = UDim2.fromOffset(math.round(u921 and math.clamp(AbsoluteSize.X * 0.4, 260, 310) or math.clamp(AbsoluteSize.X * 0.3, 300, 340)), (math.round(v6)))
        DetailTitle.Position = UDim2.fromOffset(14, 12)
        DetailTitle.Size = UDim2.new(1, -58, 0, 34)
        u873.Position = UDim2.fromOffset(14, 45)
        u873.Size = UDim2.new(1, -42, 0, 22)
        DetailBody.Position = UDim2.fromOffset(14, 78)
        local new = UDim2.new
        local v8 = v6 - 144
        DetailBody.Size = new(1, -28, 0, (math.max(if not u921 then 80 else 58, v8)))
        DetailAction.Position = UDim2.new(0, 14, 1, -14)
        DetailAction.Size = UDim2.new(1, -28, 0, if not u921 then 42 else 44)
        ZoomControls.AnchorPoint = Vector2.new(1, 1)
        ZoomControls.Size = UDim2.fromOffset(v5, v1)
        ZoomControls.Position = UDim2.new(1, -v3, 1, -v3)
        v7 = if u921 then 44 else if not TouchEnabled then 38 else 44
        ZoomOut.AnchorPoint = Vector2.new(0, 0.5)
        ZoomOut.Position = UDim2.fromOffset(1, v1 * 0.5)
        ZoomOut.Size = UDim2.fromOffset(v7, v7)
        ZoomIn.AnchorPoint = Vector2.new(1, 0.5)
        ZoomIn.Position = UDim2.new(1, -1, 0.5, 0)
        ZoomIn.Size = UDim2.fromOffset(v7, v7)
        ZoomTrack.AnchorPoint = Vector2.new(0.5, 0.5)
        ZoomTrack.Position = UDim2.fromScale(0.5, 0.5)
        ZoomTrack.Size = UDim2.fromOffset(math.max(44, v5 - v7 * 2 - 20), 4)
        ZoomKnob.Size = UDim2.fromOffset(if not u921 then 16 else 20, if not u921 then 16 else 20)
        Toast.Size = UDim2.fromOffset(math.min(360, AbsoluteSize.X - 24), 38)
        Toast.Position = UDim2.new(0.5, 0, 1, u921 and -(v3 + v1 + 8) or -18)

        if not u921 then
            ConfirmPanel.Size = UDim2.fromOffset(math.min(380, AbsoluteSize.X - 32), 188)
        else
            ConfirmPanel.Size = UDim2.fromOffset(math.min(360, AbsoluteSize.X - 24), (math.min(188, AbsoluteSize.Y - 20)))
        end

        if DetailPanel.Visible and u929 then
            applyInspectorLayout(u929 == "Path")
        end

        if v2 ~= u921 then
            if u919 then
                ResearchLabel.Text = tostring(u919.AvailableResearch or 0)
                ActiveLabel.Text = string.format("%s <font color=\"#FFFFFF\">+</font> %s", richPathName(u919.ActiveColorPath, "No color path"), richPathName(u919.ActiveDisciplinePath, "No discipline path"))
            else
                ResearchLabel.Text = "..."
                ActiveLabel.Text = "Loading paths"
            end
        end

        task.defer(function()
            -- Line: 1091
            -- upvalues: clampPan (upval), WorldScale (upval), u922 (upval), World (upval), u924 (upval)
            -- upvalues: ZoomFill (upval), ZoomKnob (upval), u951 (upval), u927 (upval), positionDetailPanel (upval)
            local NameLabel, v1
            clampPan()

            WorldScale.Scale = u922
            World.Position = UDim2.fromOffset(u924.X, u924.Y)
            local v2 = math.clamp((u922 - 0.18) / 1.22, 0, 1)
            ZoomFill.Size = UDim2.fromScale(v2, 1)
            ZoomKnob.Position = UDim2.fromScale(v2, 0.5)

            for k, v in pairs(u951) do
                NameLabel = v.NameLabel
                v1 = true

                if not (u922 >= 0.88) then
                    v1 = u927 == k
                end

                NameLabel.Visible = v1
            end

            positionDetailPanel()
        end)
    end
end

local function v33(a1)
    -- Line: 1096
    -- upvalues: TreeScreen (val), Tooltip (val), RespecMenu (val), ConfirmShade (val), updateResponsive (val)
    -- upvalues: u926 (ref), MelittologyTreeVisuals (val), u921 (ref), u922 (ref), u924 (ref), Viewport (val)
    -- upvalues: clampPan (val), WorldScale (val), World (val), ZoomFill (val), ZoomKnob (val), u951 (val), u927 (ref)
    -- upvalues: positionDetailPanel (val)
    TreeScreen.Visible = a1
    Tooltip.Visible = false
    RespecMenu.Visible = false

    if not a1 then
        ConfirmShade.Visible = false
        return
    end

    task.defer(function()
        -- Line: 1104
        -- upvalues: updateResponsive (upval), u926 (upval), MelittologyTreeVisuals (upval), u921 (upval), u922 (upval)
        -- upvalues: u924 (upval), Viewport (upval), clampPan (upval), WorldScale (upval), World (upval)
        -- upvalues: ZoomFill (upval), ZoomKnob (upval), u951 (upval), u927 (upval), positionDetailPanel (upval)
        local NameLabel, v1
        updateResponsive()

        if not u926 then
            local NameLabel_2, v2
            clampPan()

            WorldScale.Scale = u922
            World.Position = UDim2.fromOffset(u924.X, u924.Y)
            local v3 = math.clamp((u922 - 0.18) / 1.22, 0, 1)
            ZoomFill.Size = UDim2.fromScale(v3, 1)
            ZoomKnob.Position = UDim2.fromScale(v3, 0.5)

            for k, v in pairs(u951) do
                NameLabel_2 = v.NameLabel
                v2 = true

                if not (u922 >= 0.88) then
                    v2 = u927 == k
                end

                NameLabel_2.Visible = v2
            end

            positionDetailPanel()

            return
        end

        u926 = false
        local CorePosition = MelittologyTreeVisuals.CorePosition
        local v4 = if not u921 then 0.6 else 0.54

        if v4 then
            u922 = math.clamp(v4, 0.18, 1.4)
        end

        u924 = Viewport.AbsoluteSize * 0.5 - CorePosition * u922
        clampPan()

        WorldScale.Scale = u922
        World.Position = UDim2.fromOffset(u924.X, u924.Y)
        local v5 = math.clamp((u922 - 0.18) / 1.22, 0, 1)
        ZoomFill.Size = UDim2.fromScale(v5, 1)
        ZoomKnob.Position = UDim2.fromScale(v5, 0.5)

        for k2, i in pairs(u951) do
            NameLabel = i.NameLabel
            v1 = true

            if not (u922 >= 0.88) then
                v1 = u927 == k2
            end

            NameLabel.Visible = v1
        end

        positionDetailPanel()
    end)
end

local function captureVisibleNodes() -- Line: 1115; upvalues: u919 (ref), u951 (val), getNodeState (val)
    local Dependencies, Node, Purchased, v1
    local v2 = {}

    if not u919 then
        return v2
    end

    for k, v in pairs(u951) do
        v1 = getNodeState(v.Node)
        Node = v.Node

        if not Node.IsCapstone then
            Dependencies = Node.Dependencies or {}
            Purchased = if not (#Dependencies == 0) then
                v1.Purchased or v1.Ready
            else
                v1.PathActive
        else
            Purchased = v1.Purchased or u919.CapstoneVisible == true
        end

        if Purchased then
            v2[k] = true
        end
    end

    return v2
end

local function animateConnectionGrowth(a1)
    -- Line: 1129
    -- upvalues: setConnectionLine (val), getConnectionGeometry (val), TweenService (val)
    if not a1 then
        return
    end

    a1.Base.Visible = true
    a1.Fill.Visible = true

    setConnectionLine(a1.Base, a1.Fill, a1.From, a1.To, 0)

    local v1, v2 = getConnectionGeometry(a1.From, a1.To, 1)
    local v3 = TweenInfo.new(0.42, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local v4 = TweenService:Create(
        a1.Base,
        v3,
        {Position = v1, Size = v2}
    )
    local v5 = TweenService:Create(
        a1.Fill,
        v3,
        {Position = v1, Size = v2}
    )

    v4:Play()
    v5:Play()
    v4.Completed:Wait()
end

local function animateNodeReveal(a1, a2)
    -- Line: 1152
    -- upvalues: u951 (val), u829 (val), animateConnectionGrowth (val), u956 (val), u949 (ref), u919 (ref), u950 (ref)
    -- upvalues: getNodeState (val), TweenService (val)
    local v1 = u951[a1]

    if not v1 then
        u829[a1] = nil
        return
    end

    animateConnectionGrowth(u956[a1])

    if a2 == u949 and u919 then
        local Purchased
        local v2 = getNodeState(v1.Node)
        local Node = v1.Node

        if not Node.IsCapstone then
            local Dependencies = Node.Dependencies or {}
            Purchased = if not (#Dependencies == 0) then
                v2.Purchased or v2.Ready
            else
                v2.PathActive
        else
            Purchased = v2.Purchased or u919.CapstoneVisible == true
        end

        if not Purchased then
            u829[a1] = nil
            u950()

            return
        end

        v1.Button.Visible = true
        v1.PurchaseScale.Scale = 0.18
        v2 = TweenService:Create(
            v1.PurchaseScale,
            TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
            {Scale = 1.12}
        )

        v2:Play()
        v2.Completed:Wait()

        v2 = TweenService:Create(
            v1.PurchaseScale,
            TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            {Scale = 1}
        )
        v2:Play()
        v2.Completed:Wait()

        if u829[a1] == a2 then
            u829[a1] = nil
        end

        u950()

        return
    end

    u829[a1] = nil
    u950()
end

local function animatePurchaseGrowth(a1, a2)
    -- Line: 1197
    -- upvalues: u919 (ref), u950 (ref), u951 (val), getNodeState (val), u949 (ref), u829 (val), animateNodeReveal (val)
    local Dependencies, Node, Purchased, v1

    if not u919 then
        u950()
        return
    end

    local u84 = {}
    local v2, v3 = a1, a2

    for k, v in pairs(u951) do
        v1 = getNodeState(v.Node)

        if not v3[k] then
            Node = v.Node

            if not Node.IsCapstone then
                Dependencies = Node.Dependencies or {}
                Purchased = if not (#Dependencies == 0) then
                    v1.Purchased or v1.Ready
                else
                    v1.PathActive
            else
                Purchased = v1.Purchased or u919.CapstoneVisible == true
            end

            if Purchased then
                table.insert(u84, k)
            end
        end
    end

    if #u84 == 0 and v2 and u951[v2] then
        table.insert(u84, v2)
    end

    table.sort(
        u84,
        function(a1, a2) -- Line: 1213; upvalues: u951 (upval)
            return (u951[a1].Node.Tier or (1 / 0)) < (u951[a2].Node.Tier or (1 / 0))
        end
    )

    u949 = u949 + 1
    local u34 = u949

    for i, i2 in ipairs(u84) do
        u829[i2] = u34
    end

    u950()

    task.spawn(function() -- Line: 1224; upvalues: u84 (val), u34 (val), u949 (upval), animateNodeReveal (upval)
        for i, v in ipairs(u84) do
            if u34 ~= u949 then
                break
            end

            animateNodeReveal(v, u34)
        end
    end)
end

DetailAction.Activated:Connect(function()
    -- Line: 1234
    -- upvalues: DetailAction (val), u919 (ref), u929 (ref), u928 (ref), invoke (val), u950 (ref), u927 (ref)
    -- upvalues: MelittologyNodes (val), getNodeState (val), captureVisibleNodes (val), u947 (ref)
    -- upvalues: animatePurchaseGrowth (val)
    if DetailAction.Active and u919 then
        if u929 == "Path" and u928 then
            if not invoke("SelectPath", u928) then
                return
            end

            u950()

            return
        end

        if u929 == "Node" and u927 then
            local v1
            local v2 = MelittologyNodes.Get(u927)
            local v3 = v2 and MelittologyNodes.GetPath(v2.Path)
            local v4 = v2 and getNodeState(v2)
            local v5 = nil

            if not v2 or not v2.IsCapstone or not v4.Purchased then
                local v6 = v2
                    and not v2.IsCapstone
                        and v3
                            and (if not u919 then
                                nil
                            else
                                if v3 then
                                    if v3.Type ~= "Color" then
                                        u919.ActiveDisciplinePath
                                    else
                                        u919.ActiveColorPath
                                else
                                    nil)
                                == nil
                v1 = if not v6 then "Purchase" else "SelectPath"
                v5 = v6 and v2.Path or u927
            else
                v1 = if u919.EquippedCollector ~= "Honey Hammer" then "EquipHammer" else "UnequipHammer"
            end

            v4 = not (v1 ~= "Purchase") and captureVisibleNodes() or nil

            if v1 == "Purchase" then
                u947 = true
            end

            v3 = invoke(v1, v5)
            u947 = false

            if v3 then
                if v1 == "Purchase" then
                    animatePurchaseGrowth(u927, v4)
                    return
                end

                u950()
            end
        end
    end
end)

v11.Activated:Connect(function()
    -- Line: 1278
    -- upvalues: u929 (ref), u927 (ref), u928 (ref), DetailPanel (val), renderNodes (val), renderGateways (val)
    u929 = nil
    u927 = nil
    u928 = nil
    DetailPanel.Visible = false

    renderNodes()
    renderGateways()
end)

RespecButton.Activated:Connect(function() -- Line: 1287; upvalues: RespecMenu (val)
    RespecMenu.Visible = not RespecMenu.Visible
end)

v15.Activated:Connect(function()
    -- Line: 1290
    -- upvalues: u931 (ref), RespecMenu (val), pathRefund (val), ConfirmTitle (val), ConfirmText (val)
    -- upvalues: ConfirmShade (val)
    u931 = "Color"
    RespecMenu.Visible = false
    local Color = pathRefund("Color")
    ConfirmTitle.Text = "Respec Color Path"
    ConfirmText.Text = string.format("This clears the selected path%s and makes %d spent Research available again. Respecs are free and unlimited.", "", Color)
    ConfirmShade.Visible = true
end)

v16.Activated:Connect(function()
    -- Line: 1293
    -- upvalues: u931 (ref), RespecMenu (val), pathRefund (val), ConfirmTitle (val), ConfirmText (val)
    -- upvalues: ConfirmShade (val)
    u931 = "Discipline"
    RespecMenu.Visible = false
    local Discipline = pathRefund("Discipline")
    ConfirmTitle.Text = "Respec Discipline Path"
    ConfirmText.Text = string.format("This clears the selected path%s and makes %d spent Research available again. Respecs are free and unlimited.", "", Discipline)
    ConfirmShade.Visible = true
end)

v17.Activated:Connect(function()
    -- Line: 1296
    -- upvalues: u931 (ref), RespecMenu (val), pathRefund (val), ConfirmTitle (val), ConfirmText (val)
    -- upvalues: ConfirmShade (val)
    u931 = "All"
    RespecMenu.Visible = false
    local All = pathRefund("All")
    ConfirmTitle.Text = "Respec All Paths"
    ConfirmText.Text = string.format("This clears the selected path%s and makes %d spent Research available again. Respecs are free and unlimited.", "s", All)
    ConfirmShade.Visible = true
end)

v18.Activated:Connect(function() -- Line: 1299; upvalues: u931 (ref), ConfirmShade (val)
    u931 = nil
    ConfirmShade.Visible = false
end)

ConfirmShade.Activated:Connect(function() -- Line: 1303; upvalues: u931 (ref), ConfirmShade (val)
    u931 = nil
    ConfirmShade.Visible = false
end)

v19.Activated:Connect(function()
    -- Line: 1307
    -- upvalues: u931 (ref), invoke (val), ConfirmShade (val), u929 (ref), u927 (ref), u928 (ref), u950 (ref)
    if u931 and invoke("Respec", u931) then
        u931 = nil
        ConfirmShade.Visible = false
        u929 = nil
        u927 = nil
        u928 = nil

        u950()
    end
end)

v9.Event:Connect(function()
    -- Line: 1318
    -- upvalues: TreeScreen (val), Tooltip (val), RespecMenu (val), updateResponsive (val), u926 (ref)
    -- upvalues: MelittologyTreeVisuals (val), u921 (ref), u922 (ref), u924 (ref), Viewport (val), clampPan (val)
    -- upvalues: WorldScale (val), World (val), ZoomFill (val), ZoomKnob (val), u951 (val), u927 (ref)
    -- upvalues: positionDetailPanel (val)
    TreeScreen.Visible = true
    Tooltip.Visible = false
    RespecMenu.Visible = false

    task.defer(function()
        -- Line: 1104
        -- upvalues: updateResponsive (upval), u926 (upval), MelittologyTreeVisuals (upval), u921 (upval), u922 (upval)
        -- upvalues: u924 (upval), Viewport (upval), clampPan (upval), WorldScale (upval), World (upval)
        -- upvalues: ZoomFill (upval), ZoomKnob (upval), u951 (upval), u927 (upval), positionDetailPanel (upval)
        local NameLabel, v1
        updateResponsive()

        if not u926 then
            local NameLabel_2, v2
            clampPan()

            WorldScale.Scale = u922
            World.Position = UDim2.fromOffset(u924.X, u924.Y)
            local v3 = math.clamp((u922 - 0.18) / 1.22, 0, 1)
            ZoomFill.Size = UDim2.fromScale(v3, 1)
            ZoomKnob.Position = UDim2.fromScale(v3, 0.5)

            for k, v in pairs(u951) do
                NameLabel_2 = v.NameLabel
                v2 = true

                if not (u922 >= 0.88) then
                    v2 = u927 == k
                end

                NameLabel_2.Visible = v2
            end

            positionDetailPanel()

            return
        end

        u926 = false
        local CorePosition = MelittologyTreeVisuals.CorePosition
        local v4 = if not u921 then 0.6 else 0.54

        if v4 then
            u922 = math.clamp(v4, 0.18, 1.4)
        end

        u924 = Viewport.AbsoluteSize * 0.5 - CorePosition * u922
        clampPan()

        WorldScale.Scale = u922
        World.Position = UDim2.fromOffset(u924.X, u924.Y)
        local v5 = math.clamp((u922 - 0.18) / 1.22, 0, 1)
        ZoomFill.Size = UDim2.fromScale(v5, 1)
        ZoomKnob.Position = UDim2.fromScale(v5, 0.5)

        for k2, i in pairs(u951) do
            NameLabel = i.NameLabel
            v1 = true

            if not (u922 >= 0.88) then
                v1 = u927 == k2
            end

            NameLabel.Visible = v1
        end

        positionDetailPanel()
    end)
end)

CloseButton.Activated:Connect(function()
    -- Line: 1321
    -- upvalues: TreeScreen (val), Tooltip (val), RespecMenu (val), ConfirmShade (val)
    TreeScreen.Visible = false
    Tooltip.Visible = false
    RespecMenu.Visible = false
    ConfirmShade.Visible = false
end)

FitButton.Activated:Connect(fitTree)

ZoomOut.Activated:Connect(function()
    -- Line: 1325
    -- upvalues: u922 (ref), Viewport (val), u924 (ref), clampPan (val), WorldScale (val), World (val), ZoomFill (val)
    -- upvalues: ZoomKnob (val), u951 (val), u927 (ref), positionDetailPanel (val)
    local NameLabel, v1
    local v2 = math.clamp(u922 / 1.18, 0.18, 1.4)

    if (math.abs(v2 - u922)) < 0.0001 then
        return
    end

    local v3 = Viewport.AbsolutePosition + Viewport.AbsoluteSize * 0.5
        - Viewport.AbsolutePosition
    local v4 = (v3 - u924) / u922
    u922 = v2
    u924 = v3 - v4 * u922

    clampPan()

    WorldScale.Scale = u922
    World.Position = UDim2.fromOffset(u924.X, u924.Y)
    v3 = math.clamp((u922 - 0.18) / 1.22, 0, 1)
    ZoomFill.Size = UDim2.fromScale(v3, 1)
    ZoomKnob.Position = UDim2.fromScale(v3, 0.5)

    for k, v in pairs(u951) do
        NameLabel = v.NameLabel
        v1 = true

        if not (u922 >= 0.88) then
            v1 = u927 == k
        end

        NameLabel.Visible = v1
    end

    positionDetailPanel()
end)

ZoomIn.Activated:Connect(function()
    -- Line: 1328
    -- upvalues: u922 (ref), Viewport (val), u924 (ref), clampPan (val), WorldScale (val), World (val), ZoomFill (val)
    -- upvalues: ZoomKnob (val), u951 (val), u927 (ref), positionDetailPanel (val)
    local NameLabel, v1
    local v2 = math.clamp(u922 * 1.18, 0.18, 1.4)

    if (math.abs(v2 - u922)) < 0.0001 then
        return
    end

    local v3 = Viewport.AbsolutePosition + Viewport.AbsoluteSize * 0.5
        - Viewport.AbsolutePosition
    local v4 = (v3 - u924) / u922
    u922 = v2
    u924 = v3 - v4 * u922

    clampPan()

    WorldScale.Scale = u922
    World.Position = UDim2.fromOffset(u924.X, u924.Y)
    v3 = math.clamp((u922 - 0.18) / 1.22, 0, 1)
    ZoomFill.Size = UDim2.fromScale(v3, 1)
    ZoomKnob.Position = UDim2.fromScale(v3, 0.5)

    for k, v in pairs(u951) do
        NameLabel = v.NameLabel
        v1 = true

        if not (u922 >= 0.88) then
            v1 = u927 == k
        end

        NameLabel.Visible = v1
    end

    positionDetailPanel()
end)

function v19(a1)
    -- Line: 1332
    -- upvalues: ZoomTrack (val), u922 (ref), Viewport (val), u924 (ref), clampPan (val), WorldScale (val), World (val)
    -- upvalues: ZoomFill (val), ZoomKnob (val), u951 (val), u927 (ref), positionDetailPanel (val)
    local NameLabel, v1
    local v2 = math.clamp((math.clamp((a1 - ZoomTrack.AbsolutePosition.X) / ZoomTrack.AbsoluteSize.X, 0, 1)) * 1.22 + 0.18, 0.18, 1.4)

    if (math.abs(v2 - u922)) < 0.0001 then
        return
    end

    local v3 = Viewport.AbsolutePosition + Viewport.AbsoluteSize * 0.5
        - Viewport.AbsolutePosition
    local v4 = (v3 - u924) / u922
    u922 = v2
    u924 = v3 - v4 * u922

    clampPan()

    WorldScale.Scale = u922
    World.Position = UDim2.fromOffset(u924.X, u924.Y)
    v3 = math.clamp((u922 - 0.18) / 1.22, 0, 1)
    ZoomFill.Size = UDim2.fromScale(v3, 1)
    ZoomKnob.Position = UDim2.fromScale(v3, 0.5)

    for k, v in pairs(u951) do
        NameLabel = v.NameLabel
        v1 = true

        if not (u922 >= 0.88) then
            v1 = u927 == k
        end

        NameLabel.Visible = v1
    end

    positionDetailPanel()
end

ZoomTrack.InputBegan:Connect(function(a1)
    -- Line: 1337
    -- upvalues: u941 (ref), ZoomTrack (val), u922 (ref), Viewport (val), u924 (ref), clampPan (val), WorldScale (val)
    -- upvalues: World (val), ZoomFill (val), ZoomKnob (val), u951 (val), u927 (ref), positionDetailPanel (val)
    local NameLabel, v1

    if a1.UserInputType ~= Enum.UserInputType.MouseButton1
        and a1.UserInputType ~= Enum.UserInputType.Touch then
        return
    end

    u941 = true
    local v2 = math.clamp((math.clamp((a1.Position.X - ZoomTrack.AbsolutePosition.X) / ZoomTrack.AbsoluteSize.X, 0, 1)) * 1.22 + 0.18, 0.18, 1.4)

    if (math.abs(v2 - u922)) < 0.0001 then
        return
    end

    local v3 = Viewport.AbsolutePosition + Viewport.AbsoluteSize * 0.5
        - Viewport.AbsolutePosition
    local v4 = (v3 - u924) / u922
    u922 = v2
    u924 = v3 - v4 * u922

    clampPan()

    WorldScale.Scale = u922
    World.Position = UDim2.fromOffset(u924.X, u924.Y)
    v3 = math.clamp((u922 - 0.18) / 1.22, 0, 1)
    ZoomFill.Size = UDim2.fromScale(v3, 1)
    ZoomKnob.Position = UDim2.fromScale(v3, 0.5)

    for k, v in pairs(u951) do
        NameLabel = v.NameLabel
        v1 = true

        if not (u922 >= 0.88) then
            v1 = u927 == k
        end

        NameLabel.Visible = v1
    end

    positionDetailPanel()
end)

ZoomKnob.InputBegan:Connect(function(a1) -- Line: 1344; upvalues: u941 (ref)
    if a1.UserInputType == Enum.UserInputType.MouseButton1
        or a1.UserInputType == Enum.UserInputType.Touch then
        u941 = true
    end
end)

UserInputService.InputBegan:Connect(function(a1)
    -- Line: 1351
    -- upvalues: TreeScreen (val), u943 (ref), Viewport (val), shouldStartPan (val), u935 (ref), u937 (ref), u939 (ref)
    -- upvalues: Tooltip (val)
    if TreeScreen.Visible and not u943 then
        if a1.UserInputType ~= Enum.UserInputType.MouseButton1
            and a1.UserInputType ~= Enum.UserInputType.Touch then
            return
        end

        local Position = a1.Position
        local AbsolutePosition = Viewport.AbsolutePosition
        local AbsoluteSize = Viewport.AbsoluteSize
        local v1 = false

        if AbsolutePosition.X <= Position.X then
            v1 = false

            if AbsolutePosition.Y <= Position.Y then
                v1 = false

                if Position.X <= AbsolutePosition.X + AbsoluteSize.X then
                    v1 = Position.Y <= AbsolutePosition.Y + AbsoluteSize.Y
                end
            end
        end

        if v1 and shouldStartPan(a1) then
            u935 = true
            u937 = a1
            u939 = Vector2.new(a1.Position.X, a1.Position.Y)
            Tooltip.Visible = false
        end
    end
end)

UserInputService.InputChanged:Connect(function(a1)
    -- Line: 1368
    -- upvalues: u941 (ref), ZoomTrack (val), u922 (ref), Viewport (val), u924 (ref), clampPan (val), WorldScale (val)
    -- upvalues: World (val), ZoomFill (val), ZoomKnob (val), u951 (val), u927 (ref), positionDetailPanel (val)
    -- upvalues: TreeScreen (val), UserInputService (val), u935 (ref), u943 (ref), u937 (ref), u939 (ref)
    local AbsolutePosition, AbsoluteSize, MouseLocation, NameLabel, NameLabel_2, NameLabel_3, v1, v2, v3, v4, v5, v6,
        v7

    if not u941 then
        if TreeScreen.Visible and a1.UserInputType == Enum.UserInputType.MouseWheel then
            MouseLocation = UserInputService:GetMouseLocation()
            AbsolutePosition = Viewport.AbsolutePosition
            AbsoluteSize = Viewport.AbsoluteSize
            v4 = false

            if AbsolutePosition.X <= MouseLocation.X then
                v4 = false

                if AbsolutePosition.Y <= MouseLocation.Y then
                    v4 = false

                    if MouseLocation.X <= AbsolutePosition.X + AbsoluteSize.X then
                        v4 = MouseLocation.Y <= AbsolutePosition.Y + AbsoluteSize.Y
                    end
                end
            end

            if v4 then
                v4 = if not (0 < a1.Position.Z) then 0.8928571428571428 else 1.12
                v5 = math.clamp(u922 * v4, 0.18, 1.4)

                if (math.abs(v5 - u922)) < 0.0001 then
                    return
                end

                v7 = (MouseLocation or Viewport.AbsolutePosition + Viewport.AbsoluteSize * 0.5)
                    - Viewport.AbsolutePosition
                v6 = (v7 - u924) / u922
                u922 = v5
                u924 = v7 - v6 * u922

                clampPan()

                WorldScale.Scale = u922
                World.Position = UDim2.fromOffset(u924.X, u924.Y)
                v7 = math.clamp((u922 - 0.18) / 1.22, 0, 1)
                ZoomFill.Size = UDim2.fromScale(v7, 1)
                ZoomKnob.Position = UDim2.fromScale(v7, 0.5)

                for k6, n in pairs(u951) do
                    NameLabel_2 = n.NameLabel
                    v3 = true

                    if not (u922 >= 0.88) then
                        v3 = u927 == k6
                    end

                    NameLabel_2.Visible = v3
                end

                positionDetailPanel()
            end

            return
        end

        if u935 and not u943 then
            v1 = u937

            if v1 then
                v1 = false

                if u937.UserInputType == Enum.UserInputType.MouseButton1 then
                    v1 = a1.UserInputType == Enum.UserInputType.MouseMovement
                end
            end

            v4 = false

            if u937 == a1 then
                v4 = a1.UserInputType == Enum.UserInputType.Touch
            end

            if v1 then
                v5 = Vector2.new(a1.Position.X, a1.Position.Y)

                if u939 then
                    u924 = u924 + (v5 - u939)
                end

                u939 = v5
                clampPan()

                WorldScale.Scale = u922
                World.Position = UDim2.fromOffset(u924.X, u924.Y)
                v5 = math.clamp((u922 - 0.18) / 1.22, 0, 1)
                ZoomFill.Size = UDim2.fromScale(v5, 1)
                ZoomKnob.Position = UDim2.fromScale(v5, 0.5)

                for k7, m in pairs(u951) do
                    NameLabel_3 = m.NameLabel
                    v2 = true

                    if not (u922 >= 0.88) then
                        v2 = u927 == k7
                    end

                    NameLabel_3.Visible = v2
                end

                positionDetailPanel()
            elseif v4 then
                v5 = Vector2.new(a1.Position.X, a1.Position.Y)

                if u939 then
                    u924 = u924 + (v5 - u939)
                end

                u939 = v5
                clampPan()

                WorldScale.Scale = u922
                World.Position = UDim2.fromOffset(u924.X, u924.Y)
                v5 = math.clamp((u922 - 0.18) / 1.22, 0, 1)
                ZoomFill.Size = UDim2.fromScale(v5, 1)
                ZoomKnob.Position = UDim2.fromScale(v5, 0.5)

                for k8, i5 in pairs(u951) do
                    NameLabel_3 = i5.NameLabel
                    v2 = true

                    if not (u922 >= 0.88) then
                        v2 = u927 == k8
                    end

                    NameLabel_3.Visible = v2
                end

                positionDetailPanel()
            end
        end

        return
    end

    if a1.UserInputType ~= Enum.UserInputType.MouseMovement
        and a1.UserInputType ~= Enum.UserInputType.Touch then
        if TreeScreen.Visible and a1.UserInputType == Enum.UserInputType.MouseWheel then
            MouseLocation = UserInputService:GetMouseLocation()
            AbsolutePosition = Viewport.AbsolutePosition
            AbsoluteSize = Viewport.AbsoluteSize
            v4 = false

            if AbsolutePosition.X <= MouseLocation.X then
                v4 = false

                if AbsolutePosition.Y <= MouseLocation.Y then
                    v4 = false

                    if MouseLocation.X <= AbsolutePosition.X + AbsoluteSize.X then
                        v4 = MouseLocation.Y <= AbsolutePosition.Y + AbsoluteSize.Y
                    end
                end
            end

            if v4 then
                v4 = if not (0 < a1.Position.Z) then 0.8928571428571428 else 1.12
                v5 = math.clamp(u922 * v4, 0.18, 1.4)

                if (math.abs(v5 - u922)) < 0.0001 then
                    return
                end

                v7 = (MouseLocation or Viewport.AbsolutePosition + Viewport.AbsoluteSize * 0.5)
                    - Viewport.AbsolutePosition
                v6 = (v7 - u924) / u922
                u922 = v5
                u924 = v7 - v6 * u922

                clampPan()

                WorldScale.Scale = u922
                World.Position = UDim2.fromOffset(u924.X, u924.Y)
                v7 = math.clamp((u922 - 0.18) / 1.22, 0, 1)
                ZoomFill.Size = UDim2.fromScale(v7, 1)
                ZoomKnob.Position = UDim2.fromScale(v7, 0.5)

                for k, v in pairs(u951) do
                    NameLabel_2 = v.NameLabel
                    v3 = true

                    if not (u922 >= 0.88) then
                        v3 = u927 == k
                    end

                    NameLabel_2.Visible = v3
                end

                positionDetailPanel()
            end

            return
        end

        if u935 and not u943 then
            v1 = u937

            if v1 then
                v1 = false

                if u937.UserInputType == Enum.UserInputType.MouseButton1 then
                    v1 = a1.UserInputType == Enum.UserInputType.MouseMovement
                end
            end

            v4 = false

            if u937 == a1 then
                v4 = a1.UserInputType == Enum.UserInputType.Touch
            end

            if v1 then
                v5 = Vector2.new(a1.Position.X, a1.Position.Y)

                if u939 then
                    u924 = u924 + (v5 - u939)
                end

                u939 = v5
                clampPan()

                WorldScale.Scale = u922
                World.Position = UDim2.fromOffset(u924.X, u924.Y)
                v5 = math.clamp((u922 - 0.18) / 1.22, 0, 1)
                ZoomFill.Size = UDim2.fromScale(v5, 1)
                ZoomKnob.Position = UDim2.fromScale(v5, 0.5)

                for k2, i in pairs(u951) do
                    NameLabel_3 = i.NameLabel
                    v2 = true

                    if not (u922 >= 0.88) then
                        v2 = u927 == k2
                    end

                    NameLabel_3.Visible = v2
                end

                positionDetailPanel()
            elseif v4 then
                v5 = Vector2.new(a1.Position.X, a1.Position.Y)

                if u939 then
                    u924 = u924 + (v5 - u939)
                end

                u939 = v5
                clampPan()

                WorldScale.Scale = u922
                World.Position = UDim2.fromOffset(u924.X, u924.Y)
                v5 = math.clamp((u922 - 0.18) / 1.22, 0, 1)
                ZoomFill.Size = UDim2.fromScale(v5, 1)
                ZoomKnob.Position = UDim2.fromScale(v5, 0.5)

                for k3, j in pairs(u951) do
                    NameLabel_3 = j.NameLabel
                    v2 = true

                    if not (u922 >= 0.88) then
                        v2 = u927 == k3
                    end

                    NameLabel_3.Visible = v2
                end

                positionDetailPanel()
            end
        end

        return
    end

    v5 = math.clamp((math.clamp((a1.Position.X - ZoomTrack.AbsolutePosition.X) / ZoomTrack.AbsoluteSize.X, 0, 1)) * 1.22 + 0.18, 0.18, 1.4)

    if (math.abs(v5 - u922)) < 0.0001 then
        return
    end

    v7 = Viewport.AbsolutePosition + Viewport.AbsoluteSize * 0.5 - Viewport.AbsolutePosition
    v6 = (v7 - u924) / u922
    u922 = v5
    u924 = v7 - v6 * u922

    clampPan()

    WorldScale.Scale = u922
    World.Position = UDim2.fromOffset(u924.X, u924.Y)
    v7 = math.clamp((u922 - 0.18) / 1.22, 0, 1)
    ZoomFill.Size = UDim2.fromScale(v7, 1)
    ZoomKnob.Position = UDim2.fromScale(v7, 0.5)

    for k4, k5 in pairs(u951) do
        NameLabel = k5.NameLabel
        v3 = true

        if not (u922 >= 0.88) then
            v3 = u927 == k4
        end

        NameLabel.Visible = v3
    end

    positionDetailPanel()
end)

UserInputService.InputEnded:Connect(function(a1)
    -- Line: 1397
    -- upvalues: u937 (ref), u935 (ref), u939 (ref), u941 (ref)
    if a1.UserInputType == Enum.UserInputType.MouseButton1
        or a1.UserInputType == Enum.UserInputType.Touch then
        if a1 == u937 or a1.UserInputType == Enum.UserInputType.MouseButton1 then
            u935 = false
            u937 = nil
            u939 = nil
        end

        u941 = false
    end
end)

UserInputService.TouchPinch:Connect(function(a1, a2, a3, a4)
    -- Line: 1409
    -- upvalues: TreeScreen (val), u943 (ref), u935 (ref), u937 (ref), u939 (ref), u945 (ref), u922 (ref)
    -- upvalues: Viewport (val), u924 (ref), clampPan (val), WorldScale (val), World (val), ZoomFill (val)
    -- upvalues: ZoomKnob (val), u951 (val), u927 (ref), positionDetailPanel (val)
    local NameLabel, v1

    if not TreeScreen.Visible then
        return
    end

    if a4 == Enum.UserInputState.Begin then
        u943 = true
        u935 = false
        u937 = nil
        u939 = nil
        u945 = u922

        return
    end

    if a4 ~= Enum.UserInputState.Change then
        u943 = false
        return
    end

    local v2 = Vector2.new()

    for i, v in ipairs(a1) do
        v2 = v2 + v
    end

    if not (#a1 > 0) then
        return
    end

    v2 = v2 / #a1
    local v3 = math.clamp(u945 * a2, 0.18, 1.4)

    if (math.abs(v3 - u922)) < 0.0001 then
        return
    end

    local v4 = (v2 or Viewport.AbsolutePosition + Viewport.AbsoluteSize * 0.5)
        - Viewport.AbsolutePosition
    local v5 = (v4 - u924) / u922
    u922 = v3
    u924 = v4 - v5 * u922

    clampPan()

    WorldScale.Scale = u922
    World.Position = UDim2.fromOffset(u924.X, u924.Y)
    v4 = math.clamp((u922 - 0.18) / 1.22, 0, 1)
    ZoomFill.Size = UDim2.fromScale(v4, 1)
    ZoomKnob.Position = UDim2.fromScale(v4, 0.5)

    for k, i2 in pairs(u951) do
        NameLabel = i2.NameLabel
        v1 = true

        if not (u922 >= 0.88) then
            v1 = u927 == k
        end

        NameLabel.Visible = v1
    end

    positionDetailPanel()
end)

UserInputService.InputBegan:Connect(function(a1, a2)
    -- Line: 1433
    -- upvalues: TreeScreen (val), ConfirmShade (val), u931 (ref), RespecMenu (val), DetailPanel (val), u929 (ref)
    -- upvalues: u927 (ref), u928 (ref), renderNodes (val), renderGateways (val), Tooltip (val), u922 (ref)
    -- upvalues: Viewport (val), u924 (ref), clampPan (val), WorldScale (val), World (val), ZoomFill (val)
    -- upvalues: ZoomKnob (val), u951 (val), positionDetailPanel (val), fitTree (val)
    local NameLabel, NameLabel_2, v1, v2, v3, v4

    if a2 then
        return
    end

    if a1.KeyCode == Enum.KeyCode.Escape and TreeScreen.Visible then
        if ConfirmShade.Visible then
            ConfirmShade.Visible = false
            u931 = nil

            return
        end

        if RespecMenu.Visible then
            RespecMenu.Visible = false
            return
        end

        if not DetailPanel.Visible then
            TreeScreen.Visible = false
            Tooltip.Visible = false
            RespecMenu.Visible = false
            ConfirmShade.Visible = false

            return
        end

        u929 = nil
        u927 = nil
        u928 = nil
        DetailPanel.Visible = false

        renderNodes()
        renderGateways()

        return
    end

    if not TreeScreen.Visible then
        if TreeScreen.Visible then
            if a1.KeyCode ~= Enum.KeyCode.Minus
                and a1.KeyCode ~= Enum.KeyCode.KeypadMinus then
                if TreeScreen.Visible and a1.KeyCode == Enum.KeyCode.F then
                    fitTree()
                end

                return
            end

            v2 = math.clamp(u922 / 1.18, 0.18, 1.4)

            if (math.abs(v2 - u922)) < 0.0001 then
                return
            end

            v4 = Viewport.AbsolutePosition + Viewport.AbsoluteSize * 0.5
                - Viewport.AbsolutePosition
            v3 = (v4 - u924) / u922
            u922 = v2
            u924 = v4 - v3 * u922

            clampPan()

            WorldScale.Scale = u922
            World.Position = UDim2.fromOffset(u924.X, u924.Y)
            v4 = math.clamp((u922 - 0.18) / 1.22, 0, 1)
            ZoomFill.Size = UDim2.fromScale(v4, 1)
            ZoomKnob.Position = UDim2.fromScale(v4, 0.5)

            for k3, j in pairs(u951) do
                NameLabel_2 = j.NameLabel
                v1 = true

                if not (u922 >= 0.88) then
                    v1 = u927 == k3
                end

                NameLabel_2.Visible = v1
            end

            positionDetailPanel()

            return
        end

        if TreeScreen.Visible and a1.KeyCode == Enum.KeyCode.F then
            fitTree()
        end

        return
    end

    if a1.KeyCode ~= Enum.KeyCode.Equals
        and a1.KeyCode ~= Enum.KeyCode.KeypadPlus then
        if not TreeScreen.Visible then
            if TreeScreen.Visible and a1.KeyCode == Enum.KeyCode.F then
                fitTree()
            end

            return
        end

        if a1.KeyCode ~= Enum.KeyCode.Minus
            and a1.KeyCode ~= Enum.KeyCode.KeypadMinus then
            if TreeScreen.Visible and a1.KeyCode == Enum.KeyCode.F then
                fitTree()
            end

            return
        end

        v2 = math.clamp(u922 / 1.18, 0.18, 1.4)

        if (math.abs(v2 - u922)) < 0.0001 then
            return
        end

        v4 = Viewport.AbsolutePosition + Viewport.AbsoluteSize * 0.5
            - Viewport.AbsolutePosition
        v3 = (v4 - u924) / u922
        u922 = v2
        u924 = v4 - v3 * u922

        clampPan()

        WorldScale.Scale = u922
        World.Position = UDim2.fromOffset(u924.X, u924.Y)
        v4 = math.clamp((u922 - 0.18) / 1.22, 0, 1)
        ZoomFill.Size = UDim2.fromScale(v4, 1)
        ZoomKnob.Position = UDim2.fromScale(v4, 0.5)

        for k, v in pairs(u951) do
            NameLabel_2 = v.NameLabel
            v1 = true

            if not (u922 >= 0.88) then
                v1 = u927 == k
            end

            NameLabel_2.Visible = v1
        end

        positionDetailPanel()

        return
    end

    v2 = math.clamp(u922 * 1.18, 0.18, 1.4)

    if (math.abs(v2 - u922)) < 0.0001 then
        return
    end

    v4 = Viewport.AbsolutePosition + Viewport.AbsoluteSize * 0.5 - Viewport.AbsolutePosition
    v3 = (v4 - u924) / u922
    u922 = v2
    u924 = v4 - v3 * u922

    clampPan()

    WorldScale.Scale = u922
    World.Position = UDim2.fromOffset(u924.X, u924.Y)
    v4 = math.clamp((u922 - 0.18) / 1.22, 0, 1)
    ZoomFill.Size = UDim2.fromScale(v4, 1)
    ZoomKnob.Position = UDim2.fromScale(v4, 0.5)

    for k2, i in pairs(u951) do
        NameLabel = i.NameLabel
        v1 = true

        if not (u922 >= 0.88) then
            v1 = u927 == k2
        end

        NameLabel.Visible = v1
    end

    positionDetailPanel()
end)

v6.OnClientEvent:Connect(function(a1) -- Line: 1462; upvalues: u919 (ref), u947 (ref), u950 (ref)
    if type(a1) == "table" then
        u919 = a1

        if not u947 then
            u950()
        end
    end
end)

;(TreeScreen:GetPropertyChangedSignal("AbsoluteSize")):Connect(updateResponsive)

local v34, v35, v36 = pcall(function() -- Line: 1473; upvalues: u821 (val)
    return u821:InvokeServer("Get")
end)

if not v34 or not v35 or type(v36) ~= "table" then
    u933 = u933 + 1
    local u757 = u933
    Toast.Text = "Melittology data unavailable"
    Toast.TextColor3 = Colors.Available
    Toast.Visible = true

    if Toast.Visible then
        task.delay(
            2.2,
            function() -- Line: 271; upvalues: u933 (ref), u757 (val), Toast (val)
                if u933 == u757 then
                    Toast.Visible = false
                end
            end
        )
    end
else
    u919 = v36
end

updateResponsive()
u950()