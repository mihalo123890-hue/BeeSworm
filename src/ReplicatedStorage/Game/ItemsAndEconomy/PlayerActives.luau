--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.ItemsAndEconomy.PlayerActives
-- Decompile time: 4.46 ms

local v1 = {}
local RunService = game:GetService("RunService")
local OsTime = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("OsTime"))
local Events = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))
local PlaceInfo = require(game.ReplicatedFirst.PlaceInfo)
local u49 = {}

function u49:CanActivate(a2, a3) -- Line: 9
    local v1, v2 = self:IsOnCooldown(a2, a3)

    if v1 then
        return false, v2
    end

    if self:CanAfford(a2) then
        return true
    end

    return false
end

if not RunService:IsServer() then
    local SoundService = game:GetService("SoundService")
    local Debris = game:GetService("Debris")

    local function addSoundNames(a1, a2, a3) -- Line: 30
        if type(a3) == "string" and a3 ~= "" then
            local function add(a1_2) -- Line: 34; upvalues: a2 (val), a1 (val)
                if a1_2 ~= "" and not a2[a1_2] then
                    a2[a1_2] = true
                    table.insert(a1, a1_2)
                end
            end

            if a3 ~= "" and not a2[a3] then
                a2[a3] = true
                table.insert(a1, a3)
            end

            local v1 = a3 .. "Sound"

            if v1 ~= "" and not a2[v1] then
                a2[v1] = true
                table.insert(a1, v1)
            end

            v1 = a3 .. "UseSound"

            if v1 ~= "" and not a2[v1] then
                a2[v1] = true
                table.insert(a1, v1)
            end

            v1 = a3 .. " Sound"

            if v1 ~= "" and not a2[v1] then
                a2[v1] = true
                table.insert(a1, v1)
            end

            v1 = a3 .. " UseSound"

            if v1 ~= "" and not a2[v1] then
                a2[v1] = true
                table.insert(a1, v1)
            end

            v1 = a3 .. " Use Sound"

            if v1 ~= "" and not a2[v1] then
                a2[v1] = true
                table.insert(a1, v1)
            end

            v1 = a3:gsub("[%s%-_]", "")

            if v1 ~= a3 then
                if v1 ~= "" and not a2[v1] then
                    a2[v1] = true
                    table.insert(a1, v1)
                end

                local v2 = v1 .. "Sound"

                if v2 ~= "" and not a2[v2] then
                    a2[v2] = true
                    table.insert(a1, v2)
                end

                v2 = v1 .. "UseSound"

                if v2 ~= "" and not a2[v2] then
                    a2[v2] = true
                    table.insert(a1, v2)
                end
            end
        end
    end

    local function cloneSoundConfig(a1) -- Line: 54
        if not a1 then
            return nil
        end

        if typeof(a1) == "Instance" and a1:IsA("Sound") then
            return a1:Clone()
        end

        if type(a1) == "string" and a1 ~= "" then
            local Sound = Instance.new("Sound")
            Sound.SoundId = a1
            Sound.Volume = 1
            Sound.PlaybackSpeed = 1

            return Sound
        end

        if type(a1) == "table" then
            local Sound_2 = a1.Sound or a1.Instance

            if typeof(Sound_2) == "Instance" and Sound_2:IsA("Sound") then
                local v1 = Sound_2:Clone()

                if a1.Volume ~= nil then
                    v1.Volume = a1.Volume
                end

                if a1.Speed ~= nil then
                    v1.PlaybackSpeed = a1.Speed
                end

                if a1.PlaybackSpeed ~= nil then
                    v1.PlaybackSpeed = a1.PlaybackSpeed
                end

                return v1
            end

            local ID = a1.ID or a1.Id or a1.SoundId or a1.SoundID or a1[1]

            if ID then
                local Sound_3 = Instance.new("Sound")
                Sound_3.SoundId = ID
                local Volume = a1.Volume or a1.volume or a1[3]
                Sound_3.Volume = tonumber(Volume) or 1
                local Speed = a1.Speed or a1.PlaybackSpeed or a1.playbackSpeed or a1[2]
                Sound_3.PlaybackSpeed = tonumber(Speed) or 1

                return Sound_3
            end
        end

        return nil
    end

    local function findNamedSound(a1) -- Line: 89
        local v1

        for i, v in ipairs({
            (((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("Sounds"),
            ((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("EggTypes")),
        }) do
            if v then
                for i2, i3 in ipairs(a1) do
                    v1 = v:FindFirstChild(i3)

                    if v1 and v1:IsA("Sound") then
                        return v1
                    end
                end
            end
        end

        return nil
    end

    local function getFallbackUseSound(a1) -- Line: 107; upvalues: cloneSoundConfig (val)
        if not a1 then
            return nil
        end

        if a1.UseSound ~= false and a1.ClientUseSound ~= false then
            local v1 = tostring(a1.Name or "")

            if v1 == "CloudVial" then
                local Sounds = (((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("Sounds")
                return Sounds and Sounds:FindFirstChild("VialPop")
            end

            local v2 = {
                RedExtract = true,
                BlueExtract = true,
                Oil = true,
                Enzymes = true,
                Glue = true,
                TropicalDrink = true,
                PurplePotion = true,
                SuperSmoothie = true,
                MarshmallowBee = true,
                Stinger = true,
            }

            if v2[v1] then
                return cloneSoundConfig({ID = "rbxassetid://110606028960873", Speed = 1, Volume = 0.7})
            end

            if a1.Buff then
                local success, err = pcall(function() -- Line: 142; upvalues: a1 (val)
                    return require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("Buffs")).Get(a1.Buff)
                end)

                if success and err and err.SoundId then
                    return cloneSoundConfig({
                        ID = err.SoundId,
                        Speed = err.SoundPlaybackSpeed or 1,
                        Volume = err.SoundVolume or 0.7,
                    })
                end
            end

            return nil
        end

        return nil
    end

    local function resolveUseSound(a1)
        -- Line: 157
        -- upvalues: cloneSoundConfig (val), addSoundNames (val), findNamedSound (val), getFallbackUseSound (val)
        local v1 = cloneSoundConfig(a1.UseSound or a1.ClientUseSound)

        if v1 then
            return v1
        end

        local v2 = nil

        if type(a1.Type) == "string" then
            local success, err = pcall(function() -- Line: 165; upvalues: a1 (val)
                return require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("EggTypes")).Get(a1.Type)
            end)

            if success then
                v2 = err
            end
        end

        if v2 then
            v1 = cloneSoundConfig(v2.UseSound or v2.ClientUseSound)

            if v1 then
                return v1
            end
        end

        local v3 = {}
        local v4 = {}

        addSoundNames(v3, v4, a1.Type)
        addSoundNames(v3, v4, a1.Name)

        if v2 then
            addSoundNames(v3, v4, v2.Name)
            addSoundNames(v3, v4, v2.DisplayName)
        end

        v1 = findNamedSound(v3)

        if v1 then
            return v1:Clone()
        end

        v1 = getFallbackUseSound(v2)

        return v1 and v1:Clone() or nil
    end

    local function playUseSound(a1) -- Line: 198; upvalues: resolveUseSound (val), SoundService (val), Debris (val)
        local u3 = resolveUseSound(a1)

        if u3 and u3.SoundId ~= "" then
            u3.Parent = SoundService
            pcall(function() -- Line: 207; upvalues: SoundService (upval), u3 (val)
                SoundService:PlayLocalSound(u3)
            end)

            if not u3.IsPlaying then
                u3:Play()
            end

            local TimeLength = u3.TimeLength

            if TimeLength <= 0 then
                TimeLength = 5
            end

            Debris:AddItem(u3, TimeLength + 1)

            return
        end

        if u3 then
            u3:Destroy()
        end
    end

    function u49.ClientActivate(a1, a2) -- Line: 220; upvalues: PlaceInfo (val), playUseSound (val), Events (val)
        if not a2 and not a1:CanActivate() then
            return
        end

        if a1.HiveHubDisable and PlaceInfo.IsHiveHub then
            local v1 = "Cannot use " .. a1.Name .. " in the Hive Hub"
            require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("AlertBoxes")):Push(v1, nil, "Red")

            return
        end

        if a1.Tile then
            a1.Tile:Pop()
        end

        playUseSound(a1)

        if a1.ClientEffect then
            a1.ClientEffect()
        end

        Events.ClientCall("PlayerActivesCommand", a1.Name, a1.Type)
    end

    function u49:ClientRegisterUse(a2) -- Line: 241; upvalues: OsTime (val)
        self.LastUseTime = OsTime()
        local v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache")):Get()
        local PlayerActiveTimes = v1.PlayerActiveTimes

        if not PlayerActiveTimes then
            v1.PlayerActiveTimes = {}
        end

        PlayerActiveTimes[self.Name] = self.LastUseTime

        if self.Tile then
            self.Tile:Refresh()
        end
    end

    function u49.ClientLoad(a1) -- Line: 255
        local PlayerActiveTimes = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache")):Get().PlayerActiveTimes
            or {}
        a1.LastUseTime = PlayerActiveTimes[a1.Name] or 0

        if a1.Tile then
            a1.Tile:Refresh()
        end
    end

    local function getEffectiveCooldown(a1) -- Line: 261
        local v1 = tonumber(a1 and a1.Cooldown) or 0

        if v1 <= 0 then
            return v1
        end

        local v2 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache")):Get()

        if v2 and v2.RobuxPurchases and 0 < (v2.RobuxPurchases["Half Item Cooldown"] or 0) then
            v1 = v1 * 0.5
        end

        return v1
    end

    function u49:IsOnCooldown(a2) -- Line: 273; upvalues: getEffectiveCooldown (val), OsTime (val)
        local v1 = getEffectiveCooldown(self)

        if v1 <= 0 or not self.LastUseTime then
            return false
        end

        local v2 = v1 - (OsTime() - self.LastUseTime + (a2 or 0.0001))

        return v2 > -0.0001, v2
    end

    function u49:CanAfford() -- Line: 286
        if not self.Cost then
            return true
        end

        return (require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatTools")).HasItem(self.Cost))
    end
else
    local PlayerActivesServer = game.ServerStorage:FindFirstChild("PlayerActivesServer")

    if PlayerActivesServer then
        for k, v in pairs(((require(PlayerActivesServer)).GetInstanceFuncs())) do
            u49[k] = v
        end
    end
end

local u100 = {}

function v1.new(a1) -- Line: 291; upvalues: RunService (val), u49 (val), u100 (val)
    local v1 = a1 or {}
    local v2 = {}

    for k, v in pairs(v1) do
        v2[k] = v
    end

    v2.BaseCooldown = v1.Cooldown
    local Cost = v2.Cost

    if Cost and Cost.Category == "Eggs" and Cost.Amount == 1 and RunService:IsClient() then
        function v2.CountFetch() -- Line: 301; upvalues: Cost (val)
            return require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatTools")).GetEggCount(Cost.Type)
        end

        function v2.CountSet(a1) -- Line: 305; upvalues: Cost (val)
            if a1.NextCount then
                require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatTools")).SetEggCount(Cost.Type, a1.NextCount)
            end
        end
    end

    for k2, i in pairs(u49) do
        v2[k2] = i
    end

    u100[v2.Name] = v2

    return v2
end

function v1.Get(a1) -- Line: 318; upvalues: u100 (val)
    return u100[a1]
end

function v1.ClientInit() -- Line: 322; upvalues: u100 (val), Events (val)
    local u0 = {}

    function u0.Use(a1) -- Line: 325; upvalues: u100 (upval)
        local v1 = u100[a1.Name]

        if v1 then
            v1:ClientRegisterUse()
            return
        end

        error("no playeractive by name " .. tostring(a1.Name))
    end

    Events.ClientListen(
        "PlayerActivesCommand",
        function(a1) -- Line: 337; upvalues: u0 (val)
            local v1 = u0[a1.Action]

            if v1 then
                v1(a1)
            end
        end
    )
end

function v1.ServerInit() -- Line: 345
    local PlayerActivesServer = game.ServerStorage:FindFirstChild("PlayerActivesServer")

    if PlayerActivesServer then
        require(PlayerActivesServer).Init()
    end
end

if RunService:IsServer() then
    v1.ServerInit()
    return v1
end

v1.ClientInit()

return v1