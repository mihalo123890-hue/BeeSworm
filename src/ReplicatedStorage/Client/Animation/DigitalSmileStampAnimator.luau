--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Animation.DigitalSmileStampAnimator
-- Decompile time: 1.85 ms

local RunService = game:GetService("RunService")
local v1 = {}
local u10 = Color3.new(0, 0.1, 0)
local u15 = Color3.new(0, 0.2, 0)
local u16 = {}
local u17 = {}
local u18 = nil
local u19 = 0

local function getTopTexture(a1) -- Line: 14
    local TopTexture = a1:FindFirstChild("TopTexture")

    if not TopTexture then
        return nil
    end

    if not TopTexture:IsA("Decal") and not TopTexture:IsA("Texture") then
        return nil
    end

    return TopTexture
end

local function rememberOriginalState(a1) -- Line: 22; upvalues: u16 (val)
    local v1

    if u16[a1] then
        return
    end

    local TopTexture = a1:FindFirstChild("TopTexture")
    local v2 = {
        Color = a1.Color,
        TopTexture = if not TopTexture then
            nil
        else
            if TopTexture:IsA("Decal") then
                TopTexture
            else
                if not TopTexture:IsA("Texture") then nil else TopTexture,
    }
    v2.TopTextureColor = v1 and v1.Color3 or nil
    u16[a1] = v2
end

local function applyStampVisual(a1) -- Line: 35; upvalues: u10 (val), u15 (val)
    a1.Color = u10
    local TopTexture = a1:FindFirstChild("TopTexture")
    local v1 = if not TopTexture then
        nil
    else
        if TopTexture:IsA("Decal") then
            TopTexture
        else
            if not TopTexture:IsA("Texture") then nil else TopTexture

    if v1 then
        v1.Color3 = u15
    end
end

local function restoreStampVisual(a1) -- Line: 44; upvalues: u16 (val), u17 (val)
    local v1 = u16[a1]
    u16[a1] = nil
    u17[a1] = nil

    if v1 and a1 and a1.Parent then
        a1.Color = v1.Color
        local TopTexture = v1.TopTexture

        if TopTexture and TopTexture.Parent then
            local TopTextureColor = v1.TopTextureColor or Color3.new(1, 1, 1)
            TopTexture.Color3 = TopTextureColor

            return
        end

        local TopTexture_2 = a1:FindFirstChild("TopTexture")
        local v2 = if not TopTexture_2 then
            nil
        else
            if TopTexture_2:IsA("Decal") then
                TopTexture_2
            else
                if not TopTexture_2:IsA("Texture") then nil else TopTexture_2

        if v2 then
            local TopTextureColor_2 = v1.TopTextureColor or Color3.new(1, 1, 1)
            v2.Color3 = TopTextureColor_2
        end
    end
end

local function maintainActiveStamps(a1)
    -- Line: 66
    -- upvalues: u19 (ref), u17 (val), restoreStampVisual (val), u10 (val), u15 (val), u18 (ref)
    local TopTexture, v1
    u19 = u19 + a1

    if u19 < 0.1 then
        return
    end

    u19 = 0
    local v2 = os.clock()
    local v3 = false

    for k, v in pairs(u17) do
        if not k or not k.Parent then
            restoreStampVisual(k)
        elseif not (v <= v2) then
            v3 = true
            k.Color = u10
            TopTexture = k:FindFirstChild("TopTexture")
            v1 = if not TopTexture then
                nil
            else
                if TopTexture:IsA("Decal") then
                    TopTexture
                else
                    if not TopTexture:IsA("Texture") then nil else TopTexture

            if v1 then
                v1.Color3 = u15
            end
        else
            restoreStampVisual(k)
        end
    end

    if not v3 and u18 then
        u18:Disconnect()

        u18 = nil
    end
end

local function ensureMaintainLoop()
    -- Line: 90
    -- upvalues: u18 (ref), u19 (ref), RunService (val), maintainActiveStamps (val)
    if u18 then
        return
    end

    u19 = 0
    u18 = RunService.Heartbeat:Connect(maintainActiveStamps)
end

function v1.Show(a1, a2)
    -- Line: 98
    -- upvalues: u16 (val), u17 (val), u10 (val), u15 (val), u18 (ref), u19 (ref), RunService (val)
    -- upvalues: maintainActiveStamps (val)
    local TopTexture, TopTexture_2, v1, v2

    if type(a1) ~= "table" then
        return 0
    end

    local v3 = math.max(0.1, (tonumber(a2)) or 10)
    v3 = os.clock() + v3
    local v4 = 0

    for i, v in ipairs(a1) do
        if typeof(v) == "Instance" and v:IsA("BasePart") and v.Parent then
            if not u16[v] then
                TopTexture = v:FindFirstChild("TopTexture")
                v2 = if not TopTexture then
                    nil
                else
                    if TopTexture:IsA("Decal") then
                        TopTexture
                    else
                        if not TopTexture:IsA("Texture") then nil else TopTexture
                v1 = {Color = v.Color, TopTexture = v2}
                v1.TopTextureColor = v2 and v2.Color3 or nil
                u16[v] = v1
            end

            v1 = u17[v] or 0
            u17[v] = (math.max(v1, v3))
            v.Color = u10
            TopTexture_2 = v:FindFirstChild("TopTexture")
            v2 = if not TopTexture_2 then
                nil
            else
                if TopTexture_2:IsA("Decal") then
                    TopTexture_2
                else
                    if not TopTexture_2:IsA("Texture") then nil else TopTexture_2

            if v2 then
                v2.Color3 = u15
            end

            v4 = v4 + 1
        end
    end

    if v4 > 0 then
        if u18 then
            return v4
        end

        u19 = 0
        u18 = RunService.Heartbeat:Connect(maintainActiveStamps)
    end

    return v4
end

return v1