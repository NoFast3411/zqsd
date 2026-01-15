-- ZQSD Overlay AZERTY (LocalScript)

local UIS = game:GetService("UserInputService")
local player = game.Players.LocalPlayer

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "ZQSDGui"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- Frame principale (déplaçable)
local main = Instance.new("Frame")
main.Size = UDim2.new(0, 156, 0, 156)
main.Position = UDim2.new(1, -180, 1, -180)
main.BackgroundTransparency = 1
main.Active = true
main.Draggable = true
main.Parent = gui

-- Fonction création touche
local function createKey(text, pos)
	local btn = Instance.new("TextLabel")
	btn.Size = UDim2.new(0, 48, 0, 48)
	btn.Position = pos
	btn.BackgroundColor3 = Color3.fromRGB(0, 0, 0) -- noir
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 18
	btn.Text = text
	btn.Parent = main

	return btn
end

-- Touches affichées
local Z = createKey("Z", UDim2.new(0.34, 0, 0, 0))
local Q = createKey("Q", UDim2.new(0, 0, 0.34, 0))
local S = createKey("S", UDim2.new(0.34, 0, 0.34, 0))
local D = createKey("D", UDim2.new(0.68, 0, 0.34, 0))

-- Animations
local function press(key)
	key.BackgroundColor3 = Color3.fromRGB(130, 130, 130) -- gris
end

local function release(key)
	key.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
end

-- Mapping AZERTY (Roblox)
local keyMap = {
	[Enum.KeyCode.W] = Z, -- W = Z
	[Enum.KeyCode.A] = Q, -- A = Q
	[Enum.KeyCode.S] = S,
	[Enum.KeyCode.D] = D,
}

-- Clavier
UIS.InputBegan:Connect(function(input, gpe)
	if gpe then return end
	local key = keyMap[input.KeyCode]
	if key then
		press(key)
	end
end)

UIS.InputEnded:Connect(function(input)
	local key = keyMap[input.KeyCode]
	if key then
		release(key)
	end
end)
