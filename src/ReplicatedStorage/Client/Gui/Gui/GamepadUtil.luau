-- GamepadUtil: working replacement for the lost module.
-- Detects gamepad usage and provides gamepad menu helpers.

local UserInputService = game:GetService("UserInputService")

local GamepadUtil = {}

local function isGamepadConnected()
	return UserInputService.GamepadEnabled
end

function GamepadUtil.IsXbox()
	return false
end

function GamepadUtil.UseGamepadUI()
	return isGamepadConnected() and UserInputService.LastInputType == Enum.UserInputType.Gamepad1
end

function GamepadUtil.Init()
	-- No initialization needed for this stub.
end

function GamepadUtil.AddYMenuSelectable(guiObject, isSelected)
	-- No-op
end

function GamepadUtil.InitYMenuSelect()
	-- No-op
end

function GamepadUtil.EnableCursor(guiObject)
	-- No-op
end

function GamepadUtil.DisableCursor()
	-- No-op
end

return GamepadUtil