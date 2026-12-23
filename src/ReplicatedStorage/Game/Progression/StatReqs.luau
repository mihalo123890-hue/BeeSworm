--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Progression.StatReqs
-- Decompile time: 1.74 ms

local Name, statState1, v1
local Children = script:GetChildren()
local v2 = {"Check", "Description"}
local u50 = {}
local u53 = {}

for i, v in ipairs(Children) do
    v1 = require(v)
    Name = v.Name
    v1.Name = Name

    for k, i2 in pairs(v2) do
        if not v1[i2] then
            error("Requirement definition \"" .. (tostring(Name)) .. "\" does not have " .. tostring(i2))
        end
    end

    u50[Name] = v1
end

function u53.Get(a1) -- Line: 16; upvalues: u50 (val)
    return u50[a1]
end

function u53.GetTypes() -- Line: 20; upvalues: u50 (val)
    return u50
end

function statState1(a1, a2, a3) -- Line: 24; upvalues: statState1 (val), u50 (val)
    local v1

    if a2.Any then
        v1 = false

        for i2, i3 in ipairs(a2.Any) do
            v1 = statState1(a1, i3)

            if v1 then
                if a2.Negate then
                    v1 = not v1
                end

                if not v1 and a2.Or then
                    v1 = statState1(a1, a2.Or)
                end

                if v1 and a2.And then
                    v1 = statState1(a1, a2.And)
                end

                return v1
            end
        end

        if a2.Negate then
            v1 = not v1
        end

        if not v1 and a2.Or then
            v1 = statState1(a1, a2.Or)
        end

        if v1 and a2.And then
            v1 = statState1(a1, a2.And)
        end

        return v1
    end

    if a2.Type then
        local v2 = u50[a2.Type]

        if not v2 then
            if a3 then
                print("there is no req of type " .. tostring(a2.Type))
            end

            return false
        end

        v1 = v2.Check(a2, a1)

        if a2.Negate then
            v1 = not v1
        end

        if not v1 and a2.Or then
            v1 = statState1(a1, a2.Or)
        end

        if v1 and a2.And then
            v1 = statState1(a1, a2.And)
        end

        return v1
    end

    if a2.All then
        local All = a2.All
    end

    v1 = true

    for i, v in ipairs(a2) do
        if not statState1(a1, v, a3) then
            v1 = false
            break
        end
    end

    if a2.Negate then
        v1 = not v1
    end

    if not v1 and a2.Or then
        v1 = statState1(a1, a2.Or)
    end

    if v1 and a2.And then
        v1 = statState1(a1, a2.And)
    end

    return v1
end

function u53.Check(a1, a2, a3) -- Line: 69; upvalues: statState1 (val)
    if a1 == nil then
        if a3 then
            print("the stats are nil")
        end

        return false
    end

    if a2 ~= nil then
        return (statState1(a1, a2, a3))
    end

    if a3 then
        print("the req is nil")
    end

    return false
end

local function statState3(a1) -- Line: 85; upvalues: u50 (val)
    local v1 = u50[a1.Type]

    if not v1 then
        return "error (invalid requirement type " .. (tostring(a1.Type)) .. ")"
    end

    if a1.HideDescription then
        return nil
    end

    return v1.Description(a1)
end

function u53.Description(a1) -- Line: 99; upvalues: statState3 (val), u50 (val)
    local v1, v2

    if a1 == nil then
        return false
    end

    if a1.Type then
        return statState3(a1)
    end

    if #a1 == 1 then
        return statState3(a1[1])
    end

    local v3 = {}

    for i, v in ipairs(a1) do
        v2 = u50[v.Type]
        v1 = if not v2 then
            "error (invalid requirement type " .. (tostring(v.Type)) .. ")"
        else
            if not v.HideDescription then v2.Description(v) else nil

        if v1 then
            table.insert(v3, (tostring(v1)))
        end
    end

    if #v3 == 0 then
        return nil
    end

    if #v3 == 1 then
        return v3[1]
    end

    if #v3 == 2 then
        return v3[1] .. " and " .. v3[2]
    end

    return (table.concat(v3, ", ", 1, #v3 - 1)) .. ", and " .. v3[#v3]
end

local function statState5(a1, a2) -- Line: 129; upvalues: u50 (val)
    local v1 = u50[a1.Type]

    if not v1 then
        return "error"
    end

    if v1.ProgressDescription then
        return v1.ProgressDescription(a1, a2)
    end

    return nil
end

function u53.ProgressDescription(a1, a2) -- Line: 142; upvalues: statState5 (val)
    if a2 == nil then
        return false
    end

    if a2.Type then
        return statState5(a2, a1)
    end

    return statState5(a2[1], a1)
end

function u53.Desc(a1) -- Line: 152; upvalues: u53 (val)
    return u53.Description(a1)
end

return u53