--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Audio.SoundDefs
-- Decompile time: 1.17 ms

local u0 = {}
local u1 = {
    UI = {
        Alert = {
            Rainbow = {SoundId = "rbxassetid://110528448514592", Volume = 0.5},
            DeckTheHalls1 = {SoundId = "rbxassetid://2652141836", Volume = 0.4},
            DeckTheHalls2 = {SoundId = "rbxassetid://2652235264", Volume = 0.4},
            Cheer = {SoundId = "rbxassetid://1262082842", Volume = 0.5},
            TaDah = {SoundId = "rbxassetid://851699118", Volume = 0.5},
            ChaChing = {SoundId = "rbxassetid://359623376", Volume = 3.5},
            GlassBreak = {SoundId = "rbxassetid://12222005", Volume = 0.03},
        },
        Shop = {ChaChing = {SoundId = "rbxassetid://359623376", Volume = 0.5}},
        BeesmasShop = {ChaChing = {SoundId = "rbxassetid://359623376", Volume = 3.5}},
        Quest = {Ding = {SoundId = "rbxassetid://317553816", Volume = 0.6}},
    },
    Abilities = {
        ["Baby Love"] = {SoundId = "rbxassetid://2280978635", PlaybackSpeed = 1.15, Volume = 0.4},
        Beamstorm = {SoundId = "rbxassetid://180204650"},
        ["Bear Morph"] = {SoundId = "rbxassetid://1540443426"},
        ["Blue Bomb"] = {SoundId = "rbxassetid://180204650"},
        ["Blue Bomb+"] = {SoundId = "rbxassetid://180204650"},
        ["Blue Bomb Sync"] = {SoundId = "rbxassetid://1874648740", PlaybackSpeed = 1, Volume = 1.2},
        ["Blue Boost"] = {SoundId = "rbxassetid://0", Missing = true},
        ["Blue Pulse"] = {SoundId = "rbxassetid://180204650"},
        ["Blueberry Gift"] = {SoundId = "rbxassetid://0", Missing = true},
        Bond = {SoundId = "rbxassetid://180204650"},
        ["Buzz Bomb"] = {SoundId = "rbxassetid://180204650"},
        ["Buzz Bomb+"] = {SoundId = "rbxassetid://180204650"},
        ["Festive Gift"] = {SoundId = "rbxassetid://0", Missing = true},
        ["Festive Mark"] = {SoundId = "rbxassetid://0", Missing = true},
        Fetch = {SoundId = "rbxassetid://2264533596"},
        ["Flame Fuel"] = {SoundId = "rbxassetid://4528223589", PlaybackSpeed = 1, Volume = 1},
        Focus = {SoundId = "rbxassetid://1629678616", PlaybackSpeed = 1.25},
        ["Fuzz Bombs"] = {SoundId = "rbxassetid://0", Missing = true},
        Glitch = {SoundId = "rbxassetid://8083704797"},
        Glob = {SoundId = "rbxassetid://1540443426"},
        ["Gumdrop Barrage"] = {SoundId = "rbxassetid://117654506080373"},
        Haste = {SoundId = "rbxassetid://151414336", PlaybackSpeed = 0.75},
        ["Haste+"] = {SoundId = "rbxassetid://151414336", PlaybackSpeed = 0.75},
        ["Honey Gift"] = {SoundId = "rbxassetid://359623376"},
        ["Honey Gift+"] = {SoundId = "rbxassetid://359623376"},
        ["Honey Gift++"] = {SoundId = "rbxassetid://359623376"},
        ["Honey Mark"] = {SoundId = "rbxassetid://80361125423094"},
        ["Honey Mark+"] = {SoundId = "rbxassetid://80361125423094"},
        Impale = {SoundId = "rbxassetid://2302404362"},
        Inferno = {SoundId = "rbxassetid://2302404362"},
        ["Inflate Balloons"] = {SoundId = "rbxassetid://116351662694188", Volume = 0.9},
        Inspire = {SoundId = "rbxassetid://108969328918974"},
        ["Map Corruption"] = {SoundId = "rbxassetid://8083704797"},
        ["Mark Surge"] = {SoundId = "rbxassetid://2302404362"},
        Melody = {SoundId = "rbxassetid://1676100990", PlaybackSpeed = 1, Volume = 1.25},
        ["Mind Hack"] = {SoundId = "rbxassetid://8083704797"},
        ["Pollen Boost"] = {SoundId = "rbxassetid://0", Missing = true},
        ["Pollen Haze"] = {SoundId = "rbxassetid://0", Missing = true},
        ["Pollen Mark"] = {SoundId = "rbxassetid://80361125423094"},
        ["Pollen Mark+"] = {SoundId = "rbxassetid://80361125423094"},
        ["Puppy Love"] = {SoundId = "rbxassetid://0", Missing = true},
        Rage = {SoundId = "rbxassetid://565208983", PlaybackSpeed = 1.65},
        ["Rage+"] = {SoundId = "rbxassetid://565208983", PlaybackSpeed = 1.65},
        ["Rain Cloud"] = {SoundId = "rbxassetid://2867512680"},
        ["Red Bomb"] = {SoundId = "rbxassetid://180204650"},
        ["Red Bomb+"] = {SoundId = "rbxassetid://180204650"},
        ["Red Bomb Sync"] = {SoundId = "rbxassetid://1874648740", PlaybackSpeed = 1, Volume = 1.2},
        ["Red Boost"] = {SoundId = "rbxassetid://0", Missing = true},
        ["Red Pulse"] = {SoundId = "rbxassetid://180204650"},
        ["Reindeer Fetch"] = {SoundId = "rbxassetid://2264533596"},
        Scratch = {SoundId = "rbxassetid://105857065871185"},
        ["Smile Token"] = {SoundId = "rbxassetid://8083704797"},
        ["Snowglobe Shake"] = {SoundId = "rbxassetid://0", Missing = true},
        ["Summon Frog"] = {SoundId = "rbxassetid://4523196288"},
        ["Surprise Party"] = {SoundId = "rbxassetid://8083704797"},
        ["Tabby Love"] = {SoundId = "rbxassetid://1726028228", PlaybackSpeed = 0.9, Volume = 1.5},
        ["Target Practice"] = {SoundId = "rbxassetid://0", Missing = true},
        ["Test Station"] = {SoundId = "rbxassetid://0", Missing = true},
        ["Token Link"] = {SoundId = "rbxassetid://180204650"},
        Tornado = {SoundId = "rbxassetid://0", Missing = true},
        Triangulate = {SoundId = "rbxassetid://93454225078697", PlaybackSpeed = 1, Volume = 1},
        ["White Boost"] = {SoundId = "rbxassetid://0", Missing = true},
        FlameFuel = {SoundId = "rbxassetid://4528223589", PlaybackSpeed = 1, Volume = 1},
        TabbyLove = {SoundId = "rbxassetid://1726028228", PlaybackSpeed = 0.9, Volume = 1.5},
        BombSync = {SoundId = "rbxassetid://1874648740", PlaybackSpeed = 1, Volume = 1.2},
    },
    Buffs = {
        GenericBoost = {SoundId = "rbxassetid://151414336", PlaybackSpeed = 0.75},
        BoostToken = {SoundId = "rbxassetid://109188105905620", PlaybackSpeed = 1, Volume = 1},
        Rage = {SoundId = "rbxassetid://565208983", PlaybackSpeed = 1.65},
        Stinger = {SoundId = "rbxassetid://186311262", PlaybackSpeed = 1},
        Consumable = {SoundId = "rbxassetid://2495935291", PlaybackSpeed = 1},
        Inspire = {SoundId = "rbxassetid://2052716008"},
        BabyLove = {SoundId = "rbxassetid://2280978635", PlaybackSpeed = 1.15, Volume = 0.4},
        Precision = {SoundId = "rbxassetid://1629678616", PlaybackSpeed = 1.25},
        FestiveBlessing = {SoundId = "rbxassetid://2652234894", PlaybackSpeed = 1},
        BeesmasCheer = {SoundId = "rbxassetid://2652235264", PlaybackSpeed = 1},
        TabbyLove = {SoundId = "rbxassetid://1726028228", PlaybackSpeed = 0.9, Volume = 1.5},
    },
}

local function splitKey(a1) -- Line: 345
    local v1 = {}

    for i in string.gmatch(a1, "[^%.]+") do
        table.insert(v1, i)
    end

    return v1
end

function u0.Get(a1) -- Line: 353; upvalues: u1 (val)
    local v1 = u1
    local _ipairs = ipairs
    local v2 = {}

    for i in string.gmatch(a1, "[^%.]+") do
        table.insert(v2, i)
    end

    for i2, v in _ipairs(v2) do
        if type(v1) ~= "table" then
            return nil
        end

        v1 = v1[v]

        if v1 == nil then
            return nil
        end
    end

    return v1
end

function u0.SoundId(a1) -- Line: 367; upvalues: u0 (val)
    local v1 = u0.Get(a1)
    return v1 and v1.SoundId or nil
end

function u0.GetDefinitions() -- Line: 372; upvalues: u1 (val)
    return u1
end

return u0