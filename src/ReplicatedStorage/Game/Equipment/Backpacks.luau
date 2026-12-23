--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Equipment.Backpacks
-- Decompile time: 1.30 ms

local BoolValue, v1
local u0 = {}
local GearAttachmentManager = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Utils")):WaitForChild("GearAttachmentManager"))
local u20 = {
    None = {Description = "No container.", Cost = 0, Capacity = 0},
    Pouch = {Description = "A small bag. Holds up to 200 pollen.", Cost = 0, Capacity = 200},
    Jar = {Description = "A durable plastic jar. Holds up to 750 pollen.", Cost = 650, Capacity = 750},
    Backpack = {Description = "A heavy-duty backpack. Holds up to 3,500 pollen.", Cost = 5500, Capacity = 3500},
    Canister = {Description = "A high-tech container. Holds up to 10,000 pollen.", Cost = 22000, Capacity = 10000},
    ["Mega-Jug"] = {Description = "A humongous jug! Holds up to 25,000 pollen.", Cost = 50000, Capacity = 25000},
    Compressor = {
        Description = "A machine which packs pollen down to increase storage capacity to 50,000.",
        Cost = 160000,
        Capacity = 50000,
    },
    ["Elite Barrel"] = {
        Description = "The worlds most advanced barrel. Holds up to 125,000 pollen.",
        Cost = 650000,
        Capacity = 125000,
    },
    ["Port-O-Hive"] = {
        Description = "A miniature hive you can wear on your back! Can store up to 250,000 pollen.",
        Cost = 1250000,
        Capacity = 250000,
    },
    ["Porcelain Port-O-Hive"] = {
        Description = "The rarest and most precious Port-O-Hive in the world. Can store up to 600,000 pollen.",
        Cost = 250000000,
        Capacity = 600000,
    },
    ["Debug-Bag"] = {
        Description = "A miniature hive you can wear on your back! Can store up to 150,000 pollen.",
        Cost = (1 / 0),
        Capacity = 500000,
    },
}
local BackpackModels = ((game:GetService("ReplicatedStorage")):WaitForChild("Assets")):WaitForChild("BackpackModels")
local UpdateMeter = script:WaitForChild("UpdateMeter")

local function resetGeneratedContainerChildren(a1) -- Line: 65
    for i, v in ipairs(a1:GetChildren()) do
        if not v:IsA("Script") then
            if v:IsA("BoolValue") and v.Name == "NoMorph" then
                v:Destroy()
            end
        elseif v.Name == "UpdateMeter" or v:IsA("BoolValue") and v.Name == "NoMorph" then
            v:Destroy()
        end
    end
end

for k, v in pairs(u20) do
    v1 = BackpackModels:FindFirstChild(k)

    if v1 then
        resetGeneratedContainerChildren(v1)

        UpdateMeter:Clone().Parent = v1
        BoolValue = Instance.new("BoolValue")
        BoolValue.Name = "NoMorph"
        BoolValue.Value = true
        BoolValue.Parent = v1
        v.Model = v1
    end
end

function u0.GetStat(a1, a2) -- Line: 86; upvalues: u20 (val)
    local v1 = u20[a1]

    if v1 then
        return v1[a2]
    end

    return nil
end

function u0.Exists(a1) -- Line: 95; upvalues: u20 (val)
    return u20[a1] ~= nil
end

function u0.Make(a1) -- Line: 99; upvalues: u0 (val), GearAttachmentManager (val)
    local v1 = u0.GetStat(a1, "Model")

    if v1 then
        return GearAttachmentManager.Prepare(v1:Clone())
    end

    return nil
end

function u0.SyncStats(a1) -- Line: 108; upvalues: u0 (val)
    local v1
    local Backpacks = a1.Backpacks

    if not Backpacks then
        v1 = {"Pouch"}
    else
        for i, v in ipairs(Backpacks) do
            if u0.Exists(v) then
                table.insert(
                    {},
                    v
                )
            end
        end
    end

    a1.Backpacks = v1
    local EquippedAccessories = a1.EquippedAccessories and a1.EquippedAccessories.Container

    if EquippedAccessories then
        a1.EquippedBackpack = "None"
        return
    end

    if a1.EquippedBackpack == nil or not u0.Exists(a1.EquippedBackpack) then
        a1.EquippedBackpack = "Pouch"
    end
end

return u0