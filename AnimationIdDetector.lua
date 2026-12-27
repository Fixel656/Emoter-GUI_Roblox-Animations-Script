--[[AnimationIdDetector by Fixel
DO NOT COPY AND CLAIM AS YOUR OWN, if you are using some of the script for your own, 
credit is highly appreciated!]]

HttpService = game:GetService("HttpService")
GUIActive = true
ScriptVersion = 4.01

Player = game.Players.LocalPlayer
Character = Player.Character or Player.CharacterAdded:Wait()

CharOperationActive = false
ObjectOperationActive = false
CharFunctionActive = false
ObjectFunctionActive = false
UsePlayerValue = false

DetectDefaultAnims = false
DetectAllCharacters = false
DragDelay = 0.1

--GUI Objects
AnimIdDetector = Instance.new("ScreenGui")
MainFrame = Instance.new("Frame")
ResultsListFrame = Instance.new("ScrollingFrame")
AnimObjResultsListFrame = Instance.new("ScrollingFrame")
ResultsClearButton = Instance.new("ImageButton")
ExportButton = Instance.new("ImageButton")
AnimsCount = Instance.new("TextLabel")

SideFrame = Instance.new("Frame")
SideFrameTitle = Instance.new("TextLabel")
SFDestroyGUI = Instance.new("TextButton")
OpenGUI = Instance.new("ImageButton")

GuiTopFrame = Instance.new("Frame")
TipLabel = Instance.new("TextLabel")
DestroyGUI = Instance.new("TextButton")
Title = Instance.new("TextLabel")
CloseGUI = Instance.new("ImageButton")
AnimTypeButton = Instance.new("ImageButton")
SaveToEmoterButton = Instance.new("ImageButton")
SettingsButton = Instance.new("ImageButton")

GuiBottomFrame = Instance.new("Frame")
CharStartButton = Instance.new("ImageButton")
ModelValue = Instance.new("TextBox")
ErrorMark = Instance.new("TextLabel")
ObjectStartButton = Instance.new("ImageButton")
ObjectModelValue = Instance.new("TextBox")
ObjectErrorMark = Instance.new("TextLabel")
PlayerValue = Instance.new("TextButton")
ChangeSearchTypeButton = Instance.new("ImageButton")

SettingsFrame = Instance.new("Frame") --Settings
GuiName = Instance.new("TextLabel")
AutorText = Instance.new("TextLabel")
VersionText = Instance.new("TextLabel")
SettingsStuff = Instance.new("ScrollingFrame")
DragDelayOption = Instance.new("Frame")
DragOptionText = Instance.new("TextLabel")
DelayNumBox = Instance.new("TextBox")
MoreButtonsFrame = Instance.new("Frame")
SaveSettingsButton = Instance.new("ImageButton")
LaunchEmoterButton = Instance.new("ImageButton")
ResetButton = Instance.new("ImageButton")
GithubLinkButton = Instance.new("ImageButton")

SaveToEmoterFrame = Instance.new("Frame")
STEFGuiTopFrame = Instance.new("Frame")
STETitle = Instance.new("TextLabel")
GeneralPageButton = Instance.new("TextButton")
BundlePageButton = Instance.new("TextButton")

GeneralFrame = Instance.new("Frame")
TextsFrame = Instance.new("Frame")
ObjectNameBox = Instance.new("TextBox")
TextNameBox = Instance.new("TextBox")
AnimIdBox = Instance.new("TextBox")
NumbersFrame = Instance.new("Frame")
LayoutBox = Instance.new("TextBox")
FadeTimeBox = Instance.new("TextBox")
AnimSpeedBox = Instance.new("TextBox")
ChoosableFrame = Instance.new("Frame")
ScrollingFrameBox = Instance.new("Frame")
R6Button = Instance.new("TextButton")
R15Button = Instance.new("TextButton")
SpecificButton = Instance.new("TextButton")
PriorityBox = Instance.new("Frame")
LowButton = Instance.new("TextButton")
HighButton = Instance.new("TextButton")
LoopBox = Instance.new("ImageButton")
PausedBox = Instance.new("Frame")
PauseButton = Instance.new("TextButton")
PausedTextBox = Instance.new("TextBox")
RunningBox = Instance.new("Frame")
RunningButton = Instance.new("TextButton")
RunningTextBox = Instance.new("TextBox")
IdleBox = Instance.new("Frame")
IdleButton = Instance.new("TextButton")
PlayableAnimSaveButton = Instance.new("ImageButton")
DefaultAnimSaveButton = Instance.new("ImageButton")
ToolIdleSaveButton = Instance.new("ImageButton")
ToolActionSaveButton = Instance.new("ImageButton")

BundlesFrame = Instance.new("Frame")
BFTextsFrame = Instance.new("Frame")
BFObjectNameBox = Instance.new("TextBox")
BFTextNameBox = Instance.new("TextBox")
BFAnimIdBox = Instance.new("TextBox")
BFAltAnimIdBox = Instance.new("TextBox")
BFNumbersFrame = Instance.new("Frame")
BFFadeTimeBox = Instance.new("TextBox")
BFAnimSpeedBox = Instance.new("TextBox")
BFChoosableFrame = Instance.new("ScrollingFrame")
BFPriorityBox = Instance.new("Frame")
BFLowButton = Instance.new("TextButton")
BFHighButton = Instance.new("TextButton")
TypeMenu = Instance.new("TextButton")
BFRunningBox = Instance.new("Frame")
BFRunningMinTextBox = Instance.new("TextBox")
BFRunningMaxTextBox = Instance.new("TextBox")
BFOnJumpButton = Instance.new("TextButton")
BFLoopBox = Instance.new("ImageButton")
AddBundleAnimButton = Instance.new("ImageButton")
RunningLockedFrame = Instance.new("Frame")
BFResultPreviewFrame = Instance.new("Frame")
BundleDataFrame = Instance.new("Frame")
BFBundleName = Instance.new("TextBox")
BFBundleText = Instance.new("TextBox")
BFResultsFrame = Instance.new("ScrollingFrame")
BundleClearButton = Instance.new("ImageButton")
BundleSaveButton = Instance.new("ImageButton")

ViewportFrame = Instance.new("ViewportFrame")
BundlePosEvent = Instance.new("BindableEvent")
ClonedChar = nil
IsDragging = false
IsInStudio = game:GetService("RunService"):IsStudio()

TargetAnimObjServices = {
	game:GetService("Workspace"),
	game:GetService("ReplicatedStorage"),
	game:GetService("ReplicatedFirst"),
	game:GetService("Players"),
	game:GetService("StarterGui"),
	game:GetService("StarterPack"),
	game:GetService("StarterPlayer"),
}
ObjectModel = TargetAnimObjServices

BgColor = Color3.fromRGB(137, 165, 255)
ScrollBgColor = Color3.fromRGB(240, 255, 255)
UiButColor = Color3.new(0, 0, 0) -- Color of GUI's buttons and Texts
ButtonCol = Color3.fromRGB(192, 191, 211) -- R6 Button Color
ButtonSelectCol = Color3.fromRGB(255, 255, 255) -- R6 Button darker color
TextBgColor = Color3.fromRGB(255, 255, 255)

--SaveToEmoterData
--General
Priority = "PriorLow"
Looped = true
ScrollFrameType = "Spec"
AnimType = ""
Paused = ""
Running = ""
Idle = ""
PausedValue = false
RunningValue = false
IdleValue = false

--Bundle
BundleData = {}
BFPriority = "PriorLow"
BFLooped = true
BFAnimType = "Running"
BFOnJump = false

local function AddUIListLayout(Object, Data)
	local UIListLayout = Instance.new("UIListLayout", Object)
	if Data.Padding             then UIListLayout.Padding = UDim.new(0, Data.Padding) end
	if Data.FillDirection       then UIListLayout.FillDirection = Enum.FillDirection[Data.FillDirection] end
	if Data.SortOrder           then UIListLayout.SortOrder = Enum.SortOrder[Data.SortOrder] end
	if Data.Wraps               then UIListLayout.Wraps = Data.Wraps end
	if Data.HorizontalAlignment then UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment[Data.HorizontalAlignment] end
	if Data.VerticalAlignment   then UIListLayout.VerticalAlignment = Enum.VerticalAlignment[Data.VerticalAlignment] end
	if Data.HorizontalFlex      then UIListLayout.HorizontalFlex = Enum.UIFlexAlignment[Data.HorizontalFlex] end
	if Data.VerticalFlex        then UIListLayout.VerticalFlex = Enum.UIFlexAlignment[Data.VerticalFlex] end
	return UIListLayout
end

local NotificationsSystem
function CreateNotificationsFrame()
	if IsInStudio then
		if game.Players.LocalPlayer.PlayerGui:FindFirstChild("EmoterNotificationSystem") then NotificationsSystem = game.Players.LocalPlayer.PlayerGui:FindFirstChild("EmoterNotificationSystem") return end
	else
		if game.CoreGui:FindFirstChild("EmoterNotificationSystem") then NotificationsSystem = game.CoreGui:FindFirstChild("EmoterNotificationSystem") return end
	end

	local NotificationsGui = Instance.new("ScreenGui")
	NotificationsGui.DisplayOrder = 1000
	NotificationsGui.Name = "EmoterNotificationSystem"
	NotificationsGui.ResetOnSpawn = false
	if IsInStudio then
		NotificationsGui.Parent = game.Players.LocalPlayer.PlayerGui
	else
		NotificationsGui.Parent = game.CoreGui
	end

	local NotificationsFrame = Instance.new("Frame")
	NotificationsFrame.Parent = NotificationsGui
	NotificationsFrame.Name = "Notifications"
	NotificationsFrame.AnchorPoint = Vector2.new(1, 1)
	NotificationsFrame.Size = UDim2.new(0, 300, 0, 1000)
	NotificationsFrame.BackgroundTransparency = 1
	NotificationsFrame.Position = UDim2.new(1, -10, 1, -56)

	local UIListLayout2 = Instance.new("UIListLayout")
	UIListLayout2.HorizontalAlignment = Enum.HorizontalAlignment.Center
	UIListLayout2.VerticalAlignment = Enum.VerticalAlignment.Bottom
	UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout2.Padding = UDim.new(0, 8)
	UIListLayout2.Parent = NotificationsFrame

	local UIScale = Instance.new("UIScale")
	UIScale.Scale = 0.95
	UIScale.Parent = NotificationsFrame

	NotificationsSystem = NotificationsGui
end
CreateNotificationsFrame()
function Notify(data)
	task.spawn(function()
		NotificationsSystem.DisplayOrder = 1000
		local NotificationsFrame = NotificationsSystem.Notifications
		local Closed = false

		-- Notification Object Creation
		local Notification = Instance.new("Frame")
		Notification.Name = data.Title or 'Notification'
		Notification.Size = UDim2.new(1, 0, 0, 800)
		Notification.BackgroundTransparency = 1
		Notification.Parent = NotificationsFrame
		Notification.LayoutOrder = #NotificationsFrame:GetChildren() - 2
		Notification.Visible = false

		local Main = Instance.new("Frame")
		Main.Name = "Main"
		Main.Size = UDim2.new(1, 0, 1, -28)
		Main.BackgroundTransparency = 0.45
		Main.BorderSizePixel = 0
		Main.BackgroundColor3 = Color3.fromRGB(2, 0, 52) --Special color for AIDD
		Main.Parent = Notification

		local UICorner = Instance.new("UICorner")
		UICorner.CornerRadius = UDim.new(0, 5)
		UICorner.Parent = Main
		local UIStroke = Instance.new("UIStroke")
		UIStroke.Color = Color3.fromRGB(240, 240, 240)
		UIStroke.Transparency = 0.9
		UIStroke.Parent = Main

		local Icon = Instance.new("ImageLabel")
		Icon.Name = "Icon"
		Icon.AnchorPoint = Vector2.new(0, 0.5)
		Icon.Size = UDim2.new(0, 40, 0, 40)
		Icon.BackgroundTransparency = 1
		Icon.Position = UDim2.new(0, 10, 0.5, 0)
		Icon.Image = ""
		Icon.Parent = Main

		local Title = Instance.new("TextLabel")
		Title.Name = "Title"
		Title.ZIndex = 105
		Title.Size = UDim2.new(1, -69, 0, 16)
		Title.BackgroundTransparency = 1
		Title.Position = UDim2.new(0, 60, 0, 12)
		Title.TextTruncate = Enum.TextTruncate.SplitWord
		Title.TextSize = 17
		Title.RichText = true
		Title.TextColor3 = Color3.fromRGB(255, 255, 255)
		Title.TextWrapped = true
		Title.Font = Enum.Font.Roboto
		Title.TextXAlignment = Enum.TextXAlignment.Left
		Title.Parent = Main
		local TitleUIPadding = Instance.new("UIPadding")
		TitleUIPadding.Parent = Title

		local Description = Instance.new("TextLabel")
		Description.Name = "Description"
		Description.ZIndex = 105
		Description.Size = UDim2.new(1, -69, 1, -40)
		Description.BackgroundTransparency = 1
		Description.Position = UDim2.new(0, 60, 0, 34)
		Description.TextSize = 15
		Description.RichText = true
		Description.TextColor3 = Color3.fromRGB(255, 255, 255)
		Description.TextYAlignment = Enum.TextYAlignment.Top
		Description.TextWrapped = true
		Description.Font = Enum.Font.Roboto
		Description.TextTransparency = 0.15
		Description.TextXAlignment = Enum.TextXAlignment.Left
		Description.Parent = Main

		local Close = Instance.new("TextButton")
		Close.Name = "Close"
		Close.ZIndex = 125
		Close.AnchorPoint = Vector2.new(1, 0)
		Close.Size = UDim2.new(0, 20, 0, 20)
		Close.BackgroundTransparency = 1
		Close.Position = UDim2.new(1, -3, 0, 3)
		Close.TextColor3 = Color3.fromRGB(255, 255, 255)
		Close.Text = "X"
		Close.Font = Enum.Font.FredokaOne
		Close.TextTransparency = 0.3
		Close.TextScaled = true
		Close.Parent = Main

		local Buttons = Instance.new("Frame")
		Buttons.Name = "Buttons"
		Buttons.AnchorPoint = Vector2.new(0, 1)
		Buttons.Size = UDim2.new(1, 0, 0, 25)
		Buttons.BackgroundTransparency = 1
		Buttons.Position = UDim2.new(0, 0, 1, -1)
		Buttons.Parent = Notification

		local Choice1 = Instance.new("TextButton")
		Choice1.Name = "Choice1"
		Choice1.Size = UDim2.new(0.5, -1, 1, 0)
		Choice1.BackgroundTransparency = 0.45
		Choice1.BorderSizePixel = 0
		Choice1.BackgroundColor3 = Color3.fromRGB(2, 0, 52)
		Choice1.TextSize = 14
		Choice1.RichText = true
		Choice1.TextColor3 = Color3.fromRGB(255, 255, 255)
		Choice1.Font = Enum.Font.Roboto
		Choice1.Parent = Buttons

		local UICorner1 = Instance.new("UICorner")
		UICorner1.CornerRadius = UDim.new(0, 5)
		UICorner1.TopRightRadius = UDim.new(0, 0)
		UICorner1.BottomRightRadius = UDim.new(0, 0)
		UICorner1.Parent = Choice1
		local UIStroke1 = Instance.new("UIStroke")
		UIStroke1.Color = Color3.fromRGB(255, 255, 255)
		UIStroke1.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		UIStroke1.Transparency = 0.9
		UIStroke1.Parent = Choice1

		local Choice2 = Instance.new("TextButton")
		Choice2.Name = "Choice2"
		Choice2.AnchorPoint = Vector2.new(1, 0)
		Choice2.Size = UDim2.new(0.5, -1, 1, 0)
		Choice2.BackgroundTransparency = 0.45
		Choice2.Position = UDim2.new(1, 0, 0, 0)
		Choice2.BorderSizePixel = 0
		Choice2.BackgroundColor3 = Color3.fromRGB(2, 0, 52)
		Choice2.TextSize = 14
		Choice2.RichText = true
		Choice2.TextColor3 = Color3.fromRGB(255, 255, 255)
		Choice2.Font = Enum.Font.Roboto
		Choice2.Parent = Buttons

		local UICorner2 = Instance.new("UICorner")
		UICorner2.CornerRadius = UDim.new(0, 5)
		UICorner2.TopLeftRadius = UDim.new(0, 0)
		UICorner2.BottomLeftRadius = UDim.new(0, 0)
		UICorner2.Parent = Choice2
		local UIStroke2 = Instance.new("UIStroke")
		UIStroke2.Color = Color3.fromRGB(255, 255, 255)
		UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		UIStroke2.Transparency = 0.9
		UIStroke2.Parent = Choice2
		local UIListLayout = Instance.new("UIListLayout")
		UIListLayout.FillDirection = Enum.FillDirection.Horizontal
		UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
		UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout.HorizontalFlex = Enum.UIFlexAlignment.Fill
		UIListLayout.Padding = UDim.new(0, 2)
		UIListLayout.Parent = Buttons
		local UIListLayout1 = Instance.new("UIListLayout")
		UIListLayout1.HorizontalAlignment = Enum.HorizontalAlignment.Center
		UIListLayout1.VerticalAlignment = Enum.VerticalAlignment.Bottom
		UIListLayout1.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout1.Padding = UDim.new(0, 2)
		UIListLayout1.Parent = Notification

		-- Set Data
		local Main = Notification.Main
		Title.Text = "<b>"..data.Title.."</b>" or "<b>Title</b>"
		Description.Text = data.Text or "Сontent"
		Close.Visible = false

		-- Set Ui values
		Main.BackgroundTransparency = 1
		Title.TextTransparency = 1
		Description.TextTransparency = 1
		Main.UIStroke.Transparency = 1
		Icon.ImageTransparency = 1
		Icon.BackgroundTransparency = 1
		Buttons.Choice1.BackgroundTransparency = 1
		Buttons.Choice1.TextTransparency = 1
		Buttons.Choice2.BackgroundTransparency = 1
		Buttons.Choice2.TextTransparency = 1
		Buttons.Choice1.UIStroke.Transparency = 1
		Buttons.Choice2.UIStroke.Transparency = 1
		task.wait()

		local OrderChange
		OrderChange = NotificationsFrame.ChildRemoved:Connect(function()
			Notification.LayoutOrder = Notification.LayoutOrder - 1
		end)

		local function CloseWindow()
			Closed = true
			Notification.Interactable = false
			game:GetService("TweenService"):Create(Close, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
			game:GetService("TweenService"):Create(Main.UIStroke, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {Transparency = 1}):Play()
			game:GetService("TweenService"):Create(Description, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
			task.wait(0.05)
			game:GetService("TweenService"):Create(Icon, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {ImageTransparency = 1}):Play()
			task.wait(0.05)
			game:GetService("TweenService"):Create(Title, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
			game:GetService("TweenService"):Create(Main, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {BackgroundTransparency = 1}):Play()

			game:GetService("TweenService"):Create(Buttons.Choice1, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {BackgroundTransparency = 1}):Play()
			game:GetService("TweenService"):Create(Buttons.Choice2, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {BackgroundTransparency = 1}):Play()
			game:GetService("TweenService"):Create(Buttons.Choice1, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
			game:GetService("TweenService"):Create(Buttons.Choice2, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
			game:GetService("TweenService"):Create(Buttons.Choice1.UIStroke, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {Transparency = 1}):Play()
			game:GetService("TweenService"):Create(Buttons.Choice2.UIStroke, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {Transparency = 1}):Play()
			task.wait(0.15)
			game:GetService("TweenService"):Create(Buttons, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Size = UDim2.new(1, 0, 0, 0)}):Play()
			game:GetService("TweenService"):Create(Notification, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Size = UDim2.new(1, 0, 0, -NotificationsFrame:FindFirstChild("UIListLayout").Padding.Offset)}):Play()
			task.wait(0.6)

			Notification.Visible = false
			OrderChange:Disconnect()
			Notification:Destroy()
		end

		if data.Image then
			Icon.Image = "rbxassetid://" .. data.Image
		else
			Icon.Visible = false
			Title.Size = UDim2.new(1, -22,0, 16)
			Title.Position = UDim2.new(0, 12,0, 12)
			Title.TextXAlignment = Enum.TextXAlignment.Center
			Description.Size = UDim2.new(1, -22,1, -40)
			Description.Position = UDim2.new(0, 12,0, 34)
			Description.TextXAlignment = Enum.TextXAlignment.Center
		end
		if data.Sound then
			local Sound = Instance.new("Sound", Notification)
			Sound.SoundId = "rbxassetid://" .. data.Sound
			Sound.Volume = 0.5
			Sound:Play()
		end
		if data.Choice1Text or data.Choice2Text then
			if data.Choice1Text then
				Buttons.Choice1.Text = data.Choice1Text
				Buttons.Choice1.MouseButton1Click:Connect(function()
					data.Choice1Function()
					CloseWindow()
				end)
			end
			if data.Choice2Text then
				Buttons.Choice2.Text = data.Choice2Text
				Buttons.Choice2.MouseButton1Click:Connect(function()
					data.Choice2Function()
					CloseWindow()
				end)
			else
				Buttons.Choice2.Visible = false
				Buttons.Choice1.UICorner.BottomRightRadius = UDim.new(0,5)
				Buttons.Choice1.UICorner.TopRightRadius = UDim.new(0,5)
			end
		else
			Buttons.Visible = false
			Buttons.Size = UDim2.new(1, 0, 0, -2)
			Main.Size = UDim2.new(1, 0, 1, 0)
		end

		Notification.Visible = true

		Main.MouseEnter:Connect(function()
			Title.Size = Title.Size - UDim2.new(0, 11, 0, 0)
			if not data.Image then
				Title.UIPadding.PaddingLeft = UDim.new(0, 11)
			end
			Close.Visible = true
		end)
		Main.MouseLeave:Connect(function()
			Title.Size = Title.Size + UDim2.new(0, 11, 0, 0)
			if not data.Image then
				Title.UIPadding.PaddingLeft = UDim.new(0, 0)
			end
			Close.Visible = false
		end)
		Close.MouseButton1Click:Connect(function()
			CloseWindow()
		end)

		-- Calculate textbounds and set initial values
		local bounds = {Title.TextBounds.Y, Description.TextBounds.Y, Buttons.Size.Y.Offset + 2}
		Notification.Size = UDim2.new(1, 0, 0, -NotificationsFrame:FindFirstChild("UIListLayout").Padding.Offset)
		Buttons.Size = UDim2.new(1, 0, 0, 0)
		--Popup
		game:GetService("TweenService"):Create(Notification, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {Size = UDim2.new(1, 0, 0, math.max(bounds[1] + bounds[2] + bounds[3] + 31, 60))}):Play()
		game:GetService("TweenService"):Create(Buttons, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {Size = UDim2.new(1, 0, 0, 25)}):Play()
		task.wait(0.05)
		game:GetService("TweenService"):Create(Main, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0.35}):Play()
		game:GetService("TweenService"):Create(Title, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {TextTransparency = 0}):Play()
		task.wait(0.05)
		game:GetService("TweenService"):Create(Icon, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {ImageTransparency = 0}):Play()
		task.wait(0.05)
		game:GetService("TweenService"):Create(Description, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {TextTransparency = 0}):Play()
		game:GetService("TweenService"):Create(Main.UIStroke, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {Transparency = 0.9}):Play()
		game:GetService("TweenService"):Create(Close, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), {TextTransparency = 0.3}):Play()

		game:GetService("TweenService"):Create(Buttons.Choice1, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0.35}):Play()
		game:GetService("TweenService"):Create(Buttons.Choice2, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0.35}):Play()
		game:GetService("TweenService"):Create(Buttons.Choice1, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {TextTransparency = 0}):Play()
		game:GetService("TweenService"):Create(Buttons.Choice2, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {TextTransparency = 0}):Play()
		game:GetService("TweenService"):Create(Buttons.Choice1.UIStroke, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {Transparency = 0.9}):Play()
		game:GetService("TweenService"):Create(Buttons.Choice2.UIStroke, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {Transparency = 0.9}):Play()

		if data.Time ~= false then
			local AutoWaitTime = math.min(math.max((#Description.Text * 0.05) + 2.5, 3), 10)
			task.wait(data.Time or AutoWaitTime)
		else
			while not Closed do
				if Closed then return end
				wait(1)
			end
		end

		if Closed then return end
		CloseWindow()
	end)
end

Notify({Title = "Welcome to Anim Detector!", Text = "Wait for script to load", Time = 5, Image = 88751076321975})

local function AddUiPadding(Object, left, right, top, bottom)
	if typeof(Object) == "string" then
		for _, UiPart in ipairs(AnimIdDetector:GetDescendants()) do
			if UiPart.Name == Object then
				local UIPadding = Instance.new("UIPadding", UiPart)
				UIPadding.PaddingLeft = UDim.new(0, left)
				UIPadding.PaddingRight = UDim.new(0, right)
				UIPadding.PaddingTop = UDim.new(0, top)
				UIPadding.PaddingBottom = UDim.new(0, bottom)
			end
		end
	else
		local UIPadding = Instance.new("UIPadding", Object)
		UIPadding.PaddingLeft = UDim.new(0, left)
		UIPadding.PaddingRight = UDim.new(0, right)
		UIPadding.PaddingTop = UDim.new(0, top)
		UIPadding.PaddingBottom = UDim.new(0, bottom)
	end
end

local HoverTextContainer = Instance.new("Frame")
function AddHTC()
	HoverTextContainer.Parent = AnimIdDetector
	HoverTextContainer.ZIndex = 1001
	HoverTextContainer.Size = UDim2.new(0, 10, 0, 10)
	HoverTextContainer.BackgroundTransparency = 1
	HoverTextContainer.Name = "HoversContainer"
	AddUIListLayout(HoverTextContainer, {Padding = 3, FillDirection = "Horizontal", SortOrder = "LayoutOrder", Wraps = true})

	local mouse = Player:GetMouse()
	mouse.Move:connect(function()
		HoverTextContainer.Position = UDim2.new(0, mouse.X, 0, mouse.Y + 85)
	end)
end
AddHTC()
function AddHoverText(Object, Text, Hotkey)
	local TextLabel = nil
	Object.MouseEnter:connect(function()
		if IsDragging then return end
		TextLabel = Instance.new("TextLabel")
		TextLabel.Parent = AnimIdDetector
		TextLabel.Visible = false
		TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		--TextLabel.BackgroundTransparency = 1
		TextLabel.AutomaticSize = Enum.AutomaticSize.XY
		TextLabel.Size = UDim2.new(0, 5, 0, 17)
		TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
		--TextLabel.TextTransparency = 1
		TextLabel.TextSize = 17
		TextLabel.TextWrapped = true
		TextLabel.Font = Enum.Font.SourceSans
		TextLabel.TextXAlignment = Enum.TextXAlignment.Left
		TextLabel.RichText = true

		if Text.Value then
			TextLabel.Text = Text.Value
		else
			TextLabel.Text = Text
		end

		local UIPadding = Instance.new("UIPadding")
		UIPadding.PaddingLeft = UDim.new(0, 2)
		UIPadding.PaddingRight = UDim.new(0, 2)
		UIPadding.PaddingBottom = UDim.new(0, 2)
		UIPadding.Parent = TextLabel

		local UISizeConstraint = Instance.new("UISizeConstraint")
		UISizeConstraint.Parent = TextLabel
		UISizeConstraint.MaxSize = Vector2.new(400, 3000)

		TextLabel.Size = UDim2.new(0, TextLabel.AbsoluteSize.X, 0, TextLabel.AbsoluteSize.Y)
		TextLabel.AutomaticSize = Enum.AutomaticSize.None
		UISizeConstraint:Destroy()
		TextLabel.Parent = HoverTextContainer

		TextLabel.Visible = true
		--game.TweenService:Create(TextLabel, TweenInfo.new(.06), {BackgroundTransparency = 0}):Play() --Deprecated because now it makes visual glitches when moving quickly between objects
		--game.TweenService:Create(TextLabel, TweenInfo.new(.06), {TextTransparency = 0}):Play()
	end)
	Object.MouseLeave:connect(function()
		if TextLabel == nil then return end
		--wait(.06)
		TextLabel:Destroy()
	end)
	Object.Destroying:Connect(function()
		if TextLabel then
			TextLabel:Destroy()
		end
	end)
end

local MaxCells = 5
function AddDropdownMenu(Button, Data, CanUseWheel)
	local IsMenuOpen = false
	local OptionPos = 1
	local ButtonSizeX = Button.Size.X.Offset
	local ButtonSizeY = Button.Size.Y.Offset
	if ButtonSizeY > 25 then
		ButtonSizeY = 25
	end
	
	local OriginalData = Data
	if typeof(Data) ~= "table" then
		local TabledData = {}
		for i, v in pairs(Data:GetChildren()) do
			table.insert(TabledData, v.Name)
		end
		table.insert(TabledData, 1, "None")
		Data = TabledData
	end

	if Button:IsA("TextButton") then
		Button.Text = ""
	elseif Button:IsA("ImageButton") then
		Button.Image = ""
	end

	local OutText = Instance.new("TextLabel")
	OutText.Name = "OutText"
	OutText.Size = UDim2.new(1, -26, 1, 0)
	OutText.BackgroundTransparency = 1
	OutText.Position = UDim2.new(0, 4, 0, 0)
	OutText.BorderSizePixel = 0
	OutText.TextTruncate = Enum.TextTruncate.AtEnd
	OutText.TextSize = ButtonSizeY - 4
	OutText.TextColor3 = Color3.fromRGB(0, 0, 0)
	OutText.TextWrapped = true
	OutText.Font = Enum.Font.SourceSans
	OutText.TextXAlignment = Enum.TextXAlignment.Left
	OutText.Parent = Button
	local Arrow = Instance.new("ImageLabel")
	Arrow.Name = "Arrow"
	Arrow.AnchorPoint = Vector2.new(1, 0.5)
	Arrow.Size = UDim2.new(0, 20, 1, 0)
	Arrow.BackgroundTransparency = 1
	Arrow.Position = UDim2.new(1, 0, 0.5, 0)
	Arrow.Image = "rbxassetid://5143165549"
	Arrow.ImageColor3 = Color3.fromRGB(0, 0, 0)
	Arrow.ScaleType = Enum.ScaleType.Fit
	Arrow.Parent = Button
	local ChooseFrame = Instance.new("ScrollingFrame")
	ChooseFrame.Name = "ChooseFrame"
	ChooseFrame.Visible = false
	ChooseFrame.AnchorPoint = Vector2.new(0.5, 0)
	ChooseFrame.BorderSizePixel = 0
	ChooseFrame.Position = UDim2.new(0.5, 0, 1, 3)
	ChooseFrame.ClipsDescendants = true
	ChooseFrame.BackgroundColor3 = Button.BackgroundColor3
	ChooseFrame.CanvasSize = UDim2.new(0,0,0,0)
	ChooseFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
	ChooseFrame.ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0)
	ChooseFrame.ScrollBarThickness = 3
	ChooseFrame.Parent = Button
	ChooseFrame.Size = UDim2.new(1,0,0,0)
	local UIListLayout = Instance.new("UIListLayout")
	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout.Parent = ChooseFrame
	local UIStroke = Instance.new("UIStroke")
	UIStroke.Color = Color3.fromRGB(0, 0, 0)
	UIStroke.Thickness = 1
	UIStroke.Parent = ChooseFrame

	local function ToggleMenu()
		IsMenuOpen = not IsMenuOpen
		if IsMenuOpen then
			ChooseFrame.Visible = true
			Arrow.Rotation = 180

			if #Data > MaxCells then
				game.TweenService:Create(ChooseFrame, TweenInfo.new(.1), {Size = UDim2.new(1, 0, 0, (ButtonSizeY * MaxCells))}):Play()
			else
				game.TweenService:Create(ChooseFrame, TweenInfo.new(.1), {Size = UDim2.new(1, 0, 0, (ButtonSizeY * #Data))}):Play()
			end
		else
			Arrow.Rotation = 0
			game.TweenService:Create(ChooseFrame, TweenInfo.new(.1), {Size = UDim2.new(1, 0, 0, 0)}):Play()
			wait(.1)
			if not IsMenuOpen then
				ChooseFrame.Visible = false
			end
		end
	end
	local function WheelUsed(Direction)
		if IsMenuOpen then return end
		if Direction == "Forward" then
			OptionPos = OptionPos + 1
		elseif Direction == "Backward" then
			OptionPos = OptionPos - 1
		end
		if OptionPos > #Data and Direction == "Forward" then
			OptionPos = 1
		elseif OptionPos < 1 and Direction == "Backward" then
			OptionPos = #Data
		end

		OutText.Text = Data[OptionPos]
		if Data[OptionPos] == "None" or Data[OptionPos] == "none" or Data[OptionPos] == "..." then
			OutText.TextTransparency = 0.3
		else
			OutText.TextTransparency = 0
		end
	end
	
	local function AddOption(Name, Number)
		local Option = Instance.new("TextButton")
		Option.Name = "Option"..Number
		Option.Size = UDim2.new(1, 0, 0, ButtonSizeY)
		Option.BorderSizePixel = 0
		Option.BackgroundColor3 = Button.BackgroundColor3
		Option.TextSize = ButtonSizeY - 4
		Option.TextColor3 = Color3.fromRGB(0, 0, 0)
		Option.Text = Name
		Option.Font = Enum.Font.SourceSans
		Option.TextXAlignment = Enum.TextXAlignment.Left
		Option.Parent = ChooseFrame

		local UIPadding = Instance.new("UIPadding")
		UIPadding.PaddingLeft = UDim.new(0, 4)
		UIPadding.PaddingRight = UDim.new(0, 3)
		UIPadding.Parent = Option

		Option.MouseButton1Click:Connect(function()
			OptionPos = Number
			OutText.Text = Name
			if Name == "None" or Name == "none" or Name == "..." then
				OutText.TextTransparency = 0.3
			else
				OutText.TextTransparency = 0
			end
			ToggleMenu()
		end)
		if typeof(OriginalData) ~= "table" then
			OriginalData.ChildRemoved:Connect(function(Child)
				if Child.Name == Name then
					Option:Destroy()
				end
			end)
		end
	end
	for i, v in pairs(Data) do
		AddOption(v, i)
	end
	if typeof(OriginalData) ~= "table" then
		OriginalData.ChildRemoved:Connect(function(Child)
			if table.find(Data, Child.Name) then
				local i = table.find(Data, Child.Name)
				table.remove(Data, table.find(Data, Child.Name))
				if OptionPos == i then
					OutText.Text = Data[1]
					OptionPos = 1
					OutText.TextTransparency = 0.3
				end
			end
		end)
		OriginalData.ChildAdded:Connect(function(Child)
			table.insert(Data, Child.Name)
			AddOption(Child.Name, #Data)
		end)
	end
	
	OutText.Text = Data[1]
	if Data[1] == "None" or Data[1] == "none" or Data[1] == "..." then
		OutText.TextTransparency = 0.3
	end

	Button:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
		IsMenuOpen = false
		Arrow.Rotation = 0
		game.TweenService:Create(ChooseFrame, TweenInfo.new(.1), {Size = UDim2.new(1, 0, 0, 0)}):Play()
		wait(.1)
		if not IsMenuOpen then
			ChooseFrame.Visible = false
		end
	end)

	Button.MouseButton1Click:Connect(ToggleMenu)

	if CanUseWheel then
		Button.MouseWheelForward:Connect(function()
			WheelUsed("Forward")
		end)
		Button.MouseWheelBackward:Connect(function()
			WheelUsed("Backward")
		end)
	end
end

function AddSetting(Setting, Title, Text, LayoutOrder)
	local OptionButton = Instance.new("TextButton")
	OptionButton.Name = Title
	OptionButton.Size = UDim2.new(1, 0, 0, 25)
	OptionButton.BackgroundTransparency = 1
	OptionButton.LayoutOrder = LayoutOrder
	OptionButton.Position = UDim2.new(0, 0, 0.1558714, 0)
	OptionButton.TextTransparency = 1
	OptionButton.Parent = SettingsStuff
	AddUIListLayout(OptionButton, {FillDirection = "Horizontal", Padding = 5, SortOrder = "LayoutOrder", VerticalAlignment = "Center"})

	local CheckImage = Instance.new("ImageLabel")
	CheckImage.Name = "CheckImage"
	CheckImage.AnchorPoint = Vector2.new(0, 0.5)
	CheckImage.Size = UDim2.new(0, 15, 0, 15)
	CheckImage.BorderColor3 = Color3.fromRGB(0, 0, 0)
	CheckImage.Position = UDim2.new(0, 0, 0.5, 0)
	CheckImage.BorderSizePixel = 1
	CheckImage.BackgroundColor3 = TextBgColor
	CheckImage.Image = "rbxassetid://130396712201457"
	CheckImage.ImageColor3 = UiButColor
	CheckImage.Parent = OptionButton
	if Setting == true then
		CheckImage.Image = "rbxassetid://130396712201457"
	else
		CheckImage.Image = ""
	end

	local TextLabel = Instance.new("TextLabel")
	TextLabel.Size = UDim2.new(0.9500334, -10, 0, 25)
	TextLabel.BackgroundTransparency = 1
	TextLabel.Position = UDim2.new(0.115608, 0, 0, 0)
	TextLabel.TextColor3 = UiButColor
	TextLabel.TextSize = 14
	TextLabel.Text = Text
	TextLabel.Font = Enum.Font.SourceSans
	TextLabel.TextXAlignment = Enum.TextXAlignment.Left
	TextLabel.Parent = OptionButton

	local UIPadding = Instance.new("UIPadding")
	UIPadding.PaddingBottom = UDim.new(0, 2)
	UIPadding.Parent = TextLabel
	
	return OptionButton
end

function AddVPF(PreviewFrame, FrameParent, Size)
	PreviewFrame.Parent = FrameParent
	PreviewFrame.Visible = false
	PreviewFrame.BackgroundTransparency = 1
	PreviewFrame.Size = Size
	PreviewFrame.Position = UDim2.new(1, 10, 0, 0)
	PreviewFrame.BackgroundColor3 = Color3.fromRGB(166, 174, 175)
	PreviewFrame.Ambient = Color3.fromRGB(175, 175, 175)
	PreviewFrame.LightColor = Color3.fromRGB(208, 208, 208)
	local UICorner = Instance.new("UICorner")
	UICorner.Parent = PreviewFrame

	local WorldModel = Instance.new("WorldModel")
	WorldModel.Parent = PreviewFrame
	local Character = nil
	local function WaitForChar()
		while wait() do 
			if Player.Character:FindFirstChild("Humanoid") and Player.Character:FindFirstChild("HumanoidRootPart") then
				Character = Player.Character or Player.CharacterAdded:Wait()
				return
			end
		end
	end
	WaitForChar()
	wait(0.5)
	local VPFcam = Instance.new("Camera"); VPFcam.Parent = PreviewFrame
	VPFcam.CameraType = Enum.CameraType.Scriptable

	local targetPosition = nil
	if (game:GetService"Players".LocalPlayer.Character:WaitForChild("Humanoid").RigType == Enum.HumanoidRigType.R15) then
		targetPosition = Vector3.new(4.6, 0.2, 12) -- if R15
	else
		targetPosition = Vector3.new(4.6, -1, 12)
	end

	local targetRotation = CFrame.Angles(0, math.rad(20), 0)
	VPFcam.CFrame = CFrame.new(targetPosition) * targetRotation
	PreviewFrame.CurrentCamera = VPFcam
	VPFcam.FieldOfView = 37
	Character.Archivable = true
	ClonedChar = Character:Clone()
	ClonedChar.Name = "AIDVPFCharacter"
	ClonedChar.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
	ClonedChar.Parent = WorldModel
	for _, v in pairs(ClonedChar:GetDescendants()) do
		if v:IsA("Sound") or v:IsA("BillboardGui") or v:IsA("Script") or v:IsA("LocalScript") or v:IsA("ModuleScript") or v:IsA("Tool") then
			v:Destroy()
		end
	end
	ClonedChar:SetPrimaryPartCFrame(CFrame.new(Vector3.new(0,0,-0.4), Vector3.new(0,0,7)))
end
AddVPF(ViewportFrame, MainFrame, UDim2.new(0, 225, 1, 0))

function PlayAnim(Object, ID)
	local Anim = Instance.new("Animation")
	Anim.AnimationId = "rbxassetid://".. ID
	local track = Player.Character:WaitForChild("Humanoid"):LoadAnimation(Anim)

	track.Priority = Enum.AnimationPriority.Action4

	local AnimSpeed = nil
	local PauseAnimsOption = false
	local AnimACTIVE = false

	local VPFtrack = ClonedChar:WaitForChild("Humanoid"):LoadAnimation(Anim)
	local VPFActive = false
	Object.MouseEnter:connect(function()
		VPFActive = true
		VPFtrack.Looped = true
		VPFtrack:Play(0, 1, 1)
		ViewportFrame.Visible = true
		game.TweenService:Create(ViewportFrame, TweenInfo.new(.1), {BackgroundTransparency = 0}):Play()
	end)

	Object.MouseLeave:connect(function()
		VPFActive = false
		game.TweenService:Create(ViewportFrame, TweenInfo.new(.1), {BackgroundTransparency = 1}):Play()
		ViewportFrame.Visible = false
		VPFtrack:Stop(0)
	end)
end

function createUniqueObject(Object, Name, parent)
	local finalName = Name
	local counter = 1
	while parent:FindFirstChild(finalName) do
		finalName = Name .. counter
		counter = counter + 1
	end
	Object.Name = finalName
	return Object
end
function AddResult(Name, Id, Priority, ObjectPath)
	if Id == nil or Id == "" then return end

	local ResultFrame = Instance.new("Frame")
	local PriorityText = Instance.new("TextLabel")
	local AnimNameText = Instance.new("TextBox")
	local AnimIdText = Instance.new("TextBox")

	if Priority == 0 then
		ResultFrame.Parent = AnimObjResultsListFrame
	else
		ResultFrame.Parent = ResultsListFrame
	end
	ResultFrame.Name = "ResultFrame"
	ResultFrame.Size = UDim2.new(1, 0, 0, 25)
	ResultFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ResultFrame.Position = UDim2.new(0.1201044, 0, 0.137931, 0)
	ResultFrame.BorderSizePixel = 0
	ResultFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	AddUIListLayout(ResultFrame, {FillDirection = "Horizontal", SortOrder = "LayoutOrder", Wraps = true, VerticalFlex = "Fill"})

	AnimNameText.Name = "AnimNameText"
	AnimNameText.LayoutOrder = 0
	AnimNameText.Size = UDim2.new(0, 151, 0, 37)
	AnimNameText.BorderColor3 = Color3.fromRGB(0, 0, 0)
	AnimNameText.BackgroundTransparency = 1
	AnimNameText.Position = UDim2.new(0.1331593, 0, 0, 0)
	AnimNameText.BorderSizePixel = 0
	AnimNameText.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	AnimNameText.TextSize = 31
	AnimNameText.TextColor3 = Color3.fromRGB(0, 0, 0)
	AnimNameText.TextEditable = false
	AnimNameText.Font = Enum.Font.SourceSansBold
	AnimNameText.ClearTextOnFocus = false
	AnimNameText.TextScaled = true
	AnimNameText.TextXAlignment = Enum.TextXAlignment.Left
	AnimNameText.Parent = ResultFrame

	AnimIdText.Name = "AnimIdText"
	AnimIdText.LayoutOrder = 2
	AnimIdText.Size = UDim2.new(0, 165, 0, 37)
	AnimIdText.BorderColor3 = Color3.fromRGB(0, 0, 0)
	AnimIdText.BackgroundTransparency = 1
	AnimIdText.Position = UDim2.new(0.5718015, 0, 0.2432432, 0)
	AnimIdText.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	AnimIdText.TextSize = 31
	AnimIdText.TextColor3 = Color3.fromRGB(0, 0, 0)
	AnimIdText.TextEditable = false
	AnimIdText.Font = Enum.Font.SourceSansBold
	AnimIdText.ClearTextOnFocus = false
	AnimIdText.TextScaled = true
	AnimIdText.Parent = ResultFrame

	PriorityText.Name = "PriorityText"
	PriorityText.LayoutOrder = 2
	PriorityText.Size = UDim2.new(0, 72, 0, 37)
	PriorityText.BackgroundTransparency = 1
	PriorityText.Text = "-"
	PriorityText.TextSize = 29
	PriorityText.TextColor3 = Color3.fromRGB(0, 0, 0)
	PriorityText.TextWrapped = true
	PriorityText.Font = Enum.Font.SourceSansBold
	PriorityText.TextScaled = true
	PriorityText.Parent = ResultFrame

	local SaveButton = Instance.new("ImageButton")
	SaveButton.Name = "SaveButton"
	SaveButton.Parent = ResultFrame
	SaveButton.Size = UDim2.new(0, 25, 0, 25)
	SaveButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
	SaveButton.LayoutOrder = 3
	SaveButton.Position = UDim2.new(0.7860169, 0, 0, 0)
	SaveButton.BorderSizePixel = 0
	SaveButton.BackgroundColor3 = Color3.fromRGB(91, 255, 82)
	SaveButton.Image = "rbxassetid://6087549875"

	local UIPadding = Instance.new("UIPadding")
	UIPadding.PaddingLeft = UDim.new(0, 3)
	UIPadding.PaddingRight = UDim.new(0, 3)
	UIPadding.Parent = PriorityText
	local UIStroke = Instance.new("UIStroke")
	UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	UIStroke.Parent = AnimIdText
	local UIPadding1 = Instance.new("UIPadding")
	UIPadding1.PaddingLeft = UDim.new(0, 3)
	UIPadding1.PaddingRight = UDim.new(0, 3)
	UIPadding1.Parent = AnimNameText
	local UIPadding2 = Instance.new("UIPadding")
	UIPadding2.PaddingLeft = UDim.new(0, 3)
	UIPadding2.PaddingRight = UDim.new(0, 3)
	UIPadding2.Parent = AnimIdText
	local UICorner = Instance.new("UICorner")
	UICorner.TopLeftRadius = UDim.new(0, 5)
	UICorner.CornerRadius = UDim.new(0, 5)
	UICorner.TopRightRadius = UDim.new(0, 5)
	UICorner.BottomRightRadius = UDim.new(0, 5)
	UICorner.BottomLeftRadius = UDim.new(0, 5)
	UICorner.Parent = ResultFrame
	local UIStroke1 = Instance.new("UIStroke")
	UIStroke1.Parent = ResultFrame
	local UICorner = Instance.new("UICorner")
	UICorner.TopLeftRadius = UDim.new(0, 5)
	UICorner.CornerRadius = UDim.new(0, 5)
	UICorner.TopRightRadius = UDim.new(0, 5)
	UICorner.BottomRightRadius = UDim.new(0, 5)
	UICorner.BottomLeftRadius = UDim.new(0, 5)
	UICorner.Parent = SaveButton
	local UIStroke = Instance.new("UIStroke")
	UIStroke.Parent = SaveButton

	AnimNameText.Text = Name
	if Id ~= nil or Id ~= "" then
		AnimIdText.Text = Id
	end
	if Priority ~= 0 then
		PriorityText.Text = Priority
	elseif ObjectPath ~= nil then
		PriorityText.Text = "[Path]"
	end

	local Saved = false
	SaveButton.MouseButton1Click:Connect(function()
		if Saved then return end
		Saved = true
		if IsInStudio then
			if not workspace:FindFirstChild("AnimsFolder") then
				local AnimsFolder = Instance.new("Folder")
				AnimsFolder.Name = "AnimsFolder"
				AnimsFolder.Parent = workspace
			end
			local SaveFile = game:GetObjects("rbxassetid://"..Id)[1]
			SaveFile.Parent = workspace:FindFirstChild("AnimsFolder")
			createUniqueObject(SaveFile, SaveFile.Name, workspace.AnimsFolder)
			SaveFile:SetAttribute("Id", Id)
		else
			if not game.CoreGui:FindFirstChild("AnimsFolder") then
				local AnimsFolder = Instance.new("Folder")
				AnimsFolder.Name = "AnimsFolder"
				AnimsFolder.Parent = game.CoreGui
			end
			local SaveFile = game:GetObjects("rbxassetid://"..Id)[1]
			SaveFile.Parent = game.CoreGui:FindFirstChild("AnimsFolder")
			createUniqueObject(SaveFile, SaveFile.Name, game.CoreGui.AnimsFolder)
			SaveFile:SetAttribute("Id", Id)
		end
		SaveButton.BackgroundColor3 = Color3.fromRGB(221, 177, 0)
	end)
	SaveButton.MouseButton2Click:Connect(function()
		ObjectNameBox.Text = string.gsub(Name, "%s", "")
		TextNameBox.Text = Name
		AnimIdBox.Text = Id
		BFObjectNameBox.Text = string.gsub(Name, "%s", "")
		BFTextNameBox.Text = Name
		BFAnimIdBox.Text = Id
	end)

	PlayAnim(ResultFrame, Id)
	AddHoverText(SaveButton, "Save Animation to Export (Right click to add info to SaveToEmoter section")
	if ObjectPath ~= nil then
		AddHoverText(PriorityText, ObjectPath)
	end
end

function AddBundleResult(Category, Data)
	local ResultFrame = Instance.new("Frame")
	local PositionBox = Instance.new("TextBox")
	local AnimNameText = Instance.new("TextLabel")
	local AnimIdText = Instance.new("TextLabel")
	local TypeText = Instance.new("TextLabel")
	local FadeTimeText = Instance.new("TextLabel")
	local SpeedText = Instance.new("TextLabel")
	local DeleteButton = Instance.new("ImageButton")

	local Position = 1
	local Name = Data[1]
	local Text = Data[2]
	local Id = Data[3]
	local FadeTime = Data[4]
	local Speed = Data[5]
	local Type = tostring(Data[6])
	local Looped = Data[7]

	ResultFrame.Name = "Result"
	ResultFrame.Size = UDim2.new(1, 0, 0, 22)
	ResultFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ResultFrame.Position = UDim2.new(0, 0, 0.2380952, 0)
	ResultFrame.BorderSizePixel = 1
	ResultFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ResultFrame.Parent = BFResultsFrame

	local UIListLayout = Instance.new("UIListLayout")
	UIListLayout.FillDirection = Enum.FillDirection.Horizontal
	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout.Wraps = true
	UIListLayout.VerticalFlex = Enum.UIFlexAlignment.Fill
	UIListLayout.Parent = ResultFrame

	TypeText.Name = "TypeText"
	TypeText.Size = UDim2.new(0, 68, 0, 22)
	TypeText.BorderColor3 = Color3.fromRGB(0, 0, 0)
	TypeText.LayoutOrder = 3
	TypeText.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	TypeText.TextColor3 = Color3.fromRGB(0, 0, 0)
	TypeText.Font = Enum.Font.SourceSansBold
	TypeText.TextScaled = true
	TypeText.Parent = ResultFrame
	local UIPadding = Instance.new("UIPadding")
	UIPadding.PaddingLeft = UDim.new(0, 3)
	UIPadding.PaddingRight = UDim.new(0, 3)
	UIPadding.Parent = TypeText

	SpeedText.Name = "SpeedText"
	SpeedText.Size = UDim2.new(0, 40, 1, 0)
	SpeedText.BorderColor3 = Color3.fromRGB(0, 0, 0)
	SpeedText.LayoutOrder = 5
	SpeedText.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	SpeedText.TextColor3 = Color3.fromRGB(0, 0, 0)
	SpeedText.Font = Enum.Font.SourceSansBold
	SpeedText.TextScaled = true
	SpeedText.Parent = ResultFrame
	local UIPadding1 = Instance.new("UIPadding")
	UIPadding1.PaddingLeft = UDim.new(0, 3)
	UIPadding1.PaddingRight = UDim.new(0, 3)
	UIPadding1.Parent = SpeedText

	FadeTimeText.Name = "FadeTimeText"
	FadeTimeText.Size = UDim2.new(-0.0071259, 37, 1, 0)
	FadeTimeText.LayoutOrder = 4
	FadeTimeText.BackgroundTransparency = 1
	FadeTimeText.TextColor3 = Color3.fromRGB(0, 0, 0)
	FadeTimeText.Font = Enum.Font.SourceSansBold
	FadeTimeText.TextScaled = true
	FadeTimeText.Parent = ResultFrame
	local UIPadding2 = Instance.new("UIPadding")
	UIPadding2.PaddingLeft = UDim.new(0, 3)
	UIPadding2.PaddingRight = UDim.new(0, 3)
	UIPadding2.Parent = FadeTimeText

	DeleteButton.Name = "DeleteButton"
	DeleteButton.Size = UDim2.new(0, 15, 0, 22)
	DeleteButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
	DeleteButton.LayoutOrder = 6
	DeleteButton.BorderSizePixel = 0
	DeleteButton.BackgroundColor3 = Color3.fromRGB(255, 38, 38)
	DeleteButton.ScaleType = Enum.ScaleType.Fit
	DeleteButton.ImageColor3 = Color3.fromRGB(0, 0, 0)
	DeleteButton.Image = "rbxassetid://135341415849911"
	DeleteButton.Parent = ResultFrame

	PositionBox.Name = "Position"
	PositionBox.Size = UDim2.new(0, 20, 0, 22)
	PositionBox.BackgroundTransparency = 1
	PositionBox.TextColor3 = Color3.fromRGB(0, 0, 0)
	PositionBox.Text = "1"
	PositionBox.CursorPosition = -1
	PositionBox.Font = Enum.Font.SourceSansBold
	PositionBox.ClearTextOnFocus = false
	PositionBox.TextScaled = true
	PositionBox.Parent = ResultFrame
	local UIPadding3 = Instance.new("UIPadding")
	UIPadding3.PaddingLeft = UDim.new(0, 3)
	UIPadding3.PaddingRight = UDim.new(0, 3)
	UIPadding3.Parent = PositionBox

	AnimNameText.Name = "AnimNameText"
	AnimNameText.Size = UDim2.new(0, 92, 0, 22)
	AnimNameText.BorderColor3 = Color3.fromRGB(0, 0, 0)
	AnimNameText.LayoutOrder = 1
	AnimNameText.Position = UDim2.new(0.5795724, 0, 0, 0)
	AnimNameText.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	AnimNameText.TextColor3 = Color3.fromRGB(0, 0, 0)
	AnimNameText.Font = Enum.Font.SourceSansBold
	AnimNameText.TextScaled = true
	AnimNameText.Parent = ResultFrame
	local UIPadding4 = Instance.new("UIPadding")
	UIPadding4.PaddingLeft = UDim.new(0, 3)
	UIPadding4.PaddingRight = UDim.new(0, 3)
	UIPadding4.Parent = AnimNameText

	AnimIdText.Name = "AnimIdText"
	AnimIdText.Size = UDim2.new(0, 152, 0, 22)
	AnimIdText.BorderColor3 = Color3.fromRGB(0, 0, 0)
	AnimIdText.LayoutOrder = 1
	AnimIdText.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	AnimIdText.TextColor3 = Color3.fromRGB(0, 0, 0)
	AnimIdText.Font = Enum.Font.SourceSansBold
	AnimIdText.TextScaled = true
	AnimIdText.Parent = ResultFrame
	local UIPadding5 = Instance.new("UIPadding")
	UIPadding5.PaddingLeft = UDim.new(0, 3)
	UIPadding5.PaddingRight = UDim.new(0, 3)
	UIPadding5.Parent = AnimIdText

	AnimNameText.Text = Name
	AddHoverText(AnimNameText, "<b>AnimName:</b> "..Name.."\n<b>AnimText:</b> "..Text)

	if typeof(Id) == "table" then
		AnimIdText.Text = Id[1].." +"
		AddHoverText(AnimIdText, "<b>AnimId:</b> "..Id[1].."\n<b>Alt AnimId:</b> "..Id[2])
	else
		AnimIdText.Text = Id
		AddHoverText(AnimIdText, "<b>AnimId:</b> "..Id)
	end

	TypeText.Text = "["..Category.."]"
	local Priority = "\n<b>Priority:</b> "..(string.match(Type, "PriorLow") or string.match(Type, "PriorHigh"))
	local MinSpeed = ""
	local MaxSpeed = ""
	local AdditionalData = ""
	if string.match(Type, "Running([%d%.]+)") then
		MinSpeed = "\n<b>Minimial WalkSpeed:</b> "..string.match(Type, "Running([%d%.]+)")
	end
	if string.match(Type, "Until([%d%.]+)") then
		MaxSpeed = "\n<b>Maximal WalkSpeed:</b> "..string.match(Type, "Until([%d%.]+)")
	end
	if string.match(Type, "OnJump") then
		if AdditionalData == "" then
			AdditionalData = "\n<b>Other types:</b> OnJump"
		else
			AdditionalData = AdditionalData..", OnJump"
		end
	end
	AddHoverText(TypeText, "<b>Movement type:</b> "..Category..Priority..MinSpeed..MaxSpeed.."\n<b>Looped:</b> "..tostring(Looped)..AdditionalData)

	FadeTimeText.Text = FadeTime
	AddHoverText(FadeTimeText, "<b>Fade/Transition Time:</b> "..FadeTime)

	SpeedText.Text = Speed
	AddHoverText(SpeedText, "<b>AnimSpeed:</b> "..Speed)

	for i, Item in ipairs(BundleData) do
		if Item[1] == Name then
			Position = tonumber(i)
			PositionBox.Text = i
			ResultFrame.LayoutOrder = i
		end
	end
	AddHoverText(PositionBox, "Position in the bundle")
	PositionBox.FocusLost:Connect(function()
		local NewPos = tonumber(PositionBox.Text)
		if NewPos > #BundleData then
			PositionBox.Text = tostring(Position) 
			warn("You can't set position higher than the total number of animations!") return
		end
		for i, Item in ipairs(BundleData) do
			if Item[1] == Name then
				local MovedItem = table.remove(BundleData, Position)
				table.insert(BundleData, NewPos, MovedItem)
				Position = NewPos
				ResultFrame.LayoutOrder = i
				BundlePosEvent:Fire()
			end
		end
	end)
	BundlePosEvent.Event:Connect(function()
		for i, Item in ipairs(BundleData) do
			if Item[1] == Name then
				Position = tonumber(i)
				PositionBox.Text = i
				ResultFrame.LayoutOrder = i
			end
		end
	end)

	AddHoverText(DeleteButton, "Delete")
	DeleteButton.MouseButton1Click:Connect(function()
		ResultFrame:Destroy()
		for i, Item in ipairs(BundleData) do
			if Item[1] == Name then
				table.remove(BundleData, i)
				BundlePosEvent:Fire()
			end
		end
	end)
	BundleClearButton.MouseButton1Click:Connect(function()
		ResultFrame:Destroy()
	end)
end

function DraggingFunction(Trigger, Frame) --System originally made by Real_IceyDev (@lceyDex) and modernized by me
	local DragToggle = nil
	local DragStart = nil
	local StartPos = nil
	
	Trigger.DragStyle = Enum.UIDragDetectorDragStyle.Scriptable
	Trigger.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset

	local function updateInput(Input)
		local Delta = Input - DragStart
		local position = UDim2.new(StartPos.X.Scale, StartPos.X.Offset + Delta.X, StartPos.Y.Scale, StartPos.Y.Offset + Delta.Y)
		game:GetService('TweenService'):Create(Frame, TweenInfo.new(DragDelay), {Position = position}):Play()
	end
	Trigger.DragStart:Connect(function(input)
		IsDragging = true
		DragToggle = true
		DragStart = input
		StartPos = Frame.Position
	end)
	Trigger.DragEnd:Connect(function()
		IsDragging = false
		DragToggle = false
	end)
	Trigger.DragContinue:Connect(function(input)
		if DragToggle then
			updateInput(input)
		end
	end)
end

function AddCheckMark(Parent, Selected)
	local CheckMark = Instance.new("ImageLabel")
	CheckMark.Name = "CheckImage"
	CheckMark.AnchorPoint = Vector2.new(0, 0.5)
	CheckMark.Size = UDim2.new(0, 15, 0, 15)
	CheckMark.BorderColor3 = Color3.fromRGB(0, 0, 0)
	CheckMark.Position = UDim2.new(0, 0, 0.5, 0)
	CheckMark.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	CheckMark.ImageColor3 = Color3.fromRGB(0, 0, 0)
	CheckMark.Parent = Parent
	if Selected then
		CheckMark.Image = "rbxassetid://130396712201457"
	else
		CheckMark.Image = ""
	end
	return CheckMark
end


AnimIdDetector.Name = "AnimIdDetector"
AnimIdDetector.DisplayOrder = 100
AnimIdDetector.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
AnimIdDetector.IgnoreGuiInset = true
AnimIdDetector.ResetOnSpawn = false
if IsInStudio then --Made this as i test script mostly in Studio
	AnimIdDetector.Parent = game.Players.LocalPlayer.PlayerGui
else
	AnimIdDetector.Parent = game.CoreGui
end

-- SideFrame
SideFrame.Name = "SideFrame"
SideFrame.Parent = AnimIdDetector
SideFrame.Active = true
SideFrame.BackgroundColor3 = BgColor
SideFrame.Size = UDim2.new(0, 225, 0, 32)
SideFrame.Visible = false
SideFrame.Position = UDim2.new(0, 10, 0, 70)

local UIDragDetectorSideFrame = Instance.new("UIDragDetector")
UIDragDetectorSideFrame.Parent = SideFrame
DraggingFunction(UIDragDetectorSideFrame, SideFrame)

SideFrameTitle.Name = "SideFrameTitle"
SideFrameTitle.Parent = SideFrame
SideFrameTitle.AnchorPoint = Vector2.new(0.5, 0.5)
SideFrameTitle.BackgroundTransparency = 1
SideFrameTitle.Position = UDim2.new(0.5, 0, 0.5, 0)
SideFrameTitle.Size = UDim2.new(0, 119, 0, 31)
SideFrameTitle.Font = Enum.Font.SourceSansBold
SideFrameTitle.TextColor3 = Color3.new(1, 1, 1)
SideFrameTitle.Text = "Anim ID Detector"
SideFrameTitle.TextSize = 24
SideFrameTitle.TextStrokeTransparency = 0

SFDestroyGUI.Name = "DestroyGUI"
SFDestroyGUI.Parent = SideFrame
SFDestroyGUI.AnchorPoint = Vector2.new(1, 0.5)
SFDestroyGUI.BackgroundTransparency = 0
SFDestroyGUI.Position = UDim2.new(1, 0, 0.5, 0)
SFDestroyGUI.Size = UDim2.new(0, 32, 0, 32)
SFDestroyGUI.BackgroundColor3 = BgColor
SFDestroyGUI.Font = Enum.Font.FredokaOne
SFDestroyGUI.Text = "X"
SFDestroyGUI.TextColor3 = UiButColor
SFDestroyGUI.TextSize = 34
SFDestroyGUI.TextWrapped = true
AddHoverText(SFDestroyGUI, "Delete GUI")

OpenGUI.Name = "OpenGUI"
OpenGUI.Parent = SideFrame
OpenGUI.AnchorPoint = Vector2.new(0, 0.5)
OpenGUI.BackgroundTransparency = 0
OpenGUI.BackgroundColor3 = BgColor
OpenGUI.Position = UDim2.new(0, 0, 0.5, 0)
OpenGUI.Size = UDim2.new(0, 32, 0, 32)
OpenGUI.Image = "rbxassetid://101249930107274"
OpenGUI.ImageColor3 = UiButColor
AddHoverText(OpenGUI, "Open/Close GUI")


--MainFrame
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 434, 0, 275)
MainFrame.BackgroundTransparency = 1
MainFrame.Position = UDim2.new(0, 10, 0, 70)
MainFrame.Active = true
MainFrame.BackgroundColor3 = Color3.fromRGB(137, 165, 255)
MainFrame.Parent = AnimIdDetector

ResultsListFrame.Name = "ResultsListFrame"
ResultsListFrame.Size = UDim2.new(1, 0, 0, 205)
ResultsListFrame.Position = UDim2.new(0, 0, 0, 34)
ResultsListFrame.BackgroundColor3 = Color3.fromRGB(219, 244, 255)
ResultsListFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
ResultsListFrame.CanvasSize = UDim2.new(0, 0, 0.5, 0)
ResultsListFrame.ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0)
ResultsListFrame.ScrollBarThickness = 10
ResultsListFrame.Parent = MainFrame
AddUiPadding(ResultsListFrame,5,16,5,5)
AddUIListLayout(ResultsListFrame, {Padding = 5, SortOrder = "LayoutOrder"})

AnimObjResultsListFrame.Name = "AnimObjResultsListFrame"
AnimObjResultsListFrame.Size = UDim2.new(1, 0, 0, 205)
AnimObjResultsListFrame.Position = UDim2.new(0, 0, 0, 34)
AnimObjResultsListFrame.Visible = false
AnimObjResultsListFrame.BackgroundColor3 = Color3.fromRGB(180, 184, 255)
AnimObjResultsListFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
AnimObjResultsListFrame.CanvasSize = UDim2.new(0, 0, 0.5, 0)
AnimObjResultsListFrame.ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0)
AnimObjResultsListFrame.ScrollBarThickness = 10
AnimObjResultsListFrame.Parent = MainFrame
AddUiPadding(AnimObjResultsListFrame,5,16,5,5)
AddUIListLayout(AnimObjResultsListFrame, {Padding = 5, SortOrder = "LayoutOrder"})

AnimsCount.Parent = MainFrame
AnimsCount.Name = "AnimsCount"
AnimsCount.AnchorPoint = Vector2.new(0.5, 1)
AnimsCount.Size = UDim2.new(0, 35, 0, 17)
AnimsCount.BackgroundTransparency = 0.6
AnimsCount.Position = UDim2.new(0.5, 0, 1, -35)
AnimsCount.BorderSizePixel = 0
AnimsCount.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
AnimsCount.TextStrokeTransparency = 0
AnimsCount.TextSize = 14
AnimsCount.TextColor3 = Color3.fromRGB(255, 255, 255)
AnimsCount.Text = "0"
AnimsCount.Font = Enum.Font.SourceSansBold
AddUiPadding(AnimsCount,0,0,0,2)
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 5)
UICorner.BottomRightRadius = UDim.new(0, 0)
UICorner.BottomLeftRadius = UDim.new(0, 0)
UICorner.Parent = AnimsCount

GuiTopFrame.Name = "GuiTopFrame"
GuiTopFrame.Size = UDim2.new(1, 0, 0, 32)
GuiTopFrame.BorderColor3 = Color3.fromRGB(62, 62, 62)
GuiTopFrame.BackgroundColor3 = Color3.fromRGB(137, 165, 255)
GuiTopFrame.Parent = MainFrame

local MFUIDragDetector = Instance.new("UIDragDetector")
MFUIDragDetector.Parent = GuiTopFrame
DraggingFunction(MFUIDragDetector, MainFrame)

TipLabel.Parent = GuiTopFrame
TipLabel.AnchorPoint = Vector2.new(0.5, 0)
TipLabel.Size = UDim2.new(0, 400, 0, 42)
TipLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
TipLabel.BackgroundTransparency = 1
TipLabel.Position = UDim2.new(0.5, 0, 0, 110)
TipLabel.TextSize = 14
TipLabel.Text = "Detected animations will be shown here"
TipLabel.TextWrapped = true
TipLabel.Font = Enum.Font.SourceSansBold
TipLabel.TextTransparency = 0.7
TipLabel.TextScaled = true

task.spawn(function()
	while true do
		if ResultsListFrame:FindFirstChildOfClass("Frame") or AnimObjResultsListFrame:FindFirstChildOfClass("Frame") then
			TipLabel:Destroy()
		end
		task.wait()
	end
end)

DestroyGUI.Name = "DestroyGUI"
DestroyGUI.AnchorPoint = Vector2.new(1, 0.5)
DestroyGUI.Size = UDim2.new(0, 32, 0, 32)
DestroyGUI.Position = UDim2.new(1, 0, 0.5, 0)
DestroyGUI.BackgroundColor3 = Color3.fromRGB(137, 165, 255)
DestroyGUI.TextSize = 34
DestroyGUI.TextColor3 = Color3.fromRGB(0, 0, 0)
DestroyGUI.Text = "X"
DestroyGUI.TextWrapped = true
DestroyGUI.Font = Enum.Font.FredokaOne
DestroyGUI.Parent = GuiTopFrame
AddHoverText(DestroyGUI, "Delete GUI")

CloseGUI.Name = "CloseGUI"
CloseGUI.Parent = GuiTopFrame
CloseGUI.AnchorPoint = Vector2.new(0, 0.5)
CloseGUI.BackgroundColor3 = BgColor
CloseGUI.BackgroundTransparency = 0
CloseGUI.Position = UDim2.new(0, 0, 0.5, 0)
CloseGUI.Size = UDim2.new(0, 32, 0, 32)
CloseGUI.Image = "rbxassetid://105612912027138"
CloseGUI.ImageColor3 = UiButColor
AddHoverText(CloseGUI, "Open/Close GUI")

AnimTypeButton.Name = "AnimTypeButton"
AnimTypeButton.Parent = GuiTopFrame
AnimTypeButton.AnchorPoint = Vector2.new(0, 0.5)
AnimTypeButton.BackgroundColor3 = Color3.fromRGB(137, 165, 255)
AnimTypeButton.ImageColor3 = Color3.fromRGB(0, 0, 0)
AnimTypeButton.BackgroundTransparency = 0
AnimTypeButton.Position = UDim2.new(0, 32, 0.5, 0)
AnimTypeButton.Size = UDim2.new(0, 32, 0, 32)
AnimTypeButton.Image = "rbxassetid://88751076321975"
AddHoverText(AnimTypeButton, "Change Animation detection type (Humanoid/Animation Object)")

SaveToEmoterButton.Parent = GuiTopFrame
SaveToEmoterButton.Name = "SaveToEmoterButton"
SaveToEmoterButton.AnchorPoint = Vector2.new(0, 0.5)
SaveToEmoterButton.Size = UDim2.new(0, 32, 0, 32)
SaveToEmoterButton.Position = UDim2.new(0, 64, 0.5, 0)
SaveToEmoterButton.BackgroundColor3 = Color3.fromRGB(137, 165, 255)
SaveToEmoterButton.Image = "rbxassetid://84180020565122"
AddHoverText(SaveToEmoterButton, "Open SaveToEmoter (For users of my Emotes GUI)")

Title.Name = "Title"
Title.AnchorPoint = Vector2.new(0.5, 0.5)
Title.Size = UDim2.new(0, 119, 0, 31)
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0.5, 0, 0.5, 0)
Title.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Title.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
Title.TextStrokeTransparency = 0
Title.TextSize = 24
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Text = "Anim ID Detector"
Title.Font = Enum.Font.SourceSansBold
Title.Parent = GuiTopFrame

SettingsButton.Parent = GuiTopFrame
SettingsButton.Name = "LaunchEmoterButton"
SettingsButton.AnchorPoint = Vector2.new(1, 0.5)
SettingsButton.Size = UDim2.new(0, 32, 0, 32)
SettingsButton.Position = UDim2.new(1, -32, 0.5, 0)
SettingsButton.BackgroundColor3 = Color3.fromRGB(137, 165, 255)
SettingsButton.Image = "rbxassetid://129555881355020"
SettingsButton.ImageColor3 = Color3.fromRGB(0, 0, 0)
AddHoverText(SettingsButton, "Settings")


--GuiBottomFrame Parts
GuiBottomFrame.Name = "GuiBottomFrame"
GuiBottomFrame.AnchorPoint = Vector2.new(0, 1)
GuiBottomFrame.Size = UDim2.new(1, 0, 0, 35)
GuiBottomFrame.Position = UDim2.new(0, 0, 1, 1)
GuiBottomFrame.Active = true
GuiBottomFrame.BackgroundColor3 = Color3.fromRGB(137, 165, 255)
GuiBottomFrame.Parent = MainFrame
AddUiPadding(GuiBottomFrame,3)
AddUIListLayout(GuiBottomFrame, {Padding = 5, SortOrder = "LayoutOrder", FillDirection = "Horizontal", HorizontalAlignment = "Center", VerticalAlignment = "Center", HorizontalFlex = "Fill"})

ModelValue.Name = "ModelValue"
ModelValue.AnchorPoint = Vector2.new(0.5, 0)
ModelValue.Size = UDim2.new(0, 315, 0, 29)
ModelValue.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
ModelValue.TextWrapped = true
ModelValue.TextColor3 = Color3.fromRGB(0, 0, 0)
ModelValue.PlaceholderText = "Your Character is Default"
ModelValue.Text = ""
ModelValue.CursorPosition = -1
ModelValue.Font = Enum.Font.SourceSans
ModelValue.TextXAlignment = Enum.TextXAlignment.Left
ModelValue.ClearTextOnFocus = false
ModelValue.TextScaled = true
ModelValue.Parent = GuiBottomFrame
AddUiPadding(ModelValue,2,2)
AddHoverText(ModelValue, "Enter a name or a path to character")

ErrorMark.Visible = false
ErrorMark.Name = "ErrorMark"
ErrorMark.AnchorPoint = Vector2.new(1, 0)
ErrorMark.Size = UDim2.new(0, 15, 1, 0)
ErrorMark.BackgroundTransparency = 1
ErrorMark.Position = UDim2.new(1, 0, 0, 0)
ErrorMark.TextSize = 14
ErrorMark.TextColor3 = Color3.fromRGB(255, 0, 0)
ErrorMark.Text = "!"
ErrorMark.Font = Enum.Font.SourceSans
ErrorMark.TextScaled = true
ErrorMark.Parent = ModelValue
AddHoverText(ErrorMark, "No character found with this Name/Path.\nIf you're searching by path, make sure you wrote it correct (Example: game.Workspace.CharacterName)")

PlayerValue.Visible = false
PlayerValue.Name = "PlayerValue"
PlayerValue.Size = UDim2.new(0, 315, 0, 29)
PlayerValue.BorderSizePixel = 0
PlayerValue.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
PlayerValue.TextColor3 = Color3.fromRGB(0, 0, 0)
PlayerValue.Font = Enum.Font.SourceSans
PlayerValue.TextXAlignment = Enum.TextXAlignment.Left
PlayerValue.TextScaled = true
PlayerValue.Parent = GuiBottomFrame
AddDropdownMenu(PlayerValue, game.Players)
PlayerValue.Text = "None"
PlayerValue.OutText.Visible = false
AddUiPadding(PlayerValue,2,2)
AddHoverText(PlayerValue, "Choose player from the list")

ChangeSearchTypeButton.Name = "ChangeTypeButton"
ChangeSearchTypeButton.AnchorPoint = Vector2.new(1, 0.5)
ChangeSearchTypeButton.Size = UDim2.new(0, 0, 0, 29)
ChangeSearchTypeButton.LayoutOrder = 1
ChangeSearchTypeButton.Position = UDim2.new(1, 0, 0.5, 0)
ChangeSearchTypeButton.BackgroundColor3 = Color3.fromRGB(223, 223, 223)
ChangeSearchTypeButton.ImageRectSize = Vector2.new(72, 72)
ChangeSearchTypeButton.ScaleType = Enum.ScaleType.Fit
ChangeSearchTypeButton.ImageRectOffset = Vector2.new(293, 292)
ChangeSearchTypeButton.ImageColor3 = Color3.fromRGB(0, 0, 0)
ChangeSearchTypeButton.Image = "rbxasset://textures/ui/ImageSet/LuaApp/img_set_2x_3.png"
ChangeSearchTypeButton.Parent = GuiBottomFrame
AddHoverText(ChangeSearchTypeButton, "Change search type (Character/Player)")

CharStartButton.Name = "CharStartButton"
CharStartButton.AnchorPoint = Vector2.new(1, 0.5)
CharStartButton.Size = UDim2.new(0, 30, 0, 35)
CharStartButton.LayoutOrder = 2
CharStartButton.Position = UDim2.new(1, 0, 0.5, 0)
CharStartButton.BackgroundColor3 = Color3.fromRGB(37, 255, 26)
CharStartButton.ScaleType = Enum.ScaleType.Fit
CharStartButton.Image = "rbxassetid://8215093320"
CharStartButton.Parent = GuiBottomFrame
AddHoverText(CharStartButton, "Start/Stop detecting animations")
local UICorner3 = Instance.new("UICorner", CharStartButton)
UICorner3.CornerRadius = UDim.new(0, 0)
UICorner3.BottomRightRadius = UDim.new(0, 5)

ObjectModelValue.Name = "ObjectModelValue"
ObjectModelValue.AnchorPoint = Vector2.new(0.5, 0)
ObjectModelValue.Size = UDim2.new(0, 351, 0, 29)
ObjectModelValue.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
ObjectModelValue.TextWrapped = true
ObjectModelValue.TextColor3 = Color3.fromRGB(0, 0, 0)
ObjectModelValue.PlaceholderText = "'game' is Default"
ObjectModelValue.Text = ""
ObjectModelValue.CursorPosition = -1
ObjectModelValue.Font = Enum.Font.SourceSans
ObjectModelValue.TextXAlignment = Enum.TextXAlignment.Left
ObjectModelValue.ClearTextOnFocus = false
ObjectModelValue.TextScaled = true
ObjectModelValue.Visible = false
ObjectModelValue.Parent = GuiBottomFrame
AddHoverText(ObjectModelValue, "Enter the path to Object/Folder that contains animation objects")

ObjectErrorMark.Visible = false
ObjectErrorMark.Name = "ErrorMark"
ObjectErrorMark.AnchorPoint = Vector2.new(1, 0)
ObjectErrorMark.Size = UDim2.new(0, 15, 1, 0)
ObjectErrorMark.BackgroundTransparency = 1
ObjectErrorMark.Position = UDim2.new(1, 0, 0, 0)
ObjectErrorMark.TextSize = 14
ObjectErrorMark.TextColor3 = Color3.fromRGB(255, 0, 0)
ObjectErrorMark.Text = "!"
ObjectErrorMark.Font = Enum.Font.SourceSans
ObjectErrorMark.TextScaled = true
ObjectErrorMark.Parent = ObjectModelValue
AddHoverText(ObjectErrorMark, "No object/folder found with this path. Make sure you wrote it correct (Example: game.ReplicationStorage.AnimsObjectName)")

ObjectStartButton.Name = "ObjectStartButton"
ObjectStartButton.AnchorPoint = Vector2.new(1, 0.5)
ObjectStartButton.Size = UDim2.new(0, 35, 0, 35)
ObjectStartButton.LayoutOrder = 1
ObjectStartButton.Position = UDim2.new(1, 0, 0.5, 0)
ObjectStartButton.BackgroundColor3 = Color3.fromRGB(37, 255, 26)
ObjectStartButton.ScaleType = Enum.ScaleType.Fit
ObjectStartButton.Image = "rbxassetid://8215093320"
ObjectStartButton.Visible = false
ObjectStartButton.Parent = GuiBottomFrame
AddHoverText(ObjectStartButton, "Start/Stop detecting animations")
local UICorner3 = Instance.new("UICorner", ObjectStartButton)
UICorner3.CornerRadius = UDim.new(0, 0)
UICorner3.BottomRightRadius = UDim.new(0, 5)

ResultsClearButton.Name = "ResultsClearButton"
ResultsClearButton.Size = UDim2.new(0, 20, 0, 20)
ResultsClearButton.Position = UDim2.new(1, 2, 0, 34)
ResultsClearButton.BackgroundColor3 = Color3.fromRGB(241, 60, 0)
ResultsClearButton.ScaleType = Enum.ScaleType.Fit
ResultsClearButton.ImageColor3 = Color3.fromRGB(0, 0, 0)
ResultsClearButton.Image = "rbxassetid://14002617467"
ResultsClearButton.Parent = MainFrame
AddHoverText(ResultsClearButton, "Clear all results")

ExportButton.Parent = MainFrame
ExportButton.Name = "ExportButton"
ExportButton.ZIndex = 0
ExportButton.AnchorPoint = Vector2.new(1, 0.5)
ExportButton.Size = UDim2.new(0, 35, 0, 40)
ExportButton.Position = UDim2.new(0.9631336, 51, 0.5, 0)
ExportButton.BackgroundColor3 = Color3.fromRGB(37, 255, 26)
ExportButton.ScaleType = Enum.ScaleType.Fit
ExportButton.ImageColor3 = Color3.fromRGB(0, 0, 0)
ExportButton.Image = "rbxassetid://83856799245957"
AddHoverText(ExportButton, "Export chosen animations to .rbxm file on your device")
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 0)
UICorner.TopRightRadius = UDim.new(0, 5)
UICorner.BottomRightRadius = UDim.new(0, 5)
UICorner.Parent = ExportButton


--SettingsFrame
SettingsFrame.Parent = AnimIdDetector
SettingsFrame.Name = "SettingsFrame"
SettingsFrame.AnchorPoint = Vector2.new(0.5, 0)
SettingsFrame.Size = UDim2.new(0, 185, 0, 275)
SettingsFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
SettingsFrame.Position = MainFrame.Position + UDim2.new(0, 570, 0, 0)
SettingsFrame.BorderSizePixel = 0
SettingsFrame.BackgroundColor3 = ScrollBgColor
SettingsFrame.Visible = false

local UIShadow = Instance.new("UIShadow")
UIShadow.BlurRadius = UDim.new(0, 20)
UIShadow.Transparency = 0.5
UIShadow.Parent = SettingsFrame

local UIDragDetectorSettings = Instance.new("UIDragDetector")
UIDragDetectorSettings.Parent = SettingsFrame
DraggingFunction(UIDragDetectorSettings, SettingsFrame)

GuiName.Name = "Name"
GuiName.AnchorPoint = Vector2.new(0.5, 0)
GuiName.Size = UDim2.new(0, 0, 0, 25)
GuiName.BackgroundTransparency = 1
GuiName.Position = UDim2.new(0.5, 0, 0, 5)
GuiName.TextSize = 25
GuiName.Text = "AnimIdDetector"
GuiName.Font = Enum.Font.Highway
GuiName.TextColor3 = UiButColor
GuiName.Parent = SettingsFrame

AutorText.Name = "AutorText"
AutorText.AnchorPoint = Vector2.new(0.5, 0)
AutorText.Size = UDim2.new(0, 0, -0.025, 25)
AutorText.LayoutOrder = 1
AutorText.BackgroundTransparency = 1
AutorText.Position = UDim2.new(0.5, 0, 0, 27)
AutorText.TextSize = 17
AutorText.Text = "by Fixel"
AutorText.Font = Enum.Font.SourceSans
AutorText.TextColor3 = UiButColor
AutorText.Parent = SettingsFrame

VersionText.Parent = SettingsFrame
VersionText.Name = "VersionText"
VersionText.AnchorPoint = Vector2.new(1, 0)
VersionText.Size = UDim2.new(0.2124352, 0, -0.025, 25)
VersionText.LayoutOrder = 1
VersionText.BackgroundTransparency = 1
VersionText.Position = UDim2.new(1, -2, 0, 0)
VersionText.TextSize = 14
VersionText.Text = "V"..ScriptVersion
VersionText.TextColor3 = Color3.fromRGB(147, 147, 147)
VersionText.TextWrapped = true
VersionText.Font = Enum.Font.SourceSans
VersionText.TextXAlignment = Enum.TextXAlignment.Right
VersionText.TextYAlignment = Enum.TextYAlignment.Top

SettingsStuff.Name = "SettingsStuff"
SettingsStuff.Size = UDim2.new(1, 0, 0.648, 0)
SettingsStuff.BackgroundTransparency = 1
SettingsStuff.Position = UDim2.new(0, 0, 0.18, 0)
SettingsStuff.ScrollBarImageColor3 = UiButColor
SettingsStuff.CanvasSize = UDim2.new(0, 0, 0.5, 10)
SettingsStuff.AutomaticCanvasSize = Enum.AutomaticSize.Y
SettingsStuff.ScrollBarThickness = 3
SettingsStuff.Parent = SettingsFrame
AddUiPadding(SettingsStuff,5,8,3,5)
AddUIListLayout(SettingsStuff, {HorizontalAlignment = "Center", SortOrder = "LayoutOrder"})

local DetectDefaultAnimsOption = AddSetting(DetectDefaultAnims, "DetectDefaultAnimsOption", "Detect Default Anims", 1)
AddHoverText(DetectDefaultAnimsOption, "(Objects detection) If enabled, script will detect animations located in default AnimationHandler script")

DragDelayOption.Parent = SettingsStuff
DragDelayOption.LayoutOrder = 3
DragDelayOption.Name = "DragDelayOption"
DragDelayOption.Size = UDim2.new(1, 0, 0, 25)
DragDelayOption.BackgroundTransparency = 1
AddUIListLayout(DragDelayOption, {Padding = 5, FillDirection = "Horizontal", VerticalAlignment = "Center", SortOrder = "LayoutOrder"})
AddHoverText(DragDelayOption, "Number of drag smoothness. Еhe higher the number the smoother and slower GUI element will move. If at 0, it will move without smooth")

DragOptionText.Name = "DragOptionText"
DragOptionText.Size = UDim2.new(0, 130, 0, 25)
DragOptionText.BackgroundTransparency = 1
DragOptionText.TextSize = 14
DragOptionText.TextColor3 = UiButColor
DragOptionText.Text = "Drag Smoothness"
DragOptionText.Font = Enum.Font.SourceSans
DragOptionText.TextXAlignment = Enum.TextXAlignment.Left
DragOptionText.Parent = DragDelayOption
AddUiPadding(DragOptionText,0,0,0,2)

DelayNumBox.Size = UDim2.new(0, 35, 0, 20)
DelayNumBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
DelayNumBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
DelayNumBox.TextSize = 14
DelayNumBox.TextColor3 = Color3.fromRGB(0, 0, 0)
DelayNumBox.ClearTextOnFocus = false
DelayNumBox.Text = DragDelay
DelayNumBox.PlaceholderText = "0"
DelayNumBox.CursorPosition = -1
DelayNumBox.Font = Enum.Font.SourceSans
DelayNumBox.Parent = DragDelayOption

MoreButtonsFrame.Parent = SettingsFrame
MoreButtonsFrame.Name = "MoreButtonsFrame"
MoreButtonsFrame.Interactable = true
MoreButtonsFrame.AnchorPoint = Vector2.new(0, 1)
MoreButtonsFrame.Size = UDim2.new(1, 0, 0, 50)
MoreButtonsFrame.BackgroundTransparency = 1
MoreButtonsFrame.Position = UDim2.new(0, 0, 1, 0)
AddUIListLayout(MoreButtonsFrame, {FillDirection = "Horizontal", HorizontalAlignment = "Center", VerticalAlignment = "Center", SortOrder = "LayoutOrder", Padding = 22})

SaveSettingsButton.Name = "SaveSettingsButton"
SaveSettingsButton.Size = UDim2.new(0, 35, 0, 35)
SaveSettingsButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
SaveSettingsButton.BorderSizePixel = 0
SaveSettingsButton.BackgroundColor3 = ButtonCol
SaveSettingsButton.Image = "rbxassetid://11768914234"
SaveSettingsButton.ImageColor3 = UiButColor
SaveSettingsButton.Parent = MoreButtonsFrame
AddHoverText(SaveSettingsButton, "Doesn't work for now")

LaunchEmoterButton.Name = "LaunchIdDetectorButton"
LaunchEmoterButton.Size = UDim2.new(0, 35, 0, 35)
LaunchEmoterButton.BackgroundColor3 = ButtonCol
LaunchEmoterButton.Image = "rbxassetid://87633233506740"
LaunchEmoterButton.Parent = MoreButtonsFrame
AddHoverText(LaunchEmoterButton, "Launch Emoter (Emotes GUI by me)")

GithubLinkButton.Name = "GithubLinkButton"
GithubLinkButton.Size = UDim2.new(0, 35, 0, 35)
GithubLinkButton.BackgroundColor3 = ButtonCol
GithubLinkButton.Image = "rbxassetid://133448000957069"
GithubLinkButton.ImageColor3 = UiButColor
GithubLinkButton.Parent = MoreButtonsFrame
AddHoverText(GithubLinkButton, "Get the Github for Tutorials and more Info! (Copy Link)")


--SaveToEmoterFrame
SaveToEmoterFrame.Visible = false
SaveToEmoterFrame.Parent = AnimIdDetector
SaveToEmoterFrame.Name = "SaveToEmoterFrame"
SaveToEmoterFrame.ZIndex = 5
SaveToEmoterFrame.AnchorPoint = Vector2.new(0, 0)
SaveToEmoterFrame.Size = UDim2.new(0, 434, 0, 133)
SaveToEmoterFrame.Position = MainFrame.Position + UDim2.new(0,0,0,MainFrame.Size.Y.Offset + 7)
SaveToEmoterFrame.BorderSizePixel = 0
SaveToEmoterFrame.BackgroundTransparency = 1

STEFGuiTopFrame.Name = "STEFGuiTopFrame"
STEFGuiTopFrame.Size = UDim2.new(1, 0, 0, 25)
STEFGuiTopFrame.BorderColor3 = Color3.fromRGB(62, 62, 62)
STEFGuiTopFrame.BackgroundColor3 = Color3.fromRGB(137, 165, 255)
STEFGuiTopFrame.Parent = SaveToEmoterFrame
local UICorner = Instance.new("UICorner", STEFGuiTopFrame)
UICorner.CornerRadius = UDim.new(0, 5)
UICorner.BottomRightRadius = UDim.new(0, 0)
UICorner.BottomLeftRadius = UDim.new(0, 0)

local STEFDragDetector = Instance.new("UIDragDetector", STEFGuiTopFrame)
STEFDragDetector.Parent = STEFGuiTopFrame
DraggingFunction(STEFDragDetector, SaveToEmoterFrame)

STETitle.Name = "Title"
STETitle.Size = UDim2.new(0, 120, 1, 0)
STETitle.BackgroundTransparency = 1
STETitle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
STETitle.TextStrokeTransparency = 0
STETitle.TextSize = 20
STETitle.TextColor3 = Color3.fromRGB(255, 255, 255)
STETitle.Text = "SaveToEmoter"
STETitle.Font = Enum.Font.SourceSansBold
STETitle.Parent = STEFGuiTopFrame

GeneralPageButton.Name = "GeneralPageButton"
GeneralPageButton.AnchorPoint = Vector2.new(1, 0.5)
GeneralPageButton.Size = UDim2.new(0, 70, 1, 0)
GeneralPageButton.Position = UDim2.new(1, -70, 0.5, 0)
GeneralPageButton.BorderSizePixel = 2
GeneralPageButton.BackgroundColor3 = Color3.fromRGB(137, 165, 255)
GeneralPageButton.TextSize = 20
GeneralPageButton.TextColor3 = Color3.fromRGB(0, 0, 0)
GeneralPageButton.TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
GeneralPageButton.TextStrokeTransparency = 0
GeneralPageButton.Text = "Default"
GeneralPageButton.TextWrapped = true
GeneralPageButton.Font = Enum.Font.SourceSansBold
GeneralPageButton.Parent = STEFGuiTopFrame

BundlePageButton.Name = "BundlePageButton"
BundlePageButton.AnchorPoint = Vector2.new(1, 0.5)
BundlePageButton.Size = UDim2.new(0, 70, 1, 0)
BundlePageButton.Position = UDim2.new(1, 0, 0.5, 0)
BundlePageButton.BackgroundColor3 = Color3.fromRGB(137, 165, 255)
BundlePageButton.TextSize = 20
BundlePageButton.TextColor3 = Color3.fromRGB(0, 0, 0)
BundlePageButton.TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
BundlePageButton.Text = "Bundle"
BundlePageButton.TextWrapped = true
BundlePageButton.Font = Enum.Font.SourceSansBold
BundlePageButton.Parent = STEFGuiTopFrame
local UICorner1 = Instance.new("UICorner")
UICorner1.CornerRadius = UDim.new(0, 0)
UICorner1.TopRightRadius = UDim.new(0, 5)
UICorner1.Parent = BundlePageButton


--GeneralFrame
GeneralFrame.Parent = SaveToEmoterFrame
GeneralFrame.Name = "GeneralFrame"
GeneralFrame.Size = UDim2.new(1, 0, 1, -27)
GeneralFrame.Position = UDim2.new(0, 0, 0, 27)
GeneralFrame.BorderSizePixel = 0
GeneralFrame.BackgroundColor3 = Color3.fromRGB(240, 255, 255)

TextsFrame.Name = "TextsFrame"
TextsFrame.ZIndex = -1
TextsFrame.Size = UDim2.new(0, 201, 1, 0)
TextsFrame.BackgroundTransparency = 1
TextsFrame.Parent = GeneralFrame
AddUiPadding(TextsFrame,3,3,3,3)

ObjectNameBox.Name = "ObjectNameBox"
ObjectNameBox.Size = UDim2.new(0, 195, 0, 30)
ObjectNameBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
ObjectNameBox.Position = UDim2.new(-0.1481028, 0, -0.03, 0)
ObjectNameBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
ObjectNameBox.TextSize = 14
ObjectNameBox.TextColor3 = Color3.fromRGB(0, 0, 0)
ObjectNameBox.Text = "AnimName"
ObjectNameBox.PlaceholderText = "Button name"
ObjectNameBox.Font = Enum.Font.SourceSansBold
ObjectNameBox.ClearTextOnFocus = false
ObjectNameBox.TextScaled = true
ObjectNameBox.Parent = TextsFrame
AddHoverText(ObjectNameBox, "Name of Animation and its button. This value is used in EmoteWheel and other things. HIGHLY recommended to avoid Spaces here. <b>Make sure</b> that name is not repeated with other emotes")

TextNameBox.Name = "TextNameBox"
TextNameBox.Size = UDim2.new(0, 195, 0, 30)
TextNameBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextNameBox.LayoutOrder = 1
TextNameBox.Position = UDim2.new(0, 0, 0.3543689, 0)
TextNameBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TextNameBox.TextSize = 14
TextNameBox.TextColor3 = Color3.fromRGB(0, 0, 0)
TextNameBox.Text = "AnimText"
TextNameBox.PlaceholderText = "Button text"
TextNameBox.CursorPosition = -1
TextNameBox.Font = Enum.Font.SourceSansBold
TextNameBox.ClearTextOnFocus = false
TextNameBox.TextScaled = true
TextNameBox.Parent = TextsFrame
AddHoverText(TextNameBox, "Text on a Animation Button")

AnimIdBox.Name = "AnimIdBox"
AnimIdBox.Size = UDim2.new(0, 195, 0, 30)
AnimIdBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
AnimIdBox.LayoutOrder = 4
AnimIdBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
AnimIdBox.TextSize = 14
AnimIdBox.TextColor3 = Color3.fromRGB(0, 0, 0)
AnimIdBox.Text = ""
AnimIdBox.PlaceholderText = "Animation Id"
AnimIdBox.CursorPosition = -1
AnimIdBox.Font = Enum.Font.SourceSansBold
AnimIdBox.ClearTextOnFocus = false
AnimIdBox.TextScaled = true
AnimIdBox.Parent = TextsFrame
AddUIListLayout(TextsFrame, {FillDirection = "Horizontal", SortOrder = "LayoutOrder", Wraps = true, VerticalFlex = "SpaceBetween"})
AddHoverText(AnimIdBox, "Animation Id")

NumbersFrame.Name = "NumbersFrame"
NumbersFrame.ZIndex = -1
NumbersFrame.AnchorPoint = Vector2.new(1, 0)
NumbersFrame.Size = UDim2.new(0, 176, 0, 36)
NumbersFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
NumbersFrame.BackgroundTransparency = 1
NumbersFrame.Position = UDim2.new(0, 382, 0, 0)
NumbersFrame.BorderSizePixel = 0
NumbersFrame.BackgroundColor3 = Color3.fromRGB(240, 255, 255)
NumbersFrame.Parent = GeneralFrame
AddUiPadding(NumbersFrame,0,2,3,3)

LayoutBox.Name = "LayoutBox"
LayoutBox.Size = UDim2.new(0, 29, 1, 0)
LayoutBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
LayoutBox.LayoutOrder = 3
LayoutBox.Position = UDim2.new(0.5898618, 0, 0, 0)
LayoutBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
LayoutBox.TextSize = 14
LayoutBox.TextColor3 = Color3.fromRGB(0, 0, 0)
LayoutBox.Text = "1"
LayoutBox.CursorPosition = -1
LayoutBox.Font = Enum.Font.SourceSansBold
LayoutBox.ClearTextOnFocus = false
LayoutBox.TextScaled = true
LayoutBox.Parent = NumbersFrame
AddHoverText(LayoutBox, "Category number (1-Dances, 2-Actions, 3-Walk&Run, 4-Poses&Idles, 5-Other, 6-Attack)")

FadeTimeBox.Name = "FadeTimeBox"
FadeTimeBox.Size = UDim2.new(0, 57, 1, 0)
FadeTimeBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
FadeTimeBox.LayoutOrder = 5
FadeTimeBox.Position = UDim2.new(0.1302317, 0, 0, 0)
FadeTimeBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
FadeTimeBox.TextSize = 14
FadeTimeBox.TextColor3 = Color3.fromRGB(0, 0, 0)
FadeTimeBox.Text = ".1"
FadeTimeBox.CursorPosition = -1
FadeTimeBox.Font = Enum.Font.SourceSansBold
FadeTimeBox.ClearTextOnFocus = false
FadeTimeBox.TextScaled = true
FadeTimeBox.Parent = NumbersFrame
AddHoverText(FadeTimeBox, "Fade Time of animation")

AnimSpeedBox.Name = "AnimSpeedBox"
AnimSpeedBox.Size = UDim2.new(0, 87, 1, 0)
AnimSpeedBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
AnimSpeedBox.LayoutOrder = 6
AnimSpeedBox.Position = UDim2.new(0.3637507, 0, 0, 0)
AnimSpeedBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
AnimSpeedBox.TextSize = 14
AnimSpeedBox.TextColor3 = Color3.fromRGB(0, 0, 0)
AnimSpeedBox.Text = "1"
AnimSpeedBox.CursorPosition = -1
AnimSpeedBox.Font = Enum.Font.SourceSansBold
AnimSpeedBox.ClearTextOnFocus = false
AnimSpeedBox.TextScaled = true
AnimSpeedBox.Parent = NumbersFrame
AddUIListLayout(NumbersFrame, {FillDirection = "Horizontal", SortOrder = "LayoutOrder", Wraps = true, VerticalFlex = "SpaceBetween"})
AddHoverText(AnimSpeedBox, "Animation Speed")

ChoosableFrame.Parent = GeneralFrame
ChoosableFrame.Name = "ChoosableFrame"
ChoosableFrame.ZIndex = -1
ChoosableFrame.AnchorPoint = Vector2.new(0, 1)
ChoosableFrame.Size = UDim2.new(0, 179, 0, 93)
ChoosableFrame.Position = UDim2.new(0, 203, 0, 131)
ChoosableFrame.BackgroundColor3 = Color3.fromRGB(240, 255, 255)
AddUiPadding(ChoosableFrame,0,0,0,3)

ScrollingFrameBox.Name = "ScrollingFrameBox"
ScrollingFrameBox.Size = UDim2.new(0, 53, 0, 63)
ScrollingFrameBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
ScrollingFrameBox.Position = UDim2.new(0, 3, 0, 3)
ScrollingFrameBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
ScrollingFrameBox.Parent = ChoosableFrame
AddUiPadding(ScrollingFrameBox,4)
AddUIListLayout(ScrollingFrameBox, {VerticalAlignment = "Center", SortOrder = "LayoutOrder"})
AddHoverText(ScrollingFrameBox, "Scrolling frame animation will be shown in (SPECific is recomended)")

R6Button.Name = "R6Button"
R6Button.Size = UDim2.new(1, 0, 0, 20)
R6Button.BackgroundTransparency = 1
R6Button.TextTransparency = 1
R6Button.Parent = ScrollingFrameBox
AddCheckMark(R6Button)
AddUIListLayout(R6Button, {Padding = 5, FillDirection = "Horizontal", SortOrder = "LayoutOrder", VerticalAlignment = "Center"})

local R6ButTextLabel = Instance.new("TextLabel")
R6ButTextLabel.Size = UDim2.new(0.9500334, -10, 0, 25)
R6ButTextLabel.BackgroundTransparency = 1
R6ButTextLabel.Position = UDim2.new(0.115608, 0, 0, 0)
R6ButTextLabel.TextSize = 14
R6ButTextLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
R6ButTextLabel.Text = "R6"
R6ButTextLabel.Font = Enum.Font.SourceSans
R6ButTextLabel.TextXAlignment = Enum.TextXAlignment.Left
R6ButTextLabel.Parent = R6Button
AddUiPadding(R6ButTextLabel,0,0,0,2)

R15Button.Name = "R15Button"
R15Button.Size = UDim2.new(1, 0, 0, 20)
R15Button.BackgroundTransparency = 1
R15Button.TextTransparency = 1
R15Button.Parent = ScrollingFrameBox
AddCheckMark(R15Button)
AddUIListLayout(R15Button, {Padding = 5, FillDirection = "Horizontal", SortOrder = "LayoutOrder", VerticalAlignment = "Center"})

local TextLabel1 = Instance.new("TextLabel")
TextLabel1.Size = UDim2.new(0.9500334, -10, 0, 25)
TextLabel1.BackgroundTransparency = 1
TextLabel1.Position = UDim2.new(0.115608, 0, 0, 0)
TextLabel1.TextSize = 14
TextLabel1.TextColor3 = Color3.fromRGB(0, 0, 0)
TextLabel1.Text = "R15"
TextLabel1.Font = Enum.Font.SourceSans
TextLabel1.TextXAlignment = Enum.TextXAlignment.Left
TextLabel1.Parent = R15Button
AddUiPadding(TextLabel1,0,0,0,2)

SpecificButton.Name = "SpecificButton"
SpecificButton.Size = UDim2.new(1, 0, 0, 20)
SpecificButton.LayoutOrder = 2
SpecificButton.BackgroundTransparency = 1
SpecificButton.TextTransparency = 1
SpecificButton.Parent = ScrollingFrameBox
AddCheckMark(SpecificButton, true)
AddUIListLayout(SpecificButton, {Padding = 5, FillDirection = "Horizontal", SortOrder = "LayoutOrder", VerticalAlignment = "Center"})

local TextLabel2 = Instance.new("TextLabel")
TextLabel2.Size = UDim2.new(0.9500334, -10, 0, 25)
TextLabel2.BackgroundTransparency = 1
TextLabel2.TextSize = 14
TextLabel2.TextColor3 = Color3.fromRGB(0, 0, 0)
TextLabel2.Text = "Spec"
TextLabel2.Font = Enum.Font.SourceSans
TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
TextLabel2.Parent = SpecificButton
AddUiPadding(TextLabel2,0,0,0,2)

PriorityBox.Name = "PriorityBox"
PriorityBox.Size = UDim2.new(0, 116, 0, 21)
PriorityBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
PriorityBox.LayoutOrder = 1
PriorityBox.Position = UDim2.new(0, 60, 0, 3)
PriorityBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
PriorityBox.Parent = ChoosableFrame
AddUiPadding(PriorityBox,3)
AddHoverText(PriorityBox, "Priority of animation")

LowButton.Name = "LowButton"
LowButton.Size = UDim2.new(1, 0, 0, 20)
LowButton.BackgroundTransparency = 1
LowButton.TextTransparency = 1
LowButton.Parent = PriorityBox
AddCheckMark(LowButton, true)
AddUIListLayout(LowButton, {Padding = 5, FillDirection = "Horizontal", SortOrder = "LayoutOrder", VerticalAlignment = "Center"})

local TextLabel4 = Instance.new("TextLabel")
TextLabel4.Size = UDim2.new(0.9500334, -10, 0, 25)
TextLabel4.BackgroundTransparency = 1
TextLabel4.TextSize = 14
TextLabel4.TextColor3 = Color3.fromRGB(0, 0, 0)
TextLabel4.Text = "Low"
TextLabel4.Font = Enum.Font.SourceSans
TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
TextLabel4.Parent = LowButton
AddUiPadding(TextLabel4,0,0,0,2)

HighButton.Name = "HighButton"
HighButton.Size = UDim2.new(1, 0, 0, 20)
HighButton.BackgroundTransparency = 1
HighButton.TextTransparency = 1
HighButton.Parent = PriorityBox
AddCheckMark(HighButton)
AddUIListLayout(HighButton, {Padding = 5, FillDirection = "Horizontal", SortOrder = "LayoutOrder", VerticalAlignment = "Center"})

local TextLabel5 = Instance.new("TextLabel")
TextLabel5.Size = UDim2.new(0.9500334, -10, 0, 25)
TextLabel5.BackgroundTransparency = 1
TextLabel5.TextSize = 14
TextLabel5.TextColor3 = Color3.fromRGB(0, 0, 0)
TextLabel5.Text = "High"
TextLabel5.Font = Enum.Font.SourceSans
TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
TextLabel5.Parent = HighButton
AddUiPadding(TextLabel5,0,0,0,2)

AddUIListLayout(PriorityBox, {FillDirection = "Horizontal", VerticalAlignment = "Center", SortOrder = "LayoutOrder", HorizontalFlex = "Fill"})

LoopBox.Name = "LoopBox"
LoopBox.Size = UDim2.new(0, 53, 0, 20)
LoopBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
LoopBox.LayoutOrder = 2
LoopBox.Position = UDim2.new(0, 3, 0, 70)
LoopBox.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
LoopBox.ScaleType = Enum.ScaleType.Fit
LoopBox.ImageColor3 = Color3.fromRGB(0, 0, 0)
LoopBox.Image = "rbxassetid://127077202039990"
LoopBox.Parent = ChoosableFrame
AddHoverText(LoopBox, "Make animation looped")

PausedBox.Name = "PausedBox"
PausedBox.Size = UDim2.new(0, 116, 0, 21)
PausedBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
PausedBox.LayoutOrder = 1
PausedBox.Position = UDim2.new(0, 60, 0, 25)
PausedBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
PausedBox.Parent = ChoosableFrame
AddUiPadding(PausedBox,3)
AddHoverText(PausedBox, "Animation will automatically stop on selected TimePosition. (Default is 1)")

PauseButton.Name = "PauseButton"
PauseButton.Size = UDim2.new(1, 0, 1, 0)
PauseButton.BackgroundTransparency = 1
PauseButton.TextTransparency = 1
PauseButton.Parent = PausedBox
AddCheckMark(PauseButton)
AddUIListLayout(PauseButton, {Padding = 5, FillDirection = "Horizontal", SortOrder = "LayoutOrder", VerticalAlignment = "Center"})

local TextLabel3 = Instance.new("TextLabel")
TextLabel3.Size = UDim2.new(0.5176986, -10, 0, 25)
TextLabel3.BackgroundTransparency = 1
TextLabel3.TextSize = 14
TextLabel3.TextColor3 = Color3.fromRGB(0, 0, 0)
TextLabel3.Text = "Pause"
TextLabel3.Font = Enum.Font.SourceSans
TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
TextLabel3.Parent = PauseButton
AddUiPadding(TextLabel3,0,0,0,2)

PausedTextBox.Name = "PausedTextBox"
PausedTextBox.Size = UDim2.new(0, 39, 1, 0)
PausedTextBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
PausedTextBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
PausedTextBox.TextSize = 14
PausedTextBox.TextColor3 = Color3.fromRGB(0, 0, 0)
PausedTextBox.PlaceholderText = "1"
PausedTextBox.Text = ""
PausedTextBox.CursorPosition = -1
PausedTextBox.Font = Enum.Font.SourceSans
PausedTextBox.ClearTextOnFocus = false
PausedTextBox.TextScaled = true
PausedTextBox.Parent = PauseButton

AddUIListLayout(PausedBox, {FillDirection = "Horizontal", VerticalAlignment = "Center", SortOrder = "LayoutOrder", HorizontalFlex = "Fill"})

RunningBox.Name = "RunningBox"
RunningBox.Size = UDim2.new(0, 116, 0, 21)
RunningBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
RunningBox.LayoutOrder = 1
RunningBox.Position = UDim2.new(0, 60, 0, 47)
RunningBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
RunningBox.Parent = ChoosableFrame
AddUiPadding(RunningBox,3)
AddHoverText(RunningBox, "'Running' animation type. Number is a minimum WalkSpeed needed for animation to play (Default is 0)")

RunningButton.Name = "RunningButton"
RunningButton.Size = UDim2.new(1, 0, 1, 0)
RunningButton.BackgroundTransparency = 1
RunningButton.TextTransparency = 1
RunningButton.Parent = RunningBox
AddCheckMark(RunningButton)
AddUIListLayout(RunningButton, {Padding = 5, FillDirection = "Horizontal", SortOrder = "LayoutOrder", VerticalAlignment = "Center"})

local TextLabel6 = Instance.new("TextLabel")
TextLabel6.Size = UDim2.new(0.5176986, -10, 0, 25)
TextLabel6.BackgroundTransparency = 1
TextLabel6.TextSize = 14
TextLabel6.TextColor3 = Color3.fromRGB(0, 0, 0)
TextLabel6.Text = "Running"
TextLabel6.Font = Enum.Font.SourceSans
TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
TextLabel6.Parent = RunningButton
AddUiPadding(TextLabel6,0,0,0,2)

RunningTextBox.Name = "RunningTextBox"
RunningTextBox.Size = UDim2.new(0, 39, 1, 0)
RunningTextBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
RunningTextBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
RunningTextBox.TextSize = 14
RunningTextBox.TextColor3 = Color3.fromRGB(0, 0, 0)
RunningTextBox.PlaceholderText = "0"
RunningTextBox.Text = ""
RunningTextBox.CursorPosition = -1
RunningTextBox.Font = Enum.Font.SourceSans
RunningTextBox.ClearTextOnFocus = false
RunningTextBox.TextScaled = true
RunningTextBox.Parent = RunningButton

AddUIListLayout(RunningBox, {FillDirection = "Horizontal", VerticalAlignment = "Center", SortOrder = "LayoutOrder", HorizontalFlex = "Fill"})

IdleBox.Name = "IdleBox"
IdleBox.Size = UDim2.new(0, 116, 0, 21)
IdleBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
IdleBox.LayoutOrder = 1
IdleBox.Position = UDim2.new(0, 60, 0, 69)
IdleBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
IdleBox.Parent = ChoosableFrame
AddUiPadding(IdleBox,3)
AddHoverText(IdleBox, "'Idle' animation type")

IdleButton.Name = "IdleButton"
IdleButton.Size = UDim2.new(1, 0, 1, 0)
IdleButton.BackgroundTransparency = 1
IdleButton.TextTransparency = 1
IdleButton.Parent = IdleBox
AddCheckMark(IdleButton)
AddUIListLayout(IdleButton, {Padding = 5, FillDirection = "Horizontal", SortOrder = "LayoutOrder", VerticalAlignment = "Center"})

local TextLabel7 = Instance.new("TextLabel")
TextLabel7.BackgroundTransparency = 1
TextLabel7.Position = UDim2.new(0.1769901, 0, -0.0952381, 0)
TextLabel7.TextSize = 14
TextLabel7.TextColor3 = Color3.fromRGB(0, 0, 0)
TextLabel7.Text = "Idle"
TextLabel7.Font = Enum.Font.SourceSans
TextLabel7.TextXAlignment = Enum.TextXAlignment.Left
TextLabel7.Parent = IdleButton
AddUiPadding(TextLabel7,0,0,0,2)
AddUIListLayout(IdleBox, {FillDirection = "Horizontal", SortOrder = "LayoutOrder", VerticalAlignment = "Center", HorizontalFlex = "Fill"})

PlayableAnimSaveButton.Name = "PlayableAnimSaveButton"
PlayableAnimSaveButton.AnchorPoint = Vector2.new(1, 0)
PlayableAnimSaveButton.Size = UDim2.new(0, 50, 0, 25)
PlayableAnimSaveButton.LayoutOrder = 1
PlayableAnimSaveButton.Position = UDim2.new(1, 0, 0, 0)
PlayableAnimSaveButton.BackgroundColor3 = Color3.fromRGB(37, 255, 26)
PlayableAnimSaveButton.ScaleType = Enum.ScaleType.Fit
PlayableAnimSaveButton.Image = "rbxassetid://6087549875"
PlayableAnimSaveButton.Parent = GeneralFrame
AddHoverText(PlayableAnimSaveButton, "Save anim to play it in Emoter")

DefaultAnimSaveButton.Name = "DefaultAnimSaveButton"
DefaultAnimSaveButton.AnchorPoint = Vector2.new(1, 0.5)
DefaultAnimSaveButton.Size = UDim2.new(0, 50, 0, 25)
DefaultAnimSaveButton.LayoutOrder = 1
DefaultAnimSaveButton.Position = UDim2.new(1, 0, 0.3584906, 0)
DefaultAnimSaveButton.BackgroundColor3 = Color3.fromRGB(99, 102, 255)
DefaultAnimSaveButton.ScaleType = Enum.ScaleType.Fit
DefaultAnimSaveButton.Image = "rbxassetid://6087549875"
DefaultAnimSaveButton.Parent = GeneralFrame
AddHoverText(DefaultAnimSaveButton, "Save anim to DefaultAnims Blacklist")

ToolIdleSaveButton.Name = "ToolIdleSaveButton"
ToolIdleSaveButton.AnchorPoint = Vector2.new(1, 0.5)
ToolIdleSaveButton.Size = UDim2.new(0, 50, 0, 25)
ToolIdleSaveButton.LayoutOrder = 1
ToolIdleSaveButton.Position = UDim2.new(1, 0, 0.6132075, 0)
ToolIdleSaveButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
ToolIdleSaveButton.ScaleType = Enum.ScaleType.Fit
ToolIdleSaveButton.Image = "rbxassetid://6087549875"
ToolIdleSaveButton.Parent = GeneralFrame
AddHoverText(ToolIdleSaveButton, "Save anim to ToolIdleAnims Whitelist")

ToolActionSaveButton.Name = "ToolActionSaveButton"
ToolActionSaveButton.AnchorPoint = Vector2.new(1, 1)
ToolActionSaveButton.Size = UDim2.new(0, 50, 0, 25)
ToolActionSaveButton.LayoutOrder = 1
ToolActionSaveButton.Position = UDim2.new(1, 0, 1, -1)
ToolActionSaveButton.BackgroundColor3 = Color3.fromRGB(255, 238, 0)
ToolActionSaveButton.ScaleType = Enum.ScaleType.Fit
ToolActionSaveButton.Image = "rbxassetid://6087549875"
ToolActionSaveButton.Parent = GeneralFrame
AddHoverText(ToolActionSaveButton, "Save anim to ToolActionAnims Whitelist")


--BundleFrame
BundlesFrame.Parent = SaveToEmoterFrame
BundlesFrame.Name = "BundlesFrame"
BundlesFrame.Size = UDim2.new(1, 0, 1, -27)
BundlesFrame.Position = UDim2.new(0, 0, 0, 27)
BundlesFrame.BorderSizePixel = 0
BundlesFrame.BackgroundColor3 = Color3.fromRGB(240, 255, 255)
BundlesFrame.Visible = false

BFTextsFrame.Name = "BFTextsFrame"
BFTextsFrame.ZIndex = -1
BFTextsFrame.Size = UDim2.new(0, 201, 1, 0)
BFTextsFrame.BackgroundTransparency = 1
BFTextsFrame.Parent = BundlesFrame

BFObjectNameBox.Name = "BFObjectNameBox"
BFObjectNameBox.Size = UDim2.new(0, 195, 0, 24)
BFObjectNameBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
BFObjectNameBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
BFObjectNameBox.TextSize = 14
BFObjectNameBox.TextColor3 = Color3.fromRGB(0, 0, 0)
BFObjectNameBox.PlaceholderText = "Button name"
BFObjectNameBox.Text = "AnimName"
BFObjectNameBox.Font = Enum.Font.SourceSansBold
BFObjectNameBox.ClearTextOnFocus = false
BFObjectNameBox.TextScaled = true
BFObjectNameBox.Parent = BFTextsFrame
AddHoverText(BFObjectNameBox, "Name of Animation and its button. This value is used fin EmoteWheel and other things. HIGHLY recommended to avoid Spaces here. <b>Make sure</b> that name is not repeated with other animations INSIDE your bundle")

BFTextNameBox.Name = "BFTextNameBox"
BFTextNameBox.Size = UDim2.new(0, 195, 0, 24)
BFTextNameBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
BFTextNameBox.LayoutOrder = 1
BFTextNameBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
BFTextNameBox.TextSize = 14
BFTextNameBox.TextColor3 = Color3.fromRGB(0, 0, 0)
BFTextNameBox.PlaceholderText = "Button text"
BFTextNameBox.Text = "AnimText"
BFTextNameBox.Font = Enum.Font.SourceSansBold
BFTextNameBox.ClearTextOnFocus = false
BFTextNameBox.TextScaled = true
BFTextNameBox.Parent = BFTextsFrame
AddHoverText(BFTextNameBox, "Text on a Animation Button")

BFAnimIdBox.Name = "BFAnimIdBox"
BFAnimIdBox.Size = UDim2.new(0, 195, 0, 24)
BFAnimIdBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
BFAnimIdBox.LayoutOrder = 4
BFAnimIdBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
BFAnimIdBox.TextSize = 14
BFAnimIdBox.TextColor3 = Color3.fromRGB(0, 0, 0)
BFAnimIdBox.PlaceholderText = "Animation Id"
BFAnimIdBox.Text = ""
BFAnimIdBox.CursorPosition = -1
BFAnimIdBox.Font = Enum.Font.SourceSansBold
BFAnimIdBox.ClearTextOnFocus = false
BFAnimIdBox.TextScaled = true
BFAnimIdBox.Parent = BFTextsFrame
AddUIListLayout(BFTextsFrame, {Padding = 4, FillDirection = "Horizontal", SortOrder = "LayoutOrder", Wraps = true})
AddHoverText(BFAnimIdBox, "Id of animation")

BFAltAnimIdBox.Name = "BFAltAnimIdBox"
BFAltAnimIdBox.Size = UDim2.new(0, 195, 0, 15)
BFAltAnimIdBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
BFAltAnimIdBox.LayoutOrder = 4
BFAltAnimIdBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
BFAltAnimIdBox.TextSize = 14
BFAltAnimIdBox.TextColor3 = Color3.fromRGB(0, 0, 0)
BFAltAnimIdBox.PlaceholderText = "Alt Animation Id (Idle)"
BFAltAnimIdBox.Text = ""
BFAltAnimIdBox.Font = Enum.Font.SourceSansBold
BFAltAnimIdBox.ClearTextOnFocus = false
BFAltAnimIdBox.TextScaled = true
BFAltAnimIdBox.Parent = BFTextsFrame
AddUiPadding(BFTextsFrame,3,2,3,3)
AddHoverText(BFAltAnimIdBox, "Id of ALT animation which will play with 1/10 chance (like in original Default script). <b>Made ONLY for Idle type</b>")

BFNumbersFrame.Name = "BFNumbersFrame"
BFNumbersFrame.AnchorPoint = Vector2.new(1, 0)
BFNumbersFrame.Size = UDim2.new(0, 176, 0, 33)
BFNumbersFrame.BackgroundTransparency = 1
BFNumbersFrame.Position = UDim2.new(0, 382, 0, 0)
BFNumbersFrame.BorderSizePixel = 0
BFNumbersFrame.BackgroundColor3 = Color3.fromRGB(240, 255, 255)
BFNumbersFrame.Parent = BundlesFrame

BFFadeTimeBox.Name = "BFFadeTimeBox"
BFFadeTimeBox.Size = UDim2.new(0, 86, 0, 25)
BFFadeTimeBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
BFFadeTimeBox.LayoutOrder = 5
BFFadeTimeBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
BFFadeTimeBox.TextSize = 14
BFFadeTimeBox.TextColor3 = Color3.fromRGB(0, 0, 0)
BFFadeTimeBox.Text = ".1"
BFFadeTimeBox.Font = Enum.Font.SourceSansBold
BFFadeTimeBox.ClearTextOnFocus = false
BFFadeTimeBox.TextScaled = true
BFFadeTimeBox.Parent = BFNumbersFrame
AddHoverText(BFFadeTimeBox, "Fade/Transition time of animation. Works ONLY for 'Running' and 'Idle' types.\n<b>Recommended</b> value is .1 (0.1) for R6 Rig and .2 (0.2) or .19 for R15 Rig")

BFAnimSpeedBox.Name = "BFAnimSpeedBox"
BFAnimSpeedBox.Size = UDim2.new(0, 86, 0, 25)
BFAnimSpeedBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
BFAnimSpeedBox.LayoutOrder = 6
BFAnimSpeedBox.Position = UDim2.new(0.3637507, 0, 0, 0)
BFAnimSpeedBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
BFAnimSpeedBox.TextSize = 14
BFAnimSpeedBox.TextColor3 = Color3.fromRGB(0, 0, 0)
BFAnimSpeedBox.Text = "1"
BFAnimSpeedBox.Font = Enum.Font.SourceSansBold
BFAnimSpeedBox.ClearTextOnFocus = false
BFAnimSpeedBox.TextScaled = true
BFAnimSpeedBox.Parent = BFNumbersFrame
AddUiPadding(BFNumbersFrame,0,2,3,3)
AddUIListLayout(BFNumbersFrame, {FillDirection = "Horizontal", SortOrder = "LayoutOrder", Wraps = true, VerticalFlex = "SpaceBetween"})
AddHoverText(BFAnimSpeedBox, "Speed of animation")

BFChoosableFrame.Name = "BFChoosableFrame"
BFChoosableFrame.AnchorPoint = Vector2.new(0, 1)
BFChoosableFrame.Size = UDim2.new(0, 231, 0, 76)
BFChoosableFrame.BackgroundTransparency = 1
BFChoosableFrame.Position = UDim2.new(0, 203, 0, 105)
BFChoosableFrame.Active = true
BFChoosableFrame.BorderSizePixel = 0
BFChoosableFrame.ZIndex = 5
BFChoosableFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
BFChoosableFrame.ScrollingDirection = Enum.ScrollingDirection.Y
BFChoosableFrame.CanvasSize = UDim2.new(0, 0, 0.5, 0)
BFChoosableFrame.ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0)
BFChoosableFrame.ScrollBarThickness = 5
BFChoosableFrame.VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar
BFChoosableFrame.Parent = BundlesFrame
BFChoosableFrame.ClipsDescendants = false -- TURN THIS OFF WHEN ADD MORE BUTTONS!!!
AddUiPadding(BFChoosableFrame,3,3,3,3)
AddUIListLayout(BFChoosableFrame, {Padding = 4, FillDirection = "Horizontal", SortOrder = "LayoutOrder", Wraps = true})

BFPriorityBox.Name = "BFPriorityBox"
BFPriorityBox.Size = UDim2.new(0, 116, 0, 21)
BFPriorityBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
BFPriorityBox.Position = UDim2.new(0, 3, 0, 3)
BFPriorityBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
BFPriorityBox.Parent = BFChoosableFrame
AddUiPadding(BFPriorityBox,3)
AddUIListLayout(BFPriorityBox, {FillDirection = "Horizontal", VerticalAlignment = "Center", SortOrder = "LayoutOrder", HorizontalFlex = "Fill"})
AddHoverText(BFPriorityBox, "Priority of animation. HIGHLY recommended to use only <b>Low</b> priority. This option will be more useful once i add 'Animation Replace' function")

BFLowButton.Name = "BFLowButton"
BFLowButton.Size = UDim2.new(1, 0, 0, 20)
BFLowButton.BackgroundTransparency = 1
BFLowButton.TextTransparency = 1
BFLowButton.Parent = BFPriorityBox
AddUIListLayout(BFLowButton, {FillDirection = "Horizontal", VerticalAlignment = "Center", Padding = 5, SortOrder = "LayoutOrder"})
AddCheckMark(BFLowButton, true)

local TextLabel = Instance.new("TextLabel")
TextLabel.Size = UDim2.new(0.9500334, -10, 0, 25)
TextLabel.BackgroundTransparency = 1
TextLabel.Position = UDim2.new(0.115608, 0, 0, 0)
TextLabel.TextSize = 14
TextLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
TextLabel.Text = "Low"
TextLabel.Font = Enum.Font.SourceSans
TextLabel.TextXAlignment = Enum.TextXAlignment.Left
TextLabel.Parent = BFLowButton
AddUiPadding(TextLabel,0,0,0,2)

BFHighButton.Name = "BFHighButton"
BFHighButton.Size = UDim2.new(1, 0, 0, 20)
BFHighButton.BackgroundTransparency = 1
BFHighButton.TextTransparency = 1
BFHighButton.Parent = BFPriorityBox
AddCheckMark(BFHighButton)
AddUIListLayout(BFHighButton, {Padding = 5, FillDirection = "Horizontal", VerticalAlignment = "Center", SortOrder = "LayoutOrder"})

local TextLabel1 = Instance.new("TextLabel")
TextLabel1.Size = UDim2.new(0.9500334, -10, 0, 25)
TextLabel1.BackgroundTransparency = 1
TextLabel1.TextSize = 14
TextLabel1.TextColor3 = Color3.fromRGB(0, 0, 0)
TextLabel1.Text = "High"
TextLabel1.Font = Enum.Font.SourceSans
TextLabel1.TextXAlignment = Enum.TextXAlignment.Left
TextLabel1.Parent = BFHighButton
AddUiPadding(TextLabel1,0,0,0,2)

TypeMenu.Name = "TypeMenu"
TypeMenu.Size = UDim2.new(0, 98, 0, 21)
TypeMenu.BorderColor3 = Color3.fromRGB(0, 0, 0)
TypeMenu.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TypeMenu.TextSize = 14
TypeMenu.TextColor3 = Color3.fromRGB(0, 0, 0)
TypeMenu.Text = ""
TypeMenu.Font = Enum.Font.SourceSans
TypeMenu.ZIndex = 10
TypeMenu.Parent = BFChoosableFrame
AddHoverText(TypeMenu, "Select the type of movement during which the animation will play (By the way you can also use mouse wheel to switch movement type)")
AddDropdownMenu(TypeMenu, {"Running", "Idle", "Jumping", "Falling", "Swimming", "SwimIdle", "Climbing"}, true)

BFRunningBox.Name = "BFRunningBox"
BFRunningBox.Size = UDim2.new(0, 217, 0, 21)
BFRunningBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
BFRunningBox.LayoutOrder = 2
BFRunningBox.Position = UDim2.new(0, 0, 0, 24)
BFRunningBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
BFRunningBox.Parent = BFChoosableFrame
AddUIListLayout(BFRunningBox, {Padding = 2, FillDirection = "Horizontal", VerticalAlignment = "Center", SortOrder = "LayoutOrder"})

BFRunningMinTextBox.Name = "BFRunningMinTextBox"
BFRunningMinTextBox.Size = UDim2.new(0, 40, 1, 0)
BFRunningMinTextBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
BFRunningMinTextBox.LayoutOrder = 1
BFRunningMinTextBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
BFRunningMinTextBox.TextSize = 14
BFRunningMinTextBox.TextColor3 = Color3.fromRGB(0, 0, 0)
BFRunningMinTextBox.PlaceholderText = "Min"
BFRunningMinTextBox.Text = ""
BFRunningMinTextBox.CursorPosition = -1
BFRunningMinTextBox.Font = Enum.Font.SourceSans
BFRunningMinTextBox.ClearTextOnFocus = false
BFRunningMinTextBox.TextScaled = true
BFRunningMinTextBox.Parent = BFRunningBox
AddHoverText(BFRunningMinTextBox, "MinWalkSpeed. The minimum WalkSpeed at which an 'Running' animation can be played")

BFRunningMaxTextBox.Name = "BFRunningMaxTextBox"
BFRunningMaxTextBox.Size = UDim2.new(0, 40, 1, 0)
BFRunningMaxTextBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
BFRunningMaxTextBox.LayoutOrder = 1
BFRunningMaxTextBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
BFRunningMaxTextBox.TextSize = 14
BFRunningMaxTextBox.TextColor3 = Color3.fromRGB(0, 0, 0)
BFRunningMaxTextBox.PlaceholderText = "Max"
BFRunningMaxTextBox.Text = ""
BFRunningMaxTextBox.Font = Enum.Font.SourceSans
BFRunningMaxTextBox.ClearTextOnFocus = false
BFRunningMaxTextBox.TextScaled = true
BFRunningMaxTextBox.Parent = BFRunningBox
AddHoverText(BFRunningMaxTextBox, "MaxWalkSpeed. The maximum WalkSpeed at which an 'Running' animation can be played")

local TextLabel2 = Instance.new("TextLabel")
TextLabel2.Size = UDim2.new(0, 56, 0, 25)
TextLabel2.BackgroundTransparency = 1
TextLabel2.TextSize = 14
TextLabel2.TextColor3 = Color3.fromRGB(0, 0, 0)
TextLabel2.Text = "Running:"
TextLabel2.Font = Enum.Font.SourceSans
TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
TextLabel2.Parent = BFRunningBox
AddUiPadding(TextLabel2,3,0,0,2)

BFOnJumpButton.Name = "BFOnJumpButton"
BFOnJumpButton.ZIndex = 2
BFOnJumpButton.Size = UDim2.new(0, 70, 1, 0)
BFOnJumpButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
BFOnJumpButton.LayoutOrder = 2
BFOnJumpButton.BackgroundTransparency = 1
BFOnJumpButton.Position = UDim2.new(1, 0, 0, 0)
BFOnJumpButton.TextTransparency = 1
BFOnJumpButton.Parent = BFRunningBox
AddUiPadding(BFOnJumpButton,4)
AddUIListLayout(BFOnJumpButton, {Padding = 5, FillDirection = "Horizontal", VerticalAlignment = "Center"})
AddHoverText(BFOnJumpButton, "Select this option if you want that your 'Running' animation will continue playing even when you are jumping. \nIt will ignore 'Stop animation on jump' setting, but with it i wouldn't recommend you trying to add 'Jumping' or 'Falling' animations along with it.")
AddCheckMark(BFOnJumpButton)
AddUIListLayout(BFHighButton, {Padding = 5, FillDirection = "Horizontal", VerticalAlignment = "Center", SortOrder = "LayoutOrder"})

local TextLabel3 = Instance.new("TextLabel")
TextLabel3.Size = UDim2.new(0.5176986, -10, 0, 25)
TextLabel3.BackgroundTransparency = 1
TextLabel3.TextSize = 14
TextLabel3.TextColor3 = Color3.fromRGB(0, 0, 0)
TextLabel3.Text = "OnJump"
TextLabel3.Font = Enum.Font.SourceSans
TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
TextLabel3.Parent = BFOnJumpButton
AddUiPadding(TextLabel3,0,0,0,2)

BFLoopBox.Name = "BFLoopBox"
BFLoopBox.Size = UDim2.new(0, 53, 0, 20)
BFLoopBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
BFLoopBox.LayoutOrder = 2
BFLoopBox.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
BFLoopBox.ScaleType = Enum.ScaleType.Fit
BFLoopBox.ImageColor3 = Color3.fromRGB(0, 0, 0)
BFLoopBox.Image = "rbxassetid://127077202039990"
BFLoopBox.Parent = BFChoosableFrame
AddHoverText(BFLoopBox, "Animation looping. Made for future 'Animation Replace' function and <b>HIGHLY</b> not recommended for any other types")

AddBundleAnimButton.Name = "AddBundleAnimButton"
AddBundleAnimButton.AnchorPoint = Vector2.new(1, 0)
AddBundleAnimButton.Size = UDim2.new(0, 50, 0, 25)
AddBundleAnimButton.LayoutOrder = 1
AddBundleAnimButton.Position = UDim2.new(1, 0, 0, 2)
AddBundleAnimButton.BackgroundColor3 = Color3.fromRGB(37, 255, 26)
AddBundleAnimButton.ScaleType = Enum.ScaleType.Fit
AddBundleAnimButton.ImageColor3 = Color3.fromRGB(0, 0, 0)
AddBundleAnimButton.Image = "rbxassetid://15081504003"
AddBundleAnimButton.Parent = BundlesFrame
AddHoverText(AddBundleAnimButton, "Add animation to bundle's animation list")

Instance.new("Folder", BFRunningBox)
RunningLockedFrame.Visible = false
RunningLockedFrame.ZIndex = 15
RunningLockedFrame.Size = UDim2.new(1, 0, 1, 0)
RunningLockedFrame.BackgroundTransparency = 0.7
RunningLockedFrame.BorderSizePixel = 0
RunningLockedFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
RunningLockedFrame.Parent = BFRunningBox.Folder

BFResultPreviewFrame.Name = "BFResultPreviewFrame"
BFResultPreviewFrame.Size = UDim2.new(1, 0, 1, 25)
BFResultPreviewFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
BFResultPreviewFrame.Position = UDim2.new(0, 0, 1, 2)
BFResultPreviewFrame.BorderSizePixel = 0
BFResultPreviewFrame.BackgroundColor3 = Color3.fromRGB(217, 255, 220)
BFResultPreviewFrame.Parent = BundlesFrame

BFResultsFrame.Name = "BFResultsFrame"
BFResultsFrame.Size = UDim2.new(1, 0, 0, 104)
BFResultsFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
BFResultsFrame.Position = UDim2.new(0, 0, 0, 27)
BFResultsFrame.Active = true
BFResultsFrame.BorderSizePixel = 0
BFResultsFrame.BackgroundTransparency = 1
BFResultsFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
BFResultsFrame.CanvasSize = UDim2.new(0, 0, 0.5, 0)
BFResultsFrame.ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0)
BFResultsFrame.ScrollBarThickness = 5
BFResultsFrame.Parent = BFResultPreviewFrame
AddUiPadding(BFResultsFrame,4,9,4,5)
AddUIListLayout(BFResultsFrame, {Padding = 5, SortOrder = "LayoutOrder"})

BundleDataFrame.Name = "BundleDataFrame"
BundleDataFrame.Size = UDim2.new(1, -2, 0, 25)
BundleDataFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
BundleDataFrame.Position = UDim2.new(0, 1, 0, 0)
BundleDataFrame.BorderSizePixel = 0
BundleDataFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
BundleDataFrame.Parent = BFResultPreviewFrame

BFBundleName.Name = "BFBundleName"
BFBundleName.Size = UDim2.new(0.5, 0, 1, 0)
BFBundleName.BackgroundTransparency = 1
BFBundleName.BorderSizePixel = 0
BFBundleName.TextSize = 31
BFBundleName.TextColor3 = Color3.fromRGB(0, 0, 0)
BFBundleName.PlaceholderText = "BundleName"
BFBundleName.Text = ""
BFBundleName.Font = Enum.Font.SourceSansBold
BFBundleName.ClearTextOnFocus = false
BFBundleName.TextScaled = true
BFBundleName.Parent = BundleDataFrame
AddUiPadding(BFBundleName,3,3)
AddHoverText(BFBundleName, "Bundle name. This value is used in EmoteWheel and other things. HIGHLY recommended to avoid Spaces here. <b>Make sure</b> that name is not repeated with other bundles")

BFBundleText.Name = "BFBundleText"
BFBundleText.AnchorPoint = Vector2.new(1, 0)
BFBundleText.Size = UDim2.new(0.5, 0, 1, 0)
BFBundleText.BorderColor3 = Color3.fromRGB(0, 0, 0)
BFBundleText.LayoutOrder = 2
BFBundleText.BackgroundTransparency = 1
BFBundleText.Position = UDim2.new(1, 0, 0, 0)
BFBundleText.BorderSizePixel = 0
BFBundleText.TextSize = 31
BFBundleText.TextColor3 = Color3.fromRGB(0, 0, 0)
BFBundleText.PlaceholderText = "BundleText"
BFBundleText.Text = ""
BFBundleText.CursorPosition = -1
BFBundleText.Font = Enum.Font.SourceSansBold
BFBundleText.ClearTextOnFocus = false
BFBundleText.TextScaled = true
BFBundleText.Parent = BundleDataFrame
AddUiPadding(BFBundleText,3,3)
AddHoverText(BFBundleText, "Bundle text")

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 0)
UICorner.BottomRightRadius = UDim.new(0, 5)
UICorner.Parent = BFBundleText
local UICorner1 = Instance.new("UICorner")
UICorner1.CornerRadius = UDim.new(0, 0)
UICorner1.BottomRightRadius = UDim.new(0, 5)
UICorner1.BottomLeftRadius = UDim.new(0, 5)
UICorner1.Parent = BundleDataFrame
local UIStroke4 = Instance.new("UIStroke")
UIStroke4.Thickness = 3
UIStroke4.Parent = BFResultPreviewFrame

BundleSaveButton.Name = "BundleSaveButton"
BundleSaveButton.AnchorPoint = Vector2.new(0, 1)
BundleSaveButton.Size = UDim2.new(0, 30, 0, 30)
BundleSaveButton.Position = UDim2.new(1, 3, 1, 0)
BundleSaveButton.BackgroundColor3 = Color3.fromRGB(37, 255, 26)
BundleSaveButton.ScaleType = Enum.ScaleType.Fit
BundleSaveButton.Image = "rbxassetid://6087549875"
BundleSaveButton.Parent = BFResultPreviewFrame
AddHoverText(BundleSaveButton, "Add and save new bundle")

local UIStroke5 = Instance.new("UIStroke")
UIStroke5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke5.Thickness = 3
UIStroke5.Parent = BundleSaveButton

BundleClearButton.Name = "BundleClearButton"
BundleClearButton.AnchorPoint = Vector2.new(0, 1)
BundleClearButton.Size = UDim2.new(0, 20, 0, 20)
BundleClearButton.Position = UDim2.new(1, 3, 1, -33)
BundleClearButton.BackgroundColor3 = Color3.fromRGB(241, 60, 0)
BundleClearButton.ImageColor3 = Color3.fromRGB(0, 0, 0)
BundleClearButton.ScaleType = Enum.ScaleType.Fit
BundleClearButton.Image = "rbxassetid://14002617467"
BundleClearButton.Parent = BFResultPreviewFrame
AddHoverText(BundleClearButton, "Clear list")

-- UI Decorations
local UiCornerParts = {"SaveSettingsButton", "LaunchIdDetectorButton", "GithubLinkButton", "SettingsFrame", "SideFrame", "PlayerValue", "SideFrame", "OpenGUI", "CloseGUI", "LaunchEmoterButton", "SaveToEmoterButton", "GuiTopFrame", "DestroyGUI", "GuiBottomFrame", "ModelValue", "ObjectModelValue", "ViewportFrame", "AnimTypeButton", "DetectDefaultAnimsButton"}
local UiStrokeParts = {"SettingsFrame", "ResultsClearButton", "ChangeTypeButton", "BundleClearButton", "BundlesFrame", "AddBundleAnimButton", "BundleDataFrame", "ChoosableFrame", "BundlePageButton", "STEFGuiTopFrame", "TextsFrame", "SideFrame", "PlayableAnimSaveButton", "DefaultAnimSaveButton", "ToolIdleSaveButton", "ToolActionSaveButton", "GuiTopFrame", "GuiBottomFrame", "CharStartButton", "ObjectStartButton", "ResultsListFrame", "AnimObjResultsListFrame", "ExportButton"}
local UiStroke1Parts = {"SaveSettingsButton", "LaunchIdDetectorButton", "GithubLinkButton", "PlayerValue", "BFBundleText", "ModelValue", "ObjectModelValue"}
local UiGradientParts = {"SideFrame","ChangeTypeButton", "AddBundleAnimButton", "BundleSaveButton", "BundlePageButton", "GeneralPageButton", "STEFGuiTopFrame", "SideFrame", "OpenGUI", "CloseGUI", "LaunchEmoterButton", "PlayableAnimSaveButton", "DefaultAnimSaveButton", "ToolIdleSaveButton", "ToolActionSaveButton", "SaveToEmoterButton", "GuiTopFrame", "GuiBottomFrame", "DestroyGUI", "CharStartButton", "ObjectStartButton", "AnimTypeButton", "DetectDefaultAnimsButton", "ExportButton"}

local function AddDecorations()
	for _, UiPart in ipairs(AnimIdDetector:GetDescendants()) do
		if table.find(UiCornerParts, UiPart.Name) then
			local UICorner = Instance.new("UICorner")
			UICorner.Parent = UiPart
			UICorner.CornerRadius = UDim.new(0, 5)
			if UiPart.Name == "GuiTopFrame" then
				UICorner.BottomRightRadius = UDim.new(0, 0)
				UICorner.BottomLeftRadius = UDim.new(0, 0)
			elseif UiPart.Name == "GuiBottomFrame" then
				UICorner.TopLeftRadius = UDim.new(0, 0)
				UICorner.TopRightRadius = UDim.new(0, 0)
			end

		end

		if table.find(UiStrokeParts, UiPart.Name) or table.find(UiStroke1Parts, UiPart.Name) then
			local UIStroke = Instance.new("UIStroke")
			UIStroke.Parent = UiPart
			UIStroke.Thickness = 2
			UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			if table.find(UiStroke1Parts, UiPart.Name) then
				UIStroke.Thickness = 1
			end
		end

		if table.find(UiGradientParts, UiPart.Name) then
			local UIGradient = Instance.new("UIGradient")
			UIGradient.Parent = UiPart
			UIGradient.Color = ColorSequence.new(Color3.fromRGB(207, 207, 207), Color3.fromRGB(255, 255, 255))
			UIGradient.Rotation = -90
		end
	end
end
AddDecorations()

-- Functions
OpenGUI.MouseButton1Click:connect(function()
	MainFrame.Visible = true
	SideFrame.Visible = false
	MainFrame.Position = SideFrame.Position
end)
CloseGUI.MouseButton1Click:connect(function()
	MainFrame.Visible = false
	SideFrame.Visible = true
	SideFrame.Position = MainFrame.Position
end)
DestroyGUI.MouseButton1Click:connect(function()
	AnimIdDetector:Destroy()
	GUIActive = false
end)
SFDestroyGUI.MouseButton1Click:connect(function()
	AnimIdDetector:Destroy()
	GUIActive = false
end)

AnimTypeButton.MouseButton1Click:Connect(function()
	ResultsListFrame.Visible = not ResultsListFrame.Visible
	AnimObjResultsListFrame.Visible = not AnimObjResultsListFrame.Visible
	CharStartButton.Visible = not CharStartButton.Visible
	ObjectStartButton.Visible = not ObjectStartButton.Visible
	ObjectModelValue.Visible = not ObjectModelValue.Visible
	ChangeSearchTypeButton.Visible = not ChangeSearchTypeButton.Visible
	if ResultsListFrame.Visible == true then
		if UsePlayerValue then
			PlayerValue.Visible = true
		else
			ModelValue.Visible = true
		end
		AnimTypeButton.Image = "rbxassetid://88751076321975"
		AnimsCount.Text = #ResultsListFrame:GetChildren() - 3
	else
		ModelValue.Visible = false
		PlayerValue.Visible = false
		AnimTypeButton.Image = "rbxassetid://85975257618857"
		AnimsCount.Text = #AnimObjResultsListFrame:GetChildren() - 3
	end
end)
ChangeSearchTypeButton.MouseButton1Click:Connect(function()
	UsePlayerValue = not PlayerValue.Visible
	if UsePlayerValue then
		PlayerValue.Visible = true
		ModelValue.Visible = false
		ChangeSearchTypeButton.ImageRectSize = Vector2.new(72, 72)
		ChangeSearchTypeButton.ImageRectOffset = Vector2.new(293, 292)
	else
		PlayerValue.Visible = false
		ModelValue.Visible = true
		ChangeSearchTypeButton.ImageRectSize = Vector2.new(70, 70)
		ChangeSearchTypeButton.ImageRectOffset = Vector2.new(220, 74)
	end
end)
PlayerValue:FindFirstChild("OutText"):GetPropertyChangedSignal("Text"):Connect(function()
	PlayerValue.Text = PlayerValue.OutText.Text
end)
ModelValue:GetPropertyChangedSignal("Text"):Connect(function()
	if ModelValue.Text == "" then
		ErrorMark.Visible = false
		ModelValue.UIStroke.Thickness = 1
		ModelValue.UIStroke.Color = Color3.fromRGB(0, 0, 0)
		return
	end
	local foundObject = findObjectByPath(ModelValue.Text)
	if not foundObject then
		ErrorMark.Visible = true
		ModelValue.UIStroke.Thickness = 2
		ModelValue.UIStroke.Color = Color3.fromRGB(255, 0, 0)
	else
		ErrorMark.Visible = false
		ModelValue.UIStroke.Thickness = 1
		ModelValue.UIStroke.Color = Color3.fromRGB(0, 0, 0)
	end
end)
ObjectModelValue:GetPropertyChangedSignal("Text"):Connect(function()
	if ObjectModelValue.Text == "" then
		ObjectErrorMark.Visible = false
		ObjectModelValue.UIStroke.Thickness = 1
		ObjectModelValue.UIStroke.Color = Color3.fromRGB(0, 0, 0)
		return
	end
	local foundObject = findObjectByPath(ObjectModelValue.Text, true)
	if not foundObject then
		ObjectErrorMark.Visible = true
		ObjectModelValue.UIStroke.Thickness = 2
		ObjectModelValue.UIStroke.Color = Color3.fromRGB(255, 0, 0)
	else
		ObjectErrorMark.Visible = false
		ObjectModelValue.UIStroke.Thickness = 1
		ObjectModelValue.UIStroke.Color = Color3.fromRGB(0, 0, 0)
	end
end)

SaveToEmoterButton.MouseButton1Click:Connect(function()
	SaveToEmoterFrame.Visible = not SaveToEmoterFrame.Visible
end)

SettingsButton.MouseButton1Click:Connect(function()
	SettingsFrame.Visible = not SettingsFrame.Visible
end)

LaunchEmoterButton.MouseButton1Click:Connect(function()
	loadstring(game:HttpGet("https://raw.githubusercontent.com/Fixel656/Roblox-Emotes-GUI-Script-R6-R15/refs/heads/main/MainScript.lua",true))()
end)

ResultsClearButton.MouseButton1Click:Connect(function()
	if ResultsListFrame.Visible == true then
		for i, v in pairs(ResultsListFrame:GetChildren()) do
			if v:IsA("Frame") then
				v:Destroy()
			end
		end
	else
		for i, v in pairs(AnimObjResultsListFrame:GetChildren()) do
			if v:IsA("Frame") then
				v:Destroy()
			end
		end
	end
end)

ResultsListFrame.ChildAdded:Connect(function()
	if ResultsListFrame.Visible == true then
		AnimsCount.Text = #ResultsListFrame:GetChildren() - 3
	end
end)
ResultsListFrame.ChildRemoved:Connect(function()
	if ResultsListFrame.Visible == true then
		AnimsCount.Text = #ResultsListFrame:GetChildren() - 3
	end	
end)
AnimObjResultsListFrame.ChildAdded:Connect(function()
	if AnimObjResultsListFrame.Visible == true then
		AnimsCount.Text = #AnimObjResultsListFrame:GetChildren() - 3
	end
end)
AnimObjResultsListFrame.ChildRemoved:Connect(function()
	if AnimObjResultsListFrame.Visible == true then
		AnimsCount.Text = #AnimObjResultsListFrame:GetChildren() - 3
	end
end)	

GeneralPageButton.MouseButton1Click:Connect(function()
	GeneralFrame.Visible = true
	BundlesFrame.Visible = false
	GeneralPageButton.TextStrokeTransparency = 0
	BundlePageButton.TextStrokeTransparency = 1
end)
BundlePageButton.MouseButton1Click:Connect(function()
	GeneralFrame.Visible = false
	BundlesFrame.Visible = true
	GeneralPageButton.TextStrokeTransparency = 1
	BundlePageButton.TextStrokeTransparency = 0
end)


--GeneralFrameButtons
R6Button.MouseButton1Click:Connect(function()
	ScrollFrameType = "R6"
	R6Button.CheckImage.Image = "rbxassetid://130396712201457"
	R15Button.CheckImage.Image = ""
	SpecificButton.CheckImage.Image = ""
end)
R15Button.MouseButton1Click:Connect(function()	ScrollFrameType = "R15"
	R6Button.CheckImage.Image = ""
	R15Button.CheckImage.Image = "rbxassetid://130396712201457"
	SpecificButton.CheckImage.Image = ""
end)
SpecificButton.MouseButton1Click:Connect(function()
	ScrollFrameType = "Spec"
	R6Button.CheckImage.Image = ""
	R15Button.CheckImage.Image = ""
	SpecificButton.CheckImage.Image = "rbxassetid://130396712201457"
end)
LowButton.MouseButton1Click:Connect(function()
	Priority = "PriorLow"
	LowButton.CheckImage.Image = "rbxassetid://130396712201457"
	HighButton.CheckImage.Image = ""
end)
HighButton.MouseButton1Click:Connect(function()
	Priority = "PriorHigh"
	LowButton.CheckImage.Image = ""
	HighButton.CheckImage.Image = "rbxassetid://130396712201457"
end)
PauseButton.MouseButton1Click:Connect(function()
	PausedValue = not PausedValue
	if PausedValue == true then
		PauseButton.CheckImage.Image = "rbxassetid://130396712201457"
	else 
		PauseButton.CheckImage.Image = ""
	end
	RunningValue = false
	IdleValue = false
	RunningButton.CheckImage.Image = ""
	IdleButton.CheckImage.Image = ""
end)
RunningButton.MouseButton1Click:Connect(function()
	RunningValue = not RunningValue
	if RunningValue == true then
		RunningButton.CheckImage.Image = "rbxassetid://130396712201457"
	else 
		RunningButton.CheckImage.Image = ""
	end
	PausedValue = false
	IdleValue = false
	PauseButton.CheckImage.Image = ""
	IdleButton.CheckImage.Image = ""
end)
IdleButton.MouseButton1Click:Connect(function()
	IdleValue = not IdleValue
	if IdleValue == true then
		IdleButton.CheckImage.Image = "rbxassetid://130396712201457"
	else 
		IdleButton.CheckImage.Image = ""
	end
	PausedValue = false
	RunningValue = false
	PauseButton.CheckImage.Image = ""
	RunningButton.CheckImage.Image = ""
end)
LoopBox.MouseButton1Click:Connect(function()
	Looped = not Looped
	if Looped then
		LoopBox.BackgroundColor3 = Color3.new(0, 1, 0)
	else
		LoopBox.BackgroundColor3 = Color3.new(1, 0, 0)
	end
end)

--BundlesFrameButtons
BFLowButton.MouseButton1Click:Connect(function()
	BFPriority = "PriorLow"
	BFLowButton.CheckImage.Image = "rbxassetid://130396712201457"
	BFHighButton.CheckImage.Image = ""
end)
BFHighButton.MouseButton1Click:Connect(function()
	BFPriority = "PriorHigh"
	BFLowButton.CheckImage.Image = ""
	BFHighButton.CheckImage.Image = "rbxassetid://130396712201457"
end)
BFLoopBox.MouseButton1Click:Connect(function()
	BFLooped = not BFLooped
	if BFLooped then
		BFLoopBox.BackgroundColor3 = Color3.new(0, 1, 0)
	else
		BFLoopBox.BackgroundColor3 = Color3.new(1, 0, 0)
	end
end)
BFOnJumpButton.MouseButton1Click:Connect(function()
	BFOnJump = not BFOnJump
	if BFOnJump then
		BFOnJumpButton.CheckImage.Image = "rbxassetid://130396712201457"
	else
		BFOnJumpButton.CheckImage.Image = ""
	end
end)
TypeMenu:FindFirstChild("OutText"):GetPropertyChangedSignal("Text"):Connect(function()
	BFAnimType = TypeMenu:FindFirstChild("OutText").Text
	BFObjectNameBox.Text = TypeMenu:FindFirstChild("OutText").Text
	BFTextNameBox.Text = TypeMenu:FindFirstChild("OutText").Text
	if TypeMenu.OutText.Text ~= "Running" then
		RunningLockedFrame.Visible = true
		BFOnJumpButton.Interactable = false
		BFRunningMaxTextBox.Interactable = false
		BFRunningMinTextBox.Interactable = false
	else
		RunningLockedFrame.Visible = false
		BFOnJumpButton.Interactable = true
		BFRunningMaxTextBox.Interactable = true
		BFRunningMinTextBox.Interactable = true
		BFObjectNameBox.Text = "Run"
		BFTextNameBox.Text = "Run"
	end
	if TypeMenu.OutText.Text ~= "Idle" then
		BFAltAnimIdBox.Interactable = false
		BFAltAnimIdBox.BackgroundColor3 = Color3.fromRGB(170, 170, 170)
		BFAltAnimIdBox.PlaceholderColor3 = Color3.fromRGB(100, 100, 100)
	else
		BFAltAnimIdBox.Interactable = true
		BFAltAnimIdBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		BFAltAnimIdBox.PlaceholderColor3 = Color3.fromRGB(127, 127, 127)
	end
	if TypeMenu.OutText.Text == "Jumping" then
		BFObjectNameBox.Text = "Jump"
		BFTextNameBox.Text = "Jump"
	elseif TypeMenu.OutText.Text == "Falling" then
		BFObjectNameBox.Text = "Fall"
		BFTextNameBox.Text = "Fall"
	elseif TypeMenu.OutText.Text == "Swimming" then
		BFObjectNameBox.Text = "Swim"
		BFTextNameBox.Text = "Swim"
	elseif TypeMenu.OutText.Text == "Climbing" then
		BFObjectNameBox.Text = "Climb"
		BFTextNameBox.Text = "Climb"
	end
end)


--Settings
DetectDefaultAnimsOption.MouseButton1Click:Connect(function()
	DetectDefaultAnims = not DetectDefaultAnims
	if DetectDefaultAnims then
		DetectDefaultAnimsOption.CheckImage.Image = "rbxassetid://130396712201457"
	else
		DetectDefaultAnimsOption.CheckImage.Image = ""
	end
end)
DelayNumBox:GetPropertyChangedSignal("Text"):Connect(function()
	DragDelay = tonumber(DelayNumBox.Text)
end)
SaveSettingsButton.MouseButton2Click:Connect(function()
	--To do
end)
LaunchEmoterButton.MouseButton1Click:Connect(function()
	loadstring(game:HttpGet("https://raw.githubusercontent.com/Fixel656/Emoter-GUI_Roblox-Animations-Script/refs/heads/main/MainScript.lua",true))()
end)
GithubLinkButton.MouseButton1Click:Connect(function()
	setclipboard("https://github.com/Fixel656/Emoter-GUI_Roblox-Animations-Script/tree/main")
	Notify({Title = "Copied", Text = "Copied link to your clipboard!", Time = 3})
end)


--Next function is really hard for me to do with my own hands. Had to use some ai, sorry :(
function FormatJSON(data)
	local result = "{\n"

	-- Helper function for formatting values ​​(including nested arrays)
	local function formatValue(val)
		if type(val) == "string" then
			return '"' .. val .. '"'
		elseif type(val) == "table" then
			local subItems = {}
			for _, subVal in ipairs(val) do
				table.insert(subItems, formatValue(subVal))
			end
			return "[" .. table.concat(subItems, ", ") .. "]"
		else
			return tostring(val)
		end
	end

	-- 1. Processing CustomEmotes
	local customEmotes = data["CustomEmotes"] or {}
	result = result .. '\t"CustomEmotes": [\n'
	for j, item in ipairs(customEmotes) do
		result = result .. "\t\t["
		for k, val in ipairs(item) do
			result = result .. formatValue(val)
			if k < #item then result = result .. ", " end
		end
		result = result .. "]"
		if j < #customEmotes then result = result .. ",\n" else result = result .. "\n" end
	end
	result = result .. "\t],\n"

	-- 2. Processing CustomBundles
	local customBundles = data["CustomBundles"] or {}
	result = result .. '\t"CustomBundles": [\n'
	for j, bundle in ipairs(customBundles) do
		result = result .. "\t\t[\n"
		for k, item in ipairs(bundle) do
			result = result .. "\t\t" .. formatValue(item)
			if k < #bundle then
				result = result .. ",\n"
			else
				result = result .. "\n"
			end
		end
		result = result .. "\t\t]"
		if j < #customBundles then
			result = result .. ",\n"
		else
			result = result .. "\n"
		end
	end
	result = result .. "\t],\n"

	-- 3. Processing DefaultAnims
	local defaultAnims = data["DefaultAnims"] or {}
	result = result .. '\t"DefaultAnims": \n\t\t['
	for j, id in ipairs(defaultAnims) do
		result = result .. '"' .. tostring(id) .. '"'
		if j < #defaultAnims then result = result .. ", " end
	end
	result = result .. "],\n"

	-- 4. Processing ToolActionAnims
	local toolAction = data["ToolActionAnims"] or {}
	result = result .. '\t"ToolActionAnims": \n\t\t['
	for j, id in ipairs(toolAction) do
		result = result .. '"' .. tostring(id) .. '"'
		if j < #toolAction then result = result .. ", " end
	end
	result = result .. "],\n"

	-- 5. Processing ToolIdleAnims
	local toolIdle = data["ToolIdleAnims"] or {}
	result = result .. '\t"ToolIdleAnims": \n\t\t['
	for j, id in ipairs(toolIdle) do
		result = result .. '"' .. tostring(id) .. '"'
		if j < #toolIdle then result = result .. ", " end
	end
	result = result .. "],\n"

	-- 6. Processing EmoteWheelEmotes
	local EmoteWheel = data["EmoteWheelEmotes"] or {}
	result = result .. '\t"EmoteWheelEmotes": \n\t\t['
	for j, id in ipairs(EmoteWheel) do
		result = result .. '"' .. tostring(id) .. '"'
		if j < #EmoteWheel then result = result .. ", " end
	end
	result = result .. "],\n" 

	-- 7. Processing AdditionalData
	local additional = data["AdditionalData"] or {}
	result = result .. '\t"AdditionalData": {\n\t\t'

	local pairsList = {}
	for key, val in pairs(additional) do
		local valueStr = ""
		if type(val) == "string" then
			valueStr = '"' .. val .. '"'
		elseif type(val) == "boolean" then
			valueStr = val and "true" or "false"
		else
			valueStr = tostring(val)
		end
		table.insert(pairsList, '"' .. tostring(key) .. '": ' .. valueStr)
	end

	result = result .. table.concat(pairsList, ", ")
	result = result .. "\n\t}\n"

	result = result .. "}"
	return result
end

function AddNewEmote(Category, ButtonName, ButtonText, ScrollFrameType, LayoutOrder, AnimId, FadeTime, AnimSpeed, AnimType, Looped)
	local TargetGameId = tostring(game.GameId)
	local folderPath = "EmoterData/SpecificAnims"
	local targetFilePath = nil
	local fileFound = false

	local AnimIdString = tostring(AnimId)
	local FinalName = ButtonName

	if AnimId == "" or AnimId == nil then
		Notify({Title = "Error!", Text = "You need to have AnimId to add new animation!", Time = 3})
		return
	elseif (ButtonName == "" or ButtonText == "") and Category == "Emote" then
		Notify({Title = "Error!", Text = "You need to have ButtonName and ButtonText to add new emote!", Time = 3})
		return
	end

	local success, files = pcall(listfiles, folderPath)
	if not success then
		warn("[AnimId Detector]: Your exploit doesn't support function listfiles() or folder id empty")
		return
	end
	for _, filePath in ipairs(files) do
		local fileName = filePath:match("[^/\\]+$") or filePath
		local extractedNumber = fileName:match("(%d+)")

		if extractedNumber then
			--print("[AnimId Detector]: Found file: " .. fileName .. " | Extracted number: " .. extractedNumber)
			if extractedNumber == TargetGameId then
				print("[AnimId Detector]: Found file: " .. filePath)
				fileFound = true
				targetFilePath = filePath

				break
			end
		end
	end
	if not fileFound then
		warn("[AnimId Detector]: File with Id " .. TargetGameId .. "hasn't found in files, Creating a new one")
		targetFilePath = "EmoterData/SpecificAnims/"..TargetGameId.." (".. game:GetService("MarketplaceService"):GetProductInfoAsync(game.PlaceId).Name ..").lua"
	end

	local fileContent
	local successRead = pcall(function() fileContent = readfile(targetFilePath) end)

	local data = {
		["CustomEmotes"] = {},
		["CustomBundles"] = {},
		["DefaultAnims"] = {},
		["ToolActionAnims"] = {},
		["ToolIdleAnims"] = {}
	}

	if successRead and fileContent then
		local successDecode, decoded = pcall(function() return HttpService:JSONDecode(fileContent) end)
		if successDecode and decoded then 
			data = decoded 
		else
			warn("[AnimId Detector]: Error in JSON structure in file. Please fix an error and try again.")
			Notify({Title = "Error!", Text = "Error in JSON structure in file. Please fix an error and try again", Time = 3})
			return
		end
	else
		warn("[AnimId Detector]: File hasn't found. Creating a new one...")
	end

	--Searching for Id dublicate
	local SameId = false
	local Answered = false
	if Category == "Emote" then
		for _, emote in ipairs(data["CustomEmotes"]) do
			if tostring(emote[5]) == AnimIdString then
				warn(string.format("[AnimId Detector]: There's already anim with Id %s named '%s'", AnimIdString, emote[1]))
				Notify({Title = "Warning!", Text = "There's already animation with Id <b>"..AnimIdString.."</b> named <b>"..emote[1].."</b>. Do you want to proceed anyways?", Time = false, Choice1Text = "Add anyways",
					Choice1Function = function()
						Answered = true
						SameId = false
					end,
					Choice2Text = "Don't add",
					Choice2Function = function()
						Answered = true
					end})
				SameId = true
				break
			end
		end
	elseif Category == "DefaultAnim" then
		for _, emote in ipairs(data["DefaultAnims"]) do
			if emote == AnimIdString then
				warn(string.format("[AnimId Detector]: There's already anim with Id %s", AnimIdString))
				Notify({Title = "Error!", Text = "There's already animation with Id <b>"..AnimIdString, Time = 3})
				SameId = true
				break
			end
		end
	elseif Category == "ToolActionAnim" then
		for _, emote in ipairs(data["ToolActionAnims"]) do
			if emote == AnimIdString then
				warn(string.format("[AnimId Detector]: There's already anim with Id %s", AnimIdString))
				Notify({Title = "Error!", Text = "There's already animation with Id <b>"..AnimIdString, Time = 3})
				SameId = true
				break
			end
		end
	elseif Category == "ToolIdleAnim" then
		for _, emote in ipairs(data["ToolIdleAnims"]) do
			if emote == AnimIdString then
				warn(string.format("[AnimId Detector]: There's already anim with Id %s", AnimIdString))
				Notify({Title = "Error!", Text = "There's already animation with Id <b>"..AnimIdString, Time = 3})
				SameId = true
				break
			end
		end
	end
	if SameId then 
		if Category == "Emote" then
			while not Answered do
				task.wait(.1)
			end
			if SameId then return end
		else
			return
		end
	end

	--Find duplicates by name and auto-add numbers
	local nameExists = true
	local counter = 0
	if Category == "Emote" then
		while nameExists do
			nameExists = false
			-- If not first iteration, collect a new name
			if counter > 0 then
				FinalName = ButtonName .. tostring(counter)
			end

			for _, emote in ipairs(data["CustomEmotes"]) do
				if emote[1] == FinalName then
					nameExists = true
					counter = counter + 1
					break
				end
			end
		end
	end
	if counter > 0 then
		print("[AnimId Detector]: There's already anim with this name, changing to: " .. FinalName)
	end

	local newEmoteArray = {
		FinalName, ButtonText, ScrollFrameType, LayoutOrder, AnimIdString, FadeTime, AnimSpeed, AnimType, Looped
	}

	if Category == "Emote" then
		table.insert(data["CustomEmotes"], newEmoteArray)
	elseif Category == "DefaultAnim" then
		table.insert(data["DefaultAnims"], AnimIdString)
	elseif Category == "ToolActionAnim" then
		table.insert(data["ToolActionAnims"], AnimIdString)
	elseif Category == "ToolIdleAnim" then
		table.insert(data["ToolIdleAnims"], AnimIdString)
	end

	local FormatedText = FormatJSON(data)

	local successWrite, errWrite = pcall(function()
		writefile(targetFilePath, FormatedText)
	end)

	if successWrite then
		print("[AnimId Detector]: Animation '" ..FinalName.." and Id " ..AnimIdString.. "' Successfully Added")

		if Category == "Emote" then
			Notify({Title = "Saved as Custom Emote!", Text = "Added animation to file", Time = 3})
		elseif Category == "DefaultAnim" then
			Notify({Title = "Saved as Default Animation!", Text = "Added animation to file", Time = 3})
		elseif Category == "ToolActionAnim" then
			Notify({Title = "Saved as ToolAction Animation!", Text = "Added animation to file", Time = 3})
		elseif Category == "ToolIdleAnim" then
			Notify({Title = "Saved as ToolIdle Animation!", Text = "Added animation to file", Time = 3})
		end
	else
		warn("[AnimId Detector]: An error occured while saving: " .. tostring(errWrite))
		Notify({Title = "Error!", Text = "An error occured while saving. Check in Dev console to see details", Time = 3})
	end
end

local function AddNewBundleAnimation(Category, ButtonName, ButtonText, AnimId, AltAnimId, FadeTime, AnimSpeed, AnimType, Looped)
	local AnimIdStr = tostring(AnimId)
	local AltAnimIdStr = tostring(AltAnimId)
	local FinalName = ButtonName
	local FinalId = AnimIdStr

	if FinalName == "" or ButtonText == "" then
		Notify({Title = "Error!", Text = "You need to have Button Name and Button Text filled in to add an animation!", Time = 3})
		warn("[AnimId Detector]: You need to have Button Name and Button Text filled in!") return
	elseif AnimId == "" then
		Notify({Title = "Error!", Text = "You need to have Animation Id filled in to add an animation!", Time = 3})
		warn("[AnimId Detector]: You need to have Animation Id filled in!") return
	end

	local SameId = false
	local Answered = false
	for i, Anim in ipairs(BundleData) do
		if tostring(Anim[3]) == AnimIdStr then
			warn(string.format("[AnimId Detector]: There's already anim with Id %s named '%s'", AnimIdStr, Anim[1]))
			Notify({Title = "Warning!", Text = "There's already animation with Id <b>"..AnimIdStr.."</b> named <b>"..Anim[1].."</b>. Do you want to proceed anyways?", Time = false, Choice1Text = "Add anyways",
				Choice1Function = function()
					Answered = true
					SameId = false
				end,
				Choice2Text = "Don't add",
				Choice2Function = function()
					Answered = true
				end})
			SameId = true
			break
		end
	end
	if SameId then 
		while not Answered do
			task.wait(.1)
		end
		if SameId then return end
	end

	--Find duplicates by name and auto-add numbers
	local nameExists = true
	local counter = 0
	while nameExists do
		nameExists = false
		-- If not first iteration, collect a new name
		if counter > 0 then
			FinalName = ButtonName .. tostring(counter)
		end

		for i, emote in ipairs(BundleData) do
			if emote[1] == FinalName then
				nameExists = true
				counter = counter + 1
				break
			end
		end
	end
	if counter > 0 then
		print("[AnimId Detector]: There's already animation with this name, changing to: " .. FinalName)
	end

	if Category == "Idle" and AltAnimIdStr ~= "" then
		FinalId = {AnimIdStr, AltAnimIdStr}
	end

	local NewAnimArray = {
		FinalName, 
		ButtonText,
		FinalId, 
		FadeTime, 
		AnimSpeed, 
		AnimType, 
		Looped
	}

	table.insert(BundleData, NewAnimArray)
	--print(BundleData)
	AddBundleResult(Category, NewAnimArray)
end
local function AddNewBundle(BundleTable, BundleName, BundleText)
	local TargetGameId = tostring(game.GameId)
	local folderPath = "EmoterData/SpecificAnims"
	local targetFilePath = nil
	local fileFound = false
	BundleTable = table.clone(BundleData)
	local FinalName = BundleName

	if (BundleName == "" or BundleText == "") then
		Notify({Title = "Error!", Text = "You need to have BundleName and BundleText to add a bundle!", Time = 3})
		return
	end

	local success, files = pcall(listfiles, folderPath)
	if not success then
		warn("[AnimId Detector]: Your exploit doesn't support function listfiles() or folder id empty")
		return
	end
	for _, filePath in ipairs(files) do
		local fileName = filePath:match("[^/\\]+$") or filePath
		local extractedNumber = fileName:match("(%d+)")

		if extractedNumber then
			--print("[AnimId Detector]: Found file: " .. fileName .. " | Extracted number: " .. extractedNumber)
			if extractedNumber == TargetGameId then
				print("[AnimId Detector]: Found file: " .. filePath)
				fileFound = true
				targetFilePath = filePath

				break
			end
		end
	end
	if not fileFound then
		warn("[AnimId Detector]: File with Id " .. TargetGameId .. "hasn't found in files, Creating a new one")
		targetFilePath = "EmoterData/SpecificAnims/"..TargetGameId.." (".. game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name ..").lua"
	end
	local fileContent
	local successRead = pcall(function() fileContent = readfile(targetFilePath) end)

	local data = {
		["CustomEmotes"] = {},
		["CustomBundles"] = {},
		["DefaultAnims"] = {},
		["ToolActionAnims"] = {},
		["ToolIdleAnims"] = {}
	}

	if successRead and fileContent then
		local successDecode, decoded = pcall(function() return HttpService:JSONDecode(fileContent) end)
		if successDecode and decoded then 
			data = decoded 
		else
			warn("[AnimId Detector]: Error in JSON structure in file. Please fix an error and try again.")
			Notify({Title = "Error!", Text = "Error in JSON structure in file. Please fix an error and try again", Time = 3})
			return
		end
	else
		warn("[AnimId Detector]: File hasn't found. Creating a new one...")
	end

	--Find duplicates by name and auto-add numbers
	local nameExists = true
	local counter = 0
	if data["CustomBundles"] then
		while nameExists do
			nameExists = false
			-- If not first iteration, collect a new name
			if counter > 0 then
				FinalName = BundleName .. tostring(counter)
			end
			for _, Bundle in ipairs(data["CustomBundles"]) do
				if Bundle[1][1] == FinalName then
					nameExists = true
					counter = counter + 1
					break
				end
			end
		end
	end
	if counter > 0 then
		print("[AnimId Detector]: There's already Bundle with this name, changing to: " .. FinalName)
	end

	local BundleInfo = {FinalName, BundleText, "Spec"}
	table.insert(BundleTable, 1, BundleInfo)
	print(BundleTable)
	
	if not data["CustomBundles"] then
		data["CustomBundles"] = {}
	end
	table.insert(data["CustomBundles"], BundleTable)

	local FormatedText = FormatJSON(data)
	local successWrite, errWrite = pcall(function()
		writefile(targetFilePath, FormatedText)
	end)

	if successWrite then
		print("[AnimId Detector]: Bundle '" ..FinalName.."' Successfully Added")
		Notify({Title = "Saved new bundle!", Text = "Added bundle to file", Time = 3})
	else
		warn("[AnimId Detector]: An error occured while saving: " .. tostring(errWrite))
		Notify({Title = "Error!", Text = "An error occured while saving. Check in Dev console to see details", Time = 3})
	end
end

PlayableAnimSaveButton.MouseButton1Click:Connect(function()
	if PausedValue then
		Paused = "Pause"..PausedTextBox.Text
	else
		Paused = ""
	end
	if RunningValue then
		Running = "Running"..RunningTextBox.Text
	else
		Running = ""
	end
	if IdleValue then
		Idle = "Idle"
	else
		Idle = ""
	end
	AddNewEmote("Emote", ObjectNameBox.Text, TextNameBox.Text, ScrollFrameType, tonumber(LayoutBox.Text), tonumber(AnimIdBox.Text), tonumber(FadeTimeBox.Text), tonumber(AnimSpeedBox.Text), Priority..Paused..Running..Idle, Looped)
end)
DefaultAnimSaveButton.MouseButton1Click:Connect(function()
	AddNewEmote("DefaultAnim", ObjectNameBox.Text, TextNameBox.Text, ScrollFrameType, LayoutBox.Text, AnimIdBox.Text, FadeTimeBox.Text, AnimSpeedBox.Text, AnimType, Looped)
end)
ToolIdleSaveButton.MouseButton1Click:Connect(function()
	AddNewEmote("ToolIdleAnim", ObjectNameBox.Text, TextNameBox.Text, ScrollFrameType, LayoutBox.Text, AnimIdBox.Text, FadeTimeBox.Text, AnimSpeedBox.Text, AnimType, Looped)
end)
ToolActionSaveButton.MouseButton1Click:Connect(function()
	AddNewEmote("ToolActionAnim", ObjectNameBox.Text, TextNameBox.Text, ScrollFrameType, LayoutBox.Text, AnimIdBox.Text, FadeTimeBox.Text, AnimSpeedBox.Text, AnimType, Looped)
end)

AddBundleAnimButton.MouseButton1Click:Connect(function()
	local MovementType = TypeMenu.OutText.Text
	local FinalType = BFPriority..MovementType
	if MovementType == "Running" then
		if BFRunningMinTextBox.Text ~= "" and BFRunningMinTextBox.Text ~= "0" then
			FinalType = FinalType..BFRunningMinTextBox.Text
		end
		if BFRunningMaxTextBox.Text ~= "" and BFRunningMaxTextBox.Text ~= "0" then
			FinalType = FinalType.."Until"..BFRunningMaxTextBox.Text
		end
		if BFOnJump then
			FinalType = FinalType.."OnJump"
		end
	end
	AddNewBundleAnimation(TypeMenu.OutText.Text, BFObjectNameBox.Text, BFTextNameBox.Text, BFAnimIdBox.Text, BFAltAnimIdBox.Text, BFFadeTimeBox.Text, BFAnimSpeedBox.Text, FinalType, BFLooped)
end)
BundleClearButton.MouseButton1Click:Connect(function()
	table.clear(BundleData)
end)
BundleSaveButton.MouseButton1Click:Connect(function()
	AddNewBundle(BundleData, BFBundleName.Text, BFBundleText.Text)
end)


--Detecting Animations
function DetectPlayingAnimations()
	local Humanoid = nil
	local Animator = nil

	if Character.Parent ~= nil then
		Humanoid = Character:FindFirstChild("Humanoid")
		Animator = Humanoid:FindFirstChild("Animator")
	else
		Notify({Title = "Operation stopped!", Text = "Character was destroyed or moved to other file location", Time = 3})
		CharStartButton.Image = "rbxassetid://8215093320"
		CharOperationActive = false
		return
	end
	local playingTracks = Animator:GetPlayingAnimationTracks()
	CharFunctionActive = true

	for i, track in ipairs(playingTracks) do
		local animationObject = track.Animation
		if animationObject then
			local IdNumberString = string.match(animationObject.AnimationId, "%d+") 
			local SameResult = false

			for i, Result in ipairs(ResultsListFrame:GetDescendants()) do
				if Result.Name == "AnimIdText" and Result.Text == IdNumberString then
					SameResult = true
					break
				end
			end

			if SameResult == false then
				AddResult(track.Name, IdNumberString, track.Priority.Name)
				wait(0.05)
			end
		end
	end
	CharFunctionActive = false
end

function DetectAnimationObjects()
	ObjectFunctionActive = true
	if ObjectModel == TargetAnimObjServices then
		for _, service in ipairs(ObjectModel) do
			for i, Object in ipairs(service:GetDescendants()) do
				if Object:IsA("Animation") then
					if not ObjectOperationActive then break end
					
					local IdNumberString = string.match(Object.AnimationId, "%d+") 
					local SameResult = false

					for i, Result in ipairs(AnimObjResultsListFrame:GetDescendants()) do
						if Result.Name == "AnimIdText" and Result.Text == IdNumberString then
							SameResult = true
							break
						end
					end
					if Object:findFirstAncestor("Animate") and DetectDefaultAnims == false then
						SameResult = true
					end

					if SameResult == false then
						AddResult(Object.Name, IdNumberString, 0, Object:GetFullName())
						wait(0.05)
					end
				end
			end
		end
	else
		for i, Object in ipairs(ObjectModel:GetDescendants()) do
			if Object:IsA("Animation") then
				if not ObjectOperationActive then break end
				
				local IdNumberString = string.match(Object.AnimationId, "%d+") 
				local SameResult = false

				for i, Result in ipairs(AnimObjResultsListFrame:GetDescendants()) do
					if Result.Name == "AnimIdText" and Result.Text == IdNumberString then
						SameResult = true
						break
					end
				end

				if SameResult == false then
					AddResult(Object.Name, IdNumberString, 0, Object:GetFullName())
					wait(0.05)
				end
			end
		end
	end
	ObjectFunctionActive = false
end

task.spawn(function()
	while GUIActive do
		if CharOperationActive and not CharFunctionActive then
			DetectPlayingAnimations()
		end
		if ObjectOperationActive and not ObjectFunctionActive then
			DetectAnimationObjects()
		end
		wait(.1)
	end
end)

local targetServices = {
	game:GetService("Workspace"),
	game:GetService("ReplicatedStorage"),
	game:GetService("Players"),
	game:GetService("StarterGui"),
	game:GetService("StarterPack")
}

function findObjectByName(name)
	for _, service in ipairs(targetServices) do
		for _, v in ipairs(service:GetDescendants()) do
			if v.Name == name and v:IsA("Model") and v:FindFirstChild("Humanoid") then
				return v
			end
		end
	end
	return nil
end

function findObjectByPath(pathString, IsObjectModel)
	local pathStringChanged = string.gsub(pathString, "^%s*(.-)%s*$", "%1")

	local parts = {}
	for part in string.gmatch(pathStringChanged, "[^%.]+") do
		table.insert(parts, part)
	end

	if #parts == 0 then return nil end
	if parts[1] ~= "game" then
		local FoundPlayer = findObjectByName(pathString)
		return FoundPlayer
	end

	local currentObject = game

	for i = 2, #parts do
		local nextName = parts[i]
		local nextObject = currentObject:FindFirstChild(nextName)
		if not nextObject and currentObject == game and (nextName == "workspace" or nextName == "Workspace") then
			nextObject = game:GetService("Workspace")
		end
		if currentObject == game.Players and nextName == "LocalPlayer" then
			nextObject = game.Players.LocalPlayer
		end
		if not nextObject then
			--warn("Can't find: '" .. nextName .. "' in " .. currentObject:GetFullName())
			return nil
		end

		currentObject = nextObject
	end

	if currentObject:IsA("Model") and currentObject:FindFirstChild("Humanoid") then
		return currentObject
	elseif IsObjectModel == true then
		return currentObject
	end

	return nil
end

CharStartButton.MouseButton1Click:connect(function()
	CharOperationActive = not CharOperationActive
	if CharOperationActive then
		CharStartButton.Image = "rbxassetid://99514193135085"
		
		if UsePlayerValue then
			if PlayerValue.OutText.Text == "None" then
				Notify({Title = "Error!", Text = "Choose a player before starting", Time = 3})
				CharOperationActive = false
				CharStartButton.Image = "rbxassetid://8215093320"
				return
			end
			Character = game.Players:FindFirstChild(PlayerValue.OutText.Text).Character
			Notify({Title = "Started searching...", Text = "Searching for animations...", Time = 3})
			return
		end
		
		local pathInput = ModelValue.Text
		if pathInput == "" then
			Character = Player.Character or Player.CharacterAdded:Wait()
			Notify({Title = "Started searching...", Text = "Searching for animations...", Time = 3})
			return
		end
		local foundObject = findObjectByPath(pathInput)

		if foundObject then
			Notify({Title = "Started searching...", Text = "Searching for animations...", Time = 3})
			Character = foundObject
			ErrorMark.Visible = false
			ModelValue.UIStroke.Thickness = 1
			ModelValue.UIStroke.Color = Color3.fromRGB(0, 0, 0)
		else
			Notify({Title = "Error!", Text = "Couldn't find Character you typed", Time = 3})
			ErrorMark.Visible = true
			ModelValue.UIStroke.Thickness = 2
			ModelValue.UIStroke.Color = Color3.fromRGB(255, 0, 0)
			CharOperationActive = false
			CharStartButton.Image = "rbxassetid://8215093320"
			return
		end
	else
		CharStartButton.Image = "rbxassetid://8215093320"
	end
end)
ObjectStartButton.MouseButton1Click:connect(function()
	ObjectOperationActive = not ObjectOperationActive
	if ObjectOperationActive then
		ObjectStartButton.Image = "rbxassetid://99514193135085"

		local pathInput = ObjectModelValue.Text
		if pathInput == "" then
			ObjectModel = TargetAnimObjServices
			Notify({Title = "Started searching...", Text = "Searching for animations...", Time = 3})
			return
		end
		local foundModelObject = findObjectByPath(pathInput, true)

		if foundModelObject then
			ObjectModel = foundModelObject
			Notify({Title = "Started searching...", Text = "Searching for animations...", Time = 3})
			ObjectErrorMark.Visible = false
			ObjectModelValue.UIStroke.Thickness = 1
			ObjectModelValue.UIStroke.Color = Color3.fromRGB(0, 0, 0)
		else
			Notify({Title = "Error!", Text = "Couldn't find Object/folder you typed", Time = 3})
			ObjectOperationActive = false
			ObjectStartButton.Image = "rbxassetid://8215093320"
			ObjectErrorMark.Visible = true
			ObjectModelValue.UIStroke.Thickness = 2
			ObjectModelValue.UIStroke.Color = Color3.fromRGB(255, 0, 0)
			return
		end
	else
		ObjectStartButton.Image = "rbxassetid://8215093320"
	end
end)

ExportButton.MouseButton1Click:connect(function()
	if IsInStudio then return function() error("Cannot run in Roblox Studio!") end end
	local Params = {
		RepoURL = "https://raw.githubusercontent.com/luau/SynSaveInstance/main/",
		SSI = "saveinstance",
	}
	local synsaveinstance = loadstring(game:HttpGet(Params.RepoURL .. Params.SSI .. ".luau", true), Params.SSI)()
	local Options = {
		ReadMe = false,
		SafeMode = false, -- Kicks you before Saving, which prevents you from being detected in any game. Default: false
		AntiIdle = true,
		mode = "invalid",
		FilePath = "AIDD Extracted"..game:GetService("MarketplaceService"):GetProductInfoAsync(game.PlaceId).Name.."_Animations_"..os.date("%d-%m-%Y_%H-%M-%S"),
		Object = game.CoreGui.AnimsFolder,
	}
	synsaveinstance(Options)
end)
