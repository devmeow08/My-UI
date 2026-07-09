--[[
Modern Pink UI - Roblox Executor
Features:
- Fully Draggable Window
- Tab System (Tab1 / Tab2)
- Working Button, Dropdowns, Toggle, Slider
- Auto DisplayName & Username
- Smooth animations
]]

-- Services
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")

-- ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "PinkModernUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = CoreGui

-- Colors
local Colors = {
    Main        = Color3.fromRGB(214, 120, 255),
    Light       = Color3.fromRGB(230, 160, 255),
    Darker      = Color3.fromRGB(194, 95, 240),
    Text        = Color3.new(1, 1, 1),
    ToggleOn    = Color3.fromRGB(0, 200, 80),
    ToggleOff   = Color3.fromRGB(120, 60, 150),
    SliderBg    = Color3.new(1, 1, 1), -- White background line
    SliderFill  = Color3.fromRGB(80, 180, 255), -- Blue filled line
    Profile     = Color3.fromRGB(0, 75, 180),
    Hover       = Color3.fromRGB(205, 105, 250)
}

-- Icons
local Icons = {
    User    = "rbxassetid://10709769732",
    Down    = "rbxassetid://10709790948",
    Refresh = "rbxassetid://10709812311",
    Plus    = "rbxassetid://10709752825",
    Up      = "rbxassetid://10709768939"
}

-- ==================== MAIN WINDOW ====================
local MainWindow = Instance.new("Frame")
MainWindow.Size = UDim2.new(0, 720, 0, 450)
MainWindow.Position = UDim2.new(0.5, -360, 0.5, -225)
MainWindow.BackgroundColor3 = Colors.Main
MainWindow.BorderSizePixel = 0
MainWindow.ClipsDescendants = true
MainWindow.Parent = ScreenGui

local WindowCorner = Instance.new("UICorner")
WindowCorner.CornerRadius = UDim.new(0, 12)
WindowCorner.Parent = MainWindow

-- Drag Bar
local DragBar = Instance.new("Frame")
DragBar.Size = UDim2.new(1, 0, 0, 50)
DragBar.BackgroundTransparency = 1
DragBar.BorderSizePixel = 0
DragBar.Parent = MainWindow

-- Title Section
local UserIcon = Instance.new("ImageLabel")
UserIcon.Size = UDim2.new(0, 18, 0, 18)
UserIcon.Position = UDim2.new(0, 20, 0.5, -9)
UserIcon.BackgroundTransparency = 1
UserIcon.Image = Icons.User
UserIcon.ImageColor3 = Colors.Text
UserIcon.Parent = DragBar

local TitleText = Instance.new("TextLabel")
TitleText.Size = UDim2.new(0, 50, 1, 0)
TitleText.Position = UDim2.new(0, 45, 0, 0)
TitleText.BackgroundTransparency = 1
TitleText.Text = "Title"
TitleText.Font = Enum.Font.GothamBold
TitleText.TextColor3 = Colors.Text
TitleText.TextSize = 18
TitleText.TextXAlignment = Enum.TextXAlignment.Left
TitleText.Parent = DragBar

local LinkText = Instance.new("TextLabel")
LinkText.Size = UDim2.new(0, 40, 1, 0)
LinkText.Position = UDim2.new(0, 100, 0, 0)
LinkText.BackgroundTransparency = 1
LinkText.Text = "link"
LinkText.Font = Enum.Font.Gotham
LinkText.TextColor3 = Colors.Text
LinkText.TextTransparency = 0.7
LinkText.TextSize = 14
LinkText.Parent = DragBar

local PremiumText = Instance.new("TextLabel")
PremiumText.Size = UDim2.new(0, 70, 1, 0)
PremiumText.Position = UDim2.new(0, 220, 0, 0)
PremiumText.BackgroundTransparency = 1
PremiumText.Text = "Premium"
PremiumText.Font = Enum.Font.GothamBold
PremiumText.TextColor3 = Colors.Text
PremiumText.TextSize = 16
PremiumText.Parent = DragBar

-- Top Buttons
local RefreshBtn = Instance.new("ImageButton")
RefreshBtn.Size = UDim2.new(0, 20, 0, 20)
RefreshBtn.Position = UDim2.new(1, -60, 0.5, -10)
RefreshBtn.BackgroundTransparency = 1
RefreshBtn.Image = Icons.Refresh
RefreshBtn.ImageColor3 = Colors.Text
RefreshBtn.Parent = DragBar

local AddBtn = Instance.new("ImageButton")
AddBtn.Size = UDim2.new(0, 20, 0, 20)
AddBtn.Position = UDim2.new(1, -30, 0.5, -10)
AddBtn.BackgroundTransparency = 1
AddBtn.Image = Icons.Plus
AddBtn.ImageColor3 = Colors.Text
AddBtn.Parent = DragBar

-- ==================== LEFT PANEL ====================
local LeftPanel = Instance.new("Frame")
LeftPanel.Size = UDim2.new(0.33, -10, 1, -60)
LeftPanel.Position = UDim2.new(0, 10, 0, 55)
LeftPanel.BackgroundColor3 = Colors.Light
LeftPanel.BorderSizePixel = 0
LeftPanel.Parent = MainWindow

local LeftCorner = Instance.new("UICorner")
LeftCorner.CornerRadius = UDim.new(0, 8)
LeftCorner.Parent = LeftPanel

-- Search Bar
local SearchBar = Instance.new("TextBox")
SearchBar.Size = UDim2.new(0.9, 0, 0, 36)
SearchBar.Position = UDim2.new(0.05, 0, 0, 15)
SearchBar.BackgroundColor3 = Colors.Darker
SearchBar.BorderSizePixel = 0
SearchBar.PlaceholderText = "Search bar"
SearchBar.Font = Enum.Font.Gotham
SearchBar.TextColor3 = Colors.Text
SearchBar.PlaceholderColor3 = Color3.new(1,1,1, 0.6)
SearchBar.TextSize = 14
SearchBar.ClearTextOnFocus = false
SearchBar.Parent = LeftPanel

local SearchCorner = Instance.new("UICorner")
SearchCorner.CornerRadius = UDim.new(0, 6)
SearchCorner.Parent = SearchBar

-- Tabs
local Tab1 = Instance.new("TextButton")
Tab1.Size = UDim2.new(0.9, 0, 0, 36)
Tab1.Position = UDim2.new(0.05, 0, 0, 60)
Tab1.BackgroundColor3 = Colors.Darker
Tab1.BorderSizePixel = 0
Tab1.Text = "tab1"
Tab1.Font = Enum.Font.Gotham
Tab1.TextColor3 = Colors.Text
Tab1.TextSize = 14
Tab1.AutoButtonColor = false
Tab1.Parent = LeftPanel

local Tab1Corner = Instance.new("UICorner")
Tab1Corner.CornerRadius = UDim.new(0, 6)
Tab1Corner.Parent = Tab1

local Tab2 = Instance.new("TextButton")
Tab2.Size = UDim2.new(0.9, 0, 0, 36)
Tab2.Position = UDim2.new(0.05, 0, 0, 105)
Tab2.BackgroundColor3 = Colors.Darker
Tab2.BorderSizePixel = 0
Tab2.Text = "tab2"
Tab2.Font = Enum.Font.Gotham
Tab2.TextColor3 = Colors.Text
Tab2.TextSize = 14
Tab2.AutoButtonColor = false
Tab2.Parent = LeftPanel

local Tab2Corner = Instance.new("UICorner")
Tab2Corner.CornerRadius = UDim.new(0, 6)
Tab2Corner.Parent = Tab2

-- Profile Box
local ProfileBox = Instance.new("Frame")
ProfileBox.Size = UDim2.new(0.9, 0, 0, 50)
ProfileBox.Position = UDim2.new(0.05, 0, 1, -60)
ProfileBox.BackgroundColor3 = Colors.Profile
ProfileBox.BorderSizePixel = 0
ProfileBox.Parent = LeftPanel

local ProfileCorner = Instance.new("UICorner")
ProfileCorner.CornerRadius = UDim.new(0, 8)
ProfileCorner.Parent = ProfileBox

local ProfileIcon = Instance.new("ImageLabel")
ProfileIcon.Size = UDim2.new(0, 30, 0, 30)
ProfileIcon.Position = UDim2.new(0, 10, 0.5, -15)
ProfileIcon.BackgroundColor3 = Colors.Light
ProfileIcon.Image = Icons.User
ProfileIcon.ImageColor3 = Colors.Text
ProfileIcon.Parent = ProfileBox

local IconCorner = Instance.new("UICorner")
IconCorner.CornerRadius = UDim.new(1, 0)
IconCorner.Parent = ProfileIcon

local DisplayName = Instance.new("TextLabel")
DisplayName.Size = UDim2.new(1, -50, 0.5, 0)
DisplayName.Position = UDim2.new(0, 45, 0, 6)
DisplayName.BackgroundTransparency = 1
DisplayName.Text = Players.LocalPlayer.DisplayName
DisplayName.Font = Enum.Font.GothamBold
DisplayName.TextColor3 = Colors.Text
DisplayName.TextSize = 14
DisplayName.TextXAlignment = Enum.TextXAlignment.Left
DisplayName.Parent = ProfileBox

local Username = Instance.new("TextLabel")
Username.Size = UDim2.new(1, -50, 0.5, 0)
Username.Position = UDim2.new(0, 45, 0, 24)
Username.BackgroundTransparency = 1
Username.Text = "@" .. Players.LocalPlayer.Name
Username.Font = Enum.Font.Gotham
Username.TextColor3 = Colors.Text
Username.TextTransparency = 0.8
Username.TextSize = 12
Username.TextXAlignment = Enum.TextXAlignment.Left
Username.Parent = ProfileBox

-- ==================== RIGHT PANEL / TAB CONTENT ====================
local RightPanel = Instance.new("Frame")
RightPanel.Size = UDim2.new(0.65, -10, 1, -60)
RightPanel.Position = UDim2.new(0.35, 10, 0, 55)
RightPanel.BackgroundColor3 = Colors.Light
RightPanel.BorderSizePixel = 0
RightPanel.Parent = MainWindow

local RightCorner = Instance.new("UICorner")
RightCorner.CornerRadius = UDim.new(0, 8)
RightCorner.Parent = RightPanel

local TabContentContainer = Instance.new("Frame")
TabContentContainer.Size = UDim2.new(1, -20, 1, -20)
TabContentContainer.Position = UDim2.new(0, 10, 0, 10)
TabContentContainer.BackgroundTransparency = 1
TabContentContainer.Parent = RightPanel

-- --- TAB 1 CONTENT ---
local Tab1Content = Instance.new("Frame")
Tab1Content.Size = UDim2.new(1, 0, 1, 0)
Tab1Content.BackgroundTransparency = 1
Tab1Content.Visible = true
Tab1Content.Parent = TabContentContainer

-- Main Button
local MainButton = Instance.new("TextButton")
MainButton.Size = UDim2.new(1, 0, 0, 36)
MainButton.Position = UDim2.new(0, 0, 0, 0)
MainButton.BackgroundColor3 = Colors.Darker
MainButton.BorderSizePixel = 0
MainButton.Text = "Button"
MainButton.Font = Enum.Font.Gotham
MainButton.TextColor3 = Colors.Text
MainButton.TextSize = 14
MainButton.AutoButtonColor = false
MainButton.Parent = Tab1Content

local MainBtnCorner = Instance.new("UICorner")
MainBtnCorner.CornerRadius = UDim.new(0, 6)
MainBtnCorner.Parent = MainButton

MainButton.MouseEnter:Connect(function() TweenService:Create(MainButton, TweenInfo.new(0.15), {BackgroundColor3 = Colors.Hover}):Play() end)
MainButton.MouseLeave:Connect(function() TweenService:Create(MainButton, TweenInfo.new(0.15), {BackgroundColor3 = Colors.Darker}):Play() end)
MainButton.MouseButton1Click:Connect(function() print("✅ Main Button Clicked") end)

-- Dropdown Helper
local function CreateDropOption(parent, text, yPos, callback)
    local opt = Instance.new("TextButton")
    opt.Size = UDim2.new(1, -10, 0, 32)
    opt.Position = UDim2.new(0, 5, 0, yPos)
    opt.BackgroundColor3 = Colors.Light
    opt.BorderSizePixel = 0
    opt.Text = text
    opt.Font = Enum.Font.Gotham
    opt.TextColor3 = Colors.Text
    opt.TextSize = 14
    opt.AutoButtonColor = false
    opt.Parent = parent

    opt.MouseEnter:Connect(function() opt.BackgroundColor3 = Colors.Hover end)
    opt.MouseLeave:Connect(function() opt.BackgroundColor3 = Colors.Light end)
    opt.MouseButton1Click:Connect(function() callback() end)
end

-- Dropdown 1
local Dropdown1 = Instance.new("Frame")
Dropdown1.Size = UDim2.new(1, 0, 0, 36)
Dropdown1.Position = UDim2.new(0, 0, 0, 50)
Dropdown1.BackgroundColor3 = Colors.Darker
Dropdown1.BackgroundTransparency = 0.4
Dropdown1.BorderSizePixel = 0
Dropdown1.Parent = Tab1Content

local Drop1Corner = Instance.new("UICorner")
Drop1Corner.CornerRadius = UDim.new(0, 6)
Drop1Corner.Parent = Dropdown1

local Drop1Btn = Instance.new("TextButton")
Drop1Btn.Size = UDim2.new(1, 0, 1, 0)
Drop1Btn.BackgroundTransparency = 1
Drop1Btn.Text = ""
Drop1Btn.Parent = Dropdown1

local Drop1Text = Instance.new("TextLabel")
Drop1Text.Size = UDim2.new(1, -30, 1, 0)
Drop1Text.Position = UDim2.new(0, 12, 0, 0)
Drop1Text.BackgroundTransparency = 1
Drop1Text.Text = "in this dropdown use transparent bg"
Drop1Text.Font = Enum.Font.Gotham
Drop1Text.TextColor3 = Colors.Text
Drop1Text.TextSize = 14
Drop1Text.TextXAlignment = Enum.TextXAlignment.Left
Drop1Text.Parent = Dropdown1

local Drop1Arrow = Instance.new("ImageLabel")
Drop1Arrow.Size = UDim2.new(0, 16, 0, 16)
Drop1Arrow.Position = UDim2.new(1, -22, 0.5, -8)
Drop1Arrow.BackgroundTransparency = 1
Drop1Arrow.Image = Icons.Down
Drop1Arrow.ImageColor3 = Colors.Text
Drop1Arrow.Parent = Dropdown1

local Drop1Options = Instance.new("Frame")
Drop1Options.Size = UDim2.new(1, 0, 0, 108)
Drop1Options.Position = UDim2.new(0, 0, 0, 40)
Drop1Options.BackgroundColor3 = Colors.Darker
Drop1Options.BorderSizePixel = 0
Drop1Options.Visible = false
Drop1Options.ZIndex = 10
Drop1Options.Parent = Tab1Content

local Drop1OptCorner = Instance.new("UICorner")
Drop1OptCorner.CornerRadius = UDim.new(0, 6)
Drop1OptCorner.Parent = Drop1Options

CreateDropOption(Drop1Options, "Option 1", 5, function() Drop1Text.Text = "Option 1"; Drop1Options.Visible = false; print("✅ Selected Option 1") end)
CreateDropOption(Drop1Options, "Option 2", 39, function() Drop1Text.Text = "Option 2"; Drop1Options.Visible = false; print("✅ Selected Option 2") end)
CreateDropOption(Drop1Options, "Option 3", 73, function() Drop1Text.Text = "Option 3"; Drop1Options.Visible = false; print("✅ Selected Option 3") end)

Drop1Btn.MouseButton1Click:Connect(function()
    Drop1Options.Visible = not Drop1Options.Visible
    TweenService:Create(Drop1Arrow, TweenInfo.new(0.2), {Rotation = Drop1Options.Visible and 180 or 0}):Play()
end)

-- Dropdown 2
local Dropdown2 = Instance.new("Frame")
Dropdown2.Size = UDim2.new(1, 0, 0, 36)
Dropdown2.Position = UDim2.new(0, 0, 0, 100)
Dropdown2.BackgroundColor3 = Colors.Darker
Dropdown2.BorderSizePixel = 0
Dropdown2.Parent = Tab1Content

local Drop2Corner = Instance.new("UICorner")
Drop2Corner.CornerRadius = UDim.new(0, 6)
Drop2Corner.Parent = Dropdown2

local Drop2Btn = Instance.new("TextButton")
Drop2Btn.Size = UDim2.new(1, 0, 1, 0)
Drop2Btn.BackgroundTransparency = 1
Drop2Btn.Text = ""
Drop2Btn.Parent = Dropdown2

local Drop2Text = Instance.new("TextLabel")
Drop2Text.Size = UDim2.new(0, 110, 1, 0)
Drop2Text.Position = UDim2.new(0, 12, 0, 0)
Drop2Text.BackgroundTransparency = 1
Drop2Text.Text = "other dropdown"
Drop2Text.Font = Enum.Font.Gotham
Drop2Text.TextColor3 = Colors.Text
Drop2Text.TextSize = 14
Drop2Text.TextXAlignment = Enum.TextXAlignment.Left
Drop2Text.Parent = Dropdown2

local Drop2Box = Instance.new("Frame")
Drop2Box.Size = UDim2.new(0, 120, 0, 22)
Drop2Box.Position = UDim2.new(1, -135, 0.5, -11)
Drop2Box.BackgroundColor3 = Colors.Main
Drop2Box.BackgroundTransparency = 0.5
Drop2Box.BorderSizePixel = 0
Drop2Box.Parent = Dropdown2

local Drop2BoxCorner = Instance.new("UICorner")
Drop2BoxCorner.CornerRadius = UDim.new(0, 4)
Drop2BoxCorner.Parent = Drop2Box

local Drop2Arrow = Instance.new("ImageLabel")
Drop2Arrow.Size = UDim2.new(0, 16, 0, 16)
Drop2Arrow.Position = UDim2.new(1, -22, 0.5, -8)
Drop2Arrow.BackgroundTransparency = 1
Drop2Arrow.Image = Icons.Down
Drop2Arrow.ImageColor3 = Colors.Text
Drop2Arrow.Parent = Dropdown2

local Drop2Options = Instance.new("Frame")
Drop2Options.Size = UDim2.new(1, 0, 0, 76)
Drop2Options.Position = UDim2.new(0, 0, 0, 40)
Drop2Options.BackgroundColor3 = Colors.Darker
Drop2Options.BorderSizePixel = 0
Drop2Options.Visible = false
Drop2Options.ZIndex = 10
Drop2Options.Parent = Tab1Content

local Drop2OptCorner = Instance.new("UICorner")
Drop2OptCorner.CornerRadius = UDim.new(0, 6)
Drop2OptCorner.Parent = Drop2Options

CreateDropOption(Drop2Options, "Choice A", 5, function() Drop2Text.Text = "Choice A"; Drop2Options.Visible = false; print("✅ Selected Choice A") end)
CreateDropOption(Drop2Options, "Choice B", 39, function() Drop2Text.Text = "Choice B"; Drop2Options.Visible = false; print("✅ Selected Choice B") end)

Drop2Btn.MouseButton1Click:Connect(function()
    Drop2Options.Visible = not Drop2Options.Visible
    TweenService:Create(Drop2Arrow, TweenInfo.new(0.2), {Rotation = Drop2Options.Visible and 180 or 0}):Play()
end)

-- Toggle
local ToggleContainer = Instance.new("Frame")
ToggleContainer.Size = UDim2.new(1, 0, 0, 36)
ToggleContainer.Position = UDim2.new(0, 0, 0, 150)
ToggleContainer.BackgroundColor3 = Colors.Darker
ToggleContainer.BorderSizePixel = 0
ToggleContainer.Parent = Tab1Content

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(0, 6)
ToggleCorner.Parent = ToggleContainer

local ToggleLabel = Instance.new("TextLabel")
ToggleLabel.Size = UDim2.new(1, -50, 1, 0)
ToggleLabel.Position = UDim2.new(0, 12, 0, 0)
ToggleLabel.BackgroundTransparency = 1
ToggleLabel.Text = "toggled"
ToggleLabel.Font = Enum.Font.Gotham
ToggleLabel.TextColor3 = Colors.Text
ToggleLabel.TextSize = 14
ToggleLabel.TextXAlignment = Enum.TextXAlignment.Left
ToggleLabel.Parent = ToggleContainer

local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0, 38, 0, 20)
ToggleBtn.Position = UDim2.new(1, -50, 0.5, -10)
ToggleBtn.BackgroundColor3 = Colors.ToggleOn
ToggleBtn.BorderSizePixel = 0
ToggleBtn.AutoButtonColor = false
ToggleBtn.Parent = ToggleContainer

local ToggleBtnCorner = Instance.new("UICorner")
ToggleBtnCorner.CornerRadius = UDim.new(1, 0)
ToggleBtnCorner.Parent = ToggleBtn

local ToggleDot = Instance.new("Frame")
ToggleDot.Size = UDim2.new(0, 16, 0, 16)
ToggleDot.Position = UDim2.new(1, -18, 0.5, -8)
ToggleDot.BackgroundColor3 = Colors.Text
ToggleDot.BorderSizePixel = 0
ToggleDot.Parent = ToggleBtn

local DotCorner = Instance.new("UICorner")
DotCorner.CornerRadius = UDim.new(1, 0)
DotCorner.Parent = ToggleDot

local ToggleState = true
local function UpdateToggle()
    if ToggleState then
        TweenService:Create(ToggleBtn, TweenInfo.new(0.2), {BackgroundColor3 = Colors.ToggleOn}):Play()
        TweenService:Create(ToggleDot, TweenInfo.new(0.2), {Position = UDim2.new(1, -18, 0.5, -8)}):Play()
    else
        TweenService:Create(ToggleBtn, TweenInfo.new(0.2), {BackgroundColor3 = Colors.ToggleOff}):Play()
        TweenService:Create(ToggleDot, TweenInfo.new(0.2), {Position = UDim2.new(0, 2, 0.5, -8)}):Play()
    end
end
ToggleBtn.MouseButton1Click:Connect(function()
    ToggleState = not ToggleState
    UpdateToggle()
    print("✅ Toggle:", ToggleState and "ON" or "OFF")
end)

-- ✅ NEW SLIDER: Just a line style, fully working
local SliderContainer = Instance.new("Frame")
SliderContainer.Size = UDim2.new(1, 0, 0, 36)
SliderContainer.Position = UDim2.new(0, 0, 0, 200)
SliderContainer.BackgroundColor3 = Colors.Darker
SliderContainer.BorderSizePixel = 0
SliderContainer.Parent = Tab1Content

local SliderCorner = Instance.new("UICorner")
SliderCorner.CornerRadius = UDim.new(0, 6)
SliderCorner.Parent = SliderContainer

local SliderLabel = Instance.new("TextLabel")
SliderLabel.Size = UDim2.new(0, 45, 1, 0)
SliderLabel.Position = UDim2.new(0, 12, 0, 0)
SliderLabel.BackgroundTransparency = 1
SliderLabel.Text = "slider"
SliderLabel.Font = Enum.Font.Gotham
SliderLabel.TextColor3 = Colors.Text
SliderLabel.TextSize = 14
SliderLabel.TextXAlignment = Enum.TextXAlignment.Left
SliderLabel.Parent = SliderContainer

local SliderValueText = Instance.new("TextLabel")
SliderValueText.Size = UDim2.new(0, 35, 1, 0)
SliderValueText.Position = UDim2.new(0, 70, 0, 0)
SliderValueText.BackgroundTransparency = 1
SliderValueText.Text = "50%"
SliderValueText.Font = Enum.Font.Gotham
SliderValueText.TextColor3 = Colors.Text
SliderValueText.TextSize = 14
SliderValueText.Parent = SliderContainer

-- Slider: Simple thin line design
local SliderTrack = Instance.new("TextButton")
SliderTrack.Size = UDim2.new(0, 160, 0, 2) -- Only 2px height = just a line
SliderTrack.Position = UDim2.new(0, 120, 0.5, -1)
SliderTrack.BackgroundColor3 = Colors.SliderBg
SliderTrack.BackgroundTransparency = 0.35
SliderTrack.BorderSizePixel = 0
SliderTrack.AutoButtonColor = false
SliderTrack.Parent = SliderContainer

-- Filled part of the line
local SliderFill = Instance.new("Frame")
SliderFill.Size = UDim2.new(0.5, 0, 1, 0)
SliderFill.BackgroundColor3 = Colors.SliderFill
SliderFill.BorderSizePixel = 0
SliderFill.Parent = SliderTrack

-- Handle (small dot on the line)
local SliderHandle = Instance.new("Frame")
SliderHandle.Size = UDim2.new(0, 8, 0, 8)
SliderHandle.AnchorPoint = Vector2.new(0.5, 0.5)
SliderHandle.Position = UDim2.new(0.5, 0, 0.5, 0)
SliderHandle.BackgroundColor3 = Colors.SliderFill
SliderHandle.BorderSizePixel = 0
SliderHandle.ZIndex = 2
SliderHandle.Parent = SliderTrack

local HandleCorner = Instance.new("UICorner")
HandleCorner.CornerRadius = UDim.new(1, 0)
HandleCorner.Parent = SliderHandle

-- Slider logic
local SliderDragging = false
local function UpdateSlider(xPos)
    local absPos = SliderTrack.AbsolutePosition.X
    local absSize = SliderTrack.AbsoluteSize.X
    local rel = math.clamp((xPos - absPos) / absSize, 0, 1)
    SliderFill.Size = UDim2.new(rel, 0, 1, 0)
    SliderHandle.Position = UDim2.new(rel, 0, 0.5, 0)
    SliderValueText.Text = string.format("%d%%", math.floor(rel * 100))
end

-- Detect click on track or handle
local function StartDrag(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        SliderDragging = true
        UpdateSlider(input.Position.X)
    end
end

SliderTrack.InputBegan:Connect(StartDrag)
SliderHandle.InputBegan:Connect(StartDrag)

UserInputService.InputChanged:Connect(function(input)
    if SliderDragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        UpdateSlider(input.Position.X)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        SliderDragging = false
    end
end)

-- --- TAB 2 CONTENT ---
local Tab2Content = Instance.new("Frame")
Tab2Content.Size = UDim2.new(1, 0, 1, 0)
Tab2Content.BackgroundTransparency = 1
Tab2Content.Visible = false
Tab2Content.Parent = TabContentContainer

local Tab2Label = Instance.new("TextLabel")
Tab2Label.Size = UDim2.new(1, 0, 0, 30)
Tab2Label.Position = UDim2.new(0, 0, 0, 10)
Tab2Label.BackgroundTransparency = 1
Tab2Label.Text = "Tab 2 Content"
Tab2Label.Font = Enum.Font.GothamBold
Tab2Label.TextColor3 = Colors.Text
Tab2Label.TextSize = 18
Tab2Label.Parent = Tab2Content

-- Tab Switch Logic
local function SwitchTab(activeTab, inactiveTab, activeContent, inactiveContent)
    activeTab.BackgroundColor3 = Colors.Hover
    inactiveTab.BackgroundColor3 = Colors.Darker
    activeContent.Visible = true
    inactiveContent.Visible = false
    Drop1Options.Visible = false; Drop2Options.Visible = false
    Drop1Arrow.Rotation = 0; Drop2Arrow.Rotation = 0
end
Tab1.MouseButton1Click:Connect(function() SwitchTab(Tab1, Tab2, Tab1Content, Tab2Content) end)
Tab2.MouseButton1Click:Connect(function() SwitchTab(Tab2, Tab1, Tab2Content, Tab1Content) end)
SwitchTab(Tab1, Tab2, Tab1Content, Tab2Content)

-- Expand Button
local ExpandBtn = Instance.new("ImageButton")
ExpandBtn.Size = UDim2.new(0, 22, 0, 22)
ExpandBtn.Position = UDim2.new(1, -25, 1, -25)
ExpandBtn.BackgroundTransparency = 1
ExpandBtn.Image = Icons.Up
ExpandBtn.ImageColor3 = Colors.Text
ExpandBtn.Parent = MainWindow

-- Drag Logic
local dragging, dragStart, startPos
DragBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true; dragStart = input.Position; startPos = MainWindow.Position
        input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragging = false end end)
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        MainWindow.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- Close dropdown when clicking outside
UserInputService.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        if not Drop1Options.AbsolutePosition:lerp(Drop1Options.AbsolutePosition + Drop1Options.AbsoluteSize, 0.5):FuzzyEq(input.Position, 200) then
            Drop1Options.Visible = false; Drop1Arrow.Rotation = 0
        end
        if not Drop2Options.AbsolutePosition:lerp(Drop2Options.AbsolutePosition + Drop2Options.AbsoluteSize, 0.5):FuzzyEq(input.Position, 200) then
            Drop2Options.Visible = false; Drop2Arrow.Rotation = 0
        end
    end
end)
