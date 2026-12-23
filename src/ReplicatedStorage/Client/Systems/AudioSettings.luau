--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Systems.AudioSettings
-- Decompile time: 4.92 ms

local u0 = {}
local SoundService = game:GetService("SoundService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ClientStatCache = require(((ReplicatedStorage:WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache"))
local Events = require(((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))
local u39 = false
local u40 = nil
local u41 = nil
local MusicPlayer = ((ReplicatedStorage:WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("MusicPlayer")

local function ensureSoundGroup(a1) -- Line: 18; upvalues: SoundService (val)
    local v1 = SoundService:FindFirstChild(a1)

    if v1 and v1:IsA("SoundGroup") then
        return v1
    end

    if v1 then
        v1:Destroy()
    end

    local SoundGroup = Instance.new("SoundGroup")
    SoundGroup.Name = a1
    SoundGroup.Volume = 1
    SoundGroup.Parent = SoundService

    return SoundGroup
end

local function ensureGroups() -- Line: 34; upvalues: u40 (ref), SoundService (val), u41 (ref)
    local v1 = u40

    if not v1 then
        local BSSMusic = SoundService:FindFirstChild("BSSMusic")

        if not BSSMusic or not BSSMusic:IsA("SoundGroup") then
            if BSSMusic then
                BSSMusic:Destroy()
            end

            local SoundGroup = Instance.new("SoundGroup")
            SoundGroup.Name = "BSSMusic"
            SoundGroup.Volume = 1
            SoundGroup.Parent = SoundService
            v1 = SoundGroup
        else
            v1 = BSSMusic
        end
    end

    u40 = v1
    v1 = u41

    if not v1 then
        local BSSSoundEffects = SoundService:FindFirstChild("BSSSoundEffects")

        if not BSSSoundEffects or not BSSSoundEffects:IsA("SoundGroup") then
            if BSSSoundEffects then
                BSSSoundEffects:Destroy()
            end

            local SoundGroup_2 = Instance.new("SoundGroup")
            SoundGroup_2.Name = "BSSSoundEffects"
            SoundGroup_2.Volume = 1
            SoundGroup_2.Parent = SoundService
            v1 = SoundGroup_2
        else
            v1 = BSSSoundEffects
        end
    end

    return u40, v1
end

local function readMutedSetting() -- Line: 40; upvalues: ClientStatCache (val)
    local v1 = ClientStatCache:Peek()
    local v2 = false

    if v1 ~= nil then
        v2 = false

        if type(v1.Settings) == "table" then
            v2 = v1.Settings.SoundEffectsMuted == true
        end
    end

    return v2
end

local function applyMutedSetting()
    -- Line: 47
    -- upvalues: u40 (ref), SoundService (val), u41 (ref), ClientStatCache (val)
    local v1 = u40

    if not v1 then
        local BSSMusic = SoundService:FindFirstChild("BSSMusic")

        if not BSSMusic or not BSSMusic:IsA("SoundGroup") then
            if BSSMusic then
                BSSMusic:Destroy()
            end

            local SoundGroup = Instance.new("SoundGroup")
            SoundGroup.Name = "BSSMusic"
            SoundGroup.Volume = 1
            SoundGroup.Parent = SoundService
            v1 = SoundGroup
        else
            v1 = BSSMusic
        end
    end

    u40 = v1
    v1 = u41

    if not v1 then
        local BSSSoundEffects = SoundService:FindFirstChild("BSSSoundEffects")

        if not BSSSoundEffects or not BSSSoundEffects:IsA("SoundGroup") then
            if BSSSoundEffects then
                BSSSoundEffects:Destroy()
            end

            local SoundGroup_2 = Instance.new("SoundGroup")
            SoundGroup_2.Name = "BSSSoundEffects"
            SoundGroup_2.Volume = 1
            SoundGroup_2.Parent = SoundService
            v1 = SoundGroup_2
        else
            v1 = BSSSoundEffects
        end
    end

    v1 = v1
    local v2 = ClientStatCache:Peek()
    local v3 = false

    if v2 ~= nil then
        v3 = false

        if type(v2.Settings) == "table" then
            v3 = v2.Settings.SoundEffectsMuted == true
        end
    end

    v1.Volume = if not v3 then 1 else 0
    u40.Volume = 1
end

function u0.AssignMusic(a1) -- Line: 53; upvalues: u40 (ref), SoundService (val), u41 (ref)
    if a1 and a1:IsA("Sound") then
        local v1 = u40

        if not v1 then
            local BSSMusic = SoundService:FindFirstChild("BSSMusic")

            if not BSSMusic or not BSSMusic:IsA("SoundGroup") then
                if BSSMusic then
                    BSSMusic:Destroy()
                end

                local SoundGroup = Instance.new("SoundGroup")
                SoundGroup.Name = "BSSMusic"
                SoundGroup.Volume = 1
                SoundGroup.Parent = SoundService
                v1 = SoundGroup
            else
                v1 = BSSMusic
            end
        end

        u40 = v1
        v1 = u41

        if not v1 then
            local BSSSoundEffects = SoundService:FindFirstChild("BSSSoundEffects")

            if not BSSSoundEffects or not BSSSoundEffects:IsA("SoundGroup") then
                if BSSSoundEffects then
                    BSSSoundEffects:Destroy()
                end

                local SoundGroup_2 = Instance.new("SoundGroup")
                SoundGroup_2.Name = "BSSSoundEffects"
                SoundGroup_2.Volume = 1
                SoundGroup_2.Parent = SoundService
                v1 = SoundGroup_2
            else
                v1 = BSSSoundEffects
            end
        end

        u41 = v1
        a1:SetAttribute("BSSMusic", true)

        a1.SoundGroup = u40

        return a1
    end

    return a1
end

function u0.AssignSoundEffect(a1) -- Line: 63; upvalues: u40 (ref), SoundService (val), u41 (ref)
    if a1 and a1:IsA("Sound") then
        local v1 = u40

        if not v1 then
            local BSSMusic = SoundService:FindFirstChild("BSSMusic")

            if not BSSMusic or not BSSMusic:IsA("SoundGroup") then
                if BSSMusic then
                    BSSMusic:Destroy()
                end

                local SoundGroup = Instance.new("SoundGroup")
                SoundGroup.Name = "BSSMusic"
                SoundGroup.Volume = 1
                SoundGroup.Parent = SoundService
                v1 = SoundGroup
            else
                v1 = BSSMusic
            end
        end

        u40 = v1
        v1 = u41

        if not v1 then
            local BSSSoundEffects = SoundService:FindFirstChild("BSSSoundEffects")

            if not BSSSoundEffects or not BSSSoundEffects:IsA("SoundGroup") then
                if BSSSoundEffects then
                    BSSSoundEffects:Destroy()
                end

                local SoundGroup_2 = Instance.new("SoundGroup")
                SoundGroup_2.Name = "BSSSoundEffects"
                SoundGroup_2.Volume = 1
                SoundGroup_2.Parent = SoundService
                v1 = SoundGroup_2
            else
                v1 = BSSSoundEffects
            end
        end

        a1:SetAttribute("BSSMusic", nil)

        a1.SoundGroup = v1

        return a1
    end

    return a1
end

function u0.Classify(a1) -- Line: 73; upvalues: u40 (ref), SoundService (val), u41 (ref), MusicPlayer (val)
    if a1 and a1:IsA("Sound") then
        local v1 = u40

        if not v1 then
            local BSSMusic = SoundService:FindFirstChild("BSSMusic")

            if not BSSMusic or not BSSMusic:IsA("SoundGroup") then
                if BSSMusic then
                    BSSMusic:Destroy()
                end

                local SoundGroup = Instance.new("SoundGroup")
                SoundGroup.Name = "BSSMusic"
                SoundGroup.Volume = 1
                SoundGroup.Parent = SoundService
                v1 = SoundGroup
            else
                v1 = BSSMusic
            end
        end

        u40 = v1
        v1 = u41

        if not v1 then
            local BSSSoundEffects = SoundService:FindFirstChild("BSSSoundEffects")

            if not BSSSoundEffects or not BSSSoundEffects:IsA("SoundGroup") then
                if BSSSoundEffects then
                    BSSSoundEffects:Destroy()
                end

                local SoundGroup_2 = Instance.new("SoundGroup")
                SoundGroup_2.Name = "BSSSoundEffects"
                SoundGroup_2.Volume = 1
                SoundGroup_2.Parent = SoundService
                v1 = SoundGroup_2
            else
                v1 = BSSSoundEffects
            end
        end

        u41 = v1
        v1 = true

        if a1:GetAttribute("BSSMusic") ~= true then
            v1 = true

            if a1.SoundGroup ~= u40 then
                v1 = a1:IsDescendantOf(MusicPlayer)
            end
        end

        if v1 then
            a1.SoundGroup = u40
            return a1
        end

        a1.SoundGroup = u41

        return a1
    end

    return a1
end

function u0.GetMuted() -- Line: 91; upvalues: ClientStatCache (val)
    local v1 = ClientStatCache:Peek()
    local v2 = false

    if v1 ~= nil then
        v2 = false

        if type(v1.Settings) == "table" then
            v2 = v1.Settings.SoundEffectsMuted == true
        end
    end

    return v2
end

function u0.SetMuted(a1, a2)
    -- Line: 95
    -- upvalues: ClientStatCache (val), u40 (ref), SoundService (val), u41 (ref), Events (val)
    local v1 = a1 == true
    local v2 = ClientStatCache:Get()

    if v2 then
        v2.Settings = not (type(v2.Settings) ~= "table") and v2.Settings or {}
        v2.Settings.SoundEffectsMuted = v1
    end

    local v3 = u40

    if not v3 then
        v2 = SoundService:FindFirstChild("BSSMusic")

        if not v2 or not v2:IsA("SoundGroup") then
            if v2 then
                v2:Destroy()
            end

            v2 = Instance.new("SoundGroup")
            v2.Name = "BSSMusic"
            v2.Volume = 1
            v2.Parent = SoundService
        end

        v3 = v2
    end

    u40 = v3
    v3 = u41

    if not v3 then
        local BSSSoundEffects = SoundService:FindFirstChild("BSSSoundEffects")

        if not BSSSoundEffects or not BSSSoundEffects:IsA("SoundGroup") then
            if BSSSoundEffects then
                BSSSoundEffects:Destroy()
            end

            local SoundGroup = Instance.new("SoundGroup")
            SoundGroup.Name = "BSSSoundEffects"
            SoundGroup.Volume = 1
            SoundGroup.Parent = SoundService
            v3 = SoundGroup
        else
            v3 = BSSSoundEffects
        end
    end

    v3 = v3
    local v4 = ClientStatCache:Peek()
    local v5 = false

    if v4 ~= nil then
        v5 = false

        if type(v4.Settings) == "table" then
            v5 = v4.Settings.SoundEffectsMuted == true
        end
    end

    v3.Volume = if not v5 then 1 else 0
    u40.Volume = 1

    if a2 ~= false then
        Events.ClientCall("PlayerSettingsEvent", "SoundEffectsMuted", v1)
        ClientStatCache:DoPostRefreshCalls("SettingChanged:SoundEffectsMuted")
    end

    return true
end

function u0.GetGroups() -- Line: 111; upvalues: u40 (ref), SoundService (val), u41 (ref)
    local v1 = u40

    if not v1 then
        local BSSMusic = SoundService:FindFirstChild("BSSMusic")

        if not BSSMusic or not BSSMusic:IsA("SoundGroup") then
            if BSSMusic then
                BSSMusic:Destroy()
            end

            local SoundGroup = Instance.new("SoundGroup")
            SoundGroup.Name = "BSSMusic"
            SoundGroup.Volume = 1
            SoundGroup.Parent = SoundService
            v1 = SoundGroup
        else
            v1 = BSSMusic
        end
    end

    u40 = v1
    v1 = u41

    if not v1 then
        local BSSSoundEffects = SoundService:FindFirstChild("BSSSoundEffects")

        if not BSSSoundEffects or not BSSSoundEffects:IsA("SoundGroup") then
            if BSSSoundEffects then
                BSSSoundEffects:Destroy()
            end

            local SoundGroup_2 = Instance.new("SoundGroup")
            SoundGroup_2.Name = "BSSSoundEffects"
            SoundGroup_2.Volume = 1
            SoundGroup_2.Parent = SoundService
            v1 = SoundGroup_2
        else
            v1 = BSSSoundEffects
        end
    end

    return u40, v1
end

function u0.Init()
    -- Line: 116
    -- upvalues: u39 (ref), u40 (ref), SoundService (val), u41 (ref), ClientStatCache (val), u0 (val)
    local v1, v2, v3

    if u39 then
        v1 = u40

        if not v1 then
            local BSSMusic = SoundService:FindFirstChild("BSSMusic")

            if not BSSMusic or not BSSMusic:IsA("SoundGroup") then
                if BSSMusic then
                    BSSMusic:Destroy()
                end

                local SoundGroup = Instance.new("SoundGroup")
                SoundGroup.Name = "BSSMusic"
                SoundGroup.Volume = 1
                SoundGroup.Parent = SoundService
                v1 = SoundGroup
            else
                v1 = BSSMusic
            end
        end

        u40 = v1
        v1 = u41

        if not v1 then
            local BSSSoundEffects = SoundService:FindFirstChild("BSSSoundEffects")

            if not BSSSoundEffects or not BSSSoundEffects:IsA("SoundGroup") then
                if BSSSoundEffects then
                    BSSSoundEffects:Destroy()
                end

                local SoundGroup_2 = Instance.new("SoundGroup")
                SoundGroup_2.Name = "BSSSoundEffects"
                SoundGroup_2.Volume = 1
                SoundGroup_2.Parent = SoundService
                v1 = SoundGroup_2
            else
                v1 = BSSSoundEffects
            end
        end

        v1 = v1
        v3 = ClientStatCache:Peek()
        v2 = false

        if v3 ~= nil then
            v2 = false

            if type(v3.Settings) == "table" then
                v2 = v3.Settings.SoundEffectsMuted == true
            end
        end

        v1.Volume = if not v2 then 1 else 0
        u40.Volume = 1

        return
    end

    u39 = true
    v1 = u40

    if not v1 then
        local BSSMusic_2 = SoundService:FindFirstChild("BSSMusic")

        if not BSSMusic_2 or not BSSMusic_2:IsA("SoundGroup") then
            if BSSMusic_2 then
                BSSMusic_2:Destroy()
            end

            local SoundGroup_3 = Instance.new("SoundGroup")
            SoundGroup_3.Name = "BSSMusic"
            SoundGroup_3.Volume = 1
            SoundGroup_3.Parent = SoundService
            v1 = SoundGroup_3
        else
            v1 = BSSMusic_2
        end
    end

    u40 = v1
    v1 = u41

    if not v1 then
        local BSSSoundEffects_2 = SoundService:FindFirstChild("BSSSoundEffects")

        if not BSSSoundEffects_2 or not BSSSoundEffects_2:IsA("SoundGroup") then
            if BSSSoundEffects_2 then
                BSSSoundEffects_2:Destroy()
            end

            local SoundGroup_4 = Instance.new("SoundGroup")
            SoundGroup_4.Name = "BSSSoundEffects"
            SoundGroup_4.Volume = 1
            SoundGroup_4.Parent = SoundService
            v1 = SoundGroup_4
        else
            v1 = BSSSoundEffects_2
        end
    end

    u41 = v1

    for i, v in ipairs(game:GetDescendants()) do
        if v:IsA("Sound") then
            u0.Classify(v)
        end
    end

    game.DescendantAdded:Connect(function(a1) -- Line: 130; upvalues: u0 (upval)
        if a1:IsA("Sound") then
            u0.Classify(a1)
        end
    end)

    ClientStatCache:OnRefresh(
        function() -- Line: 136; upvalues: u40 (upval), SoundService (upval), u41 (upval), ClientStatCache (upval)
            local v1 = u40

            if not v1 then
                local BSSMusic = SoundService:FindFirstChild("BSSMusic")

                if not BSSMusic or not BSSMusic:IsA("SoundGroup") then
                    if BSSMusic then
                        BSSMusic:Destroy()
                    end

                    local SoundGroup = Instance.new("SoundGroup")
                    SoundGroup.Name = "BSSMusic"
                    SoundGroup.Volume = 1
                    SoundGroup.Parent = SoundService
                    v1 = SoundGroup
                else
                    v1 = BSSMusic
                end
            end

            u40 = v1
            v1 = u41

            if not v1 then
                local BSSSoundEffects = SoundService:FindFirstChild("BSSSoundEffects")

                if not BSSSoundEffects or not BSSSoundEffects:IsA("SoundGroup") then
                    if BSSSoundEffects then
                        BSSSoundEffects:Destroy()
                    end

                    local SoundGroup_2 = Instance.new("SoundGroup")
                    SoundGroup_2.Name = "BSSSoundEffects"
                    SoundGroup_2.Volume = 1
                    SoundGroup_2.Parent = SoundService
                    v1 = SoundGroup_2
                else
                    v1 = BSSSoundEffects
                end
            end

            v1 = v1
            local v2 = ClientStatCache:Peek()
            local v3 = false

            if v2 ~= nil then
                v3 = false

                if type(v2.Settings) == "table" then
                    v3 = v2.Settings.SoundEffectsMuted == true
                end
            end

            v1.Volume = if not v3 then 1 else 0
            u40.Volume = 1
        end,
        "AudioSettings"
    )

    v1 = u40

    if not v1 then
        local BSSMusic_3 = SoundService:FindFirstChild("BSSMusic")

        if not BSSMusic_3 or not BSSMusic_3:IsA("SoundGroup") then
            if BSSMusic_3 then
                BSSMusic_3:Destroy()
            end

            local SoundGroup_5 = Instance.new("SoundGroup")
            SoundGroup_5.Name = "BSSMusic"
            SoundGroup_5.Volume = 1
            SoundGroup_5.Parent = SoundService
            v1 = SoundGroup_5
        else
            v1 = BSSMusic_3
        end
    end

    u40 = v1
    v1 = u41

    if not v1 then
        local BSSSoundEffects_3 = SoundService:FindFirstChild("BSSSoundEffects")

        if not BSSSoundEffects_3 or not BSSSoundEffects_3:IsA("SoundGroup") then
            if BSSSoundEffects_3 then
                BSSSoundEffects_3:Destroy()
            end

            local SoundGroup_6 = Instance.new("SoundGroup")
            SoundGroup_6.Name = "BSSSoundEffects"
            SoundGroup_6.Volume = 1
            SoundGroup_6.Parent = SoundService
            v1 = SoundGroup_6
        else
            v1 = BSSSoundEffects_3
        end
    end

    v1 = v1
    v3 = ClientStatCache:Peek()
    v2 = false

    if v3 ~= nil then
        v2 = false

        if type(v3.Settings) == "table" then
            v2 = v3.Settings.SoundEffectsMuted == true
        end
    end

    v1.Volume = if not v2 then 1 else 0
    u40.Volume = 1
end

return u0