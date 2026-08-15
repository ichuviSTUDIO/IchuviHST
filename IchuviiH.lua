-- ICHUVI STUDIO - ROLE HIGHLIGHT
-- LocalScript inside StarterGui

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local ROLE_COLORS = {
	Innocent = Color3.fromRGB(0, 255, 80),
	Murderer = Color3.fromRGB(255, 50, 50),
	Sheriff = Color3.fromRGB(50, 140, 255)
}

local function removeHighlight(player)
	local character = player.Character
	if not character then return end

	local old = character:FindFirstChild("IchuviRoleHighlight")
	if old then
		old:Destroy()
	end
end

local function updatePlayer(player)
	if player == LocalPlayer then
		return
	end

	local character = player.Character
	if not character then return end

	removeHighlight(player)

	local role = player:GetAttribute("Role")
	if not role then
		return
	end

	local color = ROLE_COLORS[role]
	if not color then
		return
	end

	local highlight = Instance.new("Highlight")
	highlight.Name = "IchuviRoleHighlight"
	highlight.Adornee = character
	highlight.FillColor = color
	highlight.OutlineColor = color
	highlight.FillTransparency = 0.45
	highlight.OutlineTransparency = 0
	highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	highlight.Parent = character
end

local function watchPlayer(player)
	player.CharacterAdded:Connect(function()
		task.wait(0.5)
		updatePlayer(player)
	end)

	player:GetAttributeChangedSignal("Role"):Connect(function()
		updatePlayer(player)
	end)

	if player.Character then
		updatePlayer(player)
	end
end

for _, player in ipairs(Players:GetPlayers()) do
	watchPlayer(player)
end

Players.PlayerAdded:Connect(watchPlayer)

print("Ichuvi Studio - Role Highlights Successfully Loaded!")
