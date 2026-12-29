-- Services
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TextChatService = game:GetService("TextChatService")

local GUI_NAME = "BunnySpammerBloodV7"
if CoreGui:FindFirstChild(GUI_NAME) then
	CoreGui[GUI_NAME]:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = GUI_NAME
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = CoreGui

local function sendChat(msg)
	local legacy = ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents")
	if legacy and legacy:FindFirstChild("SayMessageRequest") then
		legacy.SayMessageRequest:FireServer(msg, "All")
		return
	end
	local channels = TextChatService:FindFirstChild("TextChannels")
	local general = channels and channels:FindFirstChild("RBXGeneral")
	if general then
		general:SendAsync(msg)
	end
end

----------------------------------------------------------------
-- 0. FULLSCREEN BLOOD RAIN LOADING SCREEN
----------------------------------------------------------------
local Loader = Instance.new("Frame")
Loader.Size = UDim2.new(1, 0, 1, 0)
Loader.Position = UDim2.new(0, 0, 0, 0)
Loader.BackgroundColor3 = Color3.fromRGB(8, 1, 3)
Loader.BorderSizePixel = 0
Loader.ZIndex = 50
Loader.Parent = ScreenGui

local LoaderGrad = Instance.new("UIGradient", Loader)
LoaderGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(55, 2, 10)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(14, 1, 4)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(65, 3, 12))
})
LoaderGrad.Rotation = 90

local RainHolder = Instance.new("Frame")
RainHolder.Size = UDim2.new(1, 0, 1, 0)
RainHolder.BackgroundTransparency = 1
RainHolder.ClipsDescendants = true
RainHolder.ZIndex = 51
RainHolder.Parent = Loader

local rainActive = true
task.spawn(function()
	local rng = Random.new()
	for _ = 1, 42 do
		task.spawn(function()
			task.wait(rng:NextNumber(0, 1.4))
			while rainActive and Loader.Parent do
				local drop = Instance.new("Frame")
				local w = rng:NextInteger(2, 4)
				local h = rng:NextInteger(28, 85)
				local xScale = rng:NextNumber(0.01, 0.99)
				local speed = rng:NextNumber(0.55, 1.25)

				drop.Size = UDim2.new(0, w, 0, h)
				drop.Position = UDim2.new(xScale, 0, 0, -h)
				drop.BackgroundColor3 = Color3.fromRGB(rng:NextInteger(155, 235), rng:NextInteger(6, 22), rng:NextInteger(18, 42))
				drop.BackgroundTransparency = rng:NextNumber(0.15, 0.55)
				drop.BorderSizePixel = 0
				drop.ZIndex = 51
				drop.Parent = RainHolder

				local tween = TweenService:Create(
					drop,
					TweenInfo.new(speed, Enum.EasingStyle.Linear),
					{ Position = UDim2.new(xScale, 0, 1, h) }
				)
				tween:Play()
				tween.Completed:Wait()
				drop:Destroy()
			end
		end)
	end
end)

local CenterGlow = Instance.new("Frame")
CenterGlow.Size = UDim2.new(0, 420, 0, 260)
CenterGlow.Position = UDim2.new(0.5, -210, 0.5, -130)
CenterGlow.BackgroundColor3 = Color3.fromRGB(20, 2, 7)
CenterGlow.BackgroundTransparency = 0.12
CenterGlow.BorderSizePixel = 0
CenterGlow.ZIndex = 52
CenterGlow.Parent = Loader
Instance.new("UICorner", CenterGlow).CornerRadius = UDim.new(0, 18)
local GlowStroke = Instance.new("UIStroke", CenterGlow)
GlowStroke.Color = Color3.fromRGB(230, 22, 48)
GlowStroke.Thickness = 2.5

local LoaderTopRule = Instance.new("Frame")
LoaderTopRule.Size = UDim2.new(1, -48, 0, 3)
LoaderTopRule.Position = UDim2.new(0, 24, 0, 18)
LoaderTopRule.BackgroundColor3 = Color3.fromRGB(255, 40, 68)
LoaderTopRule.BorderSizePixel = 0
LoaderTopRule.ZIndex = 53
LoaderTopRule.Parent = CenterGlow

local LoaderTitle = Instance.new("TextLabel")
LoaderTitle.Size = UDim2.new(1, -24, 0, 42)
LoaderTitle.Position = UDim2.new(0, 12, 0, 32)
LoaderTitle.BackgroundTransparency = 1
LoaderTitle.Font = Enum.Font.GothamBlack
LoaderTitle.Text = "🩸 BUNNY BLOOD RAIN 🩸"
LoaderTitle.TextColor3 = Color3.fromRGB(255, 230, 236)
LoaderTitle.TextSize = 24
LoaderTitle.ZIndex = 53
LoaderTitle.Parent = CenterGlow

local LoaderSub = Instance.new("TextLabel")
LoaderSub.Size = UDim2.new(1, -24, 0, 28)
LoaderSub.Position = UDim2.new(0, 12, 0, 78)
LoaderSub.BackgroundTransparency = 1
LoaderSub.Font = Enum.Font.GothamBold
LoaderSub.Text = "SCRIPT BY BUNNY  •  CRIMSON EDITION"
LoaderSub.TextColor3 = Color3.fromRGB(255, 95, 118)
LoaderSub.TextSize = 13
LoaderSub.ZIndex = 53
LoaderSub.Parent = CenterGlow

local StartLoaderBtn = Instance.new("TextButton")
StartLoaderBtn.Size = UDim2.new(1, -56, 0, 60)
StartLoaderBtn.Position = UDim2.new(0, 28, 1, -94)
StartLoaderBtn.BackgroundColor3 = Color3.fromRGB(195, 14, 36)
StartLoaderBtn.Font = Enum.Font.GothamBlack
StartLoaderBtn.Text = "START BUNNY SPAMMER"
StartLoaderBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
StartLoaderBtn.TextSize = 16
StartLoaderBtn.ZIndex = 54
StartLoaderBtn.Parent = CenterGlow
Instance.new("UICorner", StartLoaderBtn).CornerRadius = UDim.new(0, 12)
local StartStroke = Instance.new("UIStroke", StartLoaderBtn)
StartStroke.Color = Color3.fromRGB(255, 125, 142)
StartStroke.Thickness = 1.6

----------------------------------------------------------------
-- 1. FLOATING BLOOD BUBBLE (Minimized State)
----------------------------------------------------------------
local BubbleBtn = Instance.new("TextButton")
BubbleBtn.Size = UDim2.new(0, 64, 0, 64)
BubbleBtn.Position = UDim2.new(0, 22, 0.5, -32)
BubbleBtn.BackgroundColor3 = Color3.fromRGB(28, 4, 8)
BubbleBtn.Text = "B+"
BubbleBtn.Font = Enum.Font.GothamBlack
BubbleBtn.TextSize = 20
BubbleBtn.TextColor3 = Color3.fromRGB(255, 65, 90)
BubbleBtn.Visible = false
BubbleBtn.ZIndex = 20
BubbleBtn.Parent = ScreenGui

Instance.new("UICorner", BubbleBtn).CornerRadius = UDim.new(1, 0)
local BubbleStroke = Instance.new("UIStroke", BubbleBtn)
BubbleStroke.Color = Color3.fromRGB(220, 20, 45)
BubbleStroke.Thickness = 3

----------------------------------------------------------------
-- 2. MAIN DANGEROUS BLOOD-TYPE WINDOW
----------------------------------------------------------------
local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 476, 0, 418)
Main.Position = UDim2.new(0.5, -238, 0.5, -209)
Main.BackgroundColor3 = Color3.fromRGB(14, 3, 6)
Main.BorderSizePixel = 0
Main.Active = true
Main.Visible = false
Main.ZIndex = 5
Main.Parent = ScreenGui

Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 14)
local MainStroke = Instance.new("UIStroke", Main)
MainStroke.Thickness = 2.5
MainStroke.Color = Color3.fromRGB(185, 18, 38)

local BloodRim = Instance.new("UIGradient", MainStroke)
BloodRim.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(90, 0, 12)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 35, 60)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(90, 0, 12))
})

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 54)
Header.BackgroundColor3 = Color3.fromRGB(34, 5, 10)
Header.BorderSizePixel = 0
Header.ZIndex = 6
Header.Parent = Main
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 14)

local BloodAccentBar = Instance.new("Frame")
BloodAccentBar.Size = UDim2.new(1, 0, 0, 3)
BloodAccentBar.Position = UDim2.new(0, 0, 1, -3)
BloodAccentBar.BackgroundColor3 = Color3.fromRGB(220, 20, 45)
BloodAccentBar.BorderSizePixel = 0
BloodAccentBar.ZIndex = 7
BloodAccentBar.Parent = Header

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -110, 0, 24)
Title.Position = UDim2.new(0, 16, 0, 6)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.GothamBlack
Title.Text = "SCRIPT BY BUNNY  //  BLOOD TYPE"
Title.TextColor3 = Color3.fromRGB(255, 225, 230)
Title.TextSize = 15
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.ZIndex = 7
Title.Parent = Header

local SubTitle = Instance.new("TextLabel")
SubTitle.Size = UDim2.new(1, -110, 0, 16)
SubTitle.Position = UDim2.new(0, 16, 0, 30)
SubTitle.BackgroundTransparency = 1
SubTitle.Font = Enum.Font.GothamBold
SubTitle.Text = "20-LINE ENGINE  •  WALL 28  •  FAST/SLOW"
SubTitle.TextColor3 = Color3.fromRGB(255, 75, 95)
SubTitle.TextSize = 10
SubTitle.TextXAlignment = Enum.TextXAlignment.Left
SubTitle.ZIndex = 7
SubTitle.Parent = Header

local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 34, 0, 30)
MinBtn.Position = UDim2.new(1, -82, 0.5, -15)
MinBtn.BackgroundColor3 = Color3.fromRGB(58, 10, 18)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.Text = "—"
MinBtn.TextColor3 = Color3.fromRGB(255, 190, 200)
MinBtn.TextSize = 14
MinBtn.ZIndex = 8
MinBtn.Parent = Header
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 8)

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 34, 0, 30)
CloseBtn.Position = UDim2.new(1, -42, 0.5, -15)
CloseBtn.BackgroundColor3 = Color3.fromRGB(130, 12, 28)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 235, 240)
CloseBtn.TextSize = 13
CloseBtn.ZIndex = 8
CloseBtn.Parent = Header
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 8)

local function makeDraggable(handle, target)
	local dragging, dragStart, startPos
	handle.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = target.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local delta = input.Position - dragStart
			target.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
		end
	end)
end
makeDraggable(Header, Main)
makeDraggable(BubbleBtn, BubbleBtn)

MinBtn.MouseButton1Click:Connect(function()
	Main.Visible = false
	BubbleBtn.Visible = true
end)
BubbleBtn.MouseButton1Click:Connect(function()
	BubbleBtn.Visible = false
	Main.Visible = true
end)
CloseBtn.MouseButton1Click:Connect(function()
	rainActive = false
	ScreenGui:Destroy()
end)

----------------------------------------------------------------
-- 3. LEFT COLUMN: TARGET LIST (ADD + SCROLL + REMOVE)
----------------------------------------------------------------
local LeftCard = Instance.new("Frame")
LeftCard.Size = UDim2.new(0, 255, 0, 280)
LeftCard.Position = UDim2.new(0, 14, 0, 68)
LeftCard.BackgroundColor3 = Color3.fromRGB(24, 5, 10)
LeftCard.ZIndex = 6
LeftCard.Parent = Main
Instance.new("UICorner", LeftCard).CornerRadius = UDim.new(0, 12)
local LeftStroke = Instance.new("UIStroke", LeftCard)
LeftStroke.Color = Color3.fromRGB(115, 16, 28)
LeftStroke.Thickness = 1.2

local ListHeader = Instance.new("TextLabel")
ListHeader.Size = UDim2.new(1, -20, 0, 24)
ListHeader.Position = UDim2.new(0, 12, 0, 8)
ListHeader.BackgroundTransparency = 1
ListHeader.Font = Enum.Font.GothamBold
ListHeader.Text = "TARGET LIST (0)"
ListHeader.TextColor3 = Color3.fromRGB(255, 175, 185)
ListHeader.TextSize = 12
ListHeader.TextXAlignment = Enum.TextXAlignment.Left
ListHeader.ZIndex = 7
ListHeader.Parent = LeftCard

local ClearBtn = Instance.new("TextButton")
ClearBtn.Size = UDim2.new(0, 62, 0, 22)
ClearBtn.Position = UDim2.new(1, -74, 0, 9)
ClearBtn.BackgroundColor3 = Color3.fromRGB(85, 12, 22)
ClearBtn.Font = Enum.Font.GothamBold
ClearBtn.Text = "CLEAR"
ClearBtn.TextColor3 = Color3.fromRGB(255, 190, 200)
ClearBtn.TextSize = 10
ClearBtn.ZIndex = 8
ClearBtn.Parent = LeftCard
Instance.new("UICorner", ClearBtn).CornerRadius = UDim.new(0, 6)

local AddBox = Instance.new("TextBox")
AddBox.Size = UDim2.new(1, -92, 0, 34)
AddBox.Position = UDim2.new(0, 12, 0, 38)
AddBox.BackgroundColor3 = Color3.fromRGB(12, 2, 5)
AddBox.Font = Enum.Font.Gotham
AddBox.PlaceholderText = "Enter target name..."
AddBox.PlaceholderColor3 = Color3.fromRGB(155, 95, 105)
AddBox.Text = ""
AddBox.TextColor3 = Color3.fromRGB(255, 235, 240)
AddBox.TextSize = 12
AddBox.ClearTextOnFocus = false
AddBox.ZIndex = 7
AddBox.Parent = LeftCard
Instance.new("UICorner", AddBox).CornerRadius = UDim.new(0, 8)
local AddStroke = Instance.new("UIStroke", AddBox)
AddStroke.Color = Color3.fromRGB(210, 25, 45)
AddStroke.Thickness = 1

local AddBtn = Instance.new("TextButton")
AddBtn.Size = UDim2.new(0, 68, 0, 34)
AddBtn.Position = UDim2.new(1, -80, 0, 38)
AddBtn.BackgroundColor3 = Color3.fromRGB(175, 16, 36)
AddBtn.Font = Enum.Font.GothamBold
AddBtn.Text = "+ ADD"
AddBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
AddBtn.TextSize = 12
AddBtn.ZIndex = 8
AddBtn.Parent = LeftCard
Instance.new("UICorner", AddBtn).CornerRadius = UDim.new(0, 8)

local Scroll = Instance.new("ScrollingFrame")
Scroll.Size = UDim2.new(1, -24, 1, -88)
Scroll.Position = UDim2.new(0, 12, 0, 80)
Scroll.BackgroundColor3 = Color3.fromRGB(12, 2, 5)
Scroll.BorderSizePixel = 0
Scroll.ScrollBarThickness = 5
Scroll.ScrollBarImageColor3 = Color3.fromRGB(220, 24, 48)
Scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
Scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
Scroll.ZIndex = 7
Scroll.Parent = LeftCard
Instance.new("UICorner", Scroll).CornerRadius = UDim.new(0, 8)

local Layout = Instance.new("UIListLayout", Scroll)
Layout.Padding = UDim.new(0, 6)
Layout.SortOrder = Enum.SortOrder.LayoutOrder

local Pad = Instance.new("UIPadding", Scroll)
Pad.PaddingTop = UDim.new(0, 6)
Pad.PaddingBottom = UDim.new(0, 6)
Pad.PaddingLeft = UDim.new(0, 6)
Pad.PaddingRight = UDim.new(0, 6)

----------------------------------------------------------------
-- 4. RIGHT COLUMN: CONTROLS + FAST/SLOW + AUTO SYMBOL
----------------------------------------------------------------
local RightCard = Instance.new("Frame")
RightCard.Size = UDim2.new(0, 181, 0, 280)
RightCard.Position = UDim2.new(0, 281, 0, 68)
RightCard.BackgroundColor3 = Color3.fromRGB(24, 5, 10)
RightCard.ZIndex = 6
RightCard.Parent = Main
Instance.new("UICorner", RightCard).CornerRadius = UDim.new(0, 12)
local RightStroke = Instance.new("UIStroke", RightCard)
RightStroke.Color = Color3.fromRGB(115, 16, 28)
RightStroke.Thickness = 1.2

local function makeField(labelText, defaultVal, yPos)
	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, -24, 0, 15)
	lbl.Position = UDim2.new(0, 12, 0, yPos)
	lbl.BackgroundTransparency = 1
	lbl.Font = Enum.Font.GothamBold
	lbl.Text = labelText
	lbl.TextColor3 = Color3.fromRGB(255, 130, 145)
	lbl.TextSize = 10
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.ZIndex = 7
	lbl.Parent = RightCard

	local box = Instance.new("TextBox")
	box.Size = UDim2.new(1, -24, 0, 30)
	box.Position = UDim2.new(0, 12, 0, yPos + 16)
	box.BackgroundColor3 = Color3.fromRGB(12, 2, 5)
	box.Font = Enum.Font.GothamMedium
	box.Text = defaultVal
	box.TextColor3 = Color3.fromRGB(255, 235, 240)
	box.TextSize = 12
	box.ClearTextOnFocus = false
	box.ZIndex = 7
	box.Parent = RightCard
	Instance.new("UICorner", box).CornerRadius = UDim.new(0, 8)
	return box
end

local DelayBox = makeField("DELAY (SEC)", "1.8", 10)
local BorderBox = makeField("MANUAL SYMBOL", "@", 64)

local SpeedBtn = Instance.new("TextButton")
SpeedBtn.Size = UDim2.new(1, -24, 0, 40)
SpeedBtn.Position = UDim2.new(0, 12, 0, 124)
SpeedBtn.BackgroundColor3 = Color3.fromRGB(190, 15, 36)
SpeedBtn.Font = Enum.Font.GothamBlack
SpeedBtn.Text = "SPEED: FAST (0.65s)"
SpeedBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedBtn.TextSize = 11
SpeedBtn.ZIndex = 8
SpeedBtn.Parent = RightCard
Instance.new("UICorner", SpeedBtn).CornerRadius = UDim.new(0, 8)
local SpeedStroke = Instance.new("UIStroke", SpeedBtn)
SpeedStroke.Color = Color3.fromRGB(255, 110, 128)
SpeedStroke.Thickness = 1.2

local isFastSpam = true
local FAST_DELAY = 0.65
local SLOW_DELAY = 2.4

SpeedBtn.MouseButton1Click:Connect(function()
	isFastSpam = not isFastSpam
	if isFastSpam then
		SpeedBtn.Text = "SPEED: FAST (0.65s)"
		SpeedBtn.BackgroundColor3 = Color3.fromRGB(190, 15, 36)
		DelayBox.Text = tostring(FAST_DELAY)
	else
		SpeedBtn.Text = "SPEED: SLOW (2.4s)"
		SpeedBtn.BackgroundColor3 = Color3.fromRGB(70, 10, 20)
		DelayBox.Text = tostring(SLOW_DELAY)
	end
end)

local AutoSymbolBtn = Instance.new("TextButton")
AutoSymbolBtn.Size = UDim2.new(1, -24, 0, 40)
AutoSymbolBtn.Position = UDim2.new(0, 12, 0, 174)
AutoSymbolBtn.BackgroundColor3 = Color3.fromRGB(150, 14, 30)
AutoSymbolBtn.Font = Enum.Font.GothamBlack
AutoSymbolBtn.Text = "AUTO SYMBOL: ON"
AutoSymbolBtn.TextColor3 = Color3.fromRGB(255, 240, 242)
AutoSymbolBtn.TextSize = 11
AutoSymbolBtn.ZIndex = 8
AutoSymbolBtn.Parent = RightCard
Instance.new("UICorner", AutoSymbolBtn).CornerRadius = UDim.new(0, 8)
local AutoStroke = Instance.new("UIStroke", AutoSymbolBtn)
AutoStroke.Color = Color3.fromRGB(255, 75, 95)
AutoStroke.Thickness = 1.2

local autoSymbolEnabled = true
AutoSymbolBtn.MouseButton1Click:Connect(function()
	autoSymbolEnabled = not autoSymbolEnabled
	if autoSymbolEnabled then
		AutoSymbolBtn.Text = "AUTO SYMBOL: ON"
		AutoSymbolBtn.BackgroundColor3 = Color3.fromRGB(150, 14, 30)
	else
		AutoSymbolBtn.Text = "AUTO SYMBOL: OFF"
		AutoSymbolBtn.BackgroundColor3 = Color3.fromRGB(48, 12, 18)
	end
end)

----------------------------------------------------------------
-- 5. BOTTOM ACTION BAR
----------------------------------------------------------------
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(1, -28, 0, 48)
ToggleBtn.Position = UDim2.new(0, 14, 0, 358)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(190, 15, 36)
ToggleBtn.Font = Enum.Font.GothamBlack
ToggleBtn.Text = "START BLOOD SPAMMER"
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.TextSize = 14
ToggleBtn.ZIndex = 8
ToggleBtn.Parent = Main
Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(0, 10)

----------------------------------------------------------------
-- 6. TARGET LIST LOGIC
----------------------------------------------------------------
local targets = {}

local function refreshCounter()
	ListHeader.Text = "TARGET LIST (" .. tostring(#targets) .. ")"
end

local function addTarget(name)
	local clean = name:gsub("^%s+", ""):gsub("%s+$", "")
	if clean == "" then return end

	table.insert(targets, clean)
	local idx = #targets
	refreshCounter()

	local row = Instance.new("Frame")
	row.Size = UDim2.new(1, 0, 0, 32)
	row.BackgroundColor3 = Color3.fromRGB(40, 8, 15)
	row.LayoutOrder = idx
	row.ZIndex = 8
	row.Parent = Scroll
	Instance.new("UICorner", row).CornerRadius = UDim.new(0, 7)

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, -42, 1, 0)
	lbl.Position = UDim2.new(0, 10, 0, 0)
	lbl.BackgroundTransparency = 1
	lbl.Font = Enum.Font.GothamSemibold
	lbl.Text = clean
	lbl.TextColor3 = Color3.fromRGB(255, 230, 235)
	lbl.TextSize = 12
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.TextTruncate = Enum.TextTruncate.AtEnd
	lbl.ZIndex = 9
	lbl.Parent = row

	local rem = Instance.new("TextButton")
	rem.Size = UDim2.new(0, 26, 0, 22)
	rem.Position = UDim2.new(1, -32, 0.5, -11)
	rem.BackgroundColor3 = Color3.fromRGB(165, 14, 30)
	rem.Font = Enum.Font.GothamBold
	rem.Text = "×"
	rem.TextColor3 = Color3.fromRGB(255, 255, 255)
	rem.TextSize = 14
	rem.ZIndex = 9
	rem.Parent = row
	Instance.new("UICorner", rem).CornerRadius = UDim.new(0, 6)

	rem.MouseButton1Click:Connect(function()
		for i, v in ipairs(targets) do
			if v == clean and row.Parent == Scroll then
				table.remove(targets, i)
				break
			end
		end
		row:Destroy()
		refreshCounter()
	end)
end

AddBtn.MouseButton1Click:Connect(function()
	addTarget(AddBox.Text)
	AddBox.Text = ""
end)

AddBox.FocusLost:Connect(function(enterPressed)
	if enterPressed then
		addTarget(AddBox.Text)
		AddBox.Text = ""
	end
end)

ClearBtn.MouseButton1Click:Connect(function()
	table.clear(targets)
	for _, child in ipairs(Scroll:GetChildren()) do
		if child:IsA("Frame") then
			child:Destroy()
		end
	end
	refreshCounter()
end)

----------------------------------------------------------------
-- 7. AUTO SYMBOLS + 20 LINES + WALL 28
----------------------------------------------------------------
local BOTTOM_WALL_COUNT = 28

local autoSymbols = {
	"-_-",
	"#",
	"@",
	"_",
	"~",
	"-",
	"|o_0|",
	"="
}

local lines20 = {
	"TMX SUPER DUPER OMEGA FINAL FORM GODZILLA TORNADO SMASH SENT THE ENTIRE GALAXY INTO THE SHADOW REALM 🦖🌪️💥",
	"TMX HYPER NOVA ULTRA GODZILLA VORTEX CRUSHER ERASED EVERY DIMENSION IN ONE ROAR 🦖🌀⚡",
	"TMX APEX TITAN FINAL FORM GODZILLA CYCLONE BREAKER SHATTERED THE COSMIC GRID 🌪️🔥👑",
	"TMX SUPREME OMEGA GODZILLA METEOR TORNADO WIPED THE SERVER INTO THE VOID 🦖☄️💥",
	"TMX INFINITE GODZILLA STORM OVERLORD DROPPED A GALAXY HURRICANE ON THE MAP 🌪️🌌⚡",
	"TMX ULTRA INSTINCT GODZILLA TYPHOON RIPPED THE SKY OPEN IN SECONDS 🦖🌊💥",
	"TMX MAXIMUM OMEGA GODZILLA SHOCKWAVE TORNADO VAPORIZED ALL DEFENSES 🌪️⚡🔥",
	"TMX CELESTIAL GODZILLA FINAL FORM TWISTER SENT THE ARENA TO ORBIT 🦖🌀🚀",
	"TMX COLOSSAL GODZILLA DOOMSDAY TORNADO CRACKED THE PLANET CORE 🌪️🌍💥",
	"TMX SOVEREIGN GODZILLA MEGA VORTEX TURNED THE HORIZON TO ASH 🦖🔥👑",
	"TMX QUANTUM GODZILLA SUPER TORNADO COLLAPSED EVERY TIMELINE 🌪️⏳⚡",
	"TMX ECLIPSE GODZILLA OMEGA CYCLONE SWALLOWED THE SUN WHOLE 🦖🌑💥",
	"TMX ALPHA GODZILLA HYPER HURRICANE REWROTE THE ENTIRE SERVER 🌪️⚡🏆",
	"TMX MONARCH GODZILLA FINAL SMASH LAUNCHED A SUPER-TORNADO 🦖🌪️🔥",
	"TMX ABYSSAL GODZILLA VORTEX SLAM DROWNED THE LOBBY IN LIGHTNING 🦖⚡🌊",
	"TMX PRIMAL GODZILLA OMEGA TORNADO ERASED EVERY SCOREBOARD 🌪️📉💥",
	"TMX GALACTIC GODZILLA STORM BREAKER SPLIT THE NEBULA IN TWO 🦖🌌⚡",
	"TMX TITANIC GODZILLA FINAL TORNADO ENDED THE MATCH INSTANTLY 🌪️👑💥",
	"TMX ZENITH GODZILLA ULTRA CYCLONE MELTED THE ENTIRE SKYBOX 🦖☀️🔥",
	"TMX ENDGAME GODZILLA OMEGA TORNADO SEALED THE SHADOW REALM 🦖🌪️🔒"
}

local function makeWall(sym, targetChars)
	local cleanSym = (sym ~= "" and sym) or "@"
	local count = math.max(1, math.floor(targetChars / math.max(1, #cleanSym)))
	return string.rep(cleanSym, count)
end

local function buildMessage(targetName, body, symbol)
	local topWall = makeWall(symbol, 28)
	local bottomWall = makeWall(symbol, BOTTOM_WALL_COUNT)
	local full = "SCRIPT BY BUNNY " .. topWall .. " [" .. targetName .. "] " .. body .. " " .. bottomWall
	if #full > 220 then
		full = full:sub(1, 220)
	end
	return full
end

----------------------------------------------------------------
-- 8. LOADER CLICK -> CHAT LOADED MESSAGE + MAIN GUI
----------------------------------------------------------------
local loaderClicked = false
StartLoaderBtn.MouseButton1Click:Connect(function()
	if loaderClicked then return end
	loaderClicked = true
	StartLoaderBtn.Text = "LOADING..."

	sendChat("💥 BUNNY SPAMMER LOADED🩸")

	rainActive = false
	local fade = TweenService:Create(Loader, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		BackgroundTransparency = 1
	})
	fade:Play()
	for _, d in ipairs(Loader:GetDescendants()) do
		if d:IsA("TextLabel") or d:IsA("TextButton") then
			TweenService:Create(d, TweenInfo.new(0.35), { TextTransparency = 1, BackgroundTransparency = 1 }):Play()
		elseif d:IsA("UIStroke") then
			TweenService:Create(d, TweenInfo.new(0.35), { Transparency = 1 }):Play()
		end
	end
	task.wait(0.45)
	Loader:Destroy()
	Main.Visible = true
end)

----------------------------------------------------------------
-- 9. SPAMMER LOOP
----------------------------------------------------------------
local running = false

ToggleBtn.MouseButton1Click:Connect(function()
	running = not running
	if running then
		ToggleBtn.Text = "STOP BLOOD SPAMMER"
		ToggleBtn.BackgroundColor3 = Color3.fromRGB(90, 6, 16)
	else
		ToggleBtn.Text = "START BLOOD SPAMMER"
		ToggleBtn.BackgroundColor3 = Color3.fromRGB(190, 15, 36)
	end
end)

task.spawn(function()
	local tIdx = 1
	local sIdx = 1
	while true do
		if running then
			for i = 1, 20 do
				if not running then break end

				local activeTarget = "TARGET"
				if #targets > 0 then
					if tIdx > #targets then tIdx = 1 end
					activeTarget = targets[tIdx]
					tIdx += 1
				end

				local activeSymbol
				if autoSymbolEnabled then
					activeSymbol = autoSymbols[sIdx]
					sIdx = (sIdx % #autoSymbols) + 1
				else
					activeSymbol = (BorderBox.Text ~= "" and BorderBox.Text) or "@"
				end

				sendChat(buildMessage(activeTarget, lines20[i], activeSymbol))

				local delaySec = tonumber(DelayBox.Text)
				if not delaySec or delaySec < 0.2 then
					delaySec = isFastSpam and FAST_DELAY or SLOW_DELAY
				end
				task.wait(delaySec)
			end
		else
			task.wait(0.35)
		end
	end
end)
