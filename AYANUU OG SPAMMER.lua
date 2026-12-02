-- Universal Executor Compatibility & Services Check
local CoreGui = game:FindFirstChild("CoreGui") or game:GetService("CoreGui")
local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TextChatService = game:GetService("TextChatService")
local SoundService = game:GetService("SoundService")

-- Safe Parent determination for different executors
local guiParent = CoreGui
pcall(function()
    if gethui then
        guiParent = gethui()
    end
end)

-- Cleanup old GUI if exists
if guiParent:FindFirstChild("AyanuuSpammer") then
    guiParent.AyanuuSpammer:Destroy()
end

-- ScreenGui Setup
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AyanuuSpammer"
ScreenGui.Parent = guiParent
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.IgnoreGuiInset = true

----------------------------------------------------------------
-- 0. BACKGROUND MUSIC AUTO-PLAY (ID: 1848354536)
----------------------------------------------------------------
task.spawn(function()
    pcall(function()
        local bgSound = Instance.new("Sound")
        bgSound.Name = "AyanuuMusic"
        bgSound.SoundId = "rbxassetid://1848354536"
        bgSound.Volume = 1
        bgSound.Looped = true
        bgSound.Parent = SoundService
        bgSound:Play()
    end)
end)

----------------------------------------------------------------
-- 1. MAIN iOS GLASS BUBBLE WINDOW (Draggable)
----------------------------------------------------------------
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 440, 0, 380)
MainFrame.Position = UDim2.new(0.5, -220, 0.5, -190)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
MainFrame.BackgroundTransparency = 0.25 -- iOS Frosted Glass Translucency
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.ZIndex = 2
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 22) -- Smooth iOS Bubble Curves
MainCorner.Parent = MainFrame

-- iOS Glass Border Stroke
local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(255, 255, 255)
MainStroke.Transparency = 0.6
MainStroke.Thickness = 1.5
MainStroke.Parent = MainFrame

-- Top Bar Title (iOS Header Style)
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, 0, 0, 50)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.Text = "⚡ AYANUU SPAMMER // PREMIUM ⚡"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.TextSize = 16
TitleLabel.ZIndex = 3
TitleLabel.Parent = MainFrame

-- Minimize Button (-) [iOS Capsule Style]
local MinimizeBtn = Instance.new("TextButton")
MinimizeBtn.Size = UDim2.new(0, 32, 0, 32)
MinimizeBtn.Position = UDim2.new(1, -42, 0, 9)
MinimizeBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
MinimizeBtn.BackgroundTransparency = 0.8
MinimizeBtn.Font = Enum.Font.GothamBold
MinimizeBtn.Text = "—"
MinimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeBtn.TextSize = 14
MinimizeBtn.ZIndex = 4
MinimizeBtn.Parent = MainFrame

local MinimizeCorner = Instance.new("UICorner")
MinimizeCorner.CornerRadius = UDim.new(1, 0) -- Perfect Circle Capsule
MinimizeCorner.Parent = MinimizeBtn

----------------------------------------------------------------
-- 2. iOS TRANSLUCENT INPUT FIELDS GRID
----------------------------------------------------------------

-- TARGET Box
local TargetLabel = Instance.new("TextLabel")
TargetLabel.Size = UDim2.new(0, 190, 0, 18)
TargetLabel.Position = UDim2.new(0, 20, 0, 60)
TargetLabel.BackgroundTransparency = 1
TargetLabel.Font = Enum.Font.GothamBold
TargetLabel.Text = "🎯 TARGET USER"
TargetLabel.TextColor3 = Color3.fromRGB(180, 200, 255)
TargetLabel.TextSize = 11
TargetLabel.TextXAlignment = Enum.TextXAlignment.Left
TargetLabel.ZIndex = 3
TargetLabel.Parent = MainFrame

local TargetBox = Instance.new("TextBox")
TargetBox.Size = UDim2.new(0, 195, 0, 38)
TargetBox.Position = UDim2.new(0, 20, 0, 80)
TargetBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TargetBox.BackgroundTransparency = 0.85 -- Glass Input Box
TargetBox.BorderSizePixel = 0
TargetBox.Font = Enum.Font.Gotham
TargetBox.PlaceholderText = "Enter target..."
TargetBox.Text = ""
TargetBox.TextColor3 = Color3.fromRGB(255, 255, 255)
TargetBox.TextSize = 12
TargetBox.ZIndex = 3
TargetBox.Parent = MainFrame

local TargetCorner = Instance.new("UICorner")
TargetCorner.CornerRadius = UDim.new(0, 12)
TargetCorner.Parent = TargetBox

-- SYMBOL Box
local SymbolLabel = Instance.new("TextLabel")
SymbolLabel.Size = UDim2.new(0, 190, 0, 18)
SymbolLabel.Position = UDim2.new(0, 225, 0, 60)
SymbolLabel.BackgroundTransparency = 1
SymbolLabel.Font = Enum.Font.GothamBold
SymbolLabel.Text = "✏️ CUSTOM SYMBOL"
SymbolLabel.TextColor3 = Color3.fromRGB(180, 200, 255)
SymbolLabel.TextSize = 11
SymbolLabel.TextXAlignment = Enum.TextXAlignment.Left
SymbolLabel.ZIndex = 3
SymbolLabel.Parent = MainFrame

local SymbolBox = Instance.new("TextBox")
SymbolBox.Size = UDim2.new(0, 195, 0, 38)
SymbolBox.Position = UDim2.new(0, 225, 0, 80)
SymbolBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
SymbolBox.BackgroundTransparency = 0.85
SymbolBox.BorderSizePixel = 0
SymbolBox.Font = Enum.Font.Gotham
SymbolBox.PlaceholderText = "-_-"
SymbolBox.Text = "-_-"
SymbolBox.TextColor3 = Color3.fromRGB(255, 255, 255)
SymbolBox.TextSize = 12
SymbolBox.ZIndex = 3
SymbolBox.Parent = MainFrame

local SymbolCorner = Instance.new("UICorner")
SymbolCorner.CornerRadius = UDim.new(0, 12)
SymbolCorner.Parent = SymbolBox

-- COUNT Box
local CountLabel = Instance.new("TextLabel")
CountLabel.Size = UDim2.new(0, 190, 0, 18)
CountLabel.Position = UDim2.new(0, 20, 0, 130)
CountLabel.BackgroundTransparency = 1
CountLabel.Font = Enum.Font.GothamBold
CountLabel.Text = "🔢 SPAM COUNT"
CountLabel.TextColor3 = Color3.fromRGB(180, 200, 255)
CountLabel.TextSize = 11
CountLabel.TextXAlignment = Enum.TextXAlignment.Left
CountLabel.ZIndex = 3
CountLabel.Parent = MainFrame

local CountBox = Instance.new("TextBox")
CountBox.Size = UDim2.new(0, 195, 0, 38)
CountBox.Position = UDim2.new(0, 20, 0, 150)
CountBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
CountBox.BackgroundTransparency = 0.85
CountBox.BorderSizePixel = 0
CountBox.Font = Enum.Font.Gotham
CountBox.Text = "140"
CountBox.TextColor3 = Color3.fromRGB(255, 255, 255)
CountBox.TextSize = 12
CountBox.ZIndex = 3
CountBox.Parent = MainFrame

local CountCorner = Instance.new("UICorner")
CountCorner.CornerRadius = UDim.new(0, 12)
CountCorner.Parent = CountBox

-- SPEED Box
local SpeedLabel = Instance.new("TextLabel")
SpeedLabel.Size = UDim2.new(0, 190, 0, 18)
SpeedLabel.Position = UDim2.new(0, 225, 0, 130)
SpeedLabel.BackgroundTransparency = 1
SpeedLabel.Font = Enum.Font.GothamBold
SpeedLabel.Text = "⏱️ SPEED (Delay)"
SpeedLabel.TextColor3 = Color3.fromRGB(180, 200, 255)
SpeedLabel.TextSize = 11
SpeedLabel.TextXAlignment = Enum.TextXAlignment.Left
SpeedLabel.ZIndex = 3
SpeedLabel.Parent = MainFrame

local SpeedBox = Instance.new("TextBox")
SpeedBox.Size = UDim2.new(0, 195, 0, 38)
SpeedBox.Position = UDim2.new(0, 225, 0, 150)
SpeedBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
SpeedBox.BackgroundTransparency = 0.85
SpeedBox.BorderSizePixel = 0
SpeedBox.Font = Enum.Font.Gotham
SpeedBox.Text = "1"
SpeedBox.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedBox.TextSize = 12
SpeedBox.ZIndex = 3
SpeedBox.Parent = MainFrame

local SpeedCorner = Instance.new("UICorner")
SpeedCorner.CornerRadius = UDim.new(0, 12)
SpeedCorner.Parent = SpeedBox

----------------------------------------------------------------
-- 3. MIDDLE CONTROL BUTTONS (iOS Glass Buttons)
----------------------------------------------------------------
local MultiBtn = Instance.new("TextButton")
MultiBtn.Size = UDim2.new(0, 195, 0, 40)
MultiBtn.Position = UDim2.new(0, 20, 0, 205)
MultiBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
MultiBtn.BackgroundTransparency = 0.85
MultiBtn.Font = Enum.Font.GothamBold
MultiBtn.Text = "🎯 MULTI TARGETS"
MultiBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MultiBtn.TextSize = 12
MultiBtn.ZIndex = 3
MultiBtn.Parent = MainFrame

local MultiCorner = Instance.new("UICorner")
MultiCorner.CornerRadius = UDim.new(0, 12)
MultiCorner.Parent = MultiBtn

local AutoSymbolBtn = Instance.new("TextButton")
AutoSymbolBtn.Size = UDim2.new(0, 195, 0, 40)
AutoSymbolBtn.Position = UDim2.new(0, 225, 0, 205)
AutoSymbolBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
AutoSymbolBtn.BackgroundTransparency = 0.85
AutoSymbolBtn.Font = Enum.Font.GothamBold
AutoSymbolBtn.Text = "⚡ AUTO SYMBOL: OFF"
AutoSymbolBtn.TextColor3 = Color3.fromRGB(239, 68, 68)
AutoSymbolBtn.TextSize = 12
AutoSymbolBtn.ZIndex = 3
AutoSymbolBtn.Parent = MainFrame

local AutoSymbolCorner = Instance.new("UICorner")
AutoSymbolCorner.CornerRadius = UDim.new(0, 12)
AutoSymbolCorner.Parent = AutoSymbolBtn

local autoSymbolsActive = false
AutoSymbolBtn.MouseButton1Click:Connect(function()
    autoSymbolsActive = not autoSymbolsActive
    if autoSymbolsActive then
        AutoSymbolBtn.Text = "⚡ AUTO SYMBOL: ON"
        AutoSymbolBtn.TextColor3 = Color3.fromRGB(74, 222, 128)
    else
        AutoSymbolBtn.Text = "⚡ AUTO SYMBOL: OFF"
        AutoSymbolBtn.TextColor3 = Color3.fromRGB(239, 68, 68)
    end
end)

----------------------------------------------------------------
-- 4. MULTI-TARGETS POPUP PANEL (GLASS STYLE WITH ❌ DELETE)
----------------------------------------------------------------
local multiTargetList = {}

local MultiPanel = Instance.new("Frame")
MultiPanel.Size = UDim2.new(0, 340, 0, 260)
MultiPanel.Position = UDim2.new(0.5, -170, 0.5, -130)
MultiPanel.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
MultiPanel.BackgroundTransparency = 0.15
MultiPanel.BorderSizePixel = 0
MultiPanel.Visible = false
MultiPanel.ZIndex = 10
MultiPanel.Parent = ScreenGui

local MultiPanelCorner = Instance.new("UICorner")
MultiPanelCorner.CornerRadius = UDim.new(0, 18)
MultiPanelCorner.Parent = MultiPanel

local MultiPanelStroke = Instance.new("UIStroke")
MultiPanelStroke.Color = Color3.fromRGB(255, 255, 255)
MultiPanelStroke.Transparency = 0.5
MultiPanelStroke.Thickness = 1.5
MultiPanelStroke.Parent = MultiPanel

local MultiPanelTitle = Instance.new("TextLabel")
MultiPanelTitle.Size = UDim2.new(1, 0, 0, 35)
MultiPanelTitle.BackgroundTransparency = 1
MultiPanelTitle.Font = Enum.Font.GothamBold
MultiPanelTitle.Text = "MULTI-TARGETS MANAGER"
MultiPanelTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
MultiPanelTitle.TextSize = 14
MultiPanelTitle.ZIndex = 11
MultiPanelTitle.Parent = MultiPanel

-- Target Input Box inside Panel
local MultiTargetBox = Instance.new("TextBox")
MultiTargetBox.Size = UDim2.new(1, -20, 0, 38)
MultiTargetBox.Position = UDim2.new(0, 10, 0, 38)
MultiTargetBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
MultiTargetBox.BackgroundTransparency = 0.85
MultiTargetBox.BorderSizePixel = 0
MultiTargetBox.Font = Enum.Font.Gotham
MultiTargetBox.PlaceholderText = "Enter target username..."
MultiTargetBox.Text = ""
MultiTargetBox.TextColor3 = Color3.fromRGB(255, 255, 255)
MultiTargetBox.TextSize = 12
MultiTargetBox.ZIndex = 11
MultiTargetBox.Parent = MultiPanel

local MultiTargetCorner = Instance.new("UICorner")
MultiTargetCorner.CornerRadius = UDim.new(0, 10)
MultiTargetCorner.Parent = MultiTargetBox

-- ADD MORE Button
local AddMoreBtn = Instance.new("TextButton")
AddMoreBtn.Size = UDim2.new(0, 145, 0, 32)
AddMoreBtn.Position = UDim2.new(0, 10, 0, 82)
AddMoreBtn.BackgroundColor3 = Color3.fromRGB(56, 189, 248)
AddMoreBtn.BackgroundTransparency = 0.3
AddMoreBtn.Font = Enum.Font.GothamBold
AddMoreBtn.Text = "➕ ADD MORE"
AddMoreBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
AddMoreBtn.TextSize = 11
AddMoreBtn.ZIndex = 11
AddMoreBtn.Parent = MultiPanel

local AddMoreCorner = Instance.new("UICorner")
AddMoreCorner.CornerRadius = UDim.new(0, 8)
AddMoreCorner.Parent = AddMoreBtn

-- SAVE & CLOSE Button
local SaveCloseBtn = Instance.new("TextButton")
SaveCloseBtn.Size = UDim2.new(0, 145, 0, 32)
SaveCloseBtn.Position = UDim2.new(1, -155, 0, 82)
SaveCloseBtn.BackgroundColor3 = Color3.fromRGB(34, 197, 94)
SaveCloseBtn.BackgroundTransparency = 0.3
SaveCloseBtn.Font = Enum.Font.GothamBold
SaveCloseBtn.Text = "💾 SAVE & CLOSE"
SaveCloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
SaveCloseBtn.TextSize = 11
SaveCloseBtn.ZIndex = 11
SaveCloseBtn.Parent = MultiPanel

local SaveCloseCorner = Instance.new("UICorner")
SaveCloseCorner.CornerRadius = UDim.new(0, 8)
SaveCloseCorner.Parent = SaveCloseBtn

-- Scrolling Frame for Added Targets List
local ScrollingTargets = Instance.new("ScrollingFrame")
ScrollingTargets.Size = UDim2.new(1, -20, 0, 115)
ScrollingTargets.Position = UDim2.new(0, 10, 0, 125)
ScrollingTargets.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
ScrollingTargets.BackgroundTransparency = 0.5
ScrollingTargets.BorderSizePixel = 0
ScrollingTargets.CanvasSize = UDim2.new(0, 0, 0, 0)
ScrollingTargets.ScrollBarThickness = 4
ScrollingTargets.ZIndex = 11
ScrollingTargets.Parent = MultiPanel

local ScrollCorner = Instance.new("UICorner")
ScrollCorner.CornerRadius = UDim.new(0, 10)
ScrollCorner.Parent = ScrollingTargets

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Padding = UDim.new(0, 5)
UIListLayout.Parent = ScrollingTargets

MultiBtn.MouseButton1Click:Connect(function()
    MultiPanel.Visible = true
end)

AddMoreBtn.MouseButton1Click:Connect(function()
    local text = MultiTargetBox.Text:match("^%s*(.-)%s*$")
    if text ~= "" then
        table.insert(multiTargetList, text)
        
        local rowFrame = Instance.new("Frame")
        rowFrame.Size = UDim2.new(1, -5, 0, 28)
        rowFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        rowFrame.BackgroundTransparency = 0.9
        rowFrame.BorderSizePixel = 0
        rowFrame.ZIndex = 12
        rowFrame.Parent = ScrollingTargets
        
        local rowCorner = Instance.new("UICorner")
        rowCorner.CornerRadius = UDim.new(0, 6)
        rowCorner.Parent = rowFrame
        
        local itemLabel = Instance.new("TextLabel")
        itemLabel.Size = UDim2.new(1, -35, 1, 0)
        itemLabel.Position = UDim2.new(0, 8, 0, 0)
        itemLabel.BackgroundTransparency = 1
        itemLabel.Font = Enum.Font.Gotham
        itemLabel.Text = text
        itemLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        itemLabel.TextSize = 11
        itemLabel.TextXAlignment = Enum.TextXAlignment.Left
        itemLabel.ZIndex = 13
        itemLabel.Parent = rowFrame
        
        -- ❌ Delete Button on the side
        local deleteBtn = Instance.new("TextButton")
        deleteBtn.Size = UDim2.new(0, 26, 0, 22)
        deleteBtn.Position = UDim2.new(1, -28, 0.5, -11)
        deleteBtn.BackgroundColor3 = Color3.fromRGB(239, 68, 68)
        deleteBtn.BackgroundTransparency = 0.2
        deleteBtn.Font = Enum.Font.GothamBold
        deleteBtn.Text = "❌"
        deleteBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        deleteBtn.TextSize = 10
        deleteBtn.ZIndex = 13
        deleteBtn.Parent = rowFrame
        
        local deleteCorner = Instance.new("UICorner")
        deleteCorner.CornerRadius = UDim.new(0, 4)
        deleteCorner.Parent = deleteBtn
        
        deleteBtn.MouseButton1Click:Connect(function()
            for i, v in ipairs(multiTargetList) do
                if v == text then
                    table.remove(multiTargetList, i)
                    break
                end
            end
            rowFrame:Destroy()
            ScrollingTargets.CanvasSize = UDim2.new(0, 0, 0, UIListLayout.AbsoluteContentSize.Y + 10)
        end)
        
        ScrollingTargets.CanvasSize = UDim2.new(0, 0, 0, UIListLayout.AbsoluteContentSize.Y + 10)
        MultiTargetBox.Text = ""
    end
end)

SaveCloseBtn.MouseButton1Click:Connect(function()
    MultiPanel.Visible = false
end)

----------------------------------------------------------------
-- 5. START / STOP BUTTON & FOOTER
----------------------------------------------------------------
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0, 400, 0, 45)
ToggleBtn.Position = UDim2.new(0, 20, 0, 260)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(34, 197, 94)
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.Text = "▶ START CYBER SPAM"
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.TextSize = 14
ToggleBtn.ZIndex = 3
ToggleBtn.Parent = MainFrame

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(0, 12)
ToggleCorner.Parent = ToggleBtn

-- Footer Status
local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(0, 180, 0, 22)
StatusLabel.Position = UDim2.new(0, 20, 0, 325)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Font = Enum.Font.GothamSemibold
StatusLabel.Text = "💤 SYSTEM READY"
StatusLabel.TextColor3 = Color3.fromRGB(180, 180, 190)
StatusLabel.TextSize = 11
StatusLabel.TextXAlignment = Enum.TextXAlignment.Left
StatusLabel.ZIndex = 3
StatusLabel.Parent = MainFrame

local PoweredLabel = Instance.new("TextLabel")
PoweredLabel.Size = UDim2.new(0, 200, 0, 22)
PoweredLabel.Position = UDim2.new(1, -220, 0, 325)
PoweredLabel.BackgroundTransparency = 1
PoweredLabel.Font = Enum.Font.GothamBold
PoweredLabel.Text = "MADE BY AYANUU ⚡"
PoweredLabel.TextColor3 = Color3.fromRGB(180, 200, 255)
PoweredLabel.TextSize = 11
PoweredLabel.TextXAlignment = Enum.TextXAlignment.Right
PoweredLabel.ZIndex = 3
PoweredLabel.Parent = MainFrame

----------------------------------------------------------------
-- 6. iOS GLASS BUBBLE SPINNING & DRAGGABLE FLOATING BUTTON
----------------------------------------------------------------
local OpenBtn = Instance.new("ImageButton")
OpenBtn.Size = UDim2.new(0, 52, 0, 52)
OpenBtn.Position = UDim2.new(0, 20, 0.5, -26)
OpenBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
OpenBtn.BackgroundTransparency = 0.3 -- iOS Glass Bubble Effect
OpenBtn.BorderSizePixel = 0
OpenBtn.Image = "rbxassetid://94710294944947"
OpenBtn.Visible = false
OpenBtn.ZIndex = 5
OpenBtn.Parent = ScreenGui

-- iOS Circular Bubble Shape
local OpenBtnCorner = Instance.new("UICorner")
OpenBtnCorner.CornerRadius = UDim.new(1, 0)
OpenBtnCorner.Parent = OpenBtn

-- Glass Stroke Border for Floating Button
local OpenBtnStroke = Instance.new("UIStroke")
OpenBtnStroke.Color = Color3.fromRGB(255, 255, 255)
OpenBtnStroke.Transparency = 0.5
OpenBtnStroke.Thickness = 1.5
OpenBtnStroke.Parent = OpenBtn

-- Spin effect
task.spawn(function()
    local rotation = 0
    while task.wait(0.03) do
        rotation = (rotation + 4) % 360
        OpenBtn.Rotation = rotation
    end
end)

-- Draggable logic
local dragging = false
local dragInput, dragStart, startPos

local function updatePos(input)
    local delta = input.Position - dragStart
    OpenBtn.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

OpenBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = OpenBtn.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

OpenBtn.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        updatePos(input)
    end
end)

MinimizeBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
    OpenBtn.Visible = true
end)

OpenBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = true
    OpenBtn.Visible = false
end)

----------------------------------------------------------------
-- 7. ROBUST CHAT SENDER & SPAMMER LOGIC
----------------------------------------------------------------
local function send(msg)
    local success = false
    pcall(function()
        local textChannel = TextChatService and TextChatService:FindFirstChild("TextChannels") and TextChatService.TextChannels:FindFirstChild("RBXGeneral")
        if textChannel then
            textChannel:SendAsync(msg)
            success = true
        end
    end)
    
    if not success then
        pcall(function()
            local chatEvent = ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents")
            if chatEvent and chatEvent:FindFirstChild("SayMessageRequest") then
                chatEvent.SayMessageRequest:FireServer(msg, "All")
                success = true
            end
        end)
    end
end

-- Loaded Startup Message (Only AYANUU SPAMER LOAD...)
task.spawn(function()
    task.wait(1)
    send("AYANUU SPAMER LOAD...")
end)

local function getTargetList()
    local list = {}
    for _, name in ipairs(multiTargetList) do
        table.insert(list, name)
    end
    local singleText = TargetBox.Text:match("^%s*(.-)%s*$")
    if singleText ~= "" then
        table.insert(list, singleText)
    end
    return list
end

local isSpamming = false

ToggleBtn.MouseButton1Click:Connect(function()
    isSpamming = not isSpamming
    if isSpamming then
        ToggleBtn.Text = "■ STOP CYBER SPAM"
        ToggleBtn.BackgroundColor3 = Color3.fromRGB(239, 68, 68)
        StatusLabel.Text = "🟢 SPAMMING..."
    else
        ToggleBtn.Text = "▶ START CYBER SPAM"
        ToggleBtn.BackgroundColor3 = Color3.fromRGB(34, 197, 94)
        StatusLabel.Text = "💤 READY"
    end
end)

local autoSymbolList = {"-_=", "_", "+_+", "~", "!_!"}

local messages = {
    "TMK MARE⚡ GODZILA POWER SONIC BEEM UNLEASHED 100% MAXIMUM DESTRUCTION OVERLOAD 🔥💥",
    "TMX MEH 🦍 SUPER ULTRA BRAZIL TIGER GORILLA PUNCH COMING THROUGH WITH UNSTOPPABLE JUNGLE FURY RAGE 🐯🌪️",
    "TMK MARE 🌊 SUPER MEGA POWER WAVE TSUNAMI BLAST ACTIVATED ACROSS THE ENTIRE SERVER DIMENSION 💨🚀",
    "TMX MEH 🐅 ULTIMATE BEAST MODE ACTIVATED: GODZILA ROAR COMBINED WITH TIGER SPEED AND GORILLA SMASH 🦖🔥",
    "TMK MARE⚡ ULTIMATE SONIC BEEM DESTRUCTION RAY BURNING DOWN EVERYTHING IN SIGHT 💥⚡",
    "TMX MEH 🦍 BRAZIL TIGER HYPER DRIFT KICK MEETS GORILLA EARTHQUAKE SMASH COMBO OF DOOM 🌍💪",
    "TMK MARE 🌊 MEGA POWER WAVE IS OVERWHELMING THE ENTIRE SERVER WITH TIDAL WAVE TSUNAMI ENERGY ⚡🌊",
    "TMX MEH 🦖 WARNING: GODZILA POWER IS COMPLETELY UNSTOPPABLE IN THE CHAT ROOM RIGHT NOW 👑📢",
    "TMK MARE 🦍 GORILLA PUNCH EARTHQUAKE SHAKE CAUSING MASSIVE DAMAGE EVERYWHERE 🌍📉💥",
    "TMX MEH ⚡ SONIC BEEM CHARGING UP TO MAXIMUM OVERDRIVE POWER LEVEL INFINITE LIGHTNING SPEED 🔋♾️"
}

task.spawn(function()
    local targetIndex = 1
    local symbolIndex = 1
    while true do
        if isSpamming then
            local targets = getTargetList()
            local delayTime = tonumber(SpeedBox.Text) or 1
            
            local currentSymbol = SymbolBox.Text
            if autoSymbolsActive then
                currentSymbol = autoSymbolList[symbolIndex]
                symbolIndex = (symbolIndex % #autoSymbolList) + 1
            end
            
            for i, msg in ipairs(messages) do
                if not isSpamming then break end
                
                targets = getTargetList()
                local taggedTarget = ""
                if #targets > 0 then
                    if targetIndex > #targets then targetIndex = 1 end
                    taggedTarget = "[" .. targets[targetIndex] .. "]"
                    targetIndex = targetIndex + 1
                end
                
                if autoSymbolsActive then
                    currentSymbol = autoSymbolList[symbolIndex]
                    symbolIndex = (symbolIndex % #autoSymbolList) + 1
                end
                
                -- Reduced multiplier (15) so symbols stay compact and balanced in chat
                local line = string.rep(currentSymbol ~= "" and currentSymbol or "-_-", 15)
                local finalMsg = line .. " " .. taggedTarget .. " " .. msg
                
                send(finalMsg)
                task.wait(delayTime)
            end
        else
            task.wait(0.5)
        end
    end
end)
