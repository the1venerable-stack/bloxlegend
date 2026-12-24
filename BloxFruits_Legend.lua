--[[
	⚔️ BLOX FRUITS LEGEND — أسطورة الفواكه (نسخة عربية)
	▶ التحميل بدون كي:
	loadstring(game:HttpGet("https://raw.githubusercontent.com/the1venerable-stack/bloxlegend/main/BloxFruits_Legend.lua"))()
	▶ يعمل على البحر الأول / الثاني / الثالث
--]]

repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local WS = game:GetService("Workspace")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local VirtualUser = game:GetService("VirtualUser")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local StarterGui = game:GetService("StarterGui")
local lp = Players.LocalPlayer

local SEA = ({
	[2753915549] = 1, [85211729168715] = 1,
	[4442272183] = 2, [79091703265657] = 2,
	[7449423635] = 3, [100117331123089] = 3,
})[game.PlaceId]

local function toast(title, text)
	pcall(function()
		StarterGui:SetCore("SendNotification", {Title = title, Text = text, Duration = 5})
	end)
end

if not SEA then
	toast("Blox Fruits Legend", "هذا السكربت يعمل داخل لعبة Blox Fruits فقط")
	return
end

-- إيقاف أي نسخة قديمة وتنظيف الاتصالات
local genv = (getgenv and getgenv()) or _G
if genv.__BFLegendStop then
	pcall(genv.__BFLegendStop)
end
pcall(function()
	local playerPg = lp:FindFirstChild("PlayerGui")
	local oldGui = playerPg and playerPg:FindFirstChild("BFLegendUI")
	if oldGui then
		oldGui:Destroy()
	end
	for _, d in ipairs(WS:GetDescendants()) do
		if d.Name == "BFL_ESP" then
			d:Destroy()
		end
	end
end)

local STOP = {stopped = false}
local connections = {}
local function connect(signal, fn)
	local conn = signal:Connect(function(...)
		if STOP.stopped then return end
		fn(...)
	end)
	connections[#connections + 1] = conn
	return conn
end

local flyBV, flyBG
local function stopFly()
	if flyBV then
		pcall(function() flyBV:Destroy() end)
		flyBV = nil
	end
	if flyBG then
		pcall(function() flyBG:Destroy() end)
		flyBG = nil
	end
end

local activeTween = nil
genv.__BFLegendStop = function()
	STOP.stopped = true
	if activeTween then
		pcall(function() activeTween:Cancel() end)
		activeTween = nil
	end
	stopFly()
	for _, c in ipairs(connections) do
		pcall(function() c:Disconnect() end)
	end
	table.clear(connections)
end

local Remotes = RS:WaitForChild("Remotes", 15)
local CommF = Remotes and Remotes:WaitForChild("CommF_", 10)
if not CommF then
	toast("Blox Fruits Legend", "تعذر الاتصال بالسيرفر — أعد الدخول وحاول مرة ثانية")
	return
end
local Net = RS:FindFirstChild("Modules") and RS.Modules:FindFirstChild("Net")
local RegisterAttack = Net and (Net:FindFirstChild("RE/RegisterAttack") or Net:FindFirstChild("RegisterAttack"))
local RegisterHit = Net and (Net:FindFirstChild("RE/RegisterHit") or Net:FindFirstChild("RegisterHit"))

-- ===================== الحالة =====================
local S = {
	-- التلفيل
	autoLevel = false,
	autoQuest = true,
	fastAttack = false,
	fastDelay = 0.12,
	killAura = false,
	auraRadius = 25,
	auraPrediction = true,
	bringMobs = false,
	autoEquip = true,
	weapon = "auto",
	autoHaki = true,
	autoChest = false,
	autoFruit = false,
	autoMaterial = false,
	material = "",
	-- البوسات
	autoBoss = false,
	boss = "",
	autoAllBoss = false,
	autoElite = false,
	-- الأحداث
	volcano = false,
	dinoBones = false,
	dragonEggs = false,
	kitsune = false,
	sukuna = false,
	yinyang = false,
	mirage = false,
	-- البحر
	seaAttack = false,
	autoSail = false,
	shipSpeed = 300,
	shipNoclip = false,
	pressF = false,
	-- الغارات
	raidChip = "Flame",
	autoBuyChip = false,
	autoStartRaid = false,
	autoRaid = false,
	-- الإسب
	espPlayers = false,
	espEnemies = false,
	espBoss = false,
	espFruits = false,
	espChest = false,
	espNpcs = false,
	espRange = 5000,
	-- اللاعب
	walkSpeed = 16,
	jumpPower = 50,
	noclip = false,
	infJump = false,
	fly = false,
	flySpeed = 120,
	antiAfk = true,
	spectate = "",
	tpPlayer = "",
	autoStat = "Melee",
	autoStatOn = false,
	autoStatAmount = 1,
	-- الانتقال
	island = "",
	-- الفواكه
	fruitTarget = "Dragon",
	fruitSniper = false,
	-- المهارات
	autoSkills = false,
	skillZ = true,
	skillX = true,
	skillC = true,
	skillV = true,
	skillDelay = 0.3,
	-- PvP
	attackPlayer = false,
	-- الإعدادات
	uiScale = 1,
}

-- ===================== أدوات =====================
local function comm(...)
	local args = {...}
	local ok, res = pcall(function()
		return CommF:InvokeServer(table.unpack(args))
	end)
	if ok then
		return res
	end
	return nil
end

local function char()
	return lp.Character
end

local function hum()
	local c = lp.Character
	return c and c:FindFirstChildOfClass("Humanoid")
end

local function root()
	local c = lp.Character
	local h = c and c:FindFirstChildOfClass("Humanoid")
	if h and h.Health > 0 then
		return c:FindFirstChild("HumanoidRootPart")
	end
	return nil
end

local function alive()
	return root() ~= nil
end

local function lvl()
	local ok, v = pcall(function()
		return lp.Data.Level.Value
	end)
	if ok and type(v) == "number" then
		return v
	end
	return 1
end

local function backpack()
	return lp:FindFirstChildOfClass("Backpack")
end

local function enemyFolder()
	return WS:FindFirstChild("Enemies")
end

local function seaFolder()
	return WS:FindFirstChild("SeaBeasts")
end

local function vecOf(p)
	if type(p) == "table" then
		return Vector3.new(p[1], p[2], p[3])
	end
	if typeof(p) == "CFrame" then
		return p.Position
	end
	return p
end

-- انتقال سلس
local function goTo(target, speed)
	if STOP.stopped then return end
	local r = root()
	if not r then return end
	local pos = vecOf(target)
	if not pos then return end
	local d = (pos - r.Position).Magnitude
	if d <= 6 then return end
	if activeTween then
		pcall(function() activeTween:Cancel() end)
		activeTween = nil
	end
	if d > 2600 then
		pcall(function()
			r.CFrame = CFrame.new(pos)
		end)
		return
	end
	local dur = math.clamp(d / (speed or 320), 0.05, 8)
	local t = TweenService:Create(r, TweenInfo.new(dur, Enum.EasingStyle.Linear), {CFrame = CFrame.new(pos)})
	activeTween = t
	t:Play()
	t.Completed:Wait()
	if activeTween == t then
		activeTween = nil
	end
end

local function tpTo(target)
	local r = root()
	if not r then return end
	local pos = vecOf(target)
	if not pos then return end
	if activeTween then
		pcall(function() activeTween:Cancel() end)
		activeTween = nil
	end
	pcall(function()
		r.CFrame = CFrame.new(pos)
	end)
end

local function clickAttack()
	pcall(function()
		local cam = WS.CurrentCamera
		local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
		VirtualUser:CaptureController()
		VirtualUser:ClickButton1(Vector2.new(vp.X / 2, vp.Y / 2))
	end)
end

local MELEE_NAMES = {
	["combat"] = true, ["dark step"] = true, ["black leg"] = true, ["electric"] = true,
	["water kung fu"] = true, ["dragon breath"] = true, ["superhuman"] = true,
	["death step"] = true, ["sharkman karate"] = true, ["electric claw"] = true,
	["dragon talon"] = true, ["godhuman"] = true, ["sanguine art"] = true,
	["fishman karate"] = true, ["dragon claw"] = true, ["advanced combat"] = true,
}

local function isMelee(tool)
	if not tool then return false end
	if MELEE_NAMES[tool.Name:lower()] then return true end
	local ok, cat = pcall(function()
		return tostring(tool:GetAttribute("WeaponType") or tool.ToolTip or ""):lower()
	end)
	return ok and (cat == "melee" or cat == "fighting style")
end

local function equipWeapon(force)
	if STOP.stopped then return end
	local c = lp.Character
	local h = hum()
	if not c or not h or h.Health <= 0 then return end
	local cur = c:FindFirstChildOfClass("Tool")
	if S.weapon ~= "auto" and S.weapon ~= "" then
		if cur and cur.Name == S.weapon then return end
		local t = backpack() and backpack():FindFirstChild(S.weapon)
		if not t then t = c:FindFirstChild(S.weapon) end
		if t and t:IsA("Tool") then
			h:EquipTool(t)
			return
		end
	end
	if not S.autoEquip and not force then return end
	if cur and isMelee(cur) then return end
	local bag = backpack()
	if bag then
		for _, t in ipairs(bag:GetChildren()) do
			if t:IsA("Tool") and isMelee(t) then
				h:EquipTool(t)
				return
			end
		end
	end
end

local function buso()
	if not S.autoHaki then return end
	local c = lp.Character
	if not c then return end
	if not c:FindFirstChild("HasBuso") then
		comm("Buso")
	end
end

-- ضرب الأعداء مباشرة (RegisterHit)
local function hitEnemies(centerPos, radius, namePrefix)
	if not (RegisterAttack and RegisterHit) then
		return false
	end
	local r = root()
	if not r then return false end
	local ef = enemyFolder()
	if not ef then return false end
	local center = centerPos or r.Position
	local rad = radius or 60
	local hits, primary, closest = {}, nil, math.huge
	for _, m in ipairs(ef:GetChildren()) do
		if m:IsA("Model") and (not namePrefix or m.Name:sub(1, #namePrefix) == namePrefix) then
			local h = m:FindFirstChildOfClass("Humanoid")
			local hrp = m:FindFirstChild("HumanoidRootPart")
			if h and hrp and h.Health > 0 then
				local d = (hrp.Position - center).Magnitude
				if d <= rad then
					if d < closest then
						closest = d
						primary = m:FindFirstChild("Head") or hrp
					end
					for _, part in ipairs(m:GetChildren()) do
						if part:IsA("BasePart") then
							hits[#hits + 1] = {m, part}
						end
					end
				end
			end
		end
	end
	if primary and #hits > 0 then
		local ok = pcall(function()
			RegisterAttack:FireServer(0.0001)
			RegisterHit:FireServer(primary, hits)
		end)
		return ok
	end
	return false
end

local function findMob(name, maxDist)
	if not name or name == "" then return nil end
	local ef = enemyFolder()
	if not ef then return nil end
	local r = root()
	local low = name:lower()
	local bestPrefix, bdPrefix = nil, math.huge
	local bestAny, bdAny = nil, math.huge
	for _, m in ipairs(ef:GetChildren()) do
		if m:IsA("Model") then
			local h = m:FindFirstChildOfClass("Humanoid")
			local hrp = m:FindFirstChild("HumanoidRootPart")
			if h and hrp and h.Health > 0 then
				local nl = m.Name:lower()
				local d = r and (hrp.Position - r.Position).Magnitude or 0
				if not maxDist or d <= maxDist then
					if nl == low or nl:sub(1, #low) == low then
						if d < bdPrefix then
							bdPrefix = d
							bestPrefix = m
						end
					elseif nl:find(low, 1, true) then
						if d < bdAny then
							bdAny = d
							bestAny = m
						end
					end
				end
			end
		end
	end
	return bestPrefix or bestAny
end

-- اقتراب + ضرب وحش
local function attackMob(mob, offsetY)
	if not mob or not mob.Parent then return end
	local hrp = mob:FindFirstChild("HumanoidRootPart")
	if not hrp then return end
	goTo(hrp.Position + Vector3.new(0, offsetY or 16, 0))
	equipWeapon()
	buso()
	hitEnemies(hrp.Position, 80, mob.Name)
	if S.fastAttack then
		clickAttack()
	end
end

-- لمس قطعة (صناديق / فواكه / عظام)
local function touchPart(part)
	if not part then return end
	local r = root()
	if not r then return end
	local ok = pcall(function()
		if type(firetouchinterest) == "function" then
			firetouchinterest(r, part, 0)
			task.wait(0.05)
			firetouchinterest(r, part, 1)
		else
			error("no firetouchinterest")
		end
	end)
	if not ok then
		goTo(part.Position)
	end
end

-- إشعال ProximityPrompt
local function firePrompt(prompt)
	if not prompt then return end
	pcall(function()
		if prompt:IsA("ProximityPrompt") then
			prompt:InputHoldBegin()
			task.wait(prompt.HoldDuration or 0.1)
			prompt:InputHoldEnd()
		end
	end)
end

-- البحث عن أقرب شيء بالاسم
local function findNearestByName(names, maxDist, rootFolder)
	local r = root()
	if not r then return nil end
	local best, bd = nil, maxDist or math.huge
	local function match(n)
		local nl = n:lower()
		for _, key in ipairs(names) do
			if nl:find(key:lower(), 1, true) then
				return true
			end
		end
		return false
	end
	local queue = {rootFolder or WS}
	local visited = 0
	while #queue > 0 and visited < 4000 do
		local cur = table.remove(queue)
		visited = visited + 1
		for _, ch in ipairs(cur:GetChildren()) do
			if ch:IsA("BasePart") or ch:IsA("Model") then
				if match(ch.Name) then
					local p = ch
					if ch:IsA("Model") then
						p = ch:FindFirstChild("HumanoidRootPart") or ch:FindFirstChildWhichIsA("BasePart", true)
					end
					if p and p:IsA("BasePart") then
						local d = (p.Position - r.Position).Magnitude
						if d < bd then
							bd = d
							best = p
						end
					end
				end
				if ch:IsA("Model") or ch:IsA("Folder") then
					queue[#queue + 1] = ch
				end
			end
		end
	end
	return best
end

local Quests = {
  [1] = {
    {min=1, max=9, mob="Bandit", id="BanditQuest1", index=1, pos={1045.96,27.00,1560.82}},
    {min=10, max=14, mob="Monkey", id="JungleQuest", index=1, pos={-1448.51,67.85,11.46}},
    {min=15, max=29, mob="Gorilla", id="JungleQuest", index=2, pos={-1129.88,40.46,-525.42}},
    {min=30, max=39, mob="Pirate", id="BuggyQuest1", index=1, pos={-1103.51,13.75,3896.09}},
    {min=40, max=59, mob="Brute", id="BuggyQuest1", index=2, pos={-1140.08,14.80,4322.92}},
    {min=60, max=74, mob="Desert Bandit", id="DesertQuest", index=1, pos={924.79,6.44,4481.58}},
    {min=75, max=89, mob="Desert Officer", id="DesertQuest", index=2, pos={1608.28,8.61,4371.00}},
    {min=90, max=99, mob="Snow Bandit", id="SnowQuest", index=1, pos={1354.34,87.27,-1393.94}},
    {min=100, max=119, mob="Snowman", id="SnowQuest", index=2, pos={1201.64,144.57,-1550.06}},
    {min=120, max=149, mob="Chief Petty Officer", id="MarineQuest2", index=1, pos={-4881.23,22.65,4273.75}},
    {min=150, max=174, mob="Sky Bandit", id="SkyQuest", index=1, pos={-4953.20,295.74,-2899.22}},
    {min=175, max=189, mob="Dark Master", id="SkyQuest", index=2, pos={-5259.84,391.39,-2229.03}},
    {min=190, max=209, mob="Prisoner", id="PrisonerQuest", index=1, pos={5098.97,-0.32,474.23}},
    {min=210, max=249, mob="Dangerous Prisoner", id="PrisonerQuest", index=2, pos={5654.56,15.63,866.29}},
    {min=250, max=274, mob="Toga Warrior", id="ColosseumQuest", index=1, pos={-1820.21,51.68,-2740.66}},
    {min=275, max=299, mob="Gladiator", id="ColosseumQuest", index=2, pos={-1292.83,56.38,-3339.03}},
    {min=300, max=324, mob="Military Soldier", id="MagmaQuest", index=1, pos={-5411.16,11.08,8454.29}},
    {min=325, max=374, mob="Military Spy", id="MagmaQuest", index=2, pos={-5802.86,86.26,8828.85}},
    {min=375, max=399, mob="Fishman Warrior", id="FishmanQuest", index=1, pos={60878.30,18.48,1543.75}},
    {min=400, max=449, mob="Fishman Commando", id="FishmanQuest", index=2, pos={61922.63,18.48,1493.93}},
    {min=450, max=474, mob="God's Guard", id="SkyExp1Quest", index=1, pos={-4710.04,845.27,-1927.30}},
    {min=475, max=524, mob="Shanda", id="SkyExp1Quest", index=2, pos={-7678.48,5566.40,-497.21}},
    {min=525, max=549, mob="Royal Squad", id="SkyExp2Quest", index=1, pos={-7624.25,5658.13,-1467.35}},
    {min=550, max=624, mob="Royal Soldier", id="SkyExp2Quest", index=2, pos={-7836.75,5645.66,-1790.62}},
    {min=625, max=649, mob="Galley Pirate", id="FountainQuest", index=1, pos={5551.02,78.90,3930.41}},
    {min=650, max=9999, mob="Galley Captain", id="FountainQuest", index=2, pos={5441.95,42.50,4950.09}},
  },
  [2] = {
    {min=700, max=724, mob="Raider", id="Area1Quest", index=1, pos={-728.32,52.77,2345.77}},
    {min=725, max=774, mob="Mercenary", id="Area1Quest", index=2, pos={-1004.32,80.15,1424.61}},
    {min=775, max=799, mob="Swan Pirate", id="Area2Quest", index=1, pos={1068.66,137.61,1322.10}},
    {min=800, max=874, mob="Factory Staff", id="Area2Quest", index=2, pos={73.07,81.86,-27.47}},
    {min=875, max=899, mob="Marine Lieutenant", id="MarineQuest3", index=1, pos={-2821.37,75.89,-3070.08}},
    {min=900, max=949, mob="Marine Captain", id="MarineQuest3", index=2, pos={-1861.23,80.17,-3254.69}},
    {min=950, max=974, mob="Zombie", id="ZombieQuest", index=1, pos={-5657.77,78.96,-928.68}},
    {min=975, max=999, mob="Vampire", id="ZombieQuest", index=2, pos={-6037.66,32.18,-1340.65}},
    {min=1000, max=1049, mob="Snow Trooper", id="SnowMountainQuest", index=1, pos={549.14,427.38,-5563.69}},
    {min=1050, max=1099, mob="Winter Warrior", id="SnowMountainQuest", index=2, pos={1142.74,475.63,-5199.41}},
    {min=1100, max=1124, mob="Lab Subordinate", id="IceSideQuest", index=1, pos={-5707.47,15.95,-4513.39}},
    {min=1125, max=1174, mob="Horned Warrior", id="IceSideQuest", index=2, pos={-6341.36,15.95,-5723.16}},
    {min=1175, max=1199, mob="Magma Ninja", id="FireSideQuest", index=1, pos={-5449.67,76.65,-5808.20}},
    {min=1200, max=1249, mob="Lava Pirate", id="FireSideQuest", index=2, pos={-5213.33,49.73,-4701.45}},
    {min=1250, max=1274, mob="Ship Deckhand", id="ShipQuest1", index=1, pos={1206.05859,149.568085,33092.4883}},
    {min=1275, max=1299, mob="Ship Engineer", id="ShipQuest1", index=2, pos={1036.78174,64.2843781,33074.1406}},
    {min=1300, max=1324, mob="Ship Steward", id="ShipQuest2", index=1, pos={1006.87549,149.008331,33366.9531}},
    {min=1325, max=1349, mob="Ship Officer", id="ShipQuest2", index=2, pos={1182.53186,204.897339,33445.6094}},
    {min=1350, max=1374, mob="Arctic Warrior", id="FrostQuest", index=1, pos={5966.24,62.97,-6179.38}},
    {min=1375, max=1424, mob="Snow Lurker", id="FrostQuest", index=2, pos={5407.07,69.19,-6880.88}},
    {min=1425, max=1450, mob="Sea Soldier", id="ForgottenQuest", index=1, pos={-2898.77637,27.0079823,-9776.4082}},
    {min=1450, max=9999, mob="Water Fighter", id="ForgottenQuest", index=2, pos={-3309.07349,325.16803,-10422.4375}},
  },
  [3] = {
    {min=1500, max=1524, mob="Pirate Millionaire", id="PiratePortQuest", index=1, pos={-246.00,47.31,5584.10}},
    {min=1525, max=1574, mob="Pistol Billionaire", id="PiratePortQuest", index=2, pos={-187.33,86.24,6013.51}},
    {min=1575, max=1599, mob="Dragon Crew Warrior", id="DragonCrewQuest", index=1, pos={7014.84,196.36,-1024.29}},
    {min=1600, max=1624, mob="Dragon Crew Archer", id="DragonCrewQuest", index=2, pos={6792.60,535.42,454.47}},
    {min=1625, max=1649, mob="Hydra Enforcer", id="VenomCrewQuest", index=1, pos={4704.02,1043.86,679.61}},
    {min=1650, max=1699, mob="Venomous Assailant", id="VenomCrewQuest", index=2, pos={4731.27,1090.17,1078.17}},
    {min=1700, max=1724, mob="Marine Commodore", id="MarineTreeIsland", index=1, pos={2286.00,73.13,-7159.80}},
    {min=1725, max=1774, mob="Marine Rear Admiral", id="MarineTreeIsland", index=2, pos={3656.77,160.52,-7001.59}},
    {min=1775, max=1824, mob="Fishman Raider", id="DeepForestIsland3", index=1, pos={-10407.52,331.76,-8368.51}},
    {min=1825, max=1849, mob="Forest Pirate", id="DeepForestIsland", index=1, pos={-13274.47,332.37,-7769.58}},
    {min=1850, max=1899, mob="Mythological Pirate", id="DeepForestIsland", index=2, pos={-13680.60,501.08,-6991.18}},
    {min=1900, max=1924, mob="Jungle Pirate", id="DeepForestIsland2", index=1, pos={-12256.16,331.73,-10485.83}},
    {min=1925, max=1974, mob="Musketeer Pirate", id="DeepForestIsland2", index=2, pos={-13457.90,391.54,-9859.17}},
    {min=1975, max=1999, mob="Reborn Skeleton", id="HauntedQuest1", index=1, pos={-8763.72,165.72,6159.86}},
    {min=2000, max=2024, mob="Living Zombie", id="HauntedQuest1", index=2, pos={-10144.13,138.62,5838.08}},
    {min=2025, max=2049, mob="Demonic Soul", id="HauntedQuest2", index=1, pos={-9505.87,172.10,6158.99}},
    {min=2050, max=2074, mob="Posessed Mummy", id="HauntedQuest2", index=2, pos={-9582.02,6.25,6205.47}},
    {min=2075, max=2099, mob="Peanut Scout", id="NutsIslandQuest", index=1, pos={-2143.24,47.72,-10029.99}},
    {min=2100, max=2124, mob="Peanut President", id="NutsIslandQuest", index=2, pos={-1859.35,38.10,-10422.42}},
    {min=2125, max=2149, mob="Ice Cream Chef", id="IceCreamIslandQuest", index=1, pos={-872.24,65.81,-10919.95}},
    {min=2150, max=2199, mob="Ice Cream Commander", id="IceCreamIslandQuest", index=2, pos={-558.06,112.04,-11290.77}},
    {min=2200, max=2224, mob="Cookie Crafter", id="CakeQuest1", index=1, pos={-2374.13,37.79,-12125.30}},
    {min=2225, max=2249, mob="Cake Guard", id="CakeQuest1", index=2, pos={-1598.30,43.77,-12244.58}},
    {min=2250, max=2274, mob="Baking Staff", id="CakeQuest2", index=1, pos={-1887.80,77.61,-12998.35}},
    {min=2275, max=2299, mob="Head Baker", id="CakeQuest2", index=2, pos={-2216.18,82.88,-12869.29}},
    {min=2300, max=2324, mob="Cocoa Warrior", id="ChocQuest1", index=1, pos={-21.55,80.57,-12352.38}},
    {min=2325, max=2349, mob="Chocolate Bar Battler", id="ChocQuest1", index=2, pos={582.59,77.18,-12463.16}},
    {min=2350, max=2374, mob="Sweet Thief", id="ChocQuest2", index=1, pos={165.18,76.05,-12600.83}},
    {min=2375, max=2399, mob="Candy Rebel", id="ChocQuest2", index=2, pos={134.86,77.24,-12876.54}},
    {min=2400, max=2449, mob="Candy Pirate", id="CandyQuest1", index=1, pos={-1310.50,26.01,-14562.40}},
    {min=2450, max=2474, mob="Isle Outlaw", id="TikiQuest1", index=1, pos={-16303.14,188.16,-268.92}},
    {min=2475, max=2524, mob="Island Boy", id="TikiQuest1", index=2, pos={-16303.14,188.16,-268.92}},
    {min=2525, max=2549, mob="Isle Champion", id="TikiQuest2", index=2, pos={-16748.46,94.38,1129.71}},
    {min=2550, max=2599, mob="Serpent Hunter", id="TikiQuest3", index=1, pos={-16959.27,110.61,1669.60}},
    {min=2600, max=2624, mob="Reef Bandit", id="SubmergedQuest1", index=1, pos={11106,-2058,9154}},
    {min=2625, max=2649, mob="Coral Pirate", id="SubmergedQuest1", index=2, pos={10655,-2018,9254}},
    {min=2650, max=2674, mob="Sea Chanter", id="SubmergedQuest2", index=1, pos={10699,-1988,9995}},
    {min=2675, max=2699, mob="Ocean Prophet", id="SubmergedQuest2", index=2, pos={11110,-1950,10128}},
    {min=2700, max=9999, mob="Grand Devotee", id="SubmergedQuest3", index=2, pos={9577,-1928,9936}},
  },
}

local Islands = {
  [1] = {
    ["WindMill"] = {979.79895019531,16.516613006592,1429.0466308594},
    ["Marine"] = {-2566.4296875,6.8556680679321,2045.2561035156},
    ["Middle Town"] = {-690.33081054688,15.09425163269,1582.2380371094},
    ["Jungle"] = {-1612.7957763672,36.852081298828,149.12843322754},
    ["Pirate Village"] = {-1181.3093261719,4.7514905929565,3803.5456542969},
    ["Desert"] = {944.15789794922,20.919729232788,4373.3002929688},
    ["Snow Island"] = {1347.8067626953,104.66806030273,-1319.7370605469},
    ["MarineFord"] = {-4914.8212890625,50.963626861572,4281.0278320313},
    ["Colosseum"] = {-1427.6203613281,7.2881078720093,-2792.7722167969},
    ["Sky Island 1"] = {-4869.1025390625,733.46051025391,-2667.0180664063},
    ["Sky Island 2"] = {-4607.82275,872.54248,-1667.55688},
    ["Sky Island 3"] = {-7894.6176757813,5547.1416015625,-380.29119873047},
    ["Prison"] = {4875.330078125,5.6519818305969,734.85021972656},
    ["Magma Village"] = {-5247.7163085938,12.883934020996,8504.96875},
    ["Under Water Island"] = {61163.8515625,11.6796875,1819.7841796875},
    ["Fountain City"] = {5127.1284179688,59.501365661621,4105.4458007813},
    ["Shank Room"] = {-1442.16553,29.8788261,-28.3547478},
    ["Mob Island"] = {-2850.20068,7.39224768,5354.99268},
  },
  [2] = {
    ["The Cafe"] = {-380.47927856445,77.220390319824,255.82550048828},
    ["Frist Spot"] = {-11.311455726624,29.276733398438,2771.5224609375},
    ["Dark Area"] = {3780.0302734375,22.652164459229,-3498.5859375},
    ["Flamingo Mansion"] = {-483.73370361328,332.0383605957,595.32708740234},
    ["Flamingo Room"] = {2284.4140625,15.152037620544,875.72534179688},
    ["Green Zone"] = {-2448.5300292969,73.016105651855,-3210.6306152344},
    ["Factory"] = {424.12698364258,211.16171264648,-427.54049682617},
    ["Colossuim"] = {-1503.6224365234,219.7956237793,1369.3101806641},
    ["Zombie Island"] = {-5622.033203125,492.19604492188,-781.78552246094},
    ["Two Snow Mountain"] = {753.14288330078,408.23559570313,-5274.6147460938},
    ["Punk Hazard"] = {-6127.654296875,15.951762199402,-5040.2861328125},
    ["Cursed Ship"] = {923.40197753906,125.05712890625,32885.875},
    ["Ice Castle"] = {6148.4116210938,294.38687133789,-6741.1166992188},
    ["Forgotten Island"] = {-3032.7641601563,317.89672851563,-10075.373046875},
    ["Ussop Island"] = {4816.8618164063,8.4599885940552,2863.8195800781},
    ["Mini Sky Island"] = {-288.74060058594,49326.31640625,-35248.59375},
  },
  [3] = {
    ["Mansion"] = {-12471.169921875,374.94024658203,-7551.677734375},
    ["Port Town"] = {-290.7376708984375,6.729952812194824,5343.5537109375},
    ["Great Tree"] = {2681.2736816406,1682.8092041016,-7190.9853515625},
    ["Castle On The Sea"] = {-5074.45556640625,314.5155334472656,-2991.054443359375},
    ["MiniSky"] = {-260.65557861328,49325.8046875,-35253.5703125},
    ["Hydra Island"] = {5228.8842773438,604.23400878906,345.0400390625},
    ["Floating Turtle"] = {-13274.528320313,531.82073974609,-7579.22265625},
    ["Haunted Castle"] = {-9515.3720703125,164.00624084473,5786.0610351562},
    ["Ice Cream Island"] = {-902.56817626953,79.93204498291,-10988.84765625},
    ["Peanut Island"] = {-2062.7475585938,50.473892211914,-10232.568359375},
    ["Cake Island"] = {-1884.7747802734375,19.327526092529297,-11666.8974609375},
    ["Noname Island(New)"] = {231.742981,25.3354111,-12199.0537},
  },
}

local Materials = {
	[1] = {
		{name = "Leather", mob = "Pirate", pos = {-1211.87, 4.78, 3916.83}},
		{name = "Scrap Metal", mob = "Brute", pos = {-1132.42, 14.84, 4293.30}},
		{name = "Magma Ore", mob = "Military Spy", pos = {-5850.28, 77.28, 8848.67}},
		{name = "Angel Wings", mob = "Royal Soldier", pos = {-7827.15, 5606.91, -1705.58}},
		{name = "Radioactive Material", mob = "Factory Staff", pos = {-507.78, 72.99, -126.45}},
	},
	[2] = {
		{name = "Leather", mob = "Marine Captain", pos = {-2010.50, 73.00, -3326.62}},
		{name = "Scrap Metal", mob = "Mercenary", pos = {-972.30, 73.04, 1419.29}},
		{name = "Magma Ore", mob = "Lava Pirate", pos = {-5234.60, 51.95, -4732.27}},
		{name = "Mystic Droplet", mob = "Water Fighter", pos = {-3214.21, 298.69, -10543.68}},
		{name = "Vampire Fang", mob = "Vampire", pos = {-5999.20, 6.43, -1290.05}},
		{name = "Radioactive Material", mob = "Factory Staff", pos = {-507.78, 72.99, -126.45}},
	},
	[3] = {
		{name = "Leather", mob = "Jungle Pirate", pos = {-11975.78, 331.77, -10620.03}},
		{name = "Scrap Metal", mob = "Pirate Millionaire", pos = {-289.63, 43.82, 5583.66}},
		{name = "Vampire Fang", mob = "Vampire", pos = {-5999.20, 6.43, -1290.05}},
		{name = "Conjured Cocoa", mob = "Chocolate Bar Battler", pos = {744.79, 24.76, -12637.72}},
		{name = "Dragon Scale", mob = "Dragon Crew Warrior", pos = {5824.06, 51.38, -1106.69}},
		{name = "Gunpowder", mob = "Pistol Billionaire", pos = {-379.61, 73.84, 5928.52}},
		{name = "Fish Tail", mob = "Fishman Captain", pos = {-10961.01, 331.79, -8914.29}},
		{name = "Mini Tusk", mob = "Mythological Pirate", pos = {-13516.04, 469.81, -6899.16}},
		{name = "Demonic Wisp", mob = "Demonic Soul", pos = {-9503.38, 172.13, 6143.06}},
		{name = "Radioactive Material", mob = "Factory Staff", pos = {-507.78, 72.99, -126.45}},
	},
}

local ExtraIslands = {
	[1] = {"Pirate Starter", "Marine Starter", "Middle Town", "Jungle", "Pirate Village", "Desert", "Frozen Village", "Marine Fortress", "Skylands", "Prison", "Colosseum", "Magma Village", "Underwater City", "Upper Skylands", "Fountain City", "Whirlpool", "Jean-Luc Island"},
	[2] = {},
	[3] = {"Tiki Outpost", "Submerged Island"},
}

local RaidChips = {"Flame", "Ice", "Quake", "Light", "Dark", "String", "Rumble", "Magma", "Human: Buddha", "Sand", "Bird: Phoenix", "Dough", "Shadow", "Control", "Spirit", "Venom", "Dragon", "Kitsune", "Magnet"}
local StatList = {"Melee", "Defense", "Sword", "Gun", "Demon Fruit"}

local KNOWN_BOSSES = {
	["The Gorilla King"] = true, ["Bobby"] = true, ["Yeti"] = true, ["Mob Leader"] = true,
	["Vice Admiral"] = true, ["Warden"] = true, ["Chief Warden"] = true, ["Swan"] = true,
	["Magma Admiral"] = true, ["Fishman Lord"] = true, ["Wysper"] = true, ["Thunder God"] = true,
	["Cyborg"] = true, ["Saber Expert"] = true, ["Greybeard"] = true, ["Diamond"] = true,
	["Jeremy"] = true, ["Fajita"] = true, ["Don Swan"] = true, ["Smoke Admiral"] = true,
	["Awakened Ice Admiral"] = true, ["Tide Keeper"] = true, ["Darkbeard"] = true,
	["Cursed Captain"] = true, ["Order"] = true, ["Stone"] = true, ["Island Empress"] = true,
	["Kilo Admiral"] = true, ["Captain Elephant"] = true, ["Beautiful Pirate"] = true,
	["Cake Queen"] = true, ["Longma"] = true, ["Soul Reaper"] = true, ["Dough King"] = true,
	["Cake Prince"] = true, ["rip_indra True Form"] = true, ["Tyrant of the Skies"] = true,
}

local function isBossModel(m)
	if not m or not m:IsA("Model") then return false end
	if KNOWN_BOSSES[m.Name] or string.find(m.Name, "Boss", 1, true) then
		return true
	end
	local h = m:FindFirstChildOfClass("Humanoid")
	return h ~= nil and h.MaxHealth >= 15000
end

-- ===================== واجهة المستخدم =====================
local COL = {
	bg = Color3.fromRGB(11, 11, 15),
	side = Color3.fromRGB(16, 16, 22),
	card = Color3.fromRGB(23, 23, 31),
	card2 = Color3.fromRGB(33, 33, 45),
	gold = Color3.fromRGB(247, 202, 72),
	gold2 = Color3.fromRGB(255, 233, 160),
	text = Color3.fromRGB(240, 241, 245),
	muted = Color3.fromRGB(150, 153, 166),
	green = Color3.fromRGB(56, 211, 138),
	red = Color3.fromRGB(236, 92, 92),
}

local function mk(class, props, parent)
	local o = Instance.new(class)
	for k, v in pairs(props) do
		o[k] = v
	end
	if parent then
		o.Parent = parent
	end
	return o
end

local function corner(parent, r)
	return mk("UICorner", {CornerRadius = UDim.new(0, r or 6)}, parent)
end

local function stroke(parent, color, thick, trans)
	return mk("UIStroke", {Color = color or COL.gold, Thickness = thick or 1, Transparency = trans or 0.6}, parent)
end

local pg = lp:WaitForChild("PlayerGui")
local gui = mk("ScreenGui", {
	Name = "BFLegendUI",
	ResetOnSpawn = false,
	DisplayOrder = 900,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, pg)

local rootFrame = mk("Frame", {
	Name = "Root",
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0.5, 0, 0.5, 0),
	Size = UDim2.fromOffset(650, 462),
	BackgroundColor3 = COL.bg,
	BorderSizePixel = 0,
	ClipsDescendants = true,
}, gui)
corner(rootFrame, 12)
stroke(rootFrame, COL.gold, 1.5, 0.45)
local uiScale = mk("UIScale", {Scale = S.uiScale}, rootFrame)

local function fitScreen()
	local cam = WS.CurrentCamera
	local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
	local s = math.min(vp.X / 700, vp.Y / 520)
	uiScale.Scale = math.clamp(s * S.uiScale, 0.45, 1.15)
end
fitScreen()
task.spawn(function()
	while not STOP.stopped do
		task.wait(1)
		pcall(fitScreen)
	end
end)

-- الهيدر
local header = mk("Frame", {
	Size = UDim2.new(1, 0, 0, 46),
	BackgroundColor3 = COL.side,
	BorderSizePixel = 0,
}, rootFrame)
mk("Frame", {
	Size = UDim2.new(1, 0, 0, 2),
	Position = UDim2.new(0, 0, 1, -2),
	BackgroundColor3 = COL.gold,
	BorderSizePixel = 0,
}, header)
mk("TextLabel", {
	BackgroundTransparency = 1,
	Position = UDim2.new(0, 76, 0, 0),
	Size = UDim2.new(1, -86, 1, 0),
	Text = "⚔️ أسطورة الفواكه — Blox Fruits Legend",
	Font = Enum.Font.GothamBold,
	TextSize = 16,
	TextColor3 = COL.gold2,
	TextXAlignment = Enum.TextXAlignment.Right,
	TextYAlignment = Enum.TextYAlignment.Center,
}, header)

local minBtn = mk("TextButton", {
	Position = UDim2.new(0, 10, 0, 10),
	Size = UDim2.fromOffset(28, 26),
	BackgroundColor3 = COL.card,
	BorderSizePixel = 0,
	Text = "—",
	Font = Enum.Font.GothamBold,
	TextSize = 16,
	TextColor3 = COL.text,
	AutoButtonColor = false,
}, header)
corner(minBtn, 6)

local closeBtn = mk("TextButton", {
	Position = UDim2.new(0, 42, 0, 10),
	Size = UDim2.fromOffset(28, 26),
	BackgroundColor3 = COL.card,
	BorderSizePixel = 0,
	Text = "✕",
	Font = Enum.Font.GothamBold,
	TextSize = 14,
	TextColor3 = COL.red,
	AutoButtonColor = false,
}, header)
corner(closeBtn, 6)

local body = mk("Frame", {
	Position = UDim2.new(0, 0, 0, 46),
	Size = UDim2.new(1, 0, 1, -46),
	BackgroundTransparency = 1,
}, rootFrame)

-- القائمة الجانبية (يمين)
local side = mk("ScrollingFrame", {
	Position = UDim2.new(1, -162, 0, 0),
	Size = UDim2.new(0, 162, 1, 0),
	BackgroundColor3 = COL.side,
	BorderSizePixel = 0,
	ScrollBarThickness = 2,
	CanvasSize = UDim2.new(0, 0, 0, 0),
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, body)
mk("UIListLayout", {Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder}, side)
mk("UIPadding", {
	PaddingTop = UDim.new(0, 8),
	PaddingBottom = UDim.new(0, 8),
	PaddingLeft = UDim.new(0, 8),
	PaddingRight = UDim.new(0, 8),
}, side)

local host = mk("Frame", {
	Size = UDim2.new(1, -162, 1, 0),
	BackgroundTransparency = 1,
}, body)

-- زر عائم
local floatBtn = mk("TextButton", {
	Size = UDim2.fromOffset(54, 54),
	Position = UDim2.new(0, 14, 0.5, 0),
	BackgroundColor3 = COL.bg,
	BorderSizePixel = 0,
	Text = "BF",
	Font = Enum.Font.GothamBlack,
	TextSize = 19,
	TextColor3 = COL.gold2,
	AutoButtonColor = false,
	Visible = false,
}, gui)
corner(floatBtn, 27)
stroke(floatBtn, COL.gold, 2, 0.2)

-- ======== التبويبات ========
local tabs = {}

local function selectTab(t)
	for _, x in ipairs(tabs) do
		if x == t then
			x.page.Visible = true
			x.btn.BackgroundColor3 = COL.gold
			x.btn.TextColor3 = Color3.fromRGB(28, 22, 6)
		else
			x.page.Visible = false
			x.btn.BackgroundColor3 = COL.card
			x.btn.TextColor3 = COL.text
		end
	end
end

local function tab(name, icon)
	local idx = #tabs + 1
	local btn = mk("TextButton", {
		Size = UDim2.new(1, 0, 0, 34),
		BackgroundColor3 = COL.card,
		BorderSizePixel = 0,
		Text = (icon or "•") .. "  " .. name,
		Font = Enum.Font.GothamBold,
		TextSize = 13,
		TextColor3 = COL.text,
		AutoButtonColor = false,
		LayoutOrder = idx,
	}, side)
	corner(btn, 8)

	local page = mk("ScrollingFrame", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 4,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		Visible = false,
	}, host)
	mk("UIListLayout", {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, page)
	mk("UIPadding", {
		PaddingTop = UDim.new(0, 10),
		PaddingBottom = UDim.new(0, 40),
		PaddingLeft = UDim.new(0, 10),
		PaddingRight = UDim.new(0, 10),
	}, page)

	local t = {name = name, btn = btn, page = page, order = 0}
	tabs[#tabs + 1] = t
	btn.MouseButton1Click:Connect(function()
		selectTab(t)
	end)
	if #tabs == 1 then
		selectTab(t)
	end
	return t
end

-- ======== عناصر الواجهة ========
local function nextOrder(t)
	t.order = t.order + 1
	return t.order
end

local function addSection(t, text)
	local f = mk("Frame", {
		Size = UDim2.new(1, -4, 0, 30),
		BackgroundTransparency = 1,
		LayoutOrder = nextOrder(t),
	}, t.page)
	mk("TextLabel", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 22),
		Text = "✦ " .. text,
		Font = Enum.Font.GothamBold,
		TextSize = 15,
		TextColor3 = COL.gold,
		TextXAlignment = Enum.TextXAlignment.Right,
	}, f)
	mk("Frame", {
		Size = UDim2.new(0, 54, 0, 2),
		Position = UDim2.new(1, -54, 0, 25),
		BackgroundColor3 = COL.gold,
		BackgroundTransparency = 0.35,
		BorderSizePixel = 0,
	}, f)
	return f
end

local function addLabel(t, text, color)
	return mk("TextLabel", {
		Size = UDim2.new(1, -4, 0, 22),
		BackgroundTransparency = 1,
		Text = text,
		Font = Enum.Font.Gotham,
		TextSize = 12,
		TextColor3 = color or COL.muted,
		TextXAlignment = Enum.TextXAlignment.Right,
		LayoutOrder = nextOrder(t),
	}, t.page)
end

local function addToggle(t, text, state, callback)
	local row = mk("TextButton", {
		Size = UDim2.new(1, -4, 0, 36),
		BackgroundColor3 = COL.card,
		BorderSizePixel = 0,
		Text = "",
		AutoButtonColor = false,
		LayoutOrder = nextOrder(t),
	}, t.page)
	corner(row, 8)
	mk("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 8, 0, 0),
		Size = UDim2.new(1, -62, 1, 0),
		Text = text,
		Font = Enum.Font.GothamMedium,
		TextSize = 13,
		TextColor3 = COL.text,
		TextXAlignment = Enum.TextXAlignment.Right,
	}, row)
	local sw = mk("Frame", {
		Position = UDim2.new(0, 10, 0.5, -11),
		Size = UDim2.fromOffset(42, 22),
		BackgroundColor3 = COL.card2,
		BorderSizePixel = 0,
	}, row)
	corner(sw, 11)
	stroke(sw, COL.muted, 1, 0.75)
	local knob = mk("Frame", {
		Size = UDim2.fromOffset(16, 16),
		Position = UDim2.new(0, 3, 0.5, -8),
		BackgroundColor3 = COL.muted,
		BorderSizePixel = 0,
	}, sw)
	corner(knob, 8)

	local on = state and true or false
	local function paint(instant)
		local info = TweenInfo.new(instant and 0 or 0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		TweenService:Create(sw, info, {BackgroundColor3 = on and COL.green or COL.card2}):Play()
		TweenService:Create(knob, info, {
			Position = on and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8),
			BackgroundColor3 = on and Color3.fromRGB(255, 255, 255) or COL.muted,
		}):Play()
	end
	paint(true)

	local function set(v, fire)
		on = v and true or false
		paint(false)
		if fire and callback then
			task.spawn(function()
				local ok, err = pcall(callback, on)
				if not ok then
					warn("BFLegend:", err)
				end
			end)
		end
	end

	row.MouseButton1Click:Connect(function()
		set(not on, true)
	end)
	return set
end

local function addButton(t, text, callback)
	local b = mk("TextButton", {
		Size = UDim2.new(1, -4, 0, 34),
		BackgroundColor3 = COL.card,
		BorderSizePixel = 0,
		Text = text,
		Font = Enum.Font.GothamBold,
		TextSize = 13,
		TextColor3 = COL.gold2,
		AutoButtonColor = false,
		LayoutOrder = nextOrder(t),
	}, t.page)
	corner(b, 8)
	stroke(b, COL.gold, 1, 0.72)
	b.MouseEnter:Connect(function()
		b.BackgroundColor3 = COL.card2
	end)
	b.MouseLeave:Connect(function()
		b.BackgroundColor3 = COL.card
	end)
	b.MouseButton1Click:Connect(function()
		task.spawn(function()
			local ok, err = pcall(callback)
			if not ok then
				warn("BFLegend:", err)
			end
		end)
	end)
	return b
end

local function addSlider(t, text, minV, maxV, default, callback)
	local row = mk("Frame", {
		Size = UDim2.new(1, -4, 0, 52),
		BackgroundColor3 = COL.card,
		BorderSizePixel = 0,
		LayoutOrder = nextOrder(t),
	}, t.page)
	corner(row, 8)
	mk("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 44, 0, 5),
		Size = UDim2.new(1, -54, 0, 18),
		Text = text,
		Font = Enum.Font.GothamMedium,
		TextSize = 12,
		TextColor3 = COL.text,
		TextXAlignment = Enum.TextXAlignment.Right,
	}, row)
	local valLbl = mk("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 10, 0, 5),
		Size = UDim2.fromOffset(40, 18),
		Text = tostring(default),
		Font = Enum.Font.GothamBold,
		TextSize = 12,
		TextColor3 = COL.gold,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, row)

	local bar = mk("Frame", {
		Position = UDim2.new(0, 12, 1, -18),
		Size = UDim2.new(1, -24, 0, 8),
		BackgroundColor3 = COL.card2,
		BorderSizePixel = 0,
	}, row)
	corner(bar, 4)
	local fill = mk("Frame", {
		Size = UDim2.new(0, 0, 1, 0),
		BackgroundColor3 = COL.gold,
		BorderSizePixel = 0,
	}, bar)
	corner(fill, 4)

	local value = default
	local span = maxV - minV
	local function setFromX(x)
		local ap = bar.AbsolutePosition.X
		local aw = bar.AbsoluteSize.X
		if aw <= 0 then return end
		local p = math.clamp((x - ap) / aw, 0, 1)
		local step = 1
		if span < 2 then
			step = 0.05
		elseif span < 20 then
			step = 0.5
		end
		value = math.floor((minV + p * span) / step + 0.5) * step
		if step < 1 then
			value = tonumber(string.format("%.2f", value))
		else
			value = math.floor(value + 0.5)
		end
		fill.Size = UDim2.new(p, 0, 1, 0)
		valLbl.Text = tostring(value)
		if callback then
			pcall(callback, value)
		end
	end

	local p0 = span > 0 and math.clamp((default - minV) / span, 0, 1) or 0
	fill.Size = UDim2.new(p0, 0, 1, 0)
	if callback then
		pcall(callback, default)
	end

	local dragging = false
	bar.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			setFromX(input.Position.X)
		end
	end)
	connect(UIS.InputChanged, function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			setFromX(input.Position.X)
		end
	end)
	connect(UIS.InputEnded, function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end)
	return valLbl
end

-- نافذة الاختيار (Dropdown)
local picker = mk("Frame", {
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundColor3 = COL.side,
	BorderSizePixel = 0,
	Visible = false,
	ZIndex = 60,
}, host)
local pickerTitle = mk("TextLabel", {
	BackgroundTransparency = 1,
	Size = UDim2.new(1, 0, 0, 36),
	Text = "اختر",
	Font = Enum.Font.GothamBold,
	TextSize = 15,
	TextColor3 = COL.gold,
	TextXAlignment = Enum.TextXAlignment.Center,
	ZIndex = 61,
}, picker)
local pickerBack = mk("TextButton", {
	Position = UDim2.new(0, 8, 0, 6),
	Size = UDim2.fromOffset(46, 24),
	BackgroundColor3 = COL.card,
	BorderSizePixel = 0,
	Text = "رجوع",
	Font = Enum.Font.GothamBold,
	TextSize = 12,
	TextColor3 = COL.text,
	AutoButtonColor = false,
	ZIndex = 61,
}, picker)
corner(pickerBack, 6)

local pickerScroll = mk("ScrollingFrame", {
	Position = UDim2.new(0, 8, 0, 40),
	Size = UDim2.new(1, -16, 1, -48),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ScrollBarThickness = 4,
	CanvasSize = UDim2.new(0, 0, 0, 0),
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
	ZIndex = 61,
}, picker)
mk("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, pickerScroll)

local pickerCb = nil
local function openPicker(titleText, options, current, cb)
	pickerTitle.Text = titleText
	pickerCb = cb
	for _, ch in ipairs(pickerScroll:GetChildren()) do
		if ch:IsA("TextButton") then
			ch:Destroy()
		end
	end
	local i = 0
	for _, opt in ipairs(options) do
		i = i + 1
		local o = opt
		local isCur = (tostring(o) == tostring(current))
		local ob = mk("TextButton", {
			Size = UDim2.new(1, 0, 0, 32),
			BackgroundColor3 = isCur and COL.gold or COL.card,
			BorderSizePixel = 0,
			Text = tostring(o),
			Font = Enum.Font.GothamMedium,
			TextSize = 13,
			TextColor3 = isCur and Color3.fromRGB(25, 20, 5) or COL.text,
			AutoButtonColor = false,
			LayoutOrder = i,
			ZIndex = 62,
		}, pickerScroll)
		corner(ob, 6)
		ob.MouseButton1Click:Connect(function()
			picker.Visible = false
			if pickerCb then
				pcall(pickerCb, o)
			end
		end)
	end
	picker.Visible = true
end
pickerBack.MouseButton1Click:Connect(function()
	picker.Visible = false
end)

local function addDropdown(t, text, options, current, callback)
	local row = mk("TextButton", {
		Size = UDim2.new(1, -4, 0, 36),
		BackgroundColor3 = COL.card,
		BorderSizePixel = 0,
		Text = "",
		AutoButtonColor = false,
		LayoutOrder = nextOrder(t),
	}, t.page)
	corner(row, 8)
	local lbl = mk("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 10, 0, 0),
		Size = UDim2.new(1, -20, 1, 0),
		Text = text .. ": " .. tostring(current ~= "" and current or "—"),
		Font = Enum.Font.GothamMedium,
		TextSize = 13,
		TextColor3 = COL.text,
		TextXAlignment = Enum.TextXAlignment.Right,
	}, row)
	local chosen = current
	local opts = options
	row.MouseButton1Click:Connect(function()
		openPicker(text, opts, chosen, function(v)
			chosen = v
			lbl.Text = text .. ": " .. tostring(v)
			if callback then
				pcall(callback, v)
			end
		end)
	end)
	return {
		row = row,
		set = function(v)
			chosen = v
			lbl.Text = text .. ": " .. tostring(v)
		end,
		setOptions = function(list)
			opts = list
		end,
	}
end

local function addTextbox(t, placeholder, callback)
	local row = mk("Frame", {
		Size = UDim2.new(1, -4, 0, 36),
		BackgroundColor3 = COL.card,
		BorderSizePixel = 0,
		LayoutOrder = nextOrder(t),
	}, t.page)
	corner(row, 8)
	local box = mk("TextBox", {
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 56, 0, 0),
		Size = UDim2.new(1, -66, 1, 0),
		PlaceholderText = placeholder,
		Font = Enum.Font.Gotham,
		TextSize = 13,
		TextColor3 = COL.text,
		PlaceholderColor3 = COL.muted,
		TextXAlignment = Enum.TextXAlignment.Right,
		Text = "",
		ClearTextOnFocus = false,
	}, row)
	local go = mk("TextButton", {
		Position = UDim2.new(0, 8, 0, 5),
		Size = UDim2.fromOffset(42, 26),
		BackgroundColor3 = COL.gold,
		BorderSizePixel = 0,
		Text = "نفّذ",
		Font = Enum.Font.GothamBold,
		TextSize = 12,
		TextColor3 = Color3.fromRGB(25, 20, 5),
		AutoButtonColor = false,
	}, row)
	corner(go, 6)
	go.MouseButton1Click:Connect(function()
		local v = box.Text
		box.Text = ""
		if callback then
			task.spawn(function()
				pcall(callback, v)
			end)
		end
	end)
	box.FocusLost:Connect(function(enter)
		if enter and box.Text ~= "" then
			local v = box.Text
			box.Text = ""
			if callback then
				task.spawn(function()
					pcall(callback, v)
				end)
			end
		end
	end)
	return box
end

-- التبديل والحدود
local function setUIVisible(v)
	rootFrame.Visible = v
	floatBtn.Visible = not v
end
minBtn.MouseButton1Click:Connect(function()
	setUIVisible(false)
end)
closeBtn.MouseButton1Click:Connect(function()
	setUIVisible(false)
end)
floatBtn.MouseButton1Click:Connect(function()
	setUIVisible(true)
end)

-- سحب النافذة
local draggingFrame = false
local dragStart, startPos
header.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		draggingFrame = true
		dragStart = input.Position
		startPos = rootFrame.Position
	end
end)
connect(UIS.InputChanged, function(input)
	if draggingFrame and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		local d = input.Position - dragStart
		local sc = uiScale.Scale
		rootFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X / sc, startPos.Y.Scale, startPos.Y.Offset + d.Y / sc)
	end
end)
connect(UIS.InputEnded, function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		draggingFrame = false
	end
end)

-- سحب الزر العائم
local draggingFloat = false
floatBtn.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		draggingFloat = true
	end
end)
connect(UIS.InputChanged, function(input)
	if draggingFloat and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		floatBtn.Position = UDim2.new(0, input.Position.X - 27, 0, input.Position.Y - 27)
	end
end)
connect(UIS.InputEnded, function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		draggingFloat = false
	end
end)


-- ===================== محتويات التبويبات =====================
local UIx = {}

local function questFor(lv)
	local list = Quests[SEA]
	if not list then return nil end
	for _, q in ipairs(list) do
		if lv >= q.min and lv <= q.max then
			return q
		end
	end
	return list[#list]
end

-- ---------- 1. الرئيسية ----------
local tHome = tab("الرئيسية", "🏠")
UIx.status = addLabel(tHome, "جاري التحميل...", COL.text)
addSection(tHome, "السيرفر")
addButton(tHome, "إعادة الانضمام (Rejoin)", function()
	TeleportService:Teleport(game.PlaceId, lp)
end)
addButton(tHome, "تبديل سيرفر (Hop)", function()
	local ok = pcall(function()
		TeleportService:Teleport(game.PlaceId, lp)
	end)
	if not ok then
		toast("Blox Fruits Legend", "تعذر تبديل السيرفر")
	end
end)
addSection(tHome, "أوامر سريعة")
addButton(tHome, "تفعيل هاكي بوسو (Buso)", function()
	comm("Buso")
	equipWeapon()
	toast("Blox Fruits Legend", "تم تفعيل الهاكي ⚡")
end)
addButton(tHome, "إلغاء المهمة الحالية", function()
	comm("AbandonQuest")
	toast("Blox Fruits Legend", "تم إلغاء المهمة")
end)
addSection(tHome, "أمر Remote (متقدم)")
addTextbox(tHome, "مثال: GetInventory", function(txt)
	if txt and txt ~= "" then
		local parts = {}
		for w in string.gmatch(txt, "%S+") do
			parts[#parts + 1] = w
		end
		local res = comm(table.unpack(parts))
		toast("Blox Fruits Legend", "النتيجة: " .. tostring(res))
	end
end)

-- ---------- 2. التلفيل ----------
local tFarm = tab("التلفيل", "⚔️")
addSection(tFarm, "الفارم التلقائي")
addToggle(tFarm, "تفلّيل تلقائي (Auto Level)", S.autoLevel, function(v)
	S.autoLevel = v
end)
addToggle(tFarm, "إكمال المهمة تلقائياً", S.autoQuest, function(v)
	S.autoQuest = v
end)
UIx.questLabel = addLabel(tFarm, "المهمة: —", COL.gold)
addToggle(tFarm, "ضرب سريع (Fast Attack)", S.fastAttack, function(v)
	S.fastAttack = v
end)
addSlider(tFarm, "سرعة الضرب (ثانية)", 0.05, 0.5, S.fastDelay, function(v)
	S.fastDelay = v
end)
addToggle(tFarm, "هالة القتل (Kill Aura)", S.killAura, function(v)
	S.killAura = v
end)
addSlider(tFarm, "مدى الهالة", 10, 80, S.auraRadius, function(v)
	S.auraRadius = v
end)
addToggle(tFarm, "توقع الهالة (Aura Prediction)", S.auraPrediction, function(v)
	S.auraPrediction = v
end)
addToggle(tFarm, "إحضار الوحوش (Bring Mobs)", S.bringMobs, function(v)
	S.bringMobs = v
end)
addSection(tFarm, "السلاح والهاكي")
addToggle(tFarm, "تجهيز أفضل سلاح تلقائياً", S.autoEquip, function(v)
	S.autoEquip = v
end)
UIx.weaponDrop = addDropdown(tFarm, "اختر السلاح", {"auto"}, "auto", function(v)
	S.weapon = v
end)
addToggle(tFarm, "هاكي تلقائي (Buso)", S.autoHaki, function(v)
	S.autoHaki = v
end)
addSection(tFarm, "الجمع التلقائي")
addToggle(tFarm, "جمع الصناديق (Chest)", S.autoChest, function(v)
	S.autoChest = v
end)
addToggle(tFarm, "جمع الفواكه (Fruit)", S.autoFruit, function(v)
	S.autoFruit = v
end)
addSection(tFarm, "فارم المواد")
local matOpts = {}
for _, m in ipairs(Materials[SEA] or {}) do
	matOpts[#matOpts + 1] = m.name
end
S.material = matOpts[1] or ""
UIx.matDrop = addDropdown(tFarm, "اختر المادة", matOpts, S.material, function(v)
	S.material = v
end)
addToggle(tFarm, "فارم المادة المحددة", S.autoMaterial, function(v)
	S.autoMaterial = v
end)

-- ---------- 3. المهام ----------
local tQuest = tab("المهام", "📜")
addSection(tQuest, "المهمة الحالية")
UIx.questInfo = addLabel(tQuest, "المستوى: —", COL.text)
addButton(tQuest, "ابدأ مهمة المستوى الحالي", function()
	local q = questFor(lvl())
	if q then
		tpTo(q.pos)
		task.wait(0.6)
		comm("StartQuest", q.id, q.index)
		toast("Blox Fruits Legend", "بدأنا مهمة: " .. q.mob)
	end
end)
addButton(tQuest, "إلغاء المهمة", function()
	comm("AbandonQuest")
end)
addToggle(tQuest, "بدء المهام تلقائياً", S.autoQuest, function(v)
	S.autoQuest = v
end)
addSection(tQuest, "معلومات")
addLabel(tQuest, "السكربت يسحب الوحش المطلوب من المهمة الحالية ويضربه تلقائياً.", COL.muted)
addLabel(tQuest, "لو المستوى أعلى من 2725 انتقل لمهمة Grand Devotee تلقائياً.", COL.muted)

-- ---------- 4. البوسات ----------
local tBoss = tab("البوسات", "👹")
addSection(tBoss, "فارم البوس")
local function bossList()
	local list = {}
	local seen = {}
	local function add(n)
		if n and not seen[n] then
			seen[n] = true
			list[#list + 1] = n
		end
	end
	pcall(function()
		for _, v in ipairs(RS:GetChildren()) do
			if isBossModel(v) then
				add(v.Name)
			end
		end
	end)
	pcall(function()
		local ef = enemyFolder()
		if ef then
			for _, v in ipairs(ef:GetChildren()) do
				if isBossModel(v) then
					add(v.Name)
				end
			end
		end
	end)
	table.sort(list)
	return list
end
UIx.bossDrop = addDropdown(tBoss, "اختر البوس", bossList(), "", function(v)
	S.boss = v
end)
addButton(tBoss, "تحديث قائمة البوسات", function()
	UIx.bossDrop.setOptions(bossList())
	toast("Blox Fruits Legend", "تم تحديث القائمة")
end)
addToggle(tBoss, "فارم البوس المحدد", S.autoBoss, function(v)
	S.autoBoss = v
end)
addToggle(tBoss, "فارم كل البوسات", S.autoAllBoss, function(v)
	S.autoAllBoss = v
end)
addToggle(tBoss, "صائد النخبة (Elite Hunter)", S.autoElite, function(v)
	S.autoElite = v
end)
UIx.bossLabel = addLabel(tBoss, "البوس المحدد: —", COL.gold)

-- ---------- 5. الأحداث ----------
local tEvent = tab("الأحداث", "🌋")
addSection(tEvent, "حدث البركان / الجزيرة القديمة")
addToggle(tEvent, "هجوم حدث البركان تلقائياً", S.volcano, function(v)
	S.volcano = v
end)
addToggle(tEvent, "جمع عظام الديناصور", S.dinoBones, function(v)
	S.dinoBones = v
end)
addToggle(tEvent, "جمع بيض التنين", S.dragonEggs, function(v)
	S.dragonEggs = v
end)
addSection(tEvent, "أحداث الجزر")
addToggle(tEvent, "كيتسوني (Kitsune) تلقائي", S.kitsune, function(v)
	S.kitsune = v
end)
addToggle(tEvent, "سوكونا (Sukuna Bowl) تلقائي", S.sukuna, function(v)
	S.sukuna = v
end)
addToggle(tEvent, "يين يانغ (YinYang) تلقائي", S.yinyang, function(v)
	S.yinyang = v
end)
addToggle(tEvent, "جزيرة السراب (Mirage Island)", S.mirage, function(v)
	S.mirage = v
end)
addLabel(tEvent, "الأنظمة تشغّل الانتقال والهجوم على وحوش الحدث تلقائياً.", COL.muted)

-- ---------- 6. البحر ----------
local tSea = tab("البحر", "🌊")
addSection(tSea, "أحداث البحر")
addToggle(tSea, "هجوم الوحوش البحرية تلقائياً", S.seaAttack, function(v)
	S.seaAttack = v
end)
addToggle(tSea, "ركوب القارب تلقائياً (Press F)", S.pressF, function(v)
	S.pressF = v
end)
addToggle(tSea, "إبحار القارب تلقائياً", S.autoSail, function(v)
	S.autoSail = v
end)
addSlider(tSea, "سرعة القارب", 100, 700, S.shipSpeed, function(v)
	S.shipSpeed = v
end)
addToggle(tSea, "نو كليب القارب (No Clip Ship)", S.shipNoclip, function(v)
	S.shipNoclip = v
end)

-- ---------- 7. الغارات ----------
local tRaid = tab("الغارات", "🏰")
addSection(tRaid, "الغارة (Raid)")
addDropdown(tRaid, "اختر فاكهة الغارة", RaidChips, "Flame", function(v)
	S.raidChip = v
end)
addToggle(tRaid, "شراء شريحة الغارة تلقائياً", S.autoBuyChip, function(v)
	S.autoBuyChip = v
end)
addToggle(tRaid, "بدء الغارة تلقائياً", S.autoStartRaid, function(v)
	S.autoStartRaid = v
end)
addToggle(tRaid, "قتل داخل الغارة تلقائياً", S.autoRaid, function(v)
	S.autoRaid = v
end)
addSection(tRaid, "استيقاظ الفاكهة")
addButton(tRaid, "فحص حالة الاستيقاظ", function()
	local r = comm("Awakener", "Check")
	toast("Blox Fruits Legend", "النتيجة: " .. tostring(r))
end)
addButton(tRaid, "استيقاظ الفاكهة (Awaken)", function()
	comm("Awakener", "Awaken")
	toast("Blox Fruits Legend", "تم إرسال طلب الاستيقاظ")
end)

-- ---------- 8. الإسب ----------
local tEsp = tab("الإسب", "👁️")
addSection(tEsp, "عرض العناصر (ESP)")
addToggle(tEsp, "اللاعبون", S.espPlayers, function(v)
	S.espPlayers = v
end)
addToggle(tEsp, "الأعداء", S.espEnemies, function(v)
	S.espEnemies = v
end)
addToggle(tEsp, "البوسات", S.espBoss, function(v)
	S.espBoss = v
end)
addToggle(tEsp, "الفواكه", S.espFruits, function(v)
	S.espFruits = v
end)
addToggle(tEsp, "الصناديق", S.espChest, function(v)
	S.espChest = v
end)
addToggle(tEsp, "الـ NPC", S.espNpcs, function(v)
	S.espNpcs = v
end)
addSlider(tEsp, "أقصى مسافة للعرض", 200, 20000, S.espRange, function(v)
	S.espRange = v
end)

-- ---------- 9. اللاعب ----------
local tPlayer = tab("اللاعب", "🥊")
addSection(tPlayer, "الحركة")
addSlider(tPlayer, "سرعة المشي", 16, 300, S.walkSpeed, function(v)
	S.walkSpeed = v
end)
addSlider(tPlayer, "قوة القفز", 50, 500, S.jumpPower, function(v)
	S.jumpPower = v
end)
addToggle(tPlayer, "نو كليب (Noclip)", S.noclip, function(v)
	S.noclip = v
end)
addToggle(tPlayer, "قفز لا نهائي", S.infJump, function(v)
	S.infJump = v
end)
addToggle(tPlayer, "طيران (Fly)", S.fly, function(v)
	S.fly = v
end)
addSlider(tPlayer, "سرعة الطيران", 40, 400, S.flySpeed, function(v)
	S.flySpeed = v
end)
addToggle(tPlayer, "مضاد الخمول (Anti AFK)", S.antiAfk, function(v)
	S.antiAfk = v
end)
addSection(tPlayer, "لاعبون")
local function playerList()
	local list = {}
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= lp then
			list[#list + 1] = p.Name
		end
	end
	return list
end
UIx.playerDrop = addDropdown(tPlayer, "اختر لاعباً", playerList(), "", function(v)
	S.tpPlayer = v
end)
addButton(tPlayer, "انتقل إلى اللاعب", function()
	local p = Players:FindFirstChild(S.tpPlayer)
	if p and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
		tpTo(p.Character.HumanoidRootPart.Position + Vector3.new(0, 5, 0))
	end
end)
addButton(tPlayer, "راقب اللاعب (Spectate)", function()
	local p = Players:FindFirstChild(S.tpPlayer)
	if p and p.Character and p.Character:FindFirstChildOfClass("Humanoid") then
		S.spectate = p.Name
		if WS.CurrentCamera then
			WS.CurrentCamera.CameraSubject = p.Character:FindFirstChildOfClass("Humanoid")
		end
	end
end)
addButton(tPlayer, "إلغاء المراقبة", function()
	S.spectate = ""
	local h = hum()
	if h and WS.CurrentCamera then
		WS.CurrentCamera.CameraSubject = h
	end
end)
addButton(tPlayer, "تحديث قائمة اللاعبين", function()
	UIx.playerDrop.setOptions(playerList())
end)
addToggle(tPlayer, "مهاجمة اللاعب المحدد تلقائياً (PvP)", false, function(v)
	S.attackPlayer = v
end)
addSection(tPlayer, "نقاط الإحصائيات")
UIx.statDrop = addDropdown(tPlayer, "اختر الإحصائية", StatList, "Melee", function(v)
	S.autoStat = v
end)
addSlider(tPlayer, "عدد النقاط كل مرة", 1, 100, S.autoStatAmount, function(v)
	S.autoStatAmount = v
end)
addToggle(tPlayer, "توزيع النقاط تلقائياً", false, function(v)
	if v and S.autoStat == "" then
		S.autoStat = "Melee"
	end
	S.autoStatOn = v
end)
addButton(tPlayer, "إعادة توزيع النقاط", function()
	comm("Bones", "Buy", 1, 2)
end)

-- ---------- 10. الانتقال ----------
local tTp = tab("الانتقال", "🗺️")
addSection(tTp, "الانتقال بين الجزر")
local function islandOptions()
	local list = {}
	local seen = {}
	local function add(n)
		if n and not seen[n] then
			seen[n] = true
			list[#list + 1] = n
		end
	end
	local map = WS:FindFirstChild("Map")
	if map then
		for _, ch in ipairs(map:GetChildren()) do
			if ch:IsA("Model") or ch:IsA("BasePart") then
				add(ch.Name)
			end
		end
	end
	for _, n in ipairs(ExtraIslands[SEA] or {}) do
		add(n)
	end
	local base = Islands[SEA]
	if base then
		for n, _ in pairs(base) do
			add(n)
		end
	end
	table.sort(list)
	return list
end
UIx.islandDrop = addDropdown(tTp, "اختر الجزيرة", islandOptions(), "", function(v)
	S.island = v
end)
addButton(tTp, "انتقل إلى الجزيرة", function()
	local name = S.island
	if not name or name == "" then
		toast("Blox Fruits Legend", "اختر جزيرة أولاً")
		return
	end
	local map = WS:FindFirstChild("Map")
	local model = map and map:FindFirstChild(name, true)
	if model then
		if model:IsA("Model") then
			local ok, cf = pcall(function()
				return model:GetBoundingBox()
			end)
			if ok and cf then
				tpTo(cf.Position + Vector3.new(0, 10, 0))
				return
			end
		elseif model:IsA("BasePart") then
			tpTo(model.Position + Vector3.new(0, 10, 0))
			return
		end
	end
	local base = Islands[SEA]
	if base and base[name] then
		tpTo(base[name])
		return
	end
	toast("Blox Fruits Legend", "إحداثيات هذه الجزيرة غير متوفرة")
end)
addButton(tTp, "تحديث قائمة الجزر", function()
	UIx.islandDrop.setOptions(islandOptions())
end)
addSection(tTp, "بحار عالم بلوك فروتس")
addButton(tTp, "الذهاب إلى البحر الأول", function()
	comm("TravelMain")
end)
addButton(tTp, "الذهاب إلى البحر الثاني", function()
	comm("TravelDressrosa")
end)
addButton(tTp, "الذهاب إلى البحر الثالث", function()
	comm("TravelZou")
end)

-- ---------- 11. الإعدادات ----------
local tSet = tab("الإعدادات", "⚙️")
addSection(tSet, "الواجهة")
addSlider(tSet, "حجم الواجهة", 70, 130, math.floor(S.uiScale * 100), function(v)
	S.uiScale = v / 100
	fitScreen()
end)
addSection(tSet, "الإعدادات")
addButton(tSet, "حفظ الإعدادات", function()
	if type(writefile) == "function" then
		local ok = pcall(function()
			writefile("BFLegend_Config.json", HttpService:JSONEncode(S))
		end)
		if ok then
			toast("Blox Fruits Legend", "تم حفظ الإعدادات ✅")
		end
	else
		toast("Blox Fruits Legend", "الحفظ غير متاح في هذا المنفذ")
	end
end)
addButton(tSet, "تحميل الإعدادات", function()
	if type(readfile) == "function" and type(isfile) == "function" and isfile("BFLegend_Config.json") then
		local ok, data = pcall(function()
			return HttpService:JSONDecode(readfile("BFLegend_Config.json"))
		end)
		if ok and type(data) == "table" then
			for k, v in pairs(data) do
				if S[k] ~= nil then
					S[k] = v
				end
			end
			toast("Blox Fruits Legend", "تم تحميل الإعدادات ✅")
		end
	else
		toast("Blox Fruits Legend", "لا يوجد ملف محفوظ")
	end
end)
addButton(tSet, "إخفاء الواجهة", function()
	setUIVisible(false)
end)
addLabel(tSet, "اضغط زر BF العائم لإعادة فتح القائمة.", COL.muted)
addLabel(tSet, "الإصدار: Legend 2.0 • عربي", COL.gold)

-- ---------- 12. صائد الفواكه ----------
local tFruit = tab("الفواكه", "🍇")
addSection(tFruit, "صائد الفواكه (Fruit Sniper)")
local FruitNames = {
	"Rocket", "Spin", "Chop", "Spring", "Bomb", "Smoke", "Spike", "Flame", "Ice", "Sand",
	"Dark", "Eagle", "Diamond", "Light", "Rubber", "Ghost", "Magma", "Quake", "Buddha", "Love",
	"Spider", "Sound", "Phoenix", "Portal", "Rumble", "Pain", "Blizzard", "Creation", "Gravity",
	"Mammoth", "T-Rex", "Dough", "Shadow", "Venom", "Control", "Spirit", "Dragon", "Leopard",
	"Kitsune", "Gas", "Magnet",
}
addDropdown(tFruit, "اختر الفاكهة", FruitNames, "Dragon", function(v)
	S.fruitTarget = v
end)
addToggle(tFruit, "مراقبة الظهور + انتقال تلقائي", false, function(v)
	S.fruitSniper = v
end)
addLabel(tFruit, "يراقب ظهور الفاكهة المحددة على الأرض ويخبرك فوراً.", COL.muted)

-- ---------- 13. المهارات ----------
local tSkill = tab("المهارات", "✨")
addSection(tSkill, "تفعيل المهارات تلقائياً")
addToggle(tSkill, "تشغيل كل المهارات (Z X C V)", false, function(v)
	S.autoSkills = v
end)
addToggle(tSkill, "مهارة Z", true, function(v)
	S.skillZ = v
end)
addToggle(tSkill, "مهارة X", true, function(v)
	S.skillX = v
end)
addToggle(tSkill, "مهارة C", true, function(v)
	S.skillC = v
end)
addToggle(tSkill, "مهارة V", true, function(v)
	S.skillV = v
end)
addSlider(tSkill, "الفاصل بين المهارات", 0.1, 2, 0.3, function(v)
	S.skillDelay = v
end)

-- ---------- 14. المتجر ----------
local tShop = tab("المتجر", "🛒")
addSection(tShop, "شراء أنماط قتال")
addButton(tShop, "شراء Black Leg (ركلة سوداء)", function()
	comm("BuyBlackLeg")
	toast("Blox Fruits Legend", "تم إرسال طلب الشراء")
end)
addButton(tShop, "شراء Fishman Karate", function()
	comm("BuyFishmanKarate")
	toast("Blox Fruits Legend", "تم إرسال طلب الشراء")
end)
addButton(tShop, "شراء Death Step", function()
	comm("BuyDeathStep")
	toast("Blox Fruits Legend", "تم إرسال طلب الشراء")
end)
addButton(tShop, "شراء Electric Claw", function()
	comm("BuyElectricClaw")
	toast("Blox Fruits Legend", "تم إرسال طلب الشراء")
end)
addButton(tShop, "شراء Sharkman Karate", function()
	comm("BuySharkmanKarate")
	toast("Blox Fruits Legend", "تم إرسال طلب الشراء")
end)
addButton(tShop, "شراء Dragon Talon", function()
	comm("BuyDragonTalon")
	toast("Blox Fruits Legend", "تم إرسال طلب الشراء")
end)
addButton(tShop, "شراء Superhuman", function()
	comm("BuySuperhuman")
	toast("Blox Fruits Legend", "تم إرسال طلب الشراء")
end)
addButton(tShop, "شراء Godhuman", function()
	comm("BuyGodhuman")
	toast("Blox Fruits Legend", "تم إرسال طلب الشراء")
end)


-- ===================== الحلقات التلقائية =====================
local function questVisible()
	local ok, vis = pcall(function()
		local p = lp:FindFirstChild("PlayerGui")
		local m = p and p:FindFirstChild("Main")
		local q = m and m:FindFirstChild("Quest")
		if not q or not q:IsA("GuiObject") then return false end
		return q.Visible
	end)
	return ok and vis
end

local function questTitleText()
	local ok, txt = pcall(function()
		local p = lp:FindFirstChild("PlayerGui")
		local m = p and p:FindFirstChild("Main")
		local q = m and m:FindFirstChild("Quest")
		local c = q and q:FindFirstChild("Container")
		local t = c and c:FindFirstChild("QuestTitle")
		local lbl = t and t:FindFirstChild("Title")
		return lbl and lbl.Text or ""
	end)
	return ok and tostring(txt) or ""
end

local lastQuestStart = 0
local questGoneSince = nil

local function farmTick()
	local r = root()
	if not r then return end
	local lv = lvl()
	local q = questFor(lv)
	if not q then return end
	if questVisible() then
		questGoneSince = nil
		local title = questTitleText()
		if title ~= "" and not title:lower():find(q.mob:lower(), 1, true) then
			if os.clock() - lastQuestStart > 4 then
				lastQuestStart = os.clock()
				comm("AbandonQuest")
			end
			return
		end
		local mob = findMob(q.mob)
		if mob then
			local hrp = mob:FindFirstChild("HumanoidRootPart")
			local h = mob:FindFirstChildOfClass("Humanoid")
			if hrp and h and h.Health > 0 then
				equipWeapon()
				buso()
				local pos = hrp.Position + Vector3.new(0, 14, 4)
				goTo(pos)
				hitEnemies(hrp.Position, 80, q.mob)
				if S.fastAttack then
					clickAttack()
				end
				return
			end
		end
		goTo(q.pos)
		return
	end
	if not questGoneSince then
		questGoneSince = os.clock()
	end
	if os.clock() - questGoneSince > 1.2 and os.clock() - lastQuestStart > 4 then
		lastQuestStart = os.clock()
		equipWeapon()
		buso()
		if S.autoQuest then
			local qPos = vecOf(q.pos)
			if qPos and (qPos - r.Position).Magnitude > 150 then
				goTo(qPos)
			end
			comm("StartQuest", q.id, q.index)
		end
	end
end

task.spawn(function()
	while not STOP.stopped do
		task.wait(0.1)
		if S.autoLevel then
			local ok, err = pcall(farmTick)
			if not ok then
				warn("BFLegend farm:", err)
			end
		end
	end
end)

-- هالة القتل
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.1)
		if S.killAura and alive() then
			pcall(function()
				local r = root()
				if not r then return end
				equipWeapon()
				buso()
				local center = r.Position
				if S.auraPrediction then
					center = center + r.CFrame.LookVector * (S.auraRadius * 0.35)
				end
				local hit = hitEnemies(center, S.auraRadius)
				if not hit then
					clickAttack()
				end
			end)
		end
	end
end)

-- الضرب السريع
task.spawn(function()
	while not STOP.stopped do
		task.wait(S.fastDelay)
		if S.fastAttack and alive() and not S.killAura then
			pcall(function()
				equipWeapon()
				clickAttack()
			end)
		end
	end
end)

-- إحضار الوحوش
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.25)
		if S.bringMobs and alive() then
			pcall(function()
				local r = root()
				local ef = enemyFolder()
				if not r or not ef then return end
				local i = 0
				for _, m in ipairs(ef:GetChildren()) do
					if i >= 15 then break end
					local hrp = m:FindFirstChild("HumanoidRootPart")
					local h = m:FindFirstChildOfClass("Humanoid")
					if hrp and h and h.Health > 0 then
						local d = (hrp.Position - r.Position).Magnitude
						if d < 350 and d > 25 then
							i = i + 1
							hrp.CFrame = r.CFrame * CFrame.new(i * 2, 2, 6)
						end
					end
				end
			end)
		end
	end
end)

-- جمع الصناديق
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.8)
		if S.autoChest and alive() then
			pcall(function()
				local map = WS:FindFirstChild("Map")
				local part = findNearestByName({"chest"}, 4000, map or WS)
				if part then
					goTo(part.Position + Vector3.new(0, 4, 0))
					touchPart(part)
					local prompt = part:FindFirstChildWhichIsA("ProximityPrompt", true)
					if prompt then firePrompt(prompt) end
				end
			end)
		end
	end
end)

-- جمع الفواكه
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.8)
		if S.autoFruit and alive() then
			pcall(function()
				for _, v in ipairs(WS:GetChildren()) do
					if v:IsA("Tool") and string.find(v.Name, "Fruit", 1, true) then
						local handle = v:FindFirstChild("Handle")
						if handle then
							goTo(handle.Position + Vector3.new(0, 4, 0))
							touchPart(handle)
							break
						end
					end
				end
			end)
		end
	end
end)

-- جمع المادة المحددة
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.4)
		if S.autoMaterial and alive() and S.material ~= "" then
			pcall(function()
				for _, m in ipairs(Materials[SEA] or {}) do
					if m.name == S.material then
						local mob = findMob(m.mob)
						if mob then
							attackMob(mob, 14)
						else
							goTo(m.pos)
						end
						return
					end
				end
			end)
		end
	end
end)

-- البوس المحدد
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.2)
		if S.autoBoss and alive() and S.boss ~= "" then
			pcall(function()
				local mob = findMob(S.boss)
				if mob then
					attackMob(mob, 14)
					return
				end
				for _, v in ipairs(RS:GetChildren()) do
					if v.Name == S.boss then
						local hrp = v:FindFirstChild("HumanoidRootPart")
						if hrp then
							goTo(hrp.CFrame.Position + Vector3.new(0, 12, 0))
						end
						return
					end
				end
			end)
		end
	end
end)

-- كل البوسات
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.3)
		if S.autoAllBoss and alive() then
			pcall(function()
				local ef = enemyFolder()
				if ef then
					for _, m in ipairs(ef:GetChildren()) do
						if isBossModel(m) then
							local h = m:FindFirstChildOfClass("Humanoid")
							if h and h.Health > 0 then
								attackMob(m, 14)
								return
							end
						end
					end
				end
				for _, v in ipairs(RS:GetChildren()) do
					if isBossModel(v) then
						local hrp = v:FindFirstChild("HumanoidRootPart")
						if hrp then
							goTo(hrp.CFrame.Position + Vector3.new(0, 12, 0))
							return
						end
					end
				end
			end)
		end
	end
end)

-- صائد النخبة
local lastElite = 0
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.5)
		if S.autoElite and alive() then
			pcall(function()
				if os.clock() - lastElite > 5 then
					lastElite = os.clock()
					comm("EliteHunter")
				end
				local ef = enemyFolder()
				if ef then
					for _, m in ipairs(ef:GetChildren()) do
						local n = m.Name:lower()
						if n:find("elite", 1, true) or n:find("hunter", 1, true) then
							local h = m:FindFirstChildOfClass("Humanoid")
							if h and h.Health > 0 then
								attackMob(m, 14)
								return
							end
						end
					end
				end
			end)
		end
	end
end)

-- هجوم وحوش أحداث (بركان / كيتسوني / سوكونا / يين يانغ / سراب)
local function eventTick()
	local ef = enemyFolder()
	if not ef then return end
	local keys = {}
	if S.volcano then
		for _, k in ipairs({"volcano", "prehistoric", "dino", "tyrant", "lava", "stone", "hideous"}) do
			keys[#keys + 1] = k
		end
	end
	if S.kitsune then
		keys[#keys + 1] = "kitsune"
	end
	if S.sukuna then
		keys[#keys + 1] = "sukuna"
	end
	if S.yinyang then
		keys[#keys + 1] = "yin"
		keys[#keys + 1] = "yang"
	end
	if S.mirage then
		keys[#keys + 1] = "mirage"
	end
	if #keys == 0 then return end
	for _, m in ipairs(ef:GetChildren()) do
		local n = m.Name:lower()
		for _, k in ipairs(keys) do
			if n:find(k, 1, true) then
				local h = m:FindFirstChildOfClass("Humanoid")
				if h and h.Health > 0 then
					attackMob(m, 14)
					return
				end
			end
		end
	end
end

task.spawn(function()
	while not STOP.stopped do
		task.wait(0.4)
		if alive() then
			pcall(eventTick)
		end
	end
end)

-- جمع عظام الديناصور / بيض التنين / الجمر
task.spawn(function()
	while not STOP.stopped do
		task.wait(1)
		if (S.dinoBones or S.dragonEggs) and alive() then
			pcall(function()
				local keys = {}
				if S.dinoBones then
					keys[#keys + 1] = "dino bone"
					keys[#keys + 1] = "bone"
					keys[#keys + 1] = "stony"
				end
				if S.dragonEggs then
					keys[#keys + 1] = "dragon egg"
					keys[#keys + 1] = "egg"
					keys[#keys + 1] = "ember"
				end
				local part = findNearestByName(keys, 6000, WS)
				if part then
					goTo(part.Position + Vector3.new(0, 4, 0))
					touchPart(part)
				end
			end)
		end
	end
end)

-- أحداث البحر
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.3)
		if S.seaAttack and alive() then
			pcall(function()
				local sf = seaFolder()
				if not sf then return end
				for _, m in ipairs(sf:GetChildren()) do
					local part = m:FindFirstChild("HumanoidRootPart") or m:FindFirstChildWhichIsA("BasePart", true)
					if part then
						local pos = part.Position
						goTo(pos + Vector3.new(0, 28, 0), 420)
						local h = m:FindFirstChildOfClass("Humanoid")
						if h and h.Health > 0 then
							equipWeapon()
							buso()
							hitEnemies(pos, 140)
							if S.fastAttack then clickAttack() end
						end
						return
					end
				end
			end)
		end
	end
end)

-- القارب: الركوب / السرعة / النو كليب / الإبحار
local function getBoat()
	local h = hum()
	if h and h.SeatPart then
		return h.SeatPart.Parent
	end
	return nil
end

local function pressKey(kc)
	pcall(function()
		local VIM = game:GetService("VirtualInputManager")
		VIM:SendKeyEvent(true, kc, false, game)
		task.wait(0.05)
		VIM:SendKeyEvent(false, kc, false, game)
	end)
end

local lastPress = 0
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.3)
		if alive() then
			pcall(function()
				if S.pressF and not getBoat() then
					if os.clock() - lastPress > 1.2 then
						lastPress = os.clock()
						local bp = findNearestByName({"boat"}, 300, WS)
						if bp then
							pressKey(Enum.KeyCode.F)
						end
					end
				end
				local boat = getBoat()
				if boat then
					local h = hum()
					if h and h.SeatPart and h.SeatPart:IsA("VehicleSeat") then
						h.SeatPart.MaxSpeed = S.shipSpeed
					end
					if S.shipNoclip then
						for _, p in ipairs(boat:GetDescendants()) do
							if p:IsA("BasePart") then p.CanCollide = false end
						end
					end
					if S.autoSail then
						local sf = seaFolder()
						local target = nil
						if sf then
							for _, m in ipairs(sf:GetChildren()) do
								local bp = m:FindFirstChildWhichIsA("BasePart", true)
								if bp then
									target = bp.Position
									break
								end
							end
						end
						if target then
							local bp = boat:FindFirstChild("HumanoidRootPart") or boat:FindFirstChildWhichIsA("BasePart", true)
							if bp then
								bp.CFrame = CFrame.new(target + Vector3.new(0, 30, 0))
							end
						end
					end
				end
			end)
		end
	end
end)

-- الغارات: شراء الشريحة / بدء الغارة / القتل
local lastChip = 0
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.5)
		if S.autoBuyChip and alive() then
			if os.clock() - lastChip > 1.5 then
				lastChip = os.clock()
				pcall(function()
					comm("RaidsNpc", "Select", S.raidChip)
				end)
			end
		end
	end
end)

task.spawn(function()
	while not STOP.stopped do
		task.wait(0.8)
		if S.autoStartRaid and alive() then
			pcall(function()
				local bp = backpack()
				local c = char()
				local chip = (bp and bp:FindFirstChild("Special Microchip")) or (c and c:FindFirstChild("Special Microchip"))
				if chip then
					local map = WS:FindFirstChild("Map")
					local summon = map and map:FindFirstChild("RaidSummon2", true)
					if summon and type(fireclickdetector) == "function" then
						for _, d in ipairs(summon:GetDescendants()) do
							if d:IsA("ClickDetector") then
								pcall(fireclickdetector, d)
							end
						end
					end
				end
			end)
		end
	end
end)

task.spawn(function()
	while not STOP.stopped do
		task.wait(0.3)
		if S.autoRaid and alive() then
			pcall(function()
				local r = root()
				if not r then return end
				local hit = hitEnemies(r.Position, 160)
				if hit then
					equipWeapon()
					buso()
					return
				end
				local wo = WS:FindFirstChild("_WorldOrigin")
				local loc = wo and wo:FindFirstChild("Locations")
				if loc then
					for _, isl in ipairs(loc:GetChildren()) do
						local part = isl:FindFirstChildWhichIsA("BasePart", true) or (isl:IsA("BasePart") and isl)
						if part and isl.Name:find("Island", 1, true) then
							local d = (part.Position - r.Position).Magnitude
							if d > 60 then
								tpTo(part.Position + Vector3.new(0, 5, 0))
							end
							break
						end
					end
				end
			end)
		end
	end
end)

-- صائد الفواكه (Fruit Sniper)
local lastFruitNotif = 0
task.spawn(function()
	while not STOP.stopped do
		task.wait(1)
		if S.fruitSniper and alive() and S.fruitTarget and S.fruitTarget ~= "" then
			pcall(function()
				for _, v in ipairs(WS:GetChildren()) do
					if v:IsA("Tool") and string.find(v.Name, "Fruit", 1, true) then
						local nm = string.lower(v.Name)
						if string.find(nm, string.lower(S.fruitTarget), 1, true) then
							local hn = v:FindFirstChild("Handle")
							if hn then
								if os.clock() - lastFruitNotif > 10 then
									lastFruitNotif = os.clock()
									toast("Blox Fruits Legend", "ظهرت فاكهة: " .. v.Name .. " 🍇")
								end
								goTo(hn.Position + Vector3.new(0, 4, 0))
								touchPart(hn)
								return
							end
						end
					end
				end
			end)
		end
	end
end)

-- تشغيل المهارات تلقائياً
task.spawn(function()
	while not STOP.stopped do
		task.wait(S.skillDelay)
		if S.autoSkills and alive() then
			pcall(function()
				equipWeapon()
				if S.skillZ then pressKey(Enum.KeyCode.Z) end
				if S.skillX then pressKey(Enum.KeyCode.X) end
				if S.skillC then pressKey(Enum.KeyCode.C) end
				if S.skillV then pressKey(Enum.KeyCode.V) end
			end)
		end
	end
end)

-- ضرب اللاعب المحدد (PvP)
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.15)
		if S.attackPlayer and alive() and S.tpPlayer ~= "" then
			pcall(function()
				local p = Players:FindFirstChild(S.tpPlayer)
				if p and p.Character then
					local hrp = p.Character:FindFirstChild("HumanoidRootPart")
					local h = p.Character:FindFirstChildOfClass("Humanoid")
					if hrp and h and h.Health > 0 then
						goTo(hrp.Position + Vector3.new(0, 8, 0), 420)
						equipWeapon()
						buso()
						clickAttack()
					end
				end
			end)
		end
	end
end)


-- ===================== الإسب =====================
local espTracked = {}
local lastChestScan = 0
local chestCache = {}

local function espDestroy(key)
	local it = espTracked[key]
	if it then
		pcall(function()
			if it.bb then it.bb:Destroy() end
			if it.hl then it.hl:Destroy() end
		end)
		espTracked[key] = nil
	end
end

local function espEnsure(part, text, color)
	local it = espTracked[part]
	if not it then
		local bb = Instance.new("BillboardGui")
		bb.Name = "BFL_ESP"
		bb.Size = UDim2.fromOffset(170, 30)
		bb.StudsOffset = Vector3.new(0, 3.5, 0)
		bb.AlwaysOnTop = true
		bb.Adornee = part
		bb.Parent = part
		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.new(1, 0, 1, 0)
		lbl.BackgroundTransparency = 1
		lbl.Text = text
		lbl.Font = Enum.Font.GothamBold
		lbl.TextSize = 13
		lbl.TextColor3 = color
		lbl.TextStrokeTransparency = 0.3
		lbl.Parent = bb
		local hl = nil
		pcall(function()
			hl = Instance.new("Highlight")
			local targetAdornee = part
			if part.Parent and (part.Parent:IsA("Model") or part.Parent:IsA("Tool")) and part.Parent ~= WS and part.Parent.Name ~= "Map" then
				targetAdornee = part.Parent
			end
			hl.Adornee = targetAdornee
			hl.FillColor = color
			hl.OutlineColor = color
			hl.FillTransparency = 0.65
			hl.OutlineTransparency = 0.1
			hl.Parent = part
		end)
		it = {bb = bb, label = lbl, hl = hl}
		espTracked[part] = it
	end
	it.label.Text = text
	return it
end

local function espTick()
	local r = root()
	if not r then return end
	local rp = r.Position
	local maxD = S.espRange
	local used = {}

	local function handle(inst, pos, name, color)
		local d = (pos - rp).Magnitude
		if d <= maxD then
			used[inst] = true
			espEnsure(inst, name .. " [" .. tostring(math.floor(d)) .. "]", color)
		end
	end

	if S.espEnemies or S.espBoss then
		local ef = enemyFolder()
		if ef then
			for _, m in ipairs(ef:GetChildren()) do
				local hrp = m:FindFirstChild("HumanoidRootPart")
				if hrp then
					local isBoss = isBossModel(m)
					if (isBoss and S.espBoss) or (not isBoss and S.espEnemies) then
						handle(hrp, hrp.Position, m.Name, isBoss and Color3.fromRGB(255, 85, 85) or Color3.fromRGB(255, 185, 65))
					end
				end
			end
		end
	end

	if S.espPlayers then
		for _, p in ipairs(Players:GetPlayers()) do
			if p ~= lp and p.Character then
				local hrp = p.Character:FindFirstChild("HumanoidRootPart")
				if hrp then
					handle(hrp, hrp.Position, p.Name, Color3.fromRGB(90, 200, 255))
				end
			end
		end
	end

	if S.espFruits then
		for _, v in ipairs(WS:GetChildren()) do
			if v:IsA("Tool") and string.find(v.Name, "Fruit", 1, true) then
				local h = v:FindFirstChild("Handle")
				if h then
					handle(h, h.Position, v.Name, Color3.fromRGB(255, 95, 220))
				end
			end
		end
	end

	if S.espChest then
		if os.clock() - lastChestScan > 4 then
			lastChestScan = os.clock()
			chestCache = {}
			local map = WS:FindFirstChild("Map")
			if map then
				for _, d in ipairs(map:GetDescendants()) do
					if d:IsA("BasePart") and string.find(string.lower(d.Name), "chest", 1, true) then
						chestCache[#chestCache + 1] = d
					end
				end
			end
		end
		for _, d in ipairs(chestCache) do
			if d.Parent then
				handle(d, d.Position, "صندوق", Color3.fromRGB(255, 215, 80))
			end
		end
	end

	if S.espNpcs then
		local nf = WS:FindFirstChild("NPCs")
		if nf then
			for _, m in ipairs(nf:GetChildren()) do
				local hrp = m:FindFirstChild("HumanoidRootPart")
				if hrp then
					handle(hrp, hrp.Position, m.Name, Color3.fromRGB(120, 255, 140))
				end
			end
		end
	end

	local toRemove = {}
	for k, _ in pairs(espTracked) do
		if not used[k] then
			toRemove[#toRemove + 1] = k
		end
	end
	for _, k in ipairs(toRemove) do
		espDestroy(k)
	end
end

task.spawn(function()
	while not STOP.stopped do
		task.wait(0.65)
		local any = S.espPlayers or S.espEnemies or S.espBoss or S.espFruits or S.espChest or S.espNpcs
		if any and alive() then
			pcall(espTick)
		elseif not any and next(espTracked) ~= nil then
			local keys = {}
			for key in pairs(espTracked) do keys[#keys + 1] = key end
			for _, k in ipairs(keys) do
				espDestroy(k)
			end
		end
	end
end)

-- ===================== الحركة واللاعب =====================
-- سرعة / قفز
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.3)
		if alive() then
			pcall(function()
				local h = hum()
				if h then
					if not getBoat() then
						h.WalkSpeed = S.walkSpeed
					end
					h.UseJumpPower = true
					h.JumpPower = S.jumpPower
				end
			end)
		end
	end
end)

-- نو كليب
connect(RunService.Stepped, function()
	if S.noclip and lp.Character then
		pcall(function()
			for _, p in ipairs(lp.Character:GetDescendants()) do
				if p:IsA("BasePart") then
					p.CanCollide = false
				end
			end
		end)
	end
end)

-- قفز لا نهائي
connect(UIS.JumpRequest, function()
	if S.infJump then
		local h = hum()
		if h then
			pcall(function()
				h:ChangeState(Enum.HumanoidStateType.Jumping)
			end)
		end
	end
end)

-- مضاد الخمول
task.spawn(function()
	while not STOP.stopped do
		task.wait(45)
		if S.antiAfk then
			pcall(function()
				VirtualUser:CaptureController()
				VirtualUser:ClickButton1(Vector2.new(100, 100))
			end)
		end
	end
end)

-- توزيع النقاط تلقائياً
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.3)
		if S.autoStatOn and S.autoStat and S.autoStat ~= "" then
			pcall(function()
				comm("AddPoint", S.autoStat, S.autoStatAmount)
			end)
		end
	end
end)

-- طيران
connect(RunService.RenderStepped, function()
	if S.fly and alive() then
		local r = root()
		if not r then return end
		if not flyBV or flyBV.Parent ~= r then
			stopFly()
			pcall(function()
				flyBV = Instance.new("BodyVelocity")
				flyBV.Name = "BFLFly"
				flyBV.MaxForce = Vector3.new(1e5, 1e5, 1e5)
				flyBV.Velocity = Vector3.zero
				flyBV.Parent = r
				flyBG = Instance.new("BodyGyro")
				flyBG.Name = "BFLFlyG"
				flyBG.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
				flyBG.P = 1e4
				flyBG.Parent = r
			end)
		end
		if flyBV and flyBG then
			local cam = WS.CurrentCamera
			local h = hum()
			local dir = Vector3.zero
			if h then
				dir = h.MoveDirection * S.flySpeed
			end
			if UIS:IsKeyDown(Enum.KeyCode.Space) then
				dir = dir + Vector3.new(0, S.flySpeed, 0)
			end
			if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then
				dir = dir - Vector3.new(0, S.flySpeed, 0)
			end
			flyBV.Velocity = dir
			if cam then
				flyBG.CFrame = cam.CFrame
			end
		end
	else
		if flyBV or flyBG then
			stopFly()
		end
	end
end)

-- المراقبة
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.5)
		if S.spectate ~= "" then
			pcall(function()
				local p = Players:FindFirstChild(S.spectate)
				local cam = WS.CurrentCamera
				if p and p.Character and p.Character:FindFirstChildOfClass("Humanoid") and cam then
					cam.CameraSubject = p.Character:FindFirstChildOfClass("Humanoid")
				end
			end)
		end
	end
end)

-- ===================== تحديث الواجهة =====================
local lastWeaponScan = 0

local function statusTick()
	local lv = lvl()
	local exp, beli = "?", 0
	pcall(function()
		exp = tostring(lp.Data.Exp.Value)
		beli = lp.Data.Money.Value
	end)
	UIx.status.Text = string.format("🎯 المستوى: %d   ✨ الخبرة: %s   💰 العملات: %s", lv, exp, tostring(beli))
	local q = questFor(lv)
	if q then
		UIx.questLabel.Text = "المهمة: " .. q.mob .. "  (مستوى " .. tostring(q.min) .. ")"
		UIx.questInfo.Text = "المستوى: " .. tostring(lv) .. "  |  المطلوب: " .. q.mob
	end
	UIx.bossLabel.Text = "البوس المحدد: " .. ((S.boss ~= "" and S.boss) or "—")
end

task.spawn(function()
	while not STOP.stopped do
		task.wait(0.6)
		pcall(statusTick)
		if os.clock() - lastWeaponScan > 4 then
			lastWeaponScan = os.clock()
			pcall(function()
				local list = {"auto"}
				local bag = backpack()
				if bag then
					for _, t in ipairs(bag:GetChildren()) do
						if t:IsA("Tool") then
							list[#list + 1] = t.Name
						end
					end
				end
				UIx.weaponDrop.setOptions(list)
			end)
		end
	end
end)

-- تقرير أخير
toast("Blox Fruits Legend", "تم التحميل ✅ اضغط زر BF لفتح القائمة (عربي/أسطوري)")
