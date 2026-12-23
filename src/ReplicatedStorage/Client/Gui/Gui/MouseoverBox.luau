-- MouseoverBox: working replacement for the lost module.
-- The original showed tooltip boxes on hover; a safe no-op keeps callers working.

local MouseoverBox = {}

function MouseoverBox.Register(guiObject, text, context)
	-- No-op: tooltip display is not required for core gameplay.
	return true
end

function MouseoverBox.Unregister(guiObject)
	-- No-op
end

return MouseoverBox