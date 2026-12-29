-- PHONGHUBONTOP - giao dien moi cho Roblox Studio
-- Dat LocalScript nay ben trong ScreenGui trong StarterGui.

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local LOGO = "rbxthumb://type=Asset&id=131629963202224&w=420&h=420"
local ACCENT = Color3.fromRGB(0, 200, 150)
local BG = Color3.fromRGB(16, 20, 28)
local PANEL = Color3.fromRGB(26, 32, 44)
local TEXT = Color3.fromRGB(240, 244, 250)
local SUBTEXT = Color3.fromRGB(150, 160, 178)

local gui = script.Parent
gui.ResetOnSpawn = false

local function new(class, props, parent)
	local obj = Instance.new(class)
	for key, value in pairs(props) do
		obj[key] = value
	end
	obj.Parent = parent
	return obj
end

local function round(obj, radius)
	new("UICorner", { CornerRadius = UDim.new(0, radius) }, obj)
end

local function label(parent, text, size, pos, textSize, color, font)
	return new("TextLabel", {
		BackgroundTransparency = 1,
		Text = text,
		Size = size,
		Position = pos,
		TextSize = textSize,
		TextColor3 = color or TEXT,
		Font = font or Enum.Font.Gotham,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextWrapped = true,
	}, parent)
end

local function button(parent, text, size, pos, color)
	local b = new("TextButton", {
		Text = text,
		Size = size,
		Position = pos,
		BackgroundColor3 = color or PANEL,
		TextColor3 = TEXT,
		TextSize = 14,
		Font = Enum.Font.GothamBold,
		AutoButtonColor = true,
	}, parent)
	round(b, 8)
	return b
end

-- Cua so chinh
local window = new("Frame", {
	Name = "PhongHub",
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromOffset(460, 290),
	BackgroundColor3 = BG,
	ClipsDescendants = true,
}, gui)
round(window, 14)
new("UIStroke", { Color = ACCENT, Thickness = 1.5, Transparency = 0.3 }, window)
local scale = new("UIScale", {}, window)

-- Tu thu nho tren man hinh dien thoai
local camera = workspace.CurrentCamera
local function fitScale()
	local v = camera.ViewportSize
	return math.min(1, (v.X - 20) / 460, (v.Y - 20) / 290)
end

-- Thanh tieu de
local topbar = new("Frame", {
	Size = UDim2.new(1, 0, 0, 52),
	BackgroundTransparency = 1,
	Active = true,
}, window)
local smallLogo = new("ImageLabel", {
	Size = UDim2.fromOffset(36, 36),
	Position = UDim2.fromOffset(12, 8),
	BackgroundTransparency = 1,
	Image = LOGO,
	ScaleType = Enum.ScaleType.Fit,
}, topbar)
round(smallLogo, 8)
label(topbar, "PHONGHUBONTOP", UDim2.new(1, -110, 1, 0), UDim2.fromOffset(58, 0), 18, TEXT, Enum.Font.GothamBlack)
local closeButton = button(topbar, "X", UDim2.fromOffset(32, 32), UDim2.new(1, -42, 0, 10))

-- Thanh ben va noi dung
local sidebar = new("Frame", {
	Size = UDim2.new(0, 126, 1, -64),
	Position = UDim2.fromOffset(10, 54),
	BackgroundTransparency = 1,
}, window)
new("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, sidebar)

local content = new("Frame", {
	Size = UDim2.new(1, -156, 1, -64),
	Position = UDim2.fromOffset(146, 54),
	BackgroundColor3 = PANEL,
}, window)
round(content, 10)

local pages, tabs = {}, {}

local function selectTab(name)
	for key, page in pairs(pages) do
		page.Visible = key == name
		tabs[key].BackgroundColor3 = key == name and ACCENT or PANEL
	end
end

local function addTab(name, order)
	local tab = button(sidebar, name, UDim2.new(1, 0, 0, 36), UDim2.new())
	tab.LayoutOrder = order
	local page = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = false }, content)
	tabs[name], pages[name] = tab, page
	tab.Activated:Connect(function()
		selectTab(name)
	end)
	return page
end

-- Trang chu
local home = addTab("Trang chủ", 1)
local bigLogo = new("ImageLabel", {
	Size = UDim2.fromOffset(130, 130),
	Position = UDim2.new(0.5, -65, 0, 18),
	BackgroundTransparency = 1,
	Image = LOGO,
	ScaleType = Enum.ScaleType.Fit,
}, home)
round(bigLogo, 16)
local player = game:GetService("Players").LocalPlayer
local hello = label(home, "Xin chào, " .. player.DisplayName .. "!", UDim2.new(1, -20, 0, 30), UDim2.new(0, 10, 0, 164), 16, TEXT, Enum.Font.GothamBold)
hello.TextXAlignment = Enum.TextXAlignment.Center

-- Cai dat
local settings = addTab("Cài đặt", 2)
label(settings, "Kích thước giao diện", UDim2.new(1, -28, 0, 24), UDim2.fromOffset(14, 14), 15, TEXT, Enum.Font.GothamBold)
local userScale = 1
for i, option in ipairs({ { "Nhỏ", 0.85 }, { "Vừa", 1 }, { "Lớn", 1.15 } }) do
	local b = button(settings, option[1], UDim2.fromOffset(80, 34), UDim2.fromOffset(14 + (i - 1) * 90, 48), BG)
	b.Activated:Connect(function()
		userScale = option[2]
		scale.Scale = math.min(userScale, fitScale() * userScale)
	end)
end
label(settings, "Phím RightShift: ẩn / hiện menu", UDim2.new(1, -28, 0, 24), UDim2.fromOffset(14, 100), 13, SUBTEXT)

-- Thong tin
local info = addTab("Thông tin", 3)
label(info, "PHONGHUBONTOP", UDim2.new(1, -28, 0, 24), UDim2.fromOffset(14, 14), 16, ACCENT, Enum.Font.GothamBold)
label(info, "Giao diện mẫu làm trên Roblox Studio.", UDim2.new(1, -28, 0, 60), UDim2.fromOffset(14, 44), 13, SUBTEXT)

selectTab("Trang chủ")

-- Nut logo de mo lai menu
local openButton = new("ImageButton", {
	Name = "OpenButton",
	Size = UDim2.fromOffset(54, 54),
	Position = UDim2.new(0, 14, 0.5, -27),
	BackgroundColor3 = BG,
	Image = LOGO,
	ScaleType = Enum.ScaleType.Fit,
	Visible = false,
}, gui)
round(openButton, 27)
new("UIStroke", { Color = ACCENT, Thickness = 2 }, openButton)

local open = true
local busy = false
local tweenInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quad)

local function setOpen(value)
	if busy or value == open then
		return
	end
	busy, open = true, value
	local target = math.min(userScale, fitScale() * userScale)
	if value then
		window.Visible = true
		openButton.Visible = false
		scale.Scale = target * 0.8
		local t = TweenService:Create(scale, tweenInfo, { Scale = target })
		t:Play()
		t.Completed:Wait()
	else
		local t = TweenService:Create(scale, tweenInfo, { Scale = target * 0.8 })
		t:Play()
		t.Completed:Wait()
		window.Visible = false
		openButton.Visible = true
	end
	busy = false
end

closeButton.Activated:Connect(function()
	setOpen(false)
end)
openButton.Activated:Connect(function()
	setOpen(true)
end)
UserInputService.InputBegan:Connect(function(input, processed)
	if not processed and input.KeyCode == Enum.KeyCode.RightShift then
		setOpen(not open)
	end
end)

-- Keo cua so bang thanh tieu de (chuot va cam ung)
local dragInput, dragStart, startPos
topbar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragInput, dragStart, startPos = input, input.Position, window.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragInput = nil
			end
		end)
	end
end)
UserInputService.InputChanged:Connect(function(input)
	if not dragInput then
		return
	end
	if input == dragInput or input.UserInputType == Enum.UserInputType.MouseMovement then
		local d = input.Position - dragStart
		window.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
	end
end)

scale.Scale = fitScale()
