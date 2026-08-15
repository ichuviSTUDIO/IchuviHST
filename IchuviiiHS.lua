--========================================================--
--                 ICHUVI STUDIO
--        MM2-INSPIRED DEVELOPER PANEL
--             LocalScript - StarterGui
--========================================================--

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

--========================================================--
-- SETTINGS
--========================================================--

local Settings = {
	RoleHighlights = true,
	CamLock = false,
	Speed = 16,
	JumpPower = 50,
}

local RoleColors = {
	Innocent = Color3.fromRGB(50, 255, 100),
	Murderer = Color3.fromRGB(255, 60, 60),
	Sheriff = Color3.fromRGB(70, 150, 255),
}

--========================================================--
-- GUI
--========================================================--

local Gui = Instance.new("ScreenGui")
Gui.Name = "IchuviStudio"
Gui.ResetOnSpawn = false
Gui.IgnoreGuiInset = true
Gui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.fromOffset(430, 330)
Main.Position = UDim2.new(0.5, -215, 0.5, -165)
Main.BackgroundColor3 = Color3.fromRGB(22, 18, 30)
Main.BorderSizePixel = 0
Main.Parent = Gui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 12)
Corner.Parent = Main

local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(110, 70, 150)
Stroke.Thickness = 1.5
Stroke.Parent = Main

--========================================================--
-- TITLE BAR
--========================================================--

local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 48)
TitleBar.BackgroundColor3 = Color3.fromRGB(31, 24, 42)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -100, 1, 0)
Title.Position = UDim2.fromOffset(16, 0)
Title.BackgroundTransparency = 1
Title.Text = "Ichuvi Studio"
Title.TextColor3 = Color3.fromRGB(235, 220, 255)
Title.TextSize = 20
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TitleBar

local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.fromOffset(42, 32)
Minimize.Position = UDim2.new(1, -90, 0, 8)
Minimize.BackgroundColor3 = Color3.fromRGB(50, 40, 62)
Minimize.Text = "—"
Minimize.TextColor3 = Color3.new(1,1,1)
Minimize.TextSize = 20
Minimize.Font = Enum.Font.GothamBold
Minimize.Parent = TitleBar

local Close = Instance.new("TextButton")
Close.Size = UDim2.fromOffset(42, 32)
Close.Position = UDim2.new(1, -46, 0, 8)
Close.BackgroundColor3 = Color3.fromRGB(100, 40, 55)
Close.Text = "×"
Close.TextColor3 = Color3.new(1,1,1)
Close.TextSize = 20
Close.Font = Enum.Font.GothamBold
Close.Parent = TitleBar

--========================================================--
-- DRAGGING
--========================================================--

local dragging = false
local dragStart
local startPosition

TitleBar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then

		dragging = true
		dragStart = input.Position
		startPosition = Main.Position
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if not dragging then
		return
	end

	if input.UserInputType == Enum.UserInputType.MouseMovement
		or input.UserInputType == Enum.UserInputType.Touch then

		local delta = input.Position - dragStart

		Main.Position = UDim2.new(
			startPosition.X.Scale,
			startPosition.X.Offset + delta.X,
			startPosition.Y.Scale,
			startPosition.Y.Offset + delta.Y
		)
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then
		dragging = false
	end
end)

--========================================================--
-- SIDEBAR
--========================================================--

local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 125, 1, -48)
Sidebar.Position = UDim2.fromOffset(0, 48)
Sidebar.BackgroundColor3 = Color3.fromRGB(27, 21, 35)
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main

local SideLayout = Instance.new("UIListLayout")
SideLayout.Padding = UDim.new(0, 4)
SideLayout.SortOrder = Enum.SortOrder.LayoutOrder
SideLayout.Parent = Sidebar

local function CreateTab(text)
	local Button = Instance.new("TextButton")
	Button.Size = UDim2.new(1, -10, 0, 34)
	Button.Position = UDim2.fromOffset(5, 0)
	Button.BackgroundColor3 = Color3.fromRGB(39, 31, 50)
	Button.BorderSizePixel = 0
	Button.Text = text
	Button.TextColor3 = Color3.fromRGB(220, 205, 235)
	Button.TextSize = 13
	Button.Font = Enum.Font.GothamMedium
	Button.Parent = Sidebar

	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, 7)
	c.Parent = Button

	return Button
end

local MainTab = CreateTab("Main")
local CombatTab = CreateTab("Combat")
local VisualTab = CreateTab("Visuals")
local LocalTab = CreateTab("Local")
local TeleportTab = CreateTab("Teleport")
local MiscTab = CreateTab("Misc")

--========================================================--
-- CONTENT
--========================================================--

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -125, 1, -48)
Content.Position = UDim2.fromOffset(125, 48)
Content.BackgroundTransparency = 1
Content.Parent = Main

local PageTitle = Instance.new("TextLabel")
PageTitle.Size = UDim2.new(1, -20, 0, 35)
PageTitle.Position = UDim2.fromOffset(10, 8)
PageTitle.BackgroundTransparency = 1
PageTitle.Text = "Main"
PageTitle.TextColor3 = Color3.fromRGB(235, 220, 255)
PageTitle.TextSize = 18
PageTitle.Font = Enum.Font.GothamBold
PageTitle.TextXAlignment = Enum.TextXAlignment.Left
PageTitle.Parent = Content

local Container = Instance.new("Frame")
Container.Size = UDim2.new(1, -20, 1, -55)
Container.Position = UDim2.fromOffset(10, 48)
Container.BackgroundTransparency = 1
Container.Parent = Content

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0, 8)
Layout.Parent = Container

local function ClearContainer()
	for _, v in ipairs(Container:GetChildren()) do
		if v:IsA("TextButton") or v:IsA("TextLabel") then
			v:Destroy()
		end
	end
end

local function Button(text, callback)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(1, 0, 0, 38)
	b.BackgroundColor3 = Color3.fromRGB(45, 35, 58)
	b.BorderSizePixel = 0
	b.Text = text
	b.TextColor3 = Color3.fromRGB(235, 225, 245)
	b.TextSize = 14
	b.Font = Enum.Font.GothamMedium
	b.Parent = Container

	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, 8)
	c.Parent = b

	b.MouseButton1Click:Connect(callback)

	return b
end

local function StatusButton(text, enabled, callback)
	local b = Button(text .. (enabled and "  [ON]" or "  [OFF]"), function()
		enabled = not enabled
		b.Text = text .. (enabled and "  [ON]" or "  [OFF]")
		callback(enabled)
	end)

	return b
end

--========================================================--
-- ROLE SYSTEM
--========================================================--

local function GetRole(player)

	local role = player:GetAttribute("Role")

	if typeof(role) == "string" and role ~= "" then
		return role
	end

	local roleValue = player:FindFirstChild("Role")

	if roleValue and roleValue:IsA("StringValue") then
		return roleValue.Value
	end

	local leaderstats = player:FindFirstChild("leaderstats")

	if leaderstats then
		local value = leaderstats:FindFirstChild("Role")

		if value and value:IsA("StringValue") then
			return value.Value
		end
	end

	return nil
end

local function RemoveHighlight(player)

	if player.Character then
		local h = player.Character:FindFirstChild("IchuviHighlight")

		if h then
			h:Destroy()
		end
	end
end

local function UpdateHighlight(player)

	if player == LocalPlayer then
		return
	end

	local character = player.Character

	if not character then
		return
	end

	RemoveHighlight(player)

	if not Settings.RoleHighlights then
		return
	end

	local role = GetRole(player)

	if not role then
		return
	end

	local normalized = string.lower(role)
	local color

	if normalized == "innocent" then
		color = RoleColors.Innocent

	elseif normalized == "murderer"
		or normalized == "murd" then

		color = RoleColors.Murderer

	elseif normalized == "sheriff" then
		color = RoleColors.Sheriff
	end

	if not color then
		return
	end

	local highlight = Instance.new("Highlight")
	highlight.Name = "IchuviHighlight"
	highlight.Adornee = character
	highlight.FillColor = color
	highlight.OutlineColor = color
	highlight.FillTransparency = 0.5
	highlight.OutlineTransparency = 0
	highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	highlight.Parent = character
end

local function SetupPlayer(player)

	player.CharacterAdded:Connect(function()
		task.wait(0.4)
		UpdateHighlight(player)
	end)

	player:GetAttributeChangedSignal("Role"):Connect(function()
		UpdateHighlight(player)
	end)

	player.ChildAdded:Connect(function(child)
		if child.Name == "Role" then
			task.wait(0.1)
			UpdateHighlight(player)
		end
	end)

	if player.Character then
		UpdateHighlight(player)
	end
end

for _, player in ipairs(Players:GetPlayers()) do
	SetupPlayer(player)
end

Players.PlayerAdded:Connect(SetupPlayer)

--========================================================--
-- CAMLOCK
--========================================================--

local function GetClosestPlayer()

	local closest
	local shortest = math.huge

	for _, player in ipairs(Players:GetPlayers()) do

		if player ~= LocalPlayer
			and player.Character
			and player.Character:FindFirstChild("HumanoidRootPart") then

			local position, visible =
				Camera:WorldToViewportPoint(
					player.Character.HumanoidRootPart.Position
				)

			if visible then

				local center =
					Vector2.new(
						Camera.ViewportSize.X / 2,
						Camera.ViewportSize.Y / 2
					)

				local distance =
					(Vector2.new(position.X, position.Y) - center).Magnitude

				if distance < shortest then
					shortest = distance
					closest = player
				end
			end
		end
	end

	return closest
end

RunService.RenderStepped:Connect(function()

	if not Settings.CamLock then
		return
	end

	local target = GetClosestPlayer()

	if target
		and target.Character
		and target.Character:FindFirstChild("HumanoidRootPart") then

		local root = target.Character.HumanoidRootPart

		Camera.CFrame = CFrame.lookAt(
			Camera.CFrame.Position,
			root.Position
		)
	end
end)

--========================================================--
-- MAIN PAGE
--========================================================--

local function ShowMain()

	ClearContainer()
	PageTitle.Text = "Main"

	Button("Refresh Role Highlights", function()

		for _, player in ipairs(Players:GetPlayers()) do
			UpdateHighlight(player)
		end

	end)

	StatusButton(
		"Role Highlights",
		Settings.RoleHighlights,
		function(value)

			Settings.RoleHighlights = value

			for _, player in ipairs(Players:GetPlayers()) do
				UpdateHighlight(player)
			end

		end
	)

end

--========================================================--
-- COMBAT PAGE
--========================================================--

local function ShowCombat()

	ClearContainer()
	PageTitle.Text = "Combat"

	StatusButton(
		"CamLock",
		Settings.CamLock,
		function(value)
			Settings.CamLock = value
		end
	)

	local info = Instance.new("TextLabel")
	info.Size = UDim2.new(1, 0, 0, 60)
	info.BackgroundTransparency = 1
	info.TextWrapped = true
	info.Text =
		"CamLock targets the closest visible player.\nWeapon damage should be handled by your game's ServerScript."
	info.TextColor3 = Color3.fromRGB(170, 155, 185)
	info.TextSize = 12
	info.Font = Enum.Font.Gotham
	info.Parent = Container

end

--========================================================--
-- VISUAL PAGE
--========================================================--

local function ShowVisuals()

	ClearContainer()
	PageTitle.Text = "Visuals"

	StatusButton(
		"Role Highlights",
		Settings.RoleHighlights,
		function(value)

			Settings.RoleHighlights = value

			for _, player in ipairs(Players:GetPlayers()) do
				UpdateHighlight(player)
			end

		end
	)

	Button("Refresh Players", function()

		for _, player in ipairs(Players:GetPlayers()) do
			UpdateHighlight(player)
		end

	end)

end

--========================================================--
-- LOCAL PAGE
--========================================================--

local function ShowLocal()

	ClearContainer()
	PageTitle.Text = "Local"

	Button("Speed +", function()

		Settings.Speed += 4

		local character = LocalPlayer.Character

		if character then
			local humanoid = character:FindFirstChildOfClass("Humanoid")

			if humanoid then
				humanoid.WalkSpeed = Settings.Speed
			end
		end

	end)

	Button("Speed Reset", function()

		Settings.Speed = 16

		local character = LocalPlayer.Character

		if character then
			local humanoid = character:FindFirstChildOfClass("Humanoid")

			if humanoid then
				humanoid.WalkSpeed = 16
			end
		end

	end)

	Button("Jump +", function()

		Settings.JumpPower += 10

		local character = LocalPlayer.Character

		if character then
			local humanoid = character:FindFirstChildOfClass("Humanoid")

			if humanoid then
				humanoid.UseJumpPower = true
				humanoid.JumpPower = Settings.JumpPower
			end
		end

	end)

	Button("Reset Character", function()

		local character = LocalPlayer.Character

		if character then
			local humanoid = character:FindFirstChildOfClass("Humanoid")

			if humanoid then
				humanoid.Health = 0
			end
		end

	end)

end

--========================================================--
-- TELEPORT PAGE
--========================================================--

local function ShowTeleport()

	ClearContainer()
	PageTitle.Text = "Teleport"

	Button("Teleport to Nearest Player", function()

		local target = GetClosestPlayer()

		if target
			and target.Character
			and target.Character:FindFirstChild("HumanoidRootPart")
			and LocalPlayer.Character
			and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then

			LocalPlayer.Character.HumanoidRootPart.CFrame =
				target.Character.HumanoidRootPart.CFrame
				* CFrame.new(0, 0, 3)

		end

	end)

end

--========================================================--
-- MISC PAGE
--========================================================--

local function ShowMisc()

	ClearContainer()
	PageTitle.Text = "Misc"

	Button("Reset Settings", function()

		Settings.RoleHighlights = true
		Settings.CamLock = false
		Settings.Speed = 16
		Settings.JumpPower = 50

		local character = LocalPlayer.Character

		if character then

			local humanoid =
				character:FindFirstChildOfClass("Humanoid")

			if humanoid then
				humanoid.WalkSpeed = 16
				humanoid.UseJumpPower = true
				humanoid.JumpPower = 50
			end

		end

		for _, player in ipairs(Players:GetPlayers()) do
			UpdateHighlight(player)
		end

	end)

	Button("Successfully Loaded!", function()
		print("Ichuvi Studio is already loaded successfully.")
	end)

end

--========================================================--
-- TAB CONNECTIONS
--========================================================--

MainTab.MouseButton1Click:Connect(ShowMain)
CombatTab.MouseButton1Click:Connect(ShowCombat)
VisualTab.MouseButton1Click:Connect(ShowVisuals)
LocalTab.MouseButton1Click:Connect(ShowLocal)
TeleportTab.MouseButton1Click:Connect(ShowTeleport)
MiscTab.MouseButton1Click:Connect(ShowMisc)

--========================================================--
-- MINIMIZE / CLOSE
--========================================================--

local minimized = false

Minimize.MouseButton1Click:Connect(function()

	minimized = not minimized

	Sidebar.Visible = not minimized
	Content.Visible = not minimized

	if minimized then
		Main.Size = UDim2.fromOffset(430, 48)
	else
		Main.Size = UDim2.fromOffset(430, 330)
	end

end)

Close.MouseButton1Click:Connect(function()
	Gui:Destroy()
end)

--========================================================--
-- CHARACTER SETTINGS
--========================================================--

local function ApplyCharacterSettings(character)

	local humanoid =
		character:WaitForChild("Humanoid", 5)

	if humanoid then

		humanoid.WalkSpeed = Settings.Speed

		humanoid.UseJumpPower = true
		humanoid.JumpPower = Settings.JumpPower

	end

end

LocalPlayer.CharacterAdded:Connect(ApplyCharacterSettings)

if LocalPlayer.Character then
	ApplyCharacterSettings(LocalPlayer.Character)
end

--========================================================--
-- SUCCESSFUL LOAD
--========================================================--

ShowMain()

print("========================================")
print("          ICHUVI STUDIO")
print("       SUCCESSFULLY LOADED!")
print("========================================")
