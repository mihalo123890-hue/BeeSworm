-- GuiWrite: working replacement for the lost module.
-- Small safe wrappers for setting GUI properties.

local GuiWrite = {}

local function isTextGui(gui)
	return gui:IsA("TextLabel") or gui:IsA("TextButton") or gui:IsA("TextBox")
end

function GuiWrite.SetText(gui, text)
	if gui and isTextGui(gui) and typeof(text) == "string" then
		gui.Text = text
	end
end

function GuiWrite.SetVisible(gui, visible)
	if gui and (gui:IsA("GuiObject") or gui:IsA("LayerCollector")) then
		gui.Visible = visible and true or false
	end
end

function GuiWrite.SetSize(gui, size)
	if gui and gui:IsA("GuiObject") and typeof(size) == "UDim2" then
		gui.Size = size
	end
end

function GuiWrite.Set(gui, property, value)
	if gui and typeof(property) == "string" then
		pcall(function()
			gui[property] = value
		end)
	end
end

function GuiWrite.SetColor(gui, color)
	if gui and typeof(color) == "Color3" then
		pcall(function()
			gui.BackgroundColor3 = color
		end)
	end
end

return GuiWrite