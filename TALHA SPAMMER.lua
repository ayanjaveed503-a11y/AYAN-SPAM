-- Universal Executor Compatibility & Services Check
local CoreGui = game:FindFirstChild("CoreGui") or game:GetService("CoreGui")
local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TextChatService = game:GetService("TextChatService")

-- Safe Parent determination for different executors (Delta, Codex, Hydrogen, etc.)
local guiParent = CoreGui
local successParent, err = pcall(function()
    if gethui then
        guiParent = gethui()
    end
end)

-- Cleanup old GUI if exists
if guiParent:FindFirstChild("TalhaSpammer") then
    guiParent.TalhaSpammer:Destroy()
end

-- ScreenGui Setup
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "TalhaSpammer"
ScreenGui.Parent = guiParent
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.IgnoreGuiInset = true

----------------------------------------------------------------
-- 1. MAIN DARK & GOLD GUI WINDOW (Draggable)
----------------------------------------------------------------
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 420, 0, 360)
MainFrame.Position = UDim2.new(0.5, -210, 0.5, -180)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.ZIndex = 2
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(255, 215, 0) -- Gold Border
MainStroke.Thickness = 2
MainStroke.Parent = MainFrame

-- Full GUI Background Image
local FullBgImage = Instance.new("ImageLabel")
FullBgImage.Size = UDim2.new(1, 0, 1, 0)
FullBgImage.Position = UDim2.new(0, 0, 0, 0)
FullBgImage.BackgroundTransparency = 1
FullBgImage.Image = "rbxassetid://120590268246001"
FullBgImage.ImageTransparency = 0.25
FullBgImage.ZIndex = 1
FullBgImage.Parent = MainFrame

local FullBgCorner = Instance.new("UICorner")
FullBgCorner.CornerRadius = UDim.new(0, 10)
FullBgCorner.Parent = FullBgImage

-- Top Bar Title
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, 0, 0, 45)
TitleLabel.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.Text = "TALHA SPAMMER 👑⚡"
TitleLabel.TextColor3 = Color3.fromRGB(255, 215, 0)
TitleLabel.TextSize = 16
TitleLabel.ZIndex = 3
TitleLabel.Parent = MainFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 10)
TitleCorner.Parent = TitleLabel

-- Minimize Button (-)
local MinimizeBtn = Instance.new("TextButton")
MinimizeBtn.Size = UDim2.new(0, 30, 0, 30)
MinimizeBtn.Position = UDim2.new(1, -35, 0, 7)
MinimizeBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
MinimizeBtn.Font = Enum.Font.GothamBold
MinimizeBtn.Text = "—"
MinimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeBtn.TextSize = 14
MinimizeBtn.ZIndex = 4
MinimizeBtn.Parent = MainFrame

local MinimizeEmojiCorner = Instance.new("UICorner")
MinimizeEmojiCorner.CornerRadius = UDim.new(0, 6)
MinimizeEmojiCorner.Parent = MinimizeBtn

----------------------------------------------------------------
-- 2. 2x2 INPUT FIELDS GRID
----------------------------------------------------------------

-- TARGET Box
local TargetLabel = Instance.new("TextLabel")
TargetLabel.Size = UDim2.new(0, 180, 0, 15)
TargetLabel.Position = UDim2.new(0, 20, 0, 60)
TargetLabel.BackgroundTransparency = 1
TargetLabel.Font = Enum.Font.GothamBold
TargetLabel.Text = "🎯 TARGET"
TargetLabel.TextColor3 = Color3.fromRGB(220, 220, 220)
TargetLabel.TextSize = 11
TargetLabel.TextXAlignment = Enum.TextXAlignment.Left
TargetLabel.ZIndex = 3
TargetLabel.Parent = MainFrame

local TargetBox = Instance.new("TextBox")
TargetBox.Size = UDim2.new(0, 185, 0, 35)
TargetBox.Position = UDim2.new(0, 20, 0, 80)
TargetBox.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
TargetBox.BorderSizePixel = 0
TargetBox.Font = Enum.Font.Gotham
TargetBox.PlaceholderText = "Single target..."
TargetBox.Text = ""
TargetBox.TextColor3 = Color3.fromRGB(255, 255, 255)
TargetBox.TextSize = 12
TargetBox.ZIndex = 3
TargetBox.Parent = MainFrame

local TargetCorner = Instance.new("UICorner")
TargetCorner.CornerRadius = UDim.new(0, 6)
TargetCorner.Parent = TargetBox

-- SYMBOL Box
local SymbolLabel = Instance.new("TextLabel")
SymbolLabel.Size = UDim2.new(0, 180, 0, 15)
SymbolLabel.Position = UDim2.new(0, 215, 0, 60)
SymbolLabel.BackgroundTransparency = 1
SymbolLabel.Font = Enum.Font.GothamBold
SymbolLabel.Text = "✏️ SYMBOL"
SymbolLabel.TextColor3 = Color3.fromRGB(220, 220, 220)
SymbolLabel.TextSize = 11
SymbolLabel.TextXAlignment = Enum.TextXAlignment.Left
SymbolLabel.ZIndex = 3
SymbolLabel.Parent = MainFrame

local SymbolBox = Instance.new("TextBox")
SymbolBox.Size = UDim2.new(0, 185, 0, 35)
SymbolBox.Position = UDim2.new(0, 215, 0, 80)
SymbolBox.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
SymbolBox.BorderSizePixel = 0
SymbolBox.Font = Enum.Font.Gotham
SymbolBox.PlaceholderText = "@"
SymbolBox.Text = "@"
SymbolBox.TextColor3 = Color3.fromRGB(255, 255, 255)
SymbolBox.TextSize = 12
SymbolBox.ZIndex = 3
SymbolBox.Parent = MainFrame

local SymbolCorner = Instance.new("UICorner")
SymbolCorner.CornerRadius = UDim.new(0, 6)
SymbolCorner.Parent = SymbolBox

-- COUNT Box
local CountLabel = Instance.new("TextLabel")
CountLabel.Size = UDim2.new(0, 180, 0, 15)
CountLabel.Position = UDim2.new(0, 20, 0, 130)
CountLabel.BackgroundTransparency = 1
CountLabel.Font = Enum.Font.GothamBold
CountLabel.Text = "🔢 COUNT"
CountLabel.TextColor3 = Color3.fromRGB(220, 220, 220)
CountLabel.TextSize = 11
CountLabel.TextXAlignment = Enum.TextXAlignment.Left
CountLabel.ZIndex = 3
CountLabel.Parent = MainFrame

local CountBox = Instance.new("TextBox")
CountBox.Size = UDim2.new(0, 185, 0, 35)
CountBox.Position = UDim2.new(0, 20, 0, 150)
CountBox.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
CountBox.BorderSizePixel = 0
CountBox.Font = Enum.Font.Gotham
CountBox.Text = "140"
CountBox.TextColor3 = Color3.fromRGB(255, 255, 255)
CountBox.TextSize = 12
CountBox.ZIndex = 3
CountBox.Parent = MainFrame

local CountCorner = Instance.new("UICorner")
CountCorner.CornerRadius = UDim.new(0, 6)
CountCorner.Parent = CountBox

-- SPEED Box
local SpeedLabel = Instance.new("TextLabel")
SpeedLabel.Size = UDim2.new(0, 180, 0, 15)
SpeedLabel.Position = UDim2.new(0, 215, 0, 130)
SpeedLabel.BackgroundTransparency = 1
SpeedLabel.Font = Enum.Font.GothamBold
SpeedLabel.Text = "⏱️ SPEED (Delay)"
SpeedLabel.TextColor3 = Color3.fromRGB(220, 220, 220)
SpeedLabel.TextSize = 11
SpeedLabel.TextXAlignment = Enum.TextXAlignment.Left
SpeedLabel.ZIndex = 3
SpeedLabel.Parent = MainFrame

local SpeedBox = Instance.new("TextBox")
SpeedBox.Size = UDim2.new(0, 185, 0, 35)
SpeedBox.Position = UDim2.new(0, 215, 0, 150)
SpeedBox.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
SpeedBox.BorderSizePixel = 0
SpeedBox.Font = Enum.Font.Gotham
SpeedBox.Text = "1"
SpeedBox.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedBox.TextSize = 12
SpeedBox.ZIndex = 3
SpeedBox.Parent = MainFrame

local SpeedCorner = Instance.new("UICorner")
SpeedCorner.CornerRadius = UDim.new(0, 6)
SpeedCorner.Parent = SpeedBox

----------------------------------------------------------------
-- 3. MIDDLE CONTROL BUTTONS (MULTI & AUTO SYMBOL)
----------------------------------------------------------------

-- MULTI Button (Opens Unlimited Targets Panel)
local MultiBtn = Instance.new("TextButton")
MultiBtn.Size = UDim2.new(0, 185, 0, 38)
MultiBtn.Position = UDim2.new(0, 20, 0, 200)
MultiBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
MultiBtn.Font = Enum.Font.GothamBold
MultiBtn.Text = "🎯 MULTI TARGETS"
MultiBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MultiBtn.TextSize = 12
MultiBtn.ZIndex = 3
MultiBtn.Parent = MainFrame

local MultiCorner = Instance.new("UICorner")
MultiCorner.CornerRadius = UDim.new(0, 6)
MultiCorner.Parent = MultiBtn

-- AUTO SYMBOL Toggle Button
local AutoSymbolBtn = Instance.new("TextButton")
AutoSymbolBtn.Size = UDim2.new(0, 185, 0, 38)
AutoSymbolBtn.Position = UDim2.new(0, 215, 0, 200)
AutoSymbolBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
AutoSymbolBtn.Font = Enum.Font.GothamBold
AutoSymbolBtn.Text = "⚡ AUTO SYMBOL: OFF"
AutoSymbolBtn.TextColor3 = Color3.fromRGB(239, 68, 68)
AutoSymbolBtn.TextSize = 12
AutoSymbolBtn.ZIndex = 3
AutoSymbolBtn.Parent = MainFrame

local AutoSymbolCorner = Instance.new("UICorner")
AutoSymbolCorner.CornerRadius = UDim.new(0, 6)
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
-- 4. UNLIMITED TARGETS POPUP PANEL (MULTI)
----------------------------------------------------------------
local MultiPanel = Instance.new("Frame")
MultiPanel.Size = UDim2.new(0, 320, 0, 220)
MultiPanel.Position = UDim2.new(0.5, -160, 0.5, -110)
MultiPanel.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MultiPanel.BorderSizePixel = 0
MultiPanel.Visible = false
MultiPanel.ZIndex = 10
MultiPanel.Parent = ScreenGui

local MultiPanelCorner = Instance.new("UICorner")
MultiPanelCorner.CornerRadius = UDim.new(0, 10)
MultiPanelCorner.Parent = MultiPanel

local MultiPanelStroke = Instance.new("UIStroke")
MultiPanelStroke.Color = Color3.fromRGB(255, 215, 0)
MultiPanelStroke.Thickness = 2
MultiPanelStroke.Parent = MultiPanel

local MultiPanelTitle = Instance.new("TextLabel")
MultiPanelTitle.Size = UDim2.new(1, 0, 0, 40)
MultiPanelTitle.BackgroundTransparency = 1
MultiPanelTitle.Font = Enum.Font.GothamBold
MultiPanelTitle.Text = "UNLIMITED TARGETS PANEL"
MultiPanelTitle.TextColor3 = Color3.fromRGB(255, 215, 0)
MultiPanelTitle.TextSize = 14
MultiPanelTitle.ZIndex = 11
MultiPanelTitle.Parent = MultiPanel

local MultiDesc = Instance.new("TextLabel")
MultiDesc.Size = UDim2.new(1, -20, 0, 30)
MultiDesc.Position = UDim2.new(0, 10, 0, 40)
MultiDesc.BackgroundTransparency = 1
MultiDesc.Font = Enum.Font.Gotham
MultiDesc.Text = "Comma (,) se alag karke jitne chahein usernames dalein:"
MultiDesc.TextColor3 = Color3.fromRGB(180, 180, 180)
MultiDesc.TextSize = 11
MultiDesc.TextWrapped = true
MultiDesc.ZIndex = 11
MultiDesc.Parent = MultiPanel

local MultiTextBox = Instance.new("TextBox")
MultiTextBox.Size = UDim2.new(1, -20, 0, 80)
MultiTextBox.Position = UDim2.new(0, 10, 0, 75)
MultiTextBox.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MultiTextBox.BorderSizePixel = 0
MultiTextBox.Font = Enum.Font.Gotham
MultiTextBox.MultiLine = true
MultiTextBox.ClearTextOnFocus = false
MultiTextBox.PlaceholderText = "User1, User2, User3, ..."
MultiTextBox.Text = ""
MultiTextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
MultiTextBox.TextSize = 12
MultiTextBox.ZIndex = 11
MultiTextBox.Parent = MultiPanel

local MultiTextCorner = Instance.new("UICorner")
MultiTextCorner.CornerRadius = UDim.new(0, 6)
MultiTextCorner.Parent = MultiTextBox

local CloseMultiBtn = Instance.new("TextButton")
CloseMultiBtn.Size = UDim2.new(1, -20, 0, 35)
CloseMultiBtn.Position = UDim2.new(0, 10, 1, -45)
CloseMultiBtn.BackgroundColor3 = Color3.fromRGB(255, 215, 0)
CloseMultiBtn.Font = Enum.Font.GothamBold
CloseMultiBtn.Text = "SAVE & CLOSE"
CloseMultiBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
CloseMultiBtn.TextSize = 13
CloseMultiBtn.ZIndex = 11
CloseMultiBtn.Parent = MultiPanel

local CloseMultiCorner = Instance.new("UICorner")
CloseMultiCorner.CornerRadius = UDim.new(0, 6)
CloseMultiCorner.Parent = CloseMultiBtn

MultiBtn.MouseButton1Click:Connect(function()
    MultiPanel.Visible = true
end)

CloseMultiBtn.MouseButton1Click:Connect(function()
    MultiPanel.Visible = false
end)

----------------------------------------------------------------
-- 5. START / STOP BUTTON & STATUS
----------------------------------------------------------------
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0, 380, 0, 42)
ToggleBtn.Position = UDim2.new(0, 20, 0, 250)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(34, 197, 94) -- Green START button
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.Text = "▶ START"
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.TextSize = 14
ToggleBtn.ZIndex = 3
ToggleBtn.Parent = MainFrame

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(0, 8)
ToggleCorner.Parent = ToggleBtn

-- Footer Info
local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(0, 200, 0, 20)
StatusLabel.Position = UDim2.new(0, 20, 0, 310)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Font = Enum.Font.GothamSemibold
StatusLabel.Text = "💤 READY"
StatusLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
StatusLabel.TextSize = 11
StatusLabel.TextXAlignment = Enum.TextXAlignment.Left
StatusLabel.ZIndex = 3
StatusLabel.Parent = MainFrame

local PoweredLabel = Instance.new("TextLabel")
PoweredLabel.Size = UDim2.new(0, 180, 0, 20)
PoweredLabel.Position = UDim2.new(1, -200, 0, 310)
PoweredLabel.BackgroundTransparency = 1
PoweredLabel.Font = Enum.Font.GothamBold
PoweredLabel.Text = "POWERED BY AYANUU ⚡"
PoweredLabel.TextColor3 = Color3.fromRGB(255, 215, 0)
PoweredLabel.TextSize = 11
PoweredLabel.TextXAlignment = Enum.TextXAlignment.Right
PoweredLabel.ZIndex = 3
PoweredLabel.Parent = MainFrame

----------------------------------------------------------------
-- 6. SPINNING & DRAGGABLE FLOATING IMAGE BUTTON
----------------------------------------------------------------
local OpenBtn = Instance.new("ImageButton")
OpenBtn.Size = UDim2.new(0, 50, 0, 50)
OpenBtn.Position = UDim2.new(0, 20, 0.5, -25)
OpenBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
OpenBtn.BorderColor3 = Color3.fromRGB(255, 215, 0)
OpenBtn.BorderSizePixel = 2
OpenBtn.Image = "rbxassetid://94710294944947"
OpenBtn.Visible = false
OpenBtn.ZIndex = 5
OpenBtn.Parent = ScreenGui

local OpenBtnCorner = Instance.new("UICorner")
OpenBtnCorner.CornerRadius = UDim.new(1, 0)
OpenBtnCorner.Parent = OpenBtn

-- Spin effect for the floating image button
task.spawn(function()
    local rotation = 0
    while task.wait(0.03) do
        rotation = (rotation + 3) % 360
        OpenBtn.Rotation = rotation
    end
end)

-- Make Floating Button Draggable (Touch & Mouse Support for All Executors)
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
-- 7. ROBUST UNIVERSAL CHAT SENDER & SPAMMER LOGIC
----------------------------------------------------------------
local function send(msg)
    local success = false
    
    -- Method 1: TextChatService (Modern Roblox Chat)
    pcall(function()
        local textChannel = TextChatService and TextChatService:FindFirstChild("TextChannels") and TextChatService.TextChannels:FindFirstChild("RBXGeneral")
        if textChannel then
            textChannel:SendAsync(msg)
            success = true
        end
    end)
    
    -- Method 2: ReplicatedStorage DefaultChatSystemChatEvents (Legacy/Mobile Chat)
    if not success then
        pcall(function()
            local chatEvent = ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents")
            if chatEvent and chatEvent:FindFirstChild("SayMessageRequest") then
                chatEvent.SayMessageRequest:FireServer(msg, "All")
                success = true
            end
        end)
    end
    
    -- Method 3: CoreGui / General ChatBar fallback for universal executors
    if not success then
        pcall(function()
            local vargs = {
                [1] = msg,
                [2] = "All"
            }
            game:GetService("ReplicatedStorage").DefaultChatSystemChatEvents.SayMessageRequest:FireServer(unpack(vargs))
        end)
    end
end

-- Loaded Message
task.spawn(function()
    task.wait(1)
    local line = string.rep("!_!", 22)
    send(line .. "[TALHA SPAMMER ACTIVATE!!! 😈 👑 TALHA ON TOP 👑]")
end)

local function getTargetList()
    local list = {}
    local multiText = MultiTextBox.Text
    if multiText ~= "" then
        for name in string.gmatch(multiText, "([^,]+)") do
            local trimmed = name:match("^%s*(.-)%s*$")
            if trimmed ~= "" then
                table.insert(list, trimmed)
            end
        end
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
        ToggleBtn.Text = "■ STOP"
        ToggleBtn.BackgroundColor3 = Color3.fromRGB(239, 68, 68)
        StatusLabel.Text = "🟢 SPAMMING..."
    else
        ToggleBtn.Text = "▶ START"
        ToggleBtn.BackgroundColor3 = Color3.fromRGB(34, 197, 94)
        StatusLabel.Text = "💤 READY"
    end
end)

local autoSymbolList = {"+", "_", "#", "$", "@", "+_+", "-_-", "#_#", "$_$"}

-- Extended & Powerful Spam Messages with TMK and TMX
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
    "TMX MEH ⚡ SONIC BEEM CHARGING UP TO MAXIMUM OVERDRIVE POWER LEVEL INFINITE LIGHTNING SPEED 🔋♾️",
    "TMK MARE 🔥 UNSTOPPABLE APOCALYPSE METEOR SHOWER CRASHING DOWN ON THE ENTIRE MAP ☄️☄️",
    "TMX MEH 🌪️ HURRICANE CATEGORY 5 TORNADO BLOWING AWAY ALL THE NOOBS IN THE SERVER 🌀💨",
    "TMK MARE 👑 KING KONG THUNDER STRIKE SHAKING THE ENTIRE FOUNDATION OF THE UNIVERSE ⚡🌍",
    "TMX MEH 🚀 HYPERSPACE WARP SPEED LASER BEAM ANNIHILATING EVERYTHING IN ZERO SECONDS 💫✨"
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
                
                local line = string.rep(currentSymbol ~= "" and currentSymbol or "@", 20)
                local finalMsg = line .. " " .. taggedTarget .. " " .. msg
                
                send(finalMsg)
                task.wait(delayTime)
            end
        else
            task.wait(0.5)
        end
    end
end)
