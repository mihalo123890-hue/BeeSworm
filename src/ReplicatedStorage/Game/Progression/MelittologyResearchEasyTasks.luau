--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Progression.MelittologyResearchEasyTasks
-- Decompile time: 6.30 ms

local function exactAmount(a1) -- Line: 1
    local u3 = tostring(a1)
    return function() -- Line: 3; upvalues: u3 (val)
        return u3
    end
end

local v1 = {}
local v2 = {}
local v3 = {Type = "Collect Pollen"}
local u6 = tostring("1000000000000")

function v3.Amount() -- Line: 3; upvalues: u6 (val)
    return u6
end

local v4 = {Type = "Collect Pollen", Color = "Red"}
local u11 = tostring("100000000000")

function v4.Amount() -- Line: 3; upvalues: u11 (val)
    return u11
end

local v5 = {Type = "Collect Pollen", Color = "Blue"}
local u16 = tostring("100000000000")

function v5.Amount() -- Line: 3; upvalues: u16 (val)
    return u16
end

local v6 = {Type = "Collect Pollen", Color = "White"}
local u21 = tostring("100000000000")

function v6.Amount() -- Line: 3; upvalues: u21 (val)
    return u21
end

v2[1] = v3
v2[2] = v4
v2[3] = v5
v2[4] = v6
v2[5] = {Type = "Collect Tokens", Amount = 150}
v2[6] = {Type = "Collect Tokens", Tag = "Honey", Amount = 25}
v1[1] = v2
v2 = {}
v3 = {Type = "Collect Pollen"}
local u29 = tostring("5000000000000")

function v3.Amount() -- Line: 3; upvalues: u29 (val)
    return u29
end

v4 = {Type = "Collect Pollen", Zone = "Sunflower Field"}
local u34 = tostring("500000000000")

function v4.Amount() -- Line: 3; upvalues: u34 (val)
    return u34
end

v5 = {Type = "Collect Pollen", Zone = "Mushroom Field"}
local u39 = tostring("500000000000")

function v5.Amount() -- Line: 3; upvalues: u39 (val)
    return u39
end

v6 = {Type = "Collect Pollen", Zone = "Blue Flower Field"}
local u44 = tostring("500000000000")

function v6.Amount() -- Line: 3; upvalues: u44 (val)
    return u44
end

v2[1] = v3
v2[2] = v4
v2[3] = v5
v2[4] = v6
v2[5] = {Type = "Use Gumdrops", Amount = 50}
v2[6] = {Type = "Collect Tokens", Tag = "Haste", Amount = 50}
v1[2] = v2
v2 = {}
v3 = {Type = "Collect Pollen"}
local u52 = tostring("25000000000000")

function v3.Amount() -- Line: 3; upvalues: u52 (val)
    return u52
end

v4 = {Type = "Collect Pollen", Color = "Red"}
local u57 = tostring("2500000000000")

function v4.Amount() -- Line: 3; upvalues: u57 (val)
    return u57
end

v5 = {Type = "Collect Pollen", Color = "Blue"}
local u62 = tostring("2500000000000")

function v5.Amount() -- Line: 3; upvalues: u62 (val)
    return u62
end

v6 = {Type = "Collect Pollen", Color = "White"}
local u67 = tostring("2500000000000")

function v6.Amount() -- Line: 3; upvalues: u67 (val)
    return u67
end

local v7 = {Type = "Collect Goo"}
local u72 = tostring("1000000000000")

function v7.Amount() -- Line: 3; upvalues: u72 (val)
    return u72
end

v2[1] = v3
v2[2] = v4
v2[3] = v5
v2[4] = v6
v2[5] = v7
v2[6] = {Type = "Pop Bubbles", Amount = 100}
v2[7] = {Type = "Collect Tokens", Tag = "Focus", Amount = 75}
v1[3] = v2
v2 = {}
v3 = {Type = "Collect Pollen"}
local u80 = tostring("100000000000000")

function v3.Amount() -- Line: 3; upvalues: u80 (val)
    return u80
end

v4 = {Type = "Collect Pollen", Zone = "Strawberry Field"}
local u85 = tostring("5000000000000")

function v4.Amount() -- Line: 3; upvalues: u85 (val)
    return u85
end

v5 = {Type = "Collect Pollen", Zone = "Bamboo Field"}
local u90 = tostring("5000000000000")

function v5.Amount() -- Line: 3; upvalues: u90 (val)
    return u90
end

v2[1] = v3
v2[2] = v4
v2[3] = v5
v2[4] = {Type = "Pop Bubbles", Amount = 250}
v2[5] = {Type = "Spawn Flames", Amount = 250}
v2[6] = {Type = "Collect Tokens", Amount = 750}
v2[7] = {Type = "Collect Tokens", Tag = "Token Link", Amount = 100}
v1[4] = v2
v2 = {}
v3 = {Type = "Collect Pollen"}
local u100 = tostring("250000000000000")

function v3.Amount() -- Line: 3; upvalues: u100 (val)
    return u100
end

v4 = {Type = "Collect Pollen", Color = "Red"}
local u105 = tostring("25000000000000")

function v4.Amount() -- Line: 3; upvalues: u105 (val)
    return u105
end

v5 = {Type = "Collect Pollen", Color = "Blue"}
local u110 = tostring("25000000000000")

function v5.Amount() -- Line: 3; upvalues: u110 (val)
    return u110
end

v6 = {Type = "Collect Pollen", Color = "White"}
local u115 = tostring("25000000000000")

function v6.Amount() -- Line: 3; upvalues: u115 (val)
    return u115
end

v7 = {Type = "Collect Goo"}
local u120 = tostring("10000000000000")

function v7.Amount() -- Line: 3; upvalues: u120 (val)
    return u120
end

v2[1] = v3
v2[2] = v4
v2[3] = v5
v2[4] = v6
v2[5] = v7
v2[6] = {Type = "Use Gumdrops", Amount = 150}
v2[7] = {Type = "Collect Tokens", Tag = "Inspire", Amount = 50}
v1[5] = v2
v2 = {}
v3 = {Type = "Collect Pollen"}
local u128 = tostring("500000000000000")

function v3.Amount() -- Line: 3; upvalues: u128 (val)
    return u128
end

v4 = {Type = "Collect Pollen", Zone = "Pineapple Patch"}
local u133 = tostring("50000000000000")

function v4.Amount() -- Line: 3; upvalues: u133 (val)
    return u133
end

v5 = {Type = "Collect Pollen", Zone = "Cactus Field"}
local u138 = tostring("50000000000000")

function v5.Amount() -- Line: 3; upvalues: u138 (val)
    return u138
end

v6 = {Type = "Collect Pollen", Zone = "Pumpkin Patch"}
local u143 = tostring("50000000000000")

function v6.Amount() -- Line: 3; upvalues: u143 (val)
    return u143
end

v2[1] = v3
v2[2] = v4
v2[3] = v5
v2[4] = v6
v2[5] = {Type = "Pop Bubbles", Amount = 500}
v2[6] = {Type = "Spawn Flames", Amount = 500}
v2[7] = {Type = "Collect Tokens", Tag = "Red Boost", Amount = 150}
v2[8] = {Type = "Collect Tokens", Tag = "Blue Boost", Amount = 150}
v1[6] = v2
v2 = {}
v3 = {Type = "Collect Pollen"}
local u153 = tostring("1000000000000000")

function v3.Amount() -- Line: 3; upvalues: u153 (val)
    return u153
end

v4 = {Type = "Collect Pollen", Color = "Red"}
local u158 = tostring("100000000000000")

function v4.Amount() -- Line: 3; upvalues: u158 (val)
    return u158
end

v5 = {Type = "Collect Pollen", Color = "Blue"}
local u163 = tostring("100000000000000")

function v5.Amount() -- Line: 3; upvalues: u163 (val)
    return u163
end

v6 = {Type = "Collect Pollen", Color = "White"}
local u168 = tostring("100000000000000")

function v6.Amount() -- Line: 3; upvalues: u168 (val)
    return u168
end

v2[1] = v3
v2[2] = v4
v2[3] = v5
v2[4] = v6
v2[5] = {
    Type = "Defeat Monsters",
    MonsterType = "Ant",
    Amount = 50,
    MonsterTypes = {"Ant", "Fire Ant", "Army Ant", "Flying Ant", "Giant Ant"},
}
v2[6] = {Type = "Collect Tokens", Amount = 2000}
v2[7] = {Type = "Collect Tokens", Tag = "Rage", Amount = 75}
v1[7] = v2
v2 = {}
v3 = {Type = "Collect Pollen"}
local u183 = tostring("2000000000000000")

function v3.Amount() -- Line: 3; upvalues: u183 (val)
    return u183
end

v4 = {Type = "Collect Pollen", Zone = "Pine Tree Forest"}
local u188 = tostring("200000000000000")

function v4.Amount() -- Line: 3; upvalues: u188 (val)
    return u188
end

v5 = {Type = "Collect Pollen", Zone = "Rose Field"}
local u193 = tostring("200000000000000")

function v5.Amount() -- Line: 3; upvalues: u193 (val)
    return u193
end

v6 = {Type = "Collect Pollen", Zone = "Mountain Top Field"}
local u198 = tostring("200000000000000")

function v6.Amount() -- Line: 3; upvalues: u198 (val)
    return u198
end

v2[1] = v3
v2[2] = v4
v2[3] = v5
v2[4] = v6
v2[5] = {Type = "Catch Falling Coconuts", Amount = 25}
v2[6] = {Type = "Catch Fuzz Bombs", Amount = 50}
v2[7] = {Type = "Collect Tokens", Tag = "Bomb", Amount = 250}
v1[8] = v2
v2 = {}
v3 = {Type = "Collect Pollen"}
local u207 = tostring("3000000000000000")

function v3.Amount() -- Line: 3; upvalues: u207 (val)
    return u207
end

v4 = {Type = "Collect Pollen", Color = "Red"}
local u212 = tostring("300000000000000")

function v4.Amount() -- Line: 3; upvalues: u212 (val)
    return u212
end

v5 = {Type = "Collect Pollen", Color = "Blue"}
local u217 = tostring("300000000000000")

function v5.Amount() -- Line: 3; upvalues: u217 (val)
    return u217
end

v6 = {Type = "Collect Pollen", Color = "White"}
local u222 = tostring("300000000000000")

function v6.Amount() -- Line: 3; upvalues: u222 (val)
    return u222
end

v7 = {Type = "Collect Goo"}
local u227 = tostring("250000000000000")

function v7.Amount() -- Line: 3; upvalues: u227 (val)
    return u227
end

v2[1] = v3
v2[2] = v4
v2[3] = v5
v2[4] = v6
v2[5] = v7
v2[6] = {Type = "Spawn Flames", Amount = 1000}
v2[7] = {Type = "Collect Tokens", Tag = "Ability", Amount = 500}
v1[9] = v2
v2 = {}
v3 = {Type = "Collect Pollen"}
local u235 = tostring("4000000000000000")

function v3.Amount() -- Line: 3; upvalues: u235 (val)
    return u235
end

v4 = {Type = "Collect Pollen", Zone = "Coconut Field"}
local u240 = tostring("400000000000000")

function v4.Amount() -- Line: 3; upvalues: u240 (val)
    return u240
end

v5 = {Type = "Collect Pollen", Zone = "Pepper Patch"}
local u245 = tostring("400000000000000")

function v5.Amount() -- Line: 3; upvalues: u245 (val)
    return u245
end

v6 = {Type = "Collect Pollen", Zone = "Pine Tree Forest"}
local u250 = tostring("400000000000000")

function v6.Amount() -- Line: 3; upvalues: u250 (val)
    return u250
end

v2[1] = v3
v2[2] = v4
v2[3] = v5
v2[4] = v6
v2[5] = {Type = "Pop Bubbles", Amount = 1500}
v2[6] = {Type = "Use Gumdrops", Amount = 500}
v2[7] = {
    Type = "Defeat Monsters",
    MonsterType = "Ant",
    Amount = 100,
    MonsterTypes = {"Ant", "Fire Ant", "Army Ant", "Flying Ant", "Giant Ant"},
}
v1[10] = v2
v2 = {}
v3 = {Type = "Collect Pollen"}
local u265 = tostring("5000000000000000")

function v3.Amount() -- Line: 3; upvalues: u265 (val)
    return u265
end

v4 = {Type = "Collect Pollen", Color = "Red"}
local u270 = tostring("500000000000000")

function v4.Amount() -- Line: 3; upvalues: u270 (val)
    return u270
end

v5 = {Type = "Collect Pollen", Color = "Blue"}
local u275 = tostring("500000000000000")

function v5.Amount() -- Line: 3; upvalues: u275 (val)
    return u275
end

v6 = {Type = "Collect Pollen", Color = "White"}
local u280 = tostring("500000000000000")

function v6.Amount() -- Line: 3; upvalues: u280 (val)
    return u280
end

v2[1] = v3
v2[2] = v4
v2[3] = v5
v2[4] = v6
v2[5] = {Type = "Collect Tokens", Amount = 5000}
v2[6] = {Type = "Collect Tokens", Tag = "Epic Bee Ability", Amount = 200}
v2[7] = {Type = "Collect Tokens", Tag = "Honey", Amount = 1000}
v1[11] = v2
v2 = {}
v3 = {Type = "Collect Pollen"}
local u289 = tostring("6000000000000000")

function v3.Amount() -- Line: 3; upvalues: u289 (val)
    return u289
end

v4 = {Type = "Collect Pollen", Zone = "Coconut Field"}
local u294 = tostring("500000000000000")

function v4.Amount() -- Line: 3; upvalues: u294 (val)
    return u294
end

v5 = {Type = "Collect Pollen", Zone = "Pepper Patch"}
local u299 = tostring("500000000000000")

function v5.Amount() -- Line: 3; upvalues: u299 (val)
    return u299
end

v6 = {Type = "Collect Goo"}
local u304 = tostring("500000000000000")

function v6.Amount() -- Line: 3; upvalues: u304 (val)
    return u304
end

v2[1] = v3
v2[2] = v4
v2[3] = v5
v2[4] = v6
v2[5] = {Type = "Catch Fuzz Bombs", Amount = 100}
v2[6] = {Type = "Catch Falling Coconuts", Amount = 50}
v2[7] = {Type = "Collect Tokens", Tag = "Token Link", Amount = 1000}
v1[12] = v2
v2 = {}
v3 = {Type = "Collect Pollen"}
local u313 = tostring("8000000000000000")

function v3.Amount() -- Line: 3; upvalues: u313 (val)
    return u313
end

v4 = {Type = "Collect Pollen", Zone = "Stump Field"}
local u318 = tostring("750000000000000")

function v4.Amount() -- Line: 3; upvalues: u318 (val)
    return u318
end

v5 = {Type = "Collect Pollen", Zone = "Cactus Field"}
local u323 = tostring("750000000000000")

function v5.Amount() -- Line: 3; upvalues: u323 (val)
    return u323
end

v6 = {Type = "Collect Pollen", Zone = "Pumpkin Patch"}
local u328 = tostring("750000000000000")

function v6.Amount() -- Line: 3; upvalues: u328 (val)
    return u328
end

v2[1] = v3
v2[2] = v4
v2[3] = v5
v2[4] = v6
v2[5] = {Type = "Pop Bubbles", Amount = 3000}
v2[6] = {Type = "Spawn Flames", Amount = 3000}
v2[7] = {Type = "Collect Tokens", Tag = "Mark", Amount = 1000}
v1[13] = v2
v2 = {}
v3 = {Type = "Collect Pollen"}
local u337 = tostring("10000000000000000")

function v3.Amount() -- Line: 3; upvalues: u337 (val)
    return u337
end

v4 = {Type = "Collect Pollen", Color = "Red"}
local u342 = tostring("1000000000000000")

function v4.Amount() -- Line: 3; upvalues: u342 (val)
    return u342
end

v5 = {Type = "Collect Pollen", Color = "Blue"}
local u347 = tostring("1000000000000000")

function v5.Amount() -- Line: 3; upvalues: u347 (val)
    return u347
end

v6 = {Type = "Collect Pollen", Color = "White"}
local u352 = tostring("1000000000000000")

function v6.Amount() -- Line: 3; upvalues: u352 (val)
    return u352
end

v2[1] = v3
v2[2] = v4
v2[3] = v5
v2[4] = v6
v2[5] = {Type = "Complete RBC Round", Round = 10}
v2[6] = {
    Type = "Have Total",
    Temporary = true,
    Tag = "Conversion Links",
    Amount = 200,
    Description = "Complete 200 Honey Conversion Links.",
}
v2[7] = {Type = "Collect Tokens", Tag = "Focus", Amount = 2000}
v1[14] = v2
v2 = {}
v3 = {Type = "Collect Pollen"}
local u361 = tostring("12000000000000000")

function v3.Amount() -- Line: 3; upvalues: u361 (val)
    return u361
end

v4 = {Type = "Collect Pollen", Zone = "Sunflower Field"}
local u366 = tostring("1000000000000000")

function v4.Amount() -- Line: 3; upvalues: u366 (val)
    return u366
end

v5 = {Type = "Collect Pollen", Zone = "Dandelion Field"}
local u371 = tostring("1000000000000000")

function v5.Amount() -- Line: 3; upvalues: u371 (val)
    return u371
end

v6 = {Type = "Collect Pollen", Zone = "Clover Field"}
local u376 = tostring("1000000000000000")

function v6.Amount() -- Line: 3; upvalues: u376 (val)
    return u376
end

v7 = {Type = "Collect Goo"}
local u381 = tostring("1000000000000000")

function v7.Amount() -- Line: 3; upvalues: u381 (val)
    return u381
end

v2[1] = v3
v2[2] = v4
v2[3] = v5
v2[4] = v6
v2[5] = v7
v2[6] = {
    Type = "Defeat Monsters",
    MonsterType = "Ant",
    Amount = 250,
    MonsterTypes = {"Ant", "Fire Ant", "Army Ant", "Flying Ant", "Giant Ant"},
}
v2[7] = {Type = "Collect Tokens", Tag = "Haste", Amount = 2500}
v1[15] = v2
v2 = {}
v3 = {Type = "Collect Pollen"}
local u395 = tostring("15000000000000000")

function v3.Amount() -- Line: 3; upvalues: u395 (val)
    return u395
end

v4 = {Type = "Collect Pollen", Color = "Red"}
local u400 = tostring("2000000000000000")

function v4.Amount() -- Line: 3; upvalues: u400 (val)
    return u400
end

v5 = {Type = "Collect Pollen", Color = "Blue"}
local u405 = tostring("2000000000000000")

function v5.Amount() -- Line: 3; upvalues: u405 (val)
    return u405
end

v6 = {Type = "Collect Pollen", Color = "White"}
local u410 = tostring("2000000000000000")

function v6.Amount() -- Line: 3; upvalues: u410 (val)
    return u410
end

v2[1] = v3
v2[2] = v4
v2[3] = v5
v2[4] = v6
v2[5] = {Type = "Pop Bubbles", Amount = 5000}
v2[6] = {
    Type = "Have Total",
    Temporary = true,
    Tag = "PreciseMarksSpawned",
    Amount = 250,
    Description = "Spawn 250 Precise Marks.",
}
v2[7] = {Type = "Collect Tokens", Tag = "Duped Ability", Amount = 250}
v1[16] = v2
v2 = {}
v3 = {Type = "Collect Pollen"}
local u419 = tostring("18000000000000000")

function v3.Amount() -- Line: 3; upvalues: u419 (val)
    return u419
end

v4 = {Type = "Collect Pollen", Zone = "Bamboo Field"}
local u424 = tostring("1000000000000000")

function v4.Amount() -- Line: 3; upvalues: u424 (val)
    return u424
end

v5 = {Type = "Collect Pollen", Zone = "Pineapple Patch"}
local u429 = tostring("1000000000000000")

function v5.Amount() -- Line: 3; upvalues: u429 (val)
    return u429
end

v6 = {Type = "Collect Pollen", Zone = "Rose Field"}
local u434 = tostring("1000000000000000")

function v6.Amount() -- Line: 3; upvalues: u434 (val)
    return u434
end

v7 = {Type = "Collect Pollen", Zone = "Mountain Top Field"}
local u439 = tostring("1000000000000000")

function v7.Amount() -- Line: 3; upvalues: u439 (val)
    return u439
end

v2[1] = v3
v2[2] = v4
v2[3] = v5
v2[4] = v6
v2[5] = v7
v2[6] = {Type = "Spawn Flames", Amount = 7500}
v2[7] = {Type = "Catch Falling Coconuts", Amount = 100}
v2[8] = {
    Type = "Have Total",
    Temporary = true,
    Tag = "Conversion Links",
    Amount = 500,
    Description = "Complete 500 Honey Conversion Links.",
}
v2[9] = {Type = "Collect Tokens", Tag = "Red Ability", Amount = 2500}
v1[17] = v2
v2 = {}
v3 = {Type = "Collect Pollen"}
local u449 = tostring("20000000000000000")

function v3.Amount() -- Line: 3; upvalues: u449 (val)
    return u449
end

v4 = {Type = "Collect Pollen", Color = "Red"}
local u454 = tostring("3000000000000000")

function v4.Amount() -- Line: 3; upvalues: u454 (val)
    return u454
end

v5 = {Type = "Collect Pollen", Color = "Blue"}
local u459 = tostring("3000000000000000")

function v5.Amount() -- Line: 3; upvalues: u459 (val)
    return u459
end

v6 = {Type = "Collect Pollen", Color = "White"}
local u464 = tostring("3000000000000000")

function v6.Amount() -- Line: 3; upvalues: u464 (val)
    return u464
end

v2[1] = v3
v2[2] = v4
v2[3] = v5
v2[4] = v6
v2[5] = {Type = "Use Gumdrops", Amount = 3000}
v2[6] = {Type = "Catch Fuzz Bombs", Amount = 250}
v2[7] = {Type = "Collect Tokens", Amount = 15000}
v2[8] = {
    Type = "Have Total",
    Temporary = true,
    Tag = "MarksInTriangulates",
    Amount = 500,
    Description = "Capture 500 Marks in Triangulates.",
}
v1[18] = v2
v2 = {}
v3 = {Type = "Collect Pollen"}
local u474 = tostring("25000000000000000")

function v3.Amount() -- Line: 3; upvalues: u474 (val)
    return u474
end

v4 = {Type = "Collect Pollen", Zone = "Sunflower Field"}
local u479 = tostring("1000000000000000")

function v4.Amount() -- Line: 3; upvalues: u479 (val)
    return u479
end

v5 = {Type = "Collect Pollen", Zone = "Mushroom Field"}
local u484 = tostring("1000000000000000")

function v5.Amount() -- Line: 3; upvalues: u484 (val)
    return u484
end

v6 = {Type = "Collect Pollen", Zone = "Blue Flower Field"}
local u489 = tostring("1000000000000000")

function v6.Amount() -- Line: 3; upvalues: u489 (val)
    return u489
end

v7 = {Type = "Collect Pollen", Zone = "Strawberry Field"}
local u494 = tostring("1000000000000000")

function v7.Amount() -- Line: 3; upvalues: u494 (val)
    return u494
end

local v8 = {Type = "Collect Pollen", Zone = "Cactus Field"}
local u499 = tostring("1000000000000000")

function v8.Amount() -- Line: 3; upvalues: u499 (val)
    return u499
end

local v9 = {Type = "Collect Pollen", Zone = "Pine Tree Forest"}
local u504 = tostring("1000000000000000")

function v9.Amount() -- Line: 3; upvalues: u504 (val)
    return u504
end

local v10 = {Type = "Collect Pollen", Zone = "Coconut Field"}
local u509 = tostring("1000000000000000")

function v10.Amount() -- Line: 3; upvalues: u509 (val)
    return u509
end

local v11 = {Type = "Collect Pollen", Zone = "Pepper Patch"}
local u514 = tostring("1000000000000000")

function v11.Amount() -- Line: 3; upvalues: u514 (val)
    return u514
end

local v12 = {Type = "Collect Goo"}
local u519 = tostring("1500000000000000")

function v12.Amount() -- Line: 3; upvalues: u519 (val)
    return u519
end

v2[1] = v3
v2[2] = v4
v2[3] = v5
v2[4] = v6
v2[5] = v7
v2[6] = v8
v2[7] = v9
v2[8] = v10
v2[9] = v11
v2[10] = v12
v2[11] = {Type = "Pop Bubbles", Amount = 7500}
v2[12] = {Type = "Complete RBC Round", Round = 15}
v1[19] = v2
v2 = {}
v3 = {Type = "Collect Pollen"}
local u527 = tostring("30000000000000000")

function v3.Amount() -- Line: 3; upvalues: u527 (val)
    return u527
end

v4 = {Type = "Collect Pollen", Color = "Red"}
local u532 = tostring("5000000000000000")

function v4.Amount() -- Line: 3; upvalues: u532 (val)
    return u532
end

v5 = {Type = "Collect Pollen", Color = "Blue"}
local u537 = tostring("5000000000000000")

function v5.Amount() -- Line: 3; upvalues: u537 (val)
    return u537
end

v6 = {Type = "Collect Pollen", Color = "White"}
local u542 = tostring("5000000000000000")

function v6.Amount() -- Line: 3; upvalues: u542 (val)
    return u542
end

v7 = {Type = "Collect Goo"}
local u547 = tostring("2000000000000000")

function v7.Amount() -- Line: 3; upvalues: u547 (val)
    return u547
end

v2[1] = v3
v2[2] = v4
v2[3] = v5
v2[4] = v6
v2[5] = v7
v2[6] = {Type = "Collect Tokens", Amount = 25000}
v2[7] = {Type = "Pop Bubbles", Amount = 10000}
v2[8] = {Type = "Spawn Flames", Amount = 15000}
v2[9] = {Type = "Use Gumdrops", Amount = 5000}
v2[10] = {
    Type = "Defeat Monsters",
    MonsterType = "Ant",
    Amount = 500,
    MonsterTypes = {"Ant", "Fire Ant", "Army Ant", "Flying Ant", "Giant Ant"},
}
v2[11] = {Type = "Catch Falling Coconuts", Amount = 250}
v2[12] = {Type = "Catch Fuzz Bombs", Amount = 500}
v2[13] = {Type = "Complete RBC Round", Round = 20}
v2[14] = {
    Type = "Have Total",
    Temporary = true,
    Tag = "Conversion Links",
    Amount = 1000,
    Description = "Complete 1,000 Honey Conversion Links.",
}
v2[15] = {
    Type = "Have Total",
    Temporary = true,
    Tag = "PreciseMarksSpawned",
    Amount = 500,
    Description = "Spawn 500 Precise Marks.",
}
v2[16] = {
    Type = "Have Total",
    Temporary = true,
    Tag = "MarksInTriangulates",
    Amount = 1000,
    Description = "Capture 1,000 Marks in Triangulates.",
}
v4 = {Type = "Collect Pollen", Zone = "Sunflower Field"}
local u570 = tostring("1000000000000000")

function v4.Amount() -- Line: 3; upvalues: u570 (val)
    return u570
end

v5 = {Type = "Collect Pollen", Zone = "Dandelion Field"}
local u575 = tostring("1000000000000000")

function v5.Amount() -- Line: 3; upvalues: u575 (val)
    return u575
end

v6 = {Type = "Collect Pollen", Zone = "Mushroom Field"}
local u580 = tostring("1000000000000000")

function v6.Amount() -- Line: 3; upvalues: u580 (val)
    return u580
end

v7 = {Type = "Collect Pollen", Zone = "Blue Flower Field"}
local u585 = tostring("1000000000000000")

function v7.Amount() -- Line: 3; upvalues: u585 (val)
    return u585
end

v8 = {Type = "Collect Pollen", Zone = "Clover Field"}
local u590 = tostring("1000000000000000")

function v8.Amount() -- Line: 3; upvalues: u590 (val)
    return u590
end

v9 = {Type = "Collect Pollen", Zone = "Spider Field"}
local u595 = tostring("1000000000000000")

function v9.Amount() -- Line: 3; upvalues: u595 (val)
    return u595
end

v10 = {Type = "Collect Pollen", Zone = "Strawberry Field"}
local u600 = tostring("1000000000000000")

function v10.Amount() -- Line: 3; upvalues: u600 (val)
    return u600
end

v11 = {Type = "Collect Pollen", Zone = "Bamboo Field"}
local u605 = tostring("1000000000000000")

function v11.Amount() -- Line: 3; upvalues: u605 (val)
    return u605
end

v12 = {Type = "Collect Pollen", Zone = "Pineapple Patch"}
local u610 = tostring("1000000000000000")

function v12.Amount() -- Line: 3; upvalues: u610 (val)
    return u610
end

local v13 = {Type = "Collect Pollen", Zone = "Stump Field"}
local u615 = tostring("1000000000000000")

function v13.Amount() -- Line: 3; upvalues: u615 (val)
    return u615
end

local v14 = {Type = "Collect Pollen", Zone = "Cactus Field"}
local u620 = tostring("1000000000000000")

function v14.Amount() -- Line: 3; upvalues: u620 (val)
    return u620
end

local v15 = {Type = "Collect Pollen", Zone = "Pumpkin Patch"}
local u625 = tostring("1000000000000000")

function v15.Amount() -- Line: 3; upvalues: u625 (val)
    return u625
end

local v16 = {Type = "Collect Pollen", Zone = "Pine Tree Forest"}
local u630 = tostring("1000000000000000")

function v16.Amount() -- Line: 3; upvalues: u630 (val)
    return u630
end

local v17 = {Type = "Collect Pollen", Zone = "Rose Field"}
local u635 = tostring("1000000000000000")

function v17.Amount() -- Line: 3; upvalues: u635 (val)
    return u635
end

local v18 = {Type = "Collect Pollen", Zone = "Mountain Top Field"}
local u640 = tostring("1000000000000000")

function v18.Amount() -- Line: 3; upvalues: u640 (val)
    return u640
end

v2[17] = {
    Type = "Have Total",
    Temporary = true,
    Tag = "NumBeeMutations",
    Amount = 50,
    Description = "Grant Bees a Mutation 50 times.",
}
v2[18] = v4
v2[19] = v5
v2[20] = v6
v2[21] = v7
v2[22] = v8
v2[23] = v9
v2[24] = v10
v2[25] = v11
v2[26] = v12
v2[27] = v13
v2[28] = v14
v2[29] = v15
v2[30] = v16
v2[31] = v17
v2[32] = v18
v3 = {Type = "Collect Pollen", Zone = "Coconut Field"}
local u645 = tostring("1000000000000000")

function v3.Amount() -- Line: 3; upvalues: u645 (val)
    return u645
end

v4 = {Type = "Collect Pollen", Zone = "Pepper Patch"}
local u650 = tostring("1000000000000000")

function v4.Amount() -- Line: 3; upvalues: u650 (val)
    return u650
end

v2[33] = v3
v2[34] = v4
v2[35] = {Type = "Collect Tokens", Tag = "Honey", Amount = 10000}
v2[36] = {Type = "Collect Tokens", Tag = "Bomb", Amount = 5000}
v1[20] = v2

return v1