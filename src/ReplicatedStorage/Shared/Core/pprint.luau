--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Shared.Core.pprint
-- Decompile time: 10.51 ms

local sourceData
local u0 = {VERSION = "0.1"}
local u2 = 1
u0.defaults = {
    depth_limit = false,
    show_nil = true,
    show_boolean = true,
    show_number = true,
    show_string = true,
    show_table = true,
    show_function = false,
    show_thread = false,
    show_userdata = false,
    show_metatable = false,
    show_all = false,
    use_tostring = false,
    filter_function = nil,
    object_cache = "local",
    indent_size = 2,
    level_width = 80,
    wrap_string = true,
    wrap_array = false,
    sort_keys = true,
}
local u23 = {
    ["nil"] = 1,
    boolean = 2,
    number = 3,
    string = 4,
    table = 5,
    ["function"] = 6,
    thread = 7,
    userdata = 8,
}
local u32 = {
    ["\007"] = "\\a",
    ["\008"] = "\\b",
    ["\012"] = "\\f",
    ["\n"] = "\\n",
    ["\r"] = "\\r",
    ["\t"] = "\\t",
    ["\011"] = "\\v",
    ["\\"] = "\\\\",
}
local u41 = {table = true, ["function"] = true, thread = true, userdata = true}

function sourceData(a1, a2, a3) -- Line: 52; upvalues: u23 (val), u41 (val), sourceData (val)
    if not a2.visited_tables then
        a2.visited_tables = setmetatable(
            {},
            {__mode = "k"}
        )
    end

    local v1 = type(a1)

    if not u23[v1] and not a3.show_table then
        return
    end

    if u23[v1] and not a3["show_" .. v1] then
        return
    end

    if u41[v1] or u23[v1] == nil then
        if not a2[v1] then
            a2[v1] = (setmetatable(
                {},
                {__mode = "k"}
            ))
            a2[v1]._cnt = 0
        end

        if not a2[v1][a1] then
            a2[v1]._cnt = a2[v1]._cnt + 1
            a2[v1][a1] = a2[v1]._cnt
        end
    end

    if v1 ~= "table" and u23[v1] ~= nil then
        return
    end

    if a2.visited_tables[a1] == false then
        return
    end

    if a2.visited_tables[a1] ~= nil then
        a2.visited_tables[a1] = a2.visited_tables[a1] + 1
        return
    end

    a2.visited_tables[a1] = 1

    for k, v in pairs(a1) do
        sourceData(k, a2, a3)
        sourceData(v, a2, a3)
    end

    local v2 = getmetatable(a1)

    if v2 and a3.show_metatable then
        sourceData(v2, a2, a3)
    end
end

local function pprintModule2(a1, a2) -- Line: 93
    local v1, v2, v3, v4, v5, v6

    while #a1 > 0 do
        if not (#a2 > 0) then
            break
        end

        v1, v2 = a1:find("%d+")
        v3, v4 = a2:find("%d+")

        if v1 and v3 then
            v5 = a1:sub(1, v1 - 1)
            v6 = a2:sub(1, v3 - 1)

            if v5 ~= v6 then
                return v5 < v6
            end

            v6 = tonumber((a1:sub(v1, v2)))
            v5 = tonumber((a2:sub(v3, v4)))

            if v6 ~= v5 then
                return v6 < v5
            end

            a1:sub(v2 + 1)
            a2:sub(v4 + 1)
            continue
        end

        return a1 < a2
    end

    return a1 < a2
end

local function memoryMatchData(a1, a2) -- Line: 115; upvalues: pprintModule2 (val), u23 (val)
    local v1 = type(a1)
    local v2 = type(a2)

    if v1 == "number" and v2 == "number" then
        return a1 < a2
    end

    if v1 == "string" and v2 == "string" then
        return (pprintModule2(a1, a2))
    end

    if v1 == v2 then
        return (pprintModule2(tostring(a1), (tostring(a2))))
    end

    return (u23[v1] or 9) < (u23[v2] or 9)
end

local function profileData(a1) -- Line: 129; upvalues: u0 (val), u23 (val)
    local v1 = not (a1 ~= nil) and {} or a1

    for k, v in pairs(u0.defaults) do
        if v1[k] == nil then
            v1[k] = v
        end

        if v1.show_all then
            for k2, i in pairs(u23) do
                v1["show_" .. k2] = true
            end

            v1.show_metatable = true
        end
    end

    return v1
end

function u0.setup(a1) -- Line: 145; upvalues: u0 (val), profileData (val)
    u0.defaults = profileData(a1)
end

function u0.pformat(a1, a2, a3)
    -- Line: 149
    -- upvalues: profileData (val), u0 (val), u32 (val), u2 (ref), memoryMatchData (val), sourceData (val)
    local u23, v1, v2
    local u5 = profileData(a2)
    local u6 = {}
    local u8 = a3

    if not u8 then
        function u8(a1) -- Line: 153; upvalues: u6 (val)
            table.insert(u6, a1)
        end
    end

    if u5.object_cache ~= "global" then
        u23 = not (u5.object_cache ~= "local") and {} or nil
    else
        u23 = u0._cache or {}
        u0._cache = nil
    end

    local u24 = ""
    local u25 = {indent = "", len = 0}
    local u28 = {}

    local function serviceRef(a1) -- Line: 172
        return (tostring(a1))
    end

    local function partData(a1) -- Line: 175
        if a1 == (1 / 0) then
            return "[[math.huge]]"
        end

        return (tostring(a1))
    end

    local function modelData(a1) -- Line: 178
        return ""
    end

    local function pprintModule9(a1, a2) -- Line: 181; upvalues: u32 (upval), u25 (val), u5 (val), u8 (val), u24 (ref)
        local v1
        local v2 = a1:gsub("([%c\\])", u32)
        local v3 = v2:find("\"")
        local v4 = v2:find("'")

        if not v3 or not v4 then
            v1 = if not v4 then "'" else "\""
        else
            v2 = v2:gsub("\"", "\\\"")
            v1 = "\""
        end

        local v5 = (if not a2 then 2 else 4) + #v2 + u25.len

        if u5.level_width < v5 then
            u8(u24)

            u24 = "\n"
            local indent = u25.indent

            u8(u24)

            u24 = indent
            u25.len = 0

            if u5.wrap_string then
                v5 = #v2 + v4

                if u5.level_width < v5 then
                    local indent_3, v6
                    u25.len = u25.len + 2

                    if not (u5.level_width < u25.len) then
                        u8(u24)

                        u24 = "[["
                    else
                        u8(u24)

                        u24 = "\n"
                        local indent_2 = u25.indent

                        u8(u24)

                        u25.len = 0
                        u8(indent_2)

                        u24 = "[["
                        u25.len = 2
                    end

                    while true do
                        if not (u5.level_width <= #v2 + u25.len) then
                            break
                        end

                        v5 = u5.level_width - u25.len
                        v6 = string.sub(v2, 1, v5)
                        u25.len = u25.len + #v6

                        u8(u24)
                        u8(v6)

                        u24 = "\n"
                        indent_3 = u25.indent

                        u8(u24)

                        u24 = indent_3
                        u25.len = 0
                        v2 = string.sub(v2, v5 + 1)
                    end

                    u25.len = u25.len + #v2

                    if not (u5.level_width < u25.len) then
                        u8(u24)

                        u24 = v2
                    else
                        u8(u24)

                        u24 = "\n"
                        local indent_4 = u25.indent

                        u8(u24)

                        u25.len = 0
                        u8(indent_4)

                        u24 = v2
                        u25.len = #v2
                    end

                    return "]]"
                end
            end
        end

        return a2 and "[[" .. v2 .. "]]" or v1 .. v2 .. v1
    end

    local function badgeData2(a1)
        -- Line: 254
        -- upvalues: u5 (val), pprintModule9 (val), u23 (ref), u2 (upval), u25 (val), u8 (val), u24 (ref), u28 (val)
        -- upvalues: modelData (ref), memoryMatchData (upval)
        local indent, indent_2, indent_3, indent_4, indent_5, indent_6, indent_7, len, len_2, len_3, position2,
            show_metatable, table_2, u525, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12

        if u5.use_tostring then
            v2 = getmetatable(a1)

            if v2 and v2.__tostring then
                return (pprintModule9(tostring(a1), true))
            end
        end

        v2 = type(a1)

        if not u5.object_cache then
            v7 = nil
            v9 = tonumber(u5.depth_limit)

            if v9 and v9 < u2 then
                if v7 then
                    return string.format("[[%s %d]]...", v2, v7)
                end

                return (pprintModule9(tostring(a1), true))
            end

            v8 = #a1
            u525 = false
            u25.len = u25.len + 1
            len = u25.len

            if not (u5.level_width < len) then
                u8(u24)

                u24 = "{"
            else
                u8(u24)

                u24 = "\n"
                indent = u25.indent

                u8(u24)

                u25.len = 0
                u8(indent)

                u24 = "{"
                u25.len = 1
            end

            u25.indent = string.rep(" ", u5.indent_size + #u25.indent)
            v10 = string.rep(" ", u5.indent_size - 1)
            u25.len = u25.len + #v10

            if gameplayAmount2 then
                u8(u24)

                u24 = v10
            elseif not (u25.len <= u5.level_width) then
                u8(u24)

                u24 = "\n"
                indent_2 = u25.indent

                u8(u24)

                u25.len = 0
                u8(indent_2)

                u24 = v10
                u25.len = #v10
            else
                u8(u24)

                u24 = v10
            end

            if v7 then
                v11, v12 = string.format("--[[%s %d]] ", v2, v7)
                u25.len = u25.len + #v11

                if v12 then
                    u8(u24)

                    u24 = v11
                elseif not (u25.len <= u5.level_width) then
                    u8(u24)

                    u24 = "\n"
                    indent_3 = u25.indent

                    u8(u24)

                    u25.len = 0
                    u8(indent_3)

                    u24 = v11
                    u25.len = #v11
                else
                    u8(u24)

                    u24 = v11
                end
            end

            v1 = a1

            for i = 1, v8 do
                v3 = v1[i]

                if u28[type(v3)] ~= modelData then
                    if not u5.filter_function or not u5.filter_function(v3, i, v1) then
                        if u5.wrap_array then
                            u8(u24)

                            u24 = "\n"
                            indent_4 = u25.indent

                            u8(u24)

                            u24 = indent_4
                            u25.len = 0
                            u525 = true
                        end

                        u2 = u2 + 1
                        table_2 = u28[type(v3)] or u28.table
                        v4 = (if not u5.filter_function then
                            table_2(v3)
                        else
                            if not u5.filter_function(v3, nil, nil) then table_2(v3) else "")
                            .. ", "
                        u25.len = u25.len + #v4
                        len_2 = u25.len

                        if not (u5.level_width < len_2) then
                            u8(u24)

                            u24 = v4
                        else
                            u8(u24)

                            u24 = "\n"
                            indent_5 = u25.indent

                            u8(u24)

                            u25.len = 0
                            u8(indent_5)

                            u24 = v4
                            u25.len = #v4
                        end

                        u2 = u2 - 1
                    end
                end
            end

            function position2(a1, a2, a3)
                -- Line: 376
                -- upvalues: u28 (upval), modelData (upval), u5 (upval), u8 (upval), u24 (upval), u25 (upval)
                -- upvalues: u525 (ref), u2 (upval)
                if u28[type(a2)] ~= modelData and u28[type(a1)] ~= modelData then
                    if not u5.filter_function or not u5.filter_function(a2, a1, a3) then
                        local v1
                        u8(u24)

                        u24 = "\n"
                        local indent = u25.indent

                        u8(u24)

                        u24 = indent
                        u25.len = 0
                        u525 = true

                        if not (if type(a1) ~= "string" then false else a1:match("^[%a_][%a%d_]*$")) then
                            u25.len = u25.len + 1
                            local len = u25.len

                            if not (u5.level_width < len) then
                                u8(u24)

                                u24 = "["
                            else
                                u8(u24)

                                u24 = "\n"
                                local indent_2 = u25.indent

                                u8(u24)

                                u25.len = 0
                                u8(indent_2)

                                u24 = "["
                                u25.len = 1
                            end

                            local table_2 = u28[type(a1)] or u28.table
                            local v2 = if not u5.filter_function then
                                table_2(a1)
                            else
                                if not u5.filter_function(a1, nil, nil) then table_2(a1) else ""

                            if not string.match(v2, "%[%[") then
                                u25.len = u25.len + #v2
                                u8(u24)

                                u24 = v2
                            else
                                v1 = " " .. v2 .. " "
                                u25.len = u25.len + #v1

                                u8(u24)

                                u24 = v1
                            end

                            u25.len = u25.len + 1
                            local len_2 = u25.len

                            if not (u5.level_width < len_2) then
                                u8(u24)

                                u24 = "]"
                            else
                                u8(u24)

                                u24 = "\n"
                                local indent_3 = u25.indent

                                u8(u24)

                                u25.len = 0
                                u8(indent_3)

                                u24 = "]"
                                u25.len = 1
                            end
                        else
                            u25.len = u25.len + #a1
                            u8(u24)

                            u24 = a1
                        end

                        u25.len = u25.len + 3
                        u8(u24)

                        u24 = " = "
                        u2 = u2 + 1
                        local table_3 = u28[type(a2)] or u28.table
                        v1 = if not u5.filter_function then
                            table_3(a2)
                        else
                            if not u5.filter_function(a2, nil, nil) then table_3(a2) else ""
                        u25.len = u25.len + #v1

                        u8(u24)

                        u2 = u2 - 1
                        u25.len = u25.len + 1

                        u8(v1)

                        u24 = ","
                    end
                end
            end

            if not u5.sort_keys then
                for k, v in pairs(v1) do
                    v5 = tonumber(k)

                    if v5 ~= k or v8 < v5 then
                        position2(k, v, v1)
                    end
                end
            else
                v12 = {}

                for k2, j in pairs(v1) do
                    v6 = tonumber(k2)

                    if v6 ~= k2 or v8 < v6 then
                        table.insert(v12, k2)
                    end
                end

                table.sort(v12, memoryMatchData)

                for i2, k3 in ipairs(v12) do
                    position2(k3, v1[k3], v1)
                end
            end

            show_metatable = u5.show_metatable and getmetatable(v1)

            if show_metatable then
                position2("__metatable", show_metatable, v1)
            end

            v11 = -u5.indent_size
            u25.indent = string.rep(" ", v11 + #u25.indent)
            u24 = string.gsub(u24, "^ +$", "")
            u24 = string.gsub(u24, ",%s*$", " ")

            if u525 then
                u8(u24)

                u24 = "\n"
                indent_6 = u25.indent

                u8(u24)

                u24 = indent_6
                u25.len = 0
            end

            u25.len = u25.len + 1
            len_3 = u25.len

            if not (u5.level_width < len_3) then
                u8(u24)

                u24 = "}"
            else
                u8(u24)

                u24 = "\n"
                indent_7 = u25.indent

                u8(u24)

                u25.len = 0
                u8(indent_7)

                u24 = "}"
                u25.len = 1
            end

            return ""
        end

        v8 = u23.visited_tables[a1]
        v7 = u23[v2][a1]

        if v8 == false then
            return (pprintModule9(string.format("%s %d", v2, v7), true))
        end

        if not (v8 > 1) then
            v7 = nil
        else
            u23.visited_tables[a1] = false
        end

        v9 = tonumber(u5.depth_limit)

        if v9 and v9 < u2 then
            if v7 then
                return string.format("[[%s %d]]...", v2, v7)
            end

            return (pprintModule9(tostring(a1), true))
        end

        v8 = #a1
        u525 = false
        u25.len = u25.len + 1
        len = u25.len

        if not (u5.level_width < len) then
            u8(u24)

            u24 = "{"
        else
            u8(u24)

            u24 = "\n"
            indent = u25.indent

            u8(u24)

            u25.len = 0
            u8(indent)

            u24 = "{"
            u25.len = 1
        end

        u25.indent = string.rep(" ", u5.indent_size + #u25.indent)
        v10 = string.rep(" ", u5.indent_size - 1)
        u25.len = u25.len + #v10

        if gameplayAmount2 then
            u8(u24)

            u24 = v10
        elseif not (u25.len <= u5.level_width) then
            u8(u24)

            u24 = "\n"
            indent_2 = u25.indent

            u8(u24)

            u25.len = 0
            u8(indent_2)

            u24 = v10
            u25.len = #v10
        else
            u8(u24)

            u24 = v10
        end

        if v7 then
            v11, v12 = string.format("--[[%s %d]] ", v2, v7)
            u25.len = u25.len + #v11

            if v12 then
                u8(u24)

                u24 = v11
            elseif not (u25.len <= u5.level_width) then
                u8(u24)

                u24 = "\n"
                indent_3 = u25.indent

                u8(u24)

                u25.len = 0
                u8(indent_3)

                u24 = v11
                u25.len = #v11
            else
                u8(u24)

                u24 = v11
            end
        end

        v1 = a1

        for n = 1, v8 do
            v3 = v1[n]

            if u28[type(v3)] ~= modelData then
                if not u5.filter_function or not u5.filter_function(v3, n, v1) then
                    if u5.wrap_array then
                        u8(u24)

                        u24 = "\n"
                        indent_4 = u25.indent

                        u8(u24)

                        u24 = indent_4
                        u25.len = 0
                        u525 = true
                    end

                    u2 = u2 + 1
                    table_2 = u28[type(v3)] or u28.table
                    v4 = (if not u5.filter_function then
                        table_2(v3)
                    else
                        if not u5.filter_function(v3, nil, nil) then table_2(v3) else "")
                        .. ", "
                    u25.len = u25.len + #v4
                    len_2 = u25.len

                    if not (u5.level_width < len_2) then
                        u8(u24)

                        u24 = v4
                    else
                        u8(u24)

                        u24 = "\n"
                        indent_5 = u25.indent

                        u8(u24)

                        u25.len = 0
                        u8(indent_5)

                        u24 = v4
                        u25.len = #v4
                    end

                    u2 = u2 - 1
                end
            end
        end

        function position2(a1, a2, a3)
            -- Line: 376
            -- upvalues: u28 (upval), modelData (upval), u5 (upval), u8 (upval), u24 (upval), u25 (upval), u525 (ref)
            -- upvalues: u2 (upval)
            if u28[type(a2)] ~= modelData and u28[type(a1)] ~= modelData then
                if not u5.filter_function or not u5.filter_function(a2, a1, a3) then
                    local v1
                    u8(u24)

                    u24 = "\n"
                    local indent = u25.indent

                    u8(u24)

                    u24 = indent
                    u25.len = 0
                    u525 = true

                    if not (if type(a1) ~= "string" then false else a1:match("^[%a_][%a%d_]*$")) then
                        u25.len = u25.len + 1
                        local len = u25.len

                        if not (u5.level_width < len) then
                            u8(u24)

                            u24 = "["
                        else
                            u8(u24)

                            u24 = "\n"
                            local indent_2 = u25.indent

                            u8(u24)

                            u25.len = 0
                            u8(indent_2)

                            u24 = "["
                            u25.len = 1
                        end

                        local table_2 = u28[type(a1)] or u28.table
                        local v2 = if not u5.filter_function then
                            table_2(a1)
                        else
                            if not u5.filter_function(a1, nil, nil) then table_2(a1) else ""

                        if not string.match(v2, "%[%[") then
                            u25.len = u25.len + #v2
                            u8(u24)

                            u24 = v2
                        else
                            v1 = " " .. v2 .. " "
                            u25.len = u25.len + #v1

                            u8(u24)

                            u24 = v1
                        end

                        u25.len = u25.len + 1
                        local len_2 = u25.len

                        if not (u5.level_width < len_2) then
                            u8(u24)

                            u24 = "]"
                        else
                            u8(u24)

                            u24 = "\n"
                            local indent_3 = u25.indent

                            u8(u24)

                            u25.len = 0
                            u8(indent_3)

                            u24 = "]"
                            u25.len = 1
                        end
                    else
                        u25.len = u25.len + #a1
                        u8(u24)

                        u24 = a1
                    end

                    u25.len = u25.len + 3
                    u8(u24)

                    u24 = " = "
                    u2 = u2 + 1
                    local table_3 = u28[type(a2)] or u28.table
                    v1 = if not u5.filter_function then
                        table_3(a2)
                    else
                        if not u5.filter_function(a2, nil, nil) then table_3(a2) else ""
                    u25.len = u25.len + #v1

                    u8(u24)

                    u2 = u2 - 1
                    u25.len = u25.len + 1

                    u8(v1)

                    u24 = ","
                end
            end
        end

        if not u5.sort_keys then
            for k4, m in pairs(v1) do
                v5 = tonumber(k4)

                if v5 ~= k4 or v8 < v5 then
                    position2(k4, m, v1)
                end
            end
        else
            v12 = {}

            for k5, i5 in pairs(v1) do
                v6 = tonumber(k5)

                if v6 ~= k5 or v8 < v6 then
                    table.insert(v12, k5)
                end
            end

            table.sort(v12, memoryMatchData)

            for i3, i6 in ipairs(v12) do
                position2(i6, v1[i6], v1)
            end
        end

        show_metatable = u5.show_metatable and getmetatable(v1)

        if show_metatable then
            position2("__metatable", show_metatable, v1)
        end

        v11 = -u5.indent_size
        u25.indent = string.rep(" ", v11 + #u25.indent)
        u24 = string.gsub(u24, "^ +$", "")
        u24 = string.gsub(u24, ",%s*$", " ")

        if u525 then
            u8(u24)

            u24 = "\n"
            indent_6 = u25.indent

            u8(u24)

            u24 = indent_6
            u25.len = 0
        end

        u25.len = u25.len + 1
        len_3 = u25.len

        if not (u5.level_width < len_3) then
            u8(u24)

            u24 = "}"
        else
            u8(u24)

            u24 = "\n"
            indent_7 = u25.indent

            u8(u24)

            u25.len = 0
            u8(indent_7)

            u24 = "}"
            u25.len = 1
        end

        return ""
    end

    u28["nil"] = u5.show_nil and serviceRef and serviceRef or modelData
    u28.boolean = u5.show_boolean and serviceRef or modelData
    u28.number = u5.show_number and partData or modelData
    u28["function"] = u5.show_function
        and (if not u5.object_cache then
            function(a1) -- Line: 535
                return "[[function]]"
            end
        else
            function(a1) -- Line: 529; upvalues: u23 (ref)
                return string.format("[[%s %d]]", "function", u23["function"][a1])
            end)
        or modelData
    u28.thread = u5.show_thread
        and (if not u5.object_cache then
            function(a1) -- Line: 556
                return "[[thread]]"
            end
        else
            function(a1) -- Line: 550; upvalues: u23 (ref)
                return string.format("[[%s %d]]", "thread", u23.thread[a1])
            end)
        or modelData
    u28.userdata = u5.show_userdata
        and (if not u5.object_cache then
            function(a1) -- Line: 577
                return "[[userdata]]"
            end
        else
            function(a1) -- Line: 571; upvalues: u23 (ref)
                return string.format("[[%s %d]]", "userdata", u23.userdata[a1])
            end)
        or modelData
    u28.string = u5.show_string and pprintModule9 or modelData

    if u5.show_table then
        modelData = badgeData2 or modelData
    end

    u28.table = modelData

    if u5.object_cache then
        sourceData(a1, u23, u5)
    end

    local table_2 = u28[type(a1)] or u28.table

    if not u5.filter_function or not u5.filter_function(a1, nil, nil) then
        local v3, v4 = table_2(a1)
        v1 = v3
        v2 = v4
    else
        v1 = ""
        v2 = nil
    end

    u25.len = u25.len + #v1

    if v2 then
        u8(u24)

        u24 = v1
    elseif not (u25.len <= u5.level_width) then
        u8(u24)

        u24 = "\n"
        local indent = u25.indent

        u8(u24)

        u25.len = 0
        u8(indent)

        u24 = v1
        u25.len = #v1
    else
        u8(u24)

        u24 = v1
    end

    u8(u24)

    if u5.object_cache == "global" then
        u0._cache = u23
    end

    return (table.concat(u6))
end

function u0.pprint(...) -- Line: 630; upvalues: u0 (val)
    local v1 = {...}

    for i = 1, (select("#", ...)) do
        u0.pformat(v1[i], nil, print)
    end
end

local v1 = {
    __call = function(a1, ...) -- Line: 638; upvalues: u0 (val)
        u0.pprint(...)
    end,
}

setmetatable(u0, v1)

return u0