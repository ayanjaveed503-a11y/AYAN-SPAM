-- Services
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Cleanup old GUI if exists
if CoreGui:FindFirstChild("BunnySpammer") then
    CoreGui.BunnySpammer:Destroy()
end

-- ScreenGui Setup
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BunnySpammer"
ScreenGui.Parent = CoreGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

----------------------------------------------------------------
-- 1. INTRO SCREEN (Blue & White Fullscreen "SCRIPT BY BUNNY")
----------------------------------------------------------------
local IntroFrame = Instance.new("Frame")
IntroFrame.Size = UDim2.new(1, 0, 1, 0)
IntroFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
IntroFrame.BorderSizePixel = 0
IntroFrame.ZIndex = 10
IntroFrame.Parent = ScreenGui

local BlueGradient = Instance.new("UIGradient")
BlueGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(200, 225, 255)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(30, 144, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(10, 80, 180))
})
BlueGradient.Rotation = 45
BlueGradient.Parent = IntroFrame

local IntroText = Instance.new("TextLabel")
IntroText.Size = UDim2.new(1, 0, 1, 0)
IntroText.BackgroundTransparency = 1
IntroText.Font = Enum.Font.GothamBold
IntroText.Text = "SCRIPT BY BUNNY"
IntroText.TextColor3 = Color3.fromRGB(255, 255, 255)
IntroText.TextSize = 36
IntroText.ZIndex = 11
IntroText.Parent = IntroFrame

----------------------------------------------------------------
-- 2. SPINNING IMAGE BUTTON - DRAGGABLE
----------------------------------------------------------------
local BunnyBtn = Instance.new("ImageButton")
BunnyBtn.Size = UDim2.new(0, 50, 0, 50)
BunnyBtn.Position = UDim2.new(0, 20, 0.5, -25)
BunnyBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
BunnyBtn.BorderColor3 = Color3.fromRGB(30, 144, 255)
BunnyBtn.BorderSizePixel = 2
BunnyBtn.Image = "rbxassetid://82570865878463"
BunnyBtn.Visible = false
BunnyBtn.ZIndex = 5
BunnyBtn.Parent = ScreenGui

local BunnyCorner = Instance.new("UICorner")
BunnyCorner.CornerRadius = UDim.new(1, 0)
BunnyCorner.Parent = BunnyBtn

-- Spin effect for button
task.spawn(function()
    local rotation = 0
    while task.wait(0.03) do
        rotation = (rotation + 2) % 360
        BunnyBtn.Rotation = rotation
    end
end)

-- Make Bunny Button Draggable (Touch & Mouse Support)
local dragging = false
local dragInput, dragStart, startPos

local function update(input)
    local delta = input.Position - dragStart
    BunnyBtn.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

BunnyBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = BunnyBtn.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

BunnyBtn.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        update(input)
    end
end)

----------------------------------------------------------------
-- 3. MAIN COMPACT WHITE & BLUE UI WINDOW (Draggable)
----------------------------------------------------------------
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 360, 0, 370)
MainFrame.Position = UDim2.new(0.5, -180, 0.5, -185)
MainFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
MainFrame.BorderSizePixel = 0
MainFrame.Visible = false
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.ZIndex = 2
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(30, 144, 255) -- Side Borders Blue
MainStroke.Thickness = 3
MainStroke.Parent = MainFrame

-- Full GUI Background Image (Full Brightness / Low Opacity for maximum clarity)
local FullBgImage = Instance.new("ImageLabel")
FullBgImage.Size = UDim2.new(1, 0, 1, 0)
FullBgImage.Position = UDim2.new(0, 0, 0, 0)
FullBgImage.BackgroundTransparency = 1
FullBgImage.Image = "rbxassetid://82570865878463"
FullBgImage.ImageTransparency = 0.1 -- Fully bright and vivid!
FullBgImage.ZIndex = 1
FullBgImage.Parent = MainFrame

local FullBgCorner = Instance.new("UICorner")
FullBgCorner.CornerRadius = UDim.new(0, 10)
FullBgCorner.Parent = FullBgImage

-- Top Bar Title
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, 0, 0, 40)
TitleLabel.BackgroundColor3 = Color3.fromRGB(30, 144, 255)
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.Text = "  BUNNY SPAMMER"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.TextSize = 18
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.ZIndex = 3
TitleLabel.Parent = MainFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 10)
TitleCorner.Parent = TitleLabel

-- Minimize Button (-)
local MinimizeBtn = Instance.new("TextButton")
MinimizeBtn.Size = UDim2.new(0, 30, 0, 30)
MinimizeBtn.Position = UDim2.new(1, -35, 0, 5)
MinimizeBtn.BackgroundColor3 = Color3.fromRGB(20, 110, 200)
MinimizeBtn.Font = Enum.Font.GothamBold
MinimizeBtn.Text = "—"
MinimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeBtn.TextSize = 14
MinimizeBtn.ZIndex = 4
MinimizeBtn.Parent = MainFrame

local MinimizeCorner = Instance.new("UICorner")
MinimizeCorner.CornerRadius = UDim.new(0, 6)
MinimizeCorner.Parent = MinimizeBtn

MinimizeBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
    BunnyBtn.Visible = true
end)

----------------------------------------------------------------
-- 4. CONTROLS & INPUT FIELDS (White Theme with Dark Blue Text)
----------------------------------------------------------------

-- Unlimited Targets Input Box
local TargetLabel = Instance.new("TextLabel")
TargetLabel.Size = UDim2.new(0, 220, 0, 20)
TargetLabel.Position = UDim2.new(0, 15, 0, 50)
TargetLabel.BackgroundTransparency = 1
TargetLabel.Font = Enum.Font.GothamSemibold
TargetLabel.Text = "Unlimited Targets (comma , se alag karein):"
TargetLabel.TextColor3 = Color3.fromRGB(20, 40, 80)
TargetLabel.TextSize = 11
TargetLabel.TextXAlignment = Enum.TextXAlignment.Left
TargetLabel.ZIndex = 3
TargetLabel.Parent = MainFrame

local TargetBox = Instance.new("TextBox")
TargetBox.Size = UDim2.new(0, 220, 0, 32)
TargetBox.Position = UDim2.new(0, 15, 0, 70)
TargetBox.BackgroundColor3 = Color3.fromRGB(240, 245, 255)
TargetBox.BorderSizePixel = 0
TargetBox.Font = Enum.Font.Gotham
TargetBox.PlaceholderText = "User1, User2, User3..."
TargetBox.Text = ""
TargetBox.TextColor3 = Color3.fromRGB(10, 20, 40)
TargetBox.TextSize = 12
TargetBox.ClearTextOnFocus = false
TargetBox.TextTruncate = Enum.TextTruncate.AtEnd
TargetBox.ZIndex = 3
TargetBox.Parent = MainFrame

local TargetCorner = Instance.new("UICorner")
TargetCorner.CornerRadius = UDim.new(0, 6)
TargetCorner.Parent = TargetBox

local TargetStroke = Instance.new("UIStroke")
TargetStroke.Color = Color3.fromRGB(30, 144, 255)
TargetStroke.Thickness = 1
TargetStroke.Parent = TargetBox

-- Custom Line Symbol Input Box
local CustomMsgLabel = Instance.new("TextLabel")
CustomMsgLabel.Size = UDim2.new(0, 140, 0, 20)
CustomMsgLabel.Position = UDim2.new(0, 15, 0, 108)
CustomMsgLabel.BackgroundTransparency = 1
CustomMsgLabel.Font = Enum.Font.GothamSemibold
CustomMsgLabel.Text = "Line Symbol (e.g. +):"
CustomMsgLabel.TextColor3 = Color3.fromRGB(20, 40, 80)
CustomMsgLabel.TextSize = 12
CustomMsgLabel.TextXAlignment = Enum.TextXAlignment.Left
CustomMsgLabel.ZIndex = 3
CustomMsgLabel.Parent = MainFrame

local CustomMsgBox = Instance.new("TextBox")
CustomMsgBox.Size = UDim2.new(0, 220, 0, 30)
CustomMsgBox.Position = UDim2.new(0, 15, 0, 128)
CustomMsgBox.BackgroundColor3 = Color3.fromRGB(240, 245, 255)
CustomMsgBox.BorderSizePixel = 0
CustomMsgBox.Font = Enum.Font.Gotham
CustomMsgBox.PlaceholderText = "Symbol style (Default +)..."
CustomMsgBox.Text = ""
CustomMsgBox.TextColor3 = Color3.fromRGB(10, 20, 40)
CustomMsgBox.TextSize = 12
CustomMsgBox.ZIndex = 3
CustomMsgBox.Parent = MainFrame

local CustomMsgCorner = Instance.new("UICorner")
CustomMsgCorner.CornerRadius = UDim.new(0, 6)
CustomMsgCorner.Parent = CustomMsgBox

local CustomMsgStroke = Instance.new("UIStroke")
CustomMsgStroke.Color = Color3.fromRGB(30, 144, 255)
CustomMsgStroke.Thickness = 1
CustomMsgStroke.Parent = CustomMsgBox

-- Delay Time Input Box
local DelayLabel = Instance.new("TextLabel")
DelayLabel.Size = UDim2.new(0, 120, 0, 20)
DelayLabel.Position = UDim2.new(0, 15, 0, 165)
DelayLabel.BackgroundTransparency = 1
DelayLabel.Font = Enum.Font.GothamSemibold
DelayLabel.Text = "Delay (Seconds):"
DelayLabel.TextColor3 = Color3.fromRGB(20, 40, 80)
DelayLabel.TextSize = 12
DelayLabel.TextXAlignment = Enum.TextXAlignment.Left
DelayLabel.ZIndex = 3
DelayLabel.Parent = MainFrame

local DelayBox = Instance.new("TextBox")
DelayBox.Size = UDim2.new(0, 220, 0, 30)
DelayBox.Position = UDim2.new(0, 15, 0, 185)
DelayBox.BackgroundColor3 = Color3.fromRGB(240, 245, 255)
DelayBox.BorderSizePixel = 0
DelayBox.Font = Enum.Font.Gotham
DelayBox.Text = "1.8"
DelayBox.TextColor3 = Color3.fromRGB(10, 20, 40)
DelayBox.TextSize = 12
DelayBox.ZIndex = 3
DelayBox.Parent = MainFrame

local DelayCorner = Instance.new("UICorner")
DelayCorner.CornerRadius = UDim.new(0, 6)
DelayCorner.Parent = DelayBox

local DelayStroke = Instance.new("UIStroke")
DelayStroke.Color = Color3.fromRGB(30, 144, 255)
DelayStroke.Thickness = 1
DelayStroke.Parent = DelayBox

----------------------------------------------------------------
-- SIDE PANEL
----------------------------------------------------------------
local OwnerPanel = Instance.new("Frame")
OwnerPanel.Size = UDim2.new(0, 100, 0, 145)
OwnerPanel.Position = UDim2.new(0, 245, 0, 70)
OwnerPanel.BackgroundColor3 = Color3.fromRGB(240, 245, 255)
OwnerPanel.BorderSizePixel = 0
OwnerPanel.ZIndex = 3
OwnerPanel.Parent = MainFrame

local OwnerCorner = Instance.new("UICorner")
OwnerCorner.CornerRadius = UDim.new(0, 6)
OwnerCorner.Parent = OwnerPanel

local OwnerPanelStroke = Instance.new("UIStroke")
OwnerPanelStroke.Color = Color3.fromRGB(30, 144, 255)
OwnerPanelStroke.Thickness = 1.5
OwnerPanelStroke.Parent = OwnerPanel

local OwnerText = Instance.new("TextLabel")
OwnerText.Size = UDim2.new(1, 0, 0, 65)
OwnerText.Position = UDim2.new(0, 0, 0, 5)
OwnerText.BackgroundTransparency = 1
OwnerText.Font = Enum.Font.GothamBold
OwnerText.Text = "BUNNY\n[OWNER]"
OwnerText.TextColor3 = Color3.fromRGB(30, 144, 255)
OwnerText.TextSize = 11
OwnerText.TextWrapped = true
OwnerText.TextXAlignment = Enum.TextXAlignment.Center
OwnerText.ZIndex = 3
OwnerText.Parent = OwnerPanel

-- Auto Symbol Toggle Button on the Side Panel
local AutoSymbolToggle = Instance.new("TextButton")
AutoSymbolToggle.Size = UDim2.new(0, 90, 0, 60)
AutoSymbolToggle.Position = UDim2.new(0, 5, 0, 75)
AutoSymbolToggle.BackgroundColor3 = Color3.fromRGB(220, 235, 255)
AutoSymbolToggle.Font = Enum.Font.GothamBold
AutoSymbolToggle.Text = "Auto Symbols\n[OFF] 🔴"
AutoSymbolToggle.TextColor3 = Color3.fromRGB(200, 30, 30)
AutoSymbolToggle.TextSize = 10
AutoSymbolToggle.TextWrapped = true
AutoSymbolToggle.ZIndex = 3
AutoSymbolToggle.Parent = OwnerPanel

local AutoSymbolCorner = Instance.new("UICorner")
AutoSymbolCorner.CornerRadius = UDim.new(0, 6)
AutoSymbolCorner.Parent = AutoSymbolToggle

local autoSymbolsActive = false
AutoSymbolToggle.MouseButton1Click:Connect(function()
    autoSymbolsActive = not autoSymbolsActive
    if autoSymbolsActive then
        AutoSymbolToggle.Text = "Auto Symbols\n[ON] 🟢"
        AutoSymbolToggle.TextColor3 = Color3.fromRGB(30, 160, 60)
        AutoSymbolToggle.BackgroundColor3 = Color3.fromRGB(200, 250, 210)
    else
        AutoSymbolToggle.Text = "Auto Symbols\n[OFF] 🔴"
        AutoSymbolToggle.TextColor3 = Color3.fromRGB(200, 30, 30)
        AutoSymbolToggle.BackgroundColor3 = Color3.fromRGB(220, 235, 255)
    end
end)

-- Start / Stop Spammer Button (Blue Theme)
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0, 330, 0, 40)
ToggleBtn.Position = UDim2.new(0, 15, 0, 235)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(30, 144, 255)
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.Text = "START BUNNY SPAMMER"
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.TextSize = 14
ToggleBtn.ZIndex = 3
ToggleBtn.Parent = MainFrame

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(0, 8)
ToggleCorner.Parent = ToggleBtn

-- Status Display Label
local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(0, 330, 0, 25)
StatusLabel.Position = UDim2.new(0, 15, 0, 285)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Font = Enum.Font.GothamSemibold
StatusLabel.Text = "Status: Stopped 🔴"
StatusLabel.TextColor3 = Color3.fromRGB(200, 30, 30)
StatusLabel.TextSize = 13
StatusLabel.TextXAlignment = Enum.TextXAlignment.Center
StatusLabel.ZIndex = 3
StatusLabel.Parent = MainFrame

-- Target Count Display Label
local TargetCountLabel = Instance.new("TextLabel")
TargetCountLabel.Size = UDim2.new(0, 330, 0, 20)
TargetCountLabel.Position = UDim2.new(0, 15, 0, 312)
TargetCountLabel.BackgroundTransparency = 1
TargetCountLabel.Font = Enum.Font.Gotham
TargetCountLabel.Text = "Active Targets: 0"
TargetCountLabel.TextColor3 = Color3.fromRGB(30, 100, 200)
TargetCountLabel.TextSize = 11
TargetCountLabel.TextXAlignment = Enum.TextXAlignment.Center
TargetCountLabel.ZIndex = 3
TargetCountLabel.Parent = MainFrame

----------------------------------------------------------------
-- 5. INTRO ANIMATION & FLOW
----------------------------------------------------------------
task.spawn(function()
    task.wait(2.5)
    local tweenInfo = TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local fadeTween = TweenService:Create(IntroFrame, tweenInfo, {BackgroundTransparency = 1})
    local textFade = TweenService:Create(IntroText, tweenInfo, {TextTransparency = 1})
    fadeTween:Play()
    textFade:Play()
    task.wait(0.8)
    IntroFrame:Destroy()
    BunnyBtn.Visible = true
end)

BunnyBtn.MouseButton1Click:Connect(function()
    BunnyBtn.Visible = false
    MainFrame.Visible = true
end)

----------------------------------------------------------------
-- 6. CHAT HELPER & LOADED MESSAGE
----------------------------------------------------------------
local function send(msg)
    local chatEvent = ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents")
    if chatEvent and chatEvent:FindFirstChild("SayMessageRequest") then
        chatEvent.SayMessageRequest:FireServer(msg, "All")
    else
        local textService = game:GetService("TextChatService")
        local textChannel = textService and textService:FindFirstChild("TextChannels") and textService.TextChannels:FindFirstChild("RBXGeneral")
        if textChannel then
            textChannel:SendAsync(msg)
        end
    end
end

-- Loaded Message
task.spawn(function()
    local line = string.rep("+_", 65)
    send(line .. "[BUNNY SPAMMER LOADED...😛 | BUNNY ON TOP]")
end)

----------------------------------------------------------------
-- 7. TARGET PARSER & SPAMMER LOGIC WITH AUTO SYMBOLS
----------------------------------------------------------------
local function getTargetList(rawText)
    local list = {}
    if not rawText or rawText == "" then
        return list
    end
    for name in string.gmatch(rawText, "([^,]+)") do
        local trimmed = name:match("^%s*(.-)%s*$")
        if trimmed ~= "" then
            table.insert(list, trimmed)
        end
    end
    return list
end

-- Live Target Counter Update
TargetBox:GetPropertyChangedSignal("Text"):Connect(function()
    local targets = getTargetList(TargetBox.Text)
    TargetCountLabel.Text = "Active Targets: " .. tostring(#targets)
end)

local isSpamming = false

ToggleBtn.MouseButton1Click:Connect(function()
    isSpamming = not isSpamming
    if isSpamming then
        ToggleBtn.Text = "STOP BUNNY SPAMMER"
        ToggleBtn.BackgroundColor3 = Color3.fromRGB(200, 30, 30)
        StatusLabel.Text = "Status: Running 🟢"
        StatusLabel.TextColor3 = Color3.fromRGB(30, 160, 60)
    else
        ToggleBtn.Text = "START BUNNY SPAMMER"
        ToggleBtn.BackgroundColor3 = Color3.fromRGB(30, 144, 255)
        StatusLabel.Text = "Status: Stopped 🔴"
        StatusLabel.TextColor3 = Color3.fromRGB(200, 30, 30)
    end
end)

-- Prefix Lists
local customPrefixes = {
    "SCRIPT BY BUNNY",
    "BUNNY ON TOP",
    "BUNNY KIDS CRY"
}

-- Auto Symbol List requested: +, _, #, $ and variations
local autoSymbolList = {"+", "_", "#", "$", "+_+", "-_-", "#_#", "$_$"}

-- Messages with emojis
local messages = {
    "TMKx MARE⚡ GODZILA POWER SONIC BEEM UNLEASHED 100% MAXIMUM DESTRUCTION OVERLOAD 🔥💥",
    "TBKx MEH 🦍 SUPER ULTRA BRAZIL TIGER GORILLA PUNCH COMING THROUGH WITH UNSTOPPABLE JUNGLE FURY RAGE 🐯🌪️",
    "TMKx MARE 🌊 SUPER MEGA POWER WAVE TSUNAMI BLAST ACTIVATED ACROSS THE ENTIRE SERVER DIMENSION 💨🚀",
    "TBKx MEH 🐅 ULTIMATE BEAST MODE ACTIVATED: GODZILA ROAR COMBINED WITH TIGER SPEED AND GORILLA SMASH 🦖🔥",
    "TMKx MARE⚡ ULTIMATE SONIC BEEM DESTRUCTION RAY BURNING DOWN EVERYTHING IN SIGHT 💥⚡",
    "TBKx MEH 🦍 BRAZIL TIGER HYPER DRIFT KICK MEETS GORILLA EARTHQUAKE SMASH COMBO OF DOOM 🌍💪",
    "TMKx MARE 🌊 MEGA POWER WAVE IS OVERWHELMING THE ENTIRE SERVER WITH TIDAL WAVE TSUNAMI ENERGY ⚡🌊",
    "TBKx MEH 🦖 WARNING: GODZILA POWER IS COMPLETELY UNSTOPPABLE IN THE CHAT ROOM RIGHT NOW 👑📢",
    "TMKx MARE 🦍 GORILLA PUNCH EARTHQUAKE SHAKE CAUSING MASSIVE DAMAGE EVERYWHERE 🌍📉💥",
    "TBKx MEH ⚡ SONIC BEEM CHARGING UP TO MAXIMUM OVERDRIVE POWER LEVEL INFINITE LIGHTNING SPEED 🔋♾️",
    "TMKx MARE 🐅 BRAZIL TIGER JUNGLE FURY SAVAGE ATTACK SWEEPING AWAY ALL OPPONENTS IN THE ARENA 🌴⚔️",
    "TMKx MARE  🌊 MEGA POWER WAVE WASHING AWAY EVERY SINGLE PLAYER WITH AN OCEANIC TSUNAMI STORM 🌊🌀",
    "TBKx MEH 🦖 GODZILA ATOMIC BREATH READY TO FIRE ACROSS THE SKIES BRINGING TOTAL ANNIHILATION ⚡☄️",
    "TMKx MARE 🦍 ULTRA SUPER SAIYAN GORILLA RAGE UNLEASHED WITH PRIMAL INSTINCT 💢🔥💪",
    "TBKx MEH ⚡ SONIC BEEM SPEED OF LIGHT BEATDOWN LEAVING ONLY ELECTRIC SPARKS IN THE AIR 🏃‍♂️💨✨",
    "TMKx MARE 🐅 BRAZIL TIGER CLAW SLASH OF DOOM CUTTING THROUGH DIMENSIONS WITH HYPER PRECISION 🔪🌌",
    "TBKx MEH 🌊 SUPER MEGA POWER WAVE TSUNAMI STORM CRASHING INTO THE MAIN GATES WITH FORCE 🌪️🌊",
    "TMKx MARE 🦖 GODZILA VS GORILLA ULTIMATE CLASH OF THE TITANS BATTLE OF THE CENTURY 🦍👑🏟️",
    "TBKx MEH  ⚡ SONIC BEEM THUNDERSTORM STRIKE SHATTERING THE SOUND BARRIER 🔊💥⚡",
    "TMKx MARE 🐅 BRAZIL TIGER HYPER DRIFT KICK DRIFTING ACROSS THE MAP AT LIGHTNING SPEED 🏎️💨🏁",
    "TBKx MEH  🌊 MEGA POWER WAVE MAXIMUM OVERDRIVE TIDAL WAVE ENERGY SURGE ACTIVATED 🚀⚡🌊",
    "TMKx MARE 🦖 ULTIMATE GODZILA TAIL WHIP DESTRUCTION LEVEL 9999 ACTIVATED IN THE SECTOR 💫⚠️",
    "TBKx MEH 🦍 GORILLA CHEST BEAT SOUNDWAVE BLAST SHAKING THE FOUNDATIONS OF THE EARTH 🥁🔊🌍",
    "TMKx MARE⚡ SONIC BEEM HYPER LASER BEAM MELTING EVERYTHING IN ITS PATH 🔦💥🔥",
    "TBKx MEH 🐅 BRAZIL TIGER SAVAGE BITE ATTACK OF THE JUNGLE KINGDOM LORDS 🦷🔥👑",
    "TMKx MARE 🌊 SUPER MEGA POWER WAVE OCEAN CRASH TIDAL WAVE DELUGE SWEEPING THE MAP CLEAN 🌊🌊🌊",
    "TBKx MEH 🦖 GODZILA KING OF THE MONSTERS ROAR ECHOING ACROSS THE ENTIRE UNIVERSE 👑📢🌌",
    "TMKx MARE 🦍 GORILLA SMASH GROUND ZERO IMPACT CRATER CREATION PROTOCOL ONLINE 🌍🕳️💥",
    "TMKx MARE ⚡ SONIC BEEM LIGHTNING SPEED DASH ACROSS ALL SERVERS ⚡⚡🏃‍♂️",
    "TMKx MARE 🐅 BRAZIL TIGER JUNGLE KING DOMINATION REIGNING SUPREME OVER EVERYONE 🌴🏆👑",
    "TMKx MARE 🌊 MEGA POWER WAVE TIDAL WAVE ONSLAUGHT SWEEPING AWAY ALL DEFENSES 🌊🌪️🛡️",
    "TBKx MARE 🦖 ULTIMATE GODZILA HEAT RAY MELTDOWN CAUSING VOLCANIC ERUPTIONS EVERYWHERE ☀️🌋🔥",
    "TMKx MARE 🦍 GORILLA POWER FIST OF FURY SMASHING THROUGH SOLID STEEL WALLS ✊🔥🧱",
    "TBKx MARE⚡ SONIC BEEM INFINITE ENERGY REACTOR CORE OVERLOAD ♾️⚛️💥",
    "TBKx MEH 🐅 BRAZIL TIGER PHANTOM DASH STRIKE INVISIBLE TO THE NAKED EYE 👻💨👁️",
    "TBKx MEH 🌊 SUPER MEGA POWER WAVE HURRICANE FORCE WINDS TEARING DOWN THE SKIES 🌀🌪️",
    "TBKx MEH 🦖 GODZILA EARTH SHATTERING FOOTSTEP MAKING EVERYONE STUMBLE AND FALL 👣🌍📉",
    "TMKx MARE 🦍 GORILLA MEGA BRAWL CHAMPION UNDEFEATED TORNADO OF PURE DESTRUCTION 🏆💪🌪️",
    "TMKx MARE REX ULTIMATE GODZILA + GORILLA + TIGER COMBINED ALLIANCE FORCE 🦍🐅🤝",
    "TMKx MARE ⚡ FINAL WARNING: SONIC BEEM + MEGA POWER WAVE TOTALLY DOMINATING THE GAME FOREVER 🌊👑"
}

-- Spammer Loop Task with Auto Symbols & Unlimited Target Rotation
task.spawn(function()
    local targetIndex = 1
    local symbolIndex = 1
    while true do
        if isSpamming then
            local targets = getTargetList(TargetBox.Text)
            local customDelay = tonumber(DelayBox.Text) or 1.8
            
            -- Determine style: Auto Symbols ON vs Manual Box
            local style = "+"
            if autoSymbolsActive then
                style = autoSymbolList[symbolIndex]
                symbolIndex = (symbolIndex % #autoSymbolList) + 1
            elseif CustomMsgBox.Text ~= "" then
                style = CustomMsgBox.Text
            end
            
            for i, msg in ipairs(messages) do
                if not isSpamming then break end
                
                -- Refresh targets dynamically
                targets = getTargetList(TargetBox.Text)
                local taggedTarget = ""
                
                if #targets > 0 then
                    if targetIndex > #targets then
                        targetIndex = 1
                    end
                    taggedTarget = "[" .. targets[targetIndex] .. "]"
                    targetIndex = targetIndex + 1
                end
                
                -- Refresh style if auto symbols is toggled live
                if autoSymbolsActive then
                    style = autoSymbolList[symbolIndex]
                    symbolIndex = (symbolIndex % #autoSymbolList) + 1
                elseif CustomMsgBox.Text ~= "" then
                    style = CustomMsgBox.Text
                end
                
                local currentPrefix = customPrefixes[((i - 1) % #customPrefixes) + 1]
                local baseText = currentPrefix .. " " .. taggedTarget .. " " .. msg
                local totalLength = 190
                
                local remaining = totalLength - string.len(baseText)
                if remaining < 5 then
                    remaining = 5
                end
                
                local line = string.rep(style, math.floor(remaining / string.len(style)))
                local finalMsg = currentPrefix .. " " .. line .. " " .. taggedTarget .. " " .. msg
                
                send(finalMsg)
                task.wait(customDelay)
            end
        else
            task.wait(0.5)
        end
    end
end)
