
--[[
    KYZEN AMIBOT PVP v4.0
    RAW UI BASE
    UI + LOGO TOGGLE API ONLY
    No combat / farming logic
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

--==================================================
-- CONFIG
--==================================================

local CONFIG = {
    NAME = "KYZEN AMIBOT",
    VERSION = "PVP v4.0",

    -- Replace with your uploaded Roblox image asset ID.
    LOGO_IMAGE_ID = "rbxassetid://0",

    WIDTH = 740,
    HEIGHT = 510,
}

local C = {
    Background = Color3.fromRGB(10, 8, 20),
    Panel = Color3.fromRGB(18, 14, 34),
    Panel2 = Color3.fromRGB(27, 19, 48),

    Purple = Color3.fromRGB(155, 65, 255),
    PurpleDark = Color3.fromRGB(90, 35, 180),
    Cyan = Color3.fromRGB(0, 205, 255),

    White = Color3.fromRGB(245, 240, 255),
    Gray = Color3.fromRGB(155, 145, 180),
    Green = Color3.fromRGB(0, 235, 145),
}

--==================================================
-- CLEAN OLD UI
--==================================================

local Old = PlayerGui:FindFirstChild("KYZEN_AMIBOT")
if Old then
    Old:Destroy()
end

--==================================================
-- GUI ROOT
--==================================================

local Gui = Instance.new("ScreenGui")
Gui.Name = "KYZEN_AMIBOT"
Gui.ResetOnSpawn = false
Gui.IgnoreGuiInset = true
Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Gui.DisplayOrder = 999
Gui.Parent = PlayerGui

local Scale = Instance.new("UIScale")
Scale.Parent = Gui

local function UpdateScale()
    local camera = workspace.CurrentCamera
    if not camera then return end

    local viewport = camera.ViewportSize

    Scale.Scale = math.clamp(
        math.min(
            viewport.X / 950,
            viewport.Y / 650
        ),
        0.55,
        0.9
    )
end

UpdateScale()

if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal(
        "ViewportSize"
    ):Connect(UpdateScale)
end

--==================================================
-- UI HELPERS
--==================================================

local function New(class, props, parent)
    local obj = Instance.new(class)

    for key, value in pairs(props or {}) do
        obj[key] = value
    end

    obj.Parent = parent
    return obj
end

local function Round(obj, radius)
    New("UICorner", {
        CornerRadius = UDim.new(0, radius or 10)
    }, obj)
end

local function Outline(obj, color, thickness, transparency)
    return New("UIStroke", {
        Color = color or C.Purple,
        Thickness = thickness or 1,
        Transparency = transparency or 0.3,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    }, obj)
end

local function Text(parent, content, size, color, font)
    return New("TextLabel", {
        BackgroundTransparency = 1,
        Text = content,
        TextSize = size or 14,
        TextColor3 = color or C.White,
        Font = font or Enum.Font.GothamMedium,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center
    }, parent)
end

local function Button(parent, content, size, position)
    local button = New("TextButton", {
        Size = size,
        Position = position,
        BackgroundColor3 = C.Panel2,
        Text = content,
        TextColor3 = C.White,
        TextSize = 13,
        Font = Enum.Font.GothamSemibold,
        AutoButtonColor = false,
        BorderSizePixel = 0
    }, parent)

    Round(button, 9)
    Outline(button, C.Purple, 1, 0.55)

    button.MouseEnter:Connect(function()
        TweenService:Create(
            button,
            TweenInfo.new(0.15),
            {BackgroundColor3 = Color3.fromRGB(48, 29, 78)}
        ):Play()
    end)

    button.MouseLeave:Connect(function()
        TweenService:Create(
            button,
            TweenInfo.new(0.15),
            {BackgroundColor3 = C.Panel2}
        ):Play()
    end)

    return button
end

local function MakeDraggable(handle, target)
    local dragging = false
    local dragStart
    local startPosition

    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

            dragging = true
            dragStart = input.Position
            startPosition = target.Position

            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if not dragging then return end

        if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then

            local delta = input.Position - dragStart

            target.Position = UDim2.new(
                startPosition.X.Scale,
                startPosition.X.Offset + delta.X,
                startPosition.Y.Scale,
                startPosition.Y.Offset + delta.Y
            )
        end
    end)
end

--==================================================
-- MAIN WINDOW
--==================================================

local Main = New("Frame", {
    Name = "Main",
    Size = UDim2.fromOffset(CONFIG.WIDTH, CONFIG.HEIGHT),
    Position = UDim2.new(0.5, -CONFIG.WIDTH/2, 0.5, -CONFIG.HEIGHT/2),
    BackgroundColor3 = C.Background,
    BorderSizePixel = 0
}, Gui)

Round(Main, 15)
Outline(Main, C.Purple, 2, 0.08)

--==================================================
-- HEADER
--==================================================

local Header = New("Frame", {
    Size = UDim2.new(1, 0, 0, 76),
    BackgroundTransparency = 1
}, Main)

MakeDraggable(Header, Main)

local Crown = Text(Header, "♛", 43, C.Purple)
Crown.Position = UDim2.fromOffset(18, 5)
Crown.Size = UDim2.fromOffset(52, 60)
Crown.TextXAlignment = Enum.TextXAlignment.Center

local Brand = Text(
    Header,
    "KYZEN",
    25,
    C.White,
    Enum.Font.GothamBlack
)
Brand.Position = UDim2.fromOffset(78, 9)
Brand.Size = UDim2.fromOffset(180, 30)

local SubBrand = Text(
    Header,
    "AMIBOT  •  PVP v4.0",
    11,
    C.Purple
)
SubBrand.Position = UDim2.fromOffset(80, 39)
SubBrand.Size = UDim2.fromOffset(200, 20)

local Minimize = Button(
    Header,
    "−",
    UDim2.fromOffset(34, 32),
    UDim2.new(1, -88, 0, 19)
)
Minimize.TextSize = 23

local Close = Button(
    Header,
    "×",
    UDim2.fromOffset(34, 32),
    UDim2.new(1, -46, 0, 19)
)
Close.TextSize = 22

--==================================================
-- MAIN BODY
--==================================================

local Body = New("Frame", {
    Position = UDim2.fromOffset(12, 78),
    Size = UDim2.new(1, -24, 1, -90),
    BackgroundTransparency = 1
}, Main)

--==================================================
-- SIDEBAR
--==================================================

local Sidebar = New("Frame", {
    Size = UDim2.new(0, 175, 1, 0),
    BackgroundColor3 = C.Panel,
    BorderSizePixel = 0
}, Body)

Round(Sidebar, 12)
Outline(Sidebar, C.PurpleDark, 1, 0.55)

local StatusBox = New("Frame", {
    Position = UDim2.new(0, 8, 1, -47),
    Size = UDim2.new(1, -16, 0, 37),
    BackgroundColor3 = C.Background
}, Sidebar)

Round(StatusBox, 8)
Outline(StatusBox, C.Purple, 1, 0.55)

local StatusText = Text(
    StatusBox,
    "●  STATUS: READY",
    11,
    C.Green
)
StatusText.Position = UDim2.fromOffset(10, 0)
StatusText.Size = UDim2.new(1, -15, 1, 0)

--==================================================
-- CONTENT
--==================================================

local Content = New("Frame", {
    Position = UDim2.fromOffset(185, 0),
    Size = UDim2.new(1, -185, 1, 0),
    BackgroundTransparency = 1
}, Body)

local TabNames = {
    {"⚔", "Combat"},
    {"✦", "Auto Farm"},
    {"♢", "PvP Assist"},
    {"✧", "Skills"},
    {"◉", "Visuals"},
    {"⚙", "Misc"},
    {"⚙", "Settings"},
    {"♜", "Credits"},
}

local Pages = {}
local TabButtons = {}

for i, data in ipairs(TabNames) do

    local tab = Button(
        Sidebar,
        data[1] .. "    " .. data[2],
        UDim2.new(1, -16, 0, 39),
        UDim2.fromOffset(8, 10 + (i-1)*44)
    )

    tab.TextXAlignment = Enum.TextXAlignment.Left
    tab.TextSize = 13

    TabButtons[data[2]] = tab

    local page = New("ScrollingFrame", {
        Name = data[2],
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = C.Purple,
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        Visible = false
    }, Content)

    New("UIPadding", {
        PaddingLeft = UDim.new(0, 7),
        PaddingRight = UDim.new(0, 7),
        PaddingBottom = UDim.new(0, 10)
    }, page)

    New("UIListLayout", {
        Padding = UDim.new(0, 9),
        SortOrder = Enum.SortOrder.LayoutOrder
    }, page)

    Pages[data[2]] = page
end

--==================================================
-- PAGE API / TAB SYSTEM
--==================================================

local TabChanged = Instance.new("BindableEvent")

local CurrentTab = nil

local function SelectTab(name)
    if not Pages[name] then
        return false
    end

    CurrentTab = name

    for tabName, page in pairs(Pages) do
        page.Visible = tabName == name
    end

    for tabName, button in pairs(TabButtons) do
        local selected = tabName == name

        button.BackgroundColor3 = selected
            and Color3.fromRGB(57, 28, 100)
            or C.Panel2

        button.TextColor3 = selected and C.White or C.Gray

        local stroke = button:FindFirstChildOfClass("UIStroke")
        if stroke then
            stroke.Color = selected and C.Purple or C.PurpleDark
            stroke.Transparency = selected and 0 or 0.65
        end
    end

    TabChanged:Fire(name)

    return true
end

for name, button in pairs(TabButtons) do
    button.MouseButton1Click:Connect(function()
        SelectTab(name)
    end)
end

--==================================================
-- RAW PAGE CONTENT
--==================================================

local function AddSection(page, title)
    local section = New("Frame", {
        Size = UDim2.new(1, -4, 0, 37),
        BackgroundColor3 = C.Panel2
    }, page)

    Round(section, 8)
    Outline(section, C.Purple, 1, 0.6)

    local label = Text(
        section,
        "✦   " .. title,
        14,
        C.White,
        Enum.Font.GothamBold
    )

    label.Position = UDim2.fromOffset(12, 0)
    label.Size = UDim2.new(1, -20, 1, 0)

    return section
end

local function AddPlaceholder(page, title)
    local box = New("Frame", {
        Size = UDim2.new(1, -4, 0, 65),
        BackgroundColor3 = C.Panel
    }, page)

    Round(box, 9)
    Outline(box, C.PurpleDark, 1, 0.65)

    local label = Text(box, title, 13, C.White)
    label.Position = UDim2.fromOffset(13, 5)
    label.Size = UDim2.new(1, -25, 0, 25)

    local sub = Text(box, "MODULE SLOT  •  READY TO CONNECT", 9, C.Gray)
    sub.Position = UDim2.fromOffset(13, 31)
    sub.Size = UDim2.new(1, -25, 0, 20)

    return box
end

AddSection(Pages.Combat, "COMBAT SETTINGS")
AddPlaceholder(Pages.Combat, "Combat Module")
AddPlaceholder(Pages.Combat, "Combat Options")

AddSection(Pages["Auto Farm"], "FARM SETTINGS")
AddPlaceholder(Pages["Auto Farm"], "Auto Farm Module")

AddSection(Pages["PvP Assist"], "PVP ASSIST")
AddPlaceholder(Pages["PvP Assist"], "PvP Assist Module")

AddSection(Pages.Skills, "SKILL TRACKER")
AddPlaceholder(Pages.Skills, "Z  •  X  •  C  •  V")

AddSection(Pages.Visuals, "VISUAL SETTINGS")
AddPlaceholder(Pages.Visuals, "Visual Module")

AddSection(Pages.Misc, "MISCELLANEOUS")
AddPlaceholder(Pages.Misc, "Misc Module")

AddSection(Pages.Settings, "INTERFACE SETTINGS")
AddPlaceholder(Pages.Settings, "Interface Configuration")

AddSection(Pages.Credits, "DEVELOPMENT")
AddPlaceholder(Pages.Credits, "KYZEN AMIBOT PVP v4.0")

--==================================================
-- RIGHT SIDE HUD
--==================================================

local function FloatingPanel(title, position, size)
    local frame = New("Frame", {
        Position = position,
        Size = size,
        BackgroundColor3 = C.Background,
        BorderSizePixel = 0
    }, Gui)

    Round(frame, 11)
    Outline(frame, C.Purple, 1.5, 0.15)

    local header = Text(
        frame,
        title,
        13,
        C.White,
        Enum.Font.GothamBold
    )

    header.Position = UDim2.fromOffset(11, 3)
    header.Size = UDim2.new(1, -20, 0, 32)

    local line = New("Frame", {
        Position = UDim2.fromOffset(10, 37),
        Size = UDim2.new(1, -20, 0, 1),
        BackgroundColor3 = C.Purple
    }, frame)

    return frame
end

local CombatInfo = FloatingPanel(
    "⚔  COMBAT INFO",
    UDim2.new(1, -225, 0, 95),
    UDim2.fromOffset(210, 125)
)

local TargetLabel = Text(CombatInfo, "Target: --", 12, C.White)
TargetLabel.Position = UDim2.fromOffset(12, 45)
TargetLabel.Size = UDim2.new(1, -20, 0, 22)

local DistanceLabel = Text(CombatInfo, "Distance: --", 12, C.Cyan)
DistanceLabel.Position = UDim2.fromOffset(12, 72)
DistanceLabel.Size = UDim2.new(1, -20, 0, 22)

local ComboLabel = Text(CombatInfo, "Combo: --", 12, C.Purple)
ComboLabel.Position = UDim2.fromOffset(12, 97)
ComboLabel.Size = UDim2.new(1, -20, 0, 22)

local SkillPanel = FloatingPanel(
    "✦  SKILL TRACKER",
    UDim2.new(1, -225, 0, 235),
    UDim2.fromOffset(210, 165)
)

for i, key in ipairs({"Z", "X", "C", "V"}) do
    local y = 45 + (i-1)*29

    local keyButton = Button(
        SkillPanel,
        key,
        UDim2.fromOffset(34, 24),
        UDim2.fromOffset(11, y)
    )

    keyButton.TextSize = 12

    local state = Text(SkillPanel, "READY", 11, C.Green)
    state.Position = UDim2.new(1, -83, 0, y)
    state.Size = UDim2.fromOffset(70, 24)
    state.TextXAlignment = Enum.TextXAlignment.Right
end

--==================================================
-- LOGO IMAGE BUTTON
--==================================================

local LogoButton = New("ImageButton", {
    Name = "KYZEN_LogoToggle",
    Size = UDim2.fromOffset(52, 52),
    Position = UDim2.new(0, 18, 0, 115),
    BackgroundColor3 = C.Panel,
    Image = CONFIG.LOGO_IMAGE_ID,
    ImageColor3 = C.White,
    ImageTransparency = 1,
    AutoButtonColor = false,
    BorderSizePixel = 0
}, Gui)

Round(LogoButton, 15)
Outline(LogoButton, C.Purple, 2, 0)

local LogoFallback = Text(
    LogoButton,
    "♛",
    32,
    C.Purple,
    Enum.Font.GothamBlack
)

LogoFallback.Size = UDim2.fromScale(1, 1)
LogoFallback.TextXAlignment = Enum.TextXAlignment.Center

if CONFIG.LOGO_IMAGE_ID ~= "rbxassetid://0" then
    LogoButton.ImageTransparency = 0
    LogoFallback.Visible = false
end

MakeDraggable(LogoButton, LogoButton)

-- Tap logo: hide / show Main + HUD

local function ToggleInterface()
    local newState = not Main.Visible

    Main.Visible = newState
    CombatInfo.Visible = newState
    SkillPanel.Visible = newState

    return newState
end

LogoButton.Activated:Connect(ToggleInterface)

--==================================================
-- MINIMIZE / CLOSE
--==================================================

local minimized = false

Minimize.Activated:Connect(function()
    minimized = not minimized

    Body.Visible = not minimized

    Main.Size = minimized
        and UDim2.fromOffset(CONFIG.WIDTH, 76)
        or UDim2.fromOffset(CONFIG.WIDTH, CONFIG.HEIGHT)
end)

Close.Activated:Connect(function()
    ToggleInterface()
end)

--==================================================
-- PUBLIC API
--==================================================

local API = {}

API.Gui = Gui
API.Main = Main
API.LogoButton = LogoButton
API.Pages = Pages
API.TabButtons = TabButtons

API.SelectTab = SelectTab
API.GetCurrentTab = function()
    return CurrentTab
end

API.GetPage = function(name)
    return Pages[name]
end

API.SetVisible = function(state)
    state = state == true

    Main.Visible = state
    CombatInfo.Visible = state
    SkillPanel.Visible = state

    return state
end

API.Toggle = ToggleInterface

API.IsVisible = function()
    return Main.Visible
end

API.OnTabChanged = function(callback)
    return TabChanged.Event:Connect(callback)
end

API.SetLogoImage = function(assetId)
    if type(assetId) ~= "string" then
        return false
    end

    LogoButton.Image = assetId
    LogoButton.ImageTransparency = 0
    LogoFallback.Visible = false

    return true
end

API.Destroy = function()
    TabChanged:Destroy()
    Gui:Destroy()

    if _G.KYZEN_AMIBOT == API then
        _G.KYZEN_AMIBOT = nil
    end
end

_G.KYZEN_AMIBOT = API

--==================================================
-- START
--==================================================

SelectTab("Combat")

print("[KYZEN AMIBOT] RAW UI LOADED")
print("[KYZEN AMIBOT] API: _G.KYZEN_AMIBOT")
