--[[
    ELITE SCRIPT — ELITE LABS EDITION v3.3
    Creators: NANI • NITHISH • SEYAL
    - Elite Script Intro Banner Animation
    - Center Medium Glass Panel + Top Drag Grip + Smooth Floating "E" Button
    - 4 Tabs: ⚙ Default (LIVE Count + Speed + Noclip + Auto-Typer + Reset + Rejoin) | ⚡ Powers | 🟢 Active (RE + OFF) | 👑 Credits
    - Fixed Continuous Hitbox (White Transparent + Red Leg Light + CanTouch/CanQuery/Massless)
    - 1-Tap "RE" Button: Auto-pastes command into command bar & presses Enter itself
]]

-- ============================================================
--  CLEANUP OLD OVERLAY & BANNER
-- ============================================================
pcall(function()
    local parent = (gethui and gethui()) or game:GetService("CoreGui")
    for _, name in ipairs({"IY_GlassOverlay", "EliteScript_Banner"}) do
        local old = parent:FindFirstChild(name)
        if old then old:Destroy() end
        local oldCore = game:GetService("CoreGui"):FindFirstChild(name)
        if oldCore then oldCore:Destroy() end
    end
    local oldPad = workspace:FindFirstChild("Elite_FloatPad")
    if oldPad then oldPad:Destroy() end
end)

-- ============================================================
--  THEME COLORS (Midnight Glass + Cyan / Violet Gradient)
-- ============================================================
local THEME = {
    BG_DARK      = Color3.fromRGB(14, 16, 26),
    BG_SUB       = Color3.fromRGB(24, 28, 44),
    BTN_BG       = Color3.fromRGB(36, 42, 64),
    CYAN         = Color3.fromRGB(0, 210, 255),
    VIOLET       = Color3.fromRGB(138, 92, 246),
    GREEN        = Color3.fromRGB(46, 229, 130),
    ROSE         = Color3.fromRGB(244, 63, 94),
    GOLD         = Color3.fromRGB(250, 204, 21),
    TEXT         = Color3.fromRGB(245, 247, 255),
    TEXT_DIM     = Color3.fromRGB(155, 165, 195),
    STROKE       = Color3.fromRGB(255, 255, 255),
}

local function addAccentGradient(parent, rotation)
    local g = Instance.new("UIGradient")
    g.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, THEME.CYAN),
        ColorSequenceKeypoint.new(1, THEME.VIOLET),
    })
    g.Rotation = rotation or 45
    g.Parent = parent
    return g
end

-- ============================================================
--  INTRO ANIMATION: ELITE SCRIPT BANNER
-- ============================================================
local function playEliteBanner()
    local TweenService = game:GetService("TweenService")
    local CoreGui      = game:GetService("CoreGui")
    local parentGui    = (gethui and gethui()) or CoreGui

    local bannerGui = Instance.new("ScreenGui")
    bannerGui.Name = "EliteScript_Banner"
    bannerGui.ResetOnSpawn = false
    bannerGui.DisplayOrder = 2147483647
    bannerGui.IgnoreGuiInset = true
    bannerGui.Parent = parentGui

    local backdrop = Instance.new("Frame")
    backdrop.Size = UDim2.new(1, 0, 1, 0)
    backdrop.BackgroundColor3 = Color3.fromRGB(6, 8, 16)
    backdrop.BackgroundTransparency = 1
    backdrop.BorderSizePixel = 0
    backdrop.Parent = bannerGui

    local card = Instance.new("Frame")
    card.AnchorPoint = Vector2.new(0.5, 0.5)
    card.Position = UDim2.new(0.5, 0, 0.56, 0)
    card.Size = UDim2.new(0, 320, 0, 108)
    card.BackgroundColor3 = THEME.BG_DARK
    card.BackgroundTransparency = 1
    card.BorderSizePixel = 0
    card.ClipsDescendants = true
    card.Parent = bannerGui
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 16)

    local cardStroke = Instance.new("UIStroke", card)
    cardStroke.Color = THEME.STROKE
    cardStroke.Transparency = 1
    cardStroke.Thickness = 1.5
    addAccentGradient(cardStroke, 35)

    local cardScale = Instance.new("UIScale", card)
    cardScale.Scale = 0.85

    local topGlow = Instance.new("Frame")
    topGlow.Size = UDim2.new(1, 0, 0, 3)
    topGlow.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    topGlow.BackgroundTransparency = 1
    topGlow.BorderSizePixel = 0
    topGlow.Parent = card
    addAccentGradient(topGlow, 0)

    local shimmer = Instance.new("Frame")
    shimmer.Size = UDim2.new(0.35, 0, 1.8, 0)
    shimmer.Position = UDim2.new(-0.5, 0, -0.4, 0)
    shimmer.Rotation = 20
    shimmer.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    shimmer.BackgroundTransparency = 0.86
    shimmer.BorderSizePixel = 0
    shimmer.Parent = card

    local shimmerGrad = Instance.new("UIGradient", shimmer)
    shimmerGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.5, 0.25),
        NumberSequenceKeypoint.new(1, 1)
    })

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -24, 0, 34)
    title.Position = UDim2.new(0, 12, 0, 16)
    title.BackgroundTransparency = 1
    title.Text = "ELITE SCRIPT"
    title.TextColor3 = THEME.TEXT
    title.TextTransparency = 1
    title.Font = Enum.Font.GothamBlack
    title.TextSize = 25
    title.Parent = card

    local subtitle = Instance.new("TextLabel")
    subtitle.Size = UDim2.new(1, -24, 0, 18)
    subtitle.Position = UDim2.new(0, 12, 0, 52)
    subtitle.BackgroundTransparency = 1
    subtitle.Text = "ELITE LABS  •  NANI • NITHISH • SEYAL"
    subtitle.TextColor3 = THEME.CYAN
    subtitle.TextTransparency = 1
    subtitle.Font = Enum.Font.GothamSemibold
    subtitle.TextSize = 11
    subtitle.Parent = card

    local barBg = Instance.new("Frame")
    barBg.Size = UDim2.new(1, -36, 0, 4)
    barBg.Position = UDim2.new(0, 18, 1, -16)
    barBg.BackgroundColor3 = THEME.STROKE
    barBg.BackgroundTransparency = 1
    barBg.BorderSizePixel = 0
    barBg.Parent = card
    Instance.new("UICorner", barBg).CornerRadius = UDim.new(1, 0)

    local barFill = Instance.new("Frame")
    barFill.Size = UDim2.new(0, 0, 1, 0)
    barFill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    barFill.BackgroundTransparency = 1
    barFill.BorderSizePixel = 0
    barFill.Parent = barBg
    Instance.new("UICorner", barFill).CornerRadius = UDim.new(1, 0)
    addAccentGradient(barFill, 0)

    local easeIn = TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    TweenService:Create(backdrop, easeIn, { BackgroundTransparency = 0.65 }):Play()
    TweenService:Create(card, easeIn, { Position = UDim2.new(0.5, 0, 0.5, 0), BackgroundTransparency = 0.14 }):Play()
    TweenService:Create(cardScale, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
    TweenService:Create(cardStroke, easeIn, { Transparency = 0.45 }):Play()
    TweenService:Create(topGlow, easeIn, { BackgroundTransparency = 0.05 }):Play()
    TweenService:Create(title, easeIn, { TextTransparency = 0 }):Play()
    TweenService:Create(subtitle, easeIn, { TextTransparency = 0.1 }):Play()
    TweenService:Create(barBg, easeIn, { BackgroundTransparency = 0.88 }):Play()
    TweenService:Create(barFill, easeIn, { BackgroundTransparency = 0 }):Play()

    task.wait(0.2)

    TweenService:Create(shimmer, TweenInfo.new(0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
        Position = UDim2.new(1.3, 0, -0.4, 0)
    }):Play()

    local loadTween = TweenService:Create(barFill, TweenInfo.new(0.95, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
        Size = UDim2.new(1, 0, 1, 0)
    })
    loadTween:Play()
    loadTween.Completed:Wait()
    task.wait(0.12)

    local easeOut = TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
    TweenService:Create(backdrop, easeOut, { BackgroundTransparency = 1 }):Play()
    TweenService:Create(card, easeOut, { Position = UDim2.new(0.5, 0, 0.44, 0), BackgroundTransparency = 1 }):Play()
    TweenService:Create(cardScale, easeOut, { Scale = 0.9 }):Play()
    TweenService:Create(cardStroke, easeOut, { Transparency = 1 }):Play()
    TweenService:Create(topGlow, easeOut, { BackgroundTransparency = 1 }):Play()
    TweenService:Create(title, easeOut, { TextTransparency = 1 }):Play()
    TweenService:Create(subtitle, easeOut, { TextTransparency = 1 }):Play()
    TweenService:Create(barBg, easeOut, { BackgroundTransparency = 1 }):Play()
    local exitFill = TweenService:Create(barFill, easeOut, { BackgroundTransparency = 1 })
    exitFill:Play()
    exitFill.Completed:Wait()

    bannerGui:Destroy()
end

playEliteBanner()

-- ============================================================
--  PART 1: LOAD ORIGINAL INFINITE YIELD (BACKGROUND)
-- ============================================================
if not IY_LOADED then
    task.spawn(function()
        pcall(function()
            loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"))()
        end)
    end)
    task.wait(0.8)
end

-- ============================================================
--  PART 2: SERVICES & GLOBAL CONNECTIONS TRACKER
-- ============================================================
local Players          = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService     = game:GetService("TweenService")
local RunService       = game:GetService("RunService")
local Lighting         = game:GetService("Lighting")
local TeleportService  = game:GetService("TeleportService")
local CoreGui          = game:GetService("CoreGui")

local LP = Players.LocalPlayer
local scriptAlive = true
local scriptConnections = {}
local DEFAULT_GRAVITY = workspace.Gravity

-- Optional: Add your own backend API URL here for global cross-server live count
local LIVE_API_URL = ""

local function trackConn(conn)
    table.insert(scriptConnections, conn)
    return conn
end

local sg = Instance.new("ScreenGui")
sg.Name = "IY_GlassOverlay"
sg.ResetOnSpawn = false
sg.DisplayOrder = 2147483647
sg.IgnoreGuiInset = true
sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
pcall(function()
    sg.Parent = (gethui and gethui()) or CoreGui
end)

-- Hide duplicate original IY UI
task.spawn(function()
    task.wait(1.5)
    for _, v in ipairs(CoreGui:GetDescendants()) do
        if v:IsA("TextLabel") and typeof(v.Text) == "string" and v.Text:find("Infinite Yield FE") then
            if v.Parent then v.Parent.Visible = false end
        end
        if (v:IsA("TextButton") or v:IsA("TextLabel")) and v.Text == "IY" then
            if v.Parent and v.Parent.Name ~= "E_Floating" then
                v.Parent.Visible = false
            end
        end
    end
end)

-- ============================================================
--  FLOATING "E" BUTTON (SMOOTH GLOBAL DRAG + TAP)
-- ============================================================
local touchBar = Instance.new("TextButton")
touchBar.Name = "E_Floating"
touchBar.Parent = sg
touchBar.AnchorPoint = Vector2.new(0, 0)
touchBar.Size = UDim2.new(0, 48, 0, 48)
touchBar.Position = UDim2.new(1, -64, 0.5, -24)
touchBar.BackgroundColor3 = THEME.BG_DARK
touchBar.BackgroundTransparency = 0.15
touchBar.BorderSizePixel = 0
touchBar.Text = "E"
touchBar.TextColor3 = THEME.TEXT
touchBar.Font = Enum.Font.GothamBlack
touchBar.TextSize = 22
touchBar.AutoButtonColor = false
touchBar.Active = true
touchBar.ZIndex = 50
Instance.new("UICorner", touchBar).CornerRadius = UDim.new(1, 0)

local tbs = Instance.new("UIStroke", touchBar)
tbs.Color = THEME.STROKE
tbs.Transparency = 0.25
tbs.Thickness = 1.8
addAccentGradient(tbs, 45)

-- ============================================================
--  MEDIUM CENTER PANEL (355 x 305)
-- ============================================================
local panel = Instance.new("Frame")
panel.Name = "MainPanel"
panel.Parent = sg
panel.AnchorPoint = Vector2.new(0.5, 0.5)
panel.Size = UDim2.new(0, 355, 0, 305)
panel.Position = UDim2.new(0.5, 0, 0.5, 0)
panel.BackgroundColor3 = THEME.BG_DARK
panel.BackgroundTransparency = 0.12
panel.BorderSizePixel = 0
panel.Visible = false
panel.Active = true
panel.ZIndex = 10
Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 16)

local panelStroke = Instance.new("UIStroke", panel)
panelStroke.Color = THEME.STROKE
panelStroke.Transparency = 0.55
panelStroke.Thickness = 1.4
addAccentGradient(panelStroke, 35)

local panelScale = Instance.new("UIScale", panel)
panelScale.Scale = 0.88

local panelGlow = Instance.new("Frame")
panelGlow.Parent = panel
panelGlow.Size = UDim2.new(0.6, 0, 0, 2)
panelGlow.AnchorPoint = Vector2.new(0.5, 0)
panelGlow.Position = UDim2.new(0.5, 0, 0, 0)
panelGlow.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
panelGlow.BorderSizePixel = 0
panelGlow.ZIndex = 12
addAccentGradient(panelGlow, 0)

-- ============================================================
--  TOP HEADER + CENTER DRAG GRIP + MINIMIZE "X"
-- ============================================================
local headerDrag = Instance.new("Frame")
headerDrag.Name = "HeaderDrag"
headerDrag.Parent = panel
headerDrag.Size = UDim2.new(1, 0, 0, 36)
headerDrag.BackgroundTransparency = 1
headerDrag.Active = true
headerDrag.ZIndex = 13

local gripPill = Instance.new("Frame")
gripPill.Parent = headerDrag
gripPill.AnchorPoint = Vector2.new(0.5, 0.5)
gripPill.Size = UDim2.new(0, 48, 0, 4)
gripPill.Position = UDim2.new(0.5, 0, 0, 8)
gripPill.BackgroundColor3 = THEME.TEXT_DIM
gripPill.BackgroundTransparency = 0.35
gripPill.BorderSizePixel = 0
gripPill.ZIndex = 14
Instance.new("UICorner", gripPill).CornerRadius = UDim.new(1, 0)

local panelTitle = Instance.new("TextLabel")
panelTitle.Parent = headerDrag
panelTitle.Size = UDim2.new(1, -48, 0, 18)
panelTitle.Position = UDim2.new(0, 12, 0, 15)
panelTitle.BackgroundTransparency = 1
panelTitle.Text = "ELITE LABS  •  SMART IY v3.3"
panelTitle.TextColor3 = THEME.TEXT
panelTitle.Font = Enum.Font.GothamBold
panelTitle.TextSize = 11
panelTitle.TextXAlignment = Enum.TextXAlignment.Left
panelTitle.ZIndex = 14

local closeBtn = Instance.new("TextButton")
closeBtn.Parent = headerDrag
closeBtn.Size = UDim2.new(0, 26, 0, 22)
closeBtn.Position = UDim2.new(1, -34, 0, 8)
closeBtn.BackgroundColor3 = THEME.BTN_BG
closeBtn.BackgroundTransparency = 0.35
closeBtn.BorderSizePixel = 0
closeBtn.Text = "✕"
closeBtn.TextColor3 = THEME.TEXT
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 12
closeBtn.ZIndex = 18
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 7)

-- ============================================================
--  COMMAND BAR (DEFAULT MOBILE KEYBOARD + AUTO-TYPER) + RUN
-- ============================================================
local cmdBox = Instance.new("TextBox")
cmdBox.Parent = panel
cmdBox.Size = UDim2.new(1, -84, 0, 32)
cmdBox.Position = UDim2.new(0, 12, 0, 40)
cmdBox.BackgroundColor3 = THEME.BG_SUB
cmdBox.BackgroundTransparency = 0.15
cmdBox.BorderSizePixel = 0
cmdBox.PlaceholderText = "Type command (ex: hitbox nith 20, locate nith, fly)"
cmdBox.PlaceholderColor3 = THEME.TEXT_DIM
cmdBox.Text = ""
cmdBox.TextColor3 = THEME.TEXT
cmdBox.Font = Enum.Font.Gotham
cmdBox.TextSize = 11
cmdBox.TextXAlignment = Enum.TextXAlignment.Left
cmdBox.ClearTextOnFocus = false
cmdBox.TextEditable = true
cmdBox.Active = true
cmdBox.ZIndex = 15
Instance.new("UICorner", cmdBox).CornerRadius = UDim.new(0, 9)
local cs = Instance.new("UIStroke", cmdBox)
cs.Color = THEME.CYAN; cs.Transparency = 0.72; cs.Thickness = 1
local cp = Instance.new("UIPadding", cmdBox)
cp.PaddingLeft = UDim.new(0, 10); cp.PaddingRight = UDim.new(0, 8)

local runBtn = Instance.new("TextButton")
runBtn.Parent = panel
runBtn.Size = UDim2.new(0, 60, 0, 32)
runBtn.Position = UDim2.new(1, -72, 0, 40)
runBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
runBtn.BackgroundTransparency = 0.05
runBtn.BorderSizePixel = 0
runBtn.Text = "RUN"
runBtn.TextColor3 = THEME.TEXT
runBtn.Font = Enum.Font.GothamBlack
runBtn.TextSize = 12
runBtn.ZIndex = 16
Instance.new("UICorner", runBtn).CornerRadius = UDim.new(0, 9)
addAccentGradient(runBtn, 30)

-- ============================================================
--  4 TABS: ⚙ Default | ⚡ Powers | 🟢 Active | 👑 Credits
-- ============================================================
local tabBar = Instance.new("Frame")
tabBar.Parent = panel
tabBar.Size = UDim2.new(1, -24, 0, 28)
tabBar.Position = UDim2.new(0, 12, 0, 78)
tabBar.BackgroundColor3 = THEME.BG_SUB
tabBar.BackgroundTransparency = 0.25
tabBar.BorderSizePixel = 0
tabBar.ZIndex = 14
Instance.new("UICorner", tabBar).CornerRadius = UDim.new(0, 8)

local tabLayout = Instance.new("UIListLayout", tabBar)
tabLayout.FillDirection = Enum.FillDirection.Horizontal
tabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
tabLayout.VerticalAlignment = Enum.VerticalAlignment.Center
tabLayout.Padding = UDim.new(0, 3)

local function makeTabBtn(text)
    local b = Instance.new("TextButton")
    b.Parent = tabBar
    b.Size = UDim2.new(0.25, -3, 1, -4)
    b.BackgroundColor3 = THEME.BTN_BG
    b.BackgroundTransparency = 1
    b.BorderSizePixel = 0
    b.Text = text
    b.TextColor3 = THEME.TEXT_DIM
    b.Font = Enum.Font.GothamBold
    b.TextSize = 10
    b.ZIndex = 15
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
    return b
end

local tabDefaultBtn = makeTabBtn("⚙ Default")
local tabPowersBtn  = makeTabBtn("⚡ Powers")
local tabActiveBtn  = makeTabBtn("🟢 Active(0)")
local tabCreditsBtn = makeTabBtn("👑 Credits")

local contentArea = Instance.new("Frame")
contentArea.Parent = panel
contentArea.Size = UDim2.new(1, -24, 1, -122)
contentArea.Position = UDim2.new(0, 12, 0, 112)
contentArea.BackgroundTransparency = 1
contentArea.ZIndex = 14

local function makeScrollPage(parent)
    local sf = Instance.new("ScrollingFrame")
    sf.Parent = parent
    sf.Size = UDim2.new(1, 0, 1, 0)
    sf.BackgroundTransparency = 1
    sf.BorderSizePixel = 0
    sf.ScrollBarThickness = 3
    sf.ScrollBarImageColor3 = THEME.CYAN
    sf.CanvasSize = UDim2.new(0, 0, 0, 0)
    sf.AutomaticCanvasSize = Enum.AutomaticSize.Y
    sf.Visible = false
    sf.ZIndex = 15

    local l = Instance.new("UIListLayout", sf)
    l.FillDirection = Enum.FillDirection.Vertical
    l.Padding = UDim.new(0, 6)
    l.SortOrder = Enum.SortOrder.LayoutOrder

    local pad = Instance.new("UIPadding", sf)
    pad.PaddingRight = UDim.new(0, 4)
    pad.PaddingBottom = UDim.new(0, 4)
    return sf
end

local pageDefault = makeScrollPage(contentArea)
local pagePowers  = makeScrollPage(contentArea)
local pageActive  = makeScrollPage(contentArea)
local pageCredits = makeScrollPage(contentArea)

local function switchTab(tabName)
    pageDefault.Visible = (tabName == "default")
    pagePowers.Visible  = (tabName == "powers")
    pageActive.Visible  = (tabName == "active")
    pageCredits.Visible = (tabName == "credits")

    local map = {
        default = tabDefaultBtn,
        powers  = tabPowersBtn,
        active  = tabActiveBtn,
        credits = tabCreditsBtn
    }
    for name, btn in pairs(map) do
        if name == tabName then
            btn.BackgroundTransparency = 0.12
            btn.TextColor3 = THEME.TEXT
        else
            btn.BackgroundTransparency = 1
            btn.TextColor3 = THEME.TEXT_DIM
        end
    end
end

tabDefaultBtn.Activated:Connect(function() switchTab("default") end)
tabPowersBtn.Activated:Connect(function() switchTab("powers") end)
tabActiveBtn.Activated:Connect(function() switchTab("active") end)
tabCreditsBtn.Activated:Connect(function() switchTab("credits") end)

-- ============================================================
--  REJOIN CONFIRMATION POPUP MODAL
-- ============================================================
local confirmOverlay = Instance.new("Frame")
confirmOverlay.Name = "ConfirmRejoinOverlay"
confirmOverlay.Parent = sg
confirmOverlay.Size = UDim2.new(1, 0, 1, 0)
confirmOverlay.BackgroundColor3 = Color3.fromRGB(6, 8, 16)
confirmOverlay.BackgroundTransparency = 0.45
confirmOverlay.BorderSizePixel = 0
confirmOverlay.Visible = false
confirmOverlay.Active = true
confirmOverlay.ZIndex = 80

local confirmCard = Instance.new("Frame")
confirmCard.Parent = confirmOverlay
confirmCard.AnchorPoint = Vector2.new(0.5, 0.5)
confirmCard.Position = UDim2.new(0.5, 0, 0.5, 0)
confirmCard.Size = UDim2.new(0, 270, 0, 125)
confirmCard.BackgroundColor3 = THEME.BG_DARK
confirmCard.BackgroundTransparency = 0.08
confirmCard.BorderSizePixel = 0
confirmCard.ZIndex = 81
Instance.new("UICorner", confirmCard).CornerRadius = UDim.new(0, 14)

local cStroke = Instance.new("UIStroke", confirmCard)
cStroke.Color = THEME.ROSE; cStroke.Transparency = 0.35; cStroke.Thickness = 1.5

local cTitle = Instance.new("TextLabel")
cTitle.Parent = confirmCard
cTitle.Size = UDim2.new(1, -20, 0, 24)
cTitle.Position = UDim2.new(0, 10, 0, 12)
cTitle.BackgroundTransparency = 1
cTitle.Text = "🚪 Confirm Clean Rejoin?"
cTitle.TextColor3 = THEME.TEXT
cTitle.Font = Enum.Font.GothamBlack
cTitle.TextSize = 14
cTitle.ZIndex = 82

local cDesc = Instance.new("TextLabel")
cDesc.Parent = confirmCard
cDesc.Size = UDim2.new(1, -24, 0, 32)
cDesc.Position = UDim2.new(0, 12, 0, 38)
cDesc.BackgroundTransparency = 1
cDesc.Text = "Script will close completely and rejoin this server fresh."
cDesc.TextColor3 = THEME.TEXT_DIM
cDesc.Font = Enum.Font.Gotham
cDesc.TextSize = 11
cDesc.TextWrapped = true
cDesc.ZIndex = 82

local cCancelBtn = Instance.new("TextButton")
cCancelBtn.Parent = confirmCard
cCancelBtn.Size = UDim2.new(0.5, -16, 0, 32)
cCancelBtn.Position = UDim2.new(0, 12, 1, -44)
cCancelBtn.BackgroundColor3 = THEME.BTN_BG
cCancelBtn.BorderSizePixel = 0
cCancelBtn.Text = "Cancel"
cCancelBtn.TextColor3 = THEME.TEXT
cCancelBtn.Font = Enum.Font.GothamBold
cCancelBtn.TextSize = 12
cCancelBtn.ZIndex = 82
Instance.new("UICorner", cCancelBtn).CornerRadius = UDim.new(0, 8)

local cYesBtn = Instance.new("TextButton")
cYesBtn.Parent = confirmCard
cYesBtn.Size = UDim2.new(0.5, -16, 0, 32)
cYesBtn.Position = UDim2.new(0.5, 4, 1, -44)
cYesBtn.BackgroundColor3 = THEME.ROSE
cYesBtn.BorderSizePixel = 0
cYesBtn.Text = "Yes, Rejoin"
cYesBtn.TextColor3 = THEME.TEXT
cYesBtn.Font = Enum.Font.GothamBold
cYesBtn.TextSize = 12
cYesBtn.ZIndex = 82
Instance.new("UICorner", cYesBtn).CornerRadius = UDim.new(0, 8)

cCancelBtn.Activated:Connect(function()
    confirmOverlay.Visible = false
end)

-- ============================================================
--  CUSTOM HITBOX (WHITE TRANSPARENT + RED LEG LIGHT + HIT FIX)
-- ============================================================
local LEG_PARTS = {
    ["Left Leg"] = true, ["Right Leg"] = true,
    ["LeftUpperLeg"] = true, ["LeftLowerLeg"] = true, ["LeftFoot"] = true,
    ["RightUpperLeg"] = true, ["RightLowerLeg"] = true, ["RightFoot"] = true,
}

local activeHitboxTargets = {}

local function clearCustomHitbox(plr)
    activeHitboxTargets[plr] = nil
    pcall(function()
        if not plr or not plr.Character then return end
        local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            hrp.Size = Vector3.new(2, 2, 1)
            hrp.Transparency = 1
            hrp.CanCollide = false
            hrp.Massless = false
        end
        for _, obj in ipairs(plr.Character:GetDescendants()) do
            if obj.Name == "EliteHitbox_RedLeg" then obj:Destroy() end
        end
    end)
end

local function applyLegGlow(char)
    for _, part in ipairs(char:GetChildren()) do
        if part:IsA("BasePart") and LEG_PARTS[part.Name] then
            if not part:FindFirstChild("EliteHitbox_RedLeg") then
                local light = Instance.new("PointLight")
                light.Name = "EliteHitbox_RedLeg"
                light.Color = Color3.fromRGB(255, 20, 20)
                light.Brightness = 4
                light.Range = 10
                light.Parent = part

                local glow = Instance.new("BoxHandleAdornment")
                glow.Name = "EliteHitbox_RedLeg"
                glow.Adornee = part
                glow.Size = part.Size + Vector3.new(0.08, 0.08, 0.08)
                glow.Color3 = Color3.fromRGB(255, 30, 30)
                glow.Transparency = 0.35
                glow.AlwaysOnTop = false
                glow.ZIndex = 5
                glow.Parent = part
            end
        end
    end
end

local function applyCustomHitbox(targetQuery, sizeNum)
    sizeNum = math.clamp(tonumber(sizeNum) or 15, 2, 50)
    targetQuery = tostring(targetQuery or "all"):lower()

    if targetQuery == "all" or targetQuery == "others" then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LP then activeHitboxTargets[p] = sizeNum end
        end
    else
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LP and (p.Name:lower():sub(1, #targetQuery) == targetQuery or p.DisplayName:lower():sub(1, #targetQuery) == targetQuery) then
                activeHitboxTargets[p] = sizeNum
            end
        end
    end
end

-- Continuous Hitbox Enforcer (Keeps hit/push registration active every frame)
trackConn(RunService.Heartbeat:Connect(function()
    if not scriptAlive then return end
    for plr, sizeNum in pairs(activeHitboxTargets) do
        pcall(function()
            if not plr or not plr.Parent then
                activeHitboxTargets[plr] = nil
                return
            end
            local char = plr.Character
            if not char then return end
            local hrp = char:FindFirstChild("HumanoidRootPart")
            if hrp then
                hrp.Size = Vector3.new(sizeNum, sizeNum, sizeNum)
                hrp.Color = Color3.fromRGB(255, 255, 255)
                hrp.Material = Enum.Material.SmoothPlastic
                hrp.Transparency = 0.7
                hrp.CanCollide = false
                hrp.CanTouch = true
                hrp.CanQuery = true
                hrp.Massless = true
            end
            applyLegGlow(char)
        end)
    end
end))

-- ============================================================
--  LOCATE SYSTEM (ANIMATED RED BOUNCING ARROW + LIVE HEALTH BAR)
-- ============================================================
local locatedConns = {}

local function clearAllLocate()
    for _, conn in ipairs(locatedConns) do
        pcall(function() conn:Disconnect() end)
    end
    locatedConns = {}
    for _, plr in ipairs(Players:GetPlayers()) do
        pcall(function()
            if plr.Character then
                local old = plr.Character:FindFirstChild("Elite_Locate")
                if old then old:Destroy() end
            end
        end)
    end
end

local function attachLocateUI(plr)
    pcall(function()
        local char = plr.Character
        if not char then return end
        local head = char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
        local hum  = char:FindFirstChildOfClass("Humanoid")
        if not head or not hum then return end

        local old = char:FindFirstChild("Elite_Locate")
        if old then old:Destroy() end

        local bb = Instance.new("BillboardGui")
        bb.Name = "Elite_Locate"
        bb.Adornee = head
        bb.Size = UDim2.new(0, 120, 0, 68)
        bb.StudsOffset = Vector3.new(0, 4.2, 0)
        bb.AlwaysOnTop = true
        bb.Parent = char

        local nameLbl = Instance.new("TextLabel")
        nameLbl.Parent = bb
        nameLbl.Size = UDim2.new(1, 0, 0, 16)
        nameLbl.BackgroundTransparency = 1
        nameLbl.Text = plr.DisplayName
        nameLbl.TextColor3 = Color3.fromRGB(255, 60, 75)
        nameLbl.TextStrokeTransparency = 0.2
        nameLbl.Font = Enum.Font.GothamBlack
        nameLbl.TextSize = 12

        local hpBg = Instance.new("Frame")
        hpBg.Parent = bb
        hpBg.Size = UDim2.new(0.88, 0, 0, 12)
        hpBg.Position = UDim2.new(0.06, 0, 0, 18)
        hpBg.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
        hpBg.BackgroundTransparency = 0.2
        hpBg.BorderSizePixel = 0
        Instance.new("UICorner", hpBg).CornerRadius = UDim.new(1, 0)
        local hpStroke = Instance.new("UIStroke", hpBg)
        hpStroke.Color = Color3.fromRGB(255, 50, 65)
        hpStroke.Thickness = 1

        local hpFill = Instance.new("Frame")
        hpFill.Parent = hpBg
        hpFill.Size = UDim2.new(1, 0, 1, 0)
        hpFill.BackgroundColor3 = Color3.fromRGB(46, 229, 130)
        hpFill.BorderSizePixel = 0
        Instance.new("UICorner", hpFill).CornerRadius = UDim.new(1, 0)

        local hpTxt = Instance.new("TextLabel")
        hpTxt.Parent = hpBg
        hpTxt.Size = UDim2.new(1, 0, 1, 0)
        hpTxt.BackgroundTransparency = 1
        hpTxt.TextColor3 = Color3.fromRGB(255, 255, 255)
        hpTxt.TextStrokeTransparency = 0.35
        hpTxt.Font = Enum.Font.GothamBold
        hpTxt.TextSize = 9
        hpTxt.ZIndex = 3

        local function updateHP()
            local hp = math.max(0, math.floor(hum.Health + 0.5))
            local maxHp = math.max(1, math.floor(hum.MaxHealth + 0.5))
            local pct = math.clamp(hp / maxHp, 0, 1)
            hpFill.Size = UDim2.new(pct, 0, 1, 0)
            hpTxt.Text = hp .. " / " .. maxHp
            if pct > 0.5 then
                hpFill.BackgroundColor3 = Color3.fromRGB(46, 229, 130)
            elseif pct > 0.25 then
                hpFill.BackgroundColor3 = Color3.fromRGB(250, 204, 21)
            else
                hpFill.BackgroundColor3 = Color3.fromRGB(255, 45, 65)
            end
        end
        updateHP()
        table.insert(locatedConns, hum.HealthChanged:Connect(updateHP))

        local arrow = Instance.new("TextLabel")
        arrow.Parent = bb
        arrow.Size = UDim2.new(1, 0, 0, 24)
        arrow.Position = UDim2.new(0, 0, 0, 32)
        arrow.BackgroundTransparency = 1
        arrow.Text = "▼"
        arrow.TextColor3 = Color3.fromRGB(255, 40, 55)
        arrow.TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
        arrow.TextStrokeTransparency = 0.5
        arrow.Font = Enum.Font.GothamBlack
        arrow.TextSize = 22

        TweenService:Create(
            arrow,
            TweenInfo.new(0.45, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
            { Position = UDim2.new(0, 0, 0, 42) }
        ):Play()
    end)
end

local function applyLocate(targetQuery)
    targetQuery = tostring(targetQuery or "all"):lower()
    local targets = {}
    if targetQuery == "all" or targetQuery == "others" then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LP then table.insert(targets, p) end
        end
    else
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LP and (p.Name:lower():sub(1, #targetQuery) == targetQuery or p.DisplayName:lower():sub(1, #targetQuery) == targetQuery) then
                table.insert(targets, p)
            end
        end
    end

    for _, plr in ipairs(targets) do
        attachLocateUI(plr)
        local c = plr.CharacterAdded:Connect(function()
            task.wait(0.6)
            attachLocateUI(plr)
        end)
        table.insert(locatedConns, c)
    end
end

-- ============================================================
--  100% NATIVE CRASH-PROOF ENGINE
-- ============================================================
local currentWalkSpeed = 16
local speedLocked      = false
local noclipEnabled    = false
local autoTypeEnabled  = true
local floatEnabled     = false
local floatPart        = nil
local infJumpEnabled   = false
local spinEnabled      = false
local tpWalkSpeed      = 0
local espEnabled       = false
local swimEnabled      = false
local flyEnabled       = false
local flySpeed         = 50
local flyBV, flyBG     = nil, nil
local savedLighting    = nil

local function stopFlyPhysics()
    pcall(function()
        if flyBV then flyBV:Destroy(); flyBV = nil end
        if flyBG then flyBG:Destroy(); flyBG = nil end
        if LP.Character then
            local hum = LP.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.PlatformStand = false end
        end
    end)
end

local function setFly(state, spd)
    flyEnabled = state
    if spd then flySpeed = spd end
    if not state then stopFlyPhysics() end
end

local function setSwim(state)
    swimEnabled = state
    pcall(function()
        if state then
            workspace.Gravity = 0
            if LP.Character then
                local hum = LP.Character:FindFirstChildOfClass("Humanoid")
                if hum then
                    hum:SetStateEnabled(Enum.HumanoidStateType.Climbing, false)
                    hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
                    hum:SetStateEnabled(Enum.HumanoidStateType.Freefall, false)
                    hum:SetStateEnabled(Enum.HumanoidStateType.Running, false)
                    hum:ChangeState(Enum.HumanoidStateType.Swimming)
                end
            end
        else
            workspace.Gravity = DEFAULT_GRAVITY
            if LP.Character then
                local hum = LP.Character:FindFirstChildOfClass("Humanoid")
                if hum then
                    hum:SetStateEnabled(Enum.HumanoidStateType.Climbing, true)
                    hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
                    hum:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
                    hum:SetStateEnabled(Enum.HumanoidStateType.Running, true)
                    hum:ChangeState(Enum.HumanoidStateType.Running)
                end
            end
        end
    end)
end

trackConn(RunService.Heartbeat:Connect(function(dt)
    if not scriptAlive then return end
    pcall(function()
        local char = LP.Character
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if not hum or not hrp then return end

        if speedLocked and hum.WalkSpeed ~= currentWalkSpeed then
            hum.WalkSpeed = currentWalkSpeed
        end

        if flyEnabled then
            hum.PlatformStand = true
            if not flyBV or flyBV.Parent ~= hrp then
                stopFlyPhysics()
                flyBV = Instance.new("BodyVelocity")
                flyBV.MaxForce = Vector3.new(9e9, 9e9, 9e9)
                flyBV.Velocity = Vector3.new(0, 0, 0)
                flyBV.Parent = hrp

                flyBG = Instance.new("BodyGyro")
                flyBG.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
                flyBG.P = 9e4
                flyBG.Parent = hrp
            end
            local cam = workspace.CurrentCamera
            if cam then
                flyBG.CFrame = cam.CFrame
                local moveDir = hum.MoveDirection
                if moveDir.Magnitude > 0.05 then
                    local camLook = cam.CFrame.LookVector
                    local flatLook = Vector3.new(camLook.X, 0, camLook.Z)
                    local dot = (flatLook.Magnitude > 0.01) and moveDir.Unit:Dot(flatLook.Unit) or 0
                    local vertical = camLook.Y * dot
                    local dir = Vector3.new(moveDir.X, vertical, moveDir.Z)
                    flyBV.Velocity = (dir.Magnitude > 0.01) and (dir.Unit * flySpeed) or Vector3.new(0, 0, 0)
                else
                    flyBV.Velocity = Vector3.new(0, 0, 0)
                end
            end
        elseif flyBV or flyBG then
            stopFlyPhysics()
        end

        if swimEnabled then
            workspace.Gravity = 0
            if hum:GetState() ~= Enum.HumanoidStateType.Swimming then
                hum:ChangeState(Enum.HumanoidStateType.Swimming)
            end
        end

        if floatEnabled then
            if not floatPart or not floatPart.Parent then
                floatPart = Instance.new("Part")
                floatPart.Name = "Elite_FloatPad"
                floatPart.Size = Vector3.new(6, 0.5, 6)
                floatPart.Anchored = true
                floatPart.CanCollide = true
                floatPart.Transparency = 0.72
                floatPart.Color = THEME.CYAN
                floatPart.Material = Enum.Material.Neon
                floatPart.Parent = workspace
            end
            local p = hrp.Position
            floatPart.CFrame = CFrame.new(p.X, p.Y - 3.3, p.Z)
        elseif floatPart then
            floatPart:Destroy()
            floatPart = nil
        end

        if spinEnabled then
            hrp.CFrame = hrp.CFrame * CFrame.Angles(0, math.rad(25), 0)
        end

        if tpWalkSpeed > 0 and hum.MoveDirection.Magnitude > 0 then
            hrp.CFrame = hrp.CFrame + (hum.MoveDirection * tpWalkSpeed * dt * 10)
        end
    end)
end))

trackConn(RunService.Stepped:Connect(function()
    if not scriptAlive or not noclipEnabled then return end
    pcall(function()
        if LP.Character then
            for _, part in ipairs(LP.Character:GetDescendants()) do
                if part:IsA("BasePart") and part.CanCollide then
                    part.CanCollide = false
                end
            end
        end
    end)
end))

trackConn(UserInputService.JumpRequest:Connect(function()
    if not scriptAlive or not infJumpEnabled then return end
    pcall(function()
        if LP.Character then
            local hum = LP.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
        end
    end)
end))

-- ESP
local function clearESP()
    pcall(function()
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr.Character then
                for _, obj in ipairs(plr.Character:GetChildren()) do
                    if obj.Name == "Elite_ESP" or obj.Name == "Elite_ESP_Tag" then obj:Destroy() end
                end
            end
        end
    end)
end

local function applyESPToPlayer(plr)
    if not espEnabled or plr == LP then return end
    pcall(function()
        local char = plr.Character
        if not char then return end
        local head = char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
        if head and not char:FindFirstChild("Elite_ESP_Tag") then
            local bb = Instance.new("BillboardGui")
            bb.Name = "Elite_ESP_Tag"
            bb.Adornee = head
            bb.Size = UDim2.new(0, 100, 0, 22)
            bb.StudsOffset = Vector3.new(0, 2.6, 0)
            bb.AlwaysOnTop = true
            bb.Parent = char

            local lbl = Instance.new("TextLabel")
            lbl.Size = UDim2.new(1, 0, 1, 0)
            lbl.BackgroundTransparency = 1
            lbl.Text = plr.DisplayName
            lbl.TextColor3 = THEME.CYAN
            lbl.TextStrokeTransparency = 0.3
            lbl.Font = Enum.Font.GothamBold
            lbl.TextSize = 11
            lbl.Parent = bb
        end
        if not char:FindFirstChild("Elite_ESP") then
            local hl = Instance.new("Highlight")
            hl.Name = "Elite_ESP"
            hl.FillColor = THEME.CYAN
            hl.OutlineColor = Color3.fromRGB(255, 255, 255)
            hl.FillTransparency = 0.55
            hl.OutlineTransparency = 0.1
            hl.Parent = char
        end
    end)
end

local function setESP(state)
    espEnabled = state
    if state then
        for _, p in ipairs(Players:GetPlayers()) do applyESPToPlayer(p) end
    else
        clearESP()
    end
end

task.spawn(function()
    while scriptAlive do
        task.wait(2)
        if espEnabled and scriptAlive then
            for _, p in ipairs(Players:GetPlayers()) do applyESPToPlayer(p) end
        end
    end
end)

local function setFullbright(state)
    pcall(function()
        if state then
            if not savedLighting then
                savedLighting = {
                    Brightness = Lighting.Brightness,
                    ClockTime = Lighting.ClockTime,
                    FogEnd = Lighting.FogEnd,
                    GlobalShadows = Lighting.GlobalShadows,
                }
            end
            Lighting.Brightness = 2
            Lighting.ClockTime = 14
            Lighting.FogEnd = 100000
            Lighting.GlobalShadows = false
        elseif savedLighting then
            Lighting.Brightness = savedLighting.Brightness
            Lighting.ClockTime = savedLighting.ClockTime
            Lighting.FogEnd = savedLighting.FogEnd
            Lighting.GlobalShadows = savedLighting.GlobalShadows
        end
    end)
end

local function applyWalkSpeed(val)
    currentWalkSpeed = val
    speedLocked = (val ~= 16)
    pcall(function()
        if LP.Character then
            local hum = LP.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = val end
        end
    end)
end

-- ============================================================
--  COMMAND EXECUTOR & ACTIVE POWERS TRACKER
-- ============================================================
local POWER_PAIRS = {
    fly        = "unfly",
    vfly       = "unvfly",
    noclip     = "clip",
    esp        = "unesp",
    locate     = "unlocate",
    chams      = "unchams",
    god        = "ungod",
    invisible  = "visible",
    invis      = "vis",
    infjump    = "uninfjump",
    fullbright = "unfullbright",
    spin       = "unspin",
    float      = "unfloat",
    swim       = "unswim",
    xray       = "unxray",
    hitbox     = "hitbox",
    tpwalk     = "untpwalk",
    view       = "unview",
    ws         = "ws 16",
    speed      = "ws 16",
    jp         = "jp 50",
}

local OFF_TO_ON = {}
for onCmd, offCmd in pairs(POWER_PAIRS) do
    local offBase = offCmd:match("^(%S+)")
    if offBase and offBase ~= onCmd then
        OFF_TO_ON[offBase] = onCmd
    end
end

local activePowers = {}
local renderActivePage
local updateNoclipUI
local isAutoFilling = false

local function setNoclip(state)
    noclipEnabled = state
    if state then
        activePowers["noclip"] = { fullCmd = "noclip", offCmd = "clip", base = "noclip" }
    else
        activePowers["noclip"] = nil
        pcall(function()
            if LP.Character then
                for _, part in ipairs(LP.Character:GetDescendants()) do
                    if part:IsA("BasePart") then part.CanCollide = true end
                end
            end
        end)
    end
    if updateNoclipUI then updateNoclipUI() end
    if renderActivePage then renderActivePage() end
end

local function findTargetPlayer(query)
    query = tostring(query or ""):lower()
    if #query < 1 then return nil end
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LP and (plr.Name:lower():sub(1, #query) == query or plr.DisplayName:lower():sub(1, #query) == query) then
            return plr
        end
    end
    return nil
end

local function runIYCommand(str, skipTrack)
    str = tostring(str):gsub("^%s+", ""):gsub("%s+$", "")
    if str == "" then return end

    local base = str:match("^(%S+)")
    local baseLower = base and base:lower() or ""
    local handledNatively = false

    if baseLower == "fly" then
        local spd = tonumber(str:match("%S+%s+(%d+)")) or 50
        setFly(true, spd); handledNatively = true
    elseif baseLower == "unfly" then
        setFly(false); handledNatively = true
    elseif baseLower == "swim" then
        setSwim(true); handledNatively = true
    elseif baseLower == "unswim" then
        setSwim(false); handledNatively = true
    elseif baseLower == "noclip" then
        setNoclip(true); handledNatively = true
    elseif baseLower == "clip" then
        setNoclip(false); handledNatively = true
    elseif baseLower == "float" then
        floatEnabled = true; handledNatively = true
    elseif baseLower == "unfloat" then
        floatEnabled = false
        if floatPart then floatPart:Destroy(); floatPart = nil end
        handledNatively = true
    elseif baseLower == "infjump" then
        infJumpEnabled = true; handledNatively = true
    elseif baseLower == "uninfjump" then
        infJumpEnabled = false; handledNatively = true
    elseif baseLower == "spin" then
        spinEnabled = true; handledNatively = true
    elseif baseLower == "unspin" then
        spinEnabled = false; handledNatively = true
    elseif baseLower == "esp" then
        setESP(true); handledNatively = true
    elseif baseLower == "unesp" then
        setESP(false); handledNatively = true
    elseif baseLower == "locate" then
        local target = str:match("^%S+%s+(%S+)") or "all"
        applyLocate(target); handledNatively = true
    elseif baseLower == "unlocate" then
        clearAllLocate(); handledNatively = true
    elseif baseLower == "fullbright" then
        setFullbright(true); handledNatively = true
    elseif baseLower == "unfullbright" then
        setFullbright(false); handledNatively = true
    elseif baseLower == "tpwalk" then
        tpWalkSpeed = tonumber(str:match("%S+%s+(%d+%.?%d*)")) or 2
        handledNatively = true
    elseif baseLower == "untpwalk" then
        tpWalkSpeed = 0; handledNatively = true
    elseif baseLower == "ws" or baseLower == "speed" then
        local num = tonumber(str:match("%S+%s+(%d+)"))
        if num then applyWalkSpeed(math.clamp(num, 0, 500)) end
        handledNatively = true
    elseif baseLower == "jp" then
        local num = tonumber(str:match("%S+%s+(%d+)")) or 100
        pcall(function()
            if LP.Character then
                local hum = LP.Character:FindFirstChildOfClass("Humanoid")
                if hum then hum.UseJumpPower = true; hum.JumpPower = num end
            end
        end)
        handledNatively = true
    elseif baseLower == "goto" then
        local targetName = str:match("^%S+%s+(%S+)")
        local targetPlr = findTargetPlayer(targetName)
        if targetPlr and targetPlr.Character and targetPlr.Character:FindFirstChild("HumanoidRootPart") and LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") then
            LP.Character.HumanoidRootPart.CFrame = targetPlr.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
            handledNatively = true
        end
    elseif baseLower == "view" then
        local targetName = str:match("^%S+%s+(%S+)")
        local targetPlr = findTargetPlayer(targetName)
        if targetPlr and targetPlr.Character and targetPlr.Character:FindFirstChildOfClass("Humanoid") then
            workspace.CurrentCamera.CameraSubject = targetPlr.Character:FindFirstChildOfClass("Humanoid")
            handledNatively = true
        end
    elseif baseLower == "unview" then
        if LP.Character and LP.Character:FindFirstChildOfClass("Humanoid") then
            workspace.CurrentCamera.CameraSubject = LP.Character:FindFirstChildOfClass("Humanoid")
            handledNatively = true
        end
    elseif baseLower == "hitbox" then
        local target, sz = str:match("^%S+%s+(%S+)%s*(%d*)")
        if target then
            applyCustomHitbox(target, tonumber(sz) or 15)
            handledNatively = true
        end
    elseif baseLower == "tptool" then
        pcall(function()
            local bp = LP:FindFirstChildOfClass("Backpack")
            if bp and not bp:FindFirstChild("Elite TP Tool") then
                local tool = Instance.new("Tool")
                tool.Name = "Elite TP Tool"
                tool.RequiresHandle = false
                tool.Activated:Connect(function()
                    local mouse = LP:GetMouse()
                    local char = LP.Character
                    local hrp = char and char:FindFirstChild("HumanoidRootPart")
                    if hrp and mouse and mouse.Hit then
                        hrp.CFrame = CFrame.new(mouse.Hit.Position + Vector3.new(0, 3, 0))
                    end
                end)
                tool.Parent = bp
            end
        end)
        handledNatively = true
    end

    if not handledNatively then
        local fn = (getgenv and getgenv().execCmd) or execCmd
        if type(fn) == "function" then
            pcall(fn, str)
        end
    end

    if not skipTrack and baseLower ~= "" then
        if OFF_TO_ON[baseLower] then
            local onKey = OFF_TO_ON[baseLower]
            activePowers[onKey] = nil
            if onKey == "ws" then activePowers["speed"] = nil end
            if onKey == "speed" then activePowers["ws"] = nil end
            if onKey == "invis" then activePowers["invisible"] = nil end
            if onKey == "invisible" then activePowers["invis"] = nil end
        elseif POWER_PAIRS[baseLower] then
            local key = (baseLower == "hitbox") and str:lower() or baseLower
            activePowers[key] = {
                fullCmd = str,
                offCmd  = POWER_PAIRS[baseLower],
                base    = baseLower
            }
        end
        if renderActivePage then renderActivePage() end
    end
end

-- ============================================================
--  TAB 1: ⚙ DEFAULT (LIVE USERS + SPEED + NOCLIP + AUTO-TYPER + RESET + REJOIN)
-- ============================================================
-- 0. Simple LIVE Users Bar at Top
local liveCard = Instance.new("Frame")
liveCard.Parent = pageDefault
liveCard.Size = UDim2.new(1, 0, 0, 28)
liveCard.BackgroundColor3 = THEME.BG_SUB
liveCard.BackgroundTransparency = 0.15
liveCard.BorderSizePixel = 0
liveCard.LayoutOrder = 0
liveCard.ZIndex = 16
Instance.new("UICorner", liveCard).CornerRadius = UDim.new(0, 8)
local liveStroke = Instance.new("UIStroke", liveCard)
liveStroke.Color = THEME.GREEN; liveStroke.Transparency = 0.65; liveStroke.Thickness = 1

local liveDot = Instance.new("Frame")
liveDot.Parent = liveCard
liveDot.Size = UDim2.new(0, 8, 0, 8)
liveDot.Position = UDim2.new(0, 10, 0.5, -4)
liveDot.BackgroundColor3 = THEME.GREEN
liveDot.BorderSizePixel = 0
liveDot.ZIndex = 17
Instance.new("UICorner", liveDot).CornerRadius = UDim.new(1, 0)

TweenService:Create(
    liveDot,
    TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
    { BackgroundTransparency = 0.7 }
):Play()

local liveLbl = Instance.new("TextLabel")
liveLbl.Parent = liveCard
liveLbl.Size = UDim2.new(1, -28, 1, 0)
liveLbl.Position = UDim2.new(0, 24, 0, 0)
liveLbl.BackgroundTransparency = 1
liveLbl.Text = "LIVE  •  1 Active User"
liveLbl.TextColor3 = THEME.GREEN
liveLbl.Font = Enum.Font.GothamBold
liveLbl.TextSize = 11
liveLbl.TextXAlignment = Enum.TextXAlignment.Left
liveLbl.ZIndex = 17

-- Update Live Count (supports optional LIVE_API_URL or local session count)
task.spawn(function()
    while scriptAlive do
        local count = 1
        if LIVE_API_URL ~= "" then
            local ok, res = pcall(function() return game:HttpGet(LIVE_API_URL) end)
            if ok and tonumber(res) then count = tonumber(res) end
        end
        liveLbl.Text = "LIVE  •  " .. tostring(count) .. (count == 1 and " Active User" or " Active Users")
        task.wait(15)
    end
end)

-- 1. Movement Speed Slider
local speedCard = Instance.new("Frame")
speedCard.Parent = pageDefault
speedCard.Size = UDim2.new(1, 0, 0, 54)
speedCard.BackgroundColor3 = THEME.BG_SUB
speedCard.BackgroundTransparency = 0.18
speedCard.BorderSizePixel = 0
speedCard.LayoutOrder = 1
speedCard.ZIndex = 16
Instance.new("UICorner", speedCard).CornerRadius = UDim.new(0, 9)

local speedTitle = Instance.new("TextLabel")
speedTitle.Parent = speedCard
speedTitle.Size = UDim2.new(1, -20, 0, 18)
speedTitle.Position = UDim2.new(0, 10, 0, 5)
speedTitle.BackgroundTransparency = 1
speedTitle.Text = "Movement Speed: 16 / 50"
speedTitle.TextColor3 = THEME.TEXT
speedTitle.Font = Enum.Font.GothamBold
speedTitle.TextSize = 11
speedTitle.TextXAlignment = Enum.TextXAlignment.Left
speedTitle.ZIndex = 17

local sliderTrack = Instance.new("Frame")
sliderTrack.Parent = speedCard
sliderTrack.Size = UDim2.new(1, -24, 0, 8)
sliderTrack.Position = UDim2.new(0, 12, 0, 33)
sliderTrack.BackgroundColor3 = THEME.BTN_BG
sliderTrack.BorderSizePixel = 0
sliderTrack.Active = true
sliderTrack.ZIndex = 17
Instance.new("UICorner", sliderTrack).CornerRadius = UDim.new(1, 0)

local sliderFill = Instance.new("Frame")
sliderFill.Parent = sliderTrack
sliderFill.Size = UDim2.new(0, 0, 1, 0)
sliderFill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
sliderFill.BorderSizePixel = 0
sliderFill.ZIndex = 18
Instance.new("UICorner", sliderFill).CornerRadius = UDim.new(1, 0)
addAccentGradient(sliderFill, 0)

local sliderKnob = Instance.new("Frame")
sliderKnob.Parent = sliderTrack
sliderKnob.AnchorPoint = Vector2.new(0.5, 0.5)
sliderKnob.Size = UDim2.new(0, 18, 0, 18)
sliderKnob.Position = UDim2.new(0, 0, 0.5, 0)
sliderKnob.BackgroundColor3 = THEME.TEXT
sliderKnob.BorderSizePixel = 0
sliderKnob.ZIndex = 19
Instance.new("UICorner", sliderKnob).CornerRadius = UDim.new(1, 0)
local knobStroke = Instance.new("UIStroke", sliderKnob)
knobStroke.Color = THEME.CYAN; knobStroke.Thickness = 2

local MIN_SPEED, MAX_SPEED = 16, 50
local function setSliderSpeed(val)
    val = math.clamp(math.floor(val + 0.5), MIN_SPEED, MAX_SPEED)
    local alpha = (val - MIN_SPEED) / (MAX_SPEED - MIN_SPEED)
    sliderFill.Size = UDim2.new(alpha, 0, 1, 0)
    sliderKnob.Position = UDim2.new(alpha, 0, 0.5, 0)
    speedTitle.Text = "Movement Speed: " .. val .. " / " .. MAX_SPEED
    applyWalkSpeed(val)
end
setSliderSpeed(16)

local sDragging, sDragInput = false, nil
local function updateSliderFromX(absX)
    local trackPos = sliderTrack.AbsolutePosition.X
    local trackW   = math.max(1, sliderTrack.AbsoluteSize.X)
    local alpha    = math.clamp((absX - trackPos) / trackW, 0, 1)
    setSliderSpeed(MIN_SPEED + alpha * (MAX_SPEED - MIN_SPEED))
end

sliderTrack.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        sDragging = true; sDragInput = input; updateSliderFromX(input.Position.X)
    end
end)
trackConn(UserInputService.InputChanged:Connect(function(input)
    if sDragging and (input == sDragInput or input.UserInputType == Enum.UserInputType.MouseMovement) then
        updateSliderFromX(input.Position.X)
    end
end))
trackConn(UserInputService.InputEnded:Connect(function(input)
    if sDragging and (input == sDragInput or input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
        sDragging = false; sDragInput = nil
    end
end))

-- 2. Noclip Toggle
local noclipBtn = Instance.new("TextButton")
noclipBtn.Parent = pageDefault
noclipBtn.Size = UDim2.new(1, 0, 0, 30)
noclipBtn.BackgroundColor3 = THEME.BG_SUB
noclipBtn.BackgroundTransparency = 0.15
noclipBtn.BorderSizePixel = 0
noclipBtn.Text = "  👻 Noclip : OFF"
noclipBtn.TextColor3 = THEME.TEXT
noclipBtn.Font = Enum.Font.GothamBold
noclipBtn.TextSize = 11
noclipBtn.TextXAlignment = Enum.TextXAlignment.Left
noclipBtn.LayoutOrder = 2
noclipBtn.ZIndex = 16
Instance.new("UICorner", noclipBtn).CornerRadius = UDim.new(0, 8)

local noclipDot = Instance.new("Frame")
noclipDot.Parent = noclipBtn
noclipDot.Size = UDim2.new(0, 10, 0, 10)
noclipDot.Position = UDim2.new(1, -20, 0.5, -5)
noclipDot.BackgroundColor3 = THEME.ROSE
noclipDot.BorderSizePixel = 0
noclipDot.ZIndex = 17
Instance.new("UICorner", noclipDot).CornerRadius = UDim.new(1, 0)

updateNoclipUI = function()
    noclipBtn.Text = noclipEnabled and "  👻 Noclip : ON" or "  👻 Noclip : OFF"
    noclipDot.BackgroundColor3 = noclipEnabled and THEME.GREEN or THEME.ROSE
end
noclipBtn.Activated:Connect(function() setNoclip(not noclipEnabled) end)

-- 3. Auto-Typer Toggle
local autoTypeBtn = Instance.new("TextButton")
autoTypeBtn.Parent = pageDefault
autoTypeBtn.Size = UDim2.new(1, 0, 0, 30)
autoTypeBtn.BackgroundColor3 = THEME.BG_SUB
autoTypeBtn.BackgroundTransparency = 0.15
autoTypeBtn.BorderSizePixel = 0
autoTypeBtn.Text = "  ⌨ Auto-Typer : ON"
autoTypeBtn.TextColor3 = THEME.TEXT
autoTypeBtn.Font = Enum.Font.GothamBold
autoTypeBtn.TextSize = 11
autoTypeBtn.TextXAlignment = Enum.TextXAlignment.Left
autoTypeBtn.LayoutOrder = 3
autoTypeBtn.ZIndex = 16
Instance.new("UICorner", autoTypeBtn).CornerRadius = UDim.new(0, 8)

local autoTypeDot = Instance.new("Frame")
autoTypeDot.Parent = autoTypeBtn
autoTypeDot.Size = UDim2.new(0, 10, 0, 10)
autoTypeDot.Position = UDim2.new(1, -20, 0.5, -5)
autoTypeDot.BackgroundColor3 = THEME.GREEN
autoTypeDot.BorderSizePixel = 0
autoTypeDot.ZIndex = 17
Instance.new("UICorner", autoTypeDot).CornerRadius = UDim.new(1, 0)

autoTypeBtn.Activated:Connect(function()
    autoTypeEnabled = not autoTypeEnabled
    autoTypeBtn.Text = autoTypeEnabled and "  ⌨ Auto-Typer : ON" or "  ⌨ Auto-Typer : OFF"
    autoTypeDot.BackgroundColor3 = autoTypeEnabled and THEME.GREEN or THEME.ROSE
end)

-- 4. Reset Script & Clean Rejoin Row
local actionRow = Instance.new("Frame")
actionRow.Parent = pageDefault
actionRow.Size = UDim2.new(1, 0, 0, 30)
actionRow.BackgroundTransparency = 1
actionRow.LayoutOrder = 4
actionRow.ZIndex = 16

local resetScriptBtn = Instance.new("TextButton")
resetScriptBtn.Parent = actionRow
resetScriptBtn.Size = UDim2.new(0.5, -4, 1, 0)
resetScriptBtn.BackgroundColor3 = THEME.VIOLET
resetScriptBtn.BackgroundTransparency = 0.2
resetScriptBtn.BorderSizePixel = 0
resetScriptBtn.Text = "🔄 Reset Script"
resetScriptBtn.TextColor3 = THEME.TEXT
resetScriptBtn.Font = Enum.Font.GothamBold
resetScriptBtn.TextSize = 11
resetScriptBtn.ZIndex = 17
Instance.new("UICorner", resetScriptBtn).CornerRadius = UDim.new(0, 8)

local rejoinBtn = Instance.new("TextButton")
rejoinBtn.Parent = actionRow
rejoinBtn.Size = UDim2.new(0.5, -4, 1, 0)
rejoinBtn.Position = UDim2.new(0.5, 4, 0, 0)
rejoinBtn.BackgroundColor3 = THEME.ROSE
rejoinBtn.BackgroundTransparency = 0.2
rejoinBtn.BorderSizePixel = 0
rejoinBtn.Text = "🚪 Rejoin (Clean)"
rejoinBtn.TextColor3 = THEME.TEXT
rejoinBtn.Font = Enum.Font.GothamBold
rejoinBtn.TextSize = 11
rejoinBtn.ZIndex = 17
Instance.new("UICorner", rejoinBtn).CornerRadius = UDim.new(0, 8)

local function totalResetScript()
    for _, p in ipairs(Players:GetPlayers()) do clearCustomHitbox(p) end
    clearAllLocate()
    setFly(false)
    setSwim(false)
    setNoclip(false)
    setESP(false)
    setFullbright(false)
    floatEnabled = false
    if floatPart then floatPart:Destroy(); floatPart = nil end
    infJumpEnabled = false
    spinEnabled = false
    tpWalkSpeed = 0
    setSliderSpeed(16)
    pcall(function()
        workspace.Gravity = DEFAULT_GRAVITY
        local bp = LP:FindFirstChildOfClass("Backpack")
        if bp and bp:FindFirstChild("Elite TP Tool") then bp["Elite TP Tool"]:Destroy() end
        if LP.Character then
            if LP.Character:FindFirstChild("Elite TP Tool") then LP.Character["Elite TP Tool"]:Destroy() end
            local hum = LP.Character:FindFirstChildOfClass("Humanoid")
            if hum then
                hum.WalkSpeed = 16
                hum.JumpPower = 50
                workspace.CurrentCamera.CameraSubject = hum
            end
        end
    end)
    for key in pairs(activePowers) do activePowers[key] = nil end
    cmdBox.Text = ""
    if renderActivePage then renderActivePage() end
end

resetScriptBtn.Activated:Connect(function()
    totalResetScript()
    if notify then notify("Elite Labs", "All powers & script reset!") end
end)

rejoinBtn.Activated:Connect(function() confirmOverlay.Visible = true end)

cYesBtn.Activated:Connect(function()
    confirmOverlay.Visible = false
    scriptAlive = false
    totalResetScript()
    for _, conn in ipairs(scriptConnections) do pcall(function() conn:Disconnect() end) end
    pcall(function() sg:Destroy() end)
    local ok = pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LP) end)
    if not ok then pcall(function() TeleportService:Teleport(game.PlaceId, LP) end) end
end)

-- ============================================================
--  TAB 2: ⚡ POWERS (CUSTOM ORDER)
-- ============================================================
local POWERS_GUIDE = {
    { cmd = "hitbox ",         desc = "White hitbox + red legs. Ex: hitbox nith 20",  instant = false },
    { cmd = "goto ",           desc = "Teleport to player. Ex: goto nith",            instant = false },
    { cmd = "view ",           desc = "Spectate player. Ex: view nith (unview)",      instant = false },
    { cmd = "fly",             desc = "Smooth mobile fly (unfly to stop)",            instant = true  },
    { cmd = "noclip",          desc = "Walk through walls (clip to stop)",            instant = true  },
    { cmd = "tptool",          desc = "Click/Tap anywhere to teleport tool",          instant = true  },
    { cmd = "locate ",         desc = "Red bouncing arrow + HP bar. Ex: locate nith", instant = false },
    { cmd = "esp",             desc = "Player names + highlight (unesp to stop)",     instant = true  },
    { cmd = "infjump",         desc = "Infinite air jump (uninfjump to stop)",        instant = true  },
    { cmd = "float",           desc = "Flat neon pad under feet (unfloat)",           instant = true  },
    { cmd = "tpwalk 2",        desc = "Teleport walk boost (untpwalk to stop)",       instant = true  },
    { cmd = "jp 100",          desc = "JumpPower boost (default 50)",                 instant = true  },
    { cmd = "fullbright",      desc = "Remove darkness (unfullbright to undo)",       instant = true  },
    { cmd = "swim",            desc = "Swim in air anywhere (unswim to stop)",        instant = true  },
    { cmd = "spin",            desc = "Spin character fast (unspin to stop)",         instant = true  },
    { cmd = "bring ",          desc = "Bring player to you. Ex: bring nith",          instant = false },
    { cmd = "god",             desc = "Semi-god mode (ungod to stop)",                instant = true  },
    { cmd = "invisible",       desc = "Turn invisible (visible to undo)",             instant = true  },
    { cmd = "fling ",          desc = "Fling target player. Ex: fling nith",          instant = false },
    { cmd = "btools",          desc = "Give building tools (client side)",            instant = true  },
    { cmd = "dex",             desc = "Open Dex Explorer",                            instant = true  },
}

local AUTOTYPE_WORDS = {}
for _, item in ipairs(POWERS_GUIDE) do table.insert(AUTOTYPE_WORDS, item.cmd) end
for _, offCmd in pairs(POWER_PAIRS) do
    if not offCmd:find(" ") then table.insert(AUTOTYPE_WORDS, offCmd) end
end

local lastTextLen = 0
cmdBox:GetPropertyChangedSignal("Text"):Connect(function()
    if isAutoFilling or not autoTypeEnabled then
        lastTextLen = #cmdBox.Text
        return
    end
    local txt = cmdBox.Text
    if #txt > lastTextLen and #txt >= 3 and not txt:find(" ") then
        local lowerTxt = txt:lower()
        local matches = {}
        for _, word in ipairs(AUTOTYPE_WORDS) do
            if word:lower():sub(1, #lowerTxt) == lowerTxt and word:lower() ~= lowerTxt then
                table.insert(matches, word)
            end
        end
        if #matches == 1 then
            isAutoFilling = true
            cmdBox.Text = matches[1]
            cmdBox.CursorPosition = #matches[1] + 1
            isAutoFilling = false
        end
    end
    lastTextLen = #cmdBox.Text
end)

for idx, item in ipairs(POWERS_GUIDE) do
    local card = Instance.new("Frame")
    card.Parent = pagePowers
    card.Size = UDim2.new(1, 0, 0, 36)
    card.BackgroundColor3 = THEME.BG_SUB
    card.BackgroundTransparency = 0.2
    card.BorderSizePixel = 0
    card.LayoutOrder = idx
    card.ZIndex = 16
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 8)

    local nameLbl = Instance.new("TextLabel")
    nameLbl.Parent = card
    nameLbl.Size = UDim2.new(1, -68, 0, 16)
    nameLbl.Position = UDim2.new(0, 10, 0, 3)
    nameLbl.BackgroundTransparency = 1
    nameLbl.Text = item.cmd
    nameLbl.TextColor3 = THEME.CYAN
    nameLbl.Font = Enum.Font.GothamBold
    nameLbl.TextSize = 11
    nameLbl.TextXAlignment = Enum.TextXAlignment.Left
    nameLbl.ZIndex = 17

    local descLbl = Instance.new("TextLabel")
    descLbl.Parent = card
    descLbl.Size = UDim2.new(1, -68, 0, 14)
    descLbl.Position = UDim2.new(0, 10, 0, 19)
    descLbl.BackgroundTransparency = 1
    descLbl.Text = item.desc
    descLbl.TextColor3 = THEME.TEXT_DIM
    descLbl.Font = Enum.Font.Gotham
    descLbl.TextSize = 9
    descLbl.TextXAlignment = Enum.TextXAlignment.Left
    descLbl.TextTruncate = Enum.TextTruncate.AtEnd
    descLbl.ZIndex = 17

    local actBtn = Instance.new("TextButton")
    actBtn.Parent = card
    actBtn.Size = UDim2.new(0, 50, 0, 24)
    actBtn.Position = UDim2.new(1, -56, 0.5, -12)
    actBtn.BackgroundColor3 = item.instant and THEME.BTN_BG or THEME.VIOLET
    actBtn.BackgroundTransparency = 0.2
    actBtn.BorderSizePixel = 0
    actBtn.Text = item.instant and "USE" or "FILL"
    actBtn.TextColor3 = THEME.TEXT
    actBtn.Font = Enum.Font.GothamBold
    actBtn.TextSize = 10
    actBtn.ZIndex = 17
    Instance.new("UICorner", actBtn).CornerRadius = UDim.new(0, 6)

    actBtn.Activated:Connect(function()
        if item.instant then
            runIYCommand(item.cmd)
        else
            isAutoFilling = true
            cmdBox.Text = item.cmd
            isAutoFilling = false
            pcall(function() cmdBox:CaptureFocus() end)
        end
    end)
end

-- ============================================================
--  TAB 3: 🟢 ACTIVE POWERS (GREEN DOT + 1-TAP "RE" + OFF)
-- ============================================================
local function submitCommand()
    local str = tostring(cmdBox.Text):gsub("^%s+", ""):gsub("%s+$", "")
    if str == "" then return end
    runIYCommand(str)
    isAutoFilling = true
    cmdBox.Text = ""
    isAutoFilling = false
end

renderActivePage = function()
    for _, ch in ipairs(pageActive:GetChildren()) do
        if ch:IsA("Frame") or ch:IsA("TextLabel") then ch:Destroy() end
    end

    local count = 0
    for key, info in pairs(activePowers) do
        count = count + 1
        local row = Instance.new("Frame")
        row.Parent = pageActive
        row.Size = UDim2.new(1, 0, 0, 32)
        row.BackgroundColor3 = THEME.BG_SUB
        row.BackgroundTransparency = 0.18
        row.BorderSizePixel = 0
        row.LayoutOrder = count
        row.ZIndex = 16
        Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)

        local dot = Instance.new("Frame")
        dot.Parent = row
        dot.Size = UDim2.new(0, 9, 0, 9)
        dot.Position = UDim2.new(0, 10, 0.5, -4.5)
        dot.BackgroundColor3 = THEME.GREEN
        dot.BorderSizePixel = 0
        dot.ZIndex = 17
        Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

        local cmdLbl = Instance.new("TextLabel")
        cmdLbl.Parent = row
        cmdLbl.Size = UDim2.new(1, -110, 1, 0)
        cmdLbl.Position = UDim2.new(0, 26, 0, 0)
        cmdLbl.BackgroundTransparency = 1
        cmdLbl.Text = info.fullCmd .. "  •  ACTIVE"
        cmdLbl.TextColor3 = THEME.TEXT
        cmdLbl.Font = Enum.Font.GothamSemibold
        cmdLbl.TextSize = 11
        cmdLbl.TextXAlignment = Enum.TextXAlignment.Left
        cmdLbl.TextTruncate = Enum.TextTruncate.AtEnd
        cmdLbl.ZIndex = 17

        -- 1-Tap "RE" Button (Auto-pastes into Command Bar & presses Enter itself!)
        local reBtn = Instance.new("TextButton")
        reBtn.Parent = row
        reBtn.Size = UDim2.new(0, 32, 0, 22)
        reBtn.Position = UDim2.new(1, -76, 0.5, -11)
        reBtn.BackgroundColor3 = THEME.CYAN
        reBtn.BackgroundTransparency = 0.15
        reBtn.BorderSizePixel = 0
        reBtn.Text = "RE"
        reBtn.TextColor3 = THEME.TEXT
        reBtn.Font = Enum.Font.GothamBlack
        reBtn.TextSize = 10
        reBtn.ZIndex = 17
        Instance.new("UICorner", reBtn).CornerRadius = UDim.new(0, 6)

        reBtn.Activated:Connect(function()
            isAutoFilling = true
            cmdBox.Text = info.fullCmd
            isAutoFilling = false
            task.wait(0.05)
            submitCommand()
        end)

        -- OFF Button
        local offBtn = Instance.new("TextButton")
        offBtn.Parent = row
        offBtn.Size = UDim2.new(0, 36, 0, 22)
        offBtn.Position = UDim2.new(1, -40, 0.5, -11)
        offBtn.BackgroundColor3 = THEME.ROSE
        offBtn.BackgroundTransparency = 0.2
        offBtn.BorderSizePixel = 0
        offBtn.Text = "OFF"
        offBtn.TextColor3 = THEME.TEXT
        offBtn.Font = Enum.Font.GothamBold
        offBtn.TextSize = 10
        offBtn.ZIndex = 17
        Instance.new("UICorner", offBtn).CornerRadius = UDim.new(0, 6)

        offBtn.Activated:Connect(function()
            activePowers[key] = nil
            if info.base == "noclip" then
                setNoclip(false)
            elseif info.base == "hitbox" then
                for _, p in ipairs(Players:GetPlayers()) do clearCustomHitbox(p) end
            elseif info.base == "locate" then
                clearAllLocate()
            elseif info.offCmd and info.offCmd ~= info.base then
                runIYCommand(info.offCmd, true)
            end
            renderActivePage()
        end)
    end

    tabActiveBtn.Text = "🟢 Active(" .. count .. ")"

    if count == 0 then
        local emptyLbl = Instance.new("TextLabel")
        emptyLbl.Parent = pageActive
        emptyLbl.Size = UDim2.new(1, 0, 0, 60)
        emptyLbl.BackgroundTransparency = 1
        emptyLbl.Text = "No active powers right now.\nRun 'hitbox', 'locate', 'fly', or 'noclip' to see them here!"
        emptyLbl.TextColor3 = THEME.TEXT_DIM
        emptyLbl.Font = Enum.Font.Gotham
        emptyLbl.TextSize = 11
        emptyLbl.TextWrapped = true
        emptyLbl.ZIndex = 16
    end
end

renderActivePage()

-- ============================================================
--  TAB 4: 👑 CREDITS & RULES (ELITE LABS)
-- ============================================================
local function makeCreditCard(order, height, titleText, titleColor, bodyText)
    local c = Instance.new("Frame")
    c.Parent = pageCredits
    c.Size = UDim2.new(1, 0, 0, height)
    c.BackgroundColor3 = THEME.BG_SUB
    c.BackgroundTransparency = 0.2
    c.BorderSizePixel = 0
    c.LayoutOrder = order
    c.ZIndex = 16
    Instance.new("UICorner", c).CornerRadius = UDim.new(0, 8)

    local t = Instance.new("TextLabel")
    t.Parent = c
    t.Size = UDim2.new(1, -16, 0, 18)
    t.Position = UDim2.new(0, 10, 0, 5)
    t.BackgroundTransparency = 1
    t.Text = titleText
    t.TextColor3 = titleColor
    t.Font = Enum.Font.GothamBlack
    t.TextSize = 11
    t.TextXAlignment = Enum.TextXAlignment.Left
    t.ZIndex = 17

    local b = Instance.new("TextLabel")
    b.Parent = c
    b.Size = UDim2.new(1, -16, 1, -26)
    b.Position = UDim2.new(0, 10, 0, 23)
    b.BackgroundTransparency = 1
    b.Text = bodyText
    b.TextColor3 = THEME.TEXT
    b.Font = Enum.Font.Gotham
    b.TextSize = 10
    b.TextXAlignment = Enum.TextXAlignment.Left
    b.TextYAlignment = Enum.TextYAlignment.Top
    b.TextWrapped = true
    b.ZIndex = 17
end

makeCreditCard(
    1, 52,
    "👑 ELITE LABS — CREATORS",
    THEME.GOLD,
    "Built & Designed by:  NANI  •  NITHISH  •  SEYAL\nPowered by Elite Native Engine v3.3"
)

makeCreditCard(
    2, 96,
    "⚠ RULES & REGULATIONS (USE AT YOUR OWN RISK)",
    THEME.ROSE,
    "1. Use this script strictly at your own risk.\n2. Elite Labs is not responsible for any game bans or kicks.\n3. Do not abuse or ruin others' gameplay unnecessarily.\n4. Tap RE in Active tab to instantly re-apply hitbox after respawn."
)

switchTab("default")

-- ============================================================
--  COMMAND SUBMISSION
-- ============================================================
runBtn.Activated:Connect(submitCommand)
cmdBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then submitCommand() end
end)

-- ============================================================
--  SMOOTH OPEN / MINIMIZE ANIMATION
-- ============================================================
local isOpen, isAnimating = false, false

local function openPanel()
    if isOpen or isAnimating then return end
    isAnimating = true
    isOpen = true
    panel.Visible = true
    panelScale.Scale = 0.85
    touchBar.Visible = false
    local t = TweenService:Create(panelScale, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 })
    t:Play()
    t.Completed:Connect(function() isAnimating = false end)
end

local function minimizePanel()
    if not isOpen or isAnimating then return end
    isAnimating = true
    isOpen = false
    local t = TweenService:Create(panelScale, TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.In), { Scale = 0.82 })
    t:Play()
    t.Completed:Connect(function()
        panel.Visible = false
        isAnimating = false
        touchBar.Visible = true
    end)
end

closeBtn.Activated:Connect(minimizePanel)

-- ============================================================
--  SMOOTH GLOBAL DRAG FOR PANEL (TOP GRIP HEADER)
-- ============================================================
local pDragging = false
local pDragInput, pStartTouch, pStartPos

headerDrag.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        pDragging = true
        pDragInput = input
        pStartTouch = input.Position
        local abs = panel.AbsolutePosition
        local sz = panel.AbsoluteSize
        pStartPos = Vector2.new(abs.X + sz.X * 0.5, abs.Y + sz.Y * 0.5)
        gripPill.BackgroundColor3 = THEME.CYAN
        gripPill.BackgroundTransparency = 0
    end
end)

trackConn(UserInputService.InputChanged:Connect(function(input)
    if pDragging and (input == pDragInput or input.UserInputType == Enum.UserInputType.MouseMovement) then
        local delta = input.Position - pStartTouch
        local vp = workspace.CurrentCamera.ViewportSize
        local halfW = panel.AbsoluteSize.X * 0.5
        local halfH = panel.AbsoluteSize.Y * 0.5
        local newX = math.clamp(pStartPos.X + delta.X, halfW + 6, math.max(halfW + 6, vp.X - halfW - 6))
        local newY = math.clamp(pStartPos.Y + delta.Y, halfH + 6, math.max(halfH + 6, vp.Y - halfH - 6))
        panel.Position = UDim2.new(0, newX, 0, newY)
    end
end))

trackConn(UserInputService.InputEnded:Connect(function(input)
    if pDragging and (input == pDragInput or input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
        pDragging = false
        pDragInput = nil
        gripPill.BackgroundColor3 = THEME.TEXT_DIM
        gripPill.BackgroundTransparency = 0.35
    end
end))

-- ============================================================
--  SMOOTH GLOBAL DRAG + TAP FOR FLOATING "E" BUTTON
-- ============================================================
local fDragging, fMoved = false, false
local fDragInput, fStartTouch, fStartPos
local lastFOpen = 0
local DRAG_THRESHOLD = 8

local function tryOpenFromE()
    local now = tick()
    if now - lastFOpen < 0.35 then return end
    lastFOpen = now
    openPanel()
end

touchBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        fDragging = true
        fMoved = false
        fDragInput = input
        fStartTouch = input.Position
        local abs = touchBar.AbsolutePosition
        fStartPos = Vector2.new(abs.X, abs.Y)
    end
end)

trackConn(UserInputService.InputChanged:Connect(function(input)
    if fDragging and (input == fDragInput or input.UserInputType == Enum.UserInputType.MouseMovement) then
        local delta = input.Position - fStartTouch
        if not fMoved and (math.abs(delta.X) > DRAG_THRESHOLD or math.abs(delta.Y) > DRAG_THRESHOLD) then
            fMoved = true
        end
        if fMoved then
            local vp = workspace.CurrentCamera.ViewportSize
            local newX = math.clamp(fStartPos.X + delta.X, 4, math.max(4, vp.X - 52))
            local newY = math.clamp(fStartPos.Y + delta.Y, 4, math.max(4, vp.Y - 52))
            touchBar.Position = UDim2.new(0, newX, 0, newY)
        end
    end
end))

trackConn(UserInputService.InputEnded:Connect(function(input)
    if fDragging and (input == fDragInput or input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
        if not fMoved then tryOpenFromE() end
        fDragging = false
        fDragInput = nil
    end
end))

-- Auto open first time
touchBar.Visible = true
task.spawn(function()
    task.wait(0.35)
    openPanel()
end)

if notify then notify("Elite Labs", "v3.3 Ready! Tap E to open.") end
