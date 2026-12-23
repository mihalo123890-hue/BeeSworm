--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Gui.CameraBlur
-- Decompile time: 1.98 ms

local v1 = {}
local Lighting = game:FindFirstChild("Lighting")
local u6 = {}
local u7 = nil
local u8 = nil
local u9 = nil
local u10 = nil
local u11 = 0

function v1.BlurCounter() -- Line: 9
end

function v1.Enable(a1, a2) -- Line: 10; upvalues: u6 (val), u7 (ref), u11 (ref), u8 (ref), u10 (ref), Lighting (val)
    if a1 and u6[a1] then
        return
    end

    u6[a1] = {BlurShadePressCallback = a2}

    if not u7 then
        local v1
        u7 = true
        u11 = u11 + 1

        if not u8 then
            u8 = Instance.new("BlurEffect")
            v1 = true
        else
            v1 = nil
        end

        local BlurShade = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("ScreenInfo")).GetScreenGui():FindFirstChild("BlurShade", true)
        BlurShade.Visible = true

        if not u10 then
            local u47 = false
            u10 = BlurShade.MouseButton1Click:Connect(function() -- Line: 32; upvalues: u47 (ref), u6 (upval)
                if not u47 then
                    u47 = true

                    for k, v in pairs(u6) do
                        if v.BlurShadePressCallback then
                            v.BlurShadePressCallback()
                        end
                    end

                    wait(0.1)

                    u47 = false
                end
            end)
        end

        u8.Size = 0
        u8.Enabled = true
        local v2 = (require(((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("NumberTween")))).new({
            Start = 0,
            Goal = 1,
            Dur = 0.08,
            EasingStyle = Enum.EasingStyle.Quad,
            EasingDir = Enum.EasingDirection.Out,
            OnUpdate = function(a1) -- Line: 54; upvalues: u7 (upval), u8 (upval), BlurShade (val)
                if u7 then
                    u8.Size = a1 * 24
                    BlurShade.BackgroundTransparency = 1 - a1 * 0.5
                end
            end,
        })

        if v1 then
            u8.Parent = Lighting
        end

        v2:Play()
    end
end

function v1.RemoveCloseCallback(a1) -- Line: 69; upvalues: u9 (ref)
    if u9 then
        u9[a1] = nil
        local v1 = false

        for k, v in pairs(u9) do
            v1 = true
            break
        end

        if not v1 then
            u9 = false
        end
    end
end

function v1.Disable(a1) -- Line: 83; upvalues: u6 (val), u7 (ref), u10 (ref), u8 (ref)
    if a1 == nil then
        for k, v in pairs(u6) do
            if v.BlurShadePressCallback then
                pcall(v.BlurShadePressCallback)
            end

            u6[k] = nil
        end
    else
        local v1 = u6[a1]

        if v1 and v1.BlurShadePressCallback then
            pcall(v1.BlurShadePressCallback)
        end

        u6[a1] = nil
    end

    for k2, i in pairs(u6) do
        return
    end

    if u7 then
        u7 = false

        if u10 then
            u10:Disconnect()

            u10 = nil
        end

        if u8 then
            local BlurShade = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("ScreenInfo")).GetScreenGui():FindFirstChild("BlurShade", true)
            local Size = u8.Size

            ;(require(((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("NumberTween")))).new({
                Start = 0,
                Goal = 1,
                Dur = 0.08,
                EasingStyle = Enum.EasingStyle.Quad,
                EasingDir = Enum.EasingDirection.Out,
                OnUpdate = function(a1) -- Line: 118; upvalues: u7 (upval), u8 (upval), Size (val), BlurShade (val)
                    if not u7 then
                        u8.Size = Size - a1 * Size
                        BlurShade.BackgroundTransparency = 0.5 + a1 * 0.5
                    end
                end,
                OnComplete = function() -- Line: 124; upvalues: u7 (upval), u8 (upval), BlurShade (val)
                    if not u7 then
                        u8.Enabled = false
                        BlurShade.Visible = false
                    end
                end,
            }):Play()
        end
    end
end

function v1.DisableAll() -- Line: 134; upvalues: u6 (val), u7 (ref), u10 (ref), u8 (ref)
    for k, v in pairs(u6) do
        if v.BlurShadePressCallback then
            v.BlurShadePressCallback()
        end

        u6[k] = nil
    end

    if not u7 then
        return
    end

    u7 = false

    if u10 then
        u10:Disconnect()

        u10 = nil
    end

    if not u8 then
        print("no blur effect")
        return
    end

    local BlurShade = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("ScreenInfo")).GetScreenGui():FindFirstChild("BlurShade", true)
    local Size = u8.Size

    ;(require(((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("NumberTween")))).new({
        Start = 0,
        Goal = 1,
        Dur = 0.08,
        EasingStyle = Enum.EasingStyle.Quad,
        EasingDir = Enum.EasingDirection.Out,
        OnUpdate = function(a1) -- Line: 157; upvalues: u7 (upval), u8 (upval), Size (val), BlurShade (val)
            if not u7 then
                u8.Size = Size - a1 * Size
                BlurShade.BackgroundTransparency = 0.5 + a1 * 0.5
            end
        end,
        OnComplete = function() -- Line: 164; upvalues: u7 (upval), u8 (upval), BlurShade (val)
            if not u7 then
                u8.Enabled = false
                BlurShade.Visible = false
            end
        end,
    }):Play()
end

return v1