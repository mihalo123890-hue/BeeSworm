--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Gui.CharacterGui
-- Decompile time: 4.46 ms

local u0 = {}

function u0.ClientInit() -- Line: 2
    require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events")).ClientListen(
        "CharacterGuiEvent",
        function(a1, a2, a3) -- Line: 4
            characterGuiModule.DisplayPopUp(a1, a2, a3)
        end
    )
end

function u0.Fetch(a1) -- Line: 9
    if not a1 then
        return nil
    end

    if typeof(a1) ~= "Vector3" then
        if a1:FindFirstChild("Head") then
            if a1.Head:FindFirstChild("GuiAttachment") then
                return (a1.Head.GuiAttachment:FindFirstChild("Gui")), true
            end

            return nil
        end

        return nil
    end

    local Attachment = Instance.new("Attachment")
    local Baseplate = game.Workspace.Baseplate
    Attachment.Name = "GuiAttachment"
    Attachment.Parent = Baseplate
    Attachment.Position = a1 - Baseplate.Position
    local v1 = script.Gui:Clone()
    v1.Parent = Attachment

    return v1, false
end

function u0.Make(a1) -- Line: 33
    local v1, v2 = characterGuiModule.Fetch(a1)

    if v1 then
        return v1, v2
    end

    if a1 and a1:FindFirstChild("Head") then
        local GuiAttachment = a1.Head:FindFirstChild("GuiAttachment")

        if not GuiAttachment then
            GuiAttachment = Instance.new("Attachment")
            GuiAttachment.Name = "GuiAttachment"
            GuiAttachment.Position = Vector3.new(0, 2.5, 0)
            GuiAttachment.Parent = a1.Head
        end

        v1 = script.Gui:Clone()
        v1.Parent = GuiAttachment

        return v1, true
    end

    return nil
end

local function frame2(a1, a2, a3, a4) -- Line: 54
    local v1
    local TweenService = game:GetService("TweenService")
    local v2 = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

    TweenService:Create(
        a1,
        v2,
        {ImageTransparency = 0}
    ):Play()

    if not (if not a1 then false else a1:IsDescendantOf(workspace)) then
        return
    end

    a1:TweenSizeAndPosition(UDim2.new(1.3, 0, 1.3, 0), UDim2.new(-0.15, 0, -0.4, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.15, true, nil)
    wait(0.25)

    if not (if not a1 then false else a1:IsDescendantOf(workspace)) then
        return
    end

    a1.Size = UDim2.new(1, 0, 1, 0)
    a1:TweenSize(UDim2.new(1.3, 0, 1.3, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 0.5, true, nil)

    local Size = (if not a2 then script.WaxFailMark:Clone() else script.WaxSuccessMark:Clone()).Size
    v1.Size = UDim2.new(0, 0, 0, 0)
    v1.Visible = true
    v1.Parent = a1

    v1:TweenSize(Size, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 1, true, nil)
    wait(1)

    if not (if not a1 then false else a1:IsDescendantOf(workspace)) then
        return
    end

    v1:TweenSize(UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.1, true, nil)
    a1:TweenSizeAndPosition(UDim2.new(1, 0, 1, 0), UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.12, true, nil)

    TweenService:Create(
        a1,
        v2,
        {ImageTransparency = 1}
    ):Play()

    wait(0.2)

    if a3 then
        a1:Destroy()
        return
    end

    a4.Parent:Destroy()
end

function u0.DisplayPopUp(a1, a2, a3) -- Line: 118; upvalues: u0 (val), frame2 (val)
    local u6, u7 = u0.Make(a1)

    if not u6 then
        return nil
    end

    local u11 = u6.ImageLabel:Clone()
    u11.Parent = u6
    u11.Image = a2

    if not (if not u11 then false else u11:IsDescendantOf(workspace)) then
        return
    end

    if a3 == "DoublePop" then
        task.spawn(function() -- Line: 133; upvalues: u11 (val), u7 (val), u6 (val)
            if not (if not u11 then false else u11:IsDescendantOf(workspace)) then
                return
            end

            local v1 = game:GetService("TweenService")
            local v2 = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

            v1:Create(
                u11,
                v2,
                {ImageTransparency = 0}
            ):Play()

            u11:TweenSizeAndPosition(UDim2.new(1.3, 0, 1.3, 0), UDim2.new(-0.15, 0, -0.4, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.12, true, nil)
            wait(0.12)

            if not (if not u11 then false else u11:IsDescendantOf(workspace)) then
                return
            end

            u11:TweenSizeAndPosition(UDim2.new(1.1, 0, 1.1, 0), UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.1, true, nil)
            wait(0.1)

            if not (if not u11 then false else u11:IsDescendantOf(workspace)) then
                return
            end

            u11:TweenSizeAndPosition(UDim2.new(1.3, 0, 1.3, 0), UDim2.new(-0.15, 0, -0.4, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.15, true, nil)
            wait(0.25)

            if not (if not u11 then false else u11:IsDescendantOf(workspace)) then
                return
            end

            u11:TweenSizeAndPosition(UDim2.new(1, 0, 1, 0), UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.12, true, nil)

            v1:Create(
                u11,
                v2,
                {ImageTransparency = 1}
            ):Play()

            wait(0.2)

            if u7 then
                u11:Destroy()
                return
            end

            u6.Parent:Destroy()
        end)
        return u11
    end

    if a3 == "SinglePop" then
        task.spawn(function() -- Line: 203; upvalues: u11 (val), u7 (val), u6 (val)
            if not (if not u11 then false else u11:IsDescendantOf(workspace)) then
                return
            end

            local v1 = game:GetService("TweenService")
            local v2 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

            v1:Create(
                u11,
                v2,
                {ImageTransparency = 0}
            ):Play()

            u11:TweenSizeAndPosition(UDim2.new(1.3, 0, 1.3, 0), UDim2.new(-0.15, 0, -0.4, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 0.5, true, nil)
            wait(0.44)

            if not (if not u11 then false else u11:IsDescendantOf(workspace)) then
                return
            end

            u11:TweenSizeAndPosition(UDim2.new(1, 0, 1, 0), UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.15, true, nil)

            v1:Create(
                u11,
                v2,
                {ImageTransparency = 1}
            ):Play()

            wait(0.2)

            if u7 then
                u11:Destroy()
                return
            end

            u6.Parent:Destroy()
        end)
        return u11
    end

    if a3 == "LongDisplay" then
        task.spawn(function() -- Line: 247; upvalues: u11 (val), u7 (val), u6 (val)
            local TweenService = game:GetService("TweenService")
            local v1 = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

            TweenService:Create(
                u11,
                v1,
                {ImageTransparency = 0}
            ):Play()

            if not (if not u11 then false else u11:IsDescendantOf(workspace)) then
                return
            end

            u11:TweenSizeAndPosition(UDim2.new(1.3, 0, 1.3, 0), UDim2.new(-0.15, 0, -0.4, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.15, true, nil)
            wait(1.5)

            if not (if not u11 then false else u11:IsDescendantOf(workspace)) then
                return
            end

            u11:TweenSizeAndPosition(UDim2.new(1, 0, 1, 0), UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.12, true, nil)

            TweenService:Create(
                u11,
                v1,
                {ImageTransparency = 1}
            ):Play()

            wait(0.2)

            if u7 then
                u11:Destroy()
                return
            end

            u6.Parent:Destroy()
        end)
        return u11
    end

    if a3 == "LargeLongDisplay" then
        task.spawn(function() -- Line: 291; upvalues: u11 (val), u7 (val), u6 (val)
            local TweenService = game:GetService("TweenService")
            local v1 = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

            if not (if not u11 then false else u11:IsDescendantOf(workspace)) then
                return
            end

            TweenService:Create(
                u11,
                v1,
                {ImageTransparency = 0}
            ):Play()

            u11:TweenSizeAndPosition(UDim2.new(2.8, 0, 2.8, 0), UDim2.new(-0.7, 0, -0.4, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.15, true, nil)
            wait(2)

            if not (if not u11 then false else u11:IsDescendantOf(workspace)) then
                return
            end

            u11:TweenSizeAndPosition(UDim2.new(1, 0, 1, 0), UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.12, true, nil)

            TweenService:Create(
                u11,
                v1,
                {ImageTransparency = 1}
            ):Play()

            wait(0.2)

            if u7 then
                u11:Destroy()
                return
            end

            u6.Parent:Destroy()
        end)
        return u11
    end

    if a3 == "SpinIn" then
        task.spawn(function() -- Line: 335; upvalues: u11 (val), u7 (val), u6 (val)
            u11.ImageTransparency = 0
            u11.AnchorPoint = Vector2.new(0.5, 0.5)
            u11.Position = UDim2.new(0.5, 0, 0, 0)

            game:GetService("TweenService")
            TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

            u11.Size = UDim2.new(0, 0, 1.3, 0)
            u11:TweenSize(UDim2.new(1.3, 0, 1.3, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true, nil)
            wait(1.5)

            if not (if not u11 then false else u11:IsDescendantOf(workspace)) then
                return
            end

            u11:TweenSize(UDim2.new(0, 0, 1.3, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.2, true, nil)
            wait(0.2)

            if u7 then
                u11:Destroy()
                return
            end

            u6.Parent:Destroy()
        end)
        return u11
    end

    if a3 == "WaxSuccess" then
        task.spawn(function() -- Line: 366; upvalues: frame2 (upval), u11 (val), u7 (val), u6 (val)
            frame2(u11, true, u7, u6)
        end)
        return u11
    end

    if a3 == "WaxFail" then
        task.spawn(function() -- Line: 372; upvalues: frame2 (upval), u11 (val), u7 (val), u6 (val)
            frame2(u11, false, u7, u6)
        end)
        return u11
    end

    task.spawn(function() -- Line: 378; upvalues: u11 (val), u7 (val), u6 (val)
        local TweenService = game:GetService("TweenService")
        local v1 = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

        TweenService:Create(
            u11,
            v1,
            {ImageTransparency = 0}
        ):Play()

        u11:TweenSizeAndPosition(UDim2.new(1.3, 0, 1.3, 0), UDim2.new(-0.15, 0, -0.4, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.15, true, nil)
        wait(0.75)

        if not u11.Parent then
            return
        end

        u11:TweenSizeAndPosition(UDim2.new(1, 0, 1, 0), UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.12, true, nil)

        TweenService:Create(
            u11,
            v1,
            {ImageTransparency = 1}
        ):Play()

        wait(0.2)

        if u7 then
            u11:Destroy()
            return
        end

        u6.Parent:Destroy()
    end)

    return u11
end

function u0.Make(a1) -- Line: 414; upvalues: u0 (val)
    local v1, v2 = u0.Fetch(a1)

    if v1 then
        return v1, v2
    end

    if a1 and a1:FindFirstChild("Head") then
        local GuiAttachment = a1.Head:FindFirstChild("GuiAttachment")

        if not GuiAttachment then
            GuiAttachment = Instance.new("Attachment")
            GuiAttachment.Name = "GuiAttachment"
            GuiAttachment.Position = Vector3.new(0, 2.5, 0)
            GuiAttachment.Parent = a1.Head
        end

        v1 = script.Gui:Clone()
        v1.Parent = GuiAttachment

        return v1, true
    end

    return nil
end

function u0.ClientInit() -- Line: 434; upvalues: u0 (val)
    (require(((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events")))).ClientListen(
        "CharacterGuiEvent",
        function(a1, a2, a3) -- Line: 435; upvalues: u0 (upval)
            u0.DisplayPopUp(a1, a2, a3)
        end
    )
end

return u0