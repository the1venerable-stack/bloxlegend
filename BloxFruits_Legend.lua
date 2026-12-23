--[[
=====================================================================
   BLOX FRUITS : LEGEND   v2.0  "LEGEND X"      ( KEYLESS )
   Auto Farm • Auto Quest • Chests • Fruit Sniper • ESP + Tracers
   Kill Aura • Aimbot • Auto Skill • Teleports • Fly • Noclip
   Auto Raid • Auto Boss Farm • Auto Haki • Superhuman / Godhuman
   Island Farm (Castle / Cursed Ship / Haunted Castle / Factory)
   Sea Beast • Race Trial • Redeem Codes • Auto Buy • Anti-Ban
   Anti-Kick hook • Server Hop • Remote Box
   No key, no Linkvertise — load it straight in Delta / Xeno /
   Fluxus / Wave / Arceus X.
=====================================================================
]]

-- ============ reload guard ============
local GEN = (getgenv().BFLegendGen or 0) + 1
getgenv().BFLegendGen = GEN
if getgenv().BFLegendUI then
    pcall(function() getgenv().BFLegendUI:Destroy() end)
    getgenv().BFLegendUI = nil
end

-- ============ services ============
local Players          = game:GetService("Players")
local RunService       = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local HttpService      = game:GetService("HttpService")
local TeleportService  = game:GetService("TeleportService")
local VirtualUser      = game:GetService("VirtualUser")
local RS               = game:GetService("ReplicatedStorage")

local LocalPlayer = Players.LocalPlayer

local Remotes = RS:FindFirstChild("Remotes")
local CommF   = Remotes and Remotes:FindFirstChild("CommF_")

-- ============ flags ============
local Flags = {
    -- farm
    AutoFarm    = false,
    AutoQuest   = true,
    AutoEquip   = true,
    FarmEnemy   = "",
    AttackDelay = 0.12,
    -- collect
    AutoChest   = false,
    AutoFruit   = false,
    -- combat
    KillAura    = false,
    AuraRange   = 70,
    -- esp
    EspEnemies  = false,
    EspFruits   = false,
    EspChests   = false,
    EspPlayers  = false,
    -- movement
    SpeedOn     = false,
    WalkSpeed   = 60,
    JumpOn      = false,
    JumpPower   = 120,
    InfJump     = false,
    Noclip      = false,
    Fly         = false,
    FlySpeed    = 110,
    -- misc
    AntiAfk     = true,
    AutoStats   = false,
    StatType    = "Melee",
    -- ===== v2.0 additions =====
    -- raid
    AutoRaid        = false,
    RaidTier        = "Normal",
    AutoRaidFruit   = "",
    AutoChooseFruit = false,
    AutoAwaken      = false,
    -- boss
    AutoBoss        = false,
    BossKeyword     = "",
    AutoSeaBeast    = false,
    AutoFish        = false,
    AutoTrial       = false,
    -- sniper
    FruitSniper     = false,
    -- islands
    IslandFarm      = "",
    -- haki
    AutoHaki        = false,
    -- combat
    Aimbot          = false,
    AimbotFov       = 160,
    AutoSkill       = false,
    -- esp
    EspTracers      = false,
    -- misc
    AntiBan         = false,
    AntiKick        = false,
    RedeemCodes     = "",
    BuyItem         = "",
}

-- pretty labels for the sidebar / toasts
local FRUIT_RARITY = {
    Rocket = "Common", Spin = "Common", Chop = "Common", Spring = "Uncommon",
    Bomb = "Uncommon", Smoke = "Uncommon", Spike = "Uncommon", Falcon = "Uncommon",
    Ice = "Uncommon", Sand = "Uncommon", Dark = "Uncommon", Flame = "Rare",
    Diamond = "Rare", Light = "Rare", Rubber = "Rare", Barrier = "Rare",
    Ghost = "Rare", Magma = "Rare", Quake = "Legendary", Buddha = "Legendary",
    Love = "Legendary", Spider = "Legendary", Sound = "Legendary",
    Phoenix = "Legendary", Portal = "Legendary", Rumble = "Legendary",
    Pain = "Legendary", Blizzard = "Legendary", Gravity = "Legendary",
    Mammoth = "Mythical", ["T-Rex"] = "Mythical", Kitsune = "Mythical",
    Dough = "Mythical", Dragon = "Mythical", Leopard = "Mythical",
    Venom = "Mythical", Control = "Mythical", Shadow = "Mythical",
    Gas = "Mythical", Spirit = "Mythical", Yeti = "Mythical",
}

local RARITY_COLOR = {
    Common    = Color3.fromRGB(190, 190, 200),
    Uncommon  = Color3.fromRGB(90, 220, 120),
    Rare      = Color3.fromRGB(80, 160, 255),
    Legendary = Color3.fromRGB(255, 150, 40),
    Mythical  = Color3.fromRGB(255, 60, 220),
}

local BOSS_LIST = {
    "Dough King", "Cursed Captain", "Thunder God", "Sea Beast", "Leviathan",
    "Tyrant of the Sea", "Terrorshark", "Cyborg", "Stone", "Longma",
    "Soul Reaper", "Kilo Admiral", "Magma Ninja", "Greybeard", "Don Swan",
    "Diamond", "Jeremy", "Smoke Admiral", "Fishman Lord", "Ice Admiral",
}

local RAID_TIERS = {"Normal", "Expert", "Special"}

local STAT_TYPES = {"Melee", "Defense", "Sword", "Blox Fruit"}

local COLORS = {
    bg      = Color3.fromRGB(18, 18, 26),
    bg2     = Color3.fromRGB(26, 26, 38),
    row     = Color3.fromRGB(32, 32, 46),
    accent  = Color3.fromRGB(124, 92, 255),
    accent2 = Color3.fromRGB(0, 200, 255),
    green   = Color3.fromRGB(0, 190, 130),
    red     = Color3.fromRGB(235, 70, 90),
    text    = Color3.fromRGB(235, 235, 245),
    sub     = Color3.fromRGB(150, 150, 175),
}

-- ============ tiny helpers ============
local function char()
    return LocalPlayer.Character
end

local function hrp()
    local c = char()
    if not c then return nil end
    return c:FindFirstChild("HumanoidRootPart")
        or c:FindFirstChild("UpperTorso")
        or c:FindFirstChild("Torso")
end

local function hum()
    local c = char()
    return c and c:FindFirstChildOfClass("Humanoid")
end

local function corner(obj, r)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, r or 6)
    c.Parent = obj
    return c
end

local function stroke(obj, color, thickness, trans)
    local s = Instance.new("UIStroke")
    s.Color = color or COLORS.accent
    s.Thickness = thickness or 1
    s.Transparency = trans or 0
    s.Parent = obj
    return s
end

-- ============ GUI ============
local parentGui
if gethui then
    local ok, h = pcall(gethui)
    if ok and h then parentGui = h end
end
if not parentGui then
    parentGui = LocalPlayer:WaitForChild("PlayerGui")
end

local GUI = Instance.new("ScreenGui")
GUI.Name = "BFLegendUI"
GUI.ResetOnSpawn = false
GUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
GUI.IgnoreGuiInset = true
GUI.DisplayOrder = 999999
GUI.Parent = parentGui
getgenv().BFLegendUI = GUI

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 560, 0, 400)
Main.Position = UDim2.new(0.5, -280, 0.5, -200)
Main.BackgroundColor3 = COLORS.bg
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Parent = GUI
corner(Main, 10)
stroke(Main, COLORS.accent, 1.5, 0.35)

local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 36)
TopBar.BackgroundColor3 = COLORS.bg2
TopBar.BorderSizePixel = 0
TopBar.Parent = Main

local Title = Instance.new("TextLabel")
Title.BackgroundTransparency = 1
Title.Size = UDim2.new(1, -80, 1, 0)
Title.Position = UDim2.new(0, 14, 0, 0)
Title.Text = "BLOX FRUITS  •  LEGEND"
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 15
Title.TextColor3 = COLORS.text
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TopBar

local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 28, 0, 22)
MinBtn.Position = UDim2.new(1, -64, 0.5, -11)
MinBtn.BackgroundColor3 = COLORS.row
MinBtn.AutoButtonColor = false
MinBtn.Text = "—"
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 14
MinBtn.TextColor3 = COLORS.text
MinBtn.Parent = TopBar
corner(MinBtn, 5)

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 28, 0, 22)
CloseBtn.Position = UDim2.new(1, -32, 0.5, -11)
CloseBtn.BackgroundColor3 = COLORS.row
CloseBtn.AutoButtonColor = false
CloseBtn.Text = "✕"
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 12
CloseBtn.TextColor3 = COLORS.red
CloseBtn.Parent = TopBar
corner(CloseBtn, 5)

-- floating reopen button
local FloatBtn = Instance.new("TextButton")
FloatBtn.Size = UDim2.new(0, 52, 0, 52)
FloatBtn.Position = UDim2.new(0, 12, 0.5, -26)
FloatBtn.BackgroundColor3 = COLORS.accent
FloatBtn.AutoButtonColor = false
FloatBtn.Text = "BF"
FloatBtn.Font = Enum.Font.GothamBlack
FloatBtn.TextSize = 18
FloatBtn.TextColor3 = Color3.new(1, 1, 1)
FloatBtn.Visible = false
FloatBtn.Parent = GUI
corner(FloatBtn, 26)
stroke(FloatBtn, COLORS.accent2, 1.5, 0.2)

CloseBtn.MouseButton1Click:Connect(function()
    Main.Visible = false
    FloatBtn.Visible = true
end)
FloatBtn.MouseButton1Click:Connect(function()
    Main.Visible = true
    FloatBtn.Visible = false
end)

local collapsed = false
MinBtn.MouseButton1Click:Connect(function()
    collapsed = not collapsed
    Main.Size = collapsed and UDim2.new(0, 560, 0, 36) or UDim2.new(0, 560, 0, 400)
    MinBtn.Text = collapsed and "+" or "—"
end)

-- drag
do
    local dragging, dragStart, startPos = false, nil, nil
    TopBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = Main.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch) then
            local d = input.Position - dragStart
            Main.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + d.X,
                startPos.Y.Scale, startPos.Y.Offset + d.Y
            )
        end
    end)
end

-- sidebar + pages
local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 126, 1, -36)
Sidebar.Position = UDim2.new(0, 0, 0, 36)
Sidebar.BackgroundColor3 = COLORS.bg
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main

local SideLayout = Instance.new("UIListLayout")
SideLayout.SortOrder = Enum.SortOrder.LayoutOrder
SideLayout.Padding = UDim.new(0, 5)
SideLayout.Parent = Sidebar

local SidePad = Instance.new("UIPadding")
SidePad.PaddingTop = UDim.new(0, 10)
SidePad.PaddingLeft = UDim.new(0, 8)
SidePad.PaddingRight = UDim.new(0, 8)
SidePad.Parent = Sidebar

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -126, 1, -36)
Content.Position = UDim2.new(0, 126, 0, 36)
Content.BackgroundColor3 = COLORS.bg
Content.BorderSizePixel = 0
Content.Parent = Main

local pages = {}
local currentPage

local function selectPage(pg)
    for _, p in ipairs(pages) do
        p.frame.Visible = (p == pg)
        p.btn.BackgroundColor3 = (p == pg) and COLORS.row or COLORS.bg
        p.lbl.TextColor3 = (p == pg) and COLORS.text or COLORS.sub
    end
    currentPage = pg
end

local function addPage(name, icon)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 34)
    btn.BackgroundColor3 = COLORS.bg
    btn.AutoButtonColor = false
    btn.Text = ""
    btn.Parent = Sidebar
    corner(btn, 6)

    local lbl = Instance.new("TextLabel")
    lbl.BackgroundTransparency = 1
    lbl.Size = UDim2.new(1, -12, 1, 0)
    lbl.Position = UDim2.new(0, 12, 0, 0)
    lbl.Text = icon .. "  " .. name
    lbl.Font = Enum.Font.GothamMedium
    lbl.TextSize = 13
    lbl.TextColor3 = COLORS.sub
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = btn

    local frame = Instance.new("ScrollingFrame")
    frame.Size = UDim2.new(1, 0, 1, 0)
    frame.BackgroundTransparency = 1
    frame.BorderSizePixel = 0
    frame.ScrollBarThickness = 3
    frame.ScrollBarImageColor3 = COLORS.accent
    frame.CanvasSize = UDim2.new(0, 0, 0, 0)
    frame.AutomaticCanvasSize = Enum.AutomaticSize.Y
    frame.Visible = false
    frame.Parent = Content

    local layout = Instance.new("UIListLayout")
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Padding = UDim.new(0, 6)
    layout.Parent = frame

    local pad = Instance.new("UIPadding")
    pad.PaddingTop = UDim.new(0, 10)
    pad.PaddingLeft = UDim.new(0, 12)
    pad.PaddingRight = UDim.new(0, 12)
    pad.PaddingBottom = UDim.new(0, 12)
    pad.Parent = frame

    local page = {btn = btn, lbl = lbl, frame = frame}
    pages[#pages + 1] = page
    btn.MouseButton1Click:Connect(function() selectPage(page) end)
    return page
end

-- widgets
local function addHeader(page, text)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, -4, 0, 22)
    l.BackgroundTransparency = 1
    l.Text = text
    l.Font = Enum.Font.GothamBold
    l.TextSize = 12
    l.TextColor3 = COLORS.accent
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = page.frame
    return l
end

local function addToggle(page, text, key)
    local row = Instance.new("TextButton")
    row.Size = UDim2.new(1, -4, 0, 30)
    row.BackgroundColor3 = COLORS.row
    row.AutoButtonColor = false
    row.Text = ""
    row.Parent = page.frame
    corner(row, 6)

    local lbl = Instance.new("TextLabel")
    lbl.BackgroundTransparency = 1
    lbl.Size = UDim2.new(1, -64, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.Text = text
    lbl.Font = Enum.Font.GothamMedium
    lbl.TextSize = 12
    lbl.TextColor3 = COLORS.text
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.TextTruncate = Enum.TextTruncate.AtEnd
    lbl.Parent = row

    local pill = Instance.new("TextLabel")
    pill.Size = UDim2.new(0, 42, 0, 20)
    pill.Position = UDim2.new(1, -50, 0.5, -10)
    pill.BackgroundColor3 = Flags[key] and COLORS.green or Color3.fromRGB(55, 55, 72)
    pill.Text = Flags[key] and "ON" or "OFF"
    pill.Font = Enum.Font.GothamBold
    pill.TextSize = 11
    pill.TextColor3 = Color3.new(1, 1, 1)
    pill.Parent = row
    corner(pill, 10)

    row.MouseButton1Click:Connect(function()
        Flags[key] = not Flags[key]
        pill.Text = Flags[key] and "ON" or "OFF"
        pill.BackgroundColor3 = Flags[key] and COLORS.green or Color3.fromRGB(55, 55, 72)
    end)
    return row
end

local function addButton(page, text, cb)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -4, 0, 30)
    b.BackgroundColor3 = COLORS.row
    b.AutoButtonColor = false
    b.Text = text
    b.Font = Enum.Font.GothamMedium
    b.TextSize = 12
    b.TextColor3 = COLORS.text
    b.Parent = page.frame
    corner(b, 6)
    b.MouseButton1Click:Connect(cb)
    return b
end

local function addInput(page, text, key, numeric, width)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -4, 0, 30)
    row.BackgroundColor3 = COLORS.row
    row.BorderSizePixel = 0
    row.Parent = page.frame
    corner(row, 6)

    local lbl = Instance.new("TextLabel")
    lbl.BackgroundTransparency = 1
    lbl.Size = UDim2.new(1, -100, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.Text = text
    lbl.Font = Enum.Font.GothamMedium
    lbl.TextSize = 12
    lbl.TextColor3 = COLORS.text
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = row

    local w = width or 66
    local box = Instance.new("TextBox")
    box.Size = UDim2.new(0, w, 0, 22)
    box.Position = UDim2.new(1, -w - 8, 0.5, -11)
    box.BackgroundColor3 = COLORS.bg2
    box.BorderSizePixel = 0
    box.Text = tostring(Flags[key])
    box.TextColor3 = COLORS.text
    box.Font = Enum.Font.Gotham
    box.TextSize = 11
    box.ClearTextOnFocus = false
    box.Parent = row
    corner(box, 4)

    box.FocusLost:Connect(function()
        if numeric then
            local v = tonumber(box.Text)
            if v then
                Flags[key] = v
                box.Text = tostring(v)
            else
                box.Text = tostring(Flags[key])
            end
        else
            Flags[key] = box.Text
        end
    end)
    return box
end

local function addCycler(page, text, key, values)
    local row = Instance.new("TextButton")
    row.Size = UDim2.new(1, -4, 0, 30)
    row.BackgroundColor3 = COLORS.row
    row.AutoButtonColor = false
    row.Text = ""
    row.Parent = page.frame
    corner(row, 6)

    local lbl = Instance.new("TextLabel")
    lbl.BackgroundTransparency = 1
    lbl.Size = UDim2.new(1, -100, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.Text = text
    lbl.Font = Enum.Font.GothamMedium
    lbl.TextSize = 12
    lbl.TextColor3 = COLORS.text
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = row

    local idx = 1
    for i, v in ipairs(values) do
        if v == Flags[key] then idx = i end
    end

    local val = Instance.new("TextLabel")
    val.Size = UDim2.new(0, 90, 0, 20)
    val.Position = UDim2.new(1, -98, 0.5, -10)
    val.BackgroundColor3 = COLORS.bg2
    val.Text = tostring(values[idx])
    val.Font = Enum.Font.GothamBold
    val.TextSize = 11
    val.TextColor3 = COLORS.accent2
    val.Parent = row
    corner(val, 4)

    row.MouseButton1Click:Connect(function()
        idx = (idx % #values) + 1
        Flags[key] = values[idx]
        val.Text = tostring(values[idx])
    end)
    return row
end

-- toast
local notify
do
    local toastCount = 0
    notify = function(text)
        local f = Instance.new("Frame")
        f.Size = UDim2.new(0, 290, 0, 32)
        f.Position = UDim2.new(0.5, -145, 1, -60 - toastCount * 38)
        f.BackgroundColor3 = COLORS.bg2
        f.BorderSizePixel = 0
        f.Parent = GUI
        corner(f, 8)
        stroke(f, COLORS.accent, 1, 0.5)

        local l = Instance.new("TextLabel")
        l.BackgroundTransparency = 1
        l.Size = UDim2.new(1, -16, 1, 0)
        l.Position = UDim2.new(0, 8, 0, 0)
        l.Text = text
        l.Font = Enum.Font.GothamMedium
        l.TextSize = 12
        l.TextColor3 = COLORS.text
        l.TextXAlignment = Enum.TextXAlignment.Left
        l.TextTruncate = Enum.TextTruncate.AtEnd
        l.Parent = f

        toastCount += 1
        task.delay(3, function()
            toastCount = math.max(0, toastCount - 1)
            if f then f:Destroy() end
        end)
    end
end

-- ================================================================
--  SCANNERS
-- ================================================================

local function parseEnemyName(n)
    local base, lvl = n:match("^(.-)%s*%[Lv%.%s*(%d+)%]$")
    if not base then
        return n, 0
    end
    return base, tonumber(lvl) or 0
end

local function getEnemies()
    local out = {}
    local folders = {}
    local f1 = workspace:FindFirstChild("Enemies")
    if f1 then folders[#folders + 1] = f1 end
    local f2 = workspace:FindFirstChild("Enemy")
    if f2 then folders[#folders + 1] = f2 end

    for _, folder in ipairs(folders) do
        for _, m in ipairs(folder:GetChildren()) do
            if m:IsA("Model") then
                local h = m:FindFirstChildOfClass("Humanoid")
                local r = m:FindFirstChild("HumanoidRootPart")
                    or m:FindFirstChild("UpperTorso")
                    or m:FindFirstChild("Torso")
                if h and r and h.Health > 0 then
                    local base, lvl = parseEnemyName(m.Name)
                    out[#out + 1] = {
                        model = m,
                        root  = r,
                        hum   = h,
                        base  = base,
                        level = lvl,
                    }
                end
            end
        end
    end
    return out
end

local function getFruits()
    local out = {}
    local folder = workspace:FindFirstChild("Fruits")
    if not folder then return out end
    for _, m in ipairs(folder:GetChildren()) do
        local pos
        if m:IsA("BasePart") then
            pos = m.Position
        elseif m:IsA("Model") then
            local p = m:FindFirstChild("Handle") or m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart")
            if p then pos = p.Position end
        end
        if pos then
            out[#out + 1] = {model = m, name = m.Name, pos = pos}
        end
    end
    return out
end

local function getChests()
    local out, seen = {}, {}
    local function add(m)
        if seen[m] then return end
        seen[m] = true
        local pos
        if m:IsA("BasePart") then
            pos = m.Position
        else
            local p = m:FindFirstChild("Handle") or m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart")
            if p then pos = p.Position end
        end
        if pos then
            out[#out + 1] = {model = m, pos = pos}
        end
    end

    local folder = workspace:FindFirstChild("Chests")
    if folder then
        for _, m in ipairs(folder:GetChildren()) do add(m) end
        return out
    end
    for _, m in ipairs(workspace:GetChildren()) do
        if m:IsA("Model") and m.Name:lower():find("chest") then add(m) end
    end
    return out
end

local function getQuestText()
    local pg = LocalPlayer:FindFirstChild("PlayerGui")
    if not pg then return nil end
    local quest = pg:FindFirstChild("Quest", true)
    if not quest then return nil end
    if quest:IsA("GuiObject") and not quest.Visible then return nil end
    local parts = {}
    for _, d in ipairs(quest:GetDescendants()) do
        if d:IsA("TextLabel") and d.Visible and d.Text ~= "" then
            parts[#parts + 1] = d.Text
        end
    end
    local s = table.concat(parts, " ")
    if s == "" then return nil end
    return s
end

local function findValue(name)
    local function search(container)
        for _, v in ipairs(container:GetChildren()) do
            if v:IsA("ValueBase") and v.Name:lower() == name:lower() then
                return v.Value
            end
        end
        return nil
    end
    local d = LocalPlayer:FindFirstChild("Data")
    if d then
        local v = search(d)
        if v then return v end
    end
    local l = LocalPlayer:FindFirstChild("leaderstats")
    if l then
        local v = search(l)
        if v then return v end
    end
    return search(LocalPlayer)
end

-- ================================================================
--  ACTIONS
-- ================================================================

local function tpPos(v)
    local r = hrp()
    if r then r.CFrame = CFrame.new(v) end
end

local function tpCF(cf)
    local r = hrp()
    if r then r.CFrame = cf end
end

local function touch(part)
    local r = hrp()
    if not part or not r then return end
    if firetouchinterest then
        pcall(firetouchinterest, part, r, 0)
        task.wait(0.05)
        pcall(firetouchinterest, part, r, 1)
    end
end

local function attack()
    local c = char()
    if not c then return end
    local tool = c:FindFirstChildOfClass("Tool")
    if not tool then return end
    pcall(function() tool:Activate() end)
    local cam = workspace.CurrentCamera
    if cam and VirtualUser then
        pcall(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton1(Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2))
        end)
    end
end

local function ensureTool()
    local c = char()
    if not c then return end
    if c:FindFirstChildOfClass("Tool") then return end
    local bp = LocalPlayer:FindFirstChild("Backpack")
    if not bp then return end
    local tools = {}
    for _, t in ipairs(bp:GetChildren()) do
        if t:IsA("Tool") then tools[#tools + 1] = t end
    end
    if #tools > 0 then
        local h = hum()
        if h then pcall(function() h:EquipTool(tools[1]) end) end
    end
end

local function matchTarget()
    local enemies = getEnemies()
    if #enemies == 0 then return nil end

    local wanted = Flags.FarmEnemy or ""

    if Flags.AutoQuest then
        local qt = getQuestText()
        if qt then
            local lower = qt:lower()
            local bestBase
            for _, e in ipairs(enemies) do
                local b = e.base:lower()
                if #b >= 3 and lower:find(b, 1, true) then
                    if not bestBase or #b > #bestBase then bestBase = b end
                end
            end
            if bestBase then wanted = bestBase end
        end
    end

    local wl = wanted:lower()
    local r = hrp()
    local best, bestD = nil, math.huge

    for _, e in ipairs(enemies) do
        if wl == "" or e.base:lower():find(wl, 1, true) then
            local d = r and (e.root.Position - r.Position).Magnitude or 0
            if d < bestD then
                best, bestD = e, d
            end
        end
    end

    if best then return best end
    if wl == "" then
        -- no filter: nearest enemy
        for _, e in ipairs(enemies) do
            local d = r and (e.root.Position - r.Position).Magnitude or 0
            if d < bestD then best, bestD = e, d end
        end
    end
    return best
end

local lastClaim = 0
local function tryClaim()
    if os.clock() - lastClaim < 3 then return end
    lastClaim = os.clock()
    if CommF then
        pcall(function() CommF:InvokeServer("ClaimQuestReward") end)
    end
end

local function sendRemote(cmdText)
    if not CommF then
        notify("⚠️ CommF_ remote not found")
        return
    end
    local args = {}
    for part in cmdText:gmatch("[^,]+") do
        part = part:match("^%s*(.-)%s*$")
        local num = tonumber(part)
        if num then
            args[#args + 1] = num
        else
            args[#args + 1] = part
        end
    end
    if #args == 0 then return end
    local ok, res = pcall(function()
        return CommF:InvokeServer(table.unpack(args))
    end)
    if ok then
        notify("✅ " .. tostring(res))
    else
        notify("❌ remote error")
    end
end

local function hopServer()
    local placeId = game.PlaceId
    local url = ("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100"):format(placeId)
    local ok, res = pcall(function() return game:HttpGet(url) end)
    if not ok or type(res) ~= "string" then
        notify("❌ Can't fetch servers")
        return
    end
    local ok2, data = pcall(function() return HttpService:JSONDecode(res) end)
    if not ok2 or type(data) ~= "table" or type(data.data) ~= "table" then
        notify("❌ Bad server list")
        return
    end
    for _, s in ipairs(data.data) do
        if s.id and s.id ~= game.JobId and (s.playing or 0) < (s.maxPlayers or 0) then
            notify("🔄 Hopping...")
            pcall(function()
                TeleportService:TeleportToPlaceInstance(placeId, s.id, LocalPlayer)
            end)
            return
        end
    end
    notify("❌ No free server found")
end

-- ================================================================
--  V2 HELPERS  (bosses / islands / raid / haki / skills)
-- ================================================================

local VIM = game:GetService("VirtualInputManager")

local function fruitRarity(name)
    local clean = tostring(name or ""):match("^%s*(.-)%s*$")
    local base = (clean:gsub("%s*Fruit$", ""))
    base = base:match("^%s*(.-)%s*$")
    local rar = FRUIT_RARITY[base] or "Common"
    return rar, RARITY_COLOR[rar] or RARITY_COLOR.Common
end

local function rarityRank(name)
    local rar = fruitRarity(name)
    if rar == "Mythical" then return 5 end
    if rar == "Legendary" then return 4 end
    if rar == "Rare" then return 3 end
    if rar == "Uncommon" then return 2 end
    return 1
end

local function isBossName(base)
    base = tostring(base or ""):lower()
    for _, b in ipairs(BOSS_LIST) do
        if base:find(b:lower(), 1, true) then return true end
    end
    return false
end

local function getBossTarget()
    local enemies = getEnemies()
    if #enemies == 0 then return nil end
    local kw
    if Flags.AutoSeaBeast then
        kw = "sea beast"
    else
        kw = tostring(Flags.BossKeyword or ""):lower()
    end
    local r = hrp()
    local rp = r and r.Position or Vector3.new()
    local best, bd = nil, math.huge
    for _, e in ipairs(enemies) do
        local match
        if kw ~= "" then
            match = e.base:lower():find(kw, 1, true) ~= nil
        else
            match = isBossName(e.base) or (tonumber(e.level) or 0) >= 900
        end
        if match then
            local d = (e.root.Position - rp).Magnitude
            if d < bd then best, bd = e, d end
        end
    end
    return best
end

-- scan workspace (limited depth) for a model/part whose name contains keyword
local function findInWorkspace(keyword, maxDepth)
    keyword = tostring(keyword or ""):lower()
    if keyword == "" then return nil end
    maxDepth = maxDepth or 4
    local found

    local function getPos(inst)
        if inst:IsA("BasePart") then return inst.Position end
        local pp = inst.PrimaryPart
        if pp then return pp.Position end
        local h = inst:FindFirstChild("HumanoidRootPart")
        if h and h:IsA("BasePart") then return h.Position end
        local h2 = inst:FindFirstChild("Handle")
        if h2 and h2:IsA("BasePart") then return h2.Position end
        local any = inst:FindFirstChildWhichIsA("BasePart")
        return any and any.Position or nil
    end

    local function scan(parent, depth)
        if found or depth > maxDepth then return end
        for _, c in ipairs(parent:GetChildren()) do
            if c.Name:lower():find(keyword, 1, true)
                and (c:IsA("Model") or c:IsA("BasePart")) then
                local p = getPos(c)
                if p then found = p; return end
            end
            if not c:IsA("Player") then
                scan(c, depth + 1)
            end
            if found then return end
        end
    end

    scan(workspace, 0)
    return found
end

local function inRaid()
    if workspace:FindFirstChild("Raid") then return true end
    local pg = LocalPlayer:FindFirstChild("PlayerGui")
    if pg and pg:FindFirstChild("Raid", true) then return true end
    return false
end

local function startRaid(tier)
    if not CommF then return false end
    local ok = pcall(function() CommF:InvokeServer("Raids", tier) end)
    return ok
end

local function chooseRaidFruit(name)
    if not CommF or not name or name == "" then return end
    pcall(function() CommF:InvokeServer("Raids", "ChooseFruit", name) end)
end

local function redeemCode(code)
    if not CommF or not code or code == "" then return end
    pcall(function() CommF:InvokeServer("Redeem", code) end)
end

local function tapKey(key)
    if not VIM then return end
    pcall(function()
        VIM:SendKeyEvent(true, key, false, game)
        task.wait(0.05)
        VIM:SendKeyEvent(false, key, false, game)
    end)
end

-- ================================================================
--  UI PAGES
-- ================================================================

local farmPage   = addPage("Farm", "🌾")
local travelPage = addPage("Travel", "🚀")
local espPage    = addPage("ESP", "👁")
local combatPage = addPage("Combat", "⚔")
local raidPage   = addPage("Raid", "🌊")
local bossPage   = addPage("Boss", "👑")
local extraPage  = addPage("Extras", "🛠")

-- ---------- FARM ----------
addHeader(farmPage, "AUTO FARM")
addToggle(farmPage, "Auto Farm (attack + teleport)", "AutoFarm")
addToggle(farmPage, "Auto Quest (read quest + claim)", "AutoQuest")
addToggle(farmPage, "Auto Equip weapon", "AutoEquip")
addInput(farmPage, "Attack Delay (sec)", "AttackDelay", true)
addInput(farmPage, "Target enemy (empty = auto)", "FarmEnemy", false, 110)

addHeader(farmPage, "AUTO COLLECT")
addToggle(farmPage, "Auto Chest", "AutoChest")
addToggle(farmPage, "Auto Fruit (pick up nearest)", "AutoFruit")
addToggle(farmPage, "Fruit Sniper (rarest first + alert)", "FruitSniper")

addHeader(farmPage, "STATUS")
addButton(farmPage, "🔎 Show quest text", function()
    local t = getQuestText()
    notify(t and ("📜 " .. t:sub(1, 60)) or "📜 No active quest")
end)

-- ---------- TRAVEL ----------
addHeader(travelPage, "ENEMIES  →  click to TP + target")

local enemyListHolder = Instance.new("Frame")
enemyListHolder.Size = UDim2.new(1, -4, 0, 0)
enemyListHolder.AutomaticSize = Enum.AutomaticSize.Y
enemyListHolder.BackgroundTransparency = 1
enemyListHolder.Parent = travelPage.frame
local enemyListLayout = Instance.new("UIListLayout")
enemyListLayout.Padding = UDim.new(0, 4)
enemyListLayout.Parent = enemyListHolder

local function buildList(container, items, onPick)
    for _, c in ipairs(container:GetChildren()) do
        if c:IsA("TextButton") then c:Destroy() end
    end
    for _, it in ipairs(items) do
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(1, 0, 0, 26)
        b.BackgroundColor3 = COLORS.row
        b.AutoButtonColor = false
        b.Text = it.text
        b.Font = Enum.Font.Gotham
        b.TextSize = 12
        b.TextColor3 = COLORS.text
        b.Parent = container
        corner(b, 5)
        b.MouseButton1Click:Connect(function() onPick(it) end)
    end
end

local function refreshEnemyList()
    local seen, items = {}, {}
    for _, e in ipairs(getEnemies()) do
        if not seen[e.base] then
            seen[e.base] = true
            items[#items + 1] = {
                text = string.format("%s  [Lv. %d]", e.base, e.level),
                base = e.base,
            }
        end
    end
    table.sort(items, function(a, b) return a.text < b.text end)
    buildList(enemyListHolder, items, function(it)
        Flags.FarmEnemy = it.base
        notify("🎯 Target: " .. it.base)
        for _, e in ipairs(getEnemies()) do
            if e.base == it.base then
                tpPos(e.root.Position + Vector3.new(0, 3, 4))
                break
            end
        end
    end)
end

addButton(travelPage, "🔄 Refresh enemy list", function()
    refreshEnemyList()
    notify("🔄 List refreshed")
end)

addHeader(travelPage, "PLAYERS")

local playerListHolder = Instance.new("Frame")
playerListHolder.Size = UDim2.new(1, -4, 0, 0)
playerListHolder.AutomaticSize = Enum.AutomaticSize.Y
playerListHolder.BackgroundTransparency = 1
playerListHolder.Parent = travelPage.frame
local playerListLayout = Instance.new("UIListLayout")
playerListLayout.Padding = UDim.new(0, 4)
playerListLayout.Parent = playerListHolder

local function refreshPlayerList()
    local items = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then
            items[#items + 1] = {text = p.Name, player = p}
        end
    end
    table.sort(items, function(a, b) return a.text < b.text end)
    buildList(playerListHolder, items, function(it)
        local c = it.player.Character
        local r = c and c:FindFirstChild("HumanoidRootPart")
        if r then
            tpPos(r.Position + Vector3.new(0, 3, 0))
            notify("🚀 TP → " .. it.text)
        else
            notify("❌ Player not loaded")
        end
    end)
end

addButton(travelPage, "🔄 Refresh players", function()
    refreshPlayerList()
    notify("🔄 Players refreshed")
end)

addHeader(travelPage, "NPCS")

local npcListHolder = Instance.new("Frame")
npcListHolder.Size = UDim2.new(1, -4, 0, 0)
npcListHolder.AutomaticSize = Enum.AutomaticSize.Y
npcListHolder.BackgroundTransparency = 1
npcListHolder.Parent = travelPage.frame
local npcListLayout = Instance.new("UIListLayout")
npcListLayout.Padding = UDim.new(0, 4)
npcListLayout.Parent = npcListHolder

local function refreshNpcList()
    local items = {}
    local folder = workspace:FindFirstChild("NPCs")
    if folder then
        for _, m in ipairs(folder:GetChildren()) do
            local r = m:FindFirstChild("HumanoidRootPart")
                or m:FindFirstChild("UpperTorso")
                or m:FindFirstChild("Torso")
            if r then
                items[#items + 1] = {text = m.Name, pos = r.Position}
            end
        end
    end
    table.sort(items, function(a, b) return a.text < b.text end)
    buildList(npcListHolder, items, function(it)
        tpPos(it.pos + Vector3.new(0, 3, 4))
        notify("🚀 TP → " .. it.text)
    end)
end

addButton(travelPage, "🔄 Refresh NPCs", function()
    refreshNpcList()
    notify("🔄 NPCs refreshed")
end)

addHeader(travelPage, "SERVER")
addButton(travelPage, "♻️ Rejoin server", function()
    notify("♻️ Rejoining...")
    pcall(function() TeleportService:Teleport(game.PlaceId, LocalPlayer) end)
end)
addButton(travelPage, "🌐 Hop to another server (low players)", hopServer)
addButton(travelPage, "🏝️ Teleport to spawn", function()
    local sp = workspace:FindFirstChildOfClass("SpawnLocation")
    if sp then
        tpPos(sp.Position + Vector3.new(0, 3, 0))
        notify("🏝️ Teleported to spawn")
    else
        notify("❌ Spawn not found")
    end
end)

-- ---------- ESP ----------
addHeader(espPage, "ESP (needs Drawing support)")
addToggle(espPage, "Enemy ESP", "EspEnemies")
addToggle(espPage, "Fruit ESP (rarity colored)", "EspFruits")
addToggle(espPage, "Chest ESP", "EspChests")
addToggle(espPage, "Player ESP", "EspPlayers")
addToggle(espPage, "Tracers (line to target)", "EspTracers")

-- ---------- COMBAT ----------
addHeader(combatPage, "KILL AURA")
addToggle(combatPage, "Kill Aura (attack everything nearby)", "KillAura")
addInput(combatPage, "Aura Range (studs)", "AuraRange", true)

addHeader(combatPage, "AIMBOT / AUTO SKILL")
addToggle(combatPage, "Aimbot (enemies + fruits)", "Aimbot")
addInput(combatPage, "Aimbot FOV (px)", "AimbotFov", true)
addToggle(combatPage, "Auto Skill (Z X C V combo)", "AutoSkill")

addHeader(combatPage, "TIPS")
addButton(combatPage, "ℹ️ Equip first tool", function()
    ensureTool()
    notify("🗡️ Tool equipped")
end)

-- ---------- EXTRAS ----------
addHeader(extraPage, "MOVEMENT")
addToggle(extraPage, "Speed", "SpeedOn")
addInput(extraPage, "Walk Speed", "WalkSpeed", true)
addToggle(extraPage, "Jump Power", "JumpOn")
addInput(extraPage, "Jump Power", "JumpPower", true)
addToggle(extraPage, "Infinite Jump", "InfJump")
addToggle(extraPage, "Noclip", "Noclip")
addToggle(extraPage, "Fly (WASD + Space / Shift)", "Fly")
addInput(extraPage, "Fly Speed", "FlySpeed", true)

addHeader(extraPage, "MISC")
addToggle(extraPage, "Anti AFK", "AntiAfk")
addToggle(extraPage, "Auto Stats", "AutoStats")
addCycler(extraPage, "Stat Type", "StatType", STAT_TYPES)

addHeader(extraPage, "REMOTE (CommF_)")
Flags.TempRemote = ""
local remoteBox = addInput(extraPage, "Command,arg,arg", "TempRemote", false, 120)
remoteBox.Text = ""
addButton(extraPage, "📤 Send remote", function()
    sendRemote(tostring(remoteBox.Text))
end)
addButton(extraPage, "🔥 Buso (Haki)", function()
    if CommF then pcall(function() CommF:InvokeServer("Buso") end) end
    notify("🔥 Buso sent")
end)
addButton(extraPage, "💨 Geppo", function()
    if CommF then pcall(function() CommF:InvokeServer("BuyHaki", "Geppo") end) end
    notify("💨 Geppo sent")
end)

addHeader(extraPage, "CONFIG")
addButton(extraPage, "💾 Save config", function()
    if writefile then
        local data = {}
        for k, v in pairs(Flags) do
            if type(v) == "boolean" or type(v) == "number" or type(v) == "string" then
                data[k] = v
            end
        end
        pcall(function()
            writefile("BFLegend_Config.json", HttpService:JSONEncode(data))
        end)
        notify("💾 Saved")
    else
        notify("❌ writefile not supported")
    end
end)
addButton(extraPage, "📂 Load config", function()
    if isfile and readfile and isfile("BFLegend_Config.json") then
        local ok, data = pcall(function()
            return HttpService:JSONDecode(readfile("BFLegend_Config.json"))
        end)
        if ok and type(data) == "table" then
            for k, v in pairs(data) do
                if Flags[k] ~= nil then Flags[k] = v end
            end
            notify("📂 Loaded (reopen UI to see)")
        else
            notify("❌ Bad config file")
        end
    else
        notify("❌ No config file")
    end
end)

-- ---------- RAID ----------
addHeader(raidPage, "AUTO RAID")
addToggle(raidPage, "Auto Raid (start + farm + repeat)", "AutoRaid")
addCycler(raidPage, "Raid Tier", "RaidTier", RAID_TIERS)
addToggle(raidPage, "Auto Choose Raid Fruit", "AutoChooseFruit")
addInput(raidPage, "Raid fruit (e.g. Dough)", "AutoRaidFruit", false, 110)
addToggle(raidPage, "Auto Awaken (tries remote)", "AutoAwaken")

addHeader(raidPage, "MANUAL")
addButton(raidPage, "🌊 Start Normal Raid", function()
    startRaid("Normal")
    notify("🌊 Raid remote sent (Normal)")
end)
addButton(raidPage, "🌊 Start Expert Raid", function()
    startRaid("Expert")
    notify("🌊 Raid remote sent (Expert)")
end)
addButton(raidPage, "🌊 Start Special Raid", function()
    startRaid("Special")
    notify("🌊 Raid remote sent (Special)")
end)

addHeader(raidPage, "INFO")
addButton(raidPage, "📡 Raid status", function()
    notify(inRaid() and "🌊 Inside a raid" or "🌊 Not in a raid")
end)
addButton(raidPage, "🏆 Claim quest reward", tryClaim)

-- ---------- BOSS ----------
addHeader(bossPage, "AUTO BOSS FARM")
addToggle(bossPage, "Auto Boss Farm (nearest boss)", "AutoBoss")
addInput(bossPage, "Boss name filter (empty = any)", "BossKeyword", false, 110)
addToggle(bossPage, "Auto Sea Beast", "AutoSeaBeast")
addToggle(bossPage, "Auto Fish (cast rod)", "AutoFish")
addToggle(bossPage, "Auto Race Trial", "AutoTrial")
addButton(bossPage, "🦑 Target Cursed Captain", function()
    Flags.BossKeyword = "Cursed Captain"
    Flags.AutoBoss = true
    notify("🦑 Boss filter → Cursed Captain")
end)
addButton(bossPage, "💀 Target Dough King", function()
    Flags.BossKeyword = "Dough King"
    Flags.AutoBoss = true
    notify("💀 Boss filter → Dough King")
end)

addHeader(bossPage, "ISLAND FARM (TP + kill + chests)")
addButton(bossPage, "🏰 Castle on the Sea", function()
    Flags.IslandFarm = "Castle"
    notify("🏰 Island farm → Castle on the Sea")
end)
addButton(bossPage, "🚢 Cursed Ship", function()
    Flags.IslandFarm = "Cursed Ship"
    notify("🚢 Island farm → Cursed Ship")
end)
addButton(bossPage, "👻 Haunted Castle", function()
    Flags.IslandFarm = "Haunted Castle"
    notify("👻 Island farm → Haunted Castle")
end)
addButton(bossPage, "🏭 Factory", function()
    Flags.IslandFarm = "Factory"
    notify("🏭 Island farm → Factory")
end)
addButton(bossPage, "🚫 Stop island farm", function()
    Flags.IslandFarm = ""
    notify("🚫 Island farm stopped")
end)

addHeader(bossPage, "INFO")
addButton(bossPage, "🔄 Scan bosses nearby", function()
    local seen, names = {}, {}
    for _, e in ipairs(getEnemies()) do
        if (isBossName(e.base) or (tonumber(e.level) or 0) >= 900) and not seen[e.base] then
            seen[e.base] = true
            names[#names + 1] = e.base
        end
    end
    table.sort(names)
    if #names > 0 then
        notify("👑 " .. table.concat(names, ", "):sub(1, 54))
    else
        notify("👑 No boss in current zone")
    end
end)

-- ---------- EXTRAS (v2 additions) ----------
addHeader(extraPage, "HAKI / FRUITS / CODES")
addToggle(extraPage, "Auto Haki (Buso train + Geppo + Ken)", "AutoHaki")
addButton(extraPage, "🥊 Buy / Train Superhuman", function()
    if CommF then pcall(function() CommF:InvokeServer("BuySuperhuman") end) end
    notify("🥊 Superhuman remote sent")
end)
addButton(extraPage, "👑 Buy / Train Godhuman", function()
    if CommF then pcall(function() CommF:InvokeServer("BuyGodhuman") end) end
    notify("👑 Godhuman remote sent")
end)
addInput(extraPage, "Codes (comma separated)", "RedeemCodes", false, 120)
addButton(extraPage, "🎁 Redeem codes", function()
    local raw = tostring(Flags.RedeemCodes or "")
    local n = 0
    for code in raw:gmatch("[^,;]+") do
        code = code:match("^%s*(.-)%s*$")
        if code ~= "" then
            redeemCode(code)
            n += 1
            task.wait(0.6)
        end
    end
    notify("🎁 Sent " .. n .. " code(s)")
end)
addInput(extraPage, "Buy item name", "BuyItem", false, 110)
addButton(extraPage, "🛒 Buy Fruit (tries)", function()
    if CommF then pcall(function() CommF:InvokeServer("BuyFruit", Flags.BuyItem) end) end
    notify("🛒 Fruit buy sent")
end)
addButton(extraPage, "🗡️ Buy Sword (tries)", function()
    if CommF then pcall(function() CommF:InvokeServer("BuySword", Flags.BuyItem) end) end
    notify("🗡️ Sword buy sent")
end)

addHeader(extraPage, "ANTI-BAN")
addToggle(extraPage, "Random delay (anti-ban jitter)", "AntiBan")
addToggle(extraPage, "Anti Kick (block local kick)", "AntiKick")

-- ================================================================
--  LOOPS
-- ================================================================

local function alive()
    return getgenv().BFLegendGen == GEN
end

-- ---- AUTO FARM ----
task.spawn(function()
    while alive() do
        local delay = math.max(0.05, tonumber(Flags.AttackDelay) or 0.12)
        if Flags.AntiBan then delay = delay * (0.7 + math.random() * 0.8) end
        task.wait(delay)
        if Flags.AutoFarm and char() then
            if Flags.AutoEquip then ensureTool() end
            local target = matchTarget()
            if target then
                local r = hrp()
                if r then
                    r.CFrame = target.root.CFrame * CFrame.new(0, 0, 4)
                end
                attack()
            else
                tryClaim()
            end
        end
    end
end)

-- ---- KILL AURA ----
task.spawn(function()
    while alive() do
        local delay = math.max(0.05, tonumber(Flags.AttackDelay) or 0.12)
        if Flags.AntiBan then delay = delay * (0.7 + math.random() * 0.8) end
        task.wait(delay)
        if Flags.KillAura and char() then
            local r = hrp()
            if r then
                local hit = 0
                for _, e in ipairs(getEnemies()) do
                    if (e.root.Position - r.Position).Magnitude <= (tonumber(Flags.AuraRange) or 70) then
                        r.CFrame = e.root.CFrame * CFrame.new(0, 0, 4)
                        attack()
                        hit += 1
                        if hit >= 3 then break end
                    end
                end
            end
        end
    end
end)

-- ---- AUTO CHEST ----
task.spawn(function()
    while alive() do
        task.wait(0.45)
        if Flags.AutoChest then
            local chests = getChests()
            if #chests > 0 then
                local r = hrp()
                if r then
                    local best, bd = nil, math.huge
                    for _, c in ipairs(chests) do
                        local d = (c.pos - r.Position).Magnitude
                        if d < bd then best, bd = c, d end
                    end
                    if best then
                        r.CFrame = CFrame.new(best.pos + Vector3.new(0, 3, 0))
                        local part = best.model
                        if part:IsA("Model") then
                            part = part:FindFirstChild("Handle")
                                or part.PrimaryPart
                                or part:FindFirstChildWhichIsA("BasePart")
                        end
                        touch(part)
                    end
                end
            end
        end
    end
end)

-- ---- AUTO FRUIT (+ fruit alert) ----
task.spawn(function()
    local known = {}
    local firstScan = true
    while alive() do
        task.wait(0.4)
        local fruits = getFruits()
        local now = {}
        for _, f in ipairs(fruits) do now[f.model] = true end
        for m in pairs(known) do
            if not now[m] then known[m] = nil end
        end
        for _, f in ipairs(fruits) do
            if not known[f.model] then
                known[f.model] = true
                if not firstScan then
                    local rar = fruitRarity(f.name)
                    notify("🍎 " .. f.name .. "  [" .. rar .. "]")
                end
            end
        end
        firstScan = false

        if (Flags.AutoFruit or Flags.FruitSniper) and #fruits > 0 then
            local r = hrp()
            if r then
                local best, bestScore = nil, -math.huge
                for _, f in ipairs(fruits) do
                    local d = (f.pos - r.Position).Magnitude
                    local score
                    if Flags.FruitSniper then
                        score = rarityRank(f.name) * 100000 - d
                    else
                        score = -d
                    end
                    if score > bestScore then best, bestScore = f, score end
                end
                if best then
                    r.CFrame = CFrame.new(best.pos)
                    local part = best.model
                    if part:IsA("Model") then
                        part = part:FindFirstChild("Handle")
                            or part.PrimaryPart
                            or part:FindFirstChildWhichIsA("BasePart")
                    end
                    touch(part)
                end
            end
        end
    end
end)

-- ---- MOVEMENT ----
RunService.Heartbeat:Connect(function(dt)
    if not alive() then return end
    local c = char()
    if not c then return end
    local h = hum()
    local r = hrp()

    if h and Flags.SpeedOn then
        local ws = tonumber(Flags.WalkSpeed) or 60
        if h.WalkSpeed ~= ws then h.WalkSpeed = ws end
    end

    if h and Flags.JumpOn then
        local jp = tonumber(Flags.JumpPower) or 120
        pcall(function()
            h.UseJumpPower = true
            h.JumpPower = jp
        end)
    end

    if Flags.Noclip then
        for _, p in ipairs(c:GetDescendants()) do
            if p:IsA("BasePart") and p.CanCollide then
                p.CanCollide = false
            end
        end
    end

    if Flags.Fly and r then
        local cam = workspace.CurrentCamera
        if cam then
            local move = Vector3.new(0, 0, 0)
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then move += cam.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then move -= cam.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then move -= cam.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then move += cam.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then move += Vector3.new(0, 1, 0) end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then move -= Vector3.new(0, 1, 0) end
            if move.Magnitude > 0 then
                local sp = tonumber(Flags.FlySpeed) or 110
                r.CFrame = r.CFrame + move.Unit * sp * dt
            end
        end
        r.Velocity = Vector3.new(0, 0, 0)
    end
end)

-- ---- INFINITE JUMP ----
UserInputService.JumpRequest:Connect(function()
    if Flags.InfJump then
        local h = hum()
        if h then
            pcall(function() h:ChangeState(Enum.HumanoidStateType.Jumping) end)
        end
    end
end)

-- ---- ANTI AFK ----
LocalPlayer.Idled:Connect(function()
    if Flags.AntiAfk then
        pcall(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new(0, 0))
        end)
    end
end)

-- ---- AUTO STATS ----
task.spawn(function()
    while alive() do
        task.wait(1)
        if Flags.AutoStats and CommF then
            local pts = tonumber(findValue("Points")) or 1
            local n = math.clamp(pts, 0, 50)
            if n == 0 then n = 1 end
            for _ = 1, n do
                pcall(function()
                    CommF:InvokeServer("AddPoint", Flags.StatType, 1)
                end)
            end
        end
    end
end)

-- ================================================================
--  V2 LOOPS  (raid / boss / trial / haki / island / aimbot / skills)
-- ================================================================

-- ---- AUTO RAID ----
task.spawn(function()
    while alive() do
        task.wait(2)
        if Flags.AutoRaid then
            if inRaid() then
                if Flags.AutoChooseFruit and (Flags.AutoRaidFruit or "") ~= "" then
                    chooseRaidFruit(Flags.AutoRaidFruit)
                end
                if Flags.AutoAwaken then
                    if CommF then pcall(function() CommF:InvokeServer("Awaken") end) end
                end
            else
                startRaid(tostring(Flags.RaidTier or "Normal"))
                task.wait(4)
            end
        end
    end
end)

-- ---- AUTO BOSS / SEA BEAST ----
task.spawn(function()
    while alive() do
        local delay = math.max(0.05, tonumber(Flags.AttackDelay) or 0.12)
        if Flags.AntiBan then delay = delay * (0.7 + math.random() * 0.8) end
        task.wait(delay)
        if (Flags.AutoBoss or Flags.AutoSeaBeast) and char() then
            if Flags.AutoEquip then ensureTool() end
            local t = getBossTarget()
            if t then
                local r = hrp()
                if r then r.CFrame = t.root.CFrame * CFrame.new(0, 0, 4) end
                attack()
            end
        end
    end
end)

-- ---- AUTO RACE TRIAL ----
task.spawn(function()
    local lastFind = 0
    local trialPos
    while alive() do
        task.wait(0.35)
        if Flags.AutoTrial and char() then
            local target
            for _, e in ipairs(getEnemies()) do
                local b = e.base:lower()
                if b:find("trial", 1, true) or b:find("race", 1, true) then
                    target = e
                    break
                end
            end
            if target then
                if Flags.AutoEquip then ensureTool() end
                local r = hrp()
                if r then r.CFrame = target.root.CFrame * CFrame.new(0, 0, 4) end
                attack()
            else
                if os.clock() - lastFind > 3 then
                    lastFind = os.clock()
                    trialPos = findInWorkspace("Trial", 3)
                end
                if trialPos then
                    local r = hrp()
                    if r then r.CFrame = CFrame.new(trialPos + Vector3.new(0, 4, 0)) end
                end
            end
        end
    end
end)

-- ---- AUTO HAKI ----
task.spawn(function()
    local lastBuso, lastBuy = 0, 0
    while alive() do
        task.wait(0.5)
        if Flags.AutoHaki and CommF then
            if os.clock() - lastBuy > 20 then
                lastBuy = os.clock()
                pcall(function() CommF:InvokeServer("BuyHaki", "Geppo") end)
                pcall(function() CommF:InvokeServer("KenTalk", "Buy") end)
            end
            if os.clock() - lastBuso > 8 then
                lastBuso = os.clock()
                pcall(function() CommF:InvokeServer("Buso") end)
            end
        end
    end
end)

-- ---- AUTO FISH ----
task.spawn(function()
    while alive() do
        task.wait(2)
        if Flags.AutoFish then
            local c = char()
            if c then
                local tool = c:FindFirstChildOfClass("Tool")
                if not (tool and tool.Name:lower():find("rod", 1, true)) then
                    tool = nil
                    local bp = LocalPlayer:FindFirstChild("Backpack")
                    if bp then
                        for _, t in ipairs(bp:GetChildren()) do
                            if t:IsA("Tool") and t.Name:lower():find("rod", 1, true) then
                                local h = hum()
                                if h then pcall(function() h:EquipTool(t) end) end
                                tool = t
                                break
                            end
                        end
                    end
                end
                if tool and tool.Name:lower():find("rod", 1, true) then
                    pcall(function() tool:Activate() end)
                end
            end
        end
    end
end)

-- ---- ISLAND FARM (Castle / Cursed Ship / Haunted Castle / Factory) ----
task.spawn(function()
    local lastFind = 0
    local islandPos
    while alive() do
        task.wait(0.5)
        local kw = tostring(Flags.IslandFarm or "")
        if kw ~= "" then
            if os.clock() - lastFind > 4 then
                lastFind = os.clock()
                islandPos = findInWorkspace(kw, 4)
            end
            if islandPos then
                local r = hrp()
                if r and (r.Position - islandPos).Magnitude > 30 then
                    r.CFrame = CFrame.new(islandPos + Vector3.new(0, 6, 0))
                end
                if Flags.AutoEquip then ensureTool() end
                local t = matchTarget()
                if t then
                    if r then r.CFrame = t.root.CFrame * CFrame.new(0, 0, 4) end
                    attack()
                end
            end
        end
    end
end)

-- ---- AIMBOT (enemies + fruits) ----
task.spawn(function()
    while alive() do
        task.wait(0.05)
        if Flags.Aimbot then
            local cam = workspace.CurrentCamera
            local r = hrp()
            if cam and r then
                local fov = tonumber(Flags.AimbotFov) or 160
                local vp = cam.ViewportSize
                local center = Vector2.new(vp.X / 2, vp.Y / 2)
                local bestPos, bestScore = nil, math.huge
                for _, e in ipairs(getEnemies()) do
                    local sp, on = cam:WorldToViewportPoint(e.root.Position)
                    if on and sp.Z > 0 then
                        local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
                        if d <= fov and d < bestScore then
                            bestScore, bestPos = d, e.root.Position
                        end
                    end
                end
                if not bestPos then
                    for _, f in ipairs(getFruits()) do
                        local sp, on = cam:WorldToViewportPoint(f.pos)
                        if on and sp.Z > 0 then
                            local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
                            if d <= fov and d < bestScore then
                                bestScore, bestPos = d, f.pos
                            end
                        end
                    end
                end
                if bestPos then
                    cam.CFrame = CFrame.lookAt(cam.CFrame.Position, bestPos)
                end
            end
        end
    end
end)

-- ---- AUTO SKILL (Z X C V combo) ----
task.spawn(function()
    local keys = {Enum.KeyCode.Z, Enum.KeyCode.X, Enum.KeyCode.C, Enum.KeyCode.V}
    local i = 0
    while alive() do
        task.wait(0.35)
        if Flags.AutoSkill and char() then
            local r = hrp()
            if r then
                local t = matchTarget()
                if t and (t.root.Position - r.Position).Magnitude < 70 then
                    i = (i % #keys) + 1
                    tapKey(keys[i])
                    attack()
                end
            end
        end
    end
end)

-- ---- ANTI KICK (namecall hook, only when toggle is ON) ----
if hookmetamethod and getnamecallmethod and not getgenv().BFLegendAntiKickHook then
    getgenv().BFLegendAntiKickHook = true
    local oldNamecall
    oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
        local m = getnamecallmethod()
        if Flags.AntiKick and (m == "Kick" or m == "kick") and self == LocalPlayer then
            return nil
        end
        return oldNamecall(self, ...)
    end)
end

-- ================================================================
--  ESP
-- ================================================================

local pools = {enemies = {}, fruits = {}, chests = {}, players = {}}
local hasDrawing = (Drawing ~= nil)

local function getEspObj(pool, key)
    local o = pool[key]
    if not o then
        o = {
            box  = Drawing.new("Square"),
            text = Drawing.new("Text"),
            line = Drawing.new("Line"),
        }
        o.box.Thickness = 1.5
        o.box.Filled = false
        o.text.Size = 12
        o.text.Center = true
        o.text.Outline = true
        o.line.Thickness = 1.5
        o.line.Transparency = 0.35
        pool[key] = o
    end
    return o
end

local function hidePool(pool)
    for _, o in pairs(pool) do
        if o.box then o.box.Visible = false end
        if o.text then o.text.Visible = false end
        if o.line then o.line.Visible = false end
    end
end

local function drawESP(pool, entries)
    local cam = workspace.CurrentCamera
    if not cam then return end
    local used = {}
    local vp = cam.ViewportSize
    for _, e in ipairs(entries) do
        local sp, on = cam:WorldToViewportPoint(e.pos)
        if on and sp.Z > 0 then
            local o = getEspObj(pool, e.key)
            used[e.key] = true
            local w = math.clamp(1800 / math.max(sp.Z, 1), 12, 60)
            local h = w * 1.4
            local x = sp.X - w / 2
            local y = sp.Y - h / 2
            o.box.Size = Vector2.new(w, h)
            o.box.Position = Vector2.new(x, y)
            o.box.Color = e.color
            o.box.Visible = true
            o.text.Text = e.label
            o.text.Position = Vector2.new(sp.X, y - 14)
            o.text.Color = e.color
            o.text.Visible = true
            if Flags.EspTracers then
                o.line.From = Vector2.new(vp.X / 2, vp.Y)
                o.line.To = Vector2.new(sp.X, sp.Y)
                o.line.Color = e.color
                o.line.Visible = true
            else
                o.line.Visible = false
            end
        end
    end
    for k, o in pairs(pool) do
        if not used[k] then
            o.box.Visible = false
            o.text.Visible = false
            o.line.Visible = false
        end
    end
end

-- clean up pools on reload
local espAccum = 0
RunService.Heartbeat:Connect(function(dt)
    if not alive() then
        for _, pool in pairs(pools) do
            for _, o in pairs(pool) do
                pcall(function() o.box:Remove() end)
                pcall(function() o.text:Remove() end)
                if o.line then pcall(function() o.line:Remove() end) end
            end
        end
        return
    end
    if not hasDrawing then return end

    espAccum += dt
    if espAccum < 0.06 then return end
    espAccum = 0

    local r = hrp()
    local rp = r and r.Position or Vector3.new()

    -- enemies
    if Flags.EspEnemies then
        local entries = {}
        for _, e in ipairs(getEnemies()) do
            local d = (e.root.Position - rp).Magnitude
            if d < 600 then
                entries[#entries + 1] = {
                    key   = e.model,
                    pos   = e.root.Position + Vector3.new(0, 2, 0),
                    color = Color3.fromRGB(255, 70, 70),
                    label = string.format("%s [%dm]", e.base, math.floor(d)),
                }
            end
        end
        drawESP(pools.enemies, entries)
    else
        hidePool(pools.enemies)
    end

    -- fruits
    if Flags.EspFruits then
        local entries = {}
        for _, f in ipairs(getFruits()) do
            local d = (f.pos - rp).Magnitude
            if d < 800 then
                local rar, col = fruitRarity(f.name)
                entries[#entries + 1] = {
                    key   = f.model,
                    pos   = f.pos + Vector3.new(0, 2, 0),
                    color = col,
                    label = f.name .. " [" .. rar .. "]",
                }
            end
        end
        drawESP(pools.fruits, entries)
    else
        hidePool(pools.fruits)
    end

    -- chests
    if Flags.EspChests then
        local entries = {}
        for _, c in ipairs(getChests()) do
            local d = (c.pos - rp).Magnitude
            if d < 600 then
                entries[#entries + 1] = {
                    key   = c.model,
                    pos   = c.pos + Vector3.new(0, 2, 0),
                    color = Color3.fromRGB(70, 220, 255),
                    label = "Chest",
                }
            end
        end
        drawESP(pools.chests, entries)
    else
        hidePool(pools.chests)
    end

    -- players
    if Flags.EspPlayers then
        local entries = {}
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer then
                local c = p.Character
                local pr = c and c:FindFirstChild("HumanoidRootPart")
                if pr then
                    local d = (pr.Position - rp).Magnitude
                    if d < 800 then
                        entries[#entries + 1] = {
                            key   = p,
                            pos   = pr.Position + Vector3.new(0, 2, 0),
                            color = Color3.fromRGB(0, 255, 170),
                            label = string.format("%s [%dm]", p.Name, math.floor(d)),
                        }
                    end
                end
            end
        end
        drawESP(pools.players, entries)
    else
        hidePool(pools.players)
    end
end)

-- ================================================================
--  START
-- ================================================================

selectPage(farmPage)
notify("✨ BLOX FRUITS : LEGEND X v2.0 loaded — keyless")
