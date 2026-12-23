--[decompiled]
-- Script path: game:GetService("StarterGui").BSSAdminPanelGui.AdminPanelController
-- Decompile time: 23.13 ms

task.spawn(function() -- Line: 1
    local Players = game:GetService("Players")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer.UserId ~= 456002458 then
        return
    end

    local OwnerAdminPanelRequest = ReplicatedStorage:WaitForChild("OwnerAdminPanelRequest", 30)

    if not OwnerAdminPanelRequest then
        return
    end

    local v1 = LocalPlayer:WaitForChild("PlayerGui")

    if v1:FindFirstChild("GamepassGiftPanel") then
        return
    end

    local v2 = Color3.fromRGB(26, 28, 36)
    local u36 = Color3.fromRGB(32, 34, 44)
    local u41 = Color3.fromRGB(46, 49, 62)
    local u46 = Color3.fromRGB(255, 190, 45)
    local u51 = Color3.fromRGB(240, 240, 245)
    local u56 = Color3.fromRGB(20, 20, 24)
    local u61 = Color3.fromRGB(158, 255, 174)
    local u66 = Color3.fromRGB(255, 178, 164)

    local function make(a1, a2, a3) -- Line: 21
        local v1 = Instance.new(a1)

        for k, v in pairs(a2) do
            v1[k] = v
        end

        v1.Parent = a3

        return v1
    end

    local function round(a1, a2) -- Line: 27
        local v1 = {CornerRadius = UDim.new(0, a2 or 8)}
        local UICorner = Instance.new("UICorner")

        for k, v in pairs(v1) do
            UICorner[k] = v
        end

        UICorner.Parent = a1
    end

    local function addButton(a1, a2, a3, a4, a5) -- Line: 30; upvalues: u51 (val)
        local v1 = {
            TextSize = 14,
            BorderSizePixel = 0,
            Text = a2,
            Position = a3,
            Size = a4,
            BackgroundColor3 = a5,
            TextColor3 = u51,
            Font = Enum.Font.GothamBold,
        }
        local v2 = Instance.new("TextButton")

        for k, v in pairs(v1) do
            v2[k] = v
        end

        v2.Parent = a1
        v1 = {CornerRadius = UDim.new(0, 8)}
        local UICorner = Instance.new("UICorner")

        for k2, i in pairs(v1) do
            UICorner[k2] = i
        end

        UICorner.Parent = v2

        return v2
    end

    local function addLabel(a1, a2, a3, a4, a5, a6) -- Line: 35; upvalues: u51 (val)
        local v1 = {
            BackgroundTransparency = 1,
            Text = a2,
            Position = a3,
            Size = a4,
            TextColor3 = u51,
            Font = a6 or Enum.Font.Gotham,
            TextSize = a5 or 14,
            TextXAlignment = Enum.TextXAlignment.Left,
        }
        local v2 = Instance.new("TextLabel")

        for k, v in pairs(v1) do
            v2[k] = v
        end

        v2.Parent = a1

        return v2
    end

    local function addList(a1, a2, a3) -- Line: 38; upvalues: u36 (val)
        local v1 = {
            BorderSizePixel = 0,
            ScrollBarThickness = 4,
            Position = a2,
            Size = a3,
            BackgroundColor3 = u36,
            CanvasSize = UDim2.new(),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
        }
        local v2 = Instance.new("ScrollingFrame")

        for k, v in pairs(v1) do
            v2[k] = v
        end

        v2.Parent = a1
        v1 = {CornerRadius = UDim.new(0, 8)}
        local UICorner = Instance.new("UICorner")

        for k2, i in pairs(v1) do
            UICorner[k2] = i
        end

        UICorner.Parent = v2
        v1 = {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}
        local UIListLayout = Instance.new("UIListLayout")

        for k3, j in pairs(v1) do
            UIListLayout[k3] = j
        end

        UIListLayout.Parent = v2
        v1 = {
            PaddingTop = UDim.new(0, 4),
            PaddingBottom = UDim.new(0, 4),
            PaddingLeft = UDim.new(0, 4),
            PaddingRight = UDim.new(0, 4),
        }
        local UIPadding = Instance.new("UIPadding")

        for k4, k5 in pairs(v1) do
            UIPadding[k4] = k5
        end

        UIPadding.Parent = v2

        return v2
    end

    local function addRow(a1, a2, a3, a4) -- Line: 45; upvalues: addButton (val), u41 (val)
        local v1 = addButton(a1, a2, UDim2.new(), UDim2.new(1, 0, 0, a4), u41)
        v1.LayoutOrder = a3
        v1.TextXAlignment = Enum.TextXAlignment.Left
        v1.TextTruncate = Enum.TextTruncate.AtEnd
        local v2 = {PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8)}
        local UIPadding = Instance.new("UIPadding")

        for k, v in pairs(v2) do
            UIPadding[k] = v
        end

        UIPadding.Parent = v1

        return v1
    end

    local v3 = {
        Name = "GamepassGiftPanel",
        ResetOnSpawn = false,
        DisplayOrder = 60,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    }
    local v4 = Instance.new("ScreenGui")

    for k, v in pairs(v3) do
        v4[k] = v
    end

    v4.Parent = v1
    v1 = addButton(v4, "Gamepass Gifts", UDim2.new(0, 12, 1, -56), UDim2.new(0, 140, 0, 38), u46)
    v1.TextColor3 = u56
    local v5 = {
        Name = "Panel",
        BorderSizePixel = 0,
        Visible = false,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(0, 380, 0, 480),
        BackgroundColor3 = v2,
    }
    local u135 = Instance.new("Frame")

    for k2, i in pairs(v5) do
        u135[k2] = i
    end

    u135.Parent = v4
    v5 = {CornerRadius = UDim.new(0, 12)}
    v4 = Instance.new("UICorner")

    for k3, j in pairs(v5) do
        v4[k3] = j
    end

    v4.Parent = u135
    v2 = Instance.new("UIStroke")

    for k4, k5 in pairs({Thickness = 1.5, Color = u46}) do
        v2[k4] = k5
    end

    v2.Parent = u135
    local u197 = Instance.new("UIScale")

    for k6, n in pairs({}) do
        u197[k6] = n
    end

    u197.Parent = u135
    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        u197.Scale = math.clamp(math.min(CurrentCamera.ViewportSize.X / 420, CurrentCamera.ViewportSize.Y / 520), 0.5, 1)
    end

    if workspace.CurrentCamera then
        (workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(function()
            -- Line: 62
            -- upvalues: u197 (val)
            local CurrentCamera = workspace.CurrentCamera

            if CurrentCamera then
                u197.Scale = math.clamp(math.min(CurrentCamera.ViewportSize.X / 420, CurrentCamera.ViewportSize.Y / 520), 0.5, 1)
            end
        end)
    end

    addLabel(u135, "Gamepass Gifts", UDim2.new(0, 16, 0, 8), UDim2.new(1, -70, 0, 30), 20, Enum.Font.GothamBold)

    local v6 = addButton(u135, "X", UDim2.new(1, -48, 0, 8), UDim2.new(0, 32, 0, 30), Color3.fromRGB(150, 60, 60))
    addLabel(u135, "Player (in this server)", UDim2.new(0, 16, 0, 46), UDim2.new(1, -32, 0, 20), 13, Enum.Font.GothamMedium)

    local u322 = addList(u135, UDim2.new(0, 16, 0, 68), UDim2.new(1, -32, 0, 110))
    addLabel(u135, "Gamepass", UDim2.new(0, 16, 0, 184), UDim2.new(1, -32, 0, 20), 13, Enum.Font.GothamMedium)

    local u355 = addList(u135, UDim2.new(0, 16, 0, 206), UDim2.new(1, -32, 0, 150))
    local v7 = {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 16, 0, 366),
        Size = UDim2.new(1, -32, 0, 36),
    }
    local v8 = Instance.new("Frame")

    for k7, m in pairs(v7) do
        v8[k7] = m
    end

    v8.Parent = u135
    v7 = addButton(v8, "Give", UDim2.new(0, 0, 0, 0), UDim2.new(0.32, 0, 1, 0), Color3.fromRGB(46, 150, 80))
    local v9 = addButton(v8, "Remove gift", UDim2.new(0.34, 0, 0, 0), UDim2.new(0.32, 0, 1, 0), Color3.fromRGB(160, 60, 60))
    local v10 = addButton(v8, "Give ALL", UDim2.new(0.68, 0, 0, 0), UDim2.new(0.32, 0, 1, 0), Color3.fromRGB(60, 100, 180))
    local u469 = addLabel(u135, "Pick a player and a gamepass.", UDim2.new(0, 16, 0, 410), UDim2.new(1, -32, 0, 60), 13)
    u469.TextWrapped = true
    u469.TextYAlignment = Enum.TextYAlignment.Top

    local function setStatus(a1, a2) -- Line: 88; upvalues: u469 (val), u51 (val), u61 (val), u66 (val)
        u469.Text = tostring(a1)

        if a2 == nil then
            u469.TextColor3 = u51
            return
        end

        u469.TextColor3 = a2 and u61 or u66
    end

    local function call(a1, a2) -- Line: 92; upvalues: OwnerAdminPanelRequest (val)
        local success, err = pcall(function()
            -- Line: 93
            -- upvalues: OwnerAdminPanelRequest (upval), a1 (val), a2 (val)
            return OwnerAdminPanelRequest:InvokeServer(a1, a2)
        end)

        if success and type(err) == "table" then
            return err
        end

        return nil, "Request failed."
    end

    local u478 = nil
    local u479 = nil
    local u480 = {}
    local u481 = {}
    local u482 = {}
    local u483 = {}
    local u484 = {}
    local u485 = false

    local function paintPasses()
        -- Line: 109
        -- upvalues: u480 (ref), u481 (ref), u484 (ref), u483 (ref), u479 (ref), u46 (val), u41 (val), u56 (val)
        -- upvalues: u51 (val)
        local v1, v2

        for i, v in ipairs(u480) do
            v1 = u481[v.Name]

            if v1 then
                v2 = ""

                if u484[v.Name] then
                    v2 = "   [gifted]"
                elseif u483[v.Name] then
                    v2 = "   [owned]"
                end

                v1.Text = (tostring(v.DisplayName)) .. v2
                v1.BackgroundColor3 = u479 == v.Name and u46 or u41
                v1.TextColor3 = v2 and u56 or u51
            end
        end
    end

    local function paintPlayers()
        -- Line: 122
        -- upvalues: u482 (ref), u478 (ref), u46 (val), u41 (val), u56 (val), u51 (val)
        local v1, v2

        for k, v in pairs(u482) do
            v2 = u478 == k and u46 or u41
            v.BackgroundColor3 = v2
            v.TextColor3 = v1 and u56 or u51
        end
    end

    local function refreshOwnership()
        -- Line: 129
        -- upvalues: u483 (ref), u484 (ref), u478 (ref), OwnerAdminPanelRequest (val), paintPasses (val)
        u483 = {}
        u484 = {}

        if u478 then
            local u3 = {}
            u3.Target = tostring(u478)
            local u7 = "GetGamePasses"
            local success, err = pcall(function()
                -- Line: 93
                -- upvalues: OwnerAdminPanelRequest (upval), u7 (val), u3 (val)
                return OwnerAdminPanelRequest:InvokeServer(u7, u3)
            end)
            local v1 = if not success then nil else if type(err) == "table" then err else nil

            if v1 and v1.Ok and type(v1.Data) == "table" then
                u483 = v1.Data.Owned or {}
                u484 = v1.Data.Gifted or {}
            end
        end

        paintPasses()
    end

    local function loadPasses()
        -- Line: 141
        -- upvalues: OwnerAdminPanelRequest (val), u469 (val), u66 (val), u480 (ref), u481 (ref), addRow (val)
        -- upvalues: u355 (val), u479 (ref), paintPasses (val)
        local v1, v2
        local u0 = {Target = ""}
        local u1 = "GetGamePasses"
        local success, err = pcall(function()
            -- Line: 93
            -- upvalues: OwnerAdminPanelRequest (upval), u1 (val), u0 (val)
            return OwnerAdminPanelRequest:InvokeServer(u1, u0)
        end)

        if not success then
            v1 = nil
            v2 = "Request failed."
        elseif type(err) == "table" then
            v1 = err
            v2 = nil
        else
            v1 = nil
            v2 = "Request failed."
        end

        if v1
            and v1.Ok
            and type(v1.Data) == "table"
            and type(v1.Data.Passes) == "table" then
            u480 = v1.Data.Passes

            for k, v in pairs(u481) do
                v:Destroy()
            end

            u481 = {}

            for i, i2 in ipairs(u480) do
                v2 = addRow(u355, tostring(i2.DisplayName), i, 30)
                v2.Activated:Connect(function() -- Line: 152; upvalues: u479 (upval), i2 (val), paintPasses (upval)
                    u479 = i2.Name
                    paintPasses()
                end)

                u481[i2.Name] = v2
            end

            paintPasses()

            return
        end

        u469.Text = tostring(v1 and v1.Message or v2 or "Could not load gamepasses.")
        u469.TextColor3 = u66
    end

    local function rebuildPlayers()
        -- Line: 160
        -- upvalues: u482 (ref), Players (val), u478 (ref), addRow (val), u322 (val), paintPlayers (val)
        -- upvalues: refreshOwnership (val)
        local v1

        for k, v in pairs(u482) do
            v:Destroy()
        end

        u482 = {}
        local Players_2 = Players:GetPlayers()

        table.sort(
            Players_2,
            function(a1, a2) -- Line: 164
                return (a1.Name:lower()) < a2.Name:lower()
            end
        )

        local v2 = false

        for i, i2 in ipairs(Players_2) do
            if i2.UserId == u478 then
                v2 = true
            end

            v1 = addRow(u322, i2.DisplayName .. " (@" .. i2.Name .. ")", i, 28)
            v1.Activated:Connect(function()
                -- Line: 169
                -- upvalues: u478 (upval), i2 (val), paintPlayers (upval), refreshOwnership (upval)
                u478 = i2.UserId
                paintPlayers()
                refreshOwnership()
            end)

            u482[i2.UserId] = v1
        end

        if not v2 then
            u478 = nil
        end

        paintPlayers()
    end

    local function act(a1, a2)
        -- Line: 180
        -- upvalues: u485 (ref), u478 (ref), u469 (val), u66 (val), u51 (val), OwnerAdminPanelRequest (val), u61 (val)
        -- upvalues: refreshOwnership (val)
        local v1, v2

        if u485 then
            return
        end

        if not u478 then
            u469.Text = tostring("Select a player first.")
            u469.TextColor3 = u66

            return
        end

        if a2 == nil then
            u469.Text = tostring("Select a gamepass first.")
            u469.TextColor3 = u66

            return
        end

        u485 = true
        u469.Text = tostring("Working...")
        u469.TextColor3 = u51
        local u23 = {}
        u23.Target = tostring(u478)
        u23.Option = a2
        local success, err = pcall(function()
            -- Line: 93
            -- upvalues: OwnerAdminPanelRequest (upval), a1 (val), u23 (val)
            return OwnerAdminPanelRequest:InvokeServer(a1, u23)
        end)

        if not success then
            v1 = nil
            v2 = "Request failed."
        elseif type(err) == "table" then
            v1 = err
            v2 = nil
        else
            v1 = nil
            v2 = "Request failed."
        end

        u485 = false

        if not v1 then
            u469.Text = tostring(v2)
            u469.TextColor3 = u66
        else
            local Message = v1.Message
            local Ok = v1.Ok
            u469.Text = tostring(Message)

            if Ok ~= nil then
                u469.TextColor3 = Ok and u61 or u66
            else
                u469.TextColor3 = u51
            end
        end

        refreshOwnership()
    end

    v7.Activated:Connect(function() -- Line: 191; upvalues: act (val), u479 (ref)
        act("GiveGamePass", u479)
    end)

    v9.Activated:Connect(function() -- Line: 192; upvalues: act (val), u479 (ref)
        act("RemoveGamePass", u479)
    end)

    v10.Activated:Connect(function() -- Line: 193; upvalues: act (val)
        act("GiveGamePass", "All")
    end)

    v6.Activated:Connect(function() -- Line: 194; upvalues: u135 (val)
        u135.Visible = false
    end)

    v1.Activated:Connect(function()
        -- Line: 195
        -- upvalues: u135 (val), rebuildPlayers (val), u480 (ref), loadPasses (val), refreshOwnership (val)
        u135.Visible = not u135.Visible

        if u135.Visible then
            rebuildPlayers()

            if #u480 == 0 then
                loadPasses()
            end

            refreshOwnership()
        end
    end)

    Players.PlayerAdded:Connect(function() -- Line: 203; upvalues: u135 (val), rebuildPlayers (val)
        if u135.Visible then
            rebuildPlayers()
        end
    end)

    Players.PlayerRemoving:Connect(function() -- Line: 204; upvalues: u135 (val), rebuildPlayers (val)
        task.defer(function() -- Line: 205; upvalues: u135 (upval), rebuildPlayers (upval)
            if u135.Visible then
                rebuildPlayers()
            end
        end)
    end)
end)

local Parent = script.Parent
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local AdminPanel = Parent.AdminPanel
local Shade = Parent.Shade
local OpenAdminButton = Parent:FindFirstChild("OpenAdminButton")
local Pages = AdminPanel.Content.Pages
local Navigation = AdminPanel.Sidebar.Navigation
local Theme = Parent.Theme
local OwnerAdminPanelRequest = (game:GetService("ReplicatedStorage")):WaitForChild("OwnerAdminPanelRequest")
local ActionModal = AdminPanel:WaitForChild("ActionModal")
local u45 = "Dashboard"
local u804 = "Vicious"
local u806 = 0
local u809 = nil
local u812 = nil

if LocalPlayer.UserId ~= (AdminPanel:GetAttribute("OwnerUserId") or 3348710595) then
    Parent.Enabled = false
    return
end

local function color(a1) -- Line: 228; upvalues: Theme (val)
    local v1 = Theme:FindFirstChild(a1)
    return v1 and v1.Value or Color3.new(1, 1, 1)
end

local function applyTheme() -- Line: 232; upvalues: Parent (val), Theme (val)
    local Attribute, Attribute_2, Attribute_3, Value, Value_2, Value_3, v1

    for i, v in ipairs(Parent:GetDescendants()) do
        Attribute = v:GetAttribute("ThemeBackground")

        if Attribute and v:IsA("GuiObject") then
            v1 = Theme:FindFirstChild(Attribute)
            Value = v1 and v1.Value or Color3.new(1, 1, 1)
            v.BackgroundColor3 = Value
        end

        Attribute_2 = v:GetAttribute("ThemeText")

        if Attribute_2 then
            if v:IsA("TextLabel") or v:IsA("TextButton") or v:IsA("TextBox") then
                v1 = Theme:FindFirstChild(Attribute_2)
                Value_2 = v1 and v1.Value or Color3.new(1, 1, 1)
                v.TextColor3 = Value_2
            end
        end

        Attribute_3 = v:GetAttribute("ThemeStroke")

        if Attribute_3 and v:IsA("UIStroke") then
            v1 = Theme:FindFirstChild(Attribute_3)
            Value_3 = v1 and v1.Value or Color3.new(1, 1, 1)
            v.Color = Value_3
        end
    end
end

local function toast(a1, a2) -- Line: 242; upvalues: u806 (ref), AdminPanel (val), Theme (val), TweenService (val)
    local Input, Value
    u806 = u806 + 1
    local u4 = u806
    local Toast = AdminPanel.Toast
    Toast.Message.Text = a1

    if not a2 then
        Input = Theme:FindFirstChild("Input")
        Value = Input and Input.Value or Color3.new(1, 1, 1)
    else
        local Danger = Theme:FindFirstChild("Danger")
        Value = Danger and Danger.Value or Color3.new(1, 1, 1)

        if not Value then
            Input = Theme:FindFirstChild("Input")
            Value = Input and Input.Value or Color3.new(1, 1, 1)
        end
    end

    Toast.BackgroundColor3 = Value
    Toast.Visible = true
    Toast.BackgroundTransparency = 0
    Toast.Message.TextTransparency = 0

    task.delay(
        2.2,
        function() -- Line: 251; upvalues: u4 (val), u806 (upval), TweenService (upval), Toast (val)
            if u4 ~= u806 then
                return
            end

            TweenService:Create(
                Toast,
                TweenInfo.new(0.18),
                {BackgroundTransparency = 1}
            ):Play()

            local v1 = TweenService:Create(
                Toast.Message,
                TweenInfo.new(0.18),
                {TextTransparency = 1}
            )
            v1:Play()
            v1.Completed:Wait()

            if u4 == u806 then
                Toast.Visible = false
            end
        end
    )
end

local function visible(a1) -- Line: 260; upvalues: AdminPanel (val), Shade (val), OpenAdminButton (val)
    AdminPanel.Visible = a1
    Shade.Visible = a1 and AdminPanel:GetAttribute("BackgroundShade") ~= false

    if OpenAdminButton then
        OpenAdminButton.Visible = not a1
    end
end

local function page(a1)
    -- Line: 265
    -- upvalues: Pages (val), u45 (ref), AdminPanel (val), Navigation (val), Theme (val)
    local Value, v1, v2

    if not Pages:FindFirstChild(a1) then
        return
    end

    u45 = a1
    AdminPanel:SetAttribute("SelectedPage", a1)

    local v3 = a1

    for i, v in ipairs(Pages:GetChildren()) do
        if v:IsA("GuiObject") then
            v1 = v.Name == v3
            v.Visible = v1
        end
    end

    for i2, i3 in ipairs(Navigation:GetChildren()) do
        if i3:IsA("TextButton") then
            v2 = if not (i3:GetAttribute("Page") == v3) then "Secondary" else "Primary"
            i3:SetAttribute("ThemeBackground", v2)

            v1 = Theme:FindFirstChild(v2)
            Value = v1 and v1.Value or Color3.new(1, 1, 1)
            i3.BackgroundColor3 = Value
        end
    end
end

local function eventPreview() -- Line: 281; upvalues: Pages (val), u804 (ref)
    local EventBuilder = Pages.GlobalEvents.EventBuilder
    local Text = not (EventBuilder.SpeakerInput.Text == "")
        and EventBuilder.SpeakerInput.Text
        or EventBuilder.SpeakerInput.PlaceholderText
    local Text_2 = EventBuilder.AnnouncementInput.Text

    if Text_2 == "" then
        local v1 = not (EventBuilder.FieldInput.Text == "")
            and " in " .. EventBuilder.FieldInput.Text
            or ""
        Text_2 = "has summoned a " .. u804 .. " event" .. v1 .. " in every server!"
    end

    EventBuilder.PreviewText.Text = Text .. ": " .. Text_2
end

local function chooseEvent(a1)
    -- Line: 291
    -- upvalues: u804 (ref), AdminPanel (val), Pages (val), Theme (val), eventPreview (val)
    local Value, v1, v2
    u804 = a1

    AdminPanel:SetAttribute("SelectedEvent", a1)

    for i, v in ipairs(Pages.GlobalEvents.EventBuilder.EventButtons:GetChildren()) do
        if v:IsA("TextButton") then
            v2 = if not (v:GetAttribute("EventType") == a1) then "Secondary" else "Primary"
            v:SetAttribute("ThemeBackground", v2)

            v1 = Theme:FindFirstChild(v2)
            Value = v1 and v1.Value or Color3.new(1, 1, 1)
            v.BackgroundColor3 = Value
        end
    end

    eventPreview()
end

local function messagePreview() -- Line: 304; upvalues: Pages (val)
    local MessageComposer = Pages.GlobalMessages.MessageComposer
    local MessageInput = MessageComposer.MessageInput
    local v1 = MessageInput:GetAttribute("MaxCharacters") or 180

    if v1 < #MessageInput.Text then
        MessageInput.Text = MessageInput.Text:sub(1, v1)
    end

    MessageComposer.CharacterCount.Text = string.format("%d / %d", #MessageInput.Text, v1)
    Pages.GlobalMessages.RedBoxPreview.PreviewMessage.Text = not (MessageInput.Text == "")
        and MessageInput.Text
        or "Your message will appear here."
end

local u65 = {}
u65.Blue = {
    Primary = Color3.fromRGB(50, 131, 255),
    Header = Color3.fromRGB(24, 72, 150),
    Surface = Color3.fromRGB(31, 91, 190),
    Card = Color3.fromRGB(39, 105, 211),
    Input = Color3.fromRGB(16, 52, 110),
    Secondary = Color3.fromRGB(27, 79, 164),
    Stroke = Color3.fromRGB(88, 159, 255),
}
u65.Purple = {
    Primary = Color3.fromRGB(142, 94, 255),
    Header = Color3.fromRGB(67, 40, 133),
    Surface = Color3.fromRGB(83, 50, 158),
    Card = Color3.fromRGB(104, 66, 194),
    Input = Color3.fromRGB(43, 27, 86),
    Secondary = Color3.fromRGB(74, 45, 142),
    Stroke = Color3.fromRGB(178, 142, 255),
}
u65.Gold = {
    Primary = Color3.fromRGB(235, 174, 42),
    Header = Color3.fromRGB(119, 75, 16),
    Surface = Color3.fromRGB(147, 96, 24),
    Card = Color3.fromRGB(179, 122, 31),
    Input = Color3.fromRGB(77, 48, 12),
    Secondary = Color3.fromRGB(129, 82, 18),
    Stroke = Color3.fromRGB(255, 210, 91),
}
u65.Night = {
    Primary = Color3.fromRGB(67, 139, 224),
    Header = Color3.fromRGB(19, 27, 45),
    Surface = Color3.fromRGB(27, 38, 62),
    Card = Color3.fromRGB(37, 51, 80),
    Input = Color3.fromRGB(13, 20, 34),
    Secondary = Color3.fromRGB(29, 43, 70),
    Stroke = Color3.fromRGB(79, 133, 197),
}

local function preset(a1)
    -- Line: 318
    -- upvalues: u65 (val), Theme (val), applyTheme (val), page (val), u45 (ref), chooseEvent (val), u804 (ref)
    -- upvalues: u806 (ref), AdminPanel (val), TweenService (val)
    local _pairs = pairs
    local Blue = u65[a1] or u65.Blue

    for k, v in _pairs(Blue) do
        if Theme:FindFirstChild(k) then
            Theme[k].Value = v
        end
    end

    applyTheme()
    page(u45)
    chooseEvent(u804)

    local v1 = a1 .. " theme applied."
    u806 = u806 + 1
    local u32 = u806
    local Toast = AdminPanel.Toast
    Toast.Message.Text = v1
    local Input = Theme:FindFirstChild("Input")
    Toast.BackgroundColor3 = Input and Input.Value or Color3.new(1, 1, 1)
    Toast.Visible = true
    Toast.BackgroundTransparency = 0
    Toast.Message.TextTransparency = 0

    task.delay(
        2.2,
        function() -- Line: 251; upvalues: u32 (val), u806 (upval), TweenService (upval), Toast (val)
            if u32 ~= u806 then
                return
            end

            TweenService:Create(
                Toast,
                TweenInfo.new(0.18),
                {BackgroundTransparency = 1}
            ):Play()

            local v1 = TweenService:Create(
                Toast.Message,
                TweenInfo.new(0.18),
                {TextTransparency = 1}
            )
            v1:Play()
            v1.Completed:Wait()

            if u32 == u806 then
                Toast.Visible = false
            end
        end
    )
end

local function hover(a1) -- Line: 327; upvalues: TweenService (val)
    a1.MouseEnter:Connect(function() -- Line: 328; upvalues: TweenService (upval), a1 (val)
        TweenService:Create(
            a1,
            TweenInfo.new(0.1),
            {BackgroundTransparency = 0.12}
        ):Play()
    end)

    a1.MouseLeave:Connect(function() -- Line: 329; upvalues: TweenService (upval), a1 (val)
        TweenService:Create(
            a1,
            TweenInfo.new(0.1),
            {BackgroundTransparency = 0}
        ):Play()
    end)
end

for i, v in ipairs(Navigation:GetChildren()) do
    if v:IsA("TextButton") then
        v.Activated:Connect(function() -- Line: 332; upvalues: page (val), v (val)
            page(v:GetAttribute("Page"))
        end)
    end
end

for i2, i3 in ipairs(Pages.GlobalEvents.EventBuilder.EventButtons:GetChildren()) do
    if i3:IsA("TextButton") then
        i3.Activated:Connect(function() -- Line: 335; upvalues: chooseEvent (val), i3 (val)
            chooseEvent(i3:GetAttribute("EventType"))
        end)
    end
end

for i4, j in ipairs(Parent:GetDescendants()) do
    if j:IsA("TextButton") then
        hover(j)

        local Attribute_2 = j:GetAttribute("OpenPage")

        if Attribute_2 then
            j.Activated:Connect(function() -- Line: 341; upvalues: page (val), Attribute_2 (val)
                page(Attribute_2)
            end)
        end

        local Attribute_3 = j:GetAttribute("UnwiredAction")

        if Attribute_3 then
            j.Activated:Connect(function()
                -- Line: 343
                -- upvalues: Attribute_3 (val), u806 (ref), AdminPanel (val), Theme (val), TweenService (val)
                local v1 = Attribute_3 .. " is UI-only for now."
                u806 = u806 + 1
                local u5 = u806
                local Toast = AdminPanel.Toast
                Toast.Message.Text = v1
                local Danger = Theme:FindFirstChild("Danger")
                local Value = Danger and Danger.Value or Color3.new(1, 1, 1)

                if not Value then
                    local Input = Theme:FindFirstChild("Input")
                    Value = Input and Input.Value or Color3.new(1, 1, 1)
                end

                Toast.BackgroundColor3 = Value
                Toast.Visible = true
                Toast.BackgroundTransparency = 0
                Toast.Message.TextTransparency = 0

                task.delay(
                    2.2,
                    function() -- Line: 251; upvalues: u5 (val), u806 (upval), TweenService (upval), Toast (val)
                        if u5 ~= u806 then
                            return
                        end

                        TweenService:Create(
                            Toast,
                            TweenInfo.new(0.18),
                            {BackgroundTransparency = 1}
                        ):Play()

                        local v1 = TweenService:Create(
                            Toast.Message,
                            TweenInfo.new(0.18),
                            {TextTransparency = 1}
                        )
                        v1:Play()
                        v1.Completed:Wait()

                        if u5 == u806 then
                            Toast.Visible = false
                        end
                    end
                )
            end)
        end

        local Attribute_4 = j:GetAttribute("ThemePreset")

        if Attribute_4 then
            j.Activated:Connect(function() -- Line: 345; upvalues: preset (val), Attribute_4 (val)
                preset(Attribute_4)
            end)
        end
    end
end

local EventBuilder = Pages.GlobalEvents.EventBuilder

for i5, k in ipairs({
    EventBuilder.FieldInput,
    EventBuilder.LevelInput,
    EventBuilder.SpeakerInput,
    EventBuilder.AnnouncementInput,
}) do
    (k:GetPropertyChangedSignal("Text")):Connect(eventPreview)
end

EventBuilder.PreviewButton.Activated:Connect(function()
    -- Line: 352
    -- upvalues: eventPreview (val), u806 (ref), AdminPanel (val), Theme (val), TweenService (val)
    eventPreview()

    u806 = u806 + 1
    local u4 = u806
    local Toast = AdminPanel.Toast
    Toast.Message.Text = "Event preview updated."
    local Input = Theme:FindFirstChild("Input")
    Toast.BackgroundColor3 = Input and Input.Value or Color3.new(1, 1, 1)
    Toast.Visible = true
    Toast.BackgroundTransparency = 0
    Toast.Message.TextTransparency = 0

    task.delay(
        2.2,
        function() -- Line: 251; upvalues: u4 (val), u806 (upval), TweenService (upval), Toast (val)
            if u4 ~= u806 then
                return
            end

            TweenService:Create(
                Toast,
                TweenInfo.new(0.18),
                {BackgroundTransparency = 1}
            ):Play()

            local v1 = TweenService:Create(
                Toast.Message,
                TweenInfo.new(0.18),
                {TextTransparency = 1}
            )
            v1:Play()
            v1.Completed:Wait()

            if u4 == u806 then
                Toast.Visible = false
            end
        end
    )
end)

EventBuilder.GiftedToggle.Activated:Connect(function() -- Line: 353; upvalues: EventBuilder (val), Theme (val)
    local v1 = not EventBuilder.GiftedToggle:GetAttribute("ToggleState")
    EventBuilder.GiftedToggle:SetAttribute("ToggleState", v1)

    local v2 = if not v1 then "GIFTED: OFF" else "GIFTED: ON"
    EventBuilder.GiftedToggle.Text = v2
    local GiftedToggle_2 = EventBuilder.GiftedToggle
    local v3 = Theme:FindFirstChild(if not v1 then "Secondary" else "Primary")
    GiftedToggle_2.BackgroundColor3 = v3 and v3.Value or Color3.new(1, 1, 1)
end)

local MessageComposer = Pages.GlobalMessages.MessageComposer
;(MessageComposer.MessageInput:GetPropertyChangedSignal("Text")):Connect(messagePreview)

MessageComposer.ChatToggle.Activated:Connect(function() -- Line: 361; upvalues: MessageComposer (val), Theme (val)
    local v1 = not MessageComposer.ChatToggle:GetAttribute("ToggleState")
    MessageComposer.ChatToggle:SetAttribute("ToggleState", v1)

    local v2 = if not v1 then "CHAT ECHO: OFF" else "CHAT ECHO: ON"
    MessageComposer.ChatToggle.Text = v2
    local ChatToggle_2 = MessageComposer.ChatToggle
    local v3 = Theme:FindFirstChild(if not v1 then "Secondary" else "Primary")
    ChatToggle_2.BackgroundColor3 = v3 and v3.Value or Color3.new(1, 1, 1)
end)

MessageComposer.ClearButton.Activated:Connect(function()
    -- Line: 367
    -- upvalues: MessageComposer (val), messagePreview (val)
    MessageComposer.MessageInput.Text = ""
    messagePreview()
end)

local BehaviorSettings = Pages.Settings.BehaviorSettings

local function toggle(a1, a2, a3) -- Line: 369; upvalues: AdminPanel (val), Theme (val), Shade (val)
    a1.Activated:Connect(function()
        -- Line: 370
        -- upvalues: AdminPanel (upval), a2 (val), a1 (val), a3 (val), Theme (upval), Shade (upval)
        local v1 = not AdminPanel:GetAttribute(a2)
        AdminPanel:SetAttribute(a2, v1)
        a1:SetAttribute("ToggleState", v1)

        a1.Text = a3 .. (if not v1 then "OFF" else "ON")
        local v2 = a1
        local v3 = Theme:FindFirstChild(if not v1 then "Secondary" else "Primary")
        v2.BackgroundColor3 = v3 and v3.Value or Color3.new(1, 1, 1)

        if a2 == "BackgroundShade" then
            Shade.Visible = AdminPanel.Visible and v1
            return
        end

        if a2 == "CompactMode" then
            v2 = AdminPanel
            local v4 = v1 and UDim2.fromOffset(820, 520) or UDim2.fromOffset(920, 580)
            v2.Size = v4
        end
    end)
end

local CompactToggle = BehaviorSettings.CompactToggle
local Activated_5 = CompactToggle.Activated
local u327 = "CompactMode"
local u328 = "COMPACT MODE: "

Activated_5:Connect(function()
    -- Line: 370
    -- upvalues: AdminPanel (val), u327 (val), CompactToggle (val), u328 (val), Theme (val), Shade (val)
    local v1 = not AdminPanel:GetAttribute(u327)
    AdminPanel:SetAttribute(u327, v1)
    CompactToggle:SetAttribute("ToggleState", v1)

    CompactToggle.Text = u328 .. (if not v1 then "OFF" else "ON")
    local v2 = Theme:FindFirstChild(if not v1 then "Secondary" else "Primary")
    CompactToggle.BackgroundColor3 = v2 and v2.Value or Color3.new(1, 1, 1)

    if u327 == "BackgroundShade" then
        Shade.Visible = AdminPanel.Visible and v1
        return
    end

    if u327 == "CompactMode" then
        local v3 = v1 and UDim2.fromOffset(820, 520) or UDim2.fromOffset(920, 580)
        AdminPanel.Size = v3
    end
end)

local ShadeToggle = BehaviorSettings.ShadeToggle
local Activated_6 = ShadeToggle.Activated
local u335 = "BackgroundShade"
local u336 = "BACKGROUND SHADE: "

Activated_6:Connect(function()
    -- Line: 370
    -- upvalues: AdminPanel (val), u335 (val), ShadeToggle (val), u336 (val), Theme (val), Shade (val)
    local v1 = not AdminPanel:GetAttribute(u335)
    AdminPanel:SetAttribute(u335, v1)
    ShadeToggle:SetAttribute("ToggleState", v1)

    ShadeToggle.Text = u336 .. (if not v1 then "OFF" else "ON")
    local v2 = Theme:FindFirstChild(if not v1 then "Secondary" else "Primary")
    ShadeToggle.BackgroundColor3 = v2 and v2.Value or Color3.new(1, 1, 1)

    if u335 == "BackgroundShade" then
        Shade.Visible = AdminPanel.Visible and v1
        return
    end

    if u335 == "CompactMode" then
        local v3 = v1 and UDim2.fromOffset(820, 520) or UDim2.fromOffset(920, 580)
        AdminPanel.Size = v3
    end
end)

local ConfirmToggle = BehaviorSettings.ConfirmToggle
local Activated_7 = ConfirmToggle.Activated
local u343 = "ConfirmActions"
local u344 = "CONFIRM ACTIONS: "

Activated_7:Connect(function()
    -- Line: 370
    -- upvalues: AdminPanel (val), u343 (val), ConfirmToggle (val), u344 (val), Theme (val), Shade (val)
    local v1 = not AdminPanel:GetAttribute(u343)
    AdminPanel:SetAttribute(u343, v1)
    ConfirmToggle:SetAttribute("ToggleState", v1)

    ConfirmToggle.Text = u344 .. (if not v1 then "OFF" else "ON")
    local v2 = Theme:FindFirstChild(if not v1 then "Secondary" else "Primary")
    ConfirmToggle.BackgroundColor3 = v2 and v2.Value or Color3.new(1, 1, 1)

    if u343 == "BackgroundShade" then
        Shade.Visible = AdminPanel.Visible and v1
        return
    end

    if u343 == "CompactMode" then
        local v3 = v1 and UDim2.fromOffset(820, 520) or UDim2.fromOffset(920, 580)
        AdminPanel.Size = v3
    end
end)

BehaviorSettings.ResetPosition.Activated:Connect(function()
    -- Line: 386
    -- upvalues: AdminPanel (val), u806 (ref), Theme (val), TweenService (val)
    AdminPanel.Position = UDim2.fromScale(0.5, 0.5)
    u806 = u806 + 1
    local u7 = u806
    local Toast = AdminPanel.Toast
    Toast.Message.Text = "Window position reset."
    local Input = Theme:FindFirstChild("Input")
    Toast.BackgroundColor3 = Input and Input.Value or Color3.new(1, 1, 1)
    Toast.Visible = true
    Toast.BackgroundTransparency = 0
    Toast.Message.TextTransparency = 0

    task.delay(
        2.2,
        function() -- Line: 251; upvalues: u7 (val), u806 (upval), TweenService (upval), Toast (val)
            if u7 ~= u806 then
                return
            end

            TweenService:Create(
                Toast,
                TweenInfo.new(0.18),
                {BackgroundTransparency = 1}
            ):Play()

            local v1 = TweenService:Create(
                Toast.Message,
                TweenInfo.new(0.18),
                {TextTransparency = 1}
            )
            v1:Play()
            v1.Completed:Wait()

            if u7 == u806 then
                Toast.Visible = false
            end
        end
    )
end)

local SearchBox = Pages.ServerCommands.SearchBox
;(SearchBox:GetPropertyChangedSignal("Text")):Connect(function() -- Line: 391; upvalues: SearchBox (val), Pages (val)
    local v1, v2
    local v3 = SearchBox.Text:lower()

    for i, v in ipairs(Pages.ServerCommands:GetChildren()) do
        if v:IsA("Frame") and v:FindFirstChild("ActionButton") then
            v1 = (v.Title.Text .. " " .. v.Description.Text):lower()
            v2 = true

            if v3 ~= "" then
                v2 = v1:find(v3, 1, true) ~= nil
            end

            v.Visible = v2
        end
    end
end)

if OpenAdminButton then
    OpenAdminButton.Activated:Connect(function()
        -- Line: 400
        -- upvalues: AdminPanel (val), Shade (val), OpenAdminButton (val)
        AdminPanel.Visible = true
        Shade.Visible = AdminPanel:GetAttribute("BackgroundShade") ~= false

        if OpenAdminButton then
            OpenAdminButton.Visible = false
        end
    end)
end

AdminPanel.Header.CloseButton.Activated:Connect(function()
    -- Line: 401
    -- upvalues: AdminPanel (val), Shade (val), OpenAdminButton (val)
    AdminPanel.Visible = false
    Shade.Visible = false

    if OpenAdminButton then
        OpenAdminButton.Visible = true
    end
end)

AdminPanel.Header.MinimizeButton.Activated:Connect(function()
    -- Line: 402
    -- upvalues: AdminPanel (val), Shade (val), OpenAdminButton (val)
    AdminPanel.Visible = false
    Shade.Visible = false

    if OpenAdminButton then
        OpenAdminButton.Visible = true
    end
end)

Shade.Activated:Connect(function() -- Line: 403; upvalues: AdminPanel (val), Shade (val), OpenAdminButton (val)
    AdminPanel.Visible = false
    Shade.Visible = false

    if OpenAdminButton then
        OpenAdminButton.Visible = true
    end
end)

local u393 = false
local u394 = nil
local u395 = nil

AdminPanel.Header.InputBegan:Connect(function(a1)
    -- Line: 408
    -- upvalues: u393 (ref), u394 (ref), u395 (ref), AdminPanel (val)
    if a1.UserInputType == Enum.UserInputType.MouseButton1
        or a1.UserInputType == Enum.UserInputType.Touch then
        u393 = true
        u394 = a1.Position
        u395 = AdminPanel.Position
    end
end)

AdminPanel.Header.InputEnded:Connect(function(a1) -- Line: 415; upvalues: u393 (ref)
    if a1.UserInputType == Enum.UserInputType.MouseButton1
        or a1.UserInputType == Enum.UserInputType.Touch then
        u393 = false
    end
end)

UserInputService.InputChanged:Connect(function(a1)
    -- Line: 418
    -- upvalues: u393 (ref), u394 (ref), AdminPanel (val), u395 (ref)
    if u393 then
        if a1.UserInputType == Enum.UserInputType.MouseMovement
            or a1.UserInputType == Enum.UserInputType.Touch then
            local v1 = a1.Position - u394
            AdminPanel.Position = UDim2.new(u395.X.Scale, u395.X.Offset + v1.X, u395.Y.Scale, u395.Y.Offset + v1.Y)
        end
    end
end)

UserInputService.InputBegan:Connect(function(a1, a2)
    -- Line: 424
    -- upvalues: AdminPanel (val), Shade (val), OpenAdminButton (val)
    if not a2 and a1.KeyCode == Enum.KeyCode.F3 then
        local v1 = not AdminPanel.Visible
        AdminPanel.Visible = v1
        Shade.Visible = v1 and AdminPanel:GetAttribute("BackgroundShade") ~= false

        if OpenAdminButton then
            OpenAdminButton.Visible = not v1
        end
    end
end)

local function resize() -- Line: 427; upvalues: AdminPanel (val)
    local CurrentCamera = workspace.CurrentCamera
    local ViewportSize = CurrentCamera and CurrentCamera.ViewportSize or Vector2.new(1280, 720)

    if not (ViewportSize.X < 320) and not (ViewportSize.Y < 240) then
        AdminPanel.ResponsiveScale.Scale = math.clamp(math.min(ViewportSize.X / 980, ViewportSize.Y / 640), 0.62, 1)
        return
    end

    AdminPanel.ResponsiveScale.Scale = 1
end

if workspace.CurrentCamera then
    (workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(resize)
end

;(workspace:GetPropertyChangedSignal("CurrentCamera")):Connect(resize)

for i6, n in ipairs(Theme:GetChildren()) do
    if n:IsA("Color3Value") then
        n.Changed:Connect(applyTheme)
    end
end

applyTheme()
page("Dashboard")
chooseEvent("Vicious")
messagePreview()
resize()

AdminPanel.Visible = false
Shade.Visible = false

if OpenAdminButton then
    OpenAdminButton.Visible = true
end

local function request(a1, a2, a3)
    -- Line: 449
    -- upvalues: OwnerAdminPanelRequest (val), u806 (ref), AdminPanel (val), Theme (val), TweenService (val)
    -- upvalues: toast (val), Pages (val)
    local Text = a3 and a3.Text

    if a3 then
        a3.Active = false
        a3.Text = "WORKING…"
    end

    local success, err = pcall(function() -- Line: 452; upvalues: OwnerAdminPanelRequest (upval), a1 (val), a2 (val)
        return OwnerAdminPanelRequest:InvokeServer(
            a1,
            a2 or {}
        )
    end)

    if a3 then
        a3.Active = true
        a3.Text = Text
    end

    if not success then
        local v1 = "Request failed: " .. tostring(err)
        u806 = u806 + 1
        local u29 = u806
        local Toast = AdminPanel.Toast
        Toast.Message.Text = v1
        local Danger = Theme:FindFirstChild("Danger")
        local Value = Danger and Danger.Value or Color3.new(1, 1, 1)

        if not Value then
            local Input = Theme:FindFirstChild("Input")
            Value = Input and Input.Value or Color3.new(1, 1, 1)
        end

        Toast.BackgroundColor3 = Value
        Toast.Visible = true
        Toast.BackgroundTransparency = 0
        Toast.Message.TextTransparency = 0

        task.delay(
            2.2,
            function() -- Line: 251; upvalues: u29 (val), u806 (upval), TweenService (upval), Toast (val)
                if u29 ~= u806 then
                    return
                end

                TweenService:Create(
                    Toast,
                    TweenInfo.new(0.18),
                    {BackgroundTransparency = 1}
                ):Play()

                local v1 = TweenService:Create(
                    Toast.Message,
                    TweenInfo.new(0.18),
                    {TextTransparency = 1}
                )
                v1:Play()
                v1.Completed:Wait()

                if u29 == u806 then
                    Toast.Visible = false
                end
            end
        )

        return nil
    end

    if type(err) == "table" then
        toast(err.Message, err.Ok ~= true)

        local ActivityPreview = Pages.Dashboard.ActivityPreview
        ActivityPreview.Description.Text = "Most recent server-verified panel action"
        ActivityPreview.EmptyState.Text = string.format("[%s] %s • %s\n%s", os.date("%H:%M:%S"), if not err.Ok then "FAILED" else "SUCCESS", tostring(a1), (tostring(err.Message)))
        local EmptyState_2 = ActivityPreview.EmptyState
        local v2 = err.Ok and Color3.fromRGB(183, 255, 199)
            or Color3.fromRGB(255, 190, 176)
        EmptyState_2.TextColor3 = v2

        return err
    end

    u806 = u806 + 1
    local u81 = u806
    local Toast_2 = AdminPanel.Toast
    Toast_2.Message.Text = "The server returned an invalid response."
    local Danger_2 = Theme:FindFirstChild("Danger")
    local Value_2 = Danger_2 and Danger_2.Value or Color3.new(1, 1, 1)

    if not Value_2 then
        local Input_2 = Theme:FindFirstChild("Input")
        Value_2 = Input_2 and Input_2.Value or Color3.new(1, 1, 1)
    end

    Toast_2.BackgroundColor3 = Value_2
    Toast_2.Visible = true
    Toast_2.BackgroundTransparency = 0
    Toast_2.Message.TextTransparency = 0

    task.delay(
        2.2,
        function() -- Line: 251; upvalues: u81 (val), u806 (upval), TweenService (upval), Toast_2 (val)
            if u81 ~= u806 then
                return
            end

            TweenService:Create(
                Toast_2,
                TweenInfo.new(0.18),
                {BackgroundTransparency = 1}
            ):Play()

            local v1 = TweenService:Create(
                Toast_2.Message,
                TweenInfo.new(0.18),
                {TextTransparency = 1}
            )
            v1:Play()
            v1.Completed:Wait()

            if u81 == u806 then
                Toast_2.Visible = false
            end
        end
    )

    return nil
end

local Body = ActionModal.Box.Body
local OptionDropdownButton = Body:WaitForChild("OptionDropdownButton")
local OptionDropdown = Body:WaitForChild("OptionDropdown")
local List = OptionDropdown:WaitForChild("List")
local OptionTemplate = List:WaitForChild("OptionTemplate")
local EmptyLabel = List:WaitForChild("EmptyLabel")

local function closeOptionDropdown() -- Line: 477; upvalues: OptionDropdown (val), OptionDropdownButton (val)
    OptionDropdown.Visible = false
    OptionDropdownButton.Text = "SELECT  ▼"
end

local function loadOptionCatalog()
    -- Line: 482
    -- upvalues: u809 (ref), OwnerAdminPanelRequest (val), u806 (ref), AdminPanel (val), Theme (val), TweenService (val)
    if u809 then
        return true
    end

    local success, err = pcall(function() -- Line: 484; upvalues: OwnerAdminPanelRequest (upval)
        return OwnerAdminPanelRequest:InvokeServer(
            "GetAdminOptions",
            {}
        )
    end)

    if success
        and type(err) == "table"
        and err.Ok == true
        and type(err.Data) == "table" then
        u809 = err.Data
        return true
    end

    local Message = not (type(err) ~= "table") and err.Message
        or "Could not load the admin option list."
    u806 = u806 + 1
    local u23 = u806
    local Toast = AdminPanel.Toast
    Toast.Message.Text = Message
    local Danger = Theme:FindFirstChild("Danger")
    local Value = Danger and Danger.Value or Color3.new(1, 1, 1)

    if not Value then
        local Input = Theme:FindFirstChild("Input")
        Value = Input and Input.Value or Color3.new(1, 1, 1)
    end

    Toast.BackgroundColor3 = Value
    Toast.Visible = true
    Toast.BackgroundTransparency = 0
    Toast.Message.TextTransparency = 0

    task.delay(
        2.2,
        function() -- Line: 251; upvalues: u23 (val), u806 (upval), TweenService (upval), Toast (val)
            if u23 ~= u806 then
                return
            end

            TweenService:Create(
                Toast,
                TweenInfo.new(0.18),
                {BackgroundTransparency = 1}
            ):Play()

            local v1 = TweenService:Create(
                Toast.Message,
                TweenInfo.new(0.18),
                {TextTransparency = 1}
            )
            v1:Play()
            v1.Completed:Wait()

            if u23 == u806 then
                Toast.Visible = false
            end
        end
    )

    return false
end

local function renderOptionDropdown()
    -- Line: 495
    -- upvalues: List (val), OptionTemplate (val), u809 (ref), u812 (ref), Body (val), OptionDropdown (val)
    -- upvalues: OptionDropdownButton (val), TweenService (val), EmptyLabel (val)
    for i, v in ipairs(List:GetChildren()) do
        if v:IsA("TextButton") and v ~= OptionTemplate then
            v:Destroy()
        end
    end

    local v1 = u809 and u809[u812] or {}
    local v2 = Body.OptionInput.Text:lower()
    local v3 = 0

    for i2, i3 in ipairs(v1) do
        local u51 = tostring(i3)

        if v2 == "" or u51:lower():find(v2, 1, true) then
            v3 = v3 + 1
            local u67 = OptionTemplate:Clone()
            u67.Name = "Choice_" .. v3
            u67.Text = u51
            u67.LayoutOrder = v3
            u67.Visible = true
            u67.Parent = List

            u67.Activated:Connect(function()
                -- Line: 512
                -- upvalues: Body (upval), u51 (ref), OptionDropdown (upval), OptionDropdownButton (upval)
                Body.OptionInput.Text = u51
                OptionDropdown.Visible = false
                OptionDropdownButton.Text = "SELECT  ▼"
            end)

            u67.MouseEnter:Connect(function() -- Line: 516; upvalues: TweenService (upval), u67 (val)
                TweenService:Create(
                    u67,
                    TweenInfo.new(0.08),
                    {BackgroundTransparency = 0.12}
                ):Play()
            end)

            u67.MouseLeave:Connect(function() -- Line: 519; upvalues: TweenService (upval), u67 (val)
                TweenService:Create(
                    u67,
                    TweenInfo.new(0.08),
                    {BackgroundTransparency = 0}
                ):Play()
            end)
        end
    end

    EmptyLabel.Visible = v3 == 0
    List.CanvasPosition = Vector2.zero
end

OptionDropdownButton.Activated:Connect(function()
    -- Line: 528
    -- upvalues: OptionDropdown (val), OptionDropdownButton (val), u812 (ref), loadOptionCatalog (val)
    -- upvalues: renderOptionDropdown (val)
    if OptionDropdown.Visible then
        OptionDropdown.Visible = false
        OptionDropdownButton.Text = "SELECT  ▼"

        return
    end

    if u812 and loadOptionCatalog() then
        renderOptionDropdown()

        OptionDropdown.Visible = true
        OptionDropdownButton.Text = "CLOSE  ▲"
    end
end)

;(Body.OptionInput:GetPropertyChangedSignal("Text")):Connect(function()
    -- Line: 538
    -- upvalues: OptionDropdown (val), renderOptionDropdown (val)
    if OptionDropdown.Visible then
        renderOptionDropdown()
    end
end)

local function arrangeModal(a1)
    -- Line: 542
    -- upvalues: ActionModal (val), OptionDropdown (val), OptionDropdownButton (val), u812 (ref)
    local v1, v2, v3
    local Body = ActionModal.Box.Body
    OptionDropdown.Visible = false
    OptionDropdownButton.Text = "SELECT  ▼"
    OptionDropdownButton.Visible = false
    local v4 = 34
    local v5 = a1

    for i, v in ipairs({"Target", "Field", "Option", "Amount", "Message"}) do
        v3 = Body:FindFirstChild(v .. "Input")
        v1 = Body:FindFirstChild(v .. "Label")
        v3.Visible = v5[v] ~= nil
        v1.Visible = v2
        v3.Size = UDim2.new(1, -32, v3.Size.Y.Scale, v3.Size.Y.Offset)

        if v2 then
            v1.Text = v5[v].Label
            v3.PlaceholderText = v5[v].Placeholder or ""
            v3.Text = v5[v].Value or ""
            v1.Position = UDim2.fromOffset(16, v4 - 18)
            v3.Position = UDim2.fromOffset(16, v4)

            if v == "Option" and u812 then
                v3.Size = UDim2.new(1, -152, v3.Size.Y.Scale, v3.Size.Y.Offset)
                OptionDropdownButton.Position = UDim2.new(1, -126, 0, v4)
                OptionDropdownButton.Visible = true
                OptionDropdown.Position = UDim2.fromOffset(16, v4 + 44)
            end

            v4 = v4 + (if v ~= "Message" then 66 else 92)
        end
    end

    Body.Result.Text = ""
    Body.Result.Position = UDim2.fromOffset(16, (math.min(v4 + 4, 356)))
    Body.Result.Size = UDim2.new(1, -32, 0, 60)
end

local function openModal(a1, a2)
    -- Line: 575
    -- upvalues: ActionModal (val), Pages (val), u812 (ref), arrangeModal (val)
    local Body = ActionModal.Box.Body
    ActionModal:SetAttribute("Action", a1)
    ActionModal:SetAttribute("EventType", a2 or "")

    ActionModal.Box.Header.Title.Text = a1:gsub("(%l)(%u)", "%1 %2")
    local Text = Pages.Players.TargetInput.Text
    local v1 = {}
    u812 = if a1 ~= "GiveItem" then
        if a1 ~= "ApplyBuff" then
            if a1 ~= "ServerEvent" then nil else if a2 ~= "MobSwarm" then nil else "Mobs"
        else
            "Buffs"
    else
        "Items"

    if a1 == "ServerEvent" then
        v1.Field = {Label = "FIELD / LOCATION", Placeholder = "Random or field name"}

        if a2 == "MobSwarm" then
            v1.Option = {Label = "MOB TYPE", Placeholder = "Random or exact mob name"}
            v1.Amount = {Label = "MOB COUNT", Placeholder = "Defaults to 10; maximum 100"}
            v1.Message = {Label = "LEVEL", Placeholder = "Blank = random levels 1–20; maximum 100"}
        elseif a2 ~= "Sprout" then
            v1.Amount = {
                Label = if a2 ~= "Meteor" then
                    if a2 ~= "BeanBugs" then
                        if a2 ~= "GuidingStar" then "LEVEL" else "DURATION (SECONDS)"
                    else
                        "AMOUNT"
                else
                    "METEOR COUNT",
                Placeholder = if a2 ~= "GuidingStar" then "Optional number" else "Defaults to 600",
            }
        else
            v1.Option = {Label = "SPROUT TYPE", Placeholder = "Common, Rare, Epic, Moon…"}
        end
    elseif a1 == "ServerMessage" then
        v1.Message = {Label = "SERVER MESSAGE", Placeholder = "Message shown in this server"}
    elseif a1 == "GiveItem" then
        v1.Target = {Label = "TARGET PLAYER", Placeholder = "Player name or User ID", Value = Text}
        v1.Option = {Label = "ITEM TYPE", Placeholder = "Exact item name, e.g. StarJelly"}
        v1.Amount = {Label = "AMOUNT", Placeholder = "1 to 10,000"}
    elseif a1 == "ApplyBuff" then
        v1.Target = {Label = "TARGET PLAYER", Placeholder = "Player name or User ID", Value = Text}
        v1.Option = {Label = "BUFF NAME", Placeholder = "Exact buff name or Random"}
        v1.Amount = {Label = "DURATION IN SECONDS", Placeholder = "Defaults to the buff duration"}
    elseif a1 ~= "KickPlayer" then
        v1.Target = {Label = "TARGET PLAYER", Placeholder = "Player name or User ID", Value = Text}
    else
        v1.Target = {Label = "TARGET PLAYER", Placeholder = "Player name or User ID", Value = Text}
        v1.Message = {Label = "KICK REASON", Placeholder = "Optional filtered reason"}
    end

    arrangeModal(v1)

    ActionModal.Visible = true
    Body.ConfirmButton.Text = if a1 ~= "InspectData" then "EXECUTE" else "INSPECT"
end

for i7, m in ipairs(Parent:GetDescendants()) do
    if m:IsA("TextButton") then
        local Attribute = m:GetAttribute("AdminAction")

        if Attribute == "ServerEvent"
            or Attribute == "ServerMessage"
            or Attribute == "TeleportToPlayer"
            or Attribute == "BringPlayer"
            or Attribute == "GiveItem"
            or Attribute == "ApplyBuff"
            or Attribute == "InspectData"
            or Attribute == "KickPlayer" then
            m.Activated:Connect(function() -- Line: 618; upvalues: openModal (val), Attribute (val), m (val)
                openModal(Attribute, m:GetAttribute("EventType"))
            end)
        end
    end
end

ActionModal.Box.Header.CloseButton.Activated:Connect(function()
    -- Line: 622
    -- upvalues: OptionDropdown (val), OptionDropdownButton (val), ActionModal (val)
    OptionDropdown.Visible = false
    OptionDropdownButton.Text = "SELECT  ▼"
    ActionModal.Visible = false
end)

ActionModal.Box.Body.CancelButton.Activated:Connect(function()
    -- Line: 623
    -- upvalues: OptionDropdown (val), OptionDropdownButton (val), ActionModal (val)
    OptionDropdown.Visible = false
    OptionDropdownButton.Text = "SELECT  ▼"
    ActionModal.Visible = false
end)

ActionModal.Box.Body.ConfirmButton.Activated:Connect(function()
    -- Line: 624
    -- upvalues: ActionModal (val), request (val), OptionDropdown (val), OptionDropdownButton (val)
    local Body = ActionModal.Box.Body
    local Attribute = ActionModal:GetAttribute("Action")
    local v1 = {
        EventType = ActionModal:GetAttribute("EventType"),
        Target = Body.TargetInput.Text,
        Field = Body.FieldInput.Text,
        Option = Body.OptionInput.Text,
        Amount = Body.AmountInput.Text,
        Message = Body.MessageInput.Text,
    }
    local v2 = request(Attribute, v1, Body.ConfirmButton)

    if v2 then
        Body.Result.Text = v2.Message
        local Result = Body.Result
        v1 = v2.Ok and Color3.fromRGB(158, 255, 174) or Color3.fromRGB(255, 178, 164)
        Result.TextColor3 = v1

        if v2.Ok and v2.Data then
            local Data = v2.Data
            Body.Result.Text = string.format("%s (@%s) • ID %s\nHoney: %s • Pollen: %s • Capacity: %s\nBees: %s • Rebirths: %s • Tickets: %s • Playtime: %ss", tostring(Data.DisplayName), tostring(Data.Name), tostring(Data.UserId), tostring(Data.Honey), tostring(Data.Pollen), tostring(Data.Capacity), tostring(Data.Bees), tostring(Data.Rebirths), tostring(Data.Tickets), (tostring((math.floor((tonumber(Data.Playtime)) or 0)))))

            return
        end

        if v2.Ok and Attribute ~= "InspectData" then
            OptionDropdown.Visible = false
            OptionDropdownButton.Text = "SELECT  ▼"
        end
    end
end)

EventBuilder.DispatchButton.Activated:Connect(function()
    -- Line: 640
    -- upvalues: request (val), u804 (ref), EventBuilder (val)
    local v1 = {EventType = u804, Field = EventBuilder.FieldInput.Text}
    v1.Option = not (u804 ~= "Sprout") and EventBuilder.LevelInput.Text or ""
    v1.Amount = not (u804 == "Sprout") and EventBuilder.LevelInput.Text or ""
    local Text_3 = not (EventBuilder.SpeakerInput.Text == "")
        and EventBuilder.SpeakerInput.Text
        or EventBuilder.SpeakerInput.PlaceholderText
    v1.Speaker = Text_3
    v1.Message = EventBuilder.AnnouncementInput.Text
    v1.Gifted = EventBuilder.GiftedToggle:GetAttribute("ToggleState") == true

    request("GlobalEvent", v1, EventBuilder.DispatchButton)
end)

MessageComposer.SendButton.Activated:Connect(function() -- Line: 651; upvalues: request (val), MessageComposer (val)
    local v1 = {}
    local Text = not (MessageComposer.SpeakerInput.Text == "")
        and MessageComposer.SpeakerInput.Text
        or MessageComposer.SpeakerInput.PlaceholderText
    v1.Speaker = Text
    v1.Message = MessageComposer.MessageInput.Text
    v1.ChatEcho = MessageComposer.ChatToggle:GetAttribute("ToggleState") ~= false

    request("GlobalMessage", v1, MessageComposer.SendButton)
end)

MessageComposer.ClearButton.Activated:Connect(function()
    -- Line: 658
    -- upvalues: request (val), MessageComposer (val), messagePreview (val)
    local v1 = request(
        "ClearGlobalMessage",
        {},
        MessageComposer.ClearButton
    )

    if v1 and v1.Ok then
        MessageComposer.MessageInput.Text = ""
        messagePreview()
    end
end)

Parent:SetAttribute("AdminBindingsReady", true)