--!strict
-- EconomyNumber: replacement module restoring lost source.
-- Provides big-number-style arithmetic and formatting helpers used across the codebase.

local EconomyNumber = {}

-- Convert any supported value (number, numeric string, table with .Value) into a number.
local function toNum(a)
	if a == nil then
		return 0
	end
	if type(a) == "number" then
		return a
	end
	if type(a) == "string" then
		local n = tonumber(a)
		if n ~= nil then
			return n
		end
		-- try to parse comma-formatted strings like "1,234,567"
		local cleaned = a:gsub(",", "")
		return tonumber(cleaned) or 0
	end
	if type(a) == "table" then
		local v = rawget(a, "Value") or rawget(a, "value")
		if v ~= nil then
			return toNum(v)
		end
		return 0
	end
	return tonumber(a) or 0
end

local function compareNum(a, b)
	local x, y = toNum(a), toNum(b)
	if x < y then
		return -1
		elseif x > y then
		return 1
	end
	return 0
end

function EconomyNumber.Normalize(a)
	return toNum(a)
end

function EconomyNumber.ToNumber(a)
	return toNum(a)
end

function EconomyNumber.FromString(a)
	if a == nil then
		return 0
	end
	if type(a) == "number" then
		return a
	end
	local cleaned = tostring(a):gsub(",", "")
	return tonumber(cleaned) or 0
end

function EconomyNumber.Compare(a, b)
	return compareNum(a, b)
end

function EconomyNumber.Add(a, b)
	return toNum(a) + toNum(b)
end

function EconomyNumber.Subtract(a, b)
	return toNum(a) - toNum(b)
end

function EconomyNumber.Multiply(a, b)
	return toNum(a) * toNum(b)
end

function EconomyNumber.Divide(a, b)
	local divisor = toNum(b)
	if divisor == 0 then
		return 0
	end
	return toNum(a) / divisor
end

function EconomyNumber.ClampMin(a, minValue)
	return math.max(toNum(a), toNum(minValue))
end

function EconomyNumber.ClampMax(a, maxValue)
	return math.min(toNum(a), toNum(maxValue))
end

function EconomyNumber.Clamp(a, minValue, maxValue)
	return math.clamp(toNum(a), toNum(minValue), toNum(maxValue))
end

function EconomyNumber.Max(a, b)
	return math.max(toNum(a), toNum(b))
end

function EconomyNumber.Min(a, b)
	return math.min(toNum(a), toNum(b))
end

function EconomyNumber.Abs(a)
	return math.abs(toNum(a))
end

function EconomyNumber.Floor(a)
	return math.floor(toNum(a))
end

function EconomyNumber.Ceil(a)
	return math.ceil(toNum(a))
end

function EconomyNumber.Round(a, increment)
	local n = toNum(a)
	local step = toNum(increment)
	if step > 0 then
		return math.floor(n / step + 0.5) * step
	end
	return math.floor(n + 0.5)
end

function EconomyNumber.ToString(a)
	return tostring(toNum(a))
end

local SUFFIXES = {
	{1e63, "Vg"}, {1e60, "Novg"}, {1e57, "Ocg"}, {1e54, "Spg"}, {1e51, "Sxg"},
	{1e48, "Qig"}, {1e45, "Qag"}, {1e42, "Tg"}, {1e39, "Ddg"}, {1e36, "Ud"},
	{1e33, "Dd"}, {1e30, "No"}, {1e27, "Oc"}, {1e24, "Sp"}, {1e21, "Sx"},
	{1e18, "Qi"}, {1e15, "Qa"}, {1e12, "T"}, {1e9, "B"}, {1e6, "M"}, {1e3, "K"},
}

function EconomyNumber.ToCompact(a)
	local n = toNum(a)
	local absN = math.abs(n)
	for _, entry in ipairs(SUFFIXES) do
		local threshold, suffix = entry[1], entry[2]
		if absN >= threshold then
			local scaled = n / threshold
			local text
			if absN / threshold >= 100 then
				text = string.format("%.0f", scaled)
			elseif absN / threshold >= 10 then
				text = string.format("%.1f", scaled)
		else
				text = string.format("%.2f", scaled)
		end
		-- trim trailing zeros and dot
		text = text:gsub("%.?0+$", "")
		return text .. suffix
		end
	end
	if absN == absN and absN == math.floor(absN) and absN < 1e15 then
		return string.format("%d", n)
	end
	return tostring(n)
end

local function commaFormat(n)
	n = math.floor(toNum(n) + 0.5)
	local neg = n < 0
	n = math.abs(n)
	local formatted
	if n >= 1e15 then
		formatted = tostring(n)
	else
		local s = tostring(n)
		while true do
			local replaced
			s, replaced = s:gsub("^(%-?%d+)(%d%d%d)", "%1,%2")
			if replaced == 0 then
				break
			end
		end
		formatted = s
	end
	return (neg and "-" or "") .. formatted
end

function EconomyNumber.Format(a)
	return commaFormat(a)
end

-- GetExact(cache, statName, value): the original consulted a client stat cache for a
-- higher-precision value. As a safe fallback, normalize and return the provided value.
function EconomyNumber.GetExact(_cache, _statName, value)
	return toNum(value)
end

function EconomyNumber.IsExact(a)
	return type(a) == "number"
end

function EconomyNumber.Zero()
	return 0
end

return EconomyNumber--[source unavailable] ReplicatedStorage.Shared.Utils.Utils.EconomyNumber