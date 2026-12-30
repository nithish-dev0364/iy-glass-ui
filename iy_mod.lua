-- ============================================================
--  CUSTOM HITBOX (WHITE TRANSPARENT + RED LEG LIGHT + HIT FIX)
-- ============================================================
local LEG_PARTS = {
    ["Left Leg"] = true, ["Right Leg"] = true,
    ["LeftUpperLeg"] = true, ["LeftLowerLeg"] = true, ["LeftFoot"] = true,
    ["RightUpperLeg"] = true, ["RightLowerLeg"] = true, ["RightFoot"] = true,
}

local activeHitboxTargets = {} -- [plr] = sizeNum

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
