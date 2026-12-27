-- =====================================================================
-- MOBILE GLASS UI + VISUAL TOGGLE OVERLAY + HITBOX SYSTEM
-- Drop-in modification for Infinite Yield
-- =====================================================================

do
    -- -----------------------------------------------------------------
    -- 0. SAFETY / GUARDS
    -- -----------------------------------------------------------------
    if not Holder or not ScaledHolder then
        warn("[IY-Mod] Holder not found. Original UI may have failed.")
        return
    end

    -- Stop original "minimize on mobile tap" behavior from fighting us.
    -- (We re-implement a cleaner version below.)
    pcall(function()
        if Cmdbar then Cmdbar:ClearAllChildren() end
    end)

    -- -----------------------------------------------------------------
    -- 1. GLASS THEME COLORS (iPhone frosted look)
    -- -----------------------------------------------------------------
    local GLASS = {
        bg          = Color3.fromRGB(28, 28, 30),
        bgLight     = Color3.fromRGB(44, 44, 48),
        stroke      = Color3.fromRGB(255, 255, 255),
        text        = Color3.fromRGB(245, 245, 247),
        subtext     = Color3.fromRGB(174, 174, 178),
        green       = Color3.fromRGB(52, 199, 89),
        red         = Color3.fromRGB(255, 69, 58),
        blue        = Color3.fromRGB(10, 132, 255),
        amber       = Color3.fromRGB(255, 159, 10),
        -- transparency
        tBg         = 0.18,
        tStroke     = 0.85,
        tBtnOff     = 0.55,
        tBtnOn      = 0.15,
    }

    local function glassify(inst, baseColor, trans)
        if not inst then return end
        pcall(function()
            if inst:IsA("GuiObject") then
                inst.BackgroundColor3 = baseColor or GLASS.bg
                inst.BackgroundTransparency = trans or GLASS.tBg
                inst.BorderSizePixel = 0
            end
        end)
    end

    -- Apply glass to core panel
    glassify(Holder, GLASS.bg, 0.10)
    glassify(Title, GLASS.bgLight, 0.15)
    glassify(Dark, GLASS.bg, 0.20)
    glassify(Settings, GLASS.bg, 0.20)
    glassify(CMDsF, GLASS.bg, 0.25)
    pcall(function() Title.TextColor3 = GLASS.text end)
    pcall(function() Cmdbar.TextColor3 = GLASS.text end)

    -- Smooth rounded corners on main panel
    pcall(function()
        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(0, 18)
        c.Parent = Holder
    end)
    pcall(function()
        local s = Instance.new("UIStroke")
        s.Color = GLASS.stroke
        s.Transparency = GLASS.tStroke
        s.Thickness = 1
        s.Parent = Holder
    end)

    -- -----------------------------------------------------------------
    -- 2. FLOATING TOUCH PILL (bottom-right)
    --    Visible ONLY when panel is minimized
    -- -----------------------------------------------------------------
    local Pill = Instance.new("TextButton")
    Pill.Name = "IY_MobilePill"
    Pill.Parent = ScaledHolder
    Pill.AnchorPoint = Vector2.new(1, 1)
    Pill.Position = UDim2.new(1, -18, 1, -18)
    Pill.Size = UDim2.new(0, 84, 0, 42)
    Pill.BackgroundColor3 = GLASS.bg
    Pill.BackgroundTransparency = 0.12
    Pill.BorderSizePixel = 0
    Pill.Text = "⚡ IY"
    Pill.TextColor3 = GLASS.text
    Pill.Font = Enum.Font.GothamBold
    Pill.TextSize = 15
    Pill.ZIndex = 50
    Pill.AutoButtonColor = false

    local pillCorner = Instance.new("UICorner")
    pillCorner.CornerRadius = UDim.new(1, 0)
    pillCorner.Parent = Pill

    local pillStroke = Instance.new("UIStroke")
    pillStroke.Color = GLASS.stroke
    pillStroke.Transparency = 0.75
    pillStroke.Thickness = 1
    pillStroke.Parent = Pill

    -- Soft glow
    local pillGrad = Instance.new("UIGradient")
    pillGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(80, 80, 90)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 30, 35)),
    })
    pillGrad.Rotation = 45
    pillGrad.Parent = Pill

    -- -----------------------------------------------------------------
    -- 3. PANEL SHOW / HIDE STATE
    -- -----------------------------------------------------------------
    local panelOpen = true
    local function setPanelOpen(open)
        panelOpen = open
        -- Hide/show the original Holder + children that make the panel
        Holder.Visible = open
        -- Some children are separate; hide the main ones
        pcall(function() Settings.Visible = open end)
        pcall(function() KeybindsFrame.Visible = open end)
        pcall(function() AliasesFrame.Visible = open end)
        pcall(function() PluginsFrame.Visible = open end)
        pcall(function() PositionsFrame.Visible = open end)
        pcall(function() Example.Visible = open end)
        Pill.Visible = not open
    end

    -- Start with panel open (so user sees everything)
    setPanelOpen(true)

    Pill.MouseButton1Click:Connect(function()
        setPanelOpen(true)
    end)

    -- -----------------------------------------------------------------
    -- 4. TAP-OUTSIDE-TO-MINIMIZE (mobile)
    --    Tap anywhere on screen that's not inside the panel -> minimize
    -- -----------------------------------------------------------------
    local overlayBtn = Instance.new("TextButton")
    overlayBtn.Name = "IY_TapOutsideCatcher"
    overlayBtn.Parent = ScaledHolder
    overlayBtn.Size = UDim2.fromScale(1, 1)
    overlayBtn.BackgroundTransparency = 1
    overlayBtn.Text = ""
    overlayBtn.ZIndex = 5
    overlayBtn.AutoButtonColor = false
    overlayBtn.Visible = false

    -- Helper: is a point inside Holder?
    local function pointInHolder(pos)
        local absPos = Holder.AbsolutePosition
        local absSize = Holder.AbsoluteSize
        return pos.X >= absPos.X and pos.X <= absPos.X + absSize.X
            and pos.Y >= absPos.Y and pos.Y <= absPos.Y + absSize.Y
    end

    -- Use InputBegan on UserInputService for touch/click outside
    UserInputService.InputBegan:Connect(function(input, gp)
        if gp then return end
        if not panelOpen then return end
        if input.UserInputType ~= Enum.UserInputType.Touch
            and input.UserInputType ~= Enum.UserInputType.MouseButton1 then
            return
        end
        -- Ignore if tapping inside panel bounds
        if pointInHolder(input.Position) then return end
        -- Ignore if tapping the pill (pill is hidden when open anyway)
        -- Minimize
        setPanelOpen(false)
    end)

    -- -----------------------------------------------------------------
    -- 5. FEATURE STATE + VISUAL TOGGLE BUTTONS
    -- -----------------------------------------------------------------
    local State = {
        fly     = false,
        noclip  = false,
        hitbox  = false,
    }

    local LP = Players.LocalPlayer
    local Char = LP.Character or LP.CharacterAdded:Wait()
    local HRP  = Char:FindFirstChild("HumanoidRootPart")

    -- Re-cache character on respawn
    LP.CharacterAdded:Connect(function(c)
        Char = c
        HRP  = c:WaitForChild("HumanoidRootPart", 5)
        -- Re-apply states after respawn
        task.defer(function()
            if State.hitbox then
                _G._IY_HITBOX_REAPPLY()
            end
        end)
    end)

    -- ---- FLY ----
    local function setFly(on)
        State.fly = on
        local char = LP.Character
        if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        if on then
            local bv = Instance.new("BodyVelocity")
            bv.Name = "IY_FlyVelocity"
            bv.MaxForce = Vector3.new(9e9, 9e9, 9e9)
            bv.Velocity = Vector3.zero
            bv.Parent = hrp
            local bg = Instance.new("BodyGyro")
            bg.Name = "IY_FlyGyro"
            bg.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
            bg.P = 10000
            bg.Parent = hrp
            -- loop to move with camera
            task.spawn(function()
                while State.fly and hrp.Parent do
                    local cam = workspace.CurrentCamera
                    local dir = cam.CFrame.LookVector
                    local move = Vector3.zero
                    if UserInputService:IsKeyDown(Enum.KeyCode.W) then move += dir end
                    if UserInputService:IsKeyDown(Enum.KeyCode.S) then move -= dir end
                    if UserInputService:IsKeyDown(Enum.KeyCode.A) then move -= cam.CFrame.RightVector end
                    if UserInputService:IsKeyDown(Enum.KeyCode.D) then move += cam.CFrame.RightVector end
                    if UserInputService:IsKeyDown(Enum.KeyCode.Space) then move += Vector3.new(0,1,0) end
                    if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then move -= Vector3.new(0,1,0) end
                    local bv2 = hrp:FindFirstChild("IY_FlyVelocity")
                    if bv2 then
                        bv2.Velocity = move * 60
                    end
                    task.wait()
                end
            end)
        else
            for _, n in ipairs({"IY_FlyVelocity","IY_FlyGyro"}) do
                local inst = hrp:FindFirstChild(n)
                if inst then inst:Destroy() end
            end
        end
    end

    -- ---- NOCLIP ----
    local noclipConn
    local function setNoclip(on)
        State.noclip = on
        if on then
            if noclipConn then noclipConn:Disconnect() end
            noclipConn = RunService.Stepped:Connect(function()
                local c = LP.Character
                if not c then return end
                for _, part in ipairs(c:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end)
        else
            if noclipConn then noclipConn:Disconnect() noclipConn = nil end
            local c = LP.Character
            if c then
                for _, part in ipairs(c:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = true
                    end
                end
            end
        end
    end

    -- ---- RESET ----
    local function doReset()
        local c = LP.Character
        if c then
            local hum = c:FindFirstChildOfClass("Humanoid")
            if hum then hum.Health = 0 end
        end
    end

    -- ---- SERVER HOP ----
    local function doServerHop()
        task.spawn(function()
            local url = "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"
            local ok, res = pcall(function()
                return HttpService:JSONDecode(game:HttpGet(url))
            end)
            if ok and res and res.data then
                for _, s in ipairs(res.data) do
                    if s.id ~= game.JobId and s.playing < s.maxPlayers then
                        pcall(function()
                            TeleportService:TeleportToPlaceInstance(game.PlaceId, s.id, LP)
                        end)
                        return
                    end
                end
            end
            notify("Server Hop", "No available server found")
        end)
    end

    -- ---- TP TOOL (give a teleport tool) ----
    local function giveTPTool()
        local c = LP.Character
        local backpack = LP:FindFirstChildOfClass("Backpack")
        if not c or not backpack then return end
        local tool = Instance.new("Tool")
        tool.Name = "IY Teleport Tool"
        tool.RequiresHandle = false
        tool.CanBeDropped = false
        tool.Parent = backpack
        tool.Activated:Connect(function()
            local mouse = LP:GetMouse()
            if mouse.Hit then
                local hrp = c:FindFirstChild("HumanoidRootPart")
                if hrp then
                    hrp.CFrame = CFrame.new(mouse.Hit.Position + Vector3.new(0, 3, 0))
                end
            end
        end)
        notify("TP Tool", "Teleport tool added to backpack")
    end

    -- -----------------------------------------------------------------
    -- 6. HITBOX SYSTEM (persistent across respawn)
    -- -----------------------------------------------------------------
    local HitboxTargets = {}   -- map: playerName -> true
    local HitboxSize    = 1000 -- default range (1000 / 2000 / 1)
    local HitboxParts   = {}   -- map: player -> {parts}

    local function clearHitboxFor(player)
        local list = HitboxParts[player]
        if list then
            for _, p in ipairs(list) do
                pcall(function() p:Destroy() end)
            end
            HitboxParts[player] = nil
        end
    end

    local function clearAllHitboxes()
        for player in pairs(HitboxParts) do
            clearHitboxFor(player)
        end
    end

    local function makeHitboxFor(player)
        if not HitboxTargets[player.Name] then return end
        clearHitboxFor(player)
        local char = player.Character
        if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if not hrp then return end

        local box = Instance.new("Part")
        box.Name = "IY_Hitbox_" .. player.Name
        box.Size = Vector3.new(HitboxSize, HitboxSize, HitboxSize)
        box.Transparency = 0.8
        box.Color = Color3.fromRGB(255, 60, 60)
        box.Material = Enum.Material.ForceField
        box.CanCollide = false
        box.CanQuery = true
        box.CanTouch = true
        box.Massless = true
        box.Anchored = false
        box.Parent = workspace

        local weld = Instance.new("WeldConstraint")
        weld.Part0 = box
        weld.Part1 = hrp
        weld.Parent = box

        -- disable collisions inside the character
        box.CFrame = hrp.CFrame

        HitboxParts[player] = {box}

        -- track respawn: if the character dies, reapply automatically
        local conn
        conn = char.AncestryChanged:Connect(function()
            if not char.Parent then
                -- character removed -> wait for new one
                if conn then conn:Disconnect() end
                player.CharacterAdded:Once(function(newChar)
                    task.wait(0.5)
                    if HitboxTargets[player.Name] then
                        makeHitboxFor(player)
                    end
                end)
            end
        end)
    end

    local function reapplyAllHitboxes()
        for player in pairs(HitboxTargets) do
            if player.Character then
                makeHitboxFor(player)
            else
                player.CharacterAdded:Once(function()
                    task.wait(0.5)
                    if HitboxTargets[player.Name] then
                        makeHitboxFor(player)
                    end
                end)
            end
        end
    end

    -- Global reapply hook (used on respawn of local player too)
    _G._IY_HITBOX_REAPPLY = function()
        reapplyAllHitboxes()
    end

    -- Watch all players' respawns for persistent hitbox
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LP then
            plr.CharacterAdded:Connect(function()
                task.wait(0.5)
                if HitboxTargets[plr.Name] then
                    makeHitboxFor(plr)
                end
            end)
        end
    end
    Players.PlayerAdded:Connect(function(plr)
        if plr ~= LP then
            plr.CharacterAdded:Connect(function()
                task.wait(0.5)
                if HitboxTargets[plr.Name] then
                    makeHitboxFor(plr)
                end
            end)
        end
    end)

    -- -----------------------------------------------------------------
    -- 7. VISUAL TOGGLE BUTTON FACTORY
    -- -----------------------------------------------------------------
    local function makeToggleButton(parent, label, callback, isOnFn)
        local btn = Instance.new("TextButton")
        btn.Name = "IY_Toggle_" .. label
        btn.Parent = parent
        btn.Size = UDim2.new(1, -10, 0, 30)
        btn.BackgroundColor3 = GLASS.bgLight
        btn.BackgroundTransparency = GLASS.tBtnOff
        btn.BorderSizePixel = 0
        btn.Text = label
        btn.TextColor3 = GLASS.text
        btn.Font = Enum.Font.GothamMedium
        btn.TextSize = 14
        btn.AutoButtonColor = false
        btn.ZIndex = 10

        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(0, 10)
        c.Parent = btn

        local s = Instance.new("UIStroke")
        s.Color = GLASS.stroke
        s.Transparency = 0.88
        s.Thickness = 1
        s.Parent = btn

        local function refresh()
            local on = isOnFn and isOnFn() or false
            btn.BackgroundColor3 = on and GLASS.green or GLASS.bgLight
            btn.BackgroundTransparency = on and GLASS.tBtnOn or GLASS.tBtnOff
            btn.Text = (on and "● " or "○ ") .. label
            btn.TextColor3 = on and Color3.new(1,1,1) or GLASS.subtext
            s.Color = on and GLASS.green or GLASS.stroke
            s.Transparency = on and 0.4 or 0.88
        end

        btn.MouseButton1Click:Connect(function()
            callback()
            refresh()
        end)

        refresh()
        return btn, refresh
    end

    -- -----------------------------------------------------------------
    -- 8. EXTRA FEATURE PANEL (inside Holder, below command list)
    -- -----------------------------------------------------------------
    local FeatureFrame = Instance.new("Frame")
    FeatureFrame.Name = "IY_FeatureFrame"
    FeatureFrame.Parent = Holder
    FeatureFrame.Position = UDim2.new(0, 5, 0, 45)
    FeatureFrame.Size = UDim2.new(0, 240, 0, 175)
    FeatureFrame.BackgroundTransparency = 1
    FeatureFrame.ZIndex = 11
    FeatureFrame.Visible = false

    local FeatureList = Instance.new("ScrollingFrame")
    FeatureList.Name = "FeatureList"
    FeatureList.Parent = FeatureFrame
    FeatureList.Size = UDim2.new(1, 0, 1, 0)
    FeatureList.BackgroundTransparency = 1
    FeatureList.BorderSizePixel = 0
    FeatureList.ScrollBarThickness = 4
    FeatureList.CanvasSize = UDim2.new(0, 0, 0, 0)
    FeatureList.ZIndex = 11

    local FeatureLayout = Instance.new("UIListLayout")
    FeatureLayout.Parent = FeatureList
    FeatureLayout.Padding = UDim.new(0, 6)
    FeatureLayout.SortOrder = Enum.SortOrder.LayoutOrder

    -- Toggle buttons
    local flyBtn,  refreshFly  = makeToggleButton(FeatureList, "FLY",        function() setFly(not State.fly) end,  function() return State.fly end)
    local noclipBtn,refreshNo   = makeToggleButton(FeatureList, "NOCLIP",     function() setNoclip(not State.noclip) end, function() return State.noclip end)
    local resetBtn = makeToggleButton(FeatureList, "RESET",      function() doReset() end, function() return false end)
    local hopBtn   = makeToggleButton(FeatureList, "SERVER HOP", function() doServerHop() end, function() return false end)
    local tpBtn    = makeToggleButton(FeatureList, "TP TOOL",    function() giveTPTool() end, function() return false end)
    local hitBtn,  refreshHit  = makeToggleButton(FeatureList, "HITBOX",     function() openHitboxPicker() end, function() return State.hitbox end)

    -- Update canvas after layout
    FeatureLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        FeatureList.CanvasSize = UDim2.new(0, 0, 0, FeatureLayout.AbsoluteContentSize.Y + 8)
    end)

    -- -----------------------------------------------------------------
    -- 9. HITBOX PICKER (alphabetical player list + size options)
    -- -----------------------------------------------------------------
    local hitboxPickerOpen = false
    local function openHitboxPicker()
        hitboxPickerOpen = true
        FeatureFrame.Visible = false

        -- Build picker frame
        local Picker = Instance.new("Frame")
        Picker.Name = "IY_HitboxPicker"
        Picker.Parent = Holder
        Picker.Position = UDim2.new(0, 0, 0, 45)
        Picker.Size = UDim2.new(0, 250, 0, 175)
        Picker.BackgroundColor3 = GLASS.bg
        Picker.BackgroundTransparency = 0.10
        Picker.BorderSizePixel = 0
        Picker.ZIndex = 20

        local pc = Instance.new("UICorner")
        pc.CornerRadius = UDim.new(0, 14)
        pc.Parent = Picker

        local ps = Instance.new("UIStroke")
        ps.Color = GLASS.stroke
        ps.Transparency = 0.85
        ps.Thickness = 1
        ps.Parent = Picker

        -- Title
        local pickTitle = Instance.new("TextLabel")
        pickTitle.Parent = Picker
        pickTitle.Size = UDim2.new(1, -10, 0, 24)
        pickTitle.Position = UDim2.new(0, 5, 0, 4)
        pickTitle.BackgroundTransparency = 1
        pickTitle.Text = "Select Player for Hitbox"
        pickTitle.TextColor3 = GLASS.text
        pickTitle.Font = Enum.Font.GothamBold
        pickTitle.TextSize = 13
        pickTitle.TextXAlignment = Enum.TextXAlignment.Left
        pickTitle.ZIndex = 21

        -- Close btn
        local closeBtn = Instance.new("TextButton")
        closeBtn.Parent = Picker
        closeBtn.Size = UDim2.new(0, 26, 0, 26)
        closeBtn.Position = UDim2.new(1, -30, 0, 2)
        closeBtn.BackgroundColor3 = GLASS.red
        closeBtn.BackgroundTransparency = 0.2
        closeBtn.BorderSizePixel = 0
        closeBtn.Text = "×"
        closeBtn.TextColor3 = Color3.new(1,1,1)
        closeBtn.Font = Enum.Font.GothamBold
        closeBtn.TextSize = 16
        closeBtn.ZIndex = 21
        local cbc = Instance.new("UICorner")
        cbc.CornerRadius = UDim.new(1,0)
        cbc.Parent = closeBtn

        -- Player list
        local list = Instance.new("ScrollingFrame")
        list.Parent = Picker
        list.Position = UDim2.new(0, 8, 0, 34)
        list.Size = UDim2.new(1, -16, 0, 92)
        list.BackgroundTransparency = 1
        list.BorderSizePixel = 0
        list.ScrollBarThickness = 4
        list.CanvasSize = UDim2.new(0, 0, 0, 0)
        list.ZIndex = 21

        local listLayout = Instance.new("UIListLayout")
        listLayout.Parent = list
        listLayout.Padding = UDim.new(0, 4)
        listLayout.SortOrder = Enum.SortOrder.Name -- alphabetical

        -- Size selector row
        local sizeLabel = Instance.new("TextLabel")
        sizeLabel.Parent = Picker
        sizeLabel.Position = UDim2.new(0, 8, 0, 128)
        sizeLabel.Size = UDim2.new(0, 90, 0, 20)
        sizeLabel.BackgroundTransparency = 1
        sizeLabel.Text = "Hitbox Size:"
        sizeLabel.TextColor3 = GLASS.subtext
        sizeLabel.Font = Enum.Font.GothamMedium
        sizeLabel.TextSize = 12
        sizeLabel.TextXAlignment = Enum.TextXAlignment.Left
        sizeLabel.ZIndex = 21

        local sizeBtns = {}
        local sizes = {1, 1000, 2000}
        for i, sz in ipairs(sizes) do
            local sb = Instance.new("TextButton")
            sb.Parent = Picker
            sb.Position = UDim2.new(0, 100 + (i-1)*36, 0, 128)
            sb.Size = UDim2.new(0, 32, 0, 20)
            sb.BackgroundColor3 = (sz == HitboxSize) and GLASS.blue or GLASS.bgLight
            sb.BackgroundTransparency = 0.3
            sb.BorderSizePixel = 0
            sb.Text = tostring(sz)
            sb.TextColor3 = Color3.new(1,1,1)
            sb.Font = Enum.Font.GothamBold
            sb.TextSize = 11
            sb.ZIndex = 21
            local sbc = Instance.new("UICorner")
            sbc.CornerRadius = UDim.new(0, 6)
            sbc.Parent = sb

            sb.MouseButton1Click:Connect(function()
                HitboxSize = sz
                for _, b in ipairs(sizeBtns) do
                    b.BackgroundColor3 = GLASS.bgLight
                end
                sb.BackgroundColor3 = GLASS.blue
                -- re-apply to existing targets with new size
                reapplyAllHitboxes()
            end)
            table.insert(sizeBtns, sb)
        end

        -- Apply button
        local applyBtn = Instance.new("TextButton")
        applyBtn.Parent = Picker
        applyBtn.Position = UDim2.new(0, 8, 0, 150)
        applyBtn.Size = UDim2.new(1, -16, 0, 20)
        applyBtn.BackgroundColor3 = GLASS.green
        applyBtn.BackgroundTransparency = 0.15
        applyBtn.BorderSizePixel = 0
        applyBtn.Text = "APPLY HITBOX"
        applyBtn.TextColor3 = Color3.new(1,1,1)
        applyBtn.Font = Enum.Font.GothamBold
        applyBtn.TextSize = 12
        applyBtn.ZIndex = 21
        local abc = Instance.new("UICorner")
        abc.CornerRadius = UDim.new(0, 8)
        abc.Parent = applyBtn

        -- Build player rows (alphabetical)
        local players = {}
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LP then table.insert(players, p) end
        end
        table.sort(players, function(a, b) return a.Name:lower() < b.Name:lower() end)

        local selected = {}
        for name in pairs(HitboxTargets) do selected[name] = true end

        local function rebuildRows()
            for _, child in ipairs(list:GetChildren()) do
                if child:IsA("TextButton") then child:Destroy() end
            end
            for _, p in ipairs(players) do
                local row = Instance.new("TextButton")
                row.Parent = list
                row.Size = UDim2.new(1, -6, 0, 20)
                row.BackgroundColor3 = selected[p.Name] and GLASS.green or GLASS.bgLight
                row.BackgroundTransparency = selected[p.Name] and 0.2 or 0.5
                row.BorderSizePixel = 0
                row.Text = (selected[p.Name] and "✓ " or "   ") .. p.Name
                row.TextColor3 = Color3.new(1,1,1)
                row.Font = Enum.Font.GothamMedium
                row.TextSize = 12
                row.TextXAlignment = Enum.TextXAlignment.Left
                row.ZIndex = 22
                local rc = Instance.new("UICorner")
                rc.CornerRadius = UDim.new(0, 6)
                rc.Parent = row

                row.MouseButton1Click:Connect(function()
                    selected[p.Name] = not selected[p.Name]
                    rebuildRows()
                end)
            end
            list.CanvasSize = UDim2.new(0, 0, 0, #players * 24 + 8)
        end
        rebuildRows()

        applyBtn.MouseButton1Click:Connect(function()
            -- Clear existing targets that are no longer selected
            for name in pairs(HitboxTargets) do
                if not selected[name] then
                    for _, p in ipairs(Players:GetPlayers()) do
                        if p.Name == name then clearHitboxFor(p) end
                    end
                end
            end
            -- Apply new targets
            HitboxTargets = {}
            for _, p in ipairs(players) do
                if selected[p.Name] then
                    HitboxTargets[p.Name] = true
                    makeHitboxFor(p)
                end
            end
            State.hitbox = next(HitboxTargets) ~= nil
            refreshHit()
            notify("Hitbox", "Applied to " .. tostring(#players and (function()
                local n = 0 for _ in pairs(HitboxTargets) do n += 1 end return n
            end)()) .. " player(s)")
            Picker:Destroy()
            FeatureFrame.Visible = true
        end)

        closeBtn.MouseButton1Click:Connect(function()
            Picker:Destroy()
            FeatureFrame.Visible = true
        end)
    end

    -- -----------------------------------------------------------------
    -- 10. TAB SWITCHER (Commands <-> Features)
    --     Small tab bar at top of the list area
    -- -----------------------------------------------------------------
    local TabBar = Instance.new("Frame")
    TabBar.Name = "IY_TabBar"
    TabBar.Parent = Holder
    TabBar.Position = UDim2.new(0, 5, 0, 23)
    TabBar.Size = UDim2.new(0, 240, 0, 20)
    TabBar.BackgroundTransparency = 1
    TabBar.ZIndex = 12

    local function makeTab(name, xOff, onClick)
        local t = Instance.new("TextButton")
        t.Parent = TabBar
        t.Position = UDim2.new(0, xOff, 0, 0)
        t.Size = UDim2.new(0, 118, 0, 20)
        t.BackgroundColor3 = GLASS.bgLight
        t.BackgroundTransparency = 0.5
        t.BorderSizePixel = 0
        t.Text = name
        t.TextColor3 = GLASS.subtext
        t.Font = Enum.Font.GothamBold
        t.TextSize = 11
        t.ZIndex = 12
        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(0, 6)
        c.Parent = t
        t.MouseButton1Click:Connect(onClick)
        return t
    end

    local cmdTab, featTab

    local function showCommands()
        CMDsF.Visible = true
        FeatureFrame.Visible = false
        cmdTab.BackgroundColor3 = GLASS.blue
        cmdTab.BackgroundTransparency = 0.2
        cmdTab.TextColor3 = Color3.new(1,1,1)
        featTab.BackgroundColor3 = GLASS.bgLight
        featTab.BackgroundTransparency = 0.5
        featTab.TextColor3 = GLASS.subtext
    end

    local function showFeatures()
        CMDsF.Visible = false
        FeatureFrame.Visible = true
        featTab.BackgroundColor3 = GLASS.green
        featTab.BackgroundTransparency = 0.2
        featTab.TextColor3 = Color3.new(1,1,1)
        cmdTab.BackgroundColor3 = GLASS.bgLight
        cmdTab.BackgroundTransparency = 0.5
        cmdTab.TextColor3 = GLASS.subtext
    end

    cmdTab = makeTab("COMMANDS", 0, showCommands)
    featTab = makeTab("FEATURES", 122, showFeatures)

    -- Start on Commands
    showCommands()

    -- Move Cmdbar slightly so it doesn't overlap tabs
    pcall(function()
        Cmdbar.Position = UDim2.new(0, 5, 0, 44)
    end)

    -- -----------------------------------------------------------------
    -- 11. COMMAND BAR STILL WORKS (keyboard opens on tap)
    --     We ensure Cmdbar stays interactive
    -- -----------------------------------------------------------------
    pcall(function()
        Cmdbar.TextEditable = true
        Cmdbar.Active = true
    end)

    -- -----------------------------------------------------------------
    -- 12. NOTIFY WRAPPER (so glass theme notifications match)
    -- -----------------------------------------------------------------
    local origNotify = notify
    notify = function(title, text)
        pcall(function()
            if Notification then
                glassify(Notification, GLASS.bg, 0.10)
                glassify(Title_2, GLASS.bgLight, 0.15)
                if Title_2 then Title_2.TextColor3 = GLASS.text end
                if Text_2 then Text_2.TextColor3 = GLASS.text end
            end
        end)
        if origNotify then pcall(origNotify, title, text) end
    end

    -- -----------------------------------------------------------------
    -- 13. CLEAN UP ON RE-EXECUTION
    -- -----------------------------------------------------------------
    _G._IY_MOD_LOADED = true
    notify("IY Mod", "Glass UI + Features loaded")
end
-- =====================================================================
-- END MODIFICATION
-- =====================================================================
