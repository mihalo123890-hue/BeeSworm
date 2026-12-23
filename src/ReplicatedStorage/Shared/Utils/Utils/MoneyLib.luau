-- MoneyLib: working replacement for the lost module.
-- Number formatting / parsing with suffixes (k, M, B, T, ...).

local MoneyLib = {}

MoneyLib.Suffixes = {
	"K", "M", "B", "T", "Qa", "Qi", "Sx", "Sp", "Oc", "No", "Dc",
}

local function formatWithCommas(n)
	n = math.floor(n)
	local s = tostring(n)
	local formatted = s:reverse():gsub("(%d%d%d)", "%1,"):reverse()
	formatted = formatted:gsub("^,", "")
	return formatted
end

MoneyLib.FormatWithCommas = formatWithCommas

function MoneyLib.NumToString(value)
	value = tonumber(value) or 0
	local sign = value < 0 and "-" or ""
	value = math.abs(value)

	if value < 1000 then
		return sign .. tostring(math.floor(value))
	end

	local suffixIndex = 0
	local scaled = value
	while scaled >= 1000 and suffixIndex < #MoneyLib.Suffixes do
		scaled = scaled / 1000
		suffixIndex = suffixIndex + 1
	end

	local text
	if scaled >= 100 then
		text = string.format("%.0f", scaled)
	elseif scaled >= 10 then
		text = string.format("%.1f", scaled)
	else
		text = string.format("%.2f", scaled)
	end

	-- Trim trailing zeros and dot (1.50M -> 1.5M, 2.00M -> 2M)
	text = text:gsub("%.?0+$", "")

	return sign .. text .. MoneyLib.Suffixes[suffixIndex]
end

-- Parses strings like "123", "1,500", "1.5m", "2B" into numbers.
-- Returns (value, isValid)
function MoneyLib.ParseAmount(text, default)
	default = default or 0
	if typeof(text) ~= "string" then
		return default, false
	end

	local cleaned = text:gsub(",", ""):gsub("%s", "")
	local numberPart = cleaned:match("^(%-?%.?%d+%.?%d*)")
	if not numberPart then
		return default, false
	end

	local value = tonumber(numberPart)
	if not value then
		return default, false
	end

	-- Suffix multiplier (case-insensitive)
	local suffix = cleaned:sub(#numberPart + 1):lower()
	local multipliers = {
		k = 1e3, m = 1e6, b = 1e9, t = 1e12,
		qa = 1e15, qi = 1e18,
	}
	if suffix ~= "" then
		local mult = multipliers[suffix]
		if not mult then
			return math.floor(value), false
		end
		value = value * mult
	end

	return math.floor(value), true
end

return MoneyLib