--[[
	⚔️ BLOX FRUITS LEGEND — أسطورة الفواكه (النسخة المحدثة الاحترافية)
	▶ يعمل على البحر الأول / الثاني / الثالث
	▶ يدعم: التلفيل الذكي فوق البوت + تجميع الوحوش + انتظار الرسبون + جامع الفواكه (مباشر / طيران) + أوامر Redz وأكثر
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
local Lighting = game:GetService("Lighting")
local lp = Players.LocalPlayer

local SEA = ({
	[2753915549] = 1, [85211729168715] = 1,
	[4442272183] = 2, [79091703265657] = 2,
	[7449423635] = 3, [100117331123089] = 3,
})[game.PlaceId]

local noNotify = false

local function toast(title, text)
	if noNotify then return end
	pcall(function()
		StarterGui:SetCore("SendNotification", {Title = title, Text = text, Duration = 5})
	end)
end

if not SEA then
	toast("Blox Fruits Legend", "هذا السكربت يعمل داخل لعبة Blox Fruits فقط")
	return
end

-- ===================== تنظيف النسخة السابقة =====================
local genv = (getgenv and getgenv()) or _G
if genv.__BFLegendStop then
	pcall(genv.__BFLegendStop)
end
pcall(function()
	local playerPg = lp:FindFirstChild("PlayerGui")
	local oldGui = playerPg and playerPg:FindFirstChild("BFLegendUI")
	if oldGui then oldGui:Destroy() end
	local oldWhite = playerPg and playerPg:FindFirstChild("BFLWhiteScreen")
	if oldWhite then oldWhite:Destroy() end
	for _, d in ipairs(WS:GetDescendants()) do
		if d.Name == "BFL_ESP" then d:Destroy() end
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

local Runtime = {
	activeTween = nil,
	isMoving = false,
	isFarmingHover = false,
	hoverPos = nil,
	lastMobPos = nil,
	lastMobName = "",
	flyBV = nil,
	flyBG = nil,
	farmBV = nil,
	waterPart = nil,
}

local function stopFly()
	if Runtime.flyBV then
		pcall(function() Runtime.flyBV:Destroy() end)
		Runtime.flyBV = nil
	end
	if Runtime.flyBG then
		pcall(function() Runtime.flyBG:Destroy() end)
		Runtime.flyBG = nil
	end
end

local function stopFarmHold()
	Runtime.isFarmingHover = false
	Runtime.hoverPos = nil
	if Runtime.farmBV then
		pcall(function() Runtime.farmBV:Destroy() end)
		Runtime.farmBV = nil
	end
end

local function cancelMove()
	Runtime.isMoving = false
	if Runtime.activeTween then
		pcall(function() Runtime.activeTween:Cancel() end)
		Runtime.activeTween = nil
	end
end

genv.__BFLegendStop = function()
	STOP.stopped = true
	cancelMove()
	stopFarmHold()
	stopFly()
	if Runtime.waterPart then
		pcall(function() Runtime.waterPart:Destroy() end)
		Runtime.waterPart = nil
	end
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
	-- التلفيل والفارم
	autoLevel = false,
	autoQuest = true,
	farmMode = "فوق الوحش",
	farmHeight = 18,
	tweenSpeed = 320,
	fastAttack = true,
	fastDelay = 0.08,
	killAura = false,
	auraRadius = 35,
	auraPrediction = true,
	bringMobs = true,
	autoEquip = true,
	weapon = "auto",
	autoHaki = true,
	autoKen = false,
	autoRaceV3 = false,
	autoRaceV4 = false,
	autoChest = false,
	autoChestTP = false,
	autoMaterial = false,
	material = "",
	-- فارم إضافي (Redz)
	autoFactory = false,
	autoPirateRaid = false,
	autoCakePrince = false,
	autoBones = false,
	-- الفواكه
	autoFruitTP = false,
	autoFruitFly = false,
	autoStoreFruit = false,
	autoRandomFruit = false,
	fruitTarget = "Dragon",
	fruitSniper = false,
	fruitSniperTP = false,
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
	espFlowers = false,
	espBerries = false,
	espRange = 5000,
	-- اللاعب
	walkSpeed = 16,
	jumpPower = 50,
	noclip = false,
	infJump = false,
	walkOnWater = false,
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
	-- المهارات
	autoSkills = false,
	skillZ = true,
	skillX = true,
	skillC = true,
	skillV = true,
	skillF = false,
	skillDelay = 0.3,
	-- PvP
	attackPlayer = false,
	-- الإعدادات
	uiScale = 1,
	whiteScreen = false,
	-- فارم إضافي
	autoNearest = false,
	autoBerry = false,
	berryHop = false,
	farmMob = "",
	autoFarmMob = false,
	farmIsland = "",
	autoFarmIsland = false,
	eliteHop = false,
	autoIndra = false,
	autoKillIndra = false,
	autoSummonCakePrince = false,
	doughKingHop = false,
	acceptBoneQuest = false,
	autoRandomBone = false,
	autoTyrant = false,
	autoSummonTyrant = false,
	bossAcceptQuest = false,
	-- ماستري
	masteryTool = "سيف",
	masteryHealthPct = 70,
	masteryZ = true,
	masteryX = true,
	masteryC = true,
	masteryV = false,
	masteryF = false,
	autoMasteryFruit = false,
	autoMasteryGun = false,
	autoMasterySword = false,
	-- إعدادات إضافية
	autoHop = false,
	hopDelay = 20,
	autoSpawn = false,
	autoSpinHaki = false,
	safeMode = false,
	removeVFX = false,
	disableNotify = false,
	-- الصيد
	fishRod = "Fishing Rod",
	fishBait = "Basic Bait",
	autoBuyRod = false,
	autoFishing = false,
	autoSellFish = false,
	autoCatch = false,
	autoCompleteFishQuest = false,
	autoOpenChestNPC = false,
	-- مهام وأغراض
	itemQuest = "",
	autoCDK = false,
	autoTTK = false,
	autoRengoku = false,
	autoAccessory = false,
	accessory = "",
	autoGun = false,
	gun = "",
	autoOther = false,
	otherItem = "",
	autoObsV2 = false,
	-- البحر الإضافي
	autoPressW = false,
	seaZone = "",
	autoBuyBoat = false,
	autoShark = false,
	seaCraft = "",
	autoSeaCraft = false,
	autoAzureEmber = false,
	autoFrozenDim = false,
	-- البركان والعرق
	autoDojo = false,
	autoDragonHunter = false,
	autoDracoTrial = false,
	autoVolcanoCraft = false,
	autoVolcanicMagnet = false,
	autoDriveVolcano = false,
	autoGolem = false,
	autoCollectGear = false,
	autoRaceV2 = false,
	autoTrialV4 = false,
	autoPullLever = false,
	-- إسب إضافي
	espIsland = false,
	espSword = false,
	espMirage = false,
	espGear = false,
	espSea = false,
	espDealer = false,
	-- غارة / لاو / دانجون
	autoNextIsland = false,
	raidGetFruit = false,
	autoLaw = false,
	autoStartLaw = false,
	autoKillLaw = false,
	autoDungeon = false,
	-- لاعب المهمة
	questPlayer = "",
	autoKillPlayerQuest = false,
	autoAcceptPlayerQuest = false,
	autoSafeZone = false,
	-- انتقال إضافي
	portal = "",
	npc = "",
}

-- ===================== أدوات مساعدة =====================
local function comm(...)
	local args = {...}
	local ok, res = pcall(function()
		return CommF:InvokeServer(table.unpack(args))
	end)
	if ok then return res end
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
	local ok, v = pcall(function() return lp.Data.Level.Value end)
	if ok and type(v) == "number" then return v end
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
	elseif typeof(p) == "CFrame" then
		return p.Position
	elseif typeof(p) == "Vector3" then
		return p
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

-- انتقال سلس بالطيران (بدون انتقال آني نهائياً)
local function goTo(target, speed, stopCheck)
	if STOP.stopped then return false end
	local r = root()
	if not r then return false end
	local pos = vecOf(target)
	if not pos then return false end

	local d = (pos - r.Position).Magnitude
	if d <= 8 then
		r.CFrame = CFrame.new(pos)
		return true
	end

	cancelMove()
	Runtime.isMoving = true

	local spd = math.max(50, speed or S.tweenSpeed or 320)
	local dur = math.max(0.05, d / spd)
	local t = TweenService:Create(r, TweenInfo.new(dur, Enum.EasingStyle.Linear), {CFrame = CFrame.new(pos)})
	Runtime.activeTween = t

	local finished = false
	local conn
	conn = t.Completed:Connect(function()
		finished = true
	end)

	t:Play()
	while not finished do
		if STOP.stopped or not alive() or (stopCheck and stopCheck()) then
			pcall(function() t:Cancel() end)
			if conn then conn:Disconnect() end
			if Runtime.activeTween == t then Runtime.activeTween = nil end
			Runtime.isMoving = false
			return false
		end
		local cr = root()
		if cr then
			cr.AssemblyLinearVelocity = Vector3.zero
			cr.AssemblyAngularVelocity = Vector3.zero
		end
		task.wait(0.05)
	end

	if conn then conn:Disconnect() end
	if Runtime.activeTween == t then Runtime.activeTween = nil end
	Runtime.isMoving = false
	return true
end

-- انتقال آني مباشر (للجزر / اللاعبين / جامع الفواكه المباشر فقط)
local function tpTo(target)
	cancelMove()
	local r = root()
	if not r then return end
	local pos = vecOf(target)
	if not pos then return end
	pcall(function()
		r.AssemblyLinearVelocity = Vector3.zero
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
		local t = (backpack() and backpack():FindFirstChild(S.weapon)) or c:FindFirstChild(S.weapon)
		if t and t:IsA("Tool") then
			pcall(function() h:EquipTool(t) end)
			return
		end
	end
	if not S.autoEquip and not force then return end
	if cur and isMelee(cur) then return end
	local bag = backpack()
	if bag then
		for _, t in ipairs(bag:GetChildren()) do
			if t:IsA("Tool") and isMelee(t) then
				pcall(function() h:EquipTool(t) end)
				return
			end
		end
	end
end

local lastBuso = 0
local function buso()
	if not S.autoHaki then return end
	local c = lp.Character
	if not c then return end
	if not c:FindFirstChild("HasBuso") and os.clock() - lastBuso > 1.5 then
		lastBuso = os.clock()
		comm("Buso")
	end
end

-- ضرب الأعداء مباشرة (RegisterAttack + RegisterHit)
local function hitEnemies(centerPos, radius, namePrefix)
	if not (RegisterAttack and RegisterHit) then
		return false
	end
	local r = root()
	if not r then return false end
	local ef = enemyFolder()
	if not ef then return false end
	local center = centerPos or r.Position
	local rad = radius or 75
	local hits, primary, closest = {}, nil, math.huge
	local lowPrefix = namePrefix and namePrefix:lower() or nil
	for _, m in ipairs(ef:GetChildren()) do
		if m:IsA("Model") and (not lowPrefix or m.Name:lower():find(lowPrefix, 1, true)) then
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

local function findMob(name, refPos, maxDist)
	if not name or name == "" then return nil end
	local ef = enemyFolder()
	if not ef then return nil end
	local r = root()
	local origin = refPos or (r and r.Position)
	local low = name:lower()
	local bestPrefix, bdPrefix = nil, math.huge
	local bestAny, bdAny = nil, math.huge
	for _, m in ipairs(ef:GetChildren()) do
		if m:IsA("Model") then
			local h = m:FindFirstChildOfClass("Humanoid")
			local hrp = m:FindFirstChild("HumanoidRootPart")
			if h and hrp and h.Health > 0 then
				local nl = m.Name:lower()
				local d = origin and (hrp.Position - origin).Magnitude or 0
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

-- تجميع الوحوش في نقطة واحدة (Bring Mobs)
local function bringMobsAround(targetPos, nameFilter, radius)
	if not S.bringMobs or not targetPos then return end
	local ef = enemyFolder()
	if not ef then return end
	local rad = radius or 320
	local lowFilter = nameFilter and nameFilter:lower() or nil
	pcall(function()
		if type(sethiddenproperty) == "function" then
			sethiddenproperty(lp, "SimulationRadius", math.huge)
		end
	end)
	local count = 0
	for _, m in ipairs(ef:GetChildren()) do
		if count >= 20 then break end
		if m:IsA("Model") and (not lowFilter or m.Name:lower():find(lowFilter, 1, true)) then
			local hrp = m:FindFirstChild("HumanoidRootPart")
			local h = m:FindFirstChildOfClass("Humanoid")
			if hrp and h and h.Health > 0 then
				local d = (hrp.Position - targetPos).Magnitude
				if d <= rad then
					count = count + 1
					pcall(function()
						hrp.CanCollide = false
						hrp.CFrame = CFrame.new(targetPos)
						hrp.AssemblyLinearVelocity = Vector3.zero
						hrp.AssemblyAngularVelocity = Vector3.zero
						if h.WalkSpeed ~= 0 then h.WalkSpeed = 0 end
						if h.JumpPower ~= 0 then h.JumpPower = 0 end
					end)
				end
			end
		end
	end
end

local function getFarmOffset()
	local h = S.farmHeight or 18
	if S.farmMode == "تحت الوحش" then
		return Vector3.new(0, -h, 0)
	elseif S.farmMode == "خلف الوحش" then
		return Vector3.new(0, 4, h)
	end
	return Vector3.new(0, h, 0)
end

-- اقتراب سلس + تثبيت فوق الوحش + ضرب
local function attackMob(mob, customOffsetY)
	if not mob or not mob.Parent then return end
	local hrp = mob:FindFirstChild("HumanoidRootPart")
	local h = mob:FindFirstChildOfClass("Humanoid")
	if not hrp or not h or h.Health <= 0 then return end
	local offset = customOffsetY and Vector3.new(0, customOffsetY, 0) or getFarmOffset()
	local targetPos = hrp.Position + offset
	Runtime.hoverPos = targetPos
	Runtime.isFarmingHover = true
	local r = root()
	if r and (r.Position - targetPos).Magnitude > 14 then
		goTo(targetPos)
	elseif r then
		r.CFrame = CFrame.new(targetPos)
	end
	equipWeapon()
	buso()
	if not hitEnemies(hrp.Position, 85, mob.Name) then
		clickAttack()
	elseif S.fastAttack then
		clickAttack()
	end
end

local function touchPart(part, useTweenFallback)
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
		if useTweenFallback then
			goTo(part.Position)
		else
			tpTo(part.Position)
		end
	end
end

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

local function findNearestByName(names, maxDist, rootFolder)
	local r = root()
	if not r then return nil end
	local best, bd = nil, maxDist or math.huge
	local function match(n)
		local nl = n:lower()
		for _, key in ipairs(names) do
			if nl:find(key:lower(), 1, true) then return true end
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

-- البحث عن الفواكه الموجودة في الماب
local function findNearestFruit()
	local r = root()
	if not r then return nil, nil end
	local bestFruit, bestHandle, bestDist = nil, nil, math.huge
	for _, v in ipairs(WS:GetChildren()) do
		local isFruitTool = v:IsA("Tool") and string.find(v.Name:lower(), "fruit", 1, true)
		local isFruitModel = v:IsA("Model") and string.find(v.Name:lower(), "fruit", 1, true)
		if isFruitTool or isFruitModel then
			local handle = v:FindFirstChild("Handle") or v:FindFirstChildWhichIsA("BasePart", true)
			if handle then
				local d = (handle.Position - r.Position).Magnitude
				if d < bestDist then
					bestDist = d
					bestFruit = v
					bestHandle = handle
				end
			end
		end
	end
	return bestFruit, bestHandle
end

-- البحث عن نقطة رسبون الوحش في الخريطة
local function findEnemySpawnPos(mobName)
	local wo = WS:FindFirstChild("_WorldOrigin")
	local spawns = wo and wo:FindFirstChild("EnemySpawns")
	if not spawns or not mobName then return nil end
	local low = mobName:lower()
	for _, sp in ipairs(spawns:GetChildren()) do
		if sp:IsA("BasePart") and sp.Name:lower():find(low, 1, true) then
			return sp.Position
		end
	end
	return nil
end

-- ===================== بيانات المهام والجزر =====================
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
    ["WindMill"] = {979.79,16.51,1429.04},
    ["Marine"] = {-2566.42,6.85,2045.25},
    ["Middle Town"] = {-690.33,15.09,1582.23},
    ["Jungle"] = {-1612.79,36.85,149.12},
    ["Pirate Village"] = {-1181.30,4.75,3803.54},
    ["Desert"] = {944.15,20.91,4373.30},
    ["Snow Island"] = {1347.80,104.66,-1319.73},
    ["MarineFord"] = {-4914.82,50.96,4281.02},
    ["Colosseum"] = {-1427.62,7.28,-2792.77},
    ["Sky Island 1"] = {-4869.10,733.46,-2667.01},
    ["Sky Island 2"] = {-4607.82,872.54,-1667.55},
    ["Sky Island 3"] = {-7894.61,5547.14,-380.29},
    ["Prison"] = {4875.33,5.65,734.85},
    ["Magma Village"] = {-5247.71,12.88,8504.96},
    ["Under Water Island"] = {61163.85,11.67,1819.78},
    ["Fountain City"] = {5127.12,59.50,4105.44},
    ["Shank Room"] = {-1442.16,29.87,-28.35},
    ["Mob Island"] = {-2850.20,7.39,5354.99},
  },
  [2] = {
    ["The Cafe"] = {-380.47,77.22,255.82},
    ["Frist Spot"] = {-11.31,29.27,2771.52},
    ["Dark Area"] = {3780.03,22.65,-3498.58},
    ["Flamingo Mansion"] = {-483.73,332.03,595.32},
    ["Flamingo Room"] = {2284.41,15.15,875.72},
    ["Green Zone"] = {-2448.53,73.01,-3210.63},
    ["Factory"] = {424.12,211.16,-427.54},
    ["Colossuim"] = {-1503.62,219.79,1369.31},
    ["Zombie Island"] = {-5622.03,492.19,-781.78},
    ["Two Snow Mountain"] = {753.14,408.23,-5274.61},
    ["Punk Hazard"] = {-6127.65,15.95,-5040.28},
    ["Cursed Ship"] = {923.40,125.05,32885.87},
    ["Ice Castle"] = {6148.41,294.38,-6741.11},
    ["Forgotten Island"] = {-3032.76,317.89,-10075.37},
    ["Ussop Island"] = {4816.86,8.45,2863.81},
    ["Mini Sky Island"] = {-288.74,49326.31,-35248.59},
  },
  [3] = {
    ["Mansion"] = {-12471.16,374.94,-7551.67},
    ["Port Town"] = {-290.73,6.72,5343.55},
    ["Great Tree"] = {2681.27,1682.80,-7190.98},
    ["Castle On The Sea"] = {-5074.45,314.51,-2991.05},
    ["MiniSky"] = {-260.65,49325.80,-35253.57},
    ["Hydra Island"] = {5228.88,604.23,345.04},
    ["Floating Turtle"] = {-13274.52,531.82,-7579.22},
    ["Haunted Castle"] = {-9515.37,164.00,5786.06},
    ["Ice Cream Island"] = {-902.56,79.93,-10988.84},
    ["Peanut Island"] = {-2062.74,50.47,-10232.56},
    ["Cake Island"] = {-1884.77,19.32,-11666.89},
    ["Noname Island(New)"] = {231.74,25.33,-12199.05},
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
local FruitNames = {
	"Rocket", "Spin", "Chop", "Spring", "Bomb", "Smoke", "Spike", "Flame", "Ice", "Sand",
	"Dark", "Eagle", "Diamond", "Light", "Rubber", "Ghost", "Magma", "Quake", "Buddha", "Love",
	"Spider", "Sound", "Phoenix", "Portal", "Rumble", "Pain", "Blizzard", "Creation", "Gravity",
	"Mammoth", "T-Rex", "Dough", "Shadow", "Venom", "Control", "Spirit", "Dragon", "Leopard",
	"Kitsune", "Gas", "Magnet",
}
local RedeemCodes = {
	"KITT_RESET", "Sub2CaptainMaui", "kittgaming", "Sub2Fer999", "Enyu_is_Pro",
	"Magicbus", "JCWK", "Starcodeheo", "Bluxxy", "fudd10_v2", "SUB2GAMERROBOT_EXP1",
	"Sub2NoobMaster123", "Sub2UncleKizaru", "Sub2Daigrock", "Axiore", "TantaiGaming",
	"StrawHatMaine", "Sub2OfficialNoobie", "Fudd10", "Bignews", "TheGreatAce",
	"EARN_FRUITS", "FIGHT4FRUIT", "NOEXPLOITER", "NOOB2ADMIN", "CODESLIDE", "ADMINHACKED",
}

local Rods = {"Fishing Rod", "Bronze Rod", "Iron Rod", "Coral Rod", "Sunken Rod", "Mythical Rod", "Leviathan Rod", "Magnet Rod"}
local Baits = {"Basic Bait", "Apple Bait", "Golden Bait", "Bread Bait", "Shrimp Bait", "Truffle Bait", "Mystery Bait", "Shark Bait"}
local Accessories = {"Black Cape", "Swordsman Hat", "Tomoe Ring", "Pale Scarf", "Swan Glasses", "Dark Coat", "Lei", "Valkyrie Helmet", "Bandanna", "Pretty Helmet", "Skeleton Key"}
local Guns = {"Slingshot", "Musket", "Flintlock", "Refined Slingshot", "Cannon", "Refined Musket", "Refined Flintlock", "Bazooka", "Acidum Rifle", "Kabucha", "Serpent Bow", "Soul Guitar", "Skull Guitar"}
local Swords = {"Katana", "Cutlass", "Iron Machete", "Dual Katana", "Shark Saw", "Twin Hooks", "Pipe", "Soul Cane", "Jitte", "Triple Katana", "Dual-Headed Blade", "Wando", "Bisento", "Pole (2nd Form)", "Saddi", "Shisui", "Rengoku", "Koko", "Saber", "Trident", "Tushita", "Yama", "Cursed Dual Katana", "Dark Blade", "True Triple Katana"}
local LegendarySwords = {"Wando", "Bisento", "Pole (2nd Form)", "Saddi", "Shisui", "Rengoku", "Koko", "Saber", "Trident", "Tushita", "Yama", "Cursed Dual Katana", "Dark Blade", "True Triple Katana"}
local SeaZones = {"Zone 1", "Zone 2", "Zone 3", "Zone 4", "Zone 5", "Zone 6"}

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

local function questFor(lv)
	local list = Quests[SEA]
	if not list then return nil end
	for _, q in ipairs(list) do
		if lv >= q.min and lv <= q.max then return q end
	end
	return list[#list]
end

local function storeFruitTool(tool)
	if not tool then return end
	local name = tool.Name:gsub(" Fruit", "")
	local candidates = {
		name .. "-" .. name,
		name,
		tool.Name,
	}
	for _, id in ipairs(candidates) do
		local res = comm("StoreFruit", id, tool)
		if res then return true end
	end
	return false
end

local function serverHop(lowPlayers)
	local ok, err = pcall(function()
		local url = "https://games.roblox.com/v1/games/" .. tostring(game.PlaceId) .. "/servers/Public?sortOrder=" .. (lowPlayers and "Asc" or "Desc") .. "&limit=100"
		local body = game:HttpGet(url)
		local data = HttpService:JSONDecode(body)
		if data and data.data then
			for _, srv in ipairs(data.data) do
				if srv.id ~= game.JobId and srv.playing < srv.maxPlayers then
					TeleportService:TeleportToPlaceInstance(game.PlaceId, srv.id, lp)
					return
				end
			end
		end
		TeleportService:Teleport(game.PlaceId, lp)
	end)
	if not ok then
		toast("Blox Fruits Legend", "تعذر تبديل السيرفر: " .. tostring(err))
	end
end

-- البحث عن NPC بالاسم
local function findNPCByName(name)
	if not name or name == "" then return nil end
	local nf = WS:FindFirstChild("NPCs")
	if not nf then return nil end
	local low = name:lower()
	for _, m in ipairs(nf:GetChildren()) do
		if m:IsA("Model") and m.Name:lower():find(low, 1, true) then
			return m
		end
	end
	return nil
end

-- أقرب عدو حي بدون تحديد اسم
local function findNearestEnemy(refPos, maxDist)
	local ef = enemyFolder()
	if not ef then return nil end
	local r = root()
	local origin = refPos or (r and r.Position)
	local best, bd = nil, maxDist or math.huge
	for _, m in ipairs(ef:GetChildren()) do
		if m:IsA("Model") then
			local h = m:FindFirstChildOfClass("Humanoid")
			local hrp = m:FindFirstChild("HumanoidRootPart")
			if h and hrp and h.Health > 0 then
				local d = origin and (hrp.Position - origin).Magnitude or 0
				if d < bd then
					bd = d
					best = m
				end
			end
		end
	end
	return best
end

-- ضغط جميع ClickDetectors داخل نموذج/جزء
local function fireClickDetectors(parent)
	if not parent or type(fireclickdetector) ~= "function" then return end
	for _, d in ipairs(parent:GetDescendants()) do
		if d:IsA("ClickDetector") then
			pcall(function() fireclickdetector(d) end)
		end
	end
end

-- البحث عن أداة في الحقيبة أو الشخصية
local function getTool(name)
	local c = char()
	local b = backpack()
	if c then
		local t = c:FindFirstChild(name)
		if t and t:IsA("Tool") then return t end
	end
	if b then
		local t = b:FindFirstChild(name)
		if t and t:IsA("Tool") then return t end
	end
	return nil
end

-- تجهيز أداة بالاسم
local function equipTool(name)
	local t = getTool(name)
	if t then
		local h = hum()
		if h then pcall(function() h:EquipTool(t) end) end
	end
end

-- البحث عن أقرب عنصر باسم مطابق داخل الخريطة (مع إرجاع الجزء والنموذج)
local function findNearestModelByName(names, maxDist, rootFolder)
	local r = root()
	if not r then return nil end
	local best, bd = nil, maxDist or math.huge
	local function match(n)
		local nl = n:lower()
		for _, key in ipairs(names) do
			if nl:find(key:lower(), 1, true) then return true end
		end
		return false
	end
	local queue = {rootFolder or WS}
	local visited = 0
	while #queue > 0 and visited < 5000 do
		local cur = table.remove(queue)
		visited = visited + 1
		for _, ch in ipairs(cur:GetChildren()) do
			if ch:IsA("Model") then
				if match(ch.Name) then
					local hrp = ch:FindFirstChild("HumanoidRootPart") or ch:FindFirstChildWhichIsA("BasePart", true)
					if hrp and hrp:IsA("BasePart") then
						local d = (hrp.Position - r.Position).Magnitude
						if d < bd then
							bd = d
							best = ch
						end
					end
				end
				queue[#queue + 1] = ch
			elseif ch:IsA("Folder") then
				queue[#queue + 1] = ch
			end
		end
	end
	return best
end

-- ===================== بناء الواجهة =====================
local UI = {}
do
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
		for k, v in pairs(props) do o[k] = v end
		if parent then o.Parent = parent end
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
		Size = UDim2.fromOffset(660, 470),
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
	UI.fitScreen = fitScreen
	fitScreen()
	task.spawn(function()
		while not STOP.stopped do
			task.wait(1)
			pcall(fitScreen)
		end
	end)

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
		Text = "⚔️ أسطورة الفواكه — Blox Fruits Legend Pro",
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
		PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8),
		PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8),
	}, side)

	local host = mk("Frame", {
		Size = UDim2.new(1, -162, 1, 0),
		BackgroundTransparency = 1,
	}, body)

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

	local function setUIVisible(v)
		rootFrame.Visible = v
		floatBtn.Visible = not v
	end
	UI.setUIVisible = setUIVisible
	minBtn.MouseButton1Click:Connect(function() setUIVisible(false) end)
	closeBtn.MouseButton1Click:Connect(function() setUIVisible(false) end)
	floatBtn.MouseButton1Click:Connect(function() setUIVisible(true) end)

	local draggingFrame, dragStart, startPos = false, nil, nil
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

	function UI.tab(name, icon)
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
			PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 40),
			PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10),
		}, page)
		local t = {name = name, btn = btn, page = page, order = 0}
		tabs[#tabs + 1] = t
		btn.MouseButton1Click:Connect(function() selectTab(t) end)
		if #tabs == 1 then selectTab(t) end
		return t
	end

	local function nextOrder(t)
		t.order = t.order + 1
		return t.order
	end

	function UI.section(t, text)
		local f = mk("Frame", {Size = UDim2.new(1, -4, 0, 30), BackgroundTransparency = 1, LayoutOrder = nextOrder(t)}, t.page)
		mk("TextLabel", {
			BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 22),
			Text = "✦ " .. text, Font = Enum.Font.GothamBold, TextSize = 15,
			TextColor3 = COL.gold, TextXAlignment = Enum.TextXAlignment.Right,
		}, f)
		mk("Frame", {
			Size = UDim2.new(0, 54, 0, 2), Position = UDim2.new(1, -54, 0, 25),
			BackgroundColor3 = COL.gold, BackgroundTransparency = 0.35, BorderSizePixel = 0,
		}, f)
		return f
	end

	function UI.label(t, text, color)
		return mk("TextLabel", {
			Size = UDim2.new(1, -4, 0, 22), BackgroundTransparency = 1,
			Text = text, Font = Enum.Font.Gotham, TextSize = 12,
			TextColor3 = color or COL.muted, TextXAlignment = Enum.TextXAlignment.Right,
			LayoutOrder = nextOrder(t),
		}, t.page)
	end

	function UI.toggle(t, text, state, callback)
		local row = mk("TextButton", {
			Size = UDim2.new(1, -4, 0, 36), BackgroundColor3 = COL.card,
			BorderSizePixel = 0, Text = "", AutoButtonColor = false, LayoutOrder = nextOrder(t),
		}, t.page)
		corner(row, 8)
		mk("TextLabel", {
			BackgroundTransparency = 1, Position = UDim2.new(0, 8, 0, 0),
			Size = UDim2.new(1, -62, 1, 0), Text = text,
			Font = Enum.Font.GothamMedium, TextSize = 13, TextColor3 = COL.text,
			TextXAlignment = Enum.TextXAlignment.Right,
		}, row)
		local sw = mk("Frame", {
			Position = UDim2.new(0, 10, 0.5, -11), Size = UDim2.fromOffset(42, 22),
			BackgroundColor3 = COL.card2, BorderSizePixel = 0,
		}, row)
		corner(sw, 11)
		stroke(sw, COL.muted, 1, 0.75)
		local knob = mk("Frame", {
			Size = UDim2.fromOffset(16, 16), Position = UDim2.new(0, 3, 0.5, -8),
			BackgroundColor3 = COL.muted, BorderSizePixel = 0,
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
					if not ok then warn("BFLegend:", err) end
				end)
			end
		end
		row.MouseButton1Click:Connect(function() set(not on, true) end)
		return set
	end

	function UI.button(t, text, callback)
		local b = mk("TextButton", {
			Size = UDim2.new(1, -4, 0, 34), BackgroundColor3 = COL.card,
			BorderSizePixel = 0, Text = text, Font = Enum.Font.GothamBold,
			TextSize = 13, TextColor3 = COL.gold2, AutoButtonColor = false,
			LayoutOrder = nextOrder(t),
		}, t.page)
		corner(b, 8)
		stroke(b, COL.gold, 1, 0.72)
		b.MouseEnter:Connect(function() b.BackgroundColor3 = COL.card2 end)
		b.MouseLeave:Connect(function() b.BackgroundColor3 = COL.card end)
		b.MouseButton1Click:Connect(function()
			task.spawn(function()
				local ok, err = pcall(callback)
				if not ok then warn("BFLegend:", err) end
			end)
		end)
		return b
	end

	function UI.slider(t, text, minV, maxV, default, callback)
		local row = mk("Frame", {
			Size = UDim2.new(1, -4, 0, 52), BackgroundColor3 = COL.card,
			BorderSizePixel = 0, LayoutOrder = nextOrder(t),
		}, t.page)
		corner(row, 8)
		mk("TextLabel", {
			BackgroundTransparency = 1, Position = UDim2.new(0, 44, 0, 5),
			Size = UDim2.new(1, -54, 0, 18), Text = text,
			Font = Enum.Font.GothamMedium, TextSize = 12, TextColor3 = COL.text,
			TextXAlignment = Enum.TextXAlignment.Right,
		}, row)
		local valLbl = mk("TextLabel", {
			BackgroundTransparency = 1, Position = UDim2.new(0, 10, 0, 5),
			Size = UDim2.fromOffset(40, 18), Text = tostring(default),
			Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = COL.gold,
			TextXAlignment = Enum.TextXAlignment.Left,
		}, row)
		local bar = mk("Frame", {
			Position = UDim2.new(0, 12, 1, -18), Size = UDim2.new(1, -24, 0, 8),
			BackgroundColor3 = COL.card2, BorderSizePixel = 0,
		}, row)
		corner(bar, 4)
		local fill = mk("Frame", {Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = COL.gold, BorderSizePixel = 0}, bar)
		corner(fill, 4)
		local span = maxV - minV
		local function setFromX(x)
			local ap, aw = bar.AbsolutePosition.X, bar.AbsoluteSize.X
			if aw <= 0 then return end
			local p = math.clamp((x - ap) / aw, 0, 1)
			local step = (span < 2 and 0.05) or (span < 20 and 0.5) or 1
			local value = math.floor((minV + p * span) / step + 0.5) * step
			value = (step < 1) and tonumber(string.format("%.2f", value)) or math.floor(value + 0.5)
			fill.Size = UDim2.new(p, 0, 1, 0)
			valLbl.Text = tostring(value)
			if callback then pcall(callback, value) end
		end
		local p0 = span > 0 and math.clamp((default - minV) / span, 0, 1) or 0
		fill.Size = UDim2.new(p0, 0, 1, 0)
		if callback then pcall(callback, default) end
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

	-- نافذة الاختيار مع بحث
	local picker = mk("Frame", {
		Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = COL.side,
		BorderSizePixel = 0, Visible = false, ZIndex = 60,
	}, host)
	local pickerTitle = mk("TextLabel", {
		BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 34),
		Text = "اختر", Font = Enum.Font.GothamBold, TextSize = 15,
		TextColor3 = COL.gold, TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 61,
	}, picker)
	local pickerBack = mk("TextButton", {
		Position = UDim2.new(0, 8, 0, 5), Size = UDim2.fromOffset(48, 24),
		BackgroundColor3 = COL.card, BorderSizePixel = 0, Text = "رجوع",
		Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = COL.text,
		AutoButtonColor = false, ZIndex = 61,
	}, picker)
	corner(pickerBack, 6)
	local searchBox = mk("TextBox", {
		Position = UDim2.new(0, 8, 0, 38), Size = UDim2.new(1, -16, 0, 30),
		BackgroundColor3 = COL.card, BorderSizePixel = 0,
		PlaceholderText = "🔍 ابحث هنا...", Font = Enum.Font.Gotham, TextSize = 12,
		TextColor3 = COL.text, PlaceholderColor3 = COL.muted,
		TextXAlignment = Enum.TextXAlignment.Right, Text = "", ClearTextOnFocus = false, ZIndex = 61,
	}, picker)
	corner(searchBox, 6)
	local pickerScroll = mk("ScrollingFrame", {
		Position = UDim2.new(0, 8, 0, 74), Size = UDim2.new(1, -16, 1, -82),
		BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 4,
		CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, ZIndex = 61,
	}, picker)
	mk("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, pickerScroll)

	local pickerOpts, pickerCur, pickerCb = {}, "", nil
	local function renderPicker(filter)
		for _, ch in ipairs(pickerScroll:GetChildren()) do
			if ch:IsA("TextButton") then ch:Destroy() end
		end
		local q = (filter or ""):lower()
		local i = 0
		for _, opt in ipairs(pickerOpts) do
			local str = tostring(opt)
			if q == "" or str:lower():find(q, 1, true) then
				i = i + 1
				local isCur = (str == tostring(pickerCur))
				local ob = mk("TextButton", {
					Size = UDim2.new(1, 0, 0, 32),
					BackgroundColor3 = isCur and COL.gold or COL.card,
					BorderSizePixel = 0, Text = str,
					Font = Enum.Font.GothamMedium, TextSize = 13,
					TextColor3 = isCur and Color3.fromRGB(25, 20, 5) or COL.text,
					AutoButtonColor = false, LayoutOrder = i, ZIndex = 62,
				}, pickerScroll)
				corner(ob, 6)
				ob.MouseButton1Click:Connect(function()
					picker.Visible = false
					if pickerCb then pcall(pickerCb, opt) end
				end)
			end
		end
	end
	searchBox:GetPropertyChangedSignal("Text"):Connect(function()
		if picker.Visible then renderPicker(searchBox.Text) end
	end)
	pickerBack.MouseButton1Click:Connect(function() picker.Visible = false end)

	function UI.dropdown(t, text, options, current, callback)
		local row = mk("TextButton", {
			Size = UDim2.new(1, -4, 0, 36), BackgroundColor3 = COL.card,
			BorderSizePixel = 0, Text = "", AutoButtonColor = false, LayoutOrder = nextOrder(t),
		}, t.page)
		corner(row, 8)
		local lbl = mk("TextLabel", {
			BackgroundTransparency = 1, Position = UDim2.new(0, 10, 0, 0),
			Size = UDim2.new(1, -20, 1, 0),
			Text = text .. ": " .. tostring(current ~= "" and current or "—"),
			Font = Enum.Font.GothamMedium, TextSize = 13, TextColor3 = COL.text,
			TextXAlignment = Enum.TextXAlignment.Right,
		}, row)
		local chosen, opts = current, options
		row.MouseButton1Click:Connect(function()
			pickerTitle.Text = text
			pickerOpts = opts
			pickerCur = chosen
			pickerCb = function(v)
				chosen = v
				lbl.Text = text .. ": " .. tostring(v)
				if callback then pcall(callback, v) end
			end
			searchBox.Text = ""
			renderPicker("")
			picker.Visible = true
		end)
		return {
			row = row,
			set = function(v)
				chosen = v
				lbl.Text = text .. ": " .. tostring(v ~= "" and v or "—")
			end,
			setOptions = function(list) opts = list end,
		}
	end

	function UI.textbox(t, placeholder, callback)
		local row = mk("Frame", {
			Size = UDim2.new(1, -4, 0, 36), BackgroundColor3 = COL.card,
			BorderSizePixel = 0, LayoutOrder = nextOrder(t),
		}, t.page)
		corner(row, 8)
		local box = mk("TextBox", {
			BackgroundTransparency = 1, Position = UDim2.new(0, 56, 0, 0),
			Size = UDim2.new(1, -66, 1, 0), PlaceholderText = placeholder,
			Font = Enum.Font.Gotham, TextSize = 13, TextColor3 = COL.text,
			PlaceholderColor3 = COL.muted, TextXAlignment = Enum.TextXAlignment.Right,
			Text = "", ClearTextOnFocus = false,
		}, row)
		local go = mk("TextButton", {
			Position = UDim2.new(0, 8, 0, 5), Size = UDim2.fromOffset(42, 26),
			BackgroundColor3 = COL.gold, BorderSizePixel = 0, Text = "نفّذ",
			Font = Enum.Font.GothamBold, TextSize = 12,
			TextColor3 = Color3.fromRGB(25, 20, 5), AutoButtonColor = false,
		}, row)
		corner(go, 6)
		local function submit()
			local v = box.Text
			box.Text = ""
			if callback and v ~= "" then
				task.spawn(function() pcall(callback, v) end)
			end
		end
		go.MouseButton1Click:Connect(submit)
		box.FocusLost:Connect(function(enter) if enter then submit() end end)
		return box
	end

	UI.COL = COL
end

-- ===================== التبويبات =====================
local UIx = {}

-- 1. الرئيسية
do
	local tHome = UI.tab("الرئيسية", "🏠")
	UIx.status = UI.label(tHome, "جاري التحميل...", UI.COL.text)
	UIx.worldStatus = UI.label(tHome, "البحر: " .. tostring(SEA) .. "  |  اللاعبين: " .. tostring(#Players:GetPlayers()), UI.COL.gold)
	UI.section(tHome, "السيرفر والانتقال")
	UI.button(tHome, "إعادة الانضمام (Rejoin)", function()
		TeleportService:Teleport(game.PlaceId, lp)
	end)
	UI.button(tHome, "تبديل سيرفر عشوائي (Server Hop)", function()
		serverHop(false)
	end)
	UI.button(tHome, "تبديل سيرفر قليل اللاعبين (Low Server)", function()
		serverHop(true)
	end)
	UI.section(tHome, "أوامر سريعة (Redz)")
	UI.button(tHome, "تفعيل كل أكواد الخبرة والـ Reset", function()
		local redeem = Remotes:FindFirstChild("Redeem")
		if redeem then
			for _, code in ipairs(RedeemCodes) do
				pcall(function() redeem:InvokeServer(code) end)
				task.wait(0.05)
			end
			toast("Blox Fruits Legend", "تمت تجربة جميع الأكواد ✅")
		end
	end)
	UI.button(tHome, "تفعيل هاكي التسلح + الملاحظة", function()
		comm("Buso")
		pcall(function() comm("KenTalk", "Start") end)
		equipWeapon()
		toast("Blox Fruits Legend", "تم تفعيل الهاكي ⚡")
	end)
	UI.button(tHome, "إلغاء المهمة الحالية", function()
		comm("AbandonQuest")
		toast("Blox Fruits Legend", "تم إلغاء المهمة")
	end)
	UI.section(tHome, "أمر Remote (متقدم)")
	UI.textbox(tHome, "مثال: GetInventory", function(txt)
		local parts = {}
		for w in string.gmatch(txt, "%S+") do parts[#parts + 1] = w end
		local res = comm(table.unpack(parts))
		toast("Blox Fruits Legend", "النتيجة: " .. tostring(res))
	end)
end

-- 2. التلفيل
do
	local tFarm = UI.tab("التلفيل", "⚔️")
	UI.section(tFarm, "التلفيل الذكي (فوق البوت + تجميع + انتظار)")
	UI.toggle(tFarm, "تلفيل تلقائي (Auto Level)", S.autoLevel, function(v)
		S.autoLevel = v
		if not v then
			cancelMove()
			stopFarmHold()
		end
	end)
	UI.toggle(tFarm, "أخذ المهمة تلقائياً (طيران بدون انتقال آني)", S.autoQuest, function(v) S.autoQuest = v end)
	UIx.questLabel = UI.label(tFarm, "المهمة: —", UI.COL.gold)
	UI.dropdown(tFarm, "وضع التلفيل", {"فوق الوحش", "تحت الوحش", "خلف الوحش"}, S.farmMode, function(v) S.farmMode = v end)
	UI.slider(tFarm, "المسافة/الارتفاع عن الوحش", 6, 40, S.farmHeight, function(v) S.farmHeight = v end)
	UI.slider(tFarm, "سرعة الطيران للمهام والوحوش", 150, 450, S.tweenSpeed, function(v) S.tweenSpeed = v end)
	UI.toggle(tFarm, "تجميع الوحوش تلقائياً (Bring Mobs)", S.bringMobs, function(v) S.bringMobs = v end)

	UI.section(tFarm, "القتال والهالة")
	UI.toggle(tFarm, "ضرب سريع (Fast Attack)", S.fastAttack, function(v) S.fastAttack = v end)
	UI.slider(tFarm, "سرعة الضرب (ثانية)", 0.05, 0.5, S.fastDelay, function(v) S.fastDelay = v end)
	UI.toggle(tFarm, "هالة القتل (Kill Aura)", S.killAura, function(v) S.killAura = v end)
	UI.slider(tFarm, "مدى الهالة", 10, 85, S.auraRadius, function(v) S.auraRadius = v end)
	UI.toggle(tFarm, "توقع الهالة (Aura Prediction)", S.auraPrediction, function(v) S.auraPrediction = v end)

	UI.section(tFarm, "السلاح والهاكي والعرق")
	UI.toggle(tFarm, "تجهيز أفضل سلاح تلقائياً", S.autoEquip, function(v) S.autoEquip = v end)
	UIx.weaponDrop = UI.dropdown(tFarm, "اختر السلاح", {"auto"}, "auto", function(v) S.weapon = v end)
	UI.toggle(tFarm, "هاكي التسلح تلقائي (Buso)", S.autoHaki, function(v) S.autoHaki = v end)
	UI.toggle(tFarm, "هاكي الملاحظة تلقائي (Observation)", S.autoKen, function(v) S.autoKen = v end)
	UI.toggle(tFarm, "تفعيل قدرة العرق V3 تلقائياً", S.autoRaceV3, function(v) S.autoRaceV3 = v end)
	UI.toggle(tFarm, "تفعيل تحول V4 تلقائياً", S.autoRaceV4, function(v) S.autoRaceV4 = v end)

	UI.section(tFarm, "الصناديق والمواد وأحداث الفارم")
	UI.toggle(tFarm, "جمع الصناديق (طيران سلس)", S.autoChest, function(v) S.autoChest = v end)
	UI.toggle(tFarm, "جمع الصناديق (انتقال مباشر)", S.autoChestTP, function(v) S.autoChestTP = v end)
	local matOpts = {}
	for _, m in ipairs(Materials[SEA] or {}) do matOpts[#matOpts + 1] = m.name end
	S.material = matOpts[1] or ""
	UIx.matDrop = UI.dropdown(tFarm, "اختر المادة", matOpts, S.material, function(v) S.material = v end)
	UI.toggle(tFarm, "فارم المادة المحددة", S.autoMaterial, function(v) S.autoMaterial = v end)
	if SEA == 2 then
		UI.toggle(tFarm, "فارم المصنع تلقائياً (Auto Factory)", S.autoFactory, function(v) S.autoFactory = v end)
	end
	if SEA == 3 then
		UI.toggle(tFarm, "فارم غارة القراصنة (Pirate Raid)", S.autoPirateRaid, function(v) S.autoPirateRaid = v end)
		UI.toggle(tFarm, "فارم كيك برنس / كاتاكوري (Cake Prince)", S.autoCakePrince, function(v) S.autoCakePrince = v end)
		UI.toggle(tFarm, "فارم العظام تلقائياً (Haunted Bones)", S.autoBones, function(v) S.autoBones = v end)
	end

	local function mobNameList()
		local list, seen = {}, {}
		local function add(n)
			if n and n ~= "" and not seen[n] then
				seen[n] = true
				list[#list + 1] = n
			end
		end
		local ef = enemyFolder()
		if ef then
			for _, m in ipairs(ef:GetChildren()) do
				if m:IsA("Model") then add(m.Name) end
			end
		end
		table.sort(list)
		return list
	end
	local function farmIslandList()
		local list, seen = {}, {}
		local function add(n)
			if n and not seen[n] then
				seen[n] = true
				list[#list + 1] = n
			end
		end
		for n, _ in pairs(Islands[SEA] or {}) do add(n) end
		for _, n in ipairs(ExtraIslands[SEA] or {}) do add(n) end
		table.sort(list)
		return list
	end

	UI.section(tFarm, "فارم متقدم (أقرب وحش / وحش محدد / جزيرة)")
	UI.toggle(tFarm, "فارم أقرب وحش تلقائياً (Auto Farm Nearest)", S.autoNearest, function(v) S.autoNearest = v end)
	UIx.farmMobDrop = UI.dropdown(tFarm, "اختر وحشاً للفارم", mobNameList(), S.farmMob, function(v) S.farmMob = v end)
	UI.toggle(tFarm, "فارم الوحش المحدد", S.autoFarmMob, function(v) S.autoFarmMob = v end)
	UI.button(tFarm, "تحديث قائمة الوحوش", function() UIx.farmMobDrop.setOptions(mobNameList()) end)
	UIx.farmIslandDrop = UI.dropdown(tFarm, "اختر الجزيرة للفارم", farmIslandList(), S.farmIsland, function(v) S.farmIsland = v end)
	UI.toggle(tFarm, "فارم الجزيرة المحددة", S.autoFarmIsland, function(v) S.autoFarmIsland = v end)
	UI.button(tFarm, "تحديث قائمة الجزر", function() UIx.farmIslandDrop.setOptions(farmIslandList()) end)

	UI.section(tFarm, "التوت والفواكه")
	UI.toggle(tFarm, "فارم التوت تلقائياً (Auto Berry)", S.autoBerry, function(v) S.autoBerry = v end)
	UI.toggle(tFarm, "فارم التوت مع تبديل السيرفر", S.berryHop, function(v) S.berryHop = v end)

	UI.section(tFarm, "البوسات المتقدمة")
	UI.toggle(tFarm, "صائد النخبة مع تبديل السيرفر", S.eliteHop, function(v) S.eliteHop = v end)
	UI.toggle(tFarm, "استدعاء ريب إندرا (Rip Indra)", S.autoIndra, function(v) S.autoIndra = v end)
	UI.toggle(tFarm, "فارم / قتل ريب إندرا", S.autoKillIndra, function(v) S.autoKillIndra = v end)
	UI.toggle(tFarm, "استدعاء كيك برنس تلقائياً", S.autoSummonCakePrince, function(v) S.autoSummonCakePrince = v end)
	UI.toggle(tFarm, "فارم دوو كينج مع تبديل السيرفر", S.doughKingHop, function(v) S.doughKingHop = v end)
	UI.toggle(tFarm, "قبول مهام العظام تلقائياً", S.acceptBoneQuest, function(v) S.acceptBoneQuest = v end)
	UI.toggle(tFarm, "عظام عشوائية تلقائياً", S.autoRandomBone, function(v) S.autoRandomBone = v end)
	UI.toggle(tFarm, "فارم طاغية السماوات (Tyrant)", S.autoTyrant, function(v) S.autoTyrant = v end)
	UI.toggle(tFarm, "استدعاء طاغية السماوات", S.autoSummonTyrant, function(v) S.autoSummonTyrant = v end)
	UI.button(tFarm, "فحص حالة طاغية السماوات", function()
		local map = WS:FindFirstChild("Map")
		local boss = map and (map:FindFirstChild("Tyrant of the Skies") or map:FindFirstChild("TyrantOfTheSkies"))
		toast("Blox Fruits Legend", "Tyrant: " .. (boss and "موجود ✅" or "غير موجود ❌"))
	end)
	UI.toggle(tFarm, "قبول مهام البوس تلقائياً", S.bossAcceptQuest, function(v) S.bossAcceptQuest = v end)
end

-- 3. الفواكه
do
	local tFruit = UI.tab("الفواكه", "🍇")
	UI.section(tFruit, "جامع الفواكه")
	UI.toggle(tFruit, "⚡ جامع الفواكه التلقائي (انتقال مباشر)", S.autoFruitTP, function(v)
		S.autoFruitTP = v
		if v then S.autoFruitFly = false end
	end)
	UI.toggle(tFruit, "✈️ جامع الفواكه التلقائي (طيران بدون انتقال آني)", S.autoFruitFly, function(v)
		S.autoFruitFly = v
		if v then S.autoFruitTP = false end
	end)
	UI.button(tFruit, "✈️ الطيران لأقرب فاكهة الآن (يدوي - ليس تلقائي)", function()
		local fruit, handle = findNearestFruit()
		if not fruit or not handle then
			toast("Blox Fruits Legend", "لا توجد فواكه على الأرض حالياً")
			return
		end
		toast("Blox Fruits Legend", "جاري الطيران إلى: " .. fruit.Name .. " ✈️")
		if goTo(handle.Position + Vector3.new(0, 3, 0), S.tweenSpeed) then
			touchPart(handle, true)
			toast("Blox Fruits Legend", "تم الوصول للفاكهة ✅")
		end
	end)
	UI.toggle(tFruit, "تخزين الفواكه تلقائياً (Auto Store Fruit)", S.autoStoreFruit, function(v) S.autoStoreFruit = v end)

	UI.section(tFruit, "متجر الفواكه والعشوائي (Gacha)")
	UI.button(tFruit, "🎲 شراء فاكهة عشوائية (Random Fruit)", function()
		local res = comm("Cousin", "Buy")
		toast("Blox Fruits Legend", "نتيجة الشراء: " .. tostring(res or "تم الإرسال"))
	end)
	UI.toggle(tFruit, "شراء فاكهة عشوائية تلقائياً", S.autoRandomFruit, function(v) S.autoRandomFruit = v end)

	UI.section(tFruit, "صائد الفاكهة المستهدفة (Fruit Sniper)")
	UI.dropdown(tFruit, "اختر الفاكهة", FruitNames, S.fruitTarget, function(v) S.fruitTarget = v end)
	UI.toggle(tFruit, "صائد الفاكهة بالطيران", S.fruitSniper, function(v) S.fruitSniper = v end)
	UI.toggle(tFruit, "صائد الفاكهة بالانتقال المباشر", S.fruitSniperTP, function(v) S.fruitSniperTP = v end)
	UI.label(tFruit, "يراقب ظهور الفاكهة المحددة على الأرض ويلتقطها فوراً.", UI.COL.muted)
end

-- 4. المهام
do
	local tQuest = UI.tab("المهام", "📜")
	UI.section(tQuest, "المهمة الحالية")
	UIx.questInfo = UI.label(tQuest, "المستوى: —", UI.COL.text)
	UI.button(tQuest, "✈️ الذهاب لـ NPC المهمة والبدء (بدون انتقال آني)", function()
		local q = questFor(lvl())
		if q then
			toast("Blox Fruits Legend", "جاري الذهاب إلى مهمة: " .. q.mob)
			if goTo(q.pos, S.tweenSpeed) then
				task.wait(0.3)
				comm("StartQuest", q.id, q.index)
				toast("Blox Fruits Legend", "تم أخذ مهمة: " .. q.mob .. " ✅")
			end
		end
	end)
	UI.button(tQuest, "إلغاء المهمة", function() comm("AbandonQuest") end)
	UI.toggle(tQuest, "بدء المهام تلقائياً", S.autoQuest, function(v) S.autoQuest = v end)
	UI.section(tQuest, "معلومات")
	UI.label(tQuest, "جميع المهام يتم الذهاب إليها بالطيران السلس وليس بالانتقال الآني.", UI.COL.muted)
	UI.label(tQuest, "التلفيل يثبت فوق الوحوش ويجمعهم ويقتلهم ثم ينتظر الرسبون بمكانه.", UI.COL.muted)
end

-- 5. البوسات
do
	local tBoss = UI.tab("البوسات", "👹")
	UI.section(tBoss, "فارم البوس")
	local function bossList()
		local list, seen = {}, {}
		local function add(n)
			if n and not seen[n] then
				seen[n] = true
				list[#list + 1] = n
			end
		end
		pcall(function()
			for _, v in ipairs(RS:GetChildren()) do
				if isBossModel(v) then add(v.Name) end
			end
		end)
		pcall(function()
			local ef = enemyFolder()
			if ef then
				for _, v in ipairs(ef:GetChildren()) do
					if isBossModel(v) then add(v.Name) end
				end
			end
		end)
		table.sort(list)
		return list
	end
	UIx.bossDrop = UI.dropdown(tBoss, "اختر البوس", bossList(), "", function(v) S.boss = v end)
	UI.button(tBoss, "تحديث قائمة البوسات", function()
		UIx.bossDrop.setOptions(bossList())
		toast("Blox Fruits Legend", "تم تحديث القائمة")
	end)
	UI.toggle(tBoss, "فارم البوس المحدد", S.autoBoss, function(v) S.autoBoss = v end)
	UI.toggle(tBoss, "فارم كل البوسات", S.autoAllBoss, function(v) S.autoAllBoss = v end)
	UI.toggle(tBoss, "صائد النخبة (Elite Hunter)", S.autoElite, function(v) S.autoElite = v end)
	UI.button(tBoss, "فحص تقدم Elite Hunter", function()
		local res = comm("EliteHunter", "Progress")
		toast("Blox Fruits Legend", "التقدم: " .. tostring(res))
	end)
	UIx.bossLabel = UI.label(tBoss, "البوس المحدد: —", UI.COL.gold)
end

-- 6. الأحداث
do
	local tEvent = UI.tab("الأحداث", "🌋")
	UI.section(tEvent, "حدث البركان / الجزيرة القديمة")
	UI.toggle(tEvent, "هجوم حدث البركان تلقائياً", S.volcano, function(v) S.volcano = v end)
	UI.toggle(tEvent, "جمع عظام الديناصور", S.dinoBones, function(v) S.dinoBones = v end)
	UI.toggle(tEvent, "جمع بيض التنين", S.dragonEggs, function(v) S.dragonEggs = v end)
	UI.section(tEvent, "أحداث الجزر")
	UI.toggle(tEvent, "كيتسوني (Kitsune) تلقائي", S.kitsune, function(v) S.kitsune = v end)
	UI.toggle(tEvent, "سوكونا (Sukuna Bowl) تلقائي", S.sukuna, function(v) S.sukuna = v end)
	UI.toggle(tEvent, "يين يانغ (YinYang) تلقائي", S.yinyang, function(v) S.yinyang = v end)
	UI.toggle(tEvent, "جزيرة السراب (Mirage Island)", S.mirage, function(v) S.mirage = v end)
	UI.button(tEvent, "فحص وجود جزيرة السراب / القمر", function()
		local map = WS:FindFirstChild("Map")
		local mir = map and map:FindFirstChild("MysticIsland")
		local kit = map and map:FindFirstChild("KitsuneIsland")
		toast("Blox Fruits Legend", "Mirage: " .. (mir and "موجودة ✅" or "لا ❌") .. " | Kitsune: " .. (kit and "موجودة ✅" or "لا ❌"))
	end)
end

-- 7. البحر
do
	local tSea = UI.tab("البحر", "🌊")
	UI.section(tSea, "أحداث البحر")
	UI.toggle(tSea, "هجوم الوحوش البحرية تلقائياً", S.seaAttack, function(v) S.seaAttack = v end)
	UI.toggle(tSea, "ركوب القارب تلقائياً (Press F)", S.pressF, function(v) S.pressF = v end)
	UI.toggle(tSea, "إبحار القارب تلقائياً", S.autoSail, function(v) S.autoSail = v end)
	UI.slider(tSea, "سرعة القارب", 100, 700, S.shipSpeed, function(v) S.shipSpeed = v end)
	UI.toggle(tSea, "نو كليب القارب (No Clip Ship)", S.shipNoclip, function(v) S.shipNoclip = v end)

	UI.section(tSea, "إبحار متقدم")
	UI.toggle(tSea, "ضغط W تلقائياً (Auto Press W)", S.autoPressW, function(v) S.autoPressW = v end)
	UI.dropdown(tSea, "اختر المنطقة/المستوى", SeaZones, S.seaZone, function(v) S.seaZone = v end)
	UI.toggle(tSea, "شراء قارب تلقائياً", S.autoBuyBoat, function(v) S.autoBuyBoat = v end)
	UI.toggle(tSea, "هجوم القرش تلقائياً (Auto Shark)", S.autoShark, function(v) S.autoShark = v end)
	UI.dropdown(tSea, "اختر تصنيع حدث البحر", {"Shark", "Monster", "Leviathan"}, S.seaCraft, function(v) S.seaCraft = v end)
	UI.toggle(tSea, "تصنيع حدث البحر تلقائياً", S.autoSeaCraft, function(v) S.autoSeaCraft = v end)
	UI.toggle(tSea, "جمع جمرة اللازورد (Azure Ember)", S.autoAzureEmber, function(v) S.autoAzureEmber = v end)
	UI.toggle(tSea, "البعد المتجمد (Frozen Dimension)", S.autoFrozenDim, function(v) S.autoFrozenDim = v end)
end

-- 8. الغارات
do
	local tRaid = UI.tab("الغارات", "🏰")
	UI.section(tRaid, "الغارة (Raid)")
	UI.dropdown(tRaid, "اختر فاكهة الغارة", RaidChips, "Flame", function(v) S.raidChip = v end)
	UI.toggle(tRaid, "شراء شريحة الغارة تلقائياً", S.autoBuyChip, function(v) S.autoBuyChip = v end)
	UI.toggle(tRaid, "بدء الغارة تلقائياً", S.autoStartRaid, function(v) S.autoStartRaid = v end)
	UI.toggle(tRaid, "قتل داخل الغارة تلقائياً", S.autoRaid, function(v) S.autoRaid = v end)
	UI.toggle(tRaid, "الانتقال للجزيرة التالية تلقائياً", S.autoNextIsland, function(v) S.autoNextIsland = v end)
	UI.toggle(tRaid, "أخذ فاكهة من الغارة (Get Fruit)", S.raidGetFruit, function(v) S.raidGetFruit = v end)
	UI.section(tRaid, "لاو (Law)")
	UI.toggle(tRaid, "شراء مايكروشيب لاو", S.autoStartLaw, function(v) S.autoStartLaw = v end)
	UI.toggle(tRaid, "بدء معركة لاو", S.autoLaw, function(v) S.autoLaw = v end)
	UI.toggle(tRaid, "قتل لاو تلقائياً", S.autoKillLaw, function(v) S.autoKillLaw = v end)
	UI.section(tRaid, "الدانجون (Dungeon)")
	UI.toggle(tRaid, "دانجون تلقائي (TP أعلى/أسفل)", S.autoDungeon, function(v) S.autoDungeon = v end)
	UI.section(tRaid, "استيقاظ الفاكهة")
	UI.button(tRaid, "فحص حالة الاستيقاظ", function()
		local r = comm("Awakener", "Check")
		toast("Blox Fruits Legend", "النتيجة: " .. tostring(r))
	end)
	UI.button(tRaid, "استيقاظ الفاكهة (Awaken)", function()
		comm("Awakener", "Awaken")
		toast("Blox Fruits Legend", "تم إرسال طلب الاستيقاظ")
	end)
end

-- 9. الإسب
do
	local tEsp = UI.tab("الإسب", "👁️")
	UI.section(tEsp, "عرض العناصر (ESP)")
	UI.toggle(tEsp, "اللاعبون", S.espPlayers, function(v) S.espPlayers = v end)
	UI.toggle(tEsp, "الأعداء", S.espEnemies, function(v) S.espEnemies = v end)
	UI.toggle(tEsp, "البوسات", S.espBoss, function(v) S.espBoss = v end)
	UI.toggle(tEsp, "الفواكه", S.espFruits, function(v) S.espFruits = v end)
	UI.toggle(tEsp, "الصناديق", S.espChest, function(v) S.espChest = v end)
	UI.toggle(tEsp, "الـ NPC", S.espNpcs, function(v) S.espNpcs = v end)
	UI.toggle(tEsp, "زهور الريس V2 (Flowers)", S.espFlowers, function(v) S.espFlowers = v end)
	UI.toggle(tEsp, "التوت (Berries)", S.espBerries, function(v) S.espBerries = v end)
	UI.toggle(tEsp, "الجزر (Islands)", S.espIsland, function(v) S.espIsland = v end)
	UI.toggle(tEsp, "السيوف الأسطورية", S.espSword, function(v) S.espSword = v end)
	UI.toggle(tEsp, "جزيرة السراب (Mirage)", S.espMirage, function(v) S.espMirage = v end)
	UI.toggle(tEsp, "العتاد (Gear)", S.espGear, function(v) S.espGear = v end)
	UI.toggle(tEsp, "وحوش البحر", S.espSea, function(v) S.espSea = v end)
	UI.toggle(tEsp, "التاجر المتقدم (Dealer)", S.espDealer, function(v) S.espDealer = v end)
	UI.slider(tEsp, "أقصى مسافة للعرض", 200, 20000, S.espRange, function(v) S.espRange = v end)
end

-- 10. اللاعب
do
	local tPlayer = UI.tab("اللاعب", "🥊")
	UI.section(tPlayer, "الحركة")
	UI.slider(tPlayer, "سرعة المشي", 16, 300, S.walkSpeed, function(v) S.walkSpeed = v end)
	UI.slider(tPlayer, "قوة القفز", 50, 500, S.jumpPower, function(v) S.jumpPower = v end)
	UI.toggle(tPlayer, "نو كليب (Noclip)", S.noclip, function(v) S.noclip = v end)
	UI.toggle(tPlayer, "قفز لا نهائي", S.infJump, function(v) S.infJump = v end)
	UI.toggle(tPlayer, "المشي على الماء (Walk on Water)", S.walkOnWater, function(v) S.walkOnWater = v end)
	UI.toggle(tPlayer, "طيران (Fly)", S.fly, function(v) S.fly = v end)
	UI.slider(tPlayer, "سرعة الطيران", 40, 400, S.flySpeed, function(v) S.flySpeed = v end)
	UI.toggle(tPlayer, "مضاد الخمول (Anti AFK)", S.antiAfk, function(v) S.antiAfk = v end)

	UI.section(tPlayer, "لاعبون و PvP")
	local function playerList()
		local list = {}
		for _, p in ipairs(Players:GetPlayers()) do
			if p ~= lp then list[#list + 1] = p.Name end
		end
		table.sort(list)
		return list
	end
	UIx.playerDrop = UI.dropdown(tPlayer, "اختر لاعباً", playerList(), "", function(v) S.tpPlayer = v end)
	UI.button(tPlayer, "انتقال مباشر إلى اللاعب", function()
		local p = Players:FindFirstChild(S.tpPlayer)
		if p and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
			tpTo(p.Character.HumanoidRootPart.Position + Vector3.new(0, 5, 0))
		end
	end)
	UI.button(tPlayer, "✈️ طيران إلى اللاعب", function()
		local p = Players:FindFirstChild(S.tpPlayer)
		if p and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
			goTo(p.Character.HumanoidRootPart.Position + Vector3.new(0, 5, 0), S.tweenSpeed)
		end
	end)
	UI.button(tPlayer, "راقب اللاعب (Spectate)", function()
		local p = Players:FindFirstChild(S.tpPlayer)
		if p and p.Character and p.Character:FindFirstChildOfClass("Humanoid") then
			S.spectate = p.Name
			if WS.CurrentCamera then
				WS.CurrentCamera.CameraSubject = p.Character:FindFirstChildOfClass("Humanoid")
			end
		end
	end)
	UI.button(tPlayer, "إلغاء المراقبة", function()
		S.spectate = ""
		local h = hum()
		if h and WS.CurrentCamera then WS.CurrentCamera.CameraSubject = h end
	end)
	UI.button(tPlayer, "تحديث قائمة اللاعبين", function() UIx.playerDrop.setOptions(playerList()) end)
	UI.toggle(tPlayer, "مهاجمة اللاعب المحدد تلقائياً (PvP)", S.attackPlayer, function(v) S.attackPlayer = v end)

	UI.section(tPlayer, "مهام اللاعب (Player Quest)")
	UIx.questPlayerDrop = UI.dropdown(tPlayer, "اختر لاعب المهمة", playerList(), S.questPlayer, function(v) S.questPlayer = v end)
	UI.button(tPlayer, "تحديث قائمة اللاعبين", function() UIx.questPlayerDrop.setOptions(playerList()) end)
	UI.toggle(tPlayer, "قبول مهمة اللاعب تلقائياً", S.autoAcceptPlayerQuest, function(v) S.autoAcceptPlayerQuest = v end)
	UI.toggle(tPlayer, "قتل لاعب المهمة تلقائياً", S.autoKillPlayerQuest, function(v) S.autoKillPlayerQuest = v end)
	UI.toggle(tPlayer, "المنطقة الآمنة تلقائياً", S.autoSafeZone, function(v) S.autoSafeZone = v end)

	UI.section(tPlayer, "نقاط الإحصائيات")
	UIx.statDrop = UI.dropdown(tPlayer, "اختر الإحصائية", StatList, S.autoStat, function(v) S.autoStat = v end)
	UI.slider(tPlayer, "عدد النقاط كل مرة", 1, 100, S.autoStatAmount, function(v) S.autoStatAmount = v end)
	UI.toggle(tPlayer, "توزيع النقاط تلقائياً", S.autoStatOn, function(v) S.autoStatOn = v end)
	UI.button(tPlayer, "إعادة توزيع النقاط (عظام)", function() comm("Bones", "Buy", 1, 2) end)
end

-- 11. الانتقال
do
	local tTp = UI.tab("الانتقال", "🗺️")
	UI.section(tTp, "الانتقال بين الجزر")
	local function islandOptions()
		local list, seen = {}, {}
		local function add(n)
			if n and not seen[n] then
				seen[n] = true
				list[#list + 1] = n
			end
		end
		local map = WS:FindFirstChild("Map")
		if map then
			for _, ch in ipairs(map:GetChildren()) do
				if ch:IsA("Model") or ch:IsA("BasePart") then add(ch.Name) end
			end
		end
		for _, n in ipairs(ExtraIslands[SEA] or {}) do add(n) end
		for n, _ in pairs(Islands[SEA] or {}) do add(n) end
		table.sort(list)
		return list
	end
	local function resolveIslandPos(name)
		local map = WS:FindFirstChild("Map")
		local model = map and map:FindFirstChild(name, true)
		if model then
			if model:IsA("Model") then
				local ok, cf = pcall(function() return model:GetBoundingBox() end)
				if ok and cf then return cf.Position + Vector3.new(0, 12, 0) end
			elseif model:IsA("BasePart") then
				return model.Position + Vector3.new(0, 12, 0)
			end
		end
		local base = Islands[SEA]
		if base and base[name] then return vecOf(base[name]) end
		return nil
	end
	UIx.islandDrop = UI.dropdown(tTp, "اختر الجزيرة", islandOptions(), "", function(v) S.island = v end)
	UI.button(tTp, "✈️ طيران سلس إلى الجزيرة", function()
		if not S.island or S.island == "" then
			toast("Blox Fruits Legend", "اختر جزيرة أولاً")
			return
		end
		local p = resolveIslandPos(S.island)
		if p then goTo(p, S.tweenSpeed) else toast("Blox Fruits Legend", "إحداثيات هذه الجزيرة غير متوفرة") end
	end)
	UI.button(tTp, "⚡ انتقال مباشر إلى الجزيرة", function()
		if not S.island or S.island == "" then
			toast("Blox Fruits Legend", "اختر جزيرة أولاً")
			return
		end
		local p = resolveIslandPos(S.island)
		if p then tpTo(p) else toast("Blox Fruits Legend", "إحداثيات هذه الجزيرة غير متوفرة") end
	end)
	UI.button(tTp, "تحديث قائمة الجزر", function() UIx.islandDrop.setOptions(islandOptions()) end)

	UI.section(tTp, "بحار عالم بلوك فروتس")
	UI.button(tTp, "الذهاب إلى البحر الأول", function() comm("TravelMain") end)
	UI.button(tTp, "الذهاب إلى البحر الثاني", function() comm("TravelDressrosa") end)
	UI.button(tTp, "الذهاب إلى البحر الثالث", function() comm("TravelZou") end)

	UI.section(tTp, "البوابات (Portal)")
	local function portalList()
		local list, seen = {}, {}
		local function add(n)
			if n and not seen[n] then
				seen[n] = true
				list[#list + 1] = n
			end
		end
		pcall(function()
			local map = WS:FindFirstChild("Map")
			if map then
				for _, d in ipairs(map:GetDescendants()) do
					if d:IsA("BasePart") and d.Name:lower():find("portal", 1, true) then
						add(d.Name)
					end
				end
			end
		end)
		table.sort(list)
		return list
	end
	UIx.portalDrop = UI.dropdown(tTp, "اختر البوابة", portalList(), S.portal, function(v) S.portal = v end)
	UI.button(tTp, "⚡ انتقال مباشر إلى البوابة", function()
		if not S.portal or S.portal == "" then
			toast("Blox Fruits Legend", "اختر بوابة أولاً")
			return
		end
		local part = findNearestByName({S.portal}, 1e9, WS:FindFirstChild("Map") or WS)
		if part then
			tpTo(part.Position + Vector3.new(0, 4, 0))
			fireClickDetectors(part.Parent or part)
		else
			toast("Blox Fruits Legend", "لم يتم العثور على البوابة")
		end
	end)
	UI.button(tTp, "تحديث قائمة البوابات", function() UIx.portalDrop.setOptions(portalList()) end)

	UI.section(tTp, "الانتقال إلى NPC")
	local function npcList()
		local list, seen = {}, {}
		local function add(n)
			if n and not seen[n] then
				seen[n] = true
				list[#list + 1] = n
			end
		end
		local nf = WS:FindFirstChild("NPCs")
		if nf then
			for _, m in ipairs(nf:GetChildren()) do
				if m:IsA("Model") then add(m.Name) end
			end
		end
		table.sort(list)
		return list
	end
	UIx.npcDrop = UI.dropdown(tTp, "اختر الـ NPC", npcList(), S.npc, function(v) S.npc = v end)
	UI.button(tTp, "✈️ طيران سلس إلى الـ NPC", function()
		local m = findNPCByName(S.npc)
		if m then
			local hrp = m:FindFirstChild("HumanoidRootPart") or m:FindFirstChildWhichIsA("BasePart", true)
			if hrp then goTo(hrp.Position + Vector3.new(0, 4, 0), S.tweenSpeed) end
		end
	end)
	UI.button(tTp, "تحديث قائمة الـ NPC", function() UIx.npcDrop.setOptions(npcList()) end)
end

-- 12. المهارات
do
	local tSkill = UI.tab("المهارات", "✨")
	UI.section(tSkill, "تفعيل المهارات تلقائياً")
	UI.toggle(tSkill, "تشغيل كل المهارات المحددة", S.autoSkills, function(v) S.autoSkills = v end)
	UI.toggle(tSkill, "مهارة Z", S.skillZ, function(v) S.skillZ = v end)
	UI.toggle(tSkill, "مهارة X", S.skillX, function(v) S.skillX = v end)
	UI.toggle(tSkill, "مهارة C", S.skillC, function(v) S.skillC = v end)
	UI.toggle(tSkill, "مهارة V", S.skillV, function(v) S.skillV = v end)
	UI.toggle(tSkill, "مهارة F", S.skillF, function(v) S.skillF = v end)
	UI.slider(tSkill, "الفاصل بين المهارات", 0.1, 2, S.skillDelay, function(v) S.skillDelay = v end)
end

-- 13. المتجر
do
	local tShop = UI.tab("المتجر", "🛒")
	UI.section(tShop, "أنماط القتال (Fighting Styles)")
	local styles = {
		{"Black Leg (ركلة سوداء)", "BuyBlackLeg"},
		{"Electro (الكهرباء)", "BuyElectro"},
		{"Fishman Karate", "BuyFishmanKarate"},
		{"Dragon Breath", {"BlackbeardReward", "DragonClaw", "2"}},
		{"Superhuman", "BuySuperhuman"},
		{"Death Step", "BuyDeathStep"},
		{"Sharkman Karate", "BuySharkmanKarate"},
		{"Electric Claw", "BuyElectricClaw"},
		{"Dragon Talon", "BuyDragonTalon"},
		{"Godhuman", "BuyGodhuman"},
		{"Sanguine Art", "BuySanguineArt"},
	}
	for _, st in ipairs(styles) do
		local styleName, styleCmd = st[1], st[2]
		UI.button(tShop, "شراء " .. styleName, function()
			if type(styleCmd) == "table" then
				comm(table.unpack(styleCmd))
			else
				comm(styleCmd)
			end
			toast("Blox Fruits Legend", "تم إرسال طلب شراء " .. styleName)
		end)
	end
	UI.section(tShop, "القدرات الأساسية (Abilities)")
	UI.button(tShop, "شراء القفزة الهوائية (Geppo)", function() comm("BuyHaki", "Geppo") end)
	UI.button(tShop, "شراء هاكي التسلح (Buso)", function() comm("BuyHaki", "Buso") end)
	UI.button(tShop, "شراء الانتقال السريع (Soru)", function() comm("BuyHaki", "Soru") end)
	UI.button(tShop, "شراء هاكي الملاحظة (Ken)", function() comm("KenTalk", "Buy") end)
	UI.section(tShop, "الريس والستات")
	UI.button(tShop, "تغيير العرق عشوائياً (Race Reroll)", function() comm("BlackbeardReward", "Reroll", "2") end)
	UI.button(tShop, "إعادة تعيين الستات (Stat Refund)", function() comm("BlackbeardReward", "Refund", "2") end)
end

-- 14. الإعدادات
do
	local tSet = UI.tab("الإعدادات", "⚙️")
	UI.section(tSet, "الواجهة والأداء")
	UI.slider(tSet, "حجم الواجهة", 70, 130, math.floor(S.uiScale * 100), function(v)
		S.uiScale = v / 100
		UI.fitScreen()
	end)
	UI.button(tSet, "تحسين الفريمات وإزالة الضباب (FPS Boost)", function()
		pcall(function()
			Lighting.FogEnd = 9e9
			Lighting.GlobalShadows = false
			for _, v in ipairs(WS:GetDescendants()) do
				if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke") or v:IsA("Fire") then
					v.Enabled = false
				elseif v:IsA("BasePart") then
					v.Material = Enum.Material.SmoothPlastic
				end
			end
		end)
		toast("Blox Fruits Legend", "تم تحسين الأداء والفريمات ⚡")
	end)
	UI.toggle(tSet, "شاشة بيضاء لتوفير البطارية (White Screen AFK)", S.whiteScreen, function(v)
		S.whiteScreen = v
		local pg = lp:FindFirstChild("PlayerGui")
		if not pg then return end
		local old = pg:FindFirstChild("BFLWhiteScreen")
		if v and not old then
			local sg = Instance.new("ScreenGui")
			sg.Name = "BFLWhiteScreen"
			sg.DisplayOrder = 10
			sg.IgnoreGuiInset = true
			sg.Parent = pg
			local f = Instance.new("Frame")
			f.Size = UDim2.new(1, 0, 1, 0)
			f.BackgroundColor3 = Color3.new(1, 1, 1)
			f.Parent = sg
		elseif not v and old then
			old:Destroy()
		end
	end)
	UI.section(tSet, "إعدادات متقدمة")
	UI.toggle(tSet, "تبديل سيرفر تلقائي مع البوت (Auto Hop)", S.autoHop, function(v) S.autoHop = v end)
	UI.slider(tSet, "تأخير تبديل السيرفر (ثانية)", 5, 120, S.hopDelay, function(v) S.hopDelay = v end)
	UI.toggle(tSet, "تعيين نقطة الرسبون تلقائياً", S.autoSpawn, function(v) S.autoSpawn = v end)
	UI.toggle(tSet, "تفعيل هاكي الدوران تلقائياً (Spin Haki)", S.autoSpinHaki, function(v) S.autoSpinHaki = v end)
	UI.toggle(tSet, "الوضع الآمن (Safe Mode)", S.safeMode, function(v) S.safeMode = v end)
	UI.toggle(tSet, "إزالة تأثيرات الضرب (Remove Hit VFX)", S.removeVFX, function(v) S.removeVFX = v end)
	UI.toggle(tSet, "تعطيل الإشعارات (Disable Notify)", S.disableNotify, function(v) S.disableNotify = v end)

	UI.section(tSet, "الحفظ والتحميل")
	UI.button(tSet, "حفظ الإعدادات", function()
		if type(writefile) == "function" then
			local ok = pcall(function() writefile("BFLegend_Config.json", HttpService:JSONEncode(S)) end)
			if ok then toast("Blox Fruits Legend", "تم حفظ الإعدادات ✅") end
		else
			toast("Blox Fruits Legend", "الحفظ غير متاح في هذا المنفذ")
		end
	end)
	UI.button(tSet, "تحميل الإعدادات", function()
		if type(readfile) == "function" and type(isfile) == "function" and isfile("BFLegend_Config.json") then
			local ok, data = pcall(function() return HttpService:JSONDecode(readfile("BFLegend_Config.json")) end)
			if ok and type(data) == "table" then
				for k, v in pairs(data) do
					if S[k] ~= nil then S[k] = v end
				end
				toast("Blox Fruits Legend", "تم تحميل الإعدادات ✅")
			end
		else
			toast("Blox Fruits Legend", "لا يوجد ملف محفوظ")
		end
	end)
	UI.button(tSet, "إخفاء الواجهة", function() UI.setUIVisible(false) end)
	UI.label(tSet, "اضغط زر BF العائم لإعادة فتح القائمة.", UI.COL.muted)
	UI.label(tSet, "الإصدار: Legend Pro 3.0 • عربي بالكامل", UI.COL.gold)
end

-- 15. الصيد
do
	local tFish = UI.tab("الصيد", "🎣")
	UI.section(tFish, "إعدادات الصيد")
	UI.dropdown(tFish, "اختر صنارة الصيد", Rods, S.fishRod, function(v) S.fishRod = v end)
	UI.dropdown(tFish, "اختر الطُعم", Baits, S.fishBait, function(v) S.fishBait = v end)
	UI.toggle(tFish, "شراء الصنارة تلقائياً", S.autoBuyRod, function(v) S.autoBuyRod = v end)
	UI.toggle(tFish, "صيد تلقائي", S.autoFishing, function(v) S.autoFishing = v end)
	UI.toggle(tFish, "بيع السمك تلقائياً", S.autoSellFish, function(v) S.autoSellFish = v end)
	UI.toggle(tFish, "اصطياد السمك تلقائياً (Catch)", S.autoCatch, function(v) S.autoCatch = v end)
	UI.toggle(tFish, "إكمال مهمة الصيد تلقائياً", S.autoCompleteFishQuest, function(v) S.autoCompleteFishQuest = v end)
	UI.toggle(tFish, "فتح الصناديق / الـ NPC تلقائياً", S.autoOpenChestNPC, function(v) S.autoOpenChestNPC = v end)
end

-- 16. المهام والأغراض
do
	local tItem = UI.tab("الأغراض", "🎁")
	UI.section(tItem, "الأسلحة الأسطورية")
	UI.toggle(tItem, "فارم السيف الملعون المزدوج (CDK)", S.autoCDK, function(v) S.autoCDK = v end)
	UI.toggle(tItem, "فارم الكاتانا الثلاثية الحقيقية (TTK)", S.autoTTK, function(v) S.autoTTK = v end)
	UI.toggle(tItem, "فارم رينجوكو (Rengoku)", S.autoRengoku, function(v) S.autoRengoku = v end)
	UI.section(tItem, "الإكسسوارات والأسلحة")
	UI.dropdown(tItem, "اختر الإكسسوار", Accessories, S.accessory, function(v) S.accessory = v end)
	UI.toggle(tItem, "فارم الإكسسوار", S.autoAccessory, function(v) S.autoAccessory = v end)
	UI.dropdown(tItem, "اختر السلاح الناري", Guns, S.gun, function(v) S.gun = v end)
	UI.toggle(tItem, "فارم السلاح الناري", S.autoGun, function(v) S.autoGun = v end)
	UI.dropdown(tItem, "اختر غرضاً آخر", Swords, S.otherItem, function(v) S.otherItem = v end)
	UI.toggle(tItem, "فارم الغرض الآخر", S.autoOther, function(v) S.autoOther = v end)
	UI.section(tItem, "هاكي الملاحظة")
	UI.toggle(tItem, "فارم هاكي الملاحظة تلقائياً", S.autoKen, function(v) S.autoKen = v end)
	UI.toggle(tItem, "هاكي الملاحظة V2 تلقائياً", S.autoObsV2, function(v) S.autoObsV2 = v end)
	UI.section(tItem, "أنماط القتال تلقائياً")
	for _, st in ipairs({
		{"سوبرهيومان", "BuySuperhuman"},
		{"ديث ستيب", "BuyDeathStep"},
		{"شاركمان كاراتيه", "BuySharkmanKarate"},
		{"إلكتريك كلاو", "BuyElectricClaw"},
		{"دراجون تالون", "BuyDragonTalon"},
		{"غودهيومان", "BuyGodhuman"},
		{"سانغوين آرت", "BuySanguineArt"},
	}) do
		local styleName, styleRemote = st[1], st[2]
		UI.button(tItem, "شراء " .. styleName, function() comm(styleRemote) end)
	end
end

-- 17. الماستري
do
	local tMastery = UI.tab("الماستري", "📈")
	UI.section(tMastery, "فارم الماستري")
	UI.dropdown(tMastery, "اختر الأداة", {"سيف", "سلاح ناري"}, S.masteryTool, function(v) S.masteryTool = v end)
	UI.slider(tMastery, "نسبة الصحة لاستخدام المهارة %", 0, 100, S.masteryHealthPct, function(v) S.masteryHealthPct = v end)
	UI.toggle(tMastery, "مهارة Z", S.masteryZ, function(v) S.masteryZ = v end)
	UI.toggle(tMastery, "مهارة X", S.masteryX, function(v) S.masteryX = v end)
	UI.toggle(tMastery, "مهارة C", S.masteryC, function(v) S.masteryC = v end)
	UI.toggle(tMastery, "مهارة V", S.masteryV, function(v) S.masteryV = v end)
	UI.toggle(tMastery, "مهارة F", S.masteryF, function(v) S.masteryF = v end)
	UI.toggle(tMastery, "ماستري الفاكهة تلقائياً", S.autoMasteryFruit, function(v) S.autoMasteryFruit = v end)
	UI.toggle(tMastery, "ماستري السلاح الناري تلقائياً", S.autoMasteryGun, function(v) S.autoMasteryGun = v end)
	UI.toggle(tMastery, "ماستري كل السيوف تلقائياً", S.autoMasterySword, function(v) S.autoMasterySword = v end)
end

-- 18. العرق والبركان
do
	local tRace = UI.tab("العرق والبركان", "🌋")
	UI.section(tRace, "الدوجو والدراكو")
	UI.button(tRace, "الانتقال إلى معبد الدوجو", function()
		goTo(Vector3.new(-6340, 400, -4800), S.tweenSpeed)
	end)
	UI.toggle(tRace, "مدرب الدوجو تلقائياً", S.autoDojo, function(v) S.autoDojo = v end)
	UI.toggle(tRace, "صائد التنين تلقائياً", S.autoDragonHunter, function(v) S.autoDragonHunter = v end)
	UI.toggle(tRace, "محاكمة دراكو تلقائياً", S.autoDracoTrial, function(v) S.autoDracoTrial = v end)

	UI.section(tRace, "البركان والجزيرة القديمة")
	UI.toggle(tRace, "تصنيع بركاني تلقائياً", S.autoVolcanoCraft, function(v) S.autoVolcanoCraft = v end)
	UI.toggle(tRace, "تصنيع المغناطيس البركاني", S.autoVolcanicMagnet, function(v) S.autoVolcanicMagnet = v end)
	UI.toggle(tRace, "إيجاد / قيادة جزيرة البركان", S.autoDriveVolcano, function(v) S.autoDriveVolcano = v end)
	UI.toggle(tRace, "جمع عظام الديناصور", S.dinoBones, function(v) S.dinoBones = v end)
	UI.toggle(tRace, "جمع بيض التنين", S.dragonEggs, function(v) S.dragonEggs = v end)
	UI.toggle(tRace, "فارم الغولم (Golem)", S.autoGolem, function(v) S.autoGolem = v end)

	UI.section(tRace, "جزيرة السراب")
	UI.toggle(tRace, "إيجاد جزيرة السراب تلقائياً", S.mirage, function(v) S.mirage = v end)
	UI.toggle(tRace, "جمع العتاد (Gear) تلقائياً", S.autoCollectGear, function(v) S.autoCollectGear = v end)

	UI.section(tRace, "العرق V2 و V3")
	UI.toggle(tRace, "إتمام العرق V2 تلقائياً", S.autoRaceV2, function(v) S.autoRaceV2 = v end)
	UI.toggle(tRace, "تفعيل قدرة العرق V3 تلقائياً", S.autoRaceV3, function(v) S.autoRaceV3 = v end)

	UI.section(tRace, "محاكمة العرق V4")
	UI.toggle(tRace, "سحب الرافعة تلقائياً (Pull Lever)", S.autoPullLever, function(v) S.autoPullLever = v end)
	UI.toggle(tRace, "تدريب V4 تلقائياً", S.autoTrialV4, function(v) S.autoTrialV4 = v end)
	UI.button(tRace, "الانتقال إلى معبد الزمن", function()
		goTo(Vector3.new(-7100, 890, -2600), S.tweenSpeed)
	end)
	UI.button(tRace, "الانتقال إلى الساعة القديمة", function()
		goTo(Vector3.new(-2200, 550, -6400), S.tweenSpeed)
	end)
end

-- ===================== الحلقات التلقائية =====================
local function questVisible()
	local ok, vis = pcall(function()
		local p = lp:FindFirstChild("PlayerGui")
		local m = p and p:FindFirstChild("Main")
		local q = m and m:FindFirstChild("Quest")
		return q ~= nil and q:IsA("GuiObject") and q.Visible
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

-- تثبيت الطيران والنو كليب أثناء الفارم أو الحركة
connect(RunService.Stepped, function()
	local needNoclip = S.noclip or Runtime.isMoving or Runtime.isFarmingHover or S.autoLevel or S.autoBoss or S.autoAllBoss or S.autoMaterial or S.autoRaid or S.autoFruitFly
	if needNoclip and lp.Character then
		pcall(function()
			for _, p in ipairs(lp.Character:GetDescendants()) do
				if p:IsA("BasePart") then p.CanCollide = false end
			end
		end)
	end
end)

connect(RunService.Heartbeat, function()
	local r = root()
	if not r then return end
	if Runtime.isMoving then
		r.AssemblyLinearVelocity = Vector3.zero
		r.AssemblyAngularVelocity = Vector3.zero
	end
	if Runtime.isFarmingHover and Runtime.hoverPos and not Runtime.isMoving then
		if not Runtime.farmBV or Runtime.farmBV.Parent ~= r then
			if Runtime.farmBV then pcall(function() Runtime.farmBV:Destroy() end) end
			local bv = Instance.new("BodyVelocity")
			bv.Name = "BFLFarmHold"
			bv.MaxForce = Vector3.new(1e5, 1e5, 1e5)
			bv.Velocity = Vector3.zero
			bv.Parent = r
			Runtime.farmBV = bv
		end
		r.AssemblyLinearVelocity = Vector3.zero
		r.CFrame = CFrame.new(Runtime.hoverPos)
	else
		if Runtime.farmBV then
			pcall(function() Runtime.farmBV:Destroy() end)
			Runtime.farmBV = nil
		end
	end
end)

-- حلقة التلفيل الذكية:
-- 1. تذهب للمهمة بدون انتقال آني
-- 2. تقف فوق الوحش (أو الوضع المختار) وتجمع الوحوش وتقتلهم
-- 3. عندما يموت جميع الوحوش تنتظر بمكانها فوق الرسبون حتى يرسبنون وتقتلهم
local function farmTick()
	local r = root()
	if not r then
		stopFarmHold()
		return
	end
	local lv = lvl()
	local q = questFor(lv)
	if not q then return end

	if Runtime.lastMobName ~= q.mob then
		Runtime.lastMobName = q.mob
		Runtime.lastMobPos = nil
	end

	-- أخذ المهمة إذا لم تكن مفعلة (عبر الطيران وليس الانتقال الآني)
	if S.autoQuest and not questVisible() then
		stopFarmHold()
		if not questGoneSince then questGoneSince = os.clock() end
		if os.clock() - questGoneSince > 0.6 and os.clock() - lastQuestStart > 2.5 then
			local qPos = vecOf(q.pos)
			if qPos and (qPos - r.Position).Magnitude > 14 then
				local reached = goTo(qPos, S.tweenSpeed, function() return not S.autoLevel or not S.autoQuest end)
				if not reached then return end
			end
			if S.autoLevel and S.autoQuest and not questVisible() then
				lastQuestStart = os.clock()
				comm("StartQuest", q.id, q.index)
				task.wait(0.25)
			end
		end
		return
	end

	questGoneSince = nil

	-- التحقق أن المهمة الحالية تطابق المستوى
	if S.autoQuest and questVisible() then
		local title = questTitleText()
		if title ~= "" and not title:lower():find(q.mob:lower(), 1, true) then
			stopFarmHold()
			if os.clock() - lastQuestStart > 2.5 then
				lastQuestStart = os.clock()
				comm("AbandonQuest")
			end
			return
		end
	end

	-- البحث عن الوحش المطلوب
	local mob = findMob(q.mob, Runtime.lastMobPos or vecOf(q.pos))
	if mob then
		local hrp = mob:FindFirstChild("HumanoidRootPart")
		local h = mob:FindFirstChildOfClass("Humanoid")
		if hrp and h and h.Health > 0 then
			Runtime.lastMobPos = hrp.Position
			bringMobsAround(hrp.Position, q.mob, 320)

			local targetHover = hrp.Position + getFarmOffset()
			Runtime.hoverPos = targetHover
			Runtime.isFarmingHover = true

			if (r.Position - targetHover).Magnitude > 22 then
				Runtime.isFarmingHover = false
				goTo(targetHover, S.tweenSpeed, function() return not S.autoLevel end)
				Runtime.hoverPos = targetHover
				Runtime.isFarmingHover = true
			end

			equipWeapon()
			buso()
			if not hitEnemies(hrp.Position, 90, q.mob) then
				clickAttack()
			elseif S.fastAttack then
				clickAttack()
			end
			return
		end
	end

	-- لا يوجد وحوش أحياء حالياً -> الانتظار في المكان فوق نقطة الرسبون حتى يرسبنون!
	local waitAnchor = Runtime.lastMobPos or findEnemySpawnPos(q.mob) or vecOf(q.pos)
	if waitAnchor then
		local waitHover = waitAnchor + Vector3.new(0, math.max(16, S.farmHeight), 0)
		Runtime.hoverPos = waitHover
		if (r.Position - waitHover).Magnitude > 25 then
			Runtime.isFarmingHover = false
			goTo(waitHover, S.tweenSpeed, function() return not S.autoLevel end)
		end
		Runtime.hoverPos = waitHover
		Runtime.isFarmingHover = true
		equipWeapon()
		buso()
	end
end

task.spawn(function()
	while not STOP.stopped do
		task.wait(0.08)
		if S.autoLevel then
			local ok, err = pcall(farmTick)
			if not ok then warn("BFLegend farm:", err) end
		else
			if Runtime.isFarmingHover then stopFarmHold() end
		end
	end
end)

-- هالة القتل
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.08)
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
				if not hitEnemies(center, S.auraRadius) then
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
				if not hitEnemies(root().Position, 75) then
					clickAttack()
				end
			end)
		end
	end
end)

-- إحضار الوحوش عند تفعيل الزر خارج التلفيل أيضاً
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.2)
		if S.bringMobs and not S.autoLevel and alive() then
			pcall(function()
				local r = root()
				if r then bringMobsAround(r.Position + r.CFrame.LookVector * 8, nil, 280) end
			end)
		end
	end
end)

-- هاكي الملاحظة وقدرات العرق
task.spawn(function()
	while not STOP.stopped do
		task.wait(1.5)
		if alive() then
			pcall(function()
				if S.autoKen then
					local pg = lp:FindFirstChild("PlayerGui")
					local hasKen = pg and pg:FindFirstChild("Main") and pg.Main:FindFirstChild("Ken")
					if not hasKen or (hasKen:IsA("GuiObject") and not hasKen.Visible) then
						pressKey(Enum.KeyCode.E)
					end
				end
				if S.autoRaceV3 then
					comm("ActivateAbility")
				end
				if S.autoRaceV4 then
					local c = char()
					local rt = c and c:FindFirstChild("RaceTransformed")
					if rt and rt:IsA("BoolValue") and not rt.Value then
						pressKey(Enum.KeyCode.Y)
					end
				end
			end)
		end
	end
end)

-- جمع الصناديق (طيران سلس أو انتقال مباشر)
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.6)
		if (S.autoChest or S.autoChestTP) and alive() then
			pcall(function()
				local map = WS:FindFirstChild("Map")
				local part = findNearestByName({"chest"}, 5000, map or WS)
				if part then
					if S.autoChestTP then
						tpTo(part.Position + Vector3.new(0, 3, 0))
					else
						goTo(part.Position + Vector3.new(0, 3, 0), S.tweenSpeed, function() return not S.autoChest end)
					end
					touchPart(part)
					local prompt = part:FindFirstChildWhichIsA("ProximityPrompt", true)
					if prompt then firePrompt(prompt) end
				end
			end)
		end
	end
end)

-- جامع الفواكه (انتقال مباشر أو طيران) + التخزين التلقائي
local lastFruitAction = 0
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.4)
		if alive() then
			pcall(function()
				if S.autoFruitTP or S.autoFruitFly then
					local fruit, handle = findNearestFruit()
					if fruit and handle then
						if os.clock() - lastFruitAction > 4 then
							lastFruitAction = os.clock()
							toast("Blox Fruits Legend", "تم العثور على فاكهة: " .. fruit.Name .. " 🍇")
						end
						if S.autoFruitTP then
							tpTo(handle.Position + Vector3.new(0, 2, 0))
							touchPart(handle)
						else
							if goTo(handle.Position + Vector3.new(0, 3, 0), S.tweenSpeed, function() return not S.autoFruitFly end) then
								touchPart(handle, true)
							end
						end
					end
				end

				if S.autoStoreFruit then
					local c = char()
					local bag = backpack()
					if c then
						for _, t in ipairs(c:GetChildren()) do
							if t:IsA("Tool") and t.Name:lower():find("fruit", 1, true) then
								storeFruitTool(t)
							end
						end
					end
					if bag then
						for _, t in ipairs(bag:GetChildren()) do
							if t:IsA("Tool") and t.Name:lower():find("fruit", 1, true) then
								storeFruitTool(t)
							end
						end
					end
				end
			end)
		end
	end
end)

-- شراء فاكهة عشوائية تلقائياً
task.spawn(function()
	while not STOP.stopped do
		task.wait(3)
		if S.autoRandomFruit and alive() then
			pcall(function() comm("Cousin", "Buy") end)
		end
	end
end)

-- صائد الفاكهة المستهدفة
local lastFruitNotif = 0
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.8)
		if (S.fruitSniper or S.fruitSniperTP) and alive() and S.fruitTarget and S.fruitTarget ~= "" then
			pcall(function()
				for _, v in ipairs(WS:GetChildren()) do
					if (v:IsA("Tool") or v:IsA("Model")) and string.find(v.Name:lower(), "fruit", 1, true) then
						if string.find(v.Name:lower(), string.lower(S.fruitTarget), 1, true) then
							local hn = v:FindFirstChild("Handle") or v:FindFirstChildWhichIsA("BasePart", true)
							if hn then
								if os.clock() - lastFruitNotif > 10 then
									lastFruitNotif = os.clock()
									toast("Blox Fruits Legend", "ظهرت الفاكهة المستهدفة: " .. v.Name .. " 🍇")
								end
								if S.fruitSniperTP then
									tpTo(hn.Position + Vector3.new(0, 2, 0))
									touchPart(hn)
								else
									if goTo(hn.Position + Vector3.new(0, 3, 0), S.tweenSpeed) then
										touchPart(hn, true)
									end
								end
								return
							end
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
		task.wait(0.3)
		if S.autoMaterial and alive() and S.material ~= "" then
			pcall(function()
				for _, m in ipairs(Materials[SEA] or {}) do
					if m.name == S.material then
						local mob = findMob(m.mob)
						if mob then
							local hrp = mob:FindFirstChild("HumanoidRootPart")
							if hrp then bringMobsAround(hrp.Position, m.mob, 300) end
							attackMob(mob)
						else
							stopFarmHold()
							goTo(m.pos, S.tweenSpeed, function() return not S.autoMaterial end)
						end
						return
					end
				end
			end)
		end
	end
end)

-- فارم المصنع / غارة القراصنة / كيك برنس / العظام
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.3)
		if alive() then
			pcall(function()
				if S.autoFactory and SEA == 2 then
					local core = findMob("Core")
					if core then attackMob(core, 10) end
				end
				if S.autoPirateRaid and SEA == 3 then
					local castlePos = Vector3.new(-5540, 314, -2980)
					local ef = enemyFolder()
					local found = false
					if ef then
						for _, m in ipairs(ef:GetChildren()) do
							local hrp = m:FindFirstChild("HumanoidRootPart")
							local h = m:FindFirstChildOfClass("Humanoid")
							if hrp and h and h.Health > 0 and (hrp.Position - castlePos).Magnitude < 1200 then
								found = true
								bringMobsAround(hrp.Position, nil, 300)
								attackMob(m)
								break
							end
						end
					end
					if not found and (root().Position - castlePos).Magnitude > 200 then
						goTo(castlePos, S.tweenSpeed)
					end
				end
				if S.autoCakePrince and SEA == 3 then
					local boss = findMob("Dough King") or findMob("Cake Prince")
					if boss then
						attackMob(boss)
					else
						local mob = findMob("Cookie Crafter") or findMob("Cake Guard") or findMob("Baking Staff") or findMob("Head Baker")
						if mob then
							local hrp = mob:FindFirstChild("HumanoidRootPart")
							if hrp then bringMobsAround(hrp.Position, nil, 320) end
							attackMob(mob)
						else
							goTo(Vector3.new(-2077, 70, -12165), S.tweenSpeed)
						end
					end
				end
				if S.autoBones and SEA == 3 then
					local mob = findMob("Reborn Skeleton") or findMob("Living Zombie") or findMob("Demonic Soul") or findMob("Posessed Mummy")
					if mob then
						local hrp = mob:FindFirstChild("HumanoidRootPart")
						if hrp then bringMobsAround(hrp.Position, nil, 320) end
						attackMob(mob)
					else
						goTo(Vector3.new(-9505, 172, 6158), S.tweenSpeed)
					end
				end
			end)
		end
	end
end)

-- البوس المحدد وكل البوسات وصائد النخبة
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.2)
		if S.autoBoss and alive() and S.boss ~= "" then
			pcall(function()
				local mob = findMob(S.boss)
				if mob then
					attackMob(mob)
					return
				end
				for _, v in ipairs(RS:GetChildren()) do
					if v.Name == S.boss then
						local hrp = v:FindFirstChild("HumanoidRootPart")
						if hrp then goTo(hrp.CFrame.Position + Vector3.new(0, 14, 0)) end
						return
					end
				end
			end)
		end
	end
end)

task.spawn(function()
	while not STOP.stopped do
		task.wait(0.25)
		if S.autoAllBoss and alive() then
			pcall(function()
				local ef = enemyFolder()
				if ef then
					for _, m in ipairs(ef:GetChildren()) do
						if isBossModel(m) then
							local h = m:FindFirstChildOfClass("Humanoid")
							if h and h.Health > 0 then
								attackMob(m)
								return
							end
						end
					end
				end
				for _, v in ipairs(RS:GetChildren()) do
					if isBossModel(v) then
						local hrp = v:FindFirstChild("HumanoidRootPart")
						if hrp then
							goTo(hrp.CFrame.Position + Vector3.new(0, 14, 0))
							return
						end
					end
				end
			end)
		end
	end
end)

local lastElite = 0
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.4)
		if S.autoElite and alive() then
			pcall(function()
				if os.clock() - lastElite > 5 and not questVisible() then
					lastElite = os.clock()
					comm("EliteHunter")
				end
				local ef = enemyFolder()
				if ef then
					for _, m in ipairs(ef:GetChildren()) do
						local n = m.Name:lower()
						if n:find("diablo", 1, true) or n:find("deandre", 1, true) or n:find("urban", 1, true) or n:find("elite", 1, true) then
							local h = m:FindFirstChildOfClass("Humanoid")
							if h and h.Health > 0 then
								attackMob(m)
								return
							end
						end
					end
				end
			end)
		end
	end
end)

-- وحوش الأحداث
local function eventTick()
	local ef = enemyFolder()
	if not ef then return end
	local keys = {}
	if S.volcano then
		for _, k in ipairs({"volcano", "prehistoric", "dino", "tyrant", "lava", "stone", "hideous"}) do keys[#keys + 1] = k end
	end
	if S.kitsune then keys[#keys + 1] = "kitsune" end
	if S.sukuna then keys[#keys + 1] = "sukuna" end
	if S.yinyang then
		keys[#keys + 1] = "yin"
		keys[#keys + 1] = "yang"
	end
	if S.mirage then keys[#keys + 1] = "mirage" end
	if #keys == 0 then return end
	for _, m in ipairs(ef:GetChildren()) do
		local n = m.Name:lower()
		for _, k in ipairs(keys) do
			if n:find(k, 1, true) then
				local h = m:FindFirstChildOfClass("Humanoid")
				if h and h.Health > 0 then
					attackMob(m)
					return
				end
			end
		end
	end
end

task.spawn(function()
	while not STOP.stopped do
		task.wait(0.35)
		if alive() then pcall(eventTick) end
	end
end)

task.spawn(function()
	while not STOP.stopped do
		task.wait(0.9)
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
					goTo(part.Position + Vector3.new(0, 4, 0), S.tweenSpeed)
					touchPart(part)
				end
			end)
		end
	end
end)

-- أحداث البحر والقارب
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.25)
		if S.seaAttack and alive() then
			pcall(function()
				local sf = seaFolder()
				if not sf then return end
				for _, m in ipairs(sf:GetChildren()) do
					local part = m:FindFirstChild("HumanoidRootPart") or m:FindFirstChildWhichIsA("BasePart", true)
					if part then
						local pos = part.Position
						goTo(pos + Vector3.new(0, 28, 0), 400)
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

local function getBoat()
	local h = hum()
	if h and h.SeatPart then return h.SeatPart.Parent end
	return nil
end

local lastPress = 0
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.3)
		if alive() then
			pcall(function()
				if S.pressF and not getBoat() and os.clock() - lastPress > 1.2 then
					lastPress = os.clock()
					if findNearestByName({"boat"}, 300, WS) then pressKey(Enum.KeyCode.F) end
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
							if bp then bp.CFrame = CFrame.new(target + Vector3.new(0, 30, 0)) end
						end
					end
				end
			end)
		end
	end
end)

-- الغارات
local lastChip = 0
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.5)
		if S.autoBuyChip and alive() and os.clock() - lastChip > 1.5 then
			lastChip = os.clock()
			pcall(function() comm("RaidsNpc", "Select", S.raidChip) end)
		end
	end
end)

task.spawn(function()
	while not STOP.stopped do
		task.wait(0.8)
		if S.autoStartRaid and alive() then
			pcall(function()
				local bp, c = backpack(), char()
				local chip = (bp and bp:FindFirstChild("Special Microchip")) or (c and c:FindFirstChild("Special Microchip"))
				if chip then
					local map = WS:FindFirstChild("Map")
					local summon = map and map:FindFirstChild("RaidSummon2", true)
					if summon and type(fireclickdetector) == "function" then
						for _, d in ipairs(summon:GetDescendants()) do
							if d:IsA("ClickDetector") then pcall(fireclickdetector, d) end
						end
					end
				end
			end)
		end
	end
end)

task.spawn(function()
	while not STOP.stopped do
		task.wait(0.25)
		if S.autoRaid and alive() then
			pcall(function()
				local r = root()
				if not r then return end
				local ef = enemyFolder()
				if ef then
					for _, m in ipairs(ef:GetChildren()) do
						local h = m:FindFirstChildOfClass("Humanoid")
						local hrp = m:FindFirstChild("HumanoidRootPart")
						if h and hrp and h.Health > 0 and (hrp.Position - r.Position).Magnitude < 1500 then
							bringMobsAround(hrp.Position, nil, 300)
							attackMob(m)
							return
						end
					end
				end
				local wo = WS:FindFirstChild("_WorldOrigin")
				local loc = wo and wo:FindFirstChild("Locations")
				if loc then
					local furthest, maxD = nil, 0
					for _, isl in ipairs(loc:GetChildren()) do
						local part = isl:FindFirstChildWhichIsA("BasePart", true) or (isl:IsA("BasePart") and isl)
						if part and isl.Name:find("Island", 1, true) then
							local d = (part.Position - r.Position).Magnitude
							if d > 80 and d < 3500 and d > maxD then
								maxD = d
								furthest = part.Position + Vector3.new(0, 35, 0)
							end
						end
					end
					if furthest then goTo(furthest, S.tweenSpeed) end
				end
			end)
		end
	end
end)

-- تشغيل المهارات و PvP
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
				if S.skillF then pressKey(Enum.KeyCode.F) end
			end)
		end
	end
end)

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
						goTo(hrp.Position + Vector3.new(0, 8, 0), 400)
						equipWeapon()
						buso()
						clickAttack()
					end
				end
			end)
		end
	end
end)

-- ===================== فارم متقدم =====================
-- فارم أقرب وحش
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.25)
		if S.autoNearest and alive() and not S.autoLevel then
			pcall(function()
				local mob = findNearestEnemy()
				if mob then
					local hrp = mob:FindFirstChild("HumanoidRootPart")
					if hrp then bringMobsAround(hrp.Position, nil, 300) end
					attackMob(mob)
				end
			end)
		end
	end
end)

-- فارم وحش محدد
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.25)
		if S.autoFarmMob and alive() and S.farmMob ~= "" then
			pcall(function()
				local mob = findMob(S.farmMob)
				if mob then
					local hrp = mob:FindFirstChild("HumanoidRootPart")
					if hrp then bringMobsAround(hrp.Position, S.farmMob, 300) end
					attackMob(mob)
				end
			end)
		end
	end
end)

-- فارم جزيرة محددة
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.3)
		if S.autoFarmIsland and alive() and S.farmIsland ~= "" then
			pcall(function()
				local r = root()
				local pos = nil
				local base = Islands[SEA]
				if base and base[S.farmIsland] then pos = vecOf(base[S.farmIsland]) end
				if not pos then
					local map = WS:FindFirstChild("Map")
					local model = map and map:FindFirstChild(S.farmIsland, true)
					if model then
						if model:IsA("Model") then
							local ok, cf = pcall(function() return model:GetBoundingBox() end)
							if ok and cf then pos = cf.Position end
						elseif model:IsA("BasePart") then
							pos = model.Position
						end
					end
				end
				if not pos then return end
				local mob = findNearestEnemy(pos, 4000)
				if mob then
					local hrp = mob:FindFirstChild("HumanoidRootPart")
					if hrp then bringMobsAround(hrp.Position, nil, 300) end
					attackMob(mob)
				elseif (r.Position - pos).Magnitude > 120 then
					goTo(pos + Vector3.new(0, 20, 0), S.tweenSpeed)
				end
			end)
		end
	end
end)

-- فارم التوت + تبديل السيرفر
local lastBerry = 0
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.5)
		if (S.autoBerry or S.berryHop) and alive() then
			pcall(function()
				local map = WS:FindFirstChild("Map")
				local berry = findNearestByName({"berry"}, 6000, map or WS)
				if berry then
					goTo(berry.Position + Vector3.new(0, 3, 0), S.tweenSpeed)
					touchPart(berry)
					local prompt = berry:FindFirstChildWhichIsA("ProximityPrompt", true)
					if prompt then firePrompt(prompt) end
				elseif S.berryHop and os.clock() - lastBerry > S.hopDelay then
					lastBerry = os.clock()
					serverHop(true)
				end
			end)
		end
	end
end)

-- صائد النخبة مع تبديل السيرفر
local lastEliteHop = 0
task.spawn(function()
	while not STOP.stopped do
		task.wait(2)
		if S.eliteHop and alive() then
			pcall(function()
				local found = false
				local ef = enemyFolder()
				if ef then
					for _, m in ipairs(ef:GetChildren()) do
						local n = m.Name:lower()
						if n:find("elite", 1, true) or n:find("diablo", 1, true) or n:find("deandre", 1, true) or n:find("urban", 1, true) then
							local h = m:FindFirstChildOfClass("Humanoid")
							if h and h.Health > 0 then found = true break end
						end
					end
				end
				if not found and os.clock() - lastEliteHop > S.hopDelay then
					lastEliteHop = os.clock()
					comm("EliteHunter")
					serverHop(true)
				end
			end)
		end
	end
end)

-- استدعاء / فارم ريب إندرا
task.spawn(function()
	while not STOP.stopped do
		task.wait(1)
		if S.autoIndra and alive() then
			pcall(function() comm("Rip_indra", "Spawn") end)
		end
	end
end)
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.3)
		if S.autoKillIndra and alive() then
			pcall(function()
				local mob = findMob("rip_indra") or findMob("Indra")
				if mob then
					attackMob(mob)
				else
					local m2 = findNearestModelByName({"rip_indra", "indra"}, 8000, WS)
					if m2 then
						local hrp = m2:FindFirstChild("HumanoidRootPart") or m2:FindFirstChildWhichIsA("BasePart", true)
						if hrp then goTo(hrp.Position + Vector3.new(0, 20, 0), S.tweenSpeed) end
					end
				end
			end)
		end
	end
end)

-- استدعاء كيك برنس / فارم دوو كينج مع تبديل السيرفر
task.spawn(function()
	while not STOP.stopped do
		task.wait(1)
		if S.autoSummonCakePrince and alive() then
			pcall(function() comm("CakePrince", "Spawn") end)
		end
	end
end)
local lastDoughHop = 0
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.3)
		if S.doughKingHop and alive() then
			pcall(function()
				local boss = findMob("Dough King") or findMob("Cake Prince")
				if boss then
					attackMob(boss)
				elseif os.clock() - lastDoughHop > S.hopDelay then
					lastDoughHop = os.clock()
					serverHop(true)
				end
			end)
		end
	end
end)

-- قبول مهام العظام + عظام عشوائية
task.spawn(function()
	while not STOP.stopped do
		task.wait(1.5)
		if S.acceptBoneQuest and alive() and not questVisible() then
			pcall(function()
				comm("StartQuest", "HauntedQuest1", 1)
				task.wait(0.3)
				comm("StartQuest", "HauntedQuest1", 2)
			end)
		end
	end
end)
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.3)
		if S.autoRandomBone and alive() then
			pcall(function()
				local mobs = {"Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy"}
				local mob = nil
				for _, n in ipairs(mobs) do
					mob = findMob(n)
					if mob then break end
				end
				if mob then
					local hrp = mob:FindFirstChild("HumanoidRootPart")
					if hrp then bringMobsAround(hrp.Position, nil, 320) end
					attackMob(mob)
				else
					goTo(Vector3.new(-9505, 172, 6158), S.tweenSpeed)
				end
			end)
		end
	end
end)

-- استدعاء / فارم طاغية السماوات
task.spawn(function()
	while not STOP.stopped do
		task.wait(1)
		if S.autoSummonTyrant and alive() then
			pcall(function() comm("Tyrant of the Skies", "Spawn") end)
		end
	end
end)
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.3)
		if S.autoTyrant and alive() then
			pcall(function()
				local mob = findMob("Tyrant")
				if mob then
					attackMob(mob)
				else
					local m2 = findNearestModelByName({"tyrant"}, 8000, WS)
					if m2 then
						local hrp = m2:FindFirstChild("HumanoidRootPart") or m2:FindFirstChildWhichIsA("BasePart", true)
						if hrp then goTo(hrp.Position + Vector3.new(0, 20, 0), S.tweenSpeed) end
					end
				end
			end)
		end
	end
end)

-- قبول مهام البوس تلقائياً
task.spawn(function()
	while not STOP.stopped do
		task.wait(1.5)
		if S.bossAcceptQuest and alive() and not questVisible() then
			pcall(function() comm("StartQuest", "BossQuest", 1) end)
		end
	end
end)

-- ===================== إعدادات إضافية =====================
-- مزامنة تعطيل الإشعارات
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.5)
		noNotify = S.disableNotify
	end
end)

-- تبديل سيرفر تلقائي مع البوت
local lastAutoHop = 0
task.spawn(function()
	while not STOP.stopped do
		task.wait(2)
		if S.autoHop and alive() then
			pcall(function()
				if os.clock() - lastAutoHop > S.hopDelay then
					lastAutoHop = os.clock()
					serverHop(false)
				end
			end)
		end
	end
end)

-- تعيين نقطة الرسبون تلقائياً
task.spawn(function()
	while not STOP.stopped do
		task.wait(5)
		if S.autoSpawn and alive() then
			pcall(function() comm("SetSpawnPoint") end)
		end
	end
end)

-- هاكي الدوران تلقائياً
task.spawn(function()
	while not STOP.stopped do
		task.wait(1.5)
		if S.autoSpinHaki and alive() then
			pcall(function() comm("SpinHaki") end)
		end
	end
end)

-- الوضع الآمن
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.5)
		if S.safeMode and alive() then
			pcall(function()
				if S.fastAttack then S.fastAttack = false end
				if S.killAura then S.killAura = false end
				if S.noclip then S.noclip = false end
				if S.bringMobs then S.bringMobs = false end
			end)
		end
	end
end)

-- إزالة تأثيرات الضرب
task.spawn(function()
	while not STOP.stopped do
		task.wait(1)
		if S.removeVFX then
			pcall(function()
				for _, d in ipairs(WS:GetDescendants()) do
					if d:IsA("ParticleEmitter") or d:IsA("Trail") then
						d.Enabled = false
					end
				end
			end)
		end
	end
end)

-- ===================== الماستري =====================
local lastMasterySkill = 0
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.3)
		local anyMastery = S.autoMasteryFruit or S.autoMasteryGun or S.autoMasterySword
		if anyMastery and alive() then
			pcall(function()
				local h = hum()
				if not h then return end
				local pct = h.MaxHealth > 0 and (h.Health / h.MaxHealth * 100) or 0
				if pct <= S.masteryHealthPct then
					equipWeapon()
					buso()
					local delay = math.max(0.3, S.skillDelay)
					if os.clock() - lastMasterySkill > delay then
						lastMasterySkill = os.clock()
						if S.masteryZ then pressKey(Enum.KeyCode.Z) end
						if S.masteryX then pressKey(Enum.KeyCode.X) end
						if S.masteryC then pressKey(Enum.KeyCode.C) end
						if S.masteryV then pressKey(Enum.KeyCode.V) end
						if S.masteryF then pressKey(Enum.KeyCode.F) end
					end
				else
					local mob = findNearestEnemy()
					if mob then attackMob(mob) end
				end
			end)
		end
	end
end)

-- ===================== الصيد =====================
-- شراء الصنارة تلقائياً
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.5)
		if S.autoBuyRod and alive() and not getTool(S.fishRod) then
			pcall(function() comm("Fishing", "BuyRod", S.fishRod) end)
		end
	end
end)

-- صيد تلقائي
task.spawn(function()
	while not STOP.stopped do
		task.wait(1)
		if S.autoFishing and alive() then
			pcall(function()
				equipTool(S.fishRod)
				comm("Fishing", "Cast", S.fishBait)
			end)
		end
	end
end)

-- اصطياد السمك تلقائياً
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.5)
		if S.autoCatch and alive() then
			pcall(function() comm("Fishing", "Catch") end)
		end
	end
end)

-- بيع السمك تلقائياً
task.spawn(function()
	while not STOP.stopped do
		task.wait(3)
		if S.autoSellFish and alive() then
			pcall(function() comm("Fishing", "Sell") end)
		end
	end
end)

-- إكمال مهمة الصيد تلقائياً
task.spawn(function()
	while not STOP.stopped do
		task.wait(1.5)
		if S.autoCompleteFishQuest and alive() and not questVisible() then
			pcall(function() comm("Fishing", "StartQuest") end)
		end
	end
end)

-- فتح الصناديق / الـ NPC تلقائياً
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.8)
		if S.autoOpenChestNPC and alive() then
			pcall(function()
				local npc = findNPCByName("Fishman")
				if npc then
					local prompt = npc:FindFirstChildWhichIsA("ProximityPrompt", true)
					if prompt then firePrompt(prompt) end
				end
				local chest = findNearestByName({"chest"}, 3000, WS)
				if chest then
					goTo(chest.Position + Vector3.new(0, 3, 0), S.tweenSpeed)
					touchPart(chest)
				end
			end)
		end
	end
end)

-- ===================== المهام والأغراض =====================
-- السيف الملعون المزدوج (CDK)
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.3)
		if S.autoCDK and alive() and not getTool("Cursed Dual Katana") then
			pcall(function()
				local mob = findMob("rip_indra") or findMob("Indra") or findMob("Dough King") or findNearestEnemy()
				if mob then attackMob(mob) end
			end)
		end
	end
end)

-- الكاتانا الثلاثية الحقيقية (TTK)
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.3)
		if S.autoTTK and alive() and not getTool("True Triple Katana") then
			pcall(function()
				local mob = findMob("rip_indra") or findNearestEnemy()
				if mob then attackMob(mob) end
			end)
		end
	end
end)

-- رينجوكو (Rengoku)
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.3)
		if S.autoRengoku and alive() and not getTool("Rengoku") then
			pcall(function()
				local mob = findMob("Arctic Warrior") or findMob("Snow Lurker") or findNearestEnemy()
				if mob then attackMob(mob) end
			end)
		end
	end
end)

-- فارم الإكسسوار
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.3)
		if S.autoAccessory and alive() and S.accessory ~= "" and not getTool(S.accessory) then
			pcall(function()
				local mob = findNearestEnemy()
				if mob then attackMob(mob) end
			end)
		end
	end
end)

-- فارم السلاح الناري
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.3)
		if S.autoGun and alive() and S.gun ~= "" and not getTool(S.gun) then
			pcall(function()
				equipTool(S.gun)
				local mob = findNearestEnemy()
				if mob then attackMob(mob) end
			end)
		end
	end
end)

-- فارم غرض آخر
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.3)
		if S.autoOther and alive() and S.otherItem ~= "" and not getTool(S.otherItem) then
			pcall(function()
				equipTool(S.otherItem)
				local mob = findNearestEnemy()
				if mob then attackMob(mob) end
			end)
		end
	end
end)

-- هاكي الملاحظة V2
task.spawn(function()
	while not STOP.stopped do
		task.wait(1.5)
		if S.autoObsV2 and alive() then
			pcall(function() comm("ObservationV2", "Start") end)
		end
	end
end)

-- ===================== البحر الإضافي =====================
-- ضغط W تلقائياً أثناء الإبحار
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.4)
		if S.autoPressW and alive() and getBoat() then
			pcall(function()
				local VIM = game:GetService("VirtualInputManager")
				VIM:SendKeyEvent(true, Enum.KeyCode.W, false, game)
				task.wait(0.3)
				VIM:SendKeyEvent(false, Enum.KeyCode.W, false, game)
			end)
		end
	end
end)

-- شراء قارب تلقائياً
task.spawn(function()
	while not STOP.stopped do
		task.wait(2)
		if S.autoBuyBoat and alive() and not getBoat() then
			pcall(function() comm("BoatDealer", "Buy") end)
		end
	end
end)

-- هجوم القرش تلقائياً
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.3)
		if S.autoShark and alive() then
			pcall(function()
				local sf = seaFolder()
				if not sf then return end
				for _, m in ipairs(sf:GetChildren()) do
					local n = m.Name:lower()
					if n:find("shark", 1, true) then
						local part = m:FindFirstChild("HumanoidRootPart") or m:FindFirstChildWhichIsA("BasePart", true)
						if part then
							goTo(part.Position + Vector3.new(0, 24, 0), 400)
							local h = m:FindFirstChildOfClass("Humanoid")
							if h and h.Health > 0 then
								equipWeapon()
								buso()
								hitEnemies(part.Position, 140)
								if S.fastAttack then clickAttack() end
							end
							return
						end
					end
				end
			end)
		end
	end
end)

-- تصنيع حدث البحر تلقائياً
task.spawn(function()
	while not STOP.stopped do
		task.wait(2)
		if S.autoSeaCraft and alive() and S.seaCraft ~= "" then
			pcall(function() comm("SeaEventCraft", S.seaCraft) end)
		end
	end
end)

-- جمع جمرة اللازورد (Azure Ember)
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.8)
		if S.autoAzureEmber and alive() then
			pcall(function()
				local part = findNearestByName({"azure ember", "ember"}, 8000, WS)
				if part then
					goTo(part.Position + Vector3.new(0, 4, 0), S.tweenSpeed)
					touchPart(part)
				end
			end)
		end
	end
end)

-- البعد المتجمد (Frozen Dimension)
task.spawn(function()
	while not STOP.stopped do
		task.wait(1)
		if S.autoFrozenDim and alive() then
			pcall(function()
				local map = WS:FindFirstChild("Map")
				local frozen = map and map:FindFirstChild("Frozen Dimension")
				if frozen then
					local part = frozen:IsA("BasePart") and frozen or frozen:FindFirstChildWhichIsA("BasePart", true)
					if part then goTo(part.Position + Vector3.new(0, 20, 0), S.tweenSpeed) end
				end
			end)
		end
	end
end)

-- ===================== العرق والبركان =====================
-- مدرب الدوجو تلقائياً
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.3)
		if S.autoDojo and alive() then
			pcall(function()
				local mob = findMob("Dragon Hunter") or findMob("Dojo Trainer") or findNearestEnemy()
				if mob then attackMob(mob) end
			end)
		end
	end
end)

-- صائد التنين تلقائياً
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.3)
		if S.autoDragonHunter and alive() then
			pcall(function()
				local mob = findMob("Dragon") or findNearestEnemy()
				if mob then attackMob(mob) end
			end)
		end
	end
end)

-- محاكمة دراكو تلقائياً
task.spawn(function()
	while not STOP.stopped do
		task.wait(1)
		if S.autoDracoTrial and alive() then
			pcall(function() comm("DracoTrial", "Start") end)
		end
	end
end)

-- تصنيع بركاني تلقائياً
task.spawn(function()
	while not STOP.stopped do
		task.wait(2)
		if S.autoVolcanoCraft and alive() then
			pcall(function() comm("VolcanoCraft") end)
		end
	end
end)

-- تصنيع المغناطيس البركاني
task.spawn(function()
	while not STOP.stopped do
		task.wait(2)
		if S.autoVolcanicMagnet and alive() then
			pcall(function() comm("VolcanoCraft", "VolcanicMagnet") end)
		end
	end
end)

-- إيجاد / قيادة جزيرة البركان
task.spawn(function()
	while not STOP.stopped do
		task.wait(1)
		if S.autoDriveVolcano and alive() then
			pcall(function()
				local map = WS:FindFirstChild("Map")
				local volcano = map and map:FindFirstChild("Volcano Island")
				if volcano then
					local part = volcano:IsA("BasePart") and volcano or volcano:FindFirstChildWhichIsA("BasePart", true)
					if part then goTo(part.Position + Vector3.new(0, 30, 0), S.tweenSpeed) end
				end
			end)
		end
	end
end)

-- فارم الغولم (Golem)
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.3)
		if S.autoGolem and alive() then
			pcall(function()
				local mob = findMob("Golem") or findNearestEnemy()
				if mob then attackMob(mob) end
			end)
		end
	end
end)

-- جمع العتاد (Gear) تلقائياً
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.8)
		if S.autoCollectGear and alive() then
			pcall(function()
				local part = findNearestByName({"gear"}, 8000, WS)
				if part then
					goTo(part.Position + Vector3.new(0, 4, 0), S.tweenSpeed)
					touchPart(part)
				end
			end)
		end
	end
end)

-- إتمام العرق V2 تلقائياً
task.spawn(function()
	while not STOP.stopped do
		task.wait(2)
		if S.autoRaceV2 and alive() then
			pcall(function() comm("RaceV2", "Start") end)
		end
	end
end)

-- سحب الرافعة تلقائياً (V4)
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.5)
		if S.autoPullLever and alive() then
			pcall(function()
				local lever = findNearestByName({"lever"}, 3000, WS)
				if lever then
					goTo(lever.Position + Vector3.new(0, 3, 0), S.tweenSpeed)
					fireClickDetectors(lever.Parent or lever)
				end
			end)
		end
	end
end)

-- تدريب V4 تلقائياً
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.3)
		if S.autoTrialV4 and alive() then
			pcall(function()
				local mob = findNearestEnemy()
				if mob then attackMob(mob) end
			end)
		end
	end
end)

-- ===================== غارة / لاو / دانجون =====================
-- الانتقال للجزيرة التالية داخل الغارة
task.spawn(function()
	while not STOP.stopped do
		task.wait(1)
		if S.autoNextIsland and alive() and S.autoRaid then
			pcall(function()
				local r = root()
				local ef = enemyFolder()
				local any = false
				if ef then
					for _, m in ipairs(ef:GetChildren()) do
						local h = m:FindFirstChildOfClass("Humanoid")
						if h and h.Health > 0 then any = true break end
					end
				end
				if not any then
					local wo = WS:FindFirstChild("_WorldOrigin")
					local loc = wo and wo:FindFirstChild("Locations")
					if loc then
						local furthest, maxD = nil, 0
						for _, isl in ipairs(loc:GetChildren()) do
							local part = isl:FindFirstChildWhichIsA("BasePart", true) or (isl:IsA("BasePart") and isl)
							if part and isl.Name:find("Island", 1, true) then
								local d = (part.Position - r.Position).Magnitude
								if d > 80 and d < 3500 and d > maxD then
									maxD = d
									furthest = part.Position + Vector3.new(0, 35, 0)
								end
							end
						end
						if furthest then goTo(furthest, S.tweenSpeed) end
					end
				end
			end)
		end
	end
end)

-- أخذ فاكهة من الغارة
task.spawn(function()
	while not STOP.stopped do
		task.wait(1.5)
		if S.raidGetFruit and alive() and S.autoRaid then
			pcall(function() comm("Raid", "GetFruit") end)
		end
	end
end)

-- شراء مايكروشيب لاو / بدء / قتل
task.spawn(function()
	while not STOP.stopped do
		task.wait(2)
		if S.autoStartLaw and alive() then
			pcall(function() comm("Law", "BuyChip") end)
		end
	end
end)
task.spawn(function()
	while not STOP.stopped do
		task.wait(2)
		if S.autoLaw and alive() then
			pcall(function() comm("Law", "Start") end)
		end
	end
end)
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.3)
		if S.autoKillLaw and alive() then
			pcall(function()
				local mob = findMob("Law")
				if mob then
					attackMob(mob)
				else
					local m2 = findNearestModelByName({"law"}, 8000, WS)
					if m2 then
						local hrp = m2:FindFirstChild("HumanoidRootPart") or m2:FindFirstChildWhichIsA("BasePart", true)
						if hrp then goTo(hrp.Position + Vector3.new(0, 20, 0), S.tweenSpeed) end
					end
				end
			end)
		end
	end
end)

-- دانجون تلقائي (TP أعلى/أسفل)
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.5)
		if S.autoDungeon and alive() then
			pcall(function()
				local r = root()
				local mob = findNearestEnemy(nil, 2000)
				if mob then
					attackMob(mob)
				else
					local up = findNearestByName({"up", "stair"}, 1500, WS)
					if up then goTo(up.Position + Vector3.new(0, 4, 0), S.tweenSpeed) end
				end
			end)
		end
	end
end)

-- ===================== لاعب المهمة =====================
-- قبول مهمة اللاعب تلقائياً
task.spawn(function()
	while not STOP.stopped do
		task.wait(1.5)
		if S.autoAcceptPlayerQuest and alive() and not questVisible() then
			pcall(function() comm("PlayerQuest", "Accept") end)
		end
	end
end)

-- قتل اللاعب المستهدف للمهمة تلقائياً
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.3)
		if S.autoKillPlayerQuest and alive() and S.questPlayer ~= "" then
			pcall(function()
				local p = Players:FindFirstChild(S.questPlayer)
				if p and p.Character then
					local hrp = p.Character:FindFirstChild("HumanoidRootPart")
					local h = p.Character:FindFirstChildOfClass("Humanoid")
					if hrp and h and h.Health > 0 then
						goTo(hrp.Position + Vector3.new(0, 6, 0), 400)
						equipWeapon()
						buso()
						clickAttack()
					end
				end
			end)
		end
	end
end)

-- المنطقة الآمنة تلقائياً
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.5)
		if S.autoSafeZone and alive() then
			pcall(function()
				local r = root()
				local safe = findNearestByName({"safe zone", "safe"}, 4000, WS)
				if safe then goTo(safe.Position + Vector3.new(0, 6, 0), S.tweenSpeed) end
			end)
		end
	end
end)

-- ===================== الإسب (ESP) =====================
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
	local rp, maxD, used = r.Position, S.espRange, {}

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
				if hrp then handle(hrp, hrp.Position, p.Name, Color3.fromRGB(90, 200, 255)) end
			end
		end
	end

	if S.espFruits then
		for _, v in ipairs(WS:GetChildren()) do
			if (v:IsA("Tool") or v:IsA("Model")) and string.find(v.Name:lower(), "fruit", 1, true) then
				local h = v:FindFirstChild("Handle") or v:FindFirstChildWhichIsA("BasePart", true)
				if h then handle(h, h.Position, v.Name, Color3.fromRGB(255, 95, 220)) end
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
					if d:IsA("BasePart") and string.find(d.Name:lower(), "chest", 1, true) then
						chestCache[#chestCache + 1] = d
					end
				end
			end
		end
		for _, d in ipairs(chestCache) do
			if d.Parent then handle(d, d.Position, "صندوق", Color3.fromRGB(255, 215, 80)) end
		end
	end

	if S.espNpcs then
		local nf = WS:FindFirstChild("NPCs")
		if nf then
			for _, m in ipairs(nf:GetChildren()) do
				local hrp = m:FindFirstChild("HumanoidRootPart")
				if hrp then handle(hrp, hrp.Position, m.Name, Color3.fromRGB(120, 255, 140)) end
			end
		end
	end

	if S.espFlowers then
		for _, v in ipairs(WS:GetChildren()) do
			if v:IsA("BasePart") and (v.Name == "Flower1" or v.Name == "Flower2") then
				handle(v, v.Position, v.Name == "Flower1" and "زهرة زرقاء" or "زهرة حمراء", Color3.fromRGB(100, 170, 255))
			end
		end
	end

	if S.espBerries then
		local map = WS:FindFirstChild("Map")
		if map then
			for _, d in ipairs(map:GetDescendants()) do
				if d:IsA("BasePart") and d.Name:lower():find("berry", 1, true) then
					handle(d, d.Position, "توت", Color3.fromRGB(200, 110, 255))
				end
			end
		end
	end

	if S.espIsland then
		local map = WS:FindFirstChild("Map")
		if map then
			for _, ch in ipairs(map:GetChildren()) do
				if ch:IsA("Model") or ch:IsA("BasePart") then
					local pos = nil
					if ch:IsA("BasePart") then
						pos = ch.Position
					else
						local hrp = ch:FindFirstChild("HumanoidRootPart") or ch:FindFirstChildWhichIsA("BasePart", true)
						if hrp then pos = hrp.Position end
					end
					if pos then handle(ch, pos, ch.Name, Color3.fromRGB(150, 220, 255)) end
				end
			end
		end
	end

	if S.espSword then
		for _, v in ipairs(WS:GetChildren()) do
			if v:IsA("Tool") or v:IsA("Model") then
				for _, n in ipairs(LegendarySwords) do
					if v.Name:lower():find(n:lower(), 1, true) then
						local h = v:FindFirstChild("Handle") or v:FindFirstChildWhichIsA("BasePart", true)
						if h then handle(h, h.Position, v.Name, Color3.fromRGB(180, 120, 255)) end
						break
					end
				end
			end
		end
	end

	if S.espMirage then
		local map = WS:FindFirstChild("Map")
		local mir = map and map:FindFirstChild("MysticIsland")
		if mir then
			local part = mir:FindFirstChildWhichIsA("BasePart", true) or (mir:IsA("BasePart") and mir)
			if part then handle(part, part.Position, "جزيرة السراب", Color3.fromRGB(255, 120, 255)) end
		end
	end

	if S.espGear then
		for _, v in ipairs(WS:GetChildren()) do
			if v:IsA("BasePart") and v.Name:lower():find("gear", 1, true) then
				handle(v, v.Position, "عتاد", Color3.fromRGB(90, 255, 200))
			end
		end
	end

	if S.espSea then
		local sf = seaFolder()
		if sf then
			for _, m in ipairs(sf:GetChildren()) do
				local part = m:FindFirstChild("HumanoidRootPart") or m:FindFirstChildWhichIsA("BasePart", true)
				if part then handle(part, part.Position, m.Name, Color3.fromRGB(80, 180, 255)) end
			end
		end
	end

	if S.espDealer then
		local nf = WS:FindFirstChild("NPCs")
		if nf then
			for _, m in ipairs(nf:GetChildren()) do
				if m:IsA("Model") and (m.Name:lower():find("dealer", 1, true) or m.Name:lower():find("advanced", 1, true)) then
					local hrp = m:FindFirstChild("HumanoidRootPart")
					if hrp then handle(hrp, hrp.Position, m.Name, Color3.fromRGB(255, 200, 100)) end
				end
			end
		end
	end

	local toRemove = {}
	for k in pairs(espTracked) do
		if not used[k] then toRemove[#toRemove + 1] = k end
	end
	for _, k in ipairs(toRemove) do espDestroy(k) end
end

task.spawn(function()
	while not STOP.stopped do
		task.wait(0.65)
		local any = S.espPlayers or S.espEnemies or S.espBoss or S.espFruits or S.espChest or S.espNpcs or S.espFlowers or S.espBerries or S.espIsland or S.espSword or S.espMirage or S.espGear or S.espSea or S.espDealer
		if any and alive() then
			pcall(espTick)
		elseif not any and next(espTracked) ~= nil then
			local keys = {}
			for key in pairs(espTracked) do keys[#keys + 1] = key end
			for _, k in ipairs(keys) do espDestroy(k) end
		end
	end
end)

-- ===================== الحركة والمراقبة والستات =====================
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.3)
		if alive() then
			pcall(function()
				local h = hum()
				if h then
					if not getBoat() then h.WalkSpeed = S.walkSpeed end
					h.UseJumpPower = true
					h.JumpPower = S.jumpPower
				end
			end)
		end
	end
end)

connect(UIS.JumpRequest, function()
	if S.infJump then
		local h = hum()
		if h then pcall(function() h:ChangeState(Enum.HumanoidStateType.Jumping) end) end
	end
end)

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

task.spawn(function()
	while not STOP.stopped do
		task.wait(0.3)
		if S.autoStatOn and S.autoStat and S.autoStat ~= "" then
			pcall(function() comm("AddPoint", S.autoStat, S.autoStatAmount) end)
		end
	end
end)

-- المشي على الماء
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.1)
		if S.walkOnWater and alive() then
			local r = root()
			if r then
				if not Runtime.waterPart or not Runtime.waterPart.Parent then
					local wp = Instance.new("Part")
					wp.Name = "BFLWaterWalk"
					wp.Size = Vector3.new(24, 1, 24)
					wp.Anchored = true
					wp.Transparency = 1
					wp.CanCollide = true
					wp.Parent = WS
					Runtime.waterPart = wp
				end
				if r.Position.Y <= 2 then
					Runtime.waterPart.CFrame = CFrame.new(r.Position.X, -2.5, r.Position.Z)
				else
					Runtime.waterPart.CFrame = CFrame.new(0, -500, 0)
				end
			end
		elseif Runtime.waterPart then
			pcall(function() Runtime.waterPart:Destroy() end)
			Runtime.waterPart = nil
		end
	end
end)

-- طيران يدوي
connect(RunService.RenderStepped, function()
	if S.fly and alive() then
		local r = root()
		if not r then return end
		if not Runtime.flyBV or Runtime.flyBV.Parent ~= r then
			stopFly()
			pcall(function()
				local bv = Instance.new("BodyVelocity")
				bv.Name = "BFLFly"
				bv.MaxForce = Vector3.new(1e5, 1e5, 1e5)
				bv.Velocity = Vector3.zero
				bv.Parent = r
				Runtime.flyBV = bv
				local bg = Instance.new("BodyGyro")
				bg.Name = "BFLFlyG"
				bg.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
				bg.P = 1e4
				bg.Parent = r
				Runtime.flyBG = bg
			end)
		end
		if Runtime.flyBV and Runtime.flyBG then
			local cam, h = WS.CurrentCamera, hum()
			local dir = h and (h.MoveDirection * S.flySpeed) or Vector3.zero
			if UIS:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0, S.flySpeed, 0) end
			if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then dir = dir - Vector3.new(0, S.flySpeed, 0) end
			Runtime.flyBV.Velocity = dir
			if cam then Runtime.flyBG.CFrame = cam.CFrame end
		end
	else
		if Runtime.flyBV or Runtime.flyBG then stopFly() end
	end
end)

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
	local exp, beli, frag = "?", 0, 0
	pcall(function()
		exp = tostring(lp.Data.Exp.Value)
		beli = lp.Data.Money.Value
		frag = lp.Data.Fragments and lp.Data.Fragments.Value or 0
	end)
	UIx.status.Text = string.format("🎯 المستوى: %d  |  💰 %s  |  🔮 %s  |  ✨ %s", lv, tostring(beli), tostring(frag), exp)
	UIx.worldStatus.Text = string.format("🌊 البحر: %d  |  👥 اللاعبين: %d", SEA, #Players:GetPlayers())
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
						if t:IsA("Tool") then list[#list + 1] = t.Name end
					end
				end
				UIx.weaponDrop.setOptions(list)
			end)
		end
	end
end)

toast("Blox Fruits Legend Pro", "تم التحميل ✅ اضغط زر BF لفتح القائمة")
