--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Combat.DigitalBeeConstants
-- Decompile time: 0.98 ms

local u0 = {DRIVE_STAT_PATH = {"MiscInfo", "DBDrives"}, MAX_DRIVES_PER_TYPE = 500}
u0.MAX_DRIVE_ENHANCEMENTS = u0.MAX_DRIVES_PER_TYPE * 4
u0.DRIVE_COUNT_INDICES = {RedDrive = 1, WhiteDrive = 2, BlueDrive = 3, GlitchedDrive = 4}
u0.DRIVE_TO_BEE_STAT_NAME = {
    RedDrive = "Attack",
    WhiteDrive = "Gather Amount",
    BlueDrive = "Convert Amount",
    GlitchedDrive = "Ability Rate",
}
u0.STAT_BONUS_VALUE_PER_DRIVE = {RedDrive = 0.03, WhiteDrive = 0.25, BlueDrive = 2, GlitchedDrive = 0.0005}

function u0.EnsureDriveData(a1) -- Line: 26; upvalues: u0 (val)
    local Counts_4, v1

    if type(a1) ~= "table" then
        return nil
    end

    a1.MiscInfo = not (type(a1.MiscInfo) ~= "table") and a1.MiscInfo or {}
    local DBDrives = a1.MiscInfo.DBDrives

    if type(DBDrives) ~= "table" then
        a1.MiscInfo.DBDrives = {}
    end

    DBDrives.Counts = not (type(DBDrives.Counts) ~= "table") and DBDrives.Counts or {0, 0, 0, 0}

    for i = 1, 4 do
        Counts_4 = DBDrives.Counts
        v1 = math.floor((tonumber(DBDrives.Counts[i])) or 0)
        Counts_4[i] = (math.clamp(v1, 0, u0.MAX_DRIVES_PER_TYPE))
    end

    if DBDrives.Recent ~= nil and u0.DRIVE_COUNT_INDICES[DBDrives.Recent] == nil then
        DBDrives.Recent = nil
    end

    return DBDrives
end

function u0.GetDriveEnhancementCount(a1, a2) -- Line: 50; upvalues: u0 (val)
    local v1 = u0.EnsureDriveData(a1)

    if not v1 then
        return 0
    end

    local v2 = u0.DRIVE_COUNT_INDICES[a2]

    if not v2 then
        return 0
    end

    return (math.min(tonumber(v1.Counts[v2]) or 0, u0.MAX_DRIVES_PER_TYPE))
end

function u0.GetTotalDriveEnhancementCount(a1) -- Line: 64; upvalues: u0 (val)
    return (u0.GetDriveEnhancementCount(a1, "RedDrive"))
        + u0.GetDriveEnhancementCount(a1, "BlueDrive")
        + u0.GetDriveEnhancementCount(a1, "WhiteDrive")
        + u0.GetDriveEnhancementCount(a1, "GlitchedDrive")
end

function u0.DigitalBeeIsMaxed(a1) -- Line: 71; upvalues: u0 (val)
    return u0.MAX_DRIVE_ENHANCEMENTS <= (u0.GetTotalDriveEnhancementCount(a1))
end

return u0