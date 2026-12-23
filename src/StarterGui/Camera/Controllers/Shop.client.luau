--[decompiled]
-- Script path: game:GetService("StarterGui").Camera.Controllers.Shop
-- Decompile time: 20.01 ms

local v1
local CameraTools = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("CameraTools"))
local TweenService = game:GetService("TweenService")

game:GetService("ControllerService")

local Events = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))
local ItemPackages = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("ItemPackages"))
local MoneyLib = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Utils")):WaitForChild("Utils").MoneyLib)
local u109 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Utils")):WaitForChild("Utils").EconomyNumber).Normalize("1e300")
local u110 = nil

;(require(((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("SoundLibrary")))).Apply(script:WaitForChild("ChaChing"), "UI.Shop.ChaChing")

local function formatShopNumber(a1) -- Line: 12; upvalues: MoneyLib (val)
    if a1 == nil then
        return ""
    end

    return MoneyLib.NumToString(a1)
end

local function formatShopPackage(a1, a2) -- Line: 18; upvalues: ItemPackages (val), MoneyLib (val)
    local v1 = ItemPackages.NumericDescription(a1, a2)

    if type(a1) == "table" and a1.Amount ~= nil and type(v1) == "string" then
        local Amount = a1.Amount
        local v2, v3 = v1:gsub("^%s*[%d,%.]+[eE][%+%-]?%d+", if Amount ~= nil then MoneyLib.NumToString(Amount) else "", 1)
        v1 = v2

        if v3 == 0 then
            local v4
            v1 = v1:gsub("^%s*[%d,%.]+%a*", v4, 1)
        end
    end

    return v1
end

local function getShopItemAmount(a1) -- Line: 30; upvalues: u110 (ref)
    if a1:FindFirstChild("CustomTreatAmount") then
        return u110
    end

    local ItemAmountExact = a1:FindFirstChild("ItemAmountExact")

    if ItemAmountExact and ItemAmountExact:IsA("StringValue") and ItemAmountExact.Value ~= "" then
        return ItemAmountExact.Value
    end

    local ItemAmount = a1:FindFirstChild("ItemAmount")

    return ItemAmount and ItemAmount.Value or nil
end

local ClientStatCache = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache"))
local u161 = nil
local u162 = 0

local function getRebirthStatus(a1) -- Line: 44; upvalues: u161 (ref), u162 (ref), Events (val)
    local v1
    local v2 = os.clock()

    if a1 or u161 == nil then
        u162 = v2
        v1 = Events.ClientCall("RebirthEvent", "GetStatus")

        if v1 then
            u161 = v1
        end
    else
        v1 = v2 - u162

        if v1 >= 1 then
            u162 = v2
            v1 = Events.ClientCall("RebirthEvent", "GetStatus")

            if v1 then
                u161 = v1
            end
        end
    end

    return u161
end

local u168 = Color3.fromRGB(247, 255, 249)
local u173 = Color3.fromRGB(252, 34, 33)
local u178 = Color3.fromRGB(20, 255, 20)

Color3.fromRGB(27, 119, 43)
Color3.fromRGB(37, 114, 53)
Color3.fromRGB(201, 39, 28)
Color3.fromRGB(110, 45, 39)

local CFrameValue = Instance.new("CFrameValue")
local u206 = TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local LocalPlayer = game:GetService("Players").LocalPlayer
local ScreenGui = (LocalPlayer:WaitForChild("PlayerGui")):WaitForChild("ScreenGui")
local Shop = ScreenGui:WaitForChild("Shop")
local CustomTreatAmount = (Shop:WaitForChild("ItemInfo")):WaitForChild("CustomTreatAmount")
local u233 = nil

local function updateCustomTreatAmount()
    -- Line: 69
    -- upvalues: CustomTreatAmount (val), u233 (ref), MoneyLib (val), u109 (val), u110 (ref), u168 (val), u173 (val)
    if CustomTreatAmount.Text == u233 then
        return
    end

    u233 = CustomTreatAmount.Text
    local v1, v2 = MoneyLib.ParseAmount(CustomTreatAmount.Text, u109)

    if v2 and CustomTreatAmount.Text ~= "1e300" then
        u233 = "1e300"
        CustomTreatAmount.Text = "1e300"
    end

    if v1 then
        u110 = v1
        CustomTreatAmount.TextColor3 = u168
        CustomTreatAmount.BorderColor3 = Color3.fromRGB(80, 185, 255)

        return
    end

    u110 = nil
    CustomTreatAmount.TextColor3 = u173
    CustomTreatAmount.BorderColor3 = u173
end

;(CustomTreatAmount:GetPropertyChangedSignal("Text")):Connect(updateCustomTreatAmount)
updateCustomTreatAmount()
require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("ScreenInfo")).ResizeGui(Shop)
LocalPlayer:WaitForChild("PlayerScripts")

local ActivateButton = ScreenGui:WaitForChild("ActivateButton")
local IngredientIcons = (Shop:WaitForChild("ItemIngredients")):WaitForChild("IngredientIcons")
local AbsoluteSize = IngredientIcons.AbsoluteSize
local AbsoluteSize_2 = IngredientIcons:WaitForChild("Icon1").AbsoluteSize
local u289 = false
local u290 = nil
local u291 = nil
local u292 = 1
local u293 = 1

for i = 2, 7 do
    v1 = IngredientIcons.Icon1:Clone()
    v1.Name = "Icon" .. i
    v1.Parent = IngredientIcons
end

local u312 = nil
local u323 = (Shop:WaitForChild("Scroller")):WaitForChild("Timer")
local Clock = u323:WaitForChild("Clock")
local RestockLabel = u323:WaitForChild("RestockLabel")
local u332 = 0
local u333 = 0
local u334 = 0

local function v_u_39(a1, a2)
    -- Line: 114
    -- upvalues: RestockLabel (val), u332 (ref), u334 (ref), u333 (ref), Clock (val), u323 (val)
    if a2 and a2 ~= "Refreshes in:" then
        RestockLabel.Text = a2
    end

    if a1 and u332 ~= a1 then
        u332 = a1
        local v1 = a1
            - (require(((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("OsTime")))())
        u334 = os.time() + v1
        local u30 = u333 + 1
        u333 = u30
        local TimeString = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("TimeString"))
        local v2 = u334 - os.time()

        if not (v2 <= 0) then
            Clock.Text = TimeString(v2 + 1)
        else
            Clock.Text = "0 Seconds"
        end

        task.spawn(function()
            -- Line: 132
            -- upvalues: u333 (upval), u30 (val), u334 (upval), Clock (upval), TimeString (val)
            local v1

            while wait(1) do
                if u333 ~= u30 then
                    return
                end

                v1 = u334 - os.time()

                if not (v1 <= 0) then
                    Clock.Text = TimeString(v1 + 1)
                else
                    Clock.Text = "0 Seconds"
                end
            end
        end)
    end

    u323.Visible = a1 ~= nil
end

local u336 = false
local u337 = {}
local u338 = {}

local function v_u_45(a1, a2) -- Line: 152; upvalues: u338 (val), u337 (val)
    u338[a1] = {Type = a2.Type, Amount = a2.Amount}

    if not u337[a1] then
        u337[a1] = ((require(((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui")).MouseoverBox)).Register(
            a1,
            function() -- Line: 159; upvalues: u338 (upval), a1 (val)
                return " "
                    .. require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("EggTypes")).Get(u338[a1].Type).DisplayName
                        .. " "
            end
        ))
    end
end

Shop.Visible = false
local LeftButton = Shop.Scroller.LeftButton
local RightButton = Shop.Scroller.RightButton
local Position = LeftButton.ImageLabel.Position
local Position_2 = RightButton.ImageLabel.Position

LeftButton.MouseButton1Click:Connect(function(a1) -- Line: 170; upvalues: u293 (ref), LeftButton (val), Position (val)
    u293 = u293 - 1
    LeftButton.ImageLabel.Position = Position + UDim2.new(-0.25, 0, 0, 0)

    LeftButton.ImageLabel:TweenPosition(Position, "Out", "Quad", 0.2, true)
end)

RightButton.MouseButton1Click:Connect(function(a1)
    -- Line: 176
    -- upvalues: u293 (ref), RightButton (val), Position_2 (val)
    u293 = u293 + 1
    RightButton.ImageLabel.Position = Position_2 + UDim2.new(0.25, 0, 0, 0)

    RightButton.ImageLabel:TweenPosition(Position_2, "Out", "Quad", 0.2, true)
end)

local u361 = false

local function v_u_113(a1)
    -- Line: 183
    -- upvalues: Shop (val), u161 (ref), u162 (ref), Events (val), CustomTreatAmount (val), u336 (ref), u337 (val)
    -- upvalues: MoneyLib (val), ClientStatCache (val), formatShopPackage (val), ItemPackages (val), u168 (val)
    -- upvalues: u178 (val), ScreenGui (val), u361 (ref), u323 (val), updateCustomTreatAmount (val)
    -- upvalues: getShopItemAmount (val), u110 (ref), u173 (val), AbsoluteSize (val), AbsoluteSize_2 (val), v_u_45 (val)
    -- upvalues: v_u_39 (val)
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17
    local ItemInfo = Shop.ItemInfo
    local MenuDisplayOnly = a1:FindFirstChild("MenuDisplayOnly")

    if MenuDisplayOnly and MenuDisplayOnly:IsA("BoolValue") and MenuDisplayOnly.Value then
        local function readMenuText(a1_2, a2) -- Line: 188; upvalues: a1 (val)
            local v1 = a1:FindFirstChild(a1_2)

            if v1 and v1:IsA("StringValue") and v1.Value ~= "" then
                return v1.Value
            end

            return a2
        end

        local ItemType = a1:FindFirstChild("ItemType")

        if not ItemType or not ItemType:IsA("StringValue") or not (ItemType.Value == "Rebirth") then
            v13 = nil
        else
            v15 = os.clock()

            if u161 == nil then
                u162 = v15
                v16 = Events.ClientCall("RebirthEvent", "GetStatus")

                if v16 then
                    u161 = v16
                end
            else
                v16 = v15 - u162

                if v16 >= 1 then
                    u162 = v15
                    v16 = Events.ClientCall("RebirthEvent", "GetStatus")

                    if v16 then
                        u161 = v16
                    end
                end
            end

            v13 = u161 or nil
        end

        CustomTreatAmount.Visible = false
        Shop.ItemIngredients.Visible = false
        Shop.Requirements.Visible = false

        if u336 then
            local IngredientIcons = Shop.ItemIngredients.IngredientIcons

            for i = 1, 7 do
                v17 = IngredientIcons:FindFirstChild("Icon" .. i)
                v1 = v17 and u337[v17]

                if v1 then
                    for i2, v in ipairs(v1) do
                        v:Disconnect()
                    end

                    u337[v17] = nil
                end
            end
        end

        u336 = false
        local MenuTitle = a1:FindFirstChild("MenuTitle")
        local Value = if not MenuTitle then
            "Rebirth"
        else
            if not MenuTitle:IsA("StringValue") then
                "Rebirth"
            else
                if MenuTitle.Value == "" then "Rebirth" else MenuTitle.Value
        local MenuCost = a1:FindFirstChild("MenuCost")
        local Value_2 = if not MenuCost then
            "Requirements coming soon"
        else
            if not MenuCost:IsA("StringValue") then
                "Requirements coming soon"
            else
                if MenuCost.Value == "" then "Requirements coming soon" else MenuCost.Value
        local MenuDescription = a1:FindFirstChild("MenuDescription")
        local Value_3 = if not MenuDescription then
            "Reset your current honey to begin again with permanent rewards."
        else
            if not MenuDescription:IsA("StringValue") then
                "Reset your current honey to begin again with permanent rewards."
            else
                if MenuDescription.Value == "" then
                    "Reset your current honey to begin again with permanent rewards."
                else
                    MenuDescription.Value
        local MenuButtonText = a1:FindFirstChild("MenuButtonText")
        local Value_4 = if not MenuButtonText then
            "Rebirth Setup Pending"
        else
            if not MenuButtonText:IsA("StringValue") then
                "Rebirth Setup Pending"
            else
                if MenuButtonText.Value == "" then "Rebirth Setup Pending" else MenuButtonText.Value
        v12 = false
        v1 = false

        if v13 then
            v2 = v13.CurrentRebirth or 0
            v3 = v13.TargetRebirth or v2

            if not v13.AtMaximum then
                local v18
                Value = "Rebirth " .. (tostring(v2)) .. " -> " .. tostring(v3)

                if not v13.HoneyRequirement then
                    v18 = "Honey requirement pending"
                else
                    local HoneyRequirement = v13.HoneyRequirement
                    v18 = (if HoneyRequirement ~= nil then
                        MoneyLib.NumToString(HoneyRequirement)
                    else
                        "")
                        .. " Honey"
                        or "Honey requirement pending"
                end

                Value_2 = v18
                v18 = {}
                v18[1] = "Only your current honey is reset. Bees, items, equipment, quests, and all other progress are kept."
                v18[2] = ""

                if not v13.Buffs or not (#v13.Buffs > 0) then
                    table.insert(v18, "Rebirth buffs have not been configured yet.")
                else
                    table.insert(v18, "Rebirth " .. v3 .. " buffs:")

                    for i3, j in ipairs(v13.Buffs) do
                        table.insert(v18, (tostring(j)))
                    end
                end

                if v13.ItemRewards then
                    v4 = #v13.ItemRewards

                    if v4 > 0 then
                        table.insert(v18, "")
                        table.insert(v18, "One-time item rewards:")

                        v4 = ClientStatCache:Get()

                        for i4, k in ipairs(v13.ItemRewards) do
                            table.insert(v18, (tostring(formatShopPackage(k, v4) or ItemPackages.Title(k) or k.Type or k.Category or "Item")))
                        end
                    end
                end

                if v13.Quest then
                    table.insert(v18, "")

                    if not v13.Quest.Configured then
                        table.insert(v18, v13.Quest.NPC .. " quest template is waiting to be configured.")
                    else
                        table.insert(v18, (if not v13.Quest.Complete then "Required: " else "Completed: ") .. v13.Quest.Name .. " from " .. v13.Quest.NPC .. ".")
                    end
                end

                table.insert(v18, "")
                table.insert(v18, v13.Reason or "")

                Value_3 = table.concat(v18, "\n")
                v1 = not (v13.CanRebirth == true) and v13.HoneyRequirement ~= nil
                Value_4 = if not v12 then
                    if v13.HoneyRequirement ~= nil then
                        if v13.HasHoney ~= false then
                            if not v13.Quest then
                                "Requirements Not Met"
                            else
                                if not v13.Quest.Configured then
                                    "Requirements Not Met"
                                else
                                    if v13.Quest.Complete then
                                        "Requirements Not Met"
                                    else
                                        "Talk to " .. v13.Quest.NPC
                        else
                            "Need More Honey"
                    else
                        "Setup Pending"
                else
                    "Rebirth Now"
            else
                Value = "Rebirth " .. tostring(v2)
                Value_2 = "All rebirths complete"
                Value_3 = "You have reached the maximum of "
                    .. (tostring(v13.MaxRebirths or 30)) .. " rebirths."
                Value_4 = "Maximum Rebirth"
            end
        end

        ItemInfo.ItemName.Text = Value
        ItemInfo.ItemName.TextScaled = 12 < (string.len(Value))
        ItemInfo.ItemCost.Text = Value_2
        ItemInfo.ItemCost.TextColor3 = u168
        ItemInfo.ItemDescription.Text = Value_3
        ItemInfo.ItemDescription.TextScaled = false
        ItemInfo.ItemDescription.TextScaled = not ItemInfo.ItemDescription.TextFits
        local BuyButton = Shop.Scroller.BuyButton
        local GamepadTextLbl = BuyButton
        v15 = game:GetService("GuiService")

        if require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Config")):WaitForChild("TestingConsts")).GAMEPAD
            or v15:IsTenFootInterface() then
            GamepadTextLbl = BuyButton.GamepadTextLbl
        end

        BuyButton.Transparency = if not v12 then 0.35 else 0

        if v12 then
            BuyButton.BackgroundColor3 = u178
            BuyButton.BorderColor3 = Color3.fromRGB(10, 150, 10)
        elseif not v1 then
            BuyButton.BackgroundColor3 = ScreenGui:FindFirstChild("BoxColorBlue").Value
            BuyButton.BorderColor3 = ScreenGui:FindFirstChild("BorderColorBlue").Value
        else
            BuyButton.BackgroundColor3 = ScreenGui:FindFirstChild("BoxColorRed").Value
            BuyButton.BorderColor3 = ScreenGui:FindFirstChild("BorderColorRed").Value
        end

        GamepadTextLbl.Text = Value_4
        GamepadTextLbl.TextScaled = 18 <= (string.len(GamepadTextLbl.Text))
        u361 = v12
        equippable = false
        u323.Visible = false

        return
    end

    CustomTreatAmount.Visible = a1:FindFirstChild("CustomTreatAmount") ~= nil

    if v10 then
        updateCustomTreatAmount()
    end

    local Value_5 = a1.ItemType.Value
    v13 = {}
    v13.Category = a1.ItemCategory.Value
    v13.Type = Value_5

    if v13.Category == "Accessory"
        and require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Backpacks")).Exists(Value_5) then
        v13.Category = "Backpack"
    end

    v12 = getShopItemAmount(a1)

    if v12 ~= nil then
        v13.Amount = v12
    elseif v10 then
        v13.Amount = "1"
    end

    v12 = ItemPackages.Title(v13)

    if v13.Category == "Eggs" and v13.Type == "Treat" and v13.Amount ~= nil then
        local Amount = v13.Amount
        v14 = if Amount ~= nil then MoneyLib.NumToString(Amount) else ""
        v12 = if not v10 then if v14 ~= "1" then v14 .. " Treats" else "Treat" else "Custom Treats"
    end

    if v10 and u110 == nil then
        local BuyButton_2 = Shop.Scroller.BuyButton
        local GamepadTextLbl_2 = BuyButton_2
        local GuiService = game:GetService("GuiService")

        if require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Config")):WaitForChild("TestingConsts")).GAMEPAD
            or GuiService:IsTenFootInterface() then
            GamepadTextLbl_2 = BuyButton_2.GamepadTextLbl
        end

        ItemInfo.ItemName.Text = "Custom Treats"
        ItemInfo.ItemName.TextScaled = false
        ItemInfo.ItemCost.Text = "Invalid amount (maximum 1e300)"
        ItemInfo.ItemCost.TextColor3 = u173
        ItemInfo.ItemDescription.Text = "Treat"
        Shop.ItemIngredients.Visible = false
        Shop.Requirements.Visible = false
        BuyButton_2.Transparency = 0
        BuyButton_2.BackgroundColor3 = ScreenGui:FindFirstChild("BoxColorRed").Value
        BuyButton_2.BorderColor3 = ScreenGui:FindFirstChild("BorderColorRed").Value
        GamepadTextLbl_2.Text = "Invalid Amount"
        GamepadTextLbl_2.TextScaled = false
        u361 = false
        u323.Visible = false

        return
    end

    v10 = ClientStatCache:Get()
    v14, v15 = ItemPackages.CanPurchase(v13, v10)
    v13.Promo = true
    v16 = ItemPackages.Description(v13)
    v13.Promo = nil
    local v19 = ItemPackages.PurchaseRequirements(v13)

    if not v19 then
        v17 = true
    else
        local StatReqs = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("StatReqs"))
        v17 = StatReqs.Check(v10, v19)
        v2 = (StatReqs.Desc(v19)) .. " to Unlock"
        v3 = StatReqs.ProgressDescription(v10, v19)

        if v3 then
            v2 = v2 .. " " .. v3
        end

        Shop.Requirements.Text = v2
    end

    Shop.Requirements.Visible = not v17
    v19 = ItemPackages.GetCost(v13, v10)
    local ItemIngredients = Shop.ItemIngredients
    local BuyButton_3 = Shop.Scroller.BuyButton
    local GuiService_2 = game:GetService("GuiService")
    local GamepadTextLbl_3 = if require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Config")):WaitForChild("TestingConsts")).GAMEPAD then
        BuyButton_3.GamepadTextLbl
    else
        if not GuiService_2:IsTenFootInterface() then BuyButton_3 else BuyButton_3.GamepadTextLbl

    if not v19 then
        ItemIngredients.Visible = false
        GamepadTextLbl_3.Text = "Not For Sale"
        v14 = false
        v4 = "Not For Sale"
    elseif not v19[1] then
        ItemIngredients.Visible = false
        v4 = formatShopPackage(v19, v10) or "error"

        if v19.Discount then
            v4 = v4 .. " (" .. (math.floor(v19.Discount * 100 + 0.5)) .. "% Off)"
        end
    else
        local AmountLabel, Amount_2, v20
        v3 = {}
        v5 = nil

        for i5, n in ipairs(v19) do
            if n.Category ~= "Honey" then
                table.insert(v3, n)
            else
                v5 = n
            end
        end

        v4 = if v5 then formatShopPackage(v5, v10) else "Craftable Item"
        ItemIngredients.Visible = true
        local IngredientIcons_2 = ItemIngredients.IngredientIcons
        v6 = #v3

        if v6 > 0 then
            v8 = AbsoluteSize.X * (0.08 - (v6 - 1) * 0.008571428571428572)
            v7 = v6 * (AbsoluteSize_2.X + v8)
            v9 = AbsoluteSize_2.Y + v8

            if AbsoluteSize.X < v7 then
                v11 = AbsoluteSize.X / v7
                v7 = v7 * v11
                v9 = v9 * v11
                v8 = v8 * v11
            end

            v11 = v7 / IngredientIcons_2.AbsoluteSize.X
            v7 = v9 / IngredientIcons_2.AbsoluteSize.Y
            v9 = v8 / IngredientIcons_2.AbsoluteSize.X
            v9 = UDim2.new(v11 / v6, 0, v7, 0)
            v8 = 0.5 - v11 / 2
            local Scale = v9.X.Scale
            v20 = 0.5 - v7 / 2

            for m = 1, v6 do
                v7 = IngredientIcons_2:FindFirstChild("Icon" .. m)
                v7.Size = v9
                v7.Position = UDim2.new(v8, 0, v20, 0)
                v8 = v8 + Scale
            end
        end

        for i52 = 1, 7 do
            v11 = IngredientIcons_2:FindFirstChild("Icon" .. i52)

            if not (v6 < i52) then
                v11.Visible = true
                v20 = v3[i52]
                v11.Image = ItemPackages.Icon(v20, v10)
                AmountLabel = v11.AmountLabel
                Amount_2 = v20.Amount
                AmountLabel.Text = "x"
                    .. (if Amount_2 ~= nil then MoneyLib.NumToString(Amount_2) else "")

                v_u_45(v11, v20)

                if not ItemPackages.PlayerHas(v20, v10) then
                    v11.AmountLabel.TextColor3 = Color3.fromRGB(255, 10, 10)
                else
                    v11.AmountLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                end
            else
                v20 = u337[v11]

                if v20 then
                    for i6, i62 in ipairs(v20) do
                        i62:disconnect()
                    end

                    u337[v11] = nil
                end

                v11.Visible = false
            end
        end
    end

    if u336 and not ItemIngredients.Visible then
        local IngredientIcons_3 = ItemIngredients.IngredientIcons

        for i7 = 1, 7 do
            v9 = IngredientIcons_3:FindFirstChild("Icon" .. i7)
            v11 = u337[v9]

            if v11 then
                for i8, i82 in ipairs(v11) do
                    i82:disconnect()
                end

                u337[v9] = nil
            end
        end
    end

    u336 = ItemIngredients.Visible

    if not a1:FindFirstChild("HideCost") then
        v5 = false
    else
        ItemIngredients.Visible = false
        v5 = true
        v4 = "???"
    end

    ItemInfo.ItemName.Text = v12
    ItemInfo.ItemName.TextScaled = 12 < (string.len(v12))
    ItemInfo.ItemCost.Text = v4
    ItemInfo.ItemDescription.Text = v16
    ItemInfo.ItemDescription.TextScaled = false
    ItemInfo.ItemDescription.TextScaled = not ItemInfo.ItemDescription.TextFits
    v1 = ItemPackages.CanGive(v13, v10)
    BuyButton_3.Transparency = 0
    GamepadTextLbl_3.TextScaled = false
    equippable = false
    u361 = false
    v6, v7 = ItemPackages.PurchaseExpiration(v13, v10)

    v_u_39(v6, v7)

    if not v1 then
        v7 = ItemPackages.Equippable(v13)

        if not v19 or not v19.Discount then
            ItemInfo.ItemCost.TextColor3 = u168
        else
            ItemInfo.ItemCost.TextColor3 = u178
        end

        u361 = false

        if not v7 then
            BuyButton_3.BackgroundColor3 = ScreenGui:FindFirstChild("BoxColorRed").Value
            BuyButton_3.BorderColor3 = ScreenGui:FindFirstChild("BorderColorRed").Value
            GamepadTextLbl_3.Text = "Purchased"
            equippable = false

            return
        end

        BuyButton_3.BackgroundColor3 = ScreenGui:FindFirstChild("BoxColorGreen").Value
        BuyButton_3.BorderColor3 = ScreenGui:FindFirstChild("BorderColorGreen").Value

        if not ItemPackages.PlayerHasEquipped(v13, v10) then
            GamepadTextLbl_3.Text = "Equip"
            equippable = true

            return
        end

        BuyButton_3.Transparency = 0.5
        GamepadTextLbl_3.Text = "Equipped"
        equippable = false

        return
    end

    if not v17 then
        ItemInfo.ItemCost.TextColor3 = u173
        GamepadTextLbl_3.Text = "Locked"
        BuyButton_3.BackgroundColor3 = ScreenGui:FindFirstChild("BoxColorRed").Value
        BuyButton_3.BorderColor3 = ScreenGui:FindFirstChild("BorderColorRed").Value
        u361 = false

        return
    end

    if not v14 then
        ItemInfo.ItemCost.TextColor3 = u168
        GamepadTextLbl_3.Text = v15 or "Not For Sale"
        BuyButton_3.BackgroundColor3 = ScreenGui:FindFirstChild("BoxColorRed").Value
        BuyButton_3.BorderColor3 = ScreenGui:FindFirstChild("BorderColorRed").Value
        u361 = false

        return
    end

    v6 = v19 ~= nil
    v1 = true

    if v6 then
        if not v19[1] then
            v6 = ItemPackages.PlayerHas(v19, v10)

            if v19.Category == "Honey" then
                v1 = v6
            end
        else
            v6 = true

            for i9, i92 in ipairs(v19) do
                if not ItemPackages.PlayerHas(i92, v10) then
                    if i92.Category == "Honey" then
                        v1 = false
                    end

                    if true then
                        v8 = if not v1 then u173 else u168
                        ItemInfo.ItemCost.TextColor3 = v8
                        GamepadTextLbl_3.Text = "Can't afford"
                        BuyButton_3.BackgroundColor3 = ScreenGui:FindFirstChild("BoxColorRed").Value
                        BuyButton_3.BorderColor3 = ScreenGui:FindFirstChild("BorderColorRed").Value
                        u361 = false

                        return
                    end

                    if v5 then
                        v8 = if not v1 then u173 else u168
                        ItemInfo.ItemCost.TextColor3 = v8
                    elseif not v1 then
                        ItemInfo.ItemCost.TextColor3 = u173
                    elseif not v19.Discount then
                        ItemInfo.ItemCost.TextColor3 = u168
                    else
                        ItemInfo.ItemCost.TextColor3 = u178
                    end

                    if not v19[1] then
                        GamepadTextLbl_3.Text = "Buy for " .. v4
                    else
                        GamepadTextLbl_3.Text = "Craft Item"
                    end

                    GamepadTextLbl_3.TextScaled = 18 <= (GamepadTextLbl_3.Text:len())
                    BuyButton_3.BackgroundColor3 = ScreenGui:FindFirstChild("BoxColorGreen").Value
                    BuyButton_3.BorderColor3 = ScreenGui:FindFirstChild("BorderColorGreen").Value
                    u361 = true

                    return
                end
            end
        end
    end

    if not v6 then
        v8 = if not v1 then u173 else u168
        ItemInfo.ItemCost.TextColor3 = v8
        GamepadTextLbl_3.Text = "Can't afford"
        BuyButton_3.BackgroundColor3 = ScreenGui:FindFirstChild("BoxColorRed").Value
        BuyButton_3.BorderColor3 = ScreenGui:FindFirstChild("BorderColorRed").Value
        u361 = false

        return
    end

    if v5 then
        v8 = if not v1 then u173 else u168
        ItemInfo.ItemCost.TextColor3 = v8
    elseif not v1 then
        ItemInfo.ItemCost.TextColor3 = u173
    elseif not v19.Discount then
        ItemInfo.ItemCost.TextColor3 = u168
    else
        ItemInfo.ItemCost.TextColor3 = u178
    end

    if not v19[1] then
        GamepadTextLbl_3.Text = "Buy for " .. v4
    else
        GamepadTextLbl_3.Text = "Craft Item"
    end

    GamepadTextLbl_3.TextScaled = 18 <= (GamepadTextLbl_3.Text:len())
    BuyButton_3.BackgroundColor3 = ScreenGui:FindFirstChild("BoxColorGreen").Value
    BuyButton_3.BorderColor3 = ScreenGui:FindFirstChild("BorderColorGreen").Value
    u361 = true
end

local u397 = false
local u398 = false

local function v_u_121(a1)
    -- Line: 619
    -- upvalues: u398 (ref), u397 (ref), u290 (ref), u291 (ref), u292 (ref), u361 (ref), Events (val), u161 (ref)
    -- upvalues: u162 (ref), ClientStatCache (val), v_u_113 (val), getShopItemAmount (val), Shop (val)
    -- upvalues: ItemPackages (val)
    if not u398 and not u397 then
        if u290 ~= nil and u291 ~= nil then
            local v1
            local LocalPlayer = game.Players.LocalPlayer
            local v2 = u291[u292]

            if v2 == nil then
                u397 = true
                wait(0.25)

                u397 = false

                return
            end

            local MenuDisplayOnly = v2:FindFirstChild("MenuDisplayOnly")

            if MenuDisplayOnly and MenuDisplayOnly:IsA("BoolValue") and MenuDisplayOnly.Value then
                local ItemType = v2:FindFirstChild("ItemType")

                if ItemType and ItemType:IsA("StringValue") and ItemType.Value == "Rebirth" and u361 then
                    u398 = true
                    task.wait(0.06)

                    v1 = Events.ClientCall("RebirthEvent", "Purchase")
                    u398 = false

                    if v1 then
                        u161 = v1.Status or u161
                        u162 = os.clock()
                    end

                    if v1 and v1.Success then
                        ClientStatCache:Update()
                        script.ChaChing:Play()
                    end

                    v_u_113(v2)
                end

                u397 = true
                task.wait(0.15)

                u397 = false

                return
            end

            local Value = v2.ItemType.Value
            v1 = {Category = v2.ItemCategory.Value, Type = Value}

            if v1.Category == "Accessory"
                and require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Backpacks")).Exists(Value) then
                v1.Category = "Backpack"
            end

            local v3 = getShopItemAmount(v2)

            if v3 ~= nil then
                v1.Amount = v3
            end

            if not u361 then
                if equippable and Events.ClientCall("ItemPackageEvent", "Equip", v1) then
                    v1.Mute = false
                    ItemPackages.Equip(v1, ClientStatCache:Get())
                    v_u_113(v2)
                end

                u397 = true
                wait(0.25)

                u397 = false

                return
            end

            Shop.Scroller.BuyButton.Transparency = 0.5
            u398 = true
            v3 = Events.ClientCall("ItemPackageEvent", "Purchase", v1)
            u398 = false

            if not v3 then
                Shop.Scroller.BuyButton.Transparency = 0
            else
                ClientStatCache:Update()
                script.ChaChing:Play()
                v_u_113(v2)
            end

            u397 = true
            wait(0.25)

            u397 = false

            return
        end

        u397 = true
        wait(0.08)

        u397 = false
    end
end

Shop.Scroller.BuyButton.MouseButton1Click:Connect(v_u_121)

local Init = script:WaitForChild("Init")

function Init.OnInvoke(a1, a2)
    -- Line: 702
    -- upvalues: LocalPlayer (ref), u290 (ref), Shop (val), u289 (ref), u291 (ref), CFrameValue (val), CameraTools (val)
    -- upvalues: u292 (ref), u293 (ref), v_u_113 (val), ActivateButton (val), ScreenGui (val), LeftButton (val)
    -- upvalues: Position (val), RightButton (val), Position_2 (val), v_u_121 (val), u312 (ref)
    LocalPlayer = a1
    u290 = script.ActiveShop.Value

    if u290 == nil then
        return "Default"
    end

    Shop.Visible = true
    u289 = false
    local Children = u290.Items:GetChildren()
    local v1 = #Children
    u291 = {}

    for i = 1, v1 do
        for i2, v in ipairs(Children) do
            if v:WaitForChild("Order").Value == i then
                table.insert(u291, v)
                break
            end
        end
    end

    local v2 = v1 > 1
    Shop.Scroller.LeftButton.Visible = v2
    Shop.Scroller.RightButton.Visible = v2
    v2 = u291[1]
    CFrameValue.Value = CFrame.new(v2.View.WorldPosition, v2.Position)
    CameraTools.CameraType = "Scriptable"
    u292 = 1
    u293 = 1

    v_u_113(u291[1])

    ActivateButton.TextBox.Text = "Leave Shop"
    ActivateButton.BackgroundColor3 = ScreenGui:FindFirstChild("BoxColorRed").Value
    ActivateButton.BorderColor3 = ScreenGui:FindFirstChild("BorderColorRed").Value

    require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("LocalCameraTools")).DisablePlayerMovement()

    v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").PlayerActivesGui).GetActive()

    if v1 then
        v1:Hide()
    end

    local UserInputService = game:GetService("UserInputService")
    v2 = game:GetService("GuiService")

    if require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Config")):WaitForChild("TestingConsts")).GAMEPAD then
        Shop.Scroller.BuyButton.GamepadIcon.Image = UserInputService:GetImageForKeyCode(Enum.KeyCode.ButtonA)
        Shop.Scroller.BuyButton.GamepadIcon.Visible = true
        Shop.Scroller.BuyButton.GamepadTextLbl.Visible = true
    elseif not v2:IsTenFootInterface() then
        Shop.Scroller.BuyButton.GamepadIcon.Visible = false
        Shop.Scroller.BuyButton.GamepadTextLbl.Visible = false
    else
        Shop.Scroller.BuyButton.GamepadIcon.Image = UserInputService:GetImageForKeyCode(Enum.KeyCode.ButtonA)
        Shop.Scroller.BuyButton.GamepadIcon.Visible = true
        Shop.Scroller.BuyButton.GamepadTextLbl.Visible = true
    end

    Shop.Scroller.DPadLeftIcon.Visible = false
    Shop.Scroller.DPadRightIcon.Visible = false

    if UserInputService.GamepadEnabled then
        v2 = game:GetService("ContextActionService")
        local DPadLeft = Enum.KeyCode.DPadLeft

        v2:BindAction(
            "ShopGamepadLeftButton",
            function(a1, a2, a3)
                -- Line: 757
                -- upvalues: Shop (upval), u293 (upval), LeftButton (upval), Position (upval)
                if not Shop.Visible then
                    return Enum.ContextActionResult.Pass
                end

                if a2 == Enum.UserInputState.Begin then
                    u293 = u293 - 1
                    LeftButton.ImageLabel.Position = Position + UDim2.new(-0.25, 0, 0, 0)
                    local v1 = Position

                    LeftButton.ImageLabel:TweenPosition(v1, "Out", "Quad", 0.2, true)
                end
            end,
            false,
            DPadLeft
        )

        local DPadRight = Enum.KeyCode.DPadRight
        v2:BindAction(
            "ShopGamepadRightButton",
            function(a1, a2, a3)
                -- Line: 768
                -- upvalues: Shop (upval), u293 (upval), RightButton (upval), Position_2 (upval)
                if not Shop.Visible then
                    return Enum.ContextActionResult.Pass
                end

                if a2 == Enum.UserInputState.Begin then
                    u293 = u293 + 1
                    RightButton.ImageLabel.Position = Position_2 + UDim2.new(0.25, 0, 0, 0)
                    local v1 = Position_2

                    RightButton.ImageLabel:TweenPosition(v1, "Out", "Quad", 0.2, true)
                end
            end,
            false,
            DPadRight
        )

        local ButtonA_2 = Enum.KeyCode.ButtonA
        v2:BindAction(
            "ShopGamepadBuyButton",
            function(a1, a2, a3) -- Line: 779; upvalues: Shop (upval), v_u_121 (upval)
                if not Shop.Visible then
                    return Enum.ContextActionResult.Pass
                end

                if a2 == Enum.UserInputState.Begin then
                    v_u_121(a3)
                end
            end,
            false,
            ButtonA_2
        )

        local ButtonB = Enum.KeyCode.ButtonB
        v2:BindAction(
            "ShopGamepadExitButton",
            function(a1, a2, a3) -- Line: 788; upvalues: Shop (upval), u289 (upval)
                if not Shop.Visible or a2 ~= Enum.UserInputState.Begin then
                    return Enum.ContextActionResult.Pass
                end

                u289 = true
            end,
            false,
            ButtonB
        )

        local u268 = os.clock()
        local u269 = 0
        local u270 = 0
        u312 = UserInputService.InputChanged:Connect(function(a1, a2)
            -- Line: 801
            -- upvalues: u268 (val), u269 (ref), u270 (ref), u293 (upval), LeftButton (upval), Position (upval)
            -- upvalues: RightButton (upval), Position_2 (upval)
            local v1

            if a1.UserInputType ~= Enum.UserInputType.Gamepad1
                or a1.KeyCode ~= Enum.KeyCode.Thumbstick1 then
                return
            end

            local GuiService = game:GetService("GuiService")

            if GuiService.GuiNavigationEnabled and GuiService.SelectedObject ~= nil then
                return
            end

            if game.GamepadService.GamepadCursorEnabled then
                return
            end

            local v2 = os.clock()

            if v2 - u268 < 0.25 or v2 - u269 < 0.01 then
                return
            end

            u269 = v2
            local X = a1.Position.X

            if (math.abs(X)) < 0.5 then
                u270 = 0
                return
            end

            local v3 = math.sign(X)

            if v3 == u270 then
                return
            end

            u270 = v3

            if v3 < 0 then
                u293 = u293 - 1
                LeftButton.ImageLabel.Position = Position + UDim2.new(-0.25, 0, 0, 0)
                v1 = Position

                LeftButton.ImageLabel:TweenPosition(v1, "Out", "Quad", 0.2, true)

                return
            end

            u293 = u293 + 1
            RightButton.ImageLabel.Position = Position_2 + UDim2.new(0.25, 0, 0, 0)
            v1 = Position_2

            RightButton.ImageLabel:TweenPosition(v1, "Out", "Quad", 0.2, true)
        end)
    end
end

local u429 = nil
local Update = script:WaitForChild("Update")

function Update.OnInvoke(a1, a2)
    -- Line: 851
    -- upvalues: u289 (ref), u291 (ref), LocalPlayer (ref), u293 (ref), u292 (ref), u429 (ref), TweenService (val)
    -- upvalues: CFrameValue (val), u206 (val), v_u_113 (val), CameraTools (val)
    if not u289 and u291 then
        local Value = script.ActiveShop.Value

        if Value == nil then
            return "Default"
        end

        if require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("WorldAndToys")):WaitForChild("Activatables")).GetTarget()
            ~= Value then
            script.ActiveShop.Value = nil
            return "Default"
        end

        LocalPlayer = a1

        if u291 then
            u293 = math.floor((u293 - 1) % #u291) + 1

            if u293 ~= u292 then
                u292 = u293
                local v1 = u291[u292]
                u429 = TweenService:Create(
                    CFrameValue,
                    u206,
                    {Value = CFrame.new(v1.View.WorldPosition, v1.Position)}
                )

                u429:Play()
            end

            v_u_113(u291[u292])
        end

        CameraTools.CFrame = CFrameValue.Value

        return
    end

    script.ActiveShop.Value = nil

    return "Default"
end

function script.Close.OnInvoke(a1, a2) -- Line: 881; upvalues: Shop (val), u429 (ref), u312 (ref)
    Shop.Visible = false
    local Character = a1.Character
    local Humanoid = false

    if Character ~= nil then
        Humanoid = Character:FindFirstChild("Humanoid")
    end

    if Humanoid then
        Humanoid:ChangeState(Enum.HumanoidStateType.PlatformStanding)
    end

    require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("LocalCameraTools")).EnablePlayerMovement()

    if u429 ~= nil then
        u429:Cancel()

        u429 = nil
    end

    if u312 then
        u312:Disconnect()

        u312 = nil
    end

    local v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").PlayerActivesGui).GetActive()

    if v1 then
        v1:Reveal()
    end

    if game:GetService("UserInputService").GamepadEnabled then
        local ContextActionService = game:GetService("ContextActionService")
        ContextActionService:UnbindAction("ShopGamepadRightButton")
        ContextActionService:UnbindAction("ShopGamepadLeftButton")
        ContextActionService:UnbindAction("ShopGamepadBuyButton")
        ContextActionService:UnbindAction("ShopGamepadExitButton")
    end
end