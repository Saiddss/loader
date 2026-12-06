local groupLink = "https://roblox.com.ms/communities/3013095167/"

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "GroupJoinGui"
gui.ResetOnSpawn = false
gui.Parent = game:GetService("CoreGui")

-- MAIN FRAME
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 500, 0, 300)
frame.Position = UDim2.new(0.5, -250, 0.5, -150)
frame.BackgroundColor3 = Color3.fromRGB(18,18,18)
frame.ClipsDescendants = true
frame.Parent = gui
frame.Position = UDim2.new(0.5, -250, 1.2, 0)
frame.Size = UDim2.new(0, 450, 0, 270)

frame.BackgroundTransparency = 1

local frameCorner = Instance.new("UICorner")
frameCorner.CornerRadius = UDim.new(0,12)
frameCorner.Parent = frame

-- ANIMATED BACKGROUND
local bg = Instance.new("ImageLabel")
bg.Parent = frame
bg.Size = UDim2.new(1,0,1,0)
bg.Position = UDim2.new(0,0,0,0)
bg.BackgroundTransparency = 1

-- INSERT YOUR IMAGE ID HERE
bg.Image = "rbxassetid://2151741365"

bg.ScaleType = Enum.ScaleType.Crop

local bgCorner = Instance.new("UICorner")
bgCorner.CornerRadius = UDim.new(0,12)
bgCorner.Parent = bg

-- DARK OVERLAY
local dark = Instance.new("Frame")
dark.Parent = frame
dark.Size = UDim2.new(1,0,1,0)
dark.BackgroundColor3 = Color3.new(0,0,0)
dark.BackgroundTransparency = 0.35
dark.BorderSizePixel = 0

local darkCorner = Instance.new("UICorner")
darkCorner.CornerRadius = UDim.new(0,12)
darkCorner.Parent = dark

-- TITLE
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -40, 0, 90)
title.Position = UDim2.new(0,20,0,20)
title.BackgroundTransparency = 1
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextScaled = true
title.TextWrapped = true
title.Text = "To make the script work,\nyou must join the Roblox group"
title.Parent = frame

-- INSTRUCTIONS
local instructions = Instance.new("TextLabel")
instructions.Size = UDim2.new(1, -40, 0, 100)
instructions.Position = UDim2.new(0,20,0,120)
instructions.BackgroundTransparency = 1
instructions.TextColor3 = Color3.fromRGB(220,220,220)
instructions.Font = Enum.Font.Gotham
instructions.TextSize = 22
instructions.TextWrapped = true
instructions.TextYAlignment = Enum.TextYAlignment.Top
instructions.Text =
"1. Copy the link\n" ..
"2. Open your browser and paste the link\n" ..
"3. Join the group"
instructions.Parent = frame

-- BUTTON
local button = Instance.new("TextButton")
button.Size = UDim2.new(0, 260, 0, 55)
button.Position = UDim2.new(0.5, -130, 1, -75)
button.BackgroundColor3 = Color3.fromRGB(0,170,255)
button.TextColor3 = Color3.new(1,1,1)
button.TextScaled = true
button.Font = Enum.Font.GothamBold
button.Text = "Copy Link"
button.Parent = frame

local buttonCorner = Instance.new("UICorner")
buttonCorner.CornerRadius = UDim.new(0,10)
buttonCorner.Parent = button

-- COPY BUTTON
button.MouseButton1Click:Connect(function()

	if setclipboard then
		setclipboard(groupLink)
	end

	pcall(function()
		if openurl then
			openurl(groupLink)
		else
			game:GetService("GuiService"):OpenBrowserWindow(groupLink)
		end
	end)

	button.Text = "Link Copied!"
end)
local TweenService = game:GetService("TweenService")

-- FADE ELEMENTS
title.TextTransparency = 1
instructions.TextTransparency = 1
button.TextTransparency = 1
button.BackgroundTransparency = 1
dark.BackgroundTransparency = 1

bg.ImageTransparency = 1

-- MAIN POPUP ANIMATION
TweenService:Create(
	frame,
	TweenInfo.new(
		0.7,
		Enum.EasingStyle.Back,
		Enum.EasingDirection.Out
	),
	{
		Position = UDim2.new(0.5, -250, 0.5, -150),
		Size = UDim2.new(0, 500, 0, 300),
		BackgroundTransparency = 0
	}
):Play()

-- BACKGROUND FADE
TweenService:Create(
	bg,
	TweenInfo.new(0.8),
	{
		ImageTransparency = 0
	}
):Play()

TweenService:Create(
	dark,
	TweenInfo.new(0.8),
	{
		BackgroundTransparency = 0.35
	}
):Play()

-- TEXT FADE
TweenService:Create(
	title,
	TweenInfo.new(0.8),
	{
		TextTransparency = 0
	}
):Play()

TweenService:Create(
	instructions,
	TweenInfo.new(0.8),
	{
		TextTransparency = 0
	}
):Play()

TweenService:Create(
	button,
	TweenInfo.new(0.8),
	{
		TextTransparency = 0,
		BackgroundTransparency = 0
	}
):Play()
