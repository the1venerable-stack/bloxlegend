--[[
	⚔️ BLOX FRUITS LEGEND ULTRA 2026 — أسطورة الفواكه (الإصدار 8.0)
	▶ متوافق مع تحديث بلوكس فروت 30 & 31 (ديسمبر 2026 — الكريسماس / فينوم / التنين / لفل 3000)
	▶ تحديثات الإصدار 8.0:
	  • نظام الموجة والقفل (Wave & Target Lock): يقتل كل بوت بالكامل واحداً واحداً ولا يرجع للي رسبن إلا بعد إنهاء الباقي
	  • تجميع الوحوش (Bring Mobs) عبر زر واضح (مفعّل = يجمع الكل / مطفأ = يقتل واحد واحد بدون تجميع)
	  • ضرب جميع البوتات المحيطة (Multi-Hit All) حتى 60 هدفاً في نفس الضربة بدون اقتصار على بوت واحد
	  • نظام المهمة الذكي: يأخذ المهمة مرة واحدة فقط ويتحقق منها ولا يعيد أخذها أو يلغيها إلا بعد انتهائها أو تغيّر اللفل
	  • ضبط سرعة الحركة والطيران على القيمة المثالية ضمن حدود اللعبة (Tween 300 / Walk 32 / Fly 150) مع حماية Anti-Rubberband
--]]

repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local WS = game:GetService("Workspace")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local VirtualUser = game:GetService("VirtualUser")
local VirtualInputManager = game:GetService("VirtualInputManager")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local StarterGui = game:GetService("StarterGui")
local Lighting = game:GetService("Lighting")
local GuiService = game:GetService("GuiService")
local lp = Players.LocalPlayer

local unpack = table.unpack or unpack

local SEA = ({
	[2753915549] = 1, [85211729168715] = 1,
	[4442272183] = 2, [79091703265657] = 2,
	[7449423635] = 3, [100117331123089] = 3,
})[game.PlaceId]

-- ===================== الحالة الافتراضية =====================
local S = {
	-- التلفيل والفارم
	autoLevel = false,
	autoQuest = true,
	farmMode = "فوق الوحش",
	farmHeight = 14,
	tweenSpeed = 300,
	usePortals = true,
	fastAttack = true,
	fastDelay = 0.015,
	hitAllMobs = true,
	killAura = false,
	auraRadius = 60,
	auraPrediction = true,
	bringMobs = true,
	bringRadius = 280,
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
	-- فارم إضافي
	autoFactory = false,
	autoPirateRaid = false,
	autoCakePrince = false,
	autoBones = false,
	-- الفواكه
	autoFruitTP = false,
	autoFruitFly = false,
	autoStoreFruit = false,
	autoRandomFruit = false,
	fruitTarget = "Venom",
	fruitSniper = false,
	fruitSniperTP = false,
	-- البوسات
	autoBoss = false,
	boss = "",
	autoAllBoss = false,
	autoElite = false,
	-- الأحداث وتحديث الكريسماس 2026 (Update 31)
	autoChristmas = false,
	autoGiftBoxes = false,
	autoKrampus = false,
	autoPresentDrop = false,
	autoSantaDelivery = false,
	autoWinterGacha = false,
	autoSeaLairs = false,
	autoCollectRelics = false,
	autoChefIngredients = false,
	autoMagnetEvent = false,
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
	espGifts = false,
	espSeaLairs = false,
	espSecrets = false,
	espRange = 5000,
	-- اللاعب
	walkSpeed = 32,
	jumpPower = 50,
	noclip = false,
	infJump = false,
	walkOnWater = false,
	fly = false,
	flySpeed = 150,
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
	skillDelay = 0.25,
	-- PvP
	attackPlayer = false,
	-- الإعدادات
	uiScale = 1,
	whiteScreen = false,
	-- فارم متقدم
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
	autoRejoinKick = true,
	autoSaveCfg = true,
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

local function toast(title, text)
	if S.disableNotify then return end
	pcall(function()
		StarterGui:SetCore("SendNotification", {Title = title, Text = text, Duration = 5})
	end)
end

if not SEA then
	toast("Blox Fruits Legend Pro", "هذا السكربت يعمل داخل لعبة Blox Fruits فقط")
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
		if d.Name == "BFL_ESP" or d.Name == "BFL_ESPHL" or d.Name == "BFLWaterWalk" or d.Name == "BFLFarmHold" or d.Name == "BFLFly" or d.Name == "BFLFlyG" then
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

local Runtime = {
	activeTween = nil,
	isMoving = false,
	isFarmingHover = false,
	hoverPos = nil,
	lookTarget = nil,
	currentTargetMob = nil,
	lastKilledPos = nil,
	waveSet = setmetatable({}, {__mode = "k"}),
	questState = {
		id = nil,
		index = nil,
		mob = nil,
		acceptedAt = 0,
		goneSince = nil,
		lastAttempt = 0,
		failCount = 0,
		bypassUntil = 0,
	},
	lastMobPos = nil,
	lastMobName = "",
	currentTask = "خامل",
	flyBV = nil,
	flyBG = nil,
	farmBV = nil,
	waterPart = nil,
	holdingW = false,
}

local function stopFly()
	if Runtime.flyBV then pcall(function() Runtime.flyBV:Destroy() end); Runtime.flyBV = nil end
	if Runtime.flyBG then pcall(function() Runtime.flyBG:Destroy() end); Runtime.flyBG = nil end
end

local function stopFarmHold()
	Runtime.isFarmingHover = false
	Runtime.hoverPos = nil
	Runtime.lookTarget = nil
	if Runtime.farmBV then pcall(function() Runtime.farmBV:Destroy() end); Runtime.farmBV = nil end
	pcall(function()
		local c = lp.Character
		local h = c and c:FindFirstChildOfClass("Humanoid")
		if h and not Runtime.isMoving then h.PlatformStand = false end
	end)
end

local function cancelMove()
	Runtime.isMoving = false
	if Runtime.activeTween then
		pcall(function() Runtime.activeTween:Cancel() end)
		Runtime.activeTween = nil
	end
	pcall(function()
		local c = lp.Character
		local h = c and c:FindFirstChildOfClass("Humanoid")
		if h and not Runtime.isFarmingHover then h.PlatformStand = false end
	end)
end

-- تعافي فوري عند موت الشخصية وإعادة الرسبون
connect(lp.CharacterAdded, function(newChar)
	cancelMove()
	stopFarmHold()
	stopFly()
	Runtime.currentTargetMob = nil
	Runtime.lastKilledPos = nil
	table.clear(Runtime.waveSet)
	task.spawn(function()
		local h = newChar:WaitForChild("Humanoid", 10)
		newChar:WaitForChild("HumanoidRootPart", 10)
		task.wait(0.3)
		if STOP.stopped then return end
		if h then
			if S.walkSpeed ~= 16 then h.WalkSpeed = S.walkSpeed end
			if S.jumpPower ~= 50 then h.UseJumpPower = true; h.JumpPower = S.jumpPower end
		end
	end)
end)

-- إعادة الانضمام التلقائي عند الطرد أو انقطاع الاتصال أثناء الـ AFK
connect(GuiService.ErrorMessageChanged, function(msg)
	if S.autoRejoinKick and msg and msg ~= "" then
		task.delay(2, function()
			pcall(function() TeleportService:Teleport(game.PlaceId, lp) end)
		end)
	end
end)

local function anyHoverFarmActive()
	return S.autoLevel or S.autoMaterial or S.autoFactory or S.autoPirateRaid
		or S.autoCakePrince or S.autoBones or S.autoBoss or S.autoAllBoss
		or S.autoElite or S.volcano or S.kitsune or S.sukuna or S.yinyang
		or S.mirage or S.autoRaid or S.autoNearest or S.autoFarmMob
		or S.autoFarmIsland or S.autoKillIndra or S.doughKingHop
		or S.autoTyrant or S.autoMasteryFruit or S.autoMasteryGun
		or S.autoMasterySword or S.autoCDK or S.autoTTK or S.autoRengoku
		or S.autoAccessory or S.autoGun or S.autoOther or S.autoDojo
		or S.autoDragonHunter or S.autoGolem or S.autoTrialV4
		or S.autoKillLaw or S.autoDungeon or S.autoKrampus or S.autoGiftBoxes
		or S.autoChristmas or S.autoSeaLairs or S.autoChefIngredients
		or S.autoSantaDelivery or S.autoCollectRelics or S.autoMagnetEvent
end

local function anyNoclipActive()
	if S.safeMode then return false end
	return S.noclip or Runtime.isMoving or Runtime.isFarmingHover or anyHoverFarmActive() or S.autoFruitFly or S.fruitSniper
end

genv.__BFLegendStop = function()
	STOP.stopped = true
	cancelMove()
	stopFarmHold()
	stopFly()
	if Runtime.holdingW then
		Runtime.holdingW = false
		pcall(function() VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.W, false, game) end)
	end
	if Runtime.waterPart then
		pcall(function() Runtime.waterPart:Destroy() end)
		Runtime.waterPart = nil
	end
	pcall(function()
		local c = lp.Character
		local h = c and c:FindFirstChildOfClass("Humanoid")
		if h then
			h.PlatformStand = false
			if WS.CurrentCamera then WS.CurrentCamera.CameraSubject = h end
		end
	end)
	for _, c in ipairs(connections) do
		pcall(function() c:Disconnect() end)
	end
	table.clear(connections)
	pcall(function()
		local pg = lp:FindFirstChild("PlayerGui")
		if pg then
			local g = pg:FindFirstChild("BFLegendUI")
			if g then g:Destroy() end
			local w = pg:FindFirstChild("BFLWhiteScreen")
			if w then w:Destroy() end
		end
		for _, d in ipairs(WS:GetDescendants()) do
			if d.Name == "BFL_ESP" or d.Name == "BFL_ESPHL" then
				d:Destroy()
			end
		end
	end)
end

-- ===================== الاتصال بالريموتات =====================
local Remotes = RS:WaitForChild("Remotes", 15)
local CommF = Remotes and Remotes:WaitForChild("CommF_", 10)
if not CommF then
	toast("Blox Fruits Legend Pro", "تعذر الاتصال بالسيرفر — أعد الدخول وحاول مرة ثانية")
	return
end

local NetCache = {atk = nil, hit = nil, commE = nil, lastCheck = 0}
local function resolveNetRemotes()
	if NetCache.atk and NetCache.hit and NetCache.atk.Parent and NetCache.hit.Parent then
		return NetCache.atk, NetCache.hit
	end
	if os.clock() - NetCache.lastCheck < 1.5 then
		return NetCache.atk, NetCache.hit
	end
	NetCache.lastCheck = os.clock()
	pcall(function()
		local mods = RS:FindFirstChild("Modules")
		local net = mods and mods:FindFirstChild("Net")
		if net then
			NetCache.atk = net:FindFirstChild("RE/RegisterAttack") or net:FindFirstChild("RegisterAttack")
			NetCache.hit = net:FindFirstChild("RE/RegisterHit") or net:FindFirstChild("RegisterHit")
			if not NetCache.atk or not NetCache.hit then
				for _, ch in ipairs(net:GetDescendants()) do
					if ch:IsA("RemoteEvent") then
						local nl = ch.Name:lower()
						if nl:find("registerattack", 1, true) then NetCache.atk = ch end
						if nl:find("registerhit", 1, true) then NetCache.hit = ch end
					end
				end
			end
		end
		if Remotes then
			NetCache.commE = Remotes:FindFirstChild("CommE")
		end
	end)
	return NetCache.atk, NetCache.hit
end
resolveNetRemotes()

-- ===================== أدوات مساعدة =====================
local function comm(...)
	local args = {...}
	local ok, res = pcall(function()
		return CommF:InvokeServer(unpack(args))
	end)
	if ok then return res end
	return nil
end

local function char() return lp.Character end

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

local function alive() return root() ~= nil end

local function lvl()
	local ok, v = pcall(function() return lp.Data.Level.Value end)
	if ok and type(v) == "number" then return v end
	return 1
end

local function backpack() return lp:FindFirstChildOfClass("Backpack") end
local function enemyFolder() return WS:FindFirstChild("Enemies") end
local function seaFolder() return WS:FindFirstChild("SeaBeasts") end

local function getBoat()
	local h = hum()
	if h and h.SeatPart then return h.SeatPart.Parent end
	return nil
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
	if UIS:GetFocusedTextBox() then return end
	pcall(function()
		VirtualInputManager:SendKeyEvent(true, kc, false, game)
		task.wait(0.03)
		VirtualInputManager:SendKeyEvent(false, kc, false, game)
	end)
end

-- بوابات كل البحار لتفادي الطيران فوق مسافات مستحيلة (Underwater City / Sky / Cursed Ship / Sea 3 Portals)
local SEA_PORTALS = {
	[1] = {
		{pos = Vector3.new(61163.85, 11.67, 1819.78), zoneCheck = function(p) return p.X > 40000 end, exitPos = Vector3.new(3864.68, 6.73, -1926.21)}, -- Underwater City
		{pos = Vector3.new(-7894.62, 5545.49, -380.29), zoneCheck = function(p) return p.Y > 4000 end}, -- Upper Sky 3
		{pos = Vector3.new(-4607.82, 872.54, -1667.55), zoneCheck = function(p) return p.Y > 650 and p.Y < 4000 end}, -- Sky 2
	},
	[2] = {
		{pos = Vector3.new(923.21, 126.97, 32852.83), zoneCheck = function(p) return p.Z > 25000 end, exitPos = Vector3.new(-6508.55, 89.03, -132.83)}, -- Cursed Ship
		{pos = Vector3.new(2284.91, 15.15, 905.48), zoneCheck = function(p) return false end}, -- Flamingo Room
	},
	[3] = {
		{pos = Vector3.new(-12471.16, 374.94, -7551.67)}, -- Mansion
		{pos = Vector3.new(-5074.45, 314.51, -2991.05)},  -- Castle On The Sea
		{pos = Vector3.new(5747.82, 610.45, -276.22)},    -- Hydra Island
		{pos = Vector3.new(28286.35, 14896.53, 102.62), zoneCheck = function(p) return p.Y > 10000 end}, -- Temple Of Time
	},
}

local lastPortalTime = 0
local function tryPortalShortcut(destPos)
	if not S.usePortals or S.autoRaid or S.autoDungeon then return false end
	if os.clock() - lastPortalTime < 1.2 then return false end
	local r = root()
	if not r then return false end
	local curPos = r.Position
	local curDist = (destPos - curPos).Magnitude

	-- في البحر الأول: الخروج من Underwater City إلى البحر الرئيسي
	if SEA == 1 and curPos.X > 40000 and destPos.X < 40000 then
		lastPortalTime = os.clock()
		comm("requestEntrance", Vector3.new(3864.68, 6.73, -1926.21))
		task.wait(0.35)
		return true
	end
	-- في البحر الثاني: الخروج من Cursed Ship إلى المقبرة
	if SEA == 2 and curPos.Z > 25000 and destPos.Z < 25000 then
		lastPortalTime = os.clock()
		comm("requestEntrance", Vector3.new(-6508.55, 89.03, -132.83))
		task.wait(0.35)
		return true
	end

	local portals = SEA_PORTALS[SEA]
	if not portals then return false end

	-- بوابات المناطق المعزولة (تشتغل حتى لو المسافة أقل من 4000)
	for _, p in ipairs(portals) do
		if p.zoneCheck and p.zoneCheck(destPos) and not p.zoneCheck(curPos) then
			lastPortalTime = os.clock()
			comm("requestEntrance", p.pos)
			task.wait(0.35)
			local nr = root()
			if nr and (nr.Position - p.pos).Magnitude < 2500 then
				return true
			end
		end
	end

	if destPos.Y < -500 or curPos.Y < -500 then return false end
	if curDist < 3200 then return false end

	local bestPortal, bestDist = nil, curDist - 1800
	for _, p in ipairs(portals) do
		if not p.zoneCheck then
			local d = (destPos - p.pos).Magnitude
			if d < bestDist then
				bestDist = d
				bestPortal = p.pos
			end
		end
	end
	if bestPortal then
		lastPortalTime = os.clock()
		comm("requestEntrance", bestPortal)
		task.wait(0.35)
		local nr = root()
		if nr and (nr.Position - bestPortal).Magnitude < 800 then
			return true
		end
	end
	return false
end

-- انتقال سلس بالطيران مع PlatformStand ومنع الاهتزاز والانقطاع
local function goTo(target, speed, stopCheck)
	if STOP.stopped then return false end
	local r = root()
	if not r then return false end
	local pos = vecOf(target)
	if not pos then return false end

	local h = hum()
	if h and h.Sit and not S.autoSail and not S.pressF then
		pcall(function() h.Sit = false end)
	end

	tryPortalShortcut(pos)
	r = root()
	if not r then return false end

	local d = (pos - r.Position).Magnitude
	if d <= 10 then
		r.AssemblyLinearVelocity = Vector3.zero
		r.CFrame = CFrame.new(pos) * (r.CFrame - r.CFrame.Position)
		return true
	end

	local function tweenSegment(segPos, overrideSpeed, retried)
		local cr = root()
		local ch = hum()
		if not cr then return false end
		local segDist = (segPos - cr.Position).Magnitude
		if segDist <= 10 then
			cr.AssemblyLinearVelocity = Vector3.zero
			cr.CFrame = CFrame.new(segPos) * (cr.CFrame - cr.CFrame.Position)
			return true
		end
		cancelMove()
		Runtime.isMoving = true
		if ch then pcall(function() ch.PlatformStand = true end) end

		local spd = math.clamp(overrideSpeed or speed or S.tweenSpeed or 300, 80, 350)
		local dur = math.max(0.03, segDist / spd)
		local targetCF = CFrame.new(segPos) * (cr.CFrame - cr.CFrame.Position)
		local t = TweenService:Create(cr, TweenInfo.new(dur, Enum.EasingStyle.Linear), {CFrame = targetCF})
		Runtime.activeTween = t

		local finished = false
		local conn = t.Completed:Connect(function() finished = true end)
		t:Play()
		local startTime = os.clock()
		local bestDist = segDist
		local rubberbanded = false
		while not finished do
			if STOP.stopped or not alive() or (stopCheck and stopCheck()) or (os.clock() - startTime > dur + 3.5) then
				pcall(function() t:Cancel() end)
				if conn then conn:Disconnect() end
				if Runtime.activeTween == t then Runtime.activeTween = nil end
				Runtime.isMoving = false
				local nh = hum()
				if nh and not Runtime.isFarmingHover then pcall(function() nh.PlatformStand = false end) end
				return false
			end
			local curR = root()
			if curR then
				local curDist = (segPos - curR.Position).Magnitude
				if curDist < bestDist then
					bestDist = curDist
				elseif curDist > bestDist + 140 then
					rubberbanded = true
					pcall(function() t:Cancel() end)
					break
				end
				curR.AssemblyLinearVelocity = Vector3.zero
				curR.AssemblyAngularVelocity = Vector3.zero
			end
			RunService.Heartbeat:Wait()
		end
		if conn then conn:Disconnect() end
		if Runtime.activeTween == t then Runtime.activeTween = nil end
		Runtime.isMoving = false
		if rubberbanded and not retried and not STOP.stopped and alive() and (not stopCheck or not stopCheck()) then
			task.wait(0.15)
			return tweenSegment(segPos, math.max(180, math.min(250, spd * 0.8)), true)
		end
		local nh = hum()
		if nh and not Runtime.isFarmingHover then pcall(function() nh.PlatformStand = false end) end
		return not rubberbanded
	end

	-- للمسافات الطويلة فوق البحر فقط، نحلق بارتفاع آمن ثم نهبط عمودياً فوق الهدف
	if d > 900 and pos.Y > -150 and r.Position.Y > -150 and r.Position.Y < 110 then
		local safeY = math.max(pos.Y + 12, 110)
		if not tweenSegment(Vector3.new(pos.X, safeY, pos.Z)) then return false end
	end
	return tweenSegment(pos)
end

-- انتقال ذكي لأزرار الانتقال المباشر (يستخدم البوابات أولاً ثم طيران سريع إذا المسافة كبيرة لتجنب الحماية)
local function tpTo(target)
	cancelMove()
	local r = root()
	if not r then return end
	local pos = vecOf(target)
	if not pos then return end
	tryPortalShortcut(pos)
	r = root()
	if not r then return end
	if (pos - r.Position).Magnitude <= 320 then
		pcall(function()
			r.AssemblyLinearVelocity = Vector3.zero
			r.CFrame = CFrame.new(pos) * (r.CFrame - r.CFrame.Position)
		end)
	else
		goTo(pos, math.clamp(S.tweenSpeed or 300, 250, 320))
	end
end

local function clickAttack()
	if UIS:GetFocusedTextBox() then return end
	pcall(function()
		local c = lp.Character
		local tool = c and c:FindFirstChildOfClass("Tool")
		if tool then pcall(function() tool:Activate() end) end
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

local function toolCategory(tool)
	if not tool then return "" end
	local ok, cat = pcall(function()
		return tostring(tool:GetAttribute("WeaponType") or tool.ToolTip or ""):lower()
	end)
	return ok and cat or ""
end

local function isMelee(tool)
	if not tool then return false end
	if MELEE_NAMES[tool.Name:lower()] then return true end
	local cat = toolCategory(tool)
	return cat == "melee" or cat == "fighting style"
end

local function equipCategory(cats)
	local c = char()
	local h = hum()
	if not c or not h or h.Health <= 0 then return false end
	local cur = c:FindFirstChildOfClass("Tool")
	if cur then
		local ct = toolCategory(cur)
		for _, want in ipairs(cats) do
			if ct:find(want, 1, true) then return true end
		end
	end
	local bag = backpack()
	if bag then
		for _, t in ipairs(bag:GetChildren()) do
			if t:IsA("Tool") then
				local ct = toolCategory(t)
				for _, want in ipairs(cats) do
					if ct:find(want, 1, true) then
						pcall(function() h:EquipTool(t) end)
						return true
					end
				end
			end
		end
	end
	return false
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
		if cur and toolCategory(cur):find("sword", 1, true) then return end
		for _, t in ipairs(bag:GetChildren()) do
			if t:IsA("Tool") and toolCategory(t):find("sword", 1, true) then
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
	if not c:FindFirstChild("HasBuso") and os.clock() - lastBuso > 1.2 then
		lastBuso = os.clock()
		comm("Buso")
	end
end

-- محرك الضرب الأسرع على الإطلاق (يضرب جميع البوتات المحيطة دفعة واحدة)
local lastRemoteHit = 0
local function hitFolderTargets(folder, centerPos, radius, namePrefix)
	local RegisterAttack, RegisterHit = resolveNetRemotes()
	if not (RegisterAttack and RegisterHit) then return false end
	local minInterval = math.max(0.01, S.fastDelay or 0.015)
	if os.clock() - lastRemoteHit < minInterval then return true end
	local r = root()
	if not r or not folder then return false end
	local center = centerPos or r.Position
	local rad = radius or 95
	local hits, primary, closest = {}, nil, math.huge
	local lowPrefix = (not S.hitAllMobs and namePrefix and namePrefix ~= "") and namePrefix:lower() or nil
	for _, m in ipairs(folder:GetChildren()) do
		if m:IsA("Model") and (not lowPrefix or m.Name:lower():find(lowPrefix, 1, true)) then
			local h = m:FindFirstChildOfClass("Humanoid")
			local hitPart = m:FindFirstChild("HumanoidRootPart") or m:FindFirstChild("Head") or m:FindFirstChildWhichIsA("BasePart", true)
			if hitPart and (not h or h.Health > 0) then
				local d = (hitPart.Position - center).Magnitude
				local playerDist = (hitPart.Position - r.Position).Magnitude
				if d <= rad and playerDist <= 95 then
					if d < closest then
						closest = d
						primary = hitPart
					end
					hits[#hits + 1] = {m, hitPart}
					if #hits >= 60 then break end
				end
			end
		end
	end
	if primary and #hits > 0 then
		lastRemoteHit = os.clock()
		local ok = pcall(function()
			RegisterAttack:FireServer(0)
			RegisterHit:FireServer(primary, hits)
		end)
		return ok
	end
	return false
end

local function hitEnemies(centerPos, radius, namePrefix)
	return hitFolderTargets(enemyFolder(), centerPos, radius, namePrefix)
end

local function hitSeaBeasts(centerPos, radius, namePrefix)
	return hitFolderTargets(seaFolder(), centerPos, radius, namePrefix)
end

local KNOWN_BOSSES = {
	["The Gorilla King"] = Vector3.new(-1128, 40, -525),
	["Bobby"] = Vector3.new(-1140, 15, 4322),
	["Yeti"] = Vector3.new(1201, 144, -1550),
	["Mob Leader"] = Vector3.new(-2850, 7, 5354),
	["Vice Admiral"] = Vector3.new(-4950, 29, 4320),
	["Warden"] = Vector3.new(5200, 38, 700),
	["Chief Warden"] = Vector3.new(5200, 38, 700),
	["Swan"] = Vector3.new(5230, 38, 740),
	["Magma Admiral"] = Vector3.new(-5530, 12, 8850),
	["Magma General"] = Vector3.new(-5530, 12, 8850),
	["Fishman Lord"] = Vector3.new(61350, 31, 1100),
	["Wysper"] = Vector3.new(-7925, 5550, -640),
	["Sky Warlord"] = Vector3.new(-7925, 5550, -640),
	["Thunder God"] = Vector3.new(-7750, 5634, -2330),
	["Lightning God"] = Vector3.new(-7750, 5634, -2330),
	["Cyborg"] = Vector3.new(6130, 10, 3915),
	["Saber Expert"] = Vector3.new(-1458, 30, -50),
	["Greybeard"] = Vector3.new(-5040, 28, 4320),
	["Diamond"] = Vector3.new(-1736, 198, -236),
	["Jeremy"] = Vector3.new(2316, 449, 787),
	["Fajita"] = Vector3.new(-2085, 73, -3270),
	["Don Swan"] = Vector3.new(2288, 15, 860),
	["Smoke Admiral"] = Vector3.new(-5078, 24, -5352),
	["Awakened Ice Admiral"] = Vector3.new(6473, 297, -6944),
	["Tide Keeper"] = Vector3.new(-3795, 105, -11420),
	["Darkbeard"] = Vector3.new(3780, 22, -3498),
	["Cursed Captain"] = Vector3.new(916, 181, 33422),
	["Order"] = Vector3.new(-6217, 28, -5053),
	["Stone"] = Vector3.new(-1049, 40, 6791),
	["Island Empress"] = Vector3.new(5730, 602, 199),
	["Kilo Admiral"] = Vector3.new(2889, 424, -7233),
	["Captain Elephant"] = Vector3.new(-13393, 319, -8423),
	["Beautiful Pirate"] = Vector3.new(5370, 22, -89),
	["Cake Queen"] = Vector3.new(-710, 381, -11150),
	["Longma"] = Vector3.new(-10218, 332, -9444),
	["Soul Reaper"] = Vector3.new(-9524, 315, 6656),
	["Dough King"] = Vector3.new(-2100, 70, -12165),
	["Cake Prince"] = Vector3.new(-2100, 70, -12165),
	["rip_indra True Form"] = Vector3.new(-5333, 424, -2673),
	["Tyrant of the Skies"] = Vector3.new(-16500, 180, 1500),
	["Krampus"] = Vector3.new(0, 50, 0),
	["Leviathan"] = true,
	["Terror Shark"] = true,
	["Frost Warden"] = true,
	["Terror of the Skies"] = true,
	["Ashen Tyrant"] = true,
	["Abyss Walker"] = true,
	["Hellfire Gas"] = true,
	["The Great Pumpkin"] = true,
}

local function isBossModel(m)
	if not m or not m:IsA("Model") then return false end
	if KNOWN_BOSSES[m.Name] or string.find(m.Name, "Boss", 1, true) then
		return true
	end
	local h = m:FindFirstChildOfClass("Humanoid")
	return h ~= nil and h.MaxHealth >= 15000
end

local function exactMobMatch(instName, mobName)
	if not instName or not mobName or mobName == "" then return false end
	local nl = instName:lower()
	local low = mobName:lower()
	if nl == low then return true end
	if nl:sub(1, #low) == low then
		local nxt = nl:sub(#low + 1, #low + 1)
		if nxt == "" or nxt == " " or nxt == "[" then return true end
	end
	return false
end

local function findMob(name, refPos, maxDist, strict)
	if not name or name == "" then return nil end
	local ef = enemyFolder()
	if not ef then return nil end
	local r = root()
	local origin = refPos or (r and r.Position)
	local low = name:lower()
	local bestExact, bdExact = nil, math.huge
	local bestAny, bdAny = nil, math.huge
	for _, m in ipairs(ef:GetChildren()) do
		if m:IsA("Model") then
			local h = m:FindFirstChildOfClass("Humanoid")
			local hrp = m:FindFirstChild("HumanoidRootPart")
			if h and hrp and h.Health > 0 then
				local nl = m.Name:lower()
				local d = origin and (hrp.Position - origin).Magnitude or 0
				if not maxDist or d <= maxDist then
					if exactMobMatch(m.Name, name) then
						if d < bdExact then bdExact = d; bestExact = m end
					elseif not strict and nl:find(low, 1, true) then
						if d < bdAny then bdAny = d; bestAny = m end
					end
				end
			end
		end
	end
	return bestExact or (not strict and bestAny or nil)
end

-- البحث في ReplicatedStorage عن البوسات البعيدة غير المحملة بعد في StreamingEnabled
local function findUnstreamedBossPos(name)
	if not name or name == "" then return nil end
	local low = name:lower()
	for _, m in ipairs(RS:GetChildren()) do
		if m:IsA("Model") and (exactMobMatch(m.Name, name) or m.Name:lower():find(low, 1, true)) then
			local hrp = m:FindFirstChild("HumanoidRootPart") or m:FindFirstChildWhichIsA("BasePart", true)
			if hrp then return hrp.Position end
		end
	end
	local known = KNOWN_BOSSES[name]
	if typeof(known) == "Vector3" and known.Magnitude > 10 then
		return known
	end
	return nil
end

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
				if d < bd then bd = d; best = m end
			end
		end
	end
	return best
end

-- تجميع الوحوش الحقيقي (يعمل فقط عند تفعيل الزر وعند القرب لضمان ملكية الشبكة وعدم إعادة ضبط دم الوحش)
local function bringMobsAround(targetPos, nameFilter, radius)
	if not S.bringMobs or S.safeMode or not targetPos then return end
	local r = root()
	if not r or (r.Position - targetPos).Magnitude > 140 then return end
	local ef = enemyFolder()
	if not ef then return end
	local rad = math.min(350, radius or S.bringRadius or 280)
	local lowFilter = nameFilter and nameFilter:lower() or nil
	pcall(function()
		if type(sethiddenproperty) == "function" then
			sethiddenproperty(lp, "SimulationRadius", math.huge)
			pcall(sethiddenproperty, lp, "MaxSimulationRadius", math.huge)
		end
	end)
	local count = 0
	for _, m in ipairs(ef:GetChildren()) do
		if count >= 50 then break end
		if m:IsA("Model") and not isBossModel(m) and (not lowFilter or m.Name:lower():find(lowFilter, 1, true)) then
			local hrp = m:FindFirstChild("HumanoidRootPart")
			local h = m:FindFirstChildOfClass("Humanoid")
			if hrp and h and h.Health > 0 then
				local d = (hrp.Position - targetPos).Magnitude
				if d <= rad and d > 2.5 then
					count = count + 1
					pcall(function()
						hrp.CanCollide = false
						hrp.CFrame = CFrame.new(targetPos) * (hrp.CFrame - hrp.CFrame.Position)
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
	local h = S.farmHeight or 14
	if S.farmMode == "تحت الوحش" then
		return Vector3.new(0, -h, 0)
	elseif S.farmMode == "خلف الوحش" then
		return Vector3.new(0, 4, h)
	end
	return Vector3.new(0, h, 0)
end

local function performAttack(centerPos, radius, nameFilter)
	equipWeapon()
	buso()
	if S.safeMode then
		clickAttack()
		return
	end
	local filter = S.hitAllMobs and nil or nameFilter
	if not hitEnemies(centerPos, radius or 95, filter) then
		clickAttack()
	end
end

-- الهجوم مع التثبيت السلس فوق الوحش وقفل الهدف حتى يموت (طيران سلس إذا المسافة > 28)
local function attackMob(mob, customOffsetY, stopCheck)
	if not mob or not mob.Parent then return end
	local hrp = mob:FindFirstChild("HumanoidRootPart")
	local h = mob:FindFirstChildOfClass("Humanoid")
	if not hrp or not h or h.Health <= 0 then return end

	local offset = customOffsetY and Vector3.new(0, customOffsetY, 0) or getFarmOffset()
	local r = root()
	if not r then return end

	local targetPos = hrp.Position + offset
	local dist = (r.Position - targetPos).Magnitude

	if dist > 28 then
		Runtime.isFarmingHover = false
		goTo(targetPos, S.tweenSpeed, function()
			if stopCheck and stopCheck() then return true end
			local ch = mob:FindFirstChildOfClass("Humanoid")
			local chrp = mob:FindFirstChild("HumanoidRootPart")
			if not mob.Parent or not ch or ch.Health <= 0 or not chrp then return true end
			local cr = root()
			return cr and (cr.Position - (chrp.Position + offset)).Magnitude <= 22
		end)
		if stopCheck and stopCheck() then stopFarmHold(); return end
		if not mob.Parent or h.Health <= 0 then return end
	end

	local curHrp = mob:FindFirstChild("HumanoidRootPart")
	if not curHrp then return end
	targetPos = curHrp.Position + offset
	Runtime.hoverPos = targetPos
	Runtime.lookTarget = curHrp.Position
	Runtime.isFarmingHover = true

	performAttack(curHrp.Position, 95, mob.Name)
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
		if useTweenFallback then goTo(part.Position) else tpTo(part.Position) end
	end
end

local function firePrompt(prompt)
	if not prompt then return end
	pcall(function()
		if prompt:IsA("ProximityPrompt") then
			if type(fireproximityprompt) == "function" then
				fireproximityprompt(prompt)
			else
				prompt:InputHoldBegin()
				task.wait(prompt.HoldDuration or 0.1)
				prompt:InputHoldEnd()
			end
		end
	end)
end

local function fireClickDetectors(parent)
	if not parent or type(fireclickdetector) ~= "function" then return end
	for _, d in ipairs(parent:GetDescendants()) do
		if d:IsA("ClickDetector") then
			pcall(function() fireclickdetector(d) end)
		end
	end
end

-- بحث BFS حقيقي (O(1) queue) حتى 40,000 عنصر لعدم تفويت الصناديق والهدايا والتوت والآثار
local function findNearestByName(names, maxDist, rootFolder, requireVisible)
	local r = root()
	if not r then return nil end
	local best, bd = nil, maxDist or math.huge
	local lowerNames = {}
	for i, key in ipairs(names) do lowerNames[i] = key:lower() end
	local function match(n)
		local nl = n:lower()
		for i = 1, #lowerNames do
			if nl:find(lowerNames[i], 1, true) then return true end
		end
		return false
	end
	local queue = {rootFolder or WS}
	local head, visited = 1, 0
	while head <= #queue and visited < 40000 do
		local cur = queue[head]
		head = head + 1
		visited = visited + 1
		for _, ch in ipairs(cur:GetChildren()) do
			if ch:IsA("BasePart") or ch:IsA("Model") or ch:IsA("Folder") then
				if (ch:IsA("BasePart") or ch:IsA("Model")) and match(ch.Name) then
					local p = ch:IsA("BasePart") and ch or (ch:FindFirstChild("HumanoidRootPart") or ch:FindFirstChildWhichIsA("BasePart", true))
					if p and p:IsA("BasePart") and (not requireVisible or p.Transparency < 1) then
						local d = (p.Position - r.Position).Magnitude
						if d < bd then bd = d; best = p end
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

local function findNearestModelByName(names, maxDist, rootFolder)
	local r = root()
	if not r then return nil end
	local best, bd = nil, maxDist or math.huge
	local lowerNames = {}
	for i, key in ipairs(names) do lowerNames[i] = key:lower() end
	local function match(n)
		local nl = n:lower()
		for i = 1, #lowerNames do
			if nl:find(lowerNames[i], 1, true) then return true end
		end
		return false
	end
	local queue = {rootFolder or WS}
	local head, visited = 1, 0
	while head <= #queue and visited < 40000 do
		local cur = queue[head]
		head = head + 1
		visited = visited + 1
		for _, ch in ipairs(cur:GetChildren()) do
			if ch:IsA("Model") then
				if match(ch.Name) then
					local hrp = ch:FindFirstChild("HumanoidRootPart") or ch:FindFirstChildWhichIsA("BasePart", true)
					if hrp and hrp:IsA("BasePart") then
						local d = (hrp.Position - r.Position).Magnitude
						if d < bd then bd = d; best = ch end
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

local function findNearestFruit(targetFilter)
	local r = root()
	if not r then return nil, nil end
	local lowFilter = (targetFilter and targetFilter ~= "") and targetFilter:lower() or nil
	local bestFruit, bestHandle, bestDist = nil, nil, math.huge
	for _, v in ipairs(WS:GetChildren()) do
		if v:IsA("Tool") or v:IsA("Model") then
			local nl = v.Name:lower()
			if nl:find("fruit", 1, true) and (not lowFilter or nl:find(lowFilter, 1, true)) then
				local handle = v:FindFirstChild("Handle") or v:FindFirstChildWhichIsA("BasePart", true)
				if handle and handle.Position.Y > -500 then
					local d = (handle.Position - r.Position).Magnitude
					if d < bestDist then bestDist = d; bestFruit = v; bestHandle = handle end
				end
			end
		end
	end
	return bestFruit, bestHandle
end

local function findEnemySpawnPos(mobName, refPos, maxDist)
	local wo = WS:FindFirstChild("_WorldOrigin")
	local spawns = wo and wo:FindFirstChild("EnemySpawns")
	if not spawns or not mobName then return nil end
	local best, bd = nil, maxDist or math.huge
	for _, sp in ipairs(spawns:GetChildren()) do
		if sp:IsA("BasePart") and exactMobMatch(sp.Name, mobName) then
			if refPos then
				local d = (sp.Position - refPos).Magnitude
				if d < bd then bd = d; best = sp.Position end
			else
				return sp.Position
			end
		end
	end
	return best
end

local function findAllEnemySpawns(mobName, refPos, maxDist)
	local list = {}
	local wo = WS:FindFirstChild("_WorldOrigin")
	local spawns = wo and wo:FindFirstChild("EnemySpawns")
	if not spawns or not mobName then return list end
	local limit = maxDist or 3000
	for _, sp in ipairs(spawns:GetChildren()) do
		if sp:IsA("BasePart") and exactMobMatch(sp.Name, mobName) then
			if not refPos or (sp.Position - refPos).Magnitude <= limit then
				list[#list + 1] = sp.Position
			end
		end
	end
	return list
end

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

local function findNearestQuestNPC(nearPos, maxDist)
	local nf = WS:FindFirstChild("NPCs")
	if not nf or not nearPos then return nil end
	local best, bd = nil, maxDist or 220
	for _, m in ipairs(nf:GetChildren()) do
		if m:IsA("Model") then
			local hrp = m:FindFirstChild("HumanoidRootPart") or m:FindFirstChildWhichIsA("BasePart", true)
			if hrp then
				local d = (hrp.Position - nearPos).Magnitude
				local nl = m.Name:lower()
				if d < bd and (nl:find("quest", 1, true) or nl:find("giver", 1, true) or nl:find("adventurer", 1, true) or nl:find("villager", 1, true) or nl:find("keeper", 1, true) or nl:find("mayor", 1, true) or nl:find("neptune", 1, true) or nl:find("marine", 1, true) or nl:find("mole", 1, true) or nl:find("freezeburg", 1, true) or nl:find("crew", 1, true) or d < 40) then
					bd = d
					best = hrp.Position
				end
			end
		end
	end
	return best
end

local function getTool(name)
	local c, b = char(), backpack()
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

local function equipTool(name)
	local t = getTool(name)
	if t then
		local h = hum()
		if h then pcall(function() h:EquipTool(t) end) end
	end
end

-- ===================== بيانات المهام والجزر المحدثة (فصل إحداثيات الـ NPC عن إحداثيات الوحوش) =====================
local Quests = {
  [1] = {
    {min=1,   max=9,    mob="Bandit",             id="BanditQuest1",   index=1, npcPos={1059.37,15.45,1550.42},    mobPos={1045.96,27.00,1560.82}},
    {min=10,  max=14,   mob="Monkey",             id="JungleQuest",    index=1, npcPos={-1598.09,35.55,153.38},    mobPos={-1448.51,67.85,11.46}},
    {min=15,  max=29,   mob="Gorilla",            id="JungleQuest",    index=2, npcPos={-1598.09,35.55,153.38},    mobPos={-1129.88,40.46,-525.42}},
    {min=30,  max=39,   mob="Pirate",             id="BuggyQuest1",    index=1, npcPos={-1141.07,4.10,3831.55},    mobPos={-1103.51,13.75,3896.09}},
    {min=40,  max=59,   mob="Brute",              id="BuggyQuest1",    index=2, npcPos={-1141.07,4.10,3831.55},    mobPos={-1140.08,14.80,4322.92}},
    {min=60,  max=74,   mob="Desert Bandit",      id="DesertQuest",    index=1, npcPos={894.49,5.14,4392.43},      mobPos={924.79,6.44,4481.58}},
    {min=75,  max=89,   mob="Desert Officer",     id="DesertQuest",    index=2, npcPos={894.49,5.14,4392.43},      mobPos={1608.28,8.61,4371.00}},
    {min=90,  max=99,   mob="Snow Bandit",        id="SnowQuest",      index=1, npcPos={1389.74,88.15,-1298.91},   mobPos={1354.34,87.27,-1393.94}},
    {min=100, max=119,  mob="Snowman",            id="SnowQuest",      index=2, npcPos={1389.74,88.15,-1298.91},   mobPos={1201.64,144.57,-1550.06}},
    {min=120, max=149,  mob="Chief Petty Officer",id="MarineQuest2",   index=1, npcPos={-5039.59,27.35,4324.68},   mobPos={-4881.23,22.65,4273.75}},
    {min=150, max=174,  mob="Sky Bandit",         id="SkyQuest",       index=1, npcPos={-4839.53,716.37,-2619.44}, mobPos={-4953.20,295.74,-2899.22}},
    {min=175, max=189,  mob="Dark Master",        id="SkyQuest",       index=2, npcPos={-4839.53,716.37,-2619.44}, mobPos={-5259.84,391.39,-2229.03}},
    {min=190, max=209,  mob="Prisoner",           id="PrisonerQuest",  index=1, npcPos={5308.93,1.66,475.12},      mobPos={5098.97,-0.32,474.23}},
    {min=210, max=249,  mob="Dangerous Prisoner", id="PrisonerQuest",  index=2, npcPos={5308.93,1.66,475.12},      mobPos={5654.56,15.63,866.29}},
    {min=250, max=274,  mob="Toga Warrior",       id="ColosseumQuest", index=1, npcPos={-1580.05,6.35,-2986.48},   mobPos={-1820.21,51.68,-2740.66}},
    {min=275, max=299,  mob="Gladiator",          id="ColosseumQuest", index=2, npcPos={-1580.05,6.35,-2986.48},   mobPos={-1292.83,56.38,-3339.03}},
    {min=300, max=324,  mob="Military Soldier",   id="MagmaQuest",     index=1, npcPos={-5313.37,10.95,8515.29},   mobPos={-5411.16,11.08,8454.29}},
    {min=325, max=374,  mob="Military Spy",       id="MagmaQuest",     index=2, npcPos={-5313.37,10.95,8515.29},   mobPos={-5802.86,86.26,8828.85}},
    {min=375, max=399,  mob="Fishman Warrior",    id="FishmanQuest",   index=1, npcPos={61122.65,18.49,1569.40},  mobPos={60878.30,18.48,1543.75}},
    {min=400, max=449,  mob="Fishman Commando",   id="FishmanQuest",   index=2, npcPos={61122.65,18.49,1569.40},  mobPos={61922.63,18.48,1493.93}},
    {min=450, max=474,  mob="God's Guard",        id="SkyExp1Quest",   index=1, npcPos={-4721.89,843.87,-1949.97}, mobPos={-4710.04,845.27,-1927.30}},
    {min=475, max=524,  mob="Shanda",             id="SkyExp1Quest",   index=2, npcPos={-7859.10,5544.19,-381.48},  mobPos={-7678.48,5566.40,-497.21}},
    {min=525, max=549,  mob="Royal Squad",        id="SkyExp2Quest",   index=1, npcPos={-7906.82,5634.66,-1412.00}, mobPos={-7624.25,5658.13,-1467.35}},
    {min=550, max=624,  mob="Royal Soldier",      id="SkyExp2Quest",   index=2, npcPos={-7906.82,5634.66,-1412.00}, mobPos={-7836.75,5645.66,-1790.62}},
    {min=625, max=649,  mob="Galley Pirate",      id="FountainQuest",  index=1, npcPos={5259.82,37.35,4050.03},    mobPos={5551.02,78.90,3930.41}},
    {min=650, max=9999, mob="Galley Captain",     id="FountainQuest",  index=2, npcPos={5259.82,37.35,4050.03},    mobPos={5441.95,42.50,4950.09}},
  },
  [2] = {
    {min=700,  max=724,  mob="Raider",            id="Area1Quest",        index=1, npcPos={-429.54,71.77,1836.18},     mobPos={-728.32,52.77,2345.77}},
    {min=725,  max=774,  mob="Mercenary",         id="Area1Quest",        index=2, npcPos={-429.54,71.77,1836.18},     mobPos={-1004.32,80.15,1424.61}},
    {min=775,  max=799,  mob="Swan Pirate",       id="Area2Quest",        index=1, npcPos={632.70,73.11,918.67},       mobPos={1068.66,137.61,1322.10}},
    {min=800,  max=874,  mob="Factory Staff",     id="Area2Quest",        index=2, npcPos={632.70,73.11,918.67},       mobPos={73.07,81.86,-27.47}},
    {min=875,  max=899,  mob="Marine Lieutenant", id="MarineQuest3",      index=1, npcPos={-2440.80,71.71,-3216.07},  mobPos={-2821.37,75.89,-3070.08}},
    {min=900,  max=949,  mob="Marine Captain",    id="MarineQuest3",      index=2, npcPos={-2440.80,71.71,-3216.07},  mobPos={-1861.23,80.17,-3254.69}},
    {min=950,  max=974,  mob="Zombie",            id="ZombieQuest",       index=1, npcPos={-5497.06,47.59,-795.24},   mobPos={-5657.77,78.96,-928.68}},
    {min=975,  max=999,  mob="Vampire",           id="ZombieQuest",       index=2, npcPos={-5497.06,47.59,-795.24},   mobPos={-6037.66,32.18,-1340.65}},
    {min=1000, max=1049, mob="Snow Trooper",      id="SnowMountainQuest", index=1, npcPos={609.86,400.12,-5372.26},   mobPos={549.14,427.38,-5563.69}},
    {min=1050, max=1099, mob="Winter Warrior",    id="SnowMountainQuest", index=2, npcPos={609.86,400.12,-5372.26},   mobPos={1142.74,475.63,-5199.41}},
    {min=1100, max=1124, mob="Lab Subordinate",   id="IceSideQuest",      index=1, npcPos={-6064.07,15.24,-4902.98},  mobPos={-5707.47,15.95,-4513.39}},
    {min=1125, max=1174, mob="Horned Warrior",    id="IceSideQuest",      index=2, npcPos={-6064.07,15.24,-4902.98},  mobPos={-6341.36,15.95,-5723.16}},
    {min=1175, max=1199, mob="Magma Ninja",       id="FireSideQuest",     index=1, npcPos={-5428.03,15.06,-5299.43},  mobPos={-5449.67,76.65,-5808.20}},
    {min=1200, max=1249, mob="Lava Pirate",       id="FireSideQuest",     index=2, npcPos={-5428.03,15.06,-5299.43},  mobPos={-5213.33,49.73,-4701.45}},
    {min=1250, max=1274, mob="Ship Deckhand",     id="ShipQuest1",        index=1, npcPos={1037.80,125.09,32911.60},  mobPos={1206.06,149.57,33092.49}},
    {min=1275, max=1299, mob="Ship Engineer",     id="ShipQuest1",        index=2, npcPos={1037.80,125.09,32911.60},  mobPos={1036.78,64.28,33074.14}},
    {min=1300, max=1324, mob="Ship Steward",      id="ShipQuest2",        index=1, npcPos={968.80,125.09,33244.12},   mobPos={1006.88,149.01,33366.95}},
    {min=1325, max=1349, mob="Ship Officer",      id="ShipQuest2",        index=2, npcPos={968.80,125.09,33244.12},   mobPos={1182.53,204.90,33445.61}},
    {min=1350, max=1374, mob="Arctic Warrior",    id="FrostQuest",        index=1, npcPos={5667.66,26.80,-6486.09},   mobPos={5966.24,62.97,-6179.38}},
    {min=1375, max=1424, mob="Snow Lurker",       id="FrostQuest",        index=2, npcPos={5667.66,26.80,-6486.09},   mobPos={5407.07,69.19,-6880.88}},
    {min=1425, max=1449, mob="Sea Soldier",       id="ForgottenQuest",    index=1, npcPos={-3054.45,235.54,-10142.82},mobPos={-2898.78,27.01,-9776.41}},
    {min=1450, max=9999, mob="Water Fighter",     id="ForgottenQuest",    index=2, npcPos={-3054.45,235.54,-10142.82},mobPos={-3309.07,325.17,-10422.44}},
  },
  [3] = {
    {min=1500, max=1524, mob="Pirate Millionaire",   id="PiratePortQuest",   index=1, npcPos={-290.08,42.90,5581.59},     mobPos={-246.00,47.31,5584.10}},
    {min=1525, max=1574, mob="Pistol Billionaire",   id="PiratePortQuest",   index=2, npcPos={-290.08,42.90,5581.59},     mobPos={-187.33,86.24,6013.51}},
    {min=1575, max=1599, mob="Dragon Crew Warrior",  id="DragonCrewQuest",   index=1, npcPos={6735.11,127.42,-711.15},    mobPos={7014.84,196.36,-1024.29}},
    {min=1600, max=1624, mob="Dragon Crew Archer",   id="DragonCrewQuest",   index=2, npcPos={6735.11,127.42,-711.15},    mobPos={6792.60,535.42,454.47}},
    {min=1625, max=1649, mob="Hydra Enforcer",       id="VenomCrewQuest",    index=1, npcPos={5206.40,1004.10,748.35},    mobPos={4704.02,1043.86,679.61}},
    {min=1650, max=1699, mob="Venomous Assailant",   id="VenomCrewQuest",    index=2, npcPos={5206.40,1004.10,748.35},    mobPos={4731.27,1090.17,1078.17}},
    {min=1700, max=1724, mob="Marine Commodore",     id="MarineTreeIsland",  index=1, npcPos={2180.55,27.82,-6741.55},    mobPos={2286.00,73.13,-7159.80}},
    {min=1725, max=1774, mob="Marine Rear Admiral",  id="MarineTreeIsland",  index=2, npcPos={2180.55,27.82,-6741.55},    mobPos={3656.77,160.52,-7001.59}},
    {min=1775, max=1824, mob="Fishman Raider",       id="DeepForestIsland3", index=1, npcPos={-10581.66,330.87,-8761.19}, mobPos={-10407.52,331.76,-8368.51}},
    {min=1825, max=1849, mob="Forest Pirate",        id="DeepForestIsland",  index=1, npcPos={-13234.04,331.49,-7625.40}, mobPos={-13274.47,332.37,-7769.58}},
    {min=1850, max=1899, mob="Mythological Pirate",  id="DeepForestIsland",  index=2, npcPos={-13234.04,331.49,-7625.40}, mobPos={-13680.60,501.08,-6991.18}},
    {min=1900, max=1924, mob="Jungle Pirate",        id="DeepForestIsland2", index=1, npcPos={-12680.38,389.97,-9902.02}, mobPos={-12256.16,331.73,-10485.83}},
    {min=1925, max=1974, mob="Musketeer Pirate",     id="DeepForestIsland2", index=2, npcPos={-12680.38,389.97,-9902.02}, mobPos={-13457.90,391.54,-9859.17}},
    {min=1975, max=1999, mob="Reborn Skeleton",      id="HauntedQuest1",     index=1, npcPos={-9479.22,141.22,5566.09},   mobPos={-8763.72,165.72,6159.86}},
    {min=2000, max=2024, mob="Living Zombie",        id="HauntedQuest1",     index=2, npcPos={-9479.22,141.22,5566.09},   mobPos={-10144.13,138.62,5838.08}},
    {min=2025, max=2049, mob="Demonic Soul",         id="HauntedQuest2",     index=1, npcPos={-9516.99,172.02,6078.47},   mobPos={-9505.87,172.10,6158.99}},
    {min=2050, max=2074, mob="Posessed Mummy",       id="HauntedQuest2",     index=2, npcPos={-9516.99,172.02,6078.47},   mobPos={-9582.02,6.25,6205.47}},
    {min=2075, max=2099, mob="Peanut Scout",         id="NutsIslandQuest",   index=1, npcPos={-2104.39,38.10,-10194.22},  mobPos={-2143.24,47.72,-10029.99}},
    {min=2100, max=2124, mob="Peanut President",     id="NutsIslandQuest",   index=2, npcPos={-2104.39,38.10,-10194.22},  mobPos={-1859.35,38.10,-10422.42}},
    {min=2125, max=2149, mob="Ice Cream Chef",       id="IceCreamIslandQuest",index=1,npcPos={-820.65,65.82,-10965.80},   mobPos={-872.24,65.81,-10919.95}},
    {min=2150, max=2199, mob="Ice Cream Commander",  id="IceCreamIslandQuest",index=2,npcPos={-820.65,65.82,-10965.80},   mobPos={-558.06,112.04,-11290.77}},
    {min=2200, max=2224, mob="Cookie Crafter",       id="CakeQuest1",        index=1, npcPos={-2021.32,37.80,-12028.73},  mobPos={-2374.13,37.79,-12125.30}},
    {min=2225, max=2249, mob="Cake Guard",           id="CakeQuest1",        index=2, npcPos={-2021.32,37.80,-12028.73},  mobPos={-1598.30,43.77,-12244.58}},
    {min=2250, max=2274, mob="Baking Staff",         id="CakeQuest2",        index=1, npcPos={-1927.92,37.80,-12842.54},  mobPos={-1887.80,77.61,-12998.35}},
    {min=2275, max=2299, mob="Head Baker",           id="CakeQuest2",        index=2, npcPos={-1927.92,37.80,-12842.54},  mobPos={-2216.18,82.88,-12869.29}},
    {min=2300, max=2324, mob="Cocoa Warrior",        id="ChocQuest1",        index=1, npcPos={233.23,29.88,-12201.23},    mobPos={-21.55,80.57,-12352.38}},
    {min=2325, max=2349, mob="Chocolate Bar Battler",id="ChocQuest1",        index=2, npcPos={233.23,29.88,-12201.23},    mobPos={582.59,77.18,-12463.16}},
    {min=2350, max=2374, mob="Sweet Thief",          id="ChocQuest2",        index=1, npcPos={150.51,30.69,-12774.50},    mobPos={165.18,76.05,-12600.83}},
    {min=2375, max=2399, mob="Candy Rebel",          id="ChocQuest2",        index=2, npcPos={150.51,30.69,-12774.50},    mobPos={134.86,77.24,-12876.54}},
    {min=2400, max=2449, mob="Candy Pirate",         id="CandyQuest1",       index=1, npcPos={-1150.04,20.38,-14446.33},  mobPos={-1310.50,26.01,-14562.40}},
    {min=2450, max=2474, mob="Isle Outlaw",          id="TikiQuest1",        index=1, npcPos={-16547.75,61.14,-173.41},   mobPos={-16303.14,188.16,-268.92}},
    {min=2475, max=2524, mob="Island Boy",           id="TikiQuest1",        index=2, npcPos={-16547.75,61.14,-173.41},   mobPos={-16303.14,188.16,-268.92}},
    {min=2525, max=2549, mob="Isle Champion",        id="TikiQuest2",        index=2, npcPos={-16539.08,55.69,1051.57},   mobPos={-16748.46,94.38,1129.71}},
    {min=2550, max=2599, mob="Serpent Hunter",       id="TikiQuest3",        index=1, npcPos={-16665.19,104.60,1579.69},  mobPos={-16959.27,110.61,1669.60}},
    {min=2600, max=2624, mob="Reef Bandit",          id="SubmergedQuest1",   index=1, npcPos={11106,-2058,9154},          mobPos={11106,-2058,9154}},
    {min=2625, max=2649, mob="Coral Pirate",         id="SubmergedQuest1",   index=2, npcPos={10655,-2018,9254},          mobPos={10655,-2018,9254}},
    {min=2650, max=2674, mob="Sea Chanter",          id="SubmergedQuest2",   index=1, npcPos={10699,-1988,9995},          mobPos={10699,-1988,9995}},
    {min=2675, max=2699, mob="Ocean Prophet",        id="SubmergedQuest2",   index=2, npcPos={11110,-1950,10128},         mobPos={11110,-1950,10128}},
    {min=2700, max=9999, mob="Grand Devotee",        id="SubmergedQuest3",   index=2, npcPos={9577,-1928,9936},           mobPos={9577,-1928,9936}},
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
    ["Chocolate Island"] = {231.74,25.33,-12199.05},
    ["Tiki Outpost"] = {-16220.0,160.0,430.0},
    ["Submerged Island"] = {10800.0,-2000.0,9600.0},
    ["Temple Of Time"] = {28286.35,14896.53,102.62},
  },
}

local Materials = {
	[1] = {
		{name = "Leather", mob = "Pirate", pos = {-1211.87, 4.78, 3916.83}},
		{name = "Scrap Metal", mob = "Brute", pos = {-1132.42, 14.84, 4293.30}},
		{name = "Magma Ore", mob = "Military Spy", pos = {-5850.28, 77.28, 8848.67}},
		{name = "Angel Wings", mob = "Royal Soldier", pos = {-7827.15, 5606.91, -1705.58}},
		{name = "Fish Tail", mob = "Fishman Warrior", pos = {60878.30, 18.48, 1543.75}},
	},
	[2] = {
		{name = "Leather", mob = "Marine Captain", pos = {-2010.50, 73.00, -3326.62}},
		{name = "Scrap Metal", mob = "Mercenary", pos = {-972.30, 73.04, 1419.29}},
		{name = "Magma Ore", mob = "Lava Pirate", pos = {-5234.60, 51.95, -4732.27}},
		{name = "Mystic Droplet", mob = "Water Fighter", pos = {-3214.21, 298.69, -10543.68}},
		{name = "Vampire Fang", mob = "Vampire", pos = {-5999.20, 6.43, -1290.05}},
		{name = "Radioactive Material", mob = "Factory Staff", pos = {73.07, 81.86, -27.47}},
		{name = "Ectoplasm", mob = "Ship Deckhand", pos = {1206.05, 149.56, 33092.48}},
	},
	[3] = {
		{name = "Leather", mob = "Jungle Pirate", pos = {-11975.78, 331.77, -10620.03}},
		{name = "Scrap Metal", mob = "Pirate Millionaire", pos = {-289.63, 43.82, 5583.66}},
		{name = "Conjured Cocoa", mob = "Chocolate Bar Battler", pos = {744.79, 24.76, -12637.72}},
		{name = "Dragon Scale", mob = "Dragon Crew Warrior", pos = {5824.06, 51.38, -1106.69}},
		{name = "Gunpowder", mob = "Pistol Billionaire", pos = {-379.61, 73.84, 5928.52}},
		{name = "Fish Tail", mob = "Fishman Raider", pos = {-10407.52, 331.76, -8368.51}},
		{name = "Mini Tusk", mob = "Mythological Pirate", pos = {-13516.04, 469.81, -6899.16}},
		{name = "Demonic Wisp", mob = "Demonic Soul", pos = {-9503.38, 172.13, 6143.06}},
		{name = "Bones", mob = "Reborn Skeleton", pos = {-8763.72, 165.72, 6159.86}},
	},
}

local ExtraIslands = {
	[1] = {"Pirate Starter", "Marine Starter", "Middle Town", "Jungle", "Pirate Village", "Desert", "Frozen Village", "Marine Fortress", "Skylands", "Prison", "Colosseum", "Magma Village", "Underwater City", "Upper Skylands", "Fountain City", "North Pole"},
	[2] = {"North Pole", "Christmas Island"},
	[3] = {"Tiki Outpost", "Submerged Island", "North Pole", "Christmas Island", "Temple Of Time"},
}

local RaidChips = {"Flame", "Ice", "Quake", "Light", "Dark", "String", "Rumble", "Magma", "Human: Buddha", "Sand", "Bird: Phoenix", "Dough", "Shadow", "Control", "Spirit", "Venom", "Dragon", "Kitsune", "Magnet"}
local StatList = {"Melee", "Defense", "Sword", "Gun", "Demon Fruit"}
local FruitNames = {
	"Rocket", "Spin", "Chop", "Spring", "Bomb", "Smoke", "Spike", "Flame", "Ice", "Sand",
	"Dark", "Eagle", "Diamond", "Light", "Rubber", "Ghost", "Magma", "Quake", "Buddha", "Love",
	"Spider", "Sound", "Phoenix", "Portal", "Rumble", "Lightning", "Pain", "Blizzard", "Creation",
	"Gravity", "Mammoth", "T-Rex", "Dough", "Shadow", "Venom", "Control", "Spirit", "Dragon",
	"Leopard", "Kitsune", "Gas", "Yeti", "Tiger", "Magnet",
}
local RedeemCodes = {
	"EASTEREXP", "LIGHTNINGABUSE", "SUB2GAMERROBOT_EXP1", "SUB2GAMERROBOT_RESET1",
	"KITT_RESET", "Sub2CaptainMaui", "kittgaming", "Sub2Fer999", "Enyu_is_Pro",
	"Magicbus", "JCWK", "Starcodeheo", "Bluxxy", "fudd10_v2",
	"Sub2NoobMaster123", "Sub2UncleKizaru", "Sub2Daigrock", "Axiore", "TantaiGaming",
	"StrawHatMaine", "Sub2OfficialNoobie", "Fudd10", "Bignews", "TheGreatAce", "CHANDLER",
}

local Rods = {"Fishing Rod", "Bronze Rod", "Iron Rod", "Coral Rod", "Sunken Rod", "Mythical Rod", "Leviathan Rod", "Magnet Rod"}
local Baits = {"Basic Bait", "Apple Bait", "Golden Bait", "Bread Bait", "Shrimp Bait", "Truffle Bait", "Mystery Bait", "Shark Bait"}
local Accessories = {"Black Cape", "Swordsman Hat", "Tomoe Ring", "Pale Scarf", "Swan Glasses", "Dark Coat", "Lei", "Valkyrie Helmet", "Bandanna", "Pretty Helmet", "Skeleton Key", "Krampus Antlers Crown", "Elf Hat", "Santa Hat"}
local Guns = {"Slingshot", "Musket", "Flintlock", "Refined Slingshot", "Cannon", "Refined Musket", "Refined Flintlock", "Bazooka", "Acidum Rifle", "Kabucha", "Serpent Bow", "Soul Guitar", "Skull Guitar"}
local Swords = {"Katana", "Cutlass", "Iron Machete", "Dual Katana", "Shark Saw", "Twin Hooks", "Pipe", "Soul Cane", "Jitte", "Triple Katana", "Dual-Headed Blade", "Wando", "Bisento", "Pole (2nd Form)", "Saddi", "Shisui", "Rengoku", "Koko", "Saber", "Trident", "Tushita", "Yama", "Cursed Dual Katana", "Dark Blade", "True Triple Katana"}
local LegendarySwords = {"Wando", "Bisento", "Pole (2nd Form)", "Saddi", "Shisui", "Rengoku", "Koko", "Saber", "Trident", "Tushita", "Yama", "Cursed Dual Katana", "Dark Blade", "True Triple Katana"}
local SeaZones = {"Zone 1", "Zone 2", "Zone 3", "Zone 4", "Zone 5", "Zone 6"}

local function questFor(lv)
	local list = Quests[SEA]
	if not list then return nil end
	for _, q in ipairs(list) do
		if lv >= q.min and lv <= q.max then return q end
	end
	return list[#list]
end

local function storeFruitTool(tool)
	if not tool then return false end
	local orig = nil
	pcall(function() orig = tool:GetAttribute("OriginalName") end)
	local clean = tool.Name:gsub(" Fruit", "")
	local candidates = {}
	if orig and orig ~= "" then candidates[#candidates + 1] = tostring(orig) end
	candidates[#candidates + 1] = clean .. "-" .. clean
	candidates[#candidates + 1] = clean
	candidates[#candidates + 1] = tool.Name
	for _, id in ipairs(candidates) do
		local res = comm("StoreFruit", id, tool)
		if res then return true end
	end
	return false
end

local function httpGet(url)
	if type(game.HttpGet) == "function" then
		return game:HttpGet(url)
	end
	local req = (type(request) == "function" and request)
		or (type(http_request) == "function" and http_request)
		or (syn and type(syn.request) == "function" and syn.request)
	if req then
		local res = req({Url = url, Method = "GET"})
		return res and res.Body
	end
	error("HttpGet غير متاح")
end

local function serverHop(lowPlayers)
	local ok, err = pcall(function()
		local url = "https://games.roblox.com/v1/games/" .. tostring(game.PlaceId) .. "/servers/Public?sortOrder=" .. (lowPlayers and "Asc" or "Desc") .. "&limit=100"
		local body = httpGet(url)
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
		toast("Blox Fruits Legend Pro", "تعذر تبديل السيرفر: " .. tostring(err))
	end
end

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

local function resolveIslandPos(name)
	if not name or name == "" then return nil end
	local base = Islands[SEA]
	if base and base[name] then return vecOf(base[name]) end
	local map = WS:FindFirstChild("Map")
	local model = map and map:FindFirstChild(name)
	if not model and map then model = map:FindFirstChild(name, true) end
	if model then
		if model:IsA("Model") then
			local ok, cf = pcall(function() return model:GetBoundingBox() end)
			if ok and cf then return cf.Position + Vector3.new(0, 14, 0) end
		elseif model:IsA("BasePart") then
			return model.Position + Vector3.new(0, 14, 0)
		end
	end
	local wo = WS:FindFirstChild("_WorldOrigin")
	local loc = wo and wo:FindFirstChild("Locations")
	local locNode = loc and loc:FindFirstChild(name)
	if locNode and locNode:IsA("BasePart") then
		return locNode.Position + Vector3.new(0, 14, 0)
	end
	return nil
end

-- ===================== بناء الواجهة =====================
local UI = {sync = {}}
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

	local function registerSync(key, fn)
		if not key then return end
		UI.sync[key] = UI.sync[key] or {}
		table.insert(UI.sync[key], fn)
	end

	function UI.syncKey(key, val)
		local list = UI.sync[key]
		if not list then return end
		for _, fn in ipairs(list) do pcall(fn, val) end
	end

	function UI.refreshAll()
		for k, v in pairs(S) do UI.syncKey(k, v) end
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
		Text = "⚔️ أسطورة الفواكه — Blox Fruits Legend Ultra 8.0",
		Font = Enum.Font.GothamBold,
		TextSize = 15,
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
		Position = UDim2.new(0, 14, 0.5, -27),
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
	connect(UIS.InputBegan, function(input, gp)
		if not gp and input.KeyCode == Enum.KeyCode.RightControl then
			setUIVisible(not rootFrame.Visible)
		end
	end)

	local draggingFrame, dragInput, dragStart, startPos = false, nil, nil, nil
	header.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			draggingFrame = true
			dragInput = input
			dragStart = input.Position
			startPos = rootFrame.Position
		end
	end)
	connect(UIS.InputChanged, function(input)
		if draggingFrame and input == dragInput then
			local d = input.Position - dragStart
			local sc = uiScale.Scale
			rootFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X / sc, startPos.Y.Scale, startPos.Y.Offset + d.Y / sc)
		end
	end)
	connect(UIS.InputEnded, function(input)
		if draggingFrame and input == dragInput then
			draggingFrame = false
			dragInput = nil
		end
	end)

	local draggingFloat, floatInput, floatDragStart, floatStartPos, floatMoved = false, nil, nil, nil, false
	floatBtn.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			draggingFloat = true
			floatInput = input
			floatMoved = false
			floatDragStart = input.Position
			floatStartPos = floatBtn.Position
		end
	end)
	connect(UIS.InputChanged, function(input)
		if draggingFloat and input == floatInput then
			local d = input.Position - floatDragStart
			if d.Magnitude > 6 then floatMoved = true end
			floatBtn.Position = UDim2.new(floatStartPos.X.Scale, floatStartPos.X.Offset + d.X, floatStartPos.Y.Scale, floatStartPos.Y.Offset + d.Y)
		end
	end)
	connect(UIS.InputEnded, function(input)
		if draggingFloat and input == floatInput then
			if not floatMoved then setUIVisible(true) end
			draggingFloat = false
			floatInput = nil
		end
	end)

	local tabs = {}
	local picker = nil
	local function selectTab(t)
		if picker then picker.Visible = false end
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

	function UI.toggle(t, text, state, callback, syncKey)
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
			local nv = v and true or false
			if nv == on and not fire then return end
			on = nv
			paint(false)
			if fire then
				if syncKey then UI.syncKey(syncKey, on) end
				if callback then
					task.spawn(function()
						local ok, err = pcall(callback, on)
						if not ok then warn("BFLegend:", err) end
					end)
				end
			end
		end
		registerSync(syncKey, function(v)
			on = v and true or false
			paint(false)
		end)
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

	function UI.slider(t, text, minV, maxV, default, callback, syncKey, scaleFactor)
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
			Size = UDim2.fromOffset(48, 18), Text = tostring(default),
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
		local function applyDisplay(val)
			local disp = scaleFactor and math.floor(val * scaleFactor + 0.5) or val
			local p = span > 0 and math.clamp((disp - minV) / span, 0, 1) or 0
			fill.Size = UDim2.new(p, 0, 1, 0)
			valLbl.Text = tostring(disp)
		end
		local function setFromX(x)
			local ap, aw = bar.AbsolutePosition.X, bar.AbsoluteSize.X
			if aw <= 0 then return end
			local p = math.clamp((x - ap) / aw, 0, 1)
			local step = (span < 2 and 0.005) or (span < 20 and 0.5) or 1
			local raw = minV + p * span
			local value = math.clamp(math.floor(raw / step + 0.5) * step, minV, maxV)
			value = (step < 1) and tonumber(string.format("%.3f", value)) or math.floor(value + 0.5)
			fill.Size = UDim2.new(p, 0, 1, 0)
			valLbl.Text = tostring(value)
			if callback then pcall(callback, value) end
		end
		local p0 = span > 0 and math.clamp((default - minV) / span, 0, 1) or 0
		fill.Size = UDim2.new(p0, 0, 1, 0)
		if callback then pcall(callback, default) end
		registerSync(syncKey, applyDisplay)
		local dragging, dragInputObj = false, nil
		bar.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				dragging = true
				dragInputObj = input
				t.page.ScrollingEnabled = false
				setFromX(input.Position.X)
			end
		end)
		connect(UIS.InputChanged, function(input)
			if dragging and input == dragInputObj then
				setFromX(input.Position.X)
			end
		end)
		connect(UIS.InputEnded, function(input)
			if dragging and input == dragInputObj then
				dragging = false
				dragInputObj = nil
				t.page.ScrollingEnabled = true
			end
		end)
		return valLbl
	end

	picker = mk("Frame", {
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
			if ch:IsA("TextButton") or ch:IsA("TextLabel") then ch:Destroy() end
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
		if i == 0 then
			mk("TextLabel", {
				Size = UDim2.new(1, 0, 0, 32), BackgroundTransparency = 1,
				Text = "لا توجد خيارات متاحة", Font = Enum.Font.Gotham, TextSize = 13,
				TextColor3 = COL.muted, ZIndex = 62,
			}, pickerScroll)
		end
	end
	searchBox:GetPropertyChangedSignal("Text"):Connect(function()
		if picker.Visible then renderPicker(searchBox.Text) end
	end)
	pickerBack.MouseButton1Click:Connect(function() picker.Visible = false end)

	function UI.dropdown(t, text, options, current, callback, syncKey)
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
		local function setVal(v)
			chosen = v
			lbl.Text = text .. ": " .. tostring(v ~= "" and v or "—")
		end
		registerSync(syncKey, setVal)
		row.MouseButton1Click:Connect(function()
			pickerTitle.Text = text
			pickerOpts = opts
			pickerCur = chosen
			pickerCb = function(v)
				setVal(v)
				if callback then pcall(callback, v) end
			end
			searchBox.Text = ""
			renderPicker("")
			picker.Visible = true
		end)
		return {
			row = row,
			set = setVal,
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

local function stopFarmState()
	cancelMove()
	Runtime.currentTargetMob = nil
	Runtime.lastKilledPos = nil
	table.clear(Runtime.waveSet)
	if not anyHoverFarmActive() then
		stopFarmHold()
	end
end

-- 1. الرئيسية
do
	local tHome = UI.tab("الرئيسية", "🏠")
	UIx.status = UI.label(tHome, "جاري التحميل...", UI.COL.text)
	UIx.worldStatus = UI.label(tHome, "البحر: " .. tostring(SEA) .. "  |  اللاعبين: " .. tostring(#Players:GetPlayers()), UI.COL.gold)
	UIx.liveEvents = UI.label(tHome, "أحداث العالم: جاري الفحص...", UI.COL.green)
	UI.section(tHome, "السيرفر والانتقال")
	UI.button(tHome, "إعادة الانضمام (Rejoin)", function()
		TeleportService:Teleport(game.PlaceId, lp)
	end)
	UI.button(tHome, "تبديل سيرفر عشوائي (Server Hop)", function() serverHop(false) end)
	UI.button(tHome, "تبديل سيرفر قليل اللاعبين (Low Server)", function() serverHop(true) end)
	UI.button(tHome, "📋 نسخ JobId السيرفر الحالي", function()
		if type(setclipboard) == "function" then
			pcall(setclipboard, tostring(game.JobId))
			toast("Blox Fruits Legend Pro", "تم نسخ JobId السيرفر ✅")
		else
			toast("JobId", tostring(game.JobId))
		end
	end)
	UI.textbox(tHome, "الصق JobId للانضمام مباشرة...", function(jobId)
		local clean = jobId:gsub("%s+", "")
		if clean ~= "" then
			pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, clean, lp) end)
		end
	end)
	UI.section(tHome, "أوامر سريعة")
	UI.button(tHome, "🍇 فحص مخزون الفواكه الحالي في المتجر (Stock)", function()
		local stock = comm("GetFruits")
		if type(stock) == "table" then
			local onSale = {}
			for _, item in ipairs(stock) do
				if type(item) == "table" and item.OnSale then
					onSale[#onSale + 1] = tostring(item.Name)
				end
			end
			toast("مخزون الفواكه الآن", #onSale > 0 and table.concat(onSale, ", "):sub(1, 160) or "لا توجد بيانات")
		else
			toast("Blox Fruits Legend Pro", "تعذر جلب المخزون")
		end
	end)
	UI.button(tHome, "تفعيل أكواد الخبرة والـ Reset (تحديث 2026)", function()
		local redeem = Remotes:FindFirstChild("Redeem")
		if redeem then
			for _, code in ipairs(RedeemCodes) do
				pcall(function() redeem:InvokeServer(code) end)
				task.wait(0.05)
			end
			toast("Blox Fruits Legend Pro", "تمت تجربة جميع أكواد 2026 ✅")
		end
	end)
	UI.button(tHome, "تفعيل هاكي التسلح + الملاحظة", function()
		comm("Buso")
		pcall(function() comm("KenTalk", "Start") end)
		equipWeapon()
		toast("Blox Fruits Legend Pro", "تم تفعيل الهاكي ⚡")
	end)
	UI.button(tHome, "إلغاء المهمة الحالية", function()
		comm("AbandonQuest")
		toast("Blox Fruits Legend Pro", "تم إلغاء المهمة")
	end)
	UI.section(tHome, "أمر Remote (متقدم)")
	UI.textbox(tHome, "مثال: GetInventory", function(txt)
		local parts = {}
		for w in string.gmatch(txt, "%S+") do parts[#parts + 1] = w end
		local res = comm(unpack(parts))
		local txtRes = tostring(res)
		if type(res) == "table" then
			local ok, enc = pcall(function() return HttpService:JSONEncode(res) end)
			txtRes = ok and enc:sub(1, 140) or ("جدول (" .. tostring(#res) .. " عنصر)")
		end
		toast("Blox Fruits Legend Pro", "النتيجة: " .. txtRes)
	end)
end

-- 1B. مركز تحديث ديسمبر 2026 (Update 30 & Update 31)
do
	local tU31 = UI.tab("تحديث 2026", "🎄")
	UI.section(tU31, "حدث الكريسماس 2026 (North Pole)")
	UI.toggle(tU31, "🎄 فارم الكريسماس التلقائي (أعداء + هدايا + Krampus)", S.autoChristmas, function(v)
		S.autoChristmas = v
		if not v then stopFarmState() end
	end, "autoChristmas")
	UI.toggle(tU31, "🎁 جمع صناديق الهدايا (Ornaments & Stockings)", S.autoGiftBoxes, function(v)
		S.autoGiftBoxes = v
		if not v then cancelMove() end
	end, "autoGiftBoxes")
	UI.toggle(tU31, "🎅 توصيل هدايا سانتا عبر المداخن (Santa Delivery)", S.autoSantaDelivery, function(v)
		S.autoSantaDelivery = v
		if not v then cancelMove() end
	end, "autoSantaDelivery")
	UI.toggle(tU31, "👹 فارم بوس كرامبوس (Krampus Lv.2800)", S.autoKrampus, function(v)
		S.autoKrampus = v
		if not v then stopFarmState() end
	end, "autoKrampus")
	UI.toggle(tU31, "🎁 الوقوف بدائرة الفواكه المجانية (North Pole)", S.autoPresentDrop, function(v)
		S.autoPresentDrop = v
		if not v then cancelMove() end
	end, "autoPresentDrop")
	UI.toggle(tU31, "❄️ تدوير Winter Gacha تلقائياً", S.autoWinterGacha, function(v) S.autoWinterGacha = v end, "autoWinterGacha")
	UI.button(tU31, "🎅 الذهاب إلى Santa Claus / Tree Elf", function()
		local npc = findNPCByName("Santa") or findNPCByName("Tree Elf") or findNPCByName("Elf")
		if npc then
			local hrp = npc:FindFirstChild("HumanoidRootPart") or npc:FindFirstChildWhichIsA("BasePart", true)
			if hrp then goTo(hrp.Position + Vector3.new(0, 4, 0), S.tweenSpeed); return end
		end
		local pos = resolveIslandPos("North Pole") or resolveIslandPos("Christmas Island")
		if pos then goTo(pos, S.tweenSpeed) else toast("تحديث 2026", "استخدم أيقونة الهدية بجانب البوصلة للانتقال للقطب الشمالي") end
	end)

	UI.section(tU31, "Sea Lairs و Skill Trees و Relics (Update 31)")
	UI.toggle(tU31, "🌊 فارم Sea Lairs التلقائي (بوسات + مفاتيح + Relics)", S.autoSeaLairs, function(v)
		S.autoSeaLairs = v
		if not v then stopFarmState() end
	end, "autoSeaLairs")
	UI.toggle(tU31, "✨ جمع Relics و Fruit Shards القريبة تلقائياً", S.autoCollectRelics, function(v)
		S.autoCollectRelics = v
		if not v then cancelMove() end
	end, "autoCollectRelics")
	UI.button(tU31, "🧪 الذهاب إلى Mysterious Scientist (Skill Tree)", function()
		local npc = findNPCByName("Mysterious Scientist") or findNPCByName("Scientist")
		if npc then
			local hrp = npc:FindFirstChild("HumanoidRootPart") or npc:FindFirstChildWhichIsA("BasePart", true)
			if hrp then goTo(hrp.Position + Vector3.new(0, 4, 0), S.tweenSpeed); return end
		end
		toast("Skill Tree", "توجه إلى المختبر (Hot & Cold / Castle On The Sea)")
	end)

	UI.section(tU31, "تخصص الشيف والغواصة (Chef Subclass & Submerged)")
	UI.toggle(tU31, "👨‍🍳 جمع مكونات الشيف (Meat / Chili / Coconut / Honey)", S.autoChefIngredients, function(v)
		S.autoChefIngredients = v
		if not v then cancelMove() end
	end, "autoChefIngredients")
	UI.button(tU31, "👨‍🍳 الذهاب إلى Chef Trainer (Tiki Outpost)", function()
		local npc = findNPCByName("Chef")
		if npc then
			local hrp = npc:FindFirstChild("HumanoidRootPart") or npc:FindFirstChildWhichIsA("BasePart", true)
			if hrp then goTo(hrp.Position + Vector3.new(0, 4, 0), S.tweenSpeed); return end
		end
		local pos = resolveIslandPos("Tiki Outpost")
		if pos then goTo(pos, S.tweenSpeed) else toast("Chef Subclass", "متاح في البحر الثالث (Tiki Outpost)") end
	end)
	UI.button(tU31, "🤿 الذهاب إلى Submarine Worker (Submerged Island)", function()
		local npc = findNPCByName("Submarine")
		if npc then
			local hrp = npc:FindFirstChild("HumanoidRootPart") or npc:FindFirstChildWhichIsA("BasePart", true)
			if hrp then goTo(hrp.Position + Vector3.new(0, 4, 0), S.tweenSpeed); return end
		end
		local pos = resolveIslandPos("Tiki Outpost")
		if pos then goTo(pos, S.tweenSpeed) else toast("Submerged", "متاح في البحر الثالث (Sub Port 01 — Tiki Outpost)") end
	end)

	UI.section(tU31, "أسرار البحر الأول وحدث المغناطيس (Update 30 — Lv 3000)")
	UI.toggle(tU31, "🧲 فارم أعداء حدث المغناطيس ([Magnetized])", S.autoMagnetEvent, function(v)
		S.autoMagnetEvent = v
		if not v then stopFarmState() end
	end, "autoMagnetEvent")
	UI.toggle(tU31, "🔍 إسب أسرار الجزر و Rumor NPCs (Sea 1 Secrets)", S.espSecrets, function(v) S.espSecrets = v end, "espSecrets")
	UI.button(tU31, "🌊 الانتقال للبحر الأول (لإكمال أسرار اللفل 3000)", function() comm("TravelMain") end)
end

-- 2. التلفيل
do
	local tFarm = UI.tab("التلفيل", "⚔️")
	UI.section(tFarm, "التلفيل الذكي الخارق (حتى لفل 2800 / 3000)")
	UI.toggle(tFarm, "تلفيل تلقائي (Auto Level)", S.autoLevel, function(v)
		S.autoLevel = v
		if not v then stopFarmState() end
	end, "autoLevel")
	UI.toggle(tFarm, "أخذ المهمة تلقائياً (بحث ذكي عن الـ NPC)", S.autoQuest, function(v) S.autoQuest = v end, "autoQuest")
	UIx.questLabel = UI.label(tFarm, "المهمة: —", UI.COL.gold)
	UI.dropdown(tFarm, "وضع التلفيل", {"فوق الوحش", "تحت الوحش", "خلف الوحش"}, S.farmMode, function(v) S.farmMode = v end, "farmMode")
	UI.slider(tFarm, "المسافة/الارتفاع عن الوحش", 6, 40, S.farmHeight, function(v) S.farmHeight = v end, "farmHeight")
	UI.slider(tFarm, "سرعة الطيران للمهام والوحوش (المثالية: 300)", 100, 350, S.tweenSpeed, function(v) S.tweenSpeed = v end, "tweenSpeed")
	UI.label(tFarm, "ضمن حدود اللعبة بدون تقطيع/ارتداد: 280 إلى 320 (الافتراضي 300).", UI.COL.muted)
	UI.toggle(tFarm, "استخدام بوابات البحار لتسريع السفر", S.usePortals, function(v) S.usePortals = v end, "usePortals")
	UI.toggle(tFarm, "تجميع الوحوش تلقائياً (Bring Mobs — أطفئه للقتل فردي)", S.bringMobs, function(v) S.bringMobs = v end, "bringMobs")
	UI.slider(tFarm, "مدى تجميع الوحوش", 100, 350, S.bringRadius, function(v) S.bringRadius = v end, "bringRadius")

	UI.section(tFarm, "القتال السريع والهالة")
	UI.toggle(tFarm, "ضرب خارق فائق السرعة (Fast Attack)", S.fastAttack, function(v) S.fastAttack = v end, "fastAttack")
	UI.toggle(tFarm, "ضرب جميع البوتات المحيطة (Multi-Hit All)", S.hitAllMobs, function(v) S.hitAllMobs = v end, "hitAllMobs")
	UI.slider(tFarm, "سرعة الضرب (ثانية)", 0.01, 0.5, S.fastDelay, function(v) S.fastDelay = v end, "fastDelay")
	UI.toggle(tFarm, "هالة القتل (Kill Aura)", S.killAura, function(v) S.killAura = v end, "killAura")
	UI.slider(tFarm, "مدى الهالة", 10, 95, S.auraRadius, function(v) S.auraRadius = v end, "auraRadius")
	UI.toggle(tFarm, "توقع الهالة (Aura Prediction)", S.auraPrediction, function(v) S.auraPrediction = v end, "auraPrediction")

	UI.section(tFarm, "السلاح والهاكي والعرق")
	UI.toggle(tFarm, "تجهيز أفضل سلاح تلقائياً", S.autoEquip, function(v) S.autoEquip = v end, "autoEquip")
	UIx.weaponDrop = UI.dropdown(tFarm, "اختر السلاح", {"auto"}, "auto", function(v) S.weapon = v end, "weapon")
	UI.toggle(tFarm, "هاكي التسلح تلقائي (Buso)", S.autoHaki, function(v) S.autoHaki = v end, "autoHaki")
	UI.toggle(tFarm, "هاكي الملاحظة تلقائي (Observation)", S.autoKen, function(v) S.autoKen = v end, "autoKen")
	UI.toggle(tFarm, "تفعيل قدرة العرق V3 تلقائياً", S.autoRaceV3, function(v) S.autoRaceV3 = v end, "autoRaceV3")
	UI.toggle(tFarm, "تفعيل تحول V4 تلقائياً", S.autoRaceV4, function(v) S.autoRaceV4 = v end, "autoRaceV4")

	UI.section(tFarm, "الصناديق والمواد وأحداث الفارم")
	UI.toggle(tFarm, "جمع الصناديق (طيران سلس)", S.autoChest, function(v)
		S.autoChest = v
		if not v then cancelMove() end
	end, "autoChest")
	UI.toggle(tFarm, "جمع الصناديق (انتقال مباشر)", S.autoChestTP, function(v) S.autoChestTP = v end, "autoChestTP")
	local matOpts = {}
	for _, m in ipairs(Materials[SEA] or {}) do matOpts[#matOpts + 1] = m.name end
	S.material = matOpts[1] or ""
	UIx.matDrop = UI.dropdown(tFarm, "اختر المادة", matOpts, S.material, function(v) S.material = v end, "material")
	UI.toggle(tFarm, "فارم المادة المحددة", S.autoMaterial, function(v)
		S.autoMaterial = v
		if not v then stopFarmState() end
	end, "autoMaterial")
	if SEA == 2 then
		UI.toggle(tFarm, "فارم المصنع تلقائياً (Auto Factory)", S.autoFactory, function(v)
			S.autoFactory = v
			if not v then stopFarmState() end
		end, "autoFactory")
	end
	if SEA == 3 then
		UI.toggle(tFarm, "فارم غارة القراصنة (Pirate Raid)", S.autoPirateRaid, function(v)
			S.autoPirateRaid = v
			if not v then stopFarmState() end
		end, "autoPirateRaid")
		UI.toggle(tFarm, "فارم كيك برنس / كاتاكوري (Cake Prince)", S.autoCakePrince, function(v)
			S.autoCakePrince = v
			if not v then stopFarmState() end
		end, "autoCakePrince")
		UI.toggle(tFarm, "فارم العظام تلقائياً (Haunted Bones)", S.autoBones, function(v)
			S.autoBones = v
			if not v then stopFarmState() end
		end, "autoBones")
	end

	local function mobNameList()
		local list, seen = {}, {}
		local function add(n)
			if n and n ~= "" and not seen[n] then seen[n] = true; list[#list + 1] = n end
		end
		local ef = enemyFolder()
		if ef then
			for _, m in ipairs(ef:GetChildren()) do
				if m:IsA("Model") then add(m.Name) end
			end
		end
		for _, q in ipairs(Quests[SEA] or {}) do add(q.mob) end
		table.sort(list)
		return list
	end
	local function farmIslandList()
		local list, seen = {}, {}
		local function add(n)
			if n and not seen[n] then seen[n] = true; list[#list + 1] = n end
		end
		for n, _ in pairs(Islands[SEA] or {}) do add(n) end
		for _, n in ipairs(ExtraIslands[SEA] or {}) do add(n) end
		table.sort(list)
		return list
	end

	UI.section(tFarm, "فارم متقدم (أقرب وحش / وحش محدد / جزيرة)")
	UI.toggle(tFarm, "فارم أقرب وحش تلقائياً (Auto Farm Nearest)", S.autoNearest, function(v)
		S.autoNearest = v
		if not v then stopFarmState() end
	end, "autoNearest")
	UIx.farmMobDrop = UI.dropdown(tFarm, "اختر وحشاً للفارم", mobNameList(), S.farmMob, function(v) S.farmMob = v end, "farmMob")
	UI.toggle(tFarm, "فارم الوحش المحدد", S.autoFarmMob, function(v)
		S.autoFarmMob = v
		if not v then stopFarmState() end
	end, "autoFarmMob")
	UI.button(tFarm, "تحديث قائمة الوحوش", function() UIx.farmMobDrop.setOptions(mobNameList()) end)
	UIx.farmIslandDrop = UI.dropdown(tFarm, "اختر الجزيرة للفارم", farmIslandList(), S.farmIsland, function(v) S.farmIsland = v end, "farmIsland")
	UI.toggle(tFarm, "فارم الجزيرة المحددة", S.autoFarmIsland, function(v)
		S.autoFarmIsland = v
		if not v then stopFarmState() end
	end, "autoFarmIsland")
	UI.button(tFarm, "تحديث قائمة الجزر", function() UIx.farmIslandDrop.setOptions(farmIslandList()) end)

	UI.section(tFarm, "التوت والفواكه")
	UI.toggle(tFarm, "فارم التوت تلقائياً (Auto Berry)", S.autoBerry, function(v)
		S.autoBerry = v
		if not v then cancelMove() end
	end, "autoBerry")
	UI.toggle(tFarm, "فارم التوت مع تبديل السيرفر", S.berryHop, function(v)
		S.berryHop = v
		if not v then cancelMove() end
	end, "berryHop")

	UI.section(tFarm, "البوسات المتقدمة")
	UI.toggle(tFarm, "صائد النخبة مع تبديل السيرفر", S.eliteHop, function(v) S.eliteHop = v end, "eliteHop")
	UI.toggle(tFarm, "استدعاء ريب إندرا (عند امتلاك الكأس)", S.autoIndra, function(v) S.autoIndra = v end, "autoIndra")
	UI.toggle(tFarm, "فارم / قتل ريب إندرا", S.autoKillIndra, function(v)
		S.autoKillIndra = v
		if not v then stopFarmState() end
	end, "autoKillIndra")
	UI.toggle(tFarm, "استدعاء كيك برنس تلقائياً (Drip Mama)", S.autoSummonCakePrince, function(v) S.autoSummonCakePrince = v end, "autoSummonCakePrince")
	UI.toggle(tFarm, "فارم دوو كينج مع تبديل السيرفر", S.doughKingHop, function(v)
		S.doughKingHop = v
		if not v then stopFarmState() end
	end, "doughKingHop")
	UI.toggle(tFarm, "قبول مهام العظام تلقائياً", S.acceptBoneQuest, function(v) S.acceptBoneQuest = v end, "acceptBoneQuest")
	UI.toggle(tFarm, "تدوير العظام عشوائياً (Death King)", S.autoRandomBone, function(v) S.autoRandomBone = v end, "autoRandomBone")
	UI.toggle(tFarm, "فارم طاغية السماوات (Tyrant)", S.autoTyrant, function(v)
		S.autoTyrant = v
		if not v then stopFarmState() end
	end, "autoTyrant")
	UI.toggle(tFarm, "استدعاء طاغية السماوات", S.autoSummonTyrant, function(v) S.autoSummonTyrant = v end, "autoSummonTyrant")
	UI.button(tFarm, "فحص حالة طاغية السماوات", function()
		local ef = enemyFolder()
		local boss = (ef and ef:FindFirstChild("Tyrant of the Skies")) or findMob("Tyrant") or findUnstreamedBossPos("Tyrant of the Skies")
		toast("Blox Fruits Legend Pro", "Tyrant: " .. (boss and "موجود ✅" or "غير موجود ❌"))
	end)
	UI.toggle(tFarm, "قبول مهام البوس تلقائياً", S.bossAcceptQuest, function(v) S.bossAcceptQuest = v end, "bossAcceptQuest")
end

-- 3. الفواكه
do
	local tFruit = UI.tab("الفواكه", "🍇")
	UI.section(tFruit, "جامع الفواكه")
	UI.toggle(tFruit, "⚡ جامع الفواكه التلقائي (انتقال مباشر)", S.autoFruitTP, function(v)
		S.autoFruitTP = v
		if v then S.autoFruitFly = false; UI.syncKey("autoFruitFly", false) end
	end, "autoFruitTP")
	UI.toggle(tFruit, "✈️ جامع الفواكه التلقائي (طيران بدون انتقال آني)", S.autoFruitFly, function(v)
		S.autoFruitFly = v
		if v then S.autoFruitTP = false; UI.syncKey("autoFruitTP", false) else cancelMove() end
	end, "autoFruitFly")
	UI.button(tFruit, "✈️ الطيران لأقرب فاكهة الآن (يدوي)", function()
		local fruit, handle = findNearestFruit()
		if not fruit or not handle then
			toast("Blox Fruits Legend Pro", "لا توجد فواكه على الأرض حالياً")
			return
		end
		toast("Blox Fruits Legend Pro", "جاري الطيران إلى: " .. fruit.Name .. " ✈️")
		if goTo(handle.Position + Vector3.new(0, 3, 0), S.tweenSpeed) then
			touchPart(handle, true)
			toast("Blox Fruits Legend Pro", "تم الوصول للفاكهة ✅")
		end
	end)
	UI.toggle(tFruit, "تخزين الفواكه تلقائياً (Auto Store Fruit)", S.autoStoreFruit, function(v) S.autoStoreFruit = v end, "autoStoreFruit")

	UI.section(tFruit, "متجر الفواكه والعشوائي (Gacha)")
	UI.button(tFruit, "🎲 شراء فاكهة عشوائية (Random Fruit)", function()
		local res = comm("Cousin", "Buy")
		toast("Blox Fruits Legend Pro", "نتيجة الشراء: " .. tostring(res or "تم الإرسال"))
	end)
	UI.toggle(tFruit, "شراء فاكهة عشوائية تلقائياً", S.autoRandomFruit, function(v) S.autoRandomFruit = v end, "autoRandomFruit")

	UI.section(tFruit, "صائد الفاكهة المستهدفة (Fruit Sniper)")
	UI.dropdown(tFruit, "اختر الفاكهة", FruitNames, S.fruitTarget, function(v) S.fruitTarget = v end, "fruitTarget")
	UI.toggle(tFruit, "صائد الفاكهة بالطيران", S.fruitSniper, function(v)
		S.fruitSniper = v
		if v then S.fruitSniperTP = false; UI.syncKey("fruitSniperTP", false) else cancelMove() end
	end, "fruitSniper")
	UI.toggle(tFruit, "صائد الفاكهة بالانتقال المباشر", S.fruitSniperTP, function(v)
		S.fruitSniperTP = v
		if v then S.fruitSniper = false; UI.syncKey("fruitSniper", false) end
	end, "fruitSniperTP")
	UI.label(tFruit, "يدعم جميع فواكه التحديث 31 (Venom / Dragon / Magnet / Yeti).", UI.COL.muted)
end

-- 4. المهام
do
	local tQuest = UI.tab("المهام", "📜")
	UI.section(tQuest, "المهمة الحالية")
	UIx.questInfo = UI.label(tQuest, "المستوى: —", UI.COL.text)
	UI.button(tQuest, "✈️ الذهاب لـ NPC المهمة والبدء", function()
		local q = questFor(lvl())
		if q then
			toast("Blox Fruits Legend Pro", "جاري الذهاب إلى NPC مهمة: " .. q.mob)
			local dest = vecOf(q.npcPos or q.mobPos)
			if goTo(dest, S.tweenSpeed) then
				task.wait(0.25)
				local exactNpc = findNearestQuestNPC(dest, 180)
				if exactNpc then goTo(exactNpc + Vector3.new(0, 3, 0), S.tweenSpeed) end
				comm("StartQuest", q.id, q.index)
				toast("Blox Fruits Legend Pro", "تم أخذ مهمة: " .. q.mob .. " ✅")
			end
		end
	end)
	UI.button(tQuest, "إلغاء المهمة", function() comm("AbandonQuest") end)
	UI.toggle(tQuest, "بدء المهام تلقائياً", S.autoQuest, function(v) S.autoQuest = v end, "autoQuest")
	UI.section(tQuest, "معلومات")
	UI.label(tQuest, "تم فصل إحداثيات الـ NPC عن إحداثيات الوحوش لكل البحار حتى لفل 3000.", UI.COL.muted)
	UI.label(tQuest, "التلفيل يثبت فوق الوحوش ويجمعهم ويضربهم بأقصى سرعة ممكنة.", UI.COL.muted)
end

-- 5. البوسات
do
	local tBoss = UI.tab("البوسات", "👹")
	UI.section(tBoss, "فارم البوس")
	local function bossList()
		local list, seen = {}, {}
		local function add(n)
			if n and not seen[n] then seen[n] = true; list[#list + 1] = n end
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
		for k in pairs(KNOWN_BOSSES) do add(k) end
		table.sort(list)
		return list
	end
	UIx.bossDrop = UI.dropdown(tBoss, "اختر البوس", bossList(), "", function(v) S.boss = v end, "boss")
	UI.button(tBoss, "تحديث قائمة البوسات", function()
		UIx.bossDrop.setOptions(bossList())
		toast("Blox Fruits Legend Pro", "تم تحديث القائمة")
	end)
	UI.toggle(tBoss, "فارم البوس المحدد (ينتقل لمكانه تلقائياً)", S.autoBoss, function(v)
		S.autoBoss = v
		if not v then stopFarmState() end
	end, "autoBoss")
	UI.toggle(tBoss, "فارم كل البوسات", S.autoAllBoss, function(v)
		S.autoAllBoss = v
		if not v then stopFarmState() end
	end, "autoAllBoss")
	UI.toggle(tBoss, "صائد النخبة (Elite Hunter)", S.autoElite, function(v)
		S.autoElite = v
		if not v then stopFarmState() end
	end, "autoElite")
	UI.button(tBoss, "فحص تقدم Elite Hunter", function()
		local res = comm("EliteHunter", "Progress")
		toast("Blox Fruits Legend Pro", "التقدم: " .. tostring(res))
	end)
	UIx.bossLabel = UI.label(tBoss, "البوس المحدد: —", UI.COL.gold)
end

-- 6. الأحداث (تحديث الكريسماس 2026 - Update 31)
do
	local tEvent = UI.tab("الأحداث", "🌋")
	UI.section(tEvent, "حدث الكريسماس 2026 (Update 31 — North Pole)")
	UI.toggle(tEvent, "🎄 فارم حدث الكريسماس التلقائي (أعداء + صناديق الهدايا)", S.autoChristmas, function(v)
		S.autoChristmas = v
		if not v then stopFarmState() end
	end, "autoChristmas")
	UI.toggle(tEvent, "🎁 جمع صناديق الهدايا فقط (Ornaments & Stockings)", S.autoGiftBoxes, function(v)
		S.autoGiftBoxes = v
		if not v then cancelMove() end
	end, "autoGiftBoxes")
	UI.toggle(tEvent, "👹 فارم بوس كرامبوس (Krampus Boss Lv.2800)", S.autoKrampus, function(v)
		S.autoKrampus = v
		if not v then stopFarmState() end
	end, "autoKrampus")
	UI.toggle(tEvent, "🎅 الوقوف عند دائرة الهدايا/الفواكه المجانية (North Pole)", S.autoPresentDrop, function(v)
		S.autoPresentDrop = v
		if not v then cancelMove() end
	end, "autoPresentDrop")
	UI.button(tEvent, "🎄 الذهاب إلى جزيرة الكريسماس (North Pole)", function()
		local pos = resolveIslandPos("North Pole") or resolveIslandPos("Christmas Island")
		if pos then
			goTo(pos, S.tweenSpeed)
		else
			toast("Blox Fruits Legend Pro", "اضغط أيقونة الهدية بجانب البوصلة للانتقال للقطب الشمالي")
		end
	end)

	UI.section(tEvent, "إضافات Update 31 (Sea Lairs & Chef Subclass)")
	UI.toggle(tEvent, "🌊 فارم Sea Lairs تلقائياً (بوسات + مفاتيح + Relics & Fruit Shards)", S.autoSeaLairs, function(v)
		S.autoSeaLairs = v
		if not v then stopFarmState() end
	end, "autoSeaLairs")
	UI.toggle(tEvent, "👨‍🍳 جمع مكونات الشيف تلقائياً (Meat / Chili / Coconut / Honey)", S.autoChefIngredients, function(v)
		S.autoChefIngredients = v
		if not v then cancelMove() end
	end, "autoChefIngredients")
	UI.button(tEvent, "👨‍🍳 الذهاب لمدرب الشيف (Chef Trainer — Tiki Outpost)", function()
		local npc = findNPCByName("Chef")
		if npc then
			local hrp = npc:FindFirstChild("HumanoidRootPart") or npc:FindFirstChildWhichIsA("BasePart", true)
			if hrp then goTo(hrp.Position + Vector3.new(0, 4, 0), S.tweenSpeed); return end
		end
		local pos = resolveIslandPos("Tiki Outpost")
		if pos then goTo(pos, S.tweenSpeed) else toast("Blox Fruits Legend Pro", "متاح في البحر الثالث (Tiki Outpost)") end
	end)

	UI.section(tEvent, "حدث البركان / الجزيرة القديمة")
	UI.toggle(tEvent, "هجوم حدث البركان تلقائياً", S.volcano, function(v)
		S.volcano = v
		if not v then stopFarmState() end
	end, "volcano")
	UI.toggle(tEvent, "جمع عظام الديناصور", S.dinoBones, function(v)
		S.dinoBones = v
		if not v then cancelMove() end
	end, "dinoBones")
	UI.toggle(tEvent, "جمع بيض التنين", S.dragonEggs, function(v)
		S.dragonEggs = v
		if not v then cancelMove() end
	end, "dragonEggs")

	UI.section(tEvent, "أحداث الجزر")
	UI.toggle(tEvent, "كيتسوني (Kitsune) تلقائي", S.kitsune, function(v)
		S.kitsune = v
		if not v then stopFarmState() end
	end, "kitsune")
	UI.toggle(tEvent, "سوكونا (Sukuna Bowl) تلقائي", S.sukuna, function(v)
		S.sukuna = v
		if not v then stopFarmState() end
	end, "sukuna")
	UI.toggle(tEvent, "يين يانغ (YinYang) تلقائي", S.yinyang, function(v)
		S.yinyang = v
		if not v then stopFarmState() end
	end, "yinyang")
	UI.toggle(tEvent, "جزيرة السراب (Mirage Island)", S.mirage, function(v)
		S.mirage = v
		if not v then stopFarmState() end
	end, "mirage")
	UI.button(tEvent, "فحص وجود الجزر النادرة (Mirage / Kitsune / Volcano / North Pole)", function()
		local map = WS:FindFirstChild("Map")
		local mir = map and map:FindFirstChild("MysticIsland")
		local kit = map and map:FindFirstChild("KitsuneIsland")
		local vol = map and (map:FindFirstChild("Prehistoric Island") or map:FindFirstChild("Volcano Island"))
		local xmas = map and (map:FindFirstChild("North Pole") or map:FindFirstChild("Christmas Island"))
		toast("أحداث العالم",
			"Mirage: " .. (mir and "✅" or "❌")
			.. " | Kitsune: " .. (kit and "✅" or "❌")
			.. " | Prehistoric: " .. (vol and "✅" or "❌")
			.. " | Christmas: " .. (xmas and "✅" or "❌"))
	end)
end

-- 7. البحر
do
	local tSea = UI.tab("البحر", "🌊")
	UI.section(tSea, "أحداث البحر")
	UI.toggle(tSea, "هجوم الوحوش البحرية تلقائياً", S.seaAttack, function(v)
		S.seaAttack = v
		if not v then cancelMove() end
	end, "seaAttack")
	UI.toggle(tSea, "ركوب القارب تلقائياً (Press F)", S.pressF, function(v) S.pressF = v end, "pressF")
	UI.toggle(tSea, "إبحار القارب تلقائياً", S.autoSail, function(v) S.autoSail = v end, "autoSail")
	UI.slider(tSea, "سرعة القارب", 100, 450, S.shipSpeed, function(v) S.shipSpeed = v end, "shipSpeed")
	UI.toggle(tSea, "نو كليب القارب (No Clip Ship)", S.shipNoclip, function(v) S.shipNoclip = v end, "shipNoclip")

	UI.section(tSea, "إبحار متقدم")
	UI.toggle(tSea, "ضغط W تلقائياً (Auto Press W)", S.autoPressW, function(v) S.autoPressW = v end, "autoPressW")
	UI.dropdown(tSea, "اختر المنطقة/المستوى", SeaZones, S.seaZone, function(v) S.seaZone = v end, "seaZone")
	UI.toggle(tSea, "شراء قارب تلقائياً", S.autoBuyBoat, function(v) S.autoBuyBoat = v end, "autoBuyBoat")
	UI.toggle(tSea, "هجوم القرش تلقائياً (Auto Shark)", S.autoShark, function(v)
		S.autoShark = v
		if not v then cancelMove() end
	end, "autoShark")
	UI.dropdown(tSea, "اختر تصنيع حدث البحر", {"Shark", "Monster", "Leviathan"}, S.seaCraft, function(v) S.seaCraft = v end, "seaCraft")
	UI.toggle(tSea, "تصنيع حدث البحر تلقائياً", S.autoSeaCraft, function(v) S.autoSeaCraft = v end, "autoSeaCraft")
	UI.toggle(tSea, "جمع جمرة اللازورد (Azure Ember)", S.autoAzureEmber, function(v)
		S.autoAzureEmber = v
		if not v then cancelMove() end
	end, "autoAzureEmber")
	UI.toggle(tSea, "البعد المتجمد (Frozen Dimension)", S.autoFrozenDim, function(v)
		S.autoFrozenDim = v
		if not v then cancelMove() end
	end, "autoFrozenDim")
end

-- 8. الغارات
do
	local tRaid = UI.tab("الغارات", "🏰")
	UI.section(tRaid, "الغارة (Raid)")
	UI.dropdown(tRaid, "اختر فاكهة الغارة", RaidChips, "Flame", function(v) S.raidChip = v end, "raidChip")
	UI.toggle(tRaid, "شراء شريحة الغارة تلقائياً", S.autoBuyChip, function(v) S.autoBuyChip = v end, "autoBuyChip")
	UI.toggle(tRaid, "بدء الغارة تلقائياً", S.autoStartRaid, function(v) S.autoStartRaid = v end, "autoStartRaid")
	UI.toggle(tRaid, "قتل داخل الغارة تلقائياً", S.autoRaid, function(v)
		S.autoRaid = v
		if not v then stopFarmState() end
	end, "autoRaid")
	UI.toggle(tRaid, "الانتقال للجزيرة التالية تلقائياً", S.autoNextIsland, function(v) S.autoNextIsland = v end, "autoNextIsland")
	UI.toggle(tRaid, "أخذ فاكهة من الغارة (Get Fruit)", S.raidGetFruit, function(v) S.raidGetFruit = v end, "raidGetFruit")
	UI.section(tRaid, "لاو (Law)")
	UI.toggle(tRaid, "شراء مايكروشيب لاو", S.autoStartLaw, function(v) S.autoStartLaw = v end, "autoStartLaw")
	UI.toggle(tRaid, "بدء معركة لاو", S.autoLaw, function(v) S.autoLaw = v end, "autoLaw")
	UI.toggle(tRaid, "قتل لاو تلقائياً", S.autoKillLaw, function(v)
		S.autoKillLaw = v
		if not v then stopFarmState() end
	end, "autoKillLaw")
	UI.section(tRaid, "الدانجون والآثار (Dungeons & Relics 2026)")
	UI.toggle(tRaid, "دانجون تلقائي (قتال + جمع Relics)", S.autoDungeon, function(v)
		S.autoDungeon = v
		if not v then stopFarmState() end
	end, "autoDungeon")
	UI.section(tRaid, "استيقاظ الفاكهة")
	UI.button(tRaid, "فحص حالة الاستيقاظ", function()
		local r = comm("Awakener", "Check")
		toast("Blox Fruits Legend Pro", "النتيجة: " .. tostring(r))
	end)
	UI.button(tRaid, "استيقاظ الفاكهة (Awaken)", function()
		comm("Awakener", "Awaken")
		toast("Blox Fruits Legend Pro", "تم إرسال طلب الاستيقاظ")
	end)
end

-- 9. الإسب
do
	local tEsp = UI.tab("الإسب", "👁️")
	UI.section(tEsp, "عرض العناصر (ESP ذكي مع حماية الـ 25 Highlight)")
	UI.toggle(tEsp, "اللاعبون", S.espPlayers, function(v) S.espPlayers = v end, "espPlayers")
	UI.toggle(tEsp, "الأعداء", S.espEnemies, function(v) S.espEnemies = v end, "espEnemies")
	UI.toggle(tEsp, "البوسات", S.espBoss, function(v) S.espBoss = v end, "espBoss")
	UI.toggle(tEsp, "الفواكه", S.espFruits, function(v) S.espFruits = v end, "espFruits")
	UI.toggle(tEsp, "الصناديق", S.espChest, function(v) S.espChest = v end, "espChest")
	UI.toggle(tEsp, "صناديق هدايا الكريسماس", S.espGifts, function(v) S.espGifts = v end, "espGifts")
	UI.toggle(tEsp, "Sea Lairs / Relics / Fruit Shards", S.espSeaLairs, function(v) S.espSeaLairs = v end, "espSeaLairs")
	UI.toggle(tEsp, "أسرار الجزر (Island Secrets / Rumor)", S.espSecrets, function(v) S.espSecrets = v end, "espSecrets")
	UI.toggle(tEsp, "الـ NPC", S.espNpcs, function(v) S.espNpcs = v end, "espNpcs")
	UI.toggle(tEsp, "زهور الريس V2 (Flowers)", S.espFlowers, function(v) S.espFlowers = v end, "espFlowers")
	UI.toggle(tEsp, "التوت (Berries)", S.espBerries, function(v) S.espBerries = v end, "espBerries")
	UI.toggle(tEsp, "الجزر (Islands)", S.espIsland, function(v) S.espIsland = v end, "espIsland")
	UI.toggle(tEsp, "السيوف الأسطورية", S.espSword, function(v) S.espSword = v end, "espSword")
	UI.toggle(tEsp, "جزيرة السراب (Mirage)", S.espMirage, function(v) S.espMirage = v end, "espMirage")
	UI.toggle(tEsp, "العتاد (Gear)", S.espGear, function(v) S.espGear = v end, "espGear")
	UI.toggle(tEsp, "وحوش البحر", S.espSea, function(v) S.espSea = v end, "espSea")
	UI.toggle(tEsp, "التاجر المتقدم (Dealer)", S.espDealer, function(v) S.espDealer = v end, "espDealer")
	UI.slider(tEsp, "أقصى مسافة للعرض", 200, 20000, S.espRange, function(v) S.espRange = v end, "espRange")
end

-- 10. اللاعب
do
	local tPlayer = UI.tab("اللاعب", "🥊")
	UI.section(tPlayer, "الحركة")
	UI.slider(tPlayer, "سرعة المشي", 16, 120, S.walkSpeed, function(v)
		S.walkSpeed = v
		local h = hum()
		if h and not getBoat() then h.WalkSpeed = v end
	end, "walkSpeed")
	UI.slider(tPlayer, "قوة القفز", 50, 500, S.jumpPower, function(v)
		S.jumpPower = v
		local h = hum()
		if h then h.UseJumpPower = true; h.JumpPower = v end
	end, "jumpPower")
	UI.toggle(tPlayer, "نو كليب (Noclip)", S.noclip, function(v) S.noclip = v end, "noclip")
	UI.toggle(tPlayer, "قفز لا نهائي", S.infJump, function(v) S.infJump = v end, "infJump")
	UI.toggle(tPlayer, "المشي على الماء (Walk on Water)", S.walkOnWater, function(v) S.walkOnWater = v end, "walkOnWater")
	UI.toggle(tPlayer, "طيران (Fly)", S.fly, function(v) S.fly = v end, "fly")
	UI.slider(tPlayer, "سرعة الطيران", 40, 250, S.flySpeed, function(v) S.flySpeed = v end, "flySpeed")
	UI.toggle(tPlayer, "مضاد الخمول (Anti AFK)", S.antiAfk, function(v) S.antiAfk = v end, "antiAfk")

	UI.section(tPlayer, "لاعبون و PvP")
	local function playerList()
		local list = {}
		for _, p in ipairs(Players:GetPlayers()) do
			if p ~= lp then list[#list + 1] = p.Name end
		end
		table.sort(list)
		return list
	end
	UIx.playerDrop = UI.dropdown(tPlayer, "اختر لاعباً", playerList(), "", function(v) S.tpPlayer = v end, "tpPlayer")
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
	UI.toggle(tPlayer, "مهاجمة اللاعب المحدد تلقائياً (PvP)", S.attackPlayer, function(v)
		S.attackPlayer = v
		if not v then cancelMove() end
	end, "attackPlayer")

	UI.section(tPlayer, "مهام اللاعب (Player Quest)")
	UIx.questPlayerDrop = UI.dropdown(tPlayer, "اختر لاعب المهمة", playerList(), S.questPlayer, function(v) S.questPlayer = v end, "questPlayer")
	UI.button(tPlayer, "تحديث قائمة اللاعبين", function() UIx.questPlayerDrop.setOptions(playerList()) end)
	UI.toggle(tPlayer, "قبول مهمة اللاعب تلقائياً", S.autoAcceptPlayerQuest, function(v) S.autoAcceptPlayerQuest = v end, "autoAcceptPlayerQuest")
	UI.toggle(tPlayer, "قتل لاعب المهمة تلقائياً", S.autoKillPlayerQuest, function(v)
		S.autoKillPlayerQuest = v
		if not v then cancelMove() end
	end, "autoKillPlayerQuest")
	UI.toggle(tPlayer, "المنطقة الآمنة تلقائياً", S.autoSafeZone, function(v)
		S.autoSafeZone = v
		if not v then cancelMove() end
	end, "autoSafeZone")

	connect(Players.PlayerAdded, function()
		pcall(function()
			local pl = playerList()
			UIx.playerDrop.setOptions(pl)
			UIx.questPlayerDrop.setOptions(pl)
		end)
	end)
	connect(Players.PlayerRemoving, function()
		pcall(function()
			local pl = playerList()
			UIx.playerDrop.setOptions(pl)
			UIx.questPlayerDrop.setOptions(pl)
		end)
	end)

	UI.section(tPlayer, "نقاط الإحصائيات")
	UIx.statDrop = UI.dropdown(tPlayer, "اختر الإحصائية", StatList, S.autoStat, function(v) S.autoStat = v end, "autoStat")
	UI.slider(tPlayer, "عدد النقاط كل مرة", 1, 100, S.autoStatAmount, function(v) S.autoStatAmount = v end, "autoStatAmount")
	UI.toggle(tPlayer, "توزيع النقاط تلقائياً", S.autoStatOn, function(v) S.autoStatOn = v end, "autoStatOn")
	UI.button(tPlayer, "إعادة توزيع النقاط (عظام)", function() comm("Bones", "Buy", 1, 2) end)
end

-- 11. الانتقال
do
	local tTp = UI.tab("الانتقال", "🗺️")
	UI.section(tTp, "الانتقال بين الجزر")
	local function islandOptions()
		local list, seen = {}, {}
		local function add(n)
			if n and not seen[n] then seen[n] = true; list[#list + 1] = n end
		end
		for n, _ in pairs(Islands[SEA] or {}) do add(n) end
		for _, n in ipairs(ExtraIslands[SEA] or {}) do add(n) end
		local map = WS:FindFirstChild("Map")
		if map then
			for _, ch in ipairs(map:GetChildren()) do
				if ch:IsA("Model") or ch:IsA("BasePart") then add(ch.Name) end
			end
		end
		table.sort(list)
		return list
	end
	UIx.islandDrop = UI.dropdown(tTp, "اختر الجزيرة", islandOptions(), "", function(v) S.island = v end, "island")
	UI.button(tTp, "✈️ طيران سلس إلى الجزيرة", function()
		if not S.island or S.island == "" then
			toast("Blox Fruits Legend Pro", "اختر جزيرة أولاً"); return
		end
		local p = resolveIslandPos(S.island)
		if p then goTo(p, S.tweenSpeed) else toast("Blox Fruits Legend Pro", "إحداثيات هذه الجزيرة غير متوفرة حالياً") end
	end)
	UI.button(tTp, "⚡ انتقال ذكي إلى الجزيرة", function()
		if not S.island or S.island == "" then
			toast("Blox Fruits Legend Pro", "اختر جزيرة أولاً"); return
		end
		local p = resolveIslandPos(S.island)
		if p then tpTo(p) else toast("Blox Fruits Legend Pro", "إحداثيات هذه الجزيرة غير متوفرة حالياً") end
	end)
	UI.button(tTp, "تحديث قائمة الجزر", function() UIx.islandDrop.setOptions(islandOptions()) end)

	UI.section(tTp, "بحار عالم بلوكس فروتس")
	UI.button(tTp, "الذهاب إلى البحر الأول", function() comm("TravelMain") end)
	UI.button(tTp, "الذهاب إلى البحر الثاني", function() comm("TravelDressrosa") end)
	UI.button(tTp, "الذهاب إلى البحر الثالث", function() comm("TravelZou") end)

	UI.section(tTp, "البوابات (Portal)")
	local function portalList()
		local list, seen = {}, {}
		local function add(n)
			if n and not seen[n] then seen[n] = true; list[#list + 1] = n end
		end
		pcall(function()
			local map = WS:FindFirstChild("Map")
			if map then
				for _, d in ipairs(map:GetDescendants()) do
					if d:IsA("BasePart") and d.Name:lower():find("portal", 1, true) then add(d.Name) end
				end
			end
		end)
		table.sort(list)
		return list
	end
	UIx.portalDrop = UI.dropdown(tTp, "اختر البوابة", portalList(), S.portal, function(v) S.portal = v end, "portal")
	UI.button(tTp, "⚡ انتقال إلى البوابة", function()
		if not S.portal or S.portal == "" then
			toast("Blox Fruits Legend Pro", "اختر بوابة أولاً"); return
		end
		local part = findNearestByName({S.portal}, 1e9, WS:FindFirstChild("Map") or WS)
		if part then
			tpTo(part.Position + Vector3.new(0, 4, 0))
			fireClickDetectors(part.Parent or part)
		else
			toast("Blox Fruits Legend Pro", "لم يتم العثور على البوابة")
		end
	end)
	UI.button(tTp, "تحديث قائمة البوابات", function() UIx.portalDrop.setOptions(portalList()) end)

	UI.section(tTp, "الانتقال إلى NPC")
	local function npcList()
		local list, seen = {}, {}
		local function add(n)
			if n and not seen[n] then seen[n] = true; list[#list + 1] = n end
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
	UIx.npcDrop = UI.dropdown(tTp, "اختر الـ NPC", npcList(), S.npc, function(v) S.npc = v end, "npc")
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
	UI.toggle(tSkill, "تشغيل كل المهارات المحددة", S.autoSkills, function(v) S.autoSkills = v end, "autoSkills")
	UI.toggle(tSkill, "مهارة Z", S.skillZ, function(v) S.skillZ = v end, "skillZ")
	UI.toggle(tSkill, "مهارة X", S.skillX, function(v) S.skillX = v end, "skillX")
	UI.toggle(tSkill, "مهارة C", S.skillC, function(v) S.skillC = v end, "skillC")
	UI.toggle(tSkill, "مهارة V", S.skillV, function(v) S.skillV = v end, "skillV")
	UI.toggle(tSkill, "مهارة F", S.skillF, function(v) S.skillF = v end, "skillF")
	UI.slider(tSkill, "الفاصل بين المهارات", 0.1, 2, S.skillDelay, function(v) S.skillDelay = v end, "skillDelay")
end

-- 13. المتجر
do
	local tShop = UI.tab("المتجر", "🛒")
	UI.section(tShop, "أنماط القتال (Fighting Styles)")
	local styles = {
		{"Advanced Combat (تحديث 30)", "BuyAdvancedCombat"},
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
			if type(styleCmd) == "table" then comm(unpack(styleCmd)) else comm(styleCmd) end
			toast("Blox Fruits Legend Pro", "تم إرسال طلب شراء " .. styleName)
		end)
	end
	UI.section(tShop, "القدرات الأساسية (Abilities)")
	UI.button(tShop, "شراء القفزة الهوائية (Geppo)", function() comm("BuyHaki", "Geppo") end)
	UI.button(tShop, "شراء هاكي التسلح (Buso)", function() comm("BuyHaki", "Buso") end)
	UI.button(tShop, "شراء الانتقال السريع (Soru)", function() comm("BuyHaki", "Soru") end)
	UI.button(tShop, "شراء هاكي الملاحظة (Ken)", function() comm("KenTalk", "Buy") end)
	UI.section(tShop, "الريس والستات والمتاجر")
	UI.button(tShop, "تغيير العرق عشوائياً (Race Reroll)", function() comm("BlackbeardReward", "Reroll", "2") end)
	UI.button(tShop, "إعادة تعيين الستات (Stat Refund)", function() comm("BlackbeardReward", "Refund", "2") end)
	UI.button(tShop, "🎨 فحص/شراء لون هاكي (Barista Colors)", function() comm("ColorsDealer", "1"); toast("Blox Fruits Legend Pro", "تم إرسال طلب لون الهاكي") end)
	UI.button(tShop, "🏷️ عرض عدد العناوين المفتوحة (Titles)", function()
		local res = comm("getTitles")
		toast("العناوين", type(res) == "table" and ("عدد العناوين: " .. tostring(#res)) or tostring(res))
	end)
end

-- 14. الإعدادات
local whiteStatusLbl = nil
local function applyWhiteScreen(v)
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
		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.new(1, -40, 0, 60)
		lbl.Position = UDim2.new(0, 20, 0.5, -30)
		lbl.BackgroundTransparency = 1
		lbl.Font = Enum.Font.GothamBold
		lbl.TextSize = 18
		lbl.TextColor3 = Color3.fromRGB(40, 40, 50)
		lbl.Text = "AFK Mode Active..."
		lbl.Parent = f
		whiteStatusLbl = lbl
	elseif not v and old then
		whiteStatusLbl = nil
		old:Destroy()
	end
end

do
	local tSet = UI.tab("الإعدادات", "⚙️")
	UI.section(tSet, "الواجهة والأداء")
	UI.slider(tSet, "حجم الواجهة", 70, 130, math.floor(S.uiScale * 100), function(v)
		S.uiScale = v / 100
		UI.fitScreen()
	end, "uiScale", 100)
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
		toast("Blox Fruits Legend Pro", "تم تحسين الأداء والفريمات ⚡")
	end)
	UI.toggle(tSet, "شاشة بيضاء لتوفير البطارية (White Screen AFK)", S.whiteScreen, applyWhiteScreen, "whiteScreen")
	UI.section(tSet, "إعدادات متقدمة")
	UI.toggle(tSet, "تبديل سيرفر تلقائي مع البوت (Auto Hop)", S.autoHop, function(v) S.autoHop = v end, "autoHop")
	UI.slider(tSet, "تأخير تبديل السيرفر (ثانية)", 5, 120, S.hopDelay, function(v) S.hopDelay = v end, "hopDelay")
	UI.toggle(tSet, "إعادة الدخول التلقائي عند الطرد/الفصل (Auto Rejoin)", S.autoRejoinKick, function(v) S.autoRejoinKick = v end, "autoRejoinKick")
	UI.toggle(tSet, "حفظ وتحميل الإعدادات تلقائياً (Auto Config)", S.autoSaveCfg, function(v) S.autoSaveCfg = v end, "autoSaveCfg")
	UI.toggle(tSet, "تعيين نقطة الرسبون تلقائياً", S.autoSpawn, function(v) S.autoSpawn = v end, "autoSpawn")
	UI.toggle(tSet, "تبديل ألوان الهاكي تلقائياً (Haki Colors)", S.autoSpinHaki, function(v) S.autoSpinHaki = v end, "autoSpinHaki")
	UI.toggle(tSet, "الوضع الآمن (Safe Mode)", S.safeMode, function(v)
		S.safeMode = v
		if v then
			S.fastAttack = false; S.killAura = false; S.noclip = false; S.bringMobs = false
			UI.syncKey("fastAttack", false); UI.syncKey("killAura", false)
			UI.syncKey("noclip", false); UI.syncKey("bringMobs", false)
		end
	end, "safeMode")
	UI.toggle(tSet, "إزالة تأثيرات الضرب (Remove Hit VFX)", S.removeVFX, function(v) S.removeVFX = v end, "removeVFX")
	UI.toggle(tSet, "تعطيل الإشعارات (Disable Notify)", S.disableNotify, function(v) S.disableNotify = v end, "disableNotify")

	UI.section(tSet, "الحفظ والتحميل وإدارة السكربت")
	UI.button(tSet, "حفظ الإعدادات", function()
		if type(writefile) == "function" then
			local ok = pcall(function() writefile("BFLegend_Config_v8.json", HttpService:JSONEncode(S)) end)
			if ok then toast("Blox Fruits Legend Pro", "تم حفظ الإعدادات ✅") end
		else
			toast("Blox Fruits Legend Pro", "الحفظ غير متاح في هذا المنفذ")
		end
	end)
	UI.button(tSet, "تحميل الإعدادات", function()
		if type(readfile) == "function" and type(isfile) == "function" and isfile("BFLegend_Config_v8.json") then
			local ok, data = pcall(function() return HttpService:JSONDecode(readfile("BFLegend_Config_v8.json")) end)
			if ok and type(data) == "table" then
				for k, v in pairs(data) do
					if S[k] ~= nil and type(S[k]) == type(v) then S[k] = v end
				end
				UI.refreshAll()
				UI.fitScreen()
				applyWhiteScreen(S.whiteScreen)
				local h = hum()
				if h then
					if not getBoat() then h.WalkSpeed = S.walkSpeed end
					h.UseJumpPower = true; h.JumpPower = S.jumpPower
				end
				toast("Blox Fruits Legend Pro", "تم تحميل الإعدادات ✅")
			end
		else
			toast("Blox Fruits Legend Pro", "لا يوجد ملف محفوظ")
		end
	end)
	UI.button(tSet, "إخفاء الواجهة", function() UI.setUIVisible(false) end)
	UI.button(tSet, "🛑 إيقاف وحذف السكربت بالكامل", function()
		if genv.__BFLegendStop then genv.__BFLegendStop() end
	end)
	UI.label(tSet, "اضغط زر BF العائم (أو RightControl) لإعادة فتح القائمة.", UI.COL.muted)
	UI.label(tSet, "الإصدار: Legend Ultra 8.0 • موجة وقفل الهدف + ضرب الكل + سرعة مثالية", UI.COL.gold)
end

-- 15. الصيد
do
	local tFish = UI.tab("الصيد", "🎣")
	UI.section(tFish, "إعدادات الصيد")
	UI.dropdown(tFish, "اختر صنارة الصيد", Rods, S.fishRod, function(v) S.fishRod = v end, "fishRod")
	UI.dropdown(tFish, "اختر الطُعم", Baits, S.fishBait, function(v) S.fishBait = v end, "fishBait")
	UI.toggle(tFish, "شراء الصنارة تلقائياً", S.autoBuyRod, function(v) S.autoBuyRod = v end, "autoBuyRod")
	UI.toggle(tFish, "صيد تلقائي", S.autoFishing, function(v) S.autoFishing = v end, "autoFishing")
	UI.toggle(tFish, "بيع السمك تلقائياً", S.autoSellFish, function(v) S.autoSellFish = v end, "autoSellFish")
	UI.toggle(tFish, "اصطياد السمك تلقائياً (Catch)", S.autoCatch, function(v) S.autoCatch = v end, "autoCatch")
	UI.toggle(tFish, "إكمال مهمة الصيد تلقائياً", S.autoCompleteFishQuest, function(v) S.autoCompleteFishQuest = v end, "autoCompleteFishQuest")
	UI.toggle(tFish, "فتح الصناديق / الـ NPC تلقائياً", S.autoOpenChestNPC, function(v)
		S.autoOpenChestNPC = v
		if not v then cancelMove() end
	end, "autoOpenChestNPC")
end

-- 16. الأغراض
do
	local tItem = UI.tab("الأغراض", "🎁")
	UI.section(tItem, "الأسلحة الأسطورية")
	UI.toggle(tItem, "فارم السيف الملعون المزدوج (CDK)", S.autoCDK, function(v)
		S.autoCDK = v
		if not v then stopFarmState() end
	end, "autoCDK")
	UI.toggle(tItem, "فارم الكاتانا الثلاثية الحقيقية (TTK)", S.autoTTK, function(v)
		S.autoTTK = v
		if not v then stopFarmState() end
	end, "autoTTK")
	UI.toggle(tItem, "فارم رينجوكو (Rengoku)", S.autoRengoku, function(v)
		S.autoRengoku = v
		if not v then stopFarmState() end
	end, "autoRengoku")
	UI.section(tItem, "الإكسسوارات والأسلحة")
	UI.dropdown(tItem, "اختر الإكسسوار", Accessories, S.accessory, function(v) S.accessory = v end, "accessory")
	UI.toggle(tItem, "فارم الإكسسوار", S.autoAccessory, function(v)
		S.autoAccessory = v
		if not v then stopFarmState() end
	end, "autoAccessory")
	UI.dropdown(tItem, "اختر السلاح الناري", Guns, S.gun, function(v) S.gun = v end, "gun")
	UI.toggle(tItem, "فارم السلاح الناري", S.autoGun, function(v)
		S.autoGun = v
		if not v then stopFarmState() end
	end, "autoGun")
	UI.dropdown(tItem, "اختر غرضاً آخر", Swords, S.otherItem, function(v) S.otherItem = v end, "otherItem")
	UI.toggle(tItem, "فارم الغرض الآخر", S.autoOther, function(v)
		S.autoOther = v
		if not v then stopFarmState() end
	end, "autoOther")
	UI.section(tItem, "هاكي الملاحظة")
	UI.toggle(tItem, "فارم هاكي الملاحظة تلقائياً", S.autoKen, function(v) S.autoKen = v end, "autoKen")
	UI.toggle(tItem, "هاكي الملاحظة V2 تلقائياً", S.autoObsV2, function(v) S.autoObsV2 = v end, "autoObsV2")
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
	UI.dropdown(tMastery, "اختر الأداة", {"سيف", "سلاح ناري", "فاكهة"}, S.masteryTool, function(v) S.masteryTool = v end, "masteryTool")
	UI.slider(tMastery, "نسبة صحة الوحش للمهارات %", 0, 100, S.masteryHealthPct, function(v) S.masteryHealthPct = v end, "masteryHealthPct")
	UI.toggle(tMastery, "مهارة Z", S.masteryZ, function(v) S.masteryZ = v end, "masteryZ")
	UI.toggle(tMastery, "مهارة X", S.masteryX, function(v) S.masteryX = v end, "masteryX")
	UI.toggle(tMastery, "مهارة C", S.masteryC, function(v) S.masteryC = v end, "masteryC")
	UI.toggle(tMastery, "مهارة V", S.masteryV, function(v) S.masteryV = v end, "masteryV")
	UI.toggle(tMastery, "مهارة F", S.masteryF, function(v) S.masteryF = v end, "masteryF")
	UI.toggle(tMastery, "ماستري الفاكهة تلقائياً", S.autoMasteryFruit, function(v)
		S.autoMasteryFruit = v
		if not v then stopFarmState() end
	end, "autoMasteryFruit")
	UI.toggle(tMastery, "ماستري السلاح الناري تلقائياً", S.autoMasteryGun, function(v)
		S.autoMasteryGun = v
		if not v then stopFarmState() end
	end, "autoMasteryGun")
	UI.toggle(tMastery, "ماستري السيوف تلقائياً", S.autoMasterySword, function(v)
		S.autoMasterySword = v
		if not v then stopFarmState() end
	end, "autoMasterySword")
end

-- 18. العرق والبركان
do
	local tRace = UI.tab("العرق والبركان", "🌋")
	UI.section(tRace, "الدوجو والدراكو")
	UI.button(tRace, "الانتقال إلى معبد الدوجو (Hydra)", function()
		goTo(Vector3.new(5860, 1205, 870), S.tweenSpeed)
	end)
	UI.toggle(tRace, "مدرب الدوجو تلقائياً", S.autoDojo, function(v)
		S.autoDojo = v
		if not v then stopFarmState() end
	end, "autoDojo")
	UI.toggle(tRace, "صائد التنين تلقائياً", S.autoDragonHunter, function(v)
		S.autoDragonHunter = v
		if not v then stopFarmState() end
	end, "autoDragonHunter")
	UI.toggle(tRace, "محاكمة دراكو تلقائياً", S.autoDracoTrial, function(v) S.autoDracoTrial = v end, "autoDracoTrial")

	UI.section(tRace, "البركان والجزيرة القديمة")
	UI.toggle(tRace, "تصنيع بركاني تلقائياً", S.autoVolcanoCraft, function(v) S.autoVolcanoCraft = v end, "autoVolcanoCraft")
	UI.toggle(tRace, "تصنيع المغناطيس البركاني", S.autoVolcanicMagnet, function(v) S.autoVolcanicMagnet = v end, "autoVolcanicMagnet")
	UI.toggle(tRace, "إيجاد / قيادة جزيرة البركان", S.autoDriveVolcano, function(v)
		S.autoDriveVolcano = v
		if not v then cancelMove() end
	end, "autoDriveVolcano")
	UI.toggle(tRace, "جمع عظام الديناصور", S.dinoBones, function(v)
		S.dinoBones = v
		if not v then cancelMove() end
	end, "dinoBones")
	UI.toggle(tRace, "جمع بيض التنين", S.dragonEggs, function(v)
		S.dragonEggs = v
		if not v then cancelMove() end
	end, "dragonEggs")
	UI.toggle(tRace, "فارم الغولم (Golem)", S.autoGolem, function(v)
		S.autoGolem = v
		if not v then stopFarmState() end
	end, "autoGolem")

	UI.section(tRace, "جزيرة السراب")
	UI.toggle(tRace, "إيجاد جزيرة السراب تلقائياً", S.mirage, function(v)
		S.mirage = v
		if not v then stopFarmState() end
	end, "mirage")
	UI.toggle(tRace, "جمع العتاد (Gear) تلقائياً", S.autoCollectGear, function(v)
		S.autoCollectGear = v
		if not v then cancelMove() end
	end, "autoCollectGear")

	UI.section(tRace, "العرق V2 و V3")
	UI.toggle(tRace, "إتمام العرق V2 تلقائياً (زهور + الخيميائي)", S.autoRaceV2, function(v) S.autoRaceV2 = v end, "autoRaceV2")
	UI.toggle(tRace, "تفعيل قدرة العرق V3 تلقائياً", S.autoRaceV3, function(v) S.autoRaceV3 = v end, "autoRaceV3")

	UI.section(tRace, "محاكمة العرق V4")
	UI.toggle(tRace, "سحب الرافعة تلقائياً (Pull Lever)", S.autoPullLever, function(v)
		S.autoPullLever = v
		if not v then cancelMove() end
	end, "autoPullLever")
	UI.toggle(tRace, "تدريب V4 تلقائياً", S.autoTrialV4, function(v)
		S.autoTrialV4 = v
		if not v then stopFarmState() end
	end, "autoTrialV4")
	UI.button(tRace, "الانتقال إلى معبد الزمن (Temple Of Time)", function()
		local p = resolveIslandPos("Temple Of Time") or Vector3.new(28286, 14896, 102)
		goTo(p, S.tweenSpeed)
	end)
	UI.button(tRace, "الانتقال إلى قمة الشجرة العظيمة", function()
		goTo(Vector3.new(2681.27, 1682.80, -7190.98), S.tweenSpeed)
	end)
end

-- ===================== الفيزياء والتثبيت =====================
connect(RunService.Stepped, function()
	if anyNoclipActive() and lp.Character then
		pcall(function()
			for _, p in ipairs(lp.Character:GetDescendants()) do
				if p:IsA("BasePart") then p.CanCollide = false end
			end
		end)
	end
end)

connect(RunService.Heartbeat, function()
	if Runtime.isFarmingHover and not anyHoverFarmActive() then
		stopFarmHold()
	end
	local r = root()
	if not r then return end
	if Runtime.isMoving then
		r.AssemblyLinearVelocity = Vector3.zero
		r.AssemblyAngularVelocity = Vector3.zero
	end
	if Runtime.isFarmingHover and Runtime.hoverPos and not Runtime.isMoving then
		local ch = hum()
		if ch and not ch.PlatformStand then ch.PlatformStand = true end
		if not Runtime.farmBV or Runtime.farmBV.Parent ~= r then
			if Runtime.farmBV then pcall(function() Runtime.farmBV:Destroy() end) end
			local bv = Instance.new("BodyVelocity")
			bv.Name = "BFLFarmHold"
			bv.MaxForce = Vector3.new(9e9, 9e9, 9e9)
			bv.Velocity = Vector3.zero
			bv.Parent = r
			Runtime.farmBV = bv
		end
		r.AssemblyLinearVelocity = Vector3.zero
		r.AssemblyAngularVelocity = Vector3.zero
		if Runtime.lookTarget then
			local flatLook = Vector3.new(Runtime.lookTarget.X, Runtime.hoverPos.Y, Runtime.lookTarget.Z)
			if (flatLook - Runtime.hoverPos).Magnitude > 0.1 then
				r.CFrame = CFrame.lookAt(Runtime.hoverPos, flatLook)
			else
				r.CFrame = CFrame.new(Runtime.hoverPos) * (r.CFrame - r.CFrame.Position)
			end
		else
			r.CFrame = CFrame.new(Runtime.hoverPos) * (r.CFrame - r.CFrame.Position)
		end
	else
		if Runtime.farmBV then
			pcall(function() Runtime.farmBV:Destroy() end)
			Runtime.farmBV = nil
		end
	end
end)

-- ===================== دوال المهام والأحداث =====================
local spawnPatrolIdx = 0

local function normalizeQuestText(s)
	s = tostring(s or ""):lower()
	s = s:gsub("posessed", "possessed")
	s = s:gsub("[^%w%s]", " ")
	s = s:gsub("%s+", " ")
	return s
end

local function questTitleMatches(title, mobName)
	local nt = normalizeQuestText(title)
	local nm = normalizeQuestText(mobName)
	if nt == "" or nm == "" then return true end
	if nt:find(nm, 1, true) then return true end
	local singular = nm:gsub("ies$", "y"):gsub("es$", ""):gsub("s$", "")
	if #singular >= 3 and nt:find(singular, 1, true) then return true end
	local matchedAll = true
	local wordCount = 0
	for w in string.gmatch(nm, "%S+") do
		if #w >= 3 then
			wordCount = wordCount + 1
			local ws = w:gsub("ies$", "y"):gsub("es$", ""):gsub("s$", "")
			if not nt:find(ws, 1, true) then
				matchedAll = false
				break
			end
		end
	end
	return wordCount > 0 and matchedAll
end

local function isMobAliveMatching(m, mobName)
	if not m or not m.Parent or not m:IsA("Model") then return false end
	local mh = m:FindFirstChildOfClass("Humanoid")
	local mhrp = m:FindFirstChild("HumanoidRootPart")
	if not mh or mh.Health <= 0 or not mhrp then return false end
	return exactMobMatch(m.Name, mobName)
end

local function collectAliveMatchingMobs(mobName, refPos, maxDist)
	local ef = enemyFolder()
	if not ef then return {} end
	local out = {}
	for _, m in ipairs(ef:GetChildren()) do
		if m:IsA("Model") and exactMobMatch(m.Name, mobName) then
			local mh = m:FindFirstChildOfClass("Humanoid")
			local mhrp = m:FindFirstChild("HumanoidRootPart")
			if mh and mh.Health > 0 and mhrp then
				local d = refPos and (mhrp.Position - refPos).Magnitude or 0
				if not maxDist or d <= maxDist then
					out[#out + 1] = {model = m, hrp = mhrp, dist = d}
				end
			end
		end
	end
	return out
end

local function pickWaveMob(mobName, qAnchor, preferPos)
	-- أولوية 1: إكمال الوحوش المتبقية من نفس الموجة الحالية قبل الرجوع للي رسبنوا
	local bestWave, bestWaveDist = nil, math.huge
	local deadKeys = {}
	for m in pairs(Runtime.waveSet) do
		if isMobAliveMatching(m, mobName) then
			local mhrp = m:FindFirstChild("HumanoidRootPart")
			local d = preferPos and (mhrp.Position - preferPos).Magnitude or 0
			if d < bestWaveDist then
				bestWaveDist = d
				bestWave = m
			end
		else
			deadKeys[#deadKeys + 1] = m
		end
	end
	for _, k in ipairs(deadKeys) do Runtime.waveSet[k] = nil end
	if bestWave then return bestWave end

	-- أولوية 2: عند انتهاء الموجة الحالية، تحميل جميع الوحوش الحية (بمن فيها الي رسبنوا) كموجة جديدة
	local aliveNow = collectAliveMatchingMobs(mobName, qAnchor, 4500)
	if #aliveNow == 0 then
		aliveNow = collectAliveMatchingMobs(mobName, preferPos, 4500)
	end
	if #aliveNow == 0 then return nil end

	table.clear(Runtime.waveSet)
	local bestNew, bestNewDist = nil, math.huge
	for _, entry in ipairs(aliveNow) do
		Runtime.waveSet[entry.model] = true
		local d = preferPos and (entry.hrp.Position - preferPos).Magnitude or entry.dist
		if d < bestNewDist then
			bestNewDist = d
			bestNew = entry.model
		end
	end
	return bestNew
end

local function stepAutoLevel()
	local r = root()
	if not r then stopFarmHold(); return false end
	local lv = lvl()
	local q = questFor(lv)
	if not q then return false end
	local qs = Runtime.questState

	if Runtime.lastMobName ~= q.mob then
		Runtime.lastMobName = q.mob
		Runtime.lastMobPos = nil
		Runtime.lastKilledPos = nil
		Runtime.currentTargetMob = nil
		table.clear(Runtime.waveSet)
		spawnPatrolIdx = 0
		qs.failCount = 0
		qs.bypassUntil = 0
		qs.goneSince = nil
	end

	local vis = questVisible()

	-- 1. أخذ المهمة مرة واحدة فقط (تأكيد الاستلام + منع التكرار بسبب وميض الواجهة)
	if S.autoQuest and not vis and os.clock() > qs.bypassUntil then
		stopFarmHold()
		if not qs.goneSince then qs.goneSince = os.clock() end
		-- انتظار 0.85 ثانية للتأكد أن المهمة فعلاً انتهت وليس مجرد وميض لحظي بالواجهة
		if os.clock() - qs.goneSince >= 0.85 and os.clock() - qs.lastAttempt >= 2.2 then
			local npcTarget = vecOf(q.npcPos or q.mobPos)
			if npcTarget then
				if (npcTarget - r.Position).Magnitude > 20 then
					if not goTo(npcTarget, S.tweenSpeed, function() return not S.autoLevel or not S.autoQuest or questVisible() end) then
						return true
					end
				end
				if questVisible() then
					qs.goneSince = nil
					qs.failCount = 0
					return true
				end
				local streamedNpc = findNearestQuestNPC(npcTarget, 180)
				if streamedNpc and (streamedNpc - r.Position).Magnitude > 8 then
					goTo(streamedNpc + Vector3.new(0, 3, 0), S.tweenSpeed, function() return not S.autoLevel or not S.autoQuest or questVisible() end)
				end
			end
			if S.autoLevel and S.autoQuest and not questVisible() then
				qs.lastAttempt = os.clock()
				comm("StartQuest", q.id, q.index)
				local waitStart = os.clock()
				local accepted = false
				while os.clock() - waitStart < 0.9 do
					if not S.autoLevel or not S.autoQuest then return true end
					if questVisible() then
						accepted = true
						break
					end
					task.wait(0.05)
				end
				if accepted then
					qs.id = q.id
					qs.index = q.index
					qs.mob = q.mob
					qs.acceptedAt = os.clock()
					qs.goneSince = nil
					qs.failCount = 0
				else
					qs.failCount = qs.failCount + 1
					if qs.failCount >= 2 then
						-- بدل التعليق عند الـ NPC إذا تحرك موقعه بتحديث، يلفّل 15 ثانية ثم يحاول مجدداً
						qs.bypassUntil = os.clock() + 15
						qs.failCount = 0
					end
				end
			end
		end
		return true
	end

	if vis then
		qs.goneSince = nil
		qs.failCount = 0
		if not qs.id then
			qs.id = q.id
			qs.index = q.index
			qs.mob = q.mob
			if qs.acceptedAt == 0 then qs.acceptedAt = os.clock() end
		end
	end

	-- 2. إلغاء المهمة فقط إذا تغير مستوى اللاعب ولم تعد تطابق المطلوب (وبعد 2.5 ثانية من استلامها)
	if S.autoQuest and vis and os.clock() - qs.acceptedAt > 2.5 then
		local title = questTitleText()
		local wrongBracket = (qs.id ~= nil and (qs.id ~= q.id or qs.index ~= q.index))
		if title ~= "" and not questTitleMatches(title, q.mob) and (wrongBracket or os.clock() - qs.lastAttempt > 3.0) then
			stopFarmHold()
			qs.lastAttempt = os.clock()
			comm("AbandonQuest")
			qs.id = nil
			qs.index = nil
			qs.mob = nil
			qs.acceptedAt = 0
			qs.goneSince = os.clock() - 0.85
			task.wait(0.2)
			return true
		end
	end

	-- 3. قفل الهدف الحالي حتى يموت تماماً (لا ينتقل لمن رسبن إلا بعد قتل الهدف والموجة الحالية)
	local qAnchor = vecOf(q.mobPos or q.npcPos)
	local mob = Runtime.currentTargetMob
	if mob and not isMobAliveMatching(mob, q.mob) then
		if Runtime.lastMobPos then Runtime.lastKilledPos = Runtime.lastMobPos end
		Runtime.waveSet[mob] = nil
		mob = nil
		Runtime.currentTargetMob = nil
	end
	if not mob then
		mob = pickWaveMob(q.mob, qAnchor, Runtime.lastKilledPos or r.Position)
		Runtime.currentTargetMob = mob
	end

	if mob then
		local hrp = mob:FindFirstChild("HumanoidRootPart")
		local h = mob:FindFirstChildOfClass("Humanoid")
		if hrp and h and h.Health > 0 then
			Runtime.lastMobPos = hrp.Position
			if S.bringMobs then
				bringMobsAround(hrp.Position, q.mob, S.bringRadius)
			end
			attackMob(mob, nil, function() return not S.autoLevel end)
			return true
		end
	end

	-- 4. إذا لم يُوجد أي وحش حي في الموجة أو الرسبون، الانتظار/الدورية فوق نقاط الرسبون
	local spawns = findAllEnemySpawns(q.mob, qAnchor, 3000)
	local waitAnchor = nil
	if #spawns > 0 then
		spawnPatrolIdx = (spawnPatrolIdx % #spawns) + 1
		waitAnchor = spawns[spawnPatrolIdx]
	else
		waitAnchor = Runtime.lastKilledPos or Runtime.lastMobPos or findEnemySpawnPos(q.mob, qAnchor, 3000) or qAnchor
	end

	if waitAnchor then
		local waitHover = waitAnchor + Vector3.new(0, math.max(12, S.farmHeight), 0)
		if (r.Position - waitHover).Magnitude > 22 then
			Runtime.isFarmingHover = false
			goTo(waitHover, S.tweenSpeed, function()
				return not S.autoLevel or #collectAliveMatchingMobs(q.mob, waitAnchor, 4500) > 0
			end)
		end
		if S.autoLevel then
			Runtime.hoverPos = waitHover
			Runtime.lookTarget = waitAnchor
			Runtime.isFarmingHover = true
			equipWeapon()
			buso()
		end
	end
	return true
end

local visitedRaidIslands = {}
local function findNextRaidIsland(playerPos)
	local wo = WS:FindFirstChild("_WorldOrigin")
	local loc = wo and wo:FindFirstChild("Locations")
	local ef = enemyFolder()
	if ef then
		for _, m in ipairs(ef:GetChildren()) do
			local h = m:FindFirstChildOfClass("Humanoid")
			local hrp = m:FindFirstChild("HumanoidRootPart")
			if h and hrp and h.Health > 0 and (hrp.Position - playerPos).Magnitude < 4500 then
				return hrp.Position + Vector3.new(0, S.farmHeight or 14, 0)
			end
		end
	end
	if not loc then return nil end
	for idx = 1, 5 do
		local name = "Island " .. tostring(idx)
		local isl = loc:FindFirstChild(name)
		if isl and not visitedRaidIslands[name] then
			local part = isl:IsA("BasePart") and isl or isl:FindFirstChildWhichIsA("BasePart", true)
			if part then
				local d = (part.Position - playerPos).Magnitude
				if d < 120 then
					visitedRaidIslands[name] = true
				elseif d < 5000 then
					return part.Position + Vector3.new(0, 35, 0)
				end
			end
		end
	end
	table.clear(visitedRaidIslands)
	return nil
end

-- مساعد عام لاصطياد بوس (يبحث في Enemies ثم ReplicatedStorage / الإحداثيات المعروفة)
local function huntBossByName(bossName, stopCheck)
	local mob = findMob(bossName)
	if mob then
		attackMob(mob, nil, stopCheck)
		return true
	end
	local remotePos = findUnstreamedBossPos(bossName)
	if remotePos then
		local r = root()
		if r and (r.Position - remotePos).Magnitude > 140 then
			stopFarmHold()
			goTo(remotePos + Vector3.new(0, 20, 0), S.tweenSpeed, stopCheck)
			return true
		end
	end
	return false
end

local lastFruitNotif, lastMasterySkill = 0, 0
local lastEliteHop, lastDoughHop, lastBerryHop = 0, 0, 0

-- مهام مرتبة حسب الأولوية
local PRIORITY_TASKS = {
	-- 1. صائد الفواكه وجامع الفواكه
	{name = "صائد الفاكهة", fn = function()
		if (S.fruitSniper or S.fruitSniperTP) and S.fruitTarget ~= "" then
			local f, hn = findNearestFruit(S.fruitTarget)
			if f and hn then
				if os.clock() - lastFruitNotif > 8 then
					lastFruitNotif = os.clock()
					toast("Blox Fruits Legend Pro", "ظهرت الفاكهة المستهدفة: " .. f.Name .. " 🍇")
				end
				if S.fruitSniperTP then
					tpTo(hn.Position + Vector3.new(0, 2, 0)); touchPart(hn)
				else
					if goTo(hn.Position + Vector3.new(0, 3, 0), S.tweenSpeed, function() return not S.fruitSniper end) then
						touchPart(hn, true)
					end
				end
				return true
			end
		end
		if S.autoFruitTP or S.autoFruitFly then
			local f, hn = findNearestFruit()
			if f and hn then
				if os.clock() - lastFruitNotif > 5 then
					lastFruitNotif = os.clock()
					toast("Blox Fruits Legend Pro", "جاري التقاط فاكهة: " .. f.Name .. " 🍇")
				end
				if S.autoFruitTP then
					tpTo(hn.Position + Vector3.new(0, 2, 0)); touchPart(hn)
				else
					if goTo(hn.Position + Vector3.new(0, 3, 0), S.tweenSpeed, function() return not S.autoFruitFly end) then
						touchPart(hn, true)
					end
				end
				return true
			end
		end
		return false
	end},

	-- 2. الغارة ولاو والدانجون
	{name = "الغارة / الدانجون", fn = function()
		if S.autoRaid then
			local r = root(); if not r then return false end
			local ef = enemyFolder()
			if ef then
				for _, m in ipairs(ef:GetChildren()) do
					local h = m:FindFirstChildOfClass("Humanoid")
					local hrp = m:FindFirstChild("HumanoidRootPart")
					if h and hrp and h.Health > 0 and (hrp.Position - r.Position).Magnitude < 1800 then
						bringMobsAround(hrp.Position, nil, S.bringRadius)
						attackMob(m, nil, function() return not S.autoRaid end)
						return true
					end
				end
			end
			if S.autoNextIsland then
				local nextPos = findNextRaidIsland(r.Position)
				if nextPos then
					stopFarmHold()
					goTo(nextPos, S.tweenSpeed, function() return not S.autoRaid end)
					return true
				end
			end
		else
			table.clear(visitedRaidIslands)
		end
		if S.autoKillLaw then
			if huntBossByName("Order", function() return not S.autoKillLaw end) then return true end
			local mob = findMob("Law")
			if mob then attackMob(mob, nil, function() return not S.autoKillLaw end); return true end
		end
		if S.autoDungeon then
			local mob = findNearestEnemy(nil, 2500)
			if mob then
				attackMob(mob, nil, function() return not S.autoDungeon end); return true
			else
				local relic = findNearestByName({"relic", "up", "stair", "portal"}, 1800, WS)
				if relic then
					goTo(relic.Position + Vector3.new(0, 4, 0), S.tweenSpeed, function() return not S.autoDungeon end)
					touchPart(relic, true)
					return true
				end
			end
		end
		return false
	end},

	-- 3. حدث الكريسماس 2026
	{name = "حدث الكريسماس", fn = function()
		if S.autoKrampus then
			if huntBossByName("Krampus", function() return not S.autoKrampus end) then return true end
		end
		if S.autoChristmas then
			local boss = findMob("Krampus")
			if boss then attackMob(boss, nil, function() return not S.autoChristmas end); return true end
			local fest = findMob("Elf") or findMob("Grinch") or findMob("Santa") or findMob("Nutcracker") or findMob("Gingerbread")
			if fest then
				local hrp = fest:FindFirstChild("HumanoidRootPart")
				if hrp then bringMobsAround(hrp.Position, nil, S.bringRadius) end
				attackMob(fest, nil, function() return not S.autoChristmas end)
				return true
			end
		end
		if S.autoGiftBoxes or S.autoChristmas then
			local map = WS:FindFirstChild("Map")
			local gift = findNearestByName({"gift", "present", "christmas box"}, 6000, map or WS, true)
			if gift then
				goTo(gift.Position + Vector3.new(0, 4, 0), S.tweenSpeed, function() return not (S.autoGiftBoxes or S.autoChristmas) end)
				touchPart(gift, true)
				local pr = gift:FindFirstChildWhichIsA("ProximityPrompt", true)
				if pr then firePrompt(pr) end
				clickAttack()
				return true
			end
		end
		if S.autoPresentDrop then
			local xmas = resolveIslandPos("North Pole") or resolveIslandPos("Christmas Island")
			if xmas then
				local r = root()
				if r and (r.Position - xmas).Magnitude > 40 then
					goTo(xmas, S.tweenSpeed, function() return not S.autoPresentDrop end)
					return true
				end
			end
		end
		if S.autoSantaDelivery then
			local map = WS:FindFirstChild("Map")
			local chimney = findNearestByName({"chimney", "santa", "delivery"}, 7000, map or WS)
			if chimney then
				goTo(chimney.Position + Vector3.new(0, 5, 0), S.tweenSpeed, function() return not S.autoSantaDelivery end)
				touchPart(chimney, true)
				local pr = chimney:FindFirstChildWhichIsA("ProximityPrompt", true)
				if pr then firePrompt(pr) end
				fireClickDetectors(chimney.Parent or chimney)
				return true
			end
		end
		if S.autoMagnetEvent then
			local mob = findMob("Magnetized") or findMob("Magnet")
			if mob then
				local hrp = mob:FindFirstChild("HumanoidRootPart")
				if hrp then bringMobsAround(hrp.Position, "magnet", S.bringRadius) end
				attackMob(mob, nil, function() return not S.autoMagnetEvent end)
				return true
			end
		end
		return false
	end},

	-- 4. البوسات والمصنع والـ Elite
	{name = "البوسات", fn = function()
		if S.autoFactory and SEA == 2 then
			local core = findMob("Core")
			if core then
				attackMob(core, 10, function() return not S.autoFactory end)
				return true
			end
			local facPos = Vector3.new(436, 211, -432)
			local r = root()
			if r and (r.Position - facPos).Magnitude > 140 then
				goTo(facPos, S.tweenSpeed, function() return not S.autoFactory end)
				return true
			end
		end
		if S.autoKillIndra then
			if huntBossByName("rip_indra True Form", function() return not S.autoKillIndra end) then return true end
		end
		if S.autoTyrant then
			if huntBossByName("Tyrant of the Skies", function() return not S.autoTyrant end) then return true end
		end
		if S.autoBoss and S.boss ~= "" then
			if huntBossByName(S.boss, function() return not S.autoBoss end) then return true end
		end
		if S.autoAllBoss then
			local ef = enemyFolder()
			if ef then
				for _, m in ipairs(ef:GetChildren()) do
					if isBossModel(m) then
						local h = m:FindFirstChildOfClass("Humanoid")
						if h and h.Health > 0 then attackMob(m, nil, function() return not S.autoAllBoss end); return true end
					end
				end
			end
			for _, m in ipairs(RS:GetChildren()) do
				if isBossModel(m) then
					local hrp = m:FindFirstChild("HumanoidRootPart") or m:FindFirstChildWhichIsA("BasePart", true)
					if hrp then
						goTo(hrp.Position + Vector3.new(0, 20, 0), S.tweenSpeed, function() return not S.autoAllBoss end)
						return true
					end
				end
			end
		end
		if S.autoElite or S.eliteHop then
			local ef = enemyFolder()
			if ef then
				for _, m in ipairs(ef:GetChildren()) do
					local n = m.Name:lower()
					if n:find("diablo", 1, true) or n:find("deandre", 1, true) or n:find("urban", 1, true) or n:find("elite", 1, true) then
						local h = m:FindFirstChildOfClass("Humanoid")
						if h and h.Health > 0 then
							if not questVisible() then comm("EliteHunter") end
							attackMob(m, nil, function() return not (S.autoElite or S.eliteHop) end)
							return true
						end
					end
				end
			end
			for _, m in ipairs(RS:GetChildren()) do
				local n = m.Name:lower()
				if n:find("diablo", 1, true) or n:find("deandre", 1, true) or n:find("urban", 1, true) then
					local hrp = m:FindFirstChild("HumanoidRootPart") or m:FindFirstChildWhichIsA("BasePart", true)
					if hrp then
						if not questVisible() then comm("EliteHunter") end
						goTo(hrp.Position + Vector3.new(0, 20, 0), S.tweenSpeed, function() return not (S.autoElite or S.eliteHop) end)
						return true
					end
				end
			end
			if S.eliteHop and os.clock() - lastEliteHop > S.hopDelay then
				lastEliteHop = os.clock()
				comm("EliteHunter")
				serverHop(true)
			end
		end
		return false
	end},

	-- 5. أحداث السيرفر والجزر والبحر
	{name = "الأحداث والبحر", fn = function()
		if S.autoPirateRaid and SEA == 3 then
			local r = root(); if not r then return false end
			local castlePos = Vector3.new(-5540, 314, -2980)
			if (r.Position - castlePos).Magnitude > 900 then
				goTo(castlePos, S.tweenSpeed, function() return not S.autoPirateRaid end)
				return true
			end
			local ef = enemyFolder()
			if ef then
				for _, m in ipairs(ef:GetChildren()) do
					local hrp = m:FindFirstChild("HumanoidRootPart")
					local h = m:FindFirstChildOfClass("Humanoid")
					if hrp and h and h.Health > 0 and (hrp.Position - castlePos).Magnitude < 1200 then
						bringMobsAround(hrp.Position, nil, S.bringRadius)
						attackMob(m, nil, function() return not S.autoPirateRaid end)
						return true
					end
				end
			end
		end
		if (S.autoCakePrince or S.doughKingHop) and SEA == 3 then
			local boss = findMob("Dough King") or findMob("Cake Prince")
			if boss then
				attackMob(boss, nil, function() return not (S.autoCakePrince or S.doughKingHop) end)
				return true
			elseif S.doughKingHop and os.clock() - lastDoughHop > S.hopDelay then
				lastDoughHop = os.clock()
				serverHop(true)
				return true
			elseif S.autoCakePrince then
				local mob = findMob("Cookie Crafter") or findMob("Cake Guard") or findMob("Baking Staff") or findMob("Head Baker")
				if mob then
					local hrp = mob:FindFirstChild("HumanoidRootPart")
					if hrp then bringMobsAround(hrp.Position, nil, S.bringRadius) end
					attackMob(mob, nil, function() return not S.autoCakePrince end)
					return true
				else
					goTo(Vector3.new(-2077, 70, -12165), S.tweenSpeed, function() return not S.autoCakePrince end)
					return true
				end
			end
		end
		if S.autoBones and SEA == 3 then
			local mob = findMob("Reborn Skeleton") or findMob("Living Zombie") or findMob("Demonic Soul") or findMob("Posessed Mummy")
			if mob then
				local hrp = mob:FindFirstChild("HumanoidRootPart")
				if hrp then bringMobsAround(hrp.Position, nil, S.bringRadius) end
				attackMob(mob, nil, function() return not S.autoBones end)
				return true
			else
				goTo(Vector3.new(-9505, 172, 6158), S.tweenSpeed, function() return not S.autoBones end)
				return true
			end
		end
		if S.volcano or S.kitsune or S.sukuna or S.yinyang or S.mirage or S.autoGolem or S.autoDojo or S.autoDragonHunter then
			local ef = enemyFolder()
			if ef then
				local keys = {}
				if S.volcano then for _, k in ipairs({"volcano", "prehistoric", "dino", "tyrant", "lava", "stone", "hideous"}) do keys[#keys+1] = k end end
				if S.kitsune then keys[#keys+1] = "kitsune" end
				if S.sukuna then keys[#keys+1] = "sukuna" end
				if S.yinyang then keys[#keys+1] = "yin"; keys[#keys+1] = "yang" end
				if S.mirage then keys[#keys+1] = "mirage" end
				if S.autoGolem then keys[#keys+1] = "golem" end
				if S.autoDojo then keys[#keys+1] = "dojo"; keys[#keys+1] = "dragon hunter" end
				if S.autoDragonHunter then keys[#keys+1] = "dragon" end
				for _, m in ipairs(ef:GetChildren()) do
					local n = m.Name:lower()
					local h = m:FindFirstChildOfClass("Humanoid")
					if h and h.Health > 0 then
						for _, k in ipairs(keys) do
							if n:find(k, 1, true) then attackMob(m); return true end
						end
					end
				end
			end
		end
		if S.seaAttack or S.autoShark then
			local sf = seaFolder()
			if sf then
				for _, m in ipairs(sf:GetChildren()) do
					if not S.autoShark or m.Name:lower():find("shark", 1, true) or S.seaAttack then
						local part = m:FindFirstChild("HumanoidRootPart") or m:FindFirstChildWhichIsA("BasePart", true)
						local h = m:FindFirstChildOfClass("Humanoid")
						if part and (not h or h.Health > 0) then
							goTo(part.Position + Vector3.new(0, 26, 0), 400, function() return not (S.seaAttack or S.autoShark) end)
							equipWeapon(); buso()
							if not hitSeaBeasts(part.Position, 160) then clickAttack() elseif S.fastAttack then clickAttack() end
							return true
						end
					end
				end
			end
		end
		return false
	end},

	-- 6. PvP ولاعب المهمة
	{name = "PvP", fn = function()
		local targetName = (S.attackPlayer and S.tpPlayer ~= "" and S.tpPlayer) or (S.autoKillPlayerQuest and S.questPlayer ~= "" and S.questPlayer) or ""
		if targetName ~= "" then
			local p = Players:FindFirstChild(targetName)
			if p and p.Character then
				local hrp = p.Character:FindFirstChild("HumanoidRootPart")
				local h = p.Character:FindFirstChildOfClass("Humanoid")
				if hrp and h and h.Health > 0 then
					goTo(hrp.Position + Vector3.new(0, 7, 0), 400, function() return not (S.attackPlayer or S.autoKillPlayerQuest) end)
					equipWeapon(); buso(); clickAttack()
					return true
				end
			end
		end
		return false
	end},

	-- 7. فارم المواد / وحش محدد / جزيرة / أقرب وحش / أغراض
	{name = "فارم مخصص", fn = function()
		if S.autoMaterial and S.material ~= "" then
			for _, m in ipairs(Materials[SEA] or {}) do
				if m.name == S.material then
					local mob = findMob(m.mob)
					if mob then
						local hrp = mob:FindFirstChild("HumanoidRootPart")
						if hrp then bringMobsAround(hrp.Position, m.mob, S.bringRadius) end
						attackMob(mob, nil, function() return not S.autoMaterial end)
					else
						stopFarmHold()
						goTo(m.pos, S.tweenSpeed, function() return not S.autoMaterial end)
					end
					return true
				end
			end
		end
		if S.autoFarmMob and S.farmMob ~= "" then
			local mob = findMob(S.farmMob)
			if mob then
				local hrp = mob:FindFirstChild("HumanoidRootPart")
				if hrp then bringMobsAround(hrp.Position, S.farmMob, S.bringRadius) end
				attackMob(mob, nil, function() return not S.autoFarmMob end)
				return true
			else
				for _, q in ipairs(Quests[SEA] or {}) do
					if exactMobMatch(q.mob, S.farmMob) then
						goTo(vecOf(q.mobPos), S.tweenSpeed, function() return not S.autoFarmMob end)
						return true
					end
				end
			end
		end
		if S.autoFarmIsland and S.farmIsland ~= "" then
			local pos = resolveIslandPos(S.farmIsland)
			if pos then
				local r = root()
				local mob = findNearestEnemy(pos, 4000)
				if mob then
					local hrp = mob:FindFirstChild("HumanoidRootPart")
					if hrp then bringMobsAround(hrp.Position, nil, S.bringRadius) end
					attackMob(mob, nil, function() return not S.autoFarmIsland end)
					return true
				elseif r and (r.Position - pos).Magnitude > 120 then
					goTo(pos + Vector3.new(0, 20, 0), S.tweenSpeed, function() return not S.autoFarmIsland end)
					return true
				end
			end
		end
		if S.autoNearest then
			local mob = findNearestEnemy()
			if mob then
				local hrp = mob:FindFirstChild("HumanoidRootPart")
				if hrp then bringMobsAround(hrp.Position, nil, S.bringRadius) end
				attackMob(mob, nil, function() return not S.autoNearest end)
				return true
			end
		end
		if S.autoRengoku and not getTool("Rengoku") then
			local mob = findMob("Awakened Ice Admiral") or findMob("Arctic Warrior") or findMob("Snow Lurker")
			if mob then attackMob(mob, nil, function() return not S.autoRengoku end); return true end
		end
		if S.autoCDK and not getTool("Cursed Dual Katana") then
			local mob = findMob("rip_indra") or findMob("Soul Reaper") or findNearestEnemy()
			if mob then attackMob(mob, nil, function() return not S.autoCDK end); return true end
		end
		if S.autoTTK and not getTool("True Triple Katana") then
			local mob = findNearestEnemy()
			if mob then attackMob(mob, nil, function() return not S.autoTTK end); return true end
		end
		if S.autoAccessory and S.accessory ~= "" and not getTool(S.accessory) then
			local accBossMap = {
				["Pale Scarf"] = "Cake Prince", ["Dark Coat"] = "Darkbeard", ["Swan Glasses"] = "Don Swan",
				["Valkyrie Helmet"] = "rip_indra True Form", ["Krampus Antlers Crown"] = "Krampus", ["Lei"] = "Stone",
				["Pretty Helmet"] = "Island Empress", ["Bandanna"] = "Vice Admiral",
			}
			local wantBoss = accBossMap[S.accessory]
			if wantBoss and huntBossByName(wantBoss, function() return not S.autoAccessory end) then return true end
			local mob = findNearestEnemy()
			if mob then attackMob(mob, nil, function() return not S.autoAccessory end); return true end
		end
		if S.autoGun and S.gun ~= "" and not getTool(S.gun) then
			equipTool(S.gun)
			local mob = findNearestEnemy()
			if mob then attackMob(mob, nil, function() return not S.autoGun end); return true end
		end
		if S.autoOther and S.otherItem ~= "" and not getTool(S.otherItem) then
			equipTool(S.otherItem)
			local mob = findNearestEnemy()
			if mob then attackMob(mob, nil, function() return not S.autoOther end); return true end
		end
		if S.autoTrialV4 then
			local mob = findNearestEnemy(nil, 1800)
			if mob then attackMob(mob, nil, function() return not S.autoTrialV4 end); return true end
		end
		if S.autoSeaLairs then
			local lairBoss = findMob("Abyss Walker") or findMob("Ashen Tyrant") or findMob("Terror of the Skies") or findMob("Frost Warden")
			if lairBoss then
				attackMob(lairBoss, nil, function() return not S.autoSeaLairs end)
				return true
			end
			local lairLoot = findNearestByName({"fruit shard", "relic", "lair key", "key"}, 2500, WS)
			if lairLoot then
				goTo(lairLoot.Position + Vector3.new(0, 4, 0), S.tweenSpeed, function() return not S.autoSeaLairs end)
				touchPart(lairLoot, true)
				local pr = lairLoot:FindFirstChildWhichIsA("ProximityPrompt", true)
				if pr then firePrompt(pr) end
				return true
			end
			local map = WS:FindFirstChild("Map")
			local lairModel = findNearestModelByName({"sea lair", "lair", "sea dungeon"}, 12000, map or WS)
			if lairModel then
				local p = lairModel:FindFirstChildWhichIsA("BasePart", true)
				local r = root()
				if p and r and (r.Position - p.Position).Magnitude > 140 then
					goTo(p.Position + Vector3.new(0, 20, 0), S.tweenSpeed, function() return not S.autoSeaLairs end)
					return true
				end
				local mob = findNearestEnemy(p and p.Position, 1200)
				if mob then
					attackMob(mob, nil, function() return not S.autoSeaLairs end)
					return true
				end
			end
		end
		if S.autoDriveVolcano then
			local map = WS:FindFirstChild("Map")
			local vol = findNearestModelByName({"prehistoric", "volcano island"}, 18000, map or WS)
			if vol then
				local p = vol:FindFirstChildWhichIsA("BasePart", true)
				local r = root()
				if p and r and (r.Position - p.Position).Magnitude > 80 then
					goTo(p.Position + Vector3.new(0, 30, 0), S.tweenSpeed, function() return not S.autoDriveVolcano end)
					return true
				end
			end
		end
		if S.autoFrozenDim then
			local map = WS:FindFirstChild("Map")
			local frozen = findNearestModelByName({"frozen dimension"}, 18000, map or WS)
			if frozen then
				local p = frozen:FindFirstChildWhichIsA("BasePart", true)
				local r = root()
				if p and r and (r.Position - p.Position).Magnitude > 80 then
					goTo(p.Position + Vector3.new(0, 24, 0), S.tweenSpeed, function() return not S.autoFrozenDim end)
					return true
				end
			end
		end
		if S.autoPullLever then
			local lever = findNearestByName({"lever"}, 3500, WS)
			if lever then
				goTo(lever.Position + Vector3.new(0, 3, 0), S.tweenSpeed, function() return not S.autoPullLever end)
				fireClickDetectors(lever.Parent or lever)
				local pr = lever:FindFirstChildWhichIsA("ProximityPrompt", true)
				if pr then firePrompt(pr) end
				return true
			end
		end
		if S.autoSafeZone then
			local safe = findNearestByName({"safe zone", "safezone"}, 5000, WS)
			if safe then
				local r = root()
				if r and (r.Position - safe.Position).Magnitude > 30 then
					goTo(safe.Position + Vector3.new(0, 6, 0), S.tweenSpeed, function() return not S.autoSafeZone end)
					return true
				end
			end
		end
		if S.autoRaceV2 and SEA == 2 then
			if not getTool("Flower 1") and not getTool("Flower 2") and not getTool("Flower 3") then
				comm("Alchemist", "1"); comm("Alchemist", "2")
			end
			for _, flName in ipairs({"Flower1", "Flower2"}) do
				local fl = WS:FindFirstChild(flName)
				if fl and fl:IsA("BasePart") and fl.Transparency < 1 then
					goTo(fl.Position + Vector3.new(0, 3, 0), S.tweenSpeed, function() return not S.autoRaceV2 end)
					touchPart(fl, true)
					return true
				end
			end
			local swan = findMob("Swan Pirate")
			if swan and not getTool("Flower 3") then
				local hrp = swan:FindFirstChild("HumanoidRootPart")
				if hrp then bringMobsAround(hrp.Position, "Swan Pirate", S.bringRadius) end
				attackMob(swan, nil, function() return not S.autoRaceV2 end)
				return true
			end
		end
		return false
	end},

	-- 8. الماستري
	{name = "الماستري", fn = function()
		if S.autoMasteryFruit or S.autoMasteryGun or S.autoMasterySword then
			local mob = findNearestEnemy()
			if not mob then return false end
			local mh = mob:FindFirstChildOfClass("Humanoid")
			local mhrp = mob:FindFirstChild("HumanoidRootPart")
			local r = root()
			if not mh or not mhrp or mh.Health <= 0 or not r then return false end
			local pct = mh.MaxHealth > 0 and (mh.Health / mh.MaxHealth * 100) or 100
			local targetPos = mhrp.Position + getFarmOffset()
			if (r.Position - targetPos).Magnitude > 55 then
				Runtime.isFarmingHover = false
				goTo(targetPos, S.tweenSpeed, function() return not (S.autoMasteryFruit or S.autoMasteryGun or S.autoMasterySword) end)
				return true
			end
			Runtime.hoverPos = targetPos
			Runtime.lookTarget = mhrp.Position
			Runtime.isFarmingHover = true
			buso()
			if pct <= S.masteryHealthPct then
				if S.autoMasteryFruit or S.masteryTool == "فاكهة" then
					equipCategory({"blox fruit", "fruit"})
				elseif S.autoMasteryGun or S.masteryTool == "سلاح ناري" then
					equipCategory({"gun"})
				else
					equipCategory({"sword"})
				end
				local delay = math.max(0.25, S.skillDelay)
				if os.clock() - lastMasterySkill > delay then
					lastMasterySkill = os.clock()
					if S.masteryZ then pressKey(Enum.KeyCode.Z) end
					if S.masteryX then pressKey(Enum.KeyCode.X) end
					if S.masteryC then pressKey(Enum.KeyCode.C) end
					if S.masteryV then pressKey(Enum.KeyCode.V) end
					if S.masteryF then pressKey(Enum.KeyCode.F) end
				end
			else
				performAttack(mhrp.Position, 95, mob.Name)
			end
			return true
		end
		return false
	end},

	-- 9. التلفيل التلقائي (Auto Level)
	{name = "التلفيل الذكي", fn = function()
		if S.autoLevel then return stepAutoLevel() end
		return false
	end},

	-- 10. جمع الصناديق والتوت والأغراض الأرضية
	{name = "جمع الموارد", fn = function()
		if S.autoChest or S.autoChestTP then
			local chestRoot = WS:FindFirstChild("ChestModels") or WS:FindFirstChild("Map") or WS
			local part = findNearestByName({"chest"}, 6000, chestRoot, true)
			if not part and chestRoot ~= WS then
				part = findNearestByName({"chest"}, 6000, WS:FindFirstChild("Map") or WS, true)
			end
			if part then
				if S.autoChestTP then
					tpTo(part.Position + Vector3.new(0, 3, 0))
				else
					goTo(part.Position + Vector3.new(0, 3, 0), S.tweenSpeed, function() return not S.autoChest end)
				end
				touchPart(part, not S.autoChestTP)
				local pr = part:FindFirstChildWhichIsA("ProximityPrompt", true)
				if pr then firePrompt(pr) end
				return true
			end
		end
		if S.autoBerry or S.berryHop then
			local map = WS:FindFirstChild("Map")
			local berry = findNearestByName({"berry"}, 6000, map or WS)
			if berry then
				goTo(berry.Position + Vector3.new(0, 3, 0), S.tweenSpeed, function() return not (S.autoBerry or S.berryHop) end)
				touchPart(berry, true)
				local pr = berry:FindFirstChildWhichIsA("ProximityPrompt", true)
				if pr then firePrompt(pr) end
				return true
			elseif S.berryHop and os.clock() - lastBerryHop > S.hopDelay then
				lastBerryHop = os.clock(); serverHop(true); return true
			end
		end
		if S.dinoBones or S.dragonEggs or S.autoAzureEmber or S.autoCollectGear or S.autoChefIngredients or S.autoCollectRelics then
			local keys = {}
			if S.dinoBones then keys[#keys+1] = "dino bone"; keys[#keys+1] = "stony" end
			if S.dragonEggs then keys[#keys+1] = "dragon egg"; keys[#keys+1] = "ember" end
			if S.autoAzureEmber then keys[#keys+1] = "azure ember" end
			if S.autoCollectGear then keys[#keys+1] = "gear" end
			if S.autoCollectRelics then keys[#keys+1] = "relic"; keys[#keys+1] = "fruit shard" end
			if S.autoChefIngredients then
				keys[#keys+1] = "mystery meat"; keys[#keys+1] = "chili"; keys[#keys+1] = "coconut"; keys[#keys+1] = "honey"
			end
			local part = findNearestByName(keys, 7000, WS)
			if part then
				goTo(part.Position + Vector3.new(0, 4, 0), S.tweenSpeed)
				touchPart(part, true)
				local pr = part:FindFirstChildWhichIsA("ProximityPrompt", true)
				if pr then firePrompt(pr) end
				return true
			end
		end
		if S.autoOpenChestNPC then
			local npc = findNPCByName("Fishman")
			if npc then
				local pr = npc:FindFirstChildWhichIsA("ProximityPrompt", true)
				if pr then firePrompt(pr) end
			end
			local chest = findNearestByName({"chest"}, 3000, WS, true)
			if chest then
				goTo(chest.Position + Vector3.new(0, 3, 0), S.tweenSpeed, function() return not S.autoOpenChestNPC end)
				touchPart(chest, true)
				return true
			end
		end
		return false
	end},
}

-- المنسق الرئيسي للأنشطة (سريع الاستجابة)
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.02)
		if alive() then
			local ran = false
			for _, taskEntry in ipairs(PRIORITY_TASKS) do
				local ok, didRun = pcall(taskEntry.fn)
				if not ok then
					warn("BFLegend [" .. taskEntry.name .. "]:", didRun)
				elseif didRun then
					Runtime.currentTask = taskEntry.name
					ran = true
					break
				end
			end
			if not ran then
				Runtime.currentTask = "خامل"
				if Runtime.isFarmingHover then stopFarmHold() end
			end
		else
			Runtime.currentTask = "بانتظار الشخصية"
			stopFarmHold()
		end
	end
end)

-- ===================== الحلقات المساندة المستمرة =====================
-- محرك الضرب الفائق والهالة (يعمل باستمرار أثناء التلفيل والبوسات والوضع العادي!)
task.spawn(function()
	while not STOP.stopped do
		local waitT = math.max(0.01, S.fastDelay or 0.015)
		task.wait(waitT)
		if not S.safeMode and alive() then
			if S.killAura then
				pcall(function()
					local r = root(); if not r then return end
					equipWeapon(); buso()
					local center = r.Position
					if S.auraPrediction then center = center + r.CFrame.LookVector * (S.auraRadius * 0.35) end
					if not hitEnemies(center, S.auraRadius) then clickAttack() end
				end)
			elseif S.fastAttack then
				pcall(function()
					local r = root(); if not r then return end
					if Runtime.currentTask ~= "خامل" or findNearestEnemy(r.Position, 75) then
						equipWeapon(); buso()
						if not hitEnemies(r.Position, 95) and Runtime.currentTask ~= "خامل" then
							clickAttack()
						end
					end
				end)
			end
		end
	end
end)

-- إحضار الوحوش عند التفعيل المستقل
task.spawn(function()
	while not STOP.stopped do
		task.wait(0.2)
		if S.bringMobs and not S.safeMode and not S.autoLevel and alive() then
			pcall(function()
				local r = root()
				if r then bringMobsAround(r.Position + r.CFrame.LookVector * 8, nil, S.bringRadius) end
			end)
		end
	end
end)

-- المهارات التلقائية
task.spawn(function()
	while not STOP.stopped do
		task.wait(math.max(0.1, S.skillDelay))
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

-- الهاكي / العرق / النقاط / التخزين التلقائي / الريموتات الدورية
local lastKenPress, lastChip, lastAutoHop = 0, 0, 0
task.spawn(function()
	local tickCount = 0
	while not STOP.stopped do
		task.wait(0.5)
		tickCount = tickCount + 1
		if alive() then
			if S.autoStoreFruit then
				pcall(function()
					local c, bag = char(), backpack()
					for _, container in ipairs({c, bag}) do
						if container then
							for _, t in ipairs(container:GetChildren()) do
								if t:IsA("Tool") and t.Name:lower():find("fruit", 1, true) then
									storeFruitTool(t)
								end
							end
						end
					end
				end)
			end
			if S.autoStatOn and S.autoStat ~= "" then
				pcall(function() comm("AddPoint", S.autoStat, S.autoStatAmount) end)
			end
			if S.autoBuyChip and os.clock() - lastChip > 1.5 then
				lastChip = os.clock()
				pcall(function() comm("RaidsNpc", "Select", S.raidChip) end)
			end
			if S.autoStartRaid then
				pcall(function()
					local bp, c = backpack(), char()
					local chip = (bp and bp:FindFirstChild("Special Microchip")) or (c and c:FindFirstChild("Special Microchip"))
					if chip then
						local map = WS:FindFirstChild("Map")
						local summon = map and map:FindFirstChild("RaidSummon2", true)
						if summon then fireClickDetectors(summon) end
					end
				end)
			end
			if tickCount % 3 == 0 then
				pcall(function()
					if S.autoKen and os.clock() - lastKenPress > 4 then
						resolveNetRemotes()
						local pg = lp:FindFirstChild("PlayerGui")
						local hasKen = pg and pg:FindFirstChild("Main") and pg.Main:FindFirstChild("Ken")
						if not hasKen or (hasKen:IsA("GuiObject") and not hasKen.Visible) then
							lastKenPress = os.clock()
							if NetCache.commE and NetCache.commE:IsA("RemoteEvent") then
								pcall(function() NetCache.commE:FireServer("Ken", true) end)
							else
								pressKey(Enum.KeyCode.E)
							end
						end
					end
					if S.autoRaceV3 then comm("ActivateAbility") end
					if S.autoRaceV4 then
						local c = char()
						local rt = c and c:FindFirstChild("RaceTransformed")
						if rt and rt:IsA("BoolValue") and not rt.Value then pressKey(Enum.KeyCode.Y) end
					end
					if S.acceptBoneQuest and not questVisible() then
						comm("StartQuest", "HauntedQuest1", 1)
					end
					if S.autoRandomBone then comm("Bones", "Buy", 1, 1) end
					if S.autoSummonCakePrince then comm("CakePrinceSpawner") end
					if S.autoRandomFruit then comm("Cousin", "Buy") end
					if S.autoWinterGacha then
						local npc = findNPCByName("Winter") or findNPCByName("Zioles")
						if npc then
							local pr = npc:FindFirstChildWhichIsA("ProximityPrompt", true)
							if pr then firePrompt(pr) end
						end
						comm("Cousin", "Buy")
					end
					if S.raidGetFruit and S.autoRaid then comm("Raid", "GetFruit") end
					if S.autoStartLaw then comm("BlackbeardReward", "Microchip", "2") end
					if S.autoLaw then
						local map = WS:FindFirstChild("Map")
						local btn = map and map:FindFirstChild("RaidSummon", true)
						if btn then fireClickDetectors(btn) end
					end
					if S.autoAcceptPlayerQuest and not questVisible() then comm("PlayerHunter") end
					if S.bossAcceptQuest and not questVisible() then comm("StartQuest", "BossQuest", 1) end
					if S.autoIndra then comm("Rip_indra", "Spawn") end
					if S.autoSummonTyrant then comm("Tyrant of the Skies", "Spawn") end
					if S.autoObsV2 then comm("KenTalk", "Start") end
					if S.autoDracoTrial then comm("DracoTrial", "Start") end
					if S.autoVolcanoCraft then comm("VolcanoCraft") end
					if S.autoVolcanicMagnet then comm("VolcanoCraft", "VolcanicMagnet") end
					if S.autoSeaCraft and S.seaCraft ~= "" then comm("SeaEventCraft", S.seaCraft) end
					if S.autoCompleteFishQuest and not questVisible() then comm("Fishing", "StartQuest") end
				end)
			end
			if tickCount % 8 == 0 then
				pcall(function()
					if S.autoSpawn then comm("SetSpawnPoint") end
					if S.autoSpinHaki then comm("ColorsDealer", "1") end
					if S.autoRaceV2 and SEA == 2 then comm("Alchemist", "1"); comm("Alchemist", "2"); comm("Alchemist", "3") end
					if S.autoHop and os.clock() - lastAutoHop > S.hopDelay then
						lastAutoHop = os.clock(); serverHop(false)
					end
					if S.removeVFX then
						for _, d in ipairs(WS:GetDescendants()) do
							if d:IsA("ParticleEmitter") or d:IsA("Trail") then d.Enabled = false end
						end
					end
				end)
			end
		end
	end
end)

-- القارب والصيد والحركة الأساسية
task.spawn(function()
	local lastPress = 0
	while not STOP.stopped do
		task.wait(0.3)
		if alive() then
			pcall(function()
				local h = hum()
				if h then
					if S.walkSpeed ~= 16 and not getBoat() then h.WalkSpeed = S.walkSpeed end
					if S.jumpPower ~= 50 then h.UseJumpPower = true; h.JumpPower = S.jumpPower end
				end
				if S.pressF and not getBoat() and os.clock() - lastPress > 1.2 then
					lastPress = os.clock()
					local boatsFolder = WS:FindFirstChild("Boats")
					if findNearestByName({"boat", "pirate", "brigade", "miracle", "sleigh"}, 300, boatsFolder or WS) then
						pressKey(Enum.KeyCode.F)
					end
				end
				local boat = getBoat()
				if boat then
					if h and h.SeatPart and h.SeatPart:IsA("VehicleSeat") then h.SeatPart.MaxSpeed = S.shipSpeed end
					if S.shipNoclip then
						for _, p in ipairs(boat:GetDescendants()) do
							if p:IsA("BasePart") then p.CanCollide = false end
						end
					end
					if S.autoPressW and not UIS:GetFocusedTextBox() then
						if not Runtime.holdingW then
							Runtime.holdingW = true
							VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.W, false, game)
						end
					elseif Runtime.holdingW then
						Runtime.holdingW = false
						VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.W, false, game)
					end
					if S.autoSail then
						local sf = seaFolder()
						local sailedToBeast = false
						if sf then
							for _, m in ipairs(sf:GetChildren()) do
								local bp = m:FindFirstChildWhichIsA("BasePart", true)
								if bp then
									local bRoot = boat:FindFirstChild("HumanoidRootPart") or boat:FindFirstChildWhichIsA("BasePart", true)
									if bRoot then bRoot.CFrame = CFrame.new(bp.Position + Vector3.new(0, 30, 0)) end
									sailedToBeast = true
									break
								end
							end
						end
						if not sailedToBeast and S.seaZone ~= "" then
							local zoneNum = tonumber(S.seaZone:match("%d+")) or 1
							local bRoot = boat:FindFirstChild("HumanoidRootPart") or boat:FindFirstChildWhichIsA("BasePart", true)
							if bRoot then
								local targetZ = -18000 - (zoneNum * 3500)
								if bRoot.Position.Z > targetZ then
									bRoot.CFrame = bRoot.CFrame + Vector3.new(0, 0, -math.min(80, S.shipSpeed * 0.25))
								end
							end
						end
					end
				else
					if Runtime.holdingW then
						Runtime.holdingW = false
						VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.W, false, game)
					end
					if S.autoBuyBoat then
						comm("BuyBoat", "Miracle")
					end
				end
				if S.autoBuyRod and not getTool(S.fishRod) then
					comm("Fishing", "BuyRod", S.fishRod)
				end
				if S.autoFishing then
					equipTool(S.fishRod)
					comm("Fishing", "Cast", S.fishBait)
				end
				if S.autoCatch then comm("Fishing", "Catch") end
				if S.autoSellFish then comm("Fishing", "Sell") end
			end)
		end
	end
end)

-- ===================== الإسب (ESP مع حماية حد الـ 25 Highlight) =====================
local espTracked = {}
local lastChestScan, lastGiftScan, lastBerryScan, lastSecretScan = 0, 0, 0, 0
local chestCache, giftCache, berryCache, secretCache = {}, {}, {}, {}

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

local function countActiveHighlights()
	local n = 0
	for _, it in pairs(espTracked) do
		if it.hl and it.hl.Parent then n = n + 1 end
	end
	return n
end

local function espEnsure(part, text, color, noHighlight)
	local it = espTracked[part]
	if not it then
		local bb = Instance.new("BillboardGui")
		bb.Name = "BFL_ESP"
		bb.Size = UDim2.fromOffset(180, 30)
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
		lbl.TextStrokeTransparency = 0.25
		lbl.Parent = bb
		local hl = nil
		if not noHighlight and countActiveHighlights() < 25 then
			pcall(function()
				hl = Instance.new("Highlight")
				hl.Name = "BFL_ESPHL"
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
		end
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

	local function handle(inst, pos, name, color, noHighlight)
		local d = (pos - rp).Magnitude
		if d <= maxD then
			used[inst] = true
			espEnsure(inst, name .. " [" .. tostring(math.floor(d)) .. "]", color, noHighlight)
		end
	end

	if S.espFruits then
		for _, v in ipairs(WS:GetChildren()) do
			if (v:IsA("Tool") or v:IsA("Model")) and string.find(v.Name:lower(), "fruit", 1, true) then
				local h = v:FindFirstChild("Handle") or v:FindFirstChildWhichIsA("BasePart", true)
				if h then handle(h, h.Position, "🍇 " .. v.Name, Color3.fromRGB(255, 95, 220), false) end
			end
		end
	end

	if S.espPlayers then
		for _, p in ipairs(Players:GetPlayers()) do
			if p ~= lp and p.Character then
				local hrp = p.Character:FindFirstChild("HumanoidRootPart")
				local ph = p.Character:FindFirstChildOfClass("Humanoid")
				if hrp and ph and ph.Health > 0 then
					handle(hrp, hrp.Position, p.Name .. " (" .. math.floor(ph.Health) .. ")", Color3.fromRGB(90, 200, 255), false)
				end
			end
		end
	end

	if S.espEnemies or S.espBoss then
		local ef = enemyFolder()
		if ef then
			for _, m in ipairs(ef:GetChildren()) do
				local hrp = m:FindFirstChild("HumanoidRootPart")
				local mh = m:FindFirstChildOfClass("Humanoid")
				if hrp and mh and mh.Health > 0 then
					local isBoss = isBossModel(m)
					if (isBoss and S.espBoss) or (not isBoss and S.espEnemies) then
						local pct = mh.MaxHealth > 0 and math.floor(mh.Health / mh.MaxHealth * 100) or 100
						handle(hrp, hrp.Position, m.Name .. " (" .. pct .. "%)",
							isBoss and Color3.fromRGB(255, 85, 85) or Color3.fromRGB(255, 185, 65),
							not isBoss)
					end
				end
			end
		end
	end

	if S.espChest then
		if os.clock() - lastChestScan > 4 then
			lastChestScan = os.clock(); chestCache = {}
			local cm = WS:FindFirstChild("ChestModels")
			if cm then
				for _, d in ipairs(cm:GetDescendants()) do
					if d:IsA("BasePart") and d.Transparency < 1 then
						chestCache[#chestCache + 1] = d
					end
				end
			end
			local map = WS:FindFirstChild("Map")
			if map then
				for _, d in ipairs(map:GetDescendants()) do
					if d:IsA("BasePart") and d.Name:lower():find("chest", 1, true) and d.Transparency < 1 then
						chestCache[#chestCache + 1] = d
					end
				end
			end
		end
		for _, d in ipairs(chestCache) do
			if d.Parent and d.Transparency < 1 then
				handle(d, d.Position, "صندوق", Color3.fromRGB(255, 215, 80), true)
			end
		end
	end

	if S.espGifts then
		if os.clock() - lastGiftScan > 4 then
			lastGiftScan = os.clock(); giftCache = {}
			local map = WS:FindFirstChild("Map")
			if map then
				for _, d in ipairs(map:GetDescendants()) do
					if d:IsA("BasePart") and (d.Name:lower():find("gift", 1, true) or d.Name:lower():find("present", 1, true)) and d.Transparency < 1 then
						giftCache[#giftCache + 1] = d
					end
				end
			end
		end
		for _, d in ipairs(giftCache) do
			if d.Parent and d.Transparency < 1 then
				handle(d, d.Position, "🎁 هدية", Color3.fromRGB(255, 90, 120), true)
			end
		end
	end

	if S.espNpcs then
		local nf = WS:FindFirstChild("NPCs")
		if nf then
			for _, m in ipairs(nf:GetChildren()) do
				local hrp = m:FindFirstChild("HumanoidRootPart")
				if hrp then handle(hrp, hrp.Position, m.Name, Color3.fromRGB(120, 255, 140), true) end
			end
		end
	end

	if S.espFlowers then
		for _, v in ipairs(WS:GetChildren()) do
			if v:IsA("BasePart") and (v.Name == "Flower1" or v.Name == "Flower2") then
				handle(v, v.Position, v.Name == "Flower1" and "زهرة زرقاء" or "زهرة حمراء", Color3.fromRGB(100, 170, 255), false)
			end
		end
	end

	if S.espBerries then
		if os.clock() - lastBerryScan > 5 then
			lastBerryScan = os.clock(); berryCache = {}
			local map = WS:FindFirstChild("Map")
			if map then
				for _, d in ipairs(map:GetDescendants()) do
					if d:IsA("BasePart") and d.Name:lower():find("berry", 1, true) then
						berryCache[#berryCache + 1] = d
					end
				end
			end
		end
		for _, d in ipairs(berryCache) do
			if d.Parent then handle(d, d.Position, "توت", Color3.fromRGB(200, 110, 255), true) end
		end
	end

	if S.espIsland then
		local map = WS:FindFirstChild("Map")
		if map then
			for _, ch in ipairs(map:GetChildren()) do
				if ch:IsA("Model") or ch:IsA("BasePart") then
					local part = ch:IsA("BasePart") and ch or (ch:FindFirstChild("HumanoidRootPart") or ch:FindFirstChildWhichIsA("BasePart", true))
					if part then handle(part, part.Position, ch.Name, Color3.fromRGB(150, 220, 255), true) end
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
						if h then handle(h, h.Position, v.Name, Color3.fromRGB(180, 120, 255), false) end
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
			local part = mir:IsA("BasePart") and mir or mir:FindFirstChildWhichIsA("BasePart", true)
			if part then handle(part, part.Position, "جزيرة السراب", Color3.fromRGB(255, 120, 255), true) end
		end
	end

	if S.espGear then
		for _, v in ipairs(WS:GetChildren()) do
			if v:IsA("BasePart") and v.Name:lower():find("gear", 1, true) then
				handle(v, v.Position, "عتاد", Color3.fromRGB(90, 255, 200), false)
			end
		end
	end

	if S.espSea then
		local sf = seaFolder()
		if sf then
			for _, m in ipairs(sf:GetChildren()) do
				local part = m:FindFirstChild("HumanoidRootPart") or m:FindFirstChildWhichIsA("BasePart", true)
				if part then handle(part, part.Position, m.Name, Color3.fromRGB(80, 180, 255), false) end
			end
		end
	end

	if S.espDealer then
		local nf = WS:FindFirstChild("NPCs")
		if nf then
			for _, m in ipairs(nf:GetChildren()) do
				if m:IsA("Model") and (m.Name:lower():find("dealer", 1, true) or m.Name:lower():find("advanced", 1, true)) then
					local hrp = m:FindFirstChild("HumanoidRootPart")
					if hrp then handle(hrp, hrp.Position, m.Name, Color3.fromRGB(255, 200, 100), true) end
				end
			end
		end
	end

	if S.espSeaLairs then
		local map = WS:FindFirstChild("Map")
		if map then
			for _, ch in ipairs(map:GetChildren()) do
				local nl = ch.Name:lower()
				if nl:find("lair", 1, true) or nl:find("sea dungeon", 1, true) then
					local part = ch:IsA("BasePart") and ch or ch:FindFirstChildWhichIsA("BasePart", true)
					if part then handle(part, part.Position, "🌊 " .. ch.Name, Color3.fromRGB(0, 235, 255), false) end
				end
			end
		end
		for _, v in ipairs(WS:GetChildren()) do
			local nl = v.Name:lower()
			if nl:find("relic", 1, true) or nl:find("fruit shard", 1, true) then
				local p = v:IsA("BasePart") and v or v:FindFirstChildWhichIsA("BasePart", true)
				if p then handle(p, p.Position, "✨ " .. v.Name, Color3.fromRGB(255, 230, 90), false) end
			end
		end
	end

	if S.espSecrets then
		if os.clock() - lastSecretScan > 5 then
			lastSecretScan = os.clock(); secretCache = {}
			local nf = WS:FindFirstChild("NPCs")
			if nf then
				for _, m in ipairs(nf:GetChildren()) do
					local nl = m.Name:lower()
					if nl:find("rumor", 1, true) or nl:find("secret", 1, true) or nl:find("chef", 1, true) or nl:find("santa", 1, true) or nl:find("tree elf", 1, true) then
						local p = m:FindFirstChild("HumanoidRootPart") or m:FindFirstChildWhichIsA("BasePart", true)
						if p then secretCache[#secretCache + 1] = {part = p, name = "🔍 " .. m.Name} end
					end
				end
			end
		end
		for _, item in ipairs(secretCache) do
			if item.part and item.part.Parent then
				handle(item.part, item.part.Position, item.name, Color3.fromRGB(160, 255, 190), true)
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
		local any = S.espPlayers or S.espEnemies or S.espBoss or S.espFruits or S.espChest or S.espGifts or S.espSeaLairs or S.espSecrets or S.espNpcs or S.espFlowers or S.espBerries or S.espIsland or S.espSword or S.espMirage or S.espGear or S.espSea or S.espDealer
		if any and alive() then
			pcall(espTick)
		elseif not any and next(espTracked) ~= nil then
			local keys = {}
			for key in pairs(espTracked) do keys[#keys + 1] = key end
			for _, k in ipairs(keys) do espDestroy(k) end
		end
	end
end)

-- ===================== الحركة الإضافية والطيران والمشي على الماء =====================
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

connect(RunService.RenderStepped, function()
	if S.fly and alive() then
		local r = root()
		if not r then return end
		if not Runtime.flyBV or Runtime.flyBV.Parent ~= r then
			stopFly()
			pcall(function()
				local bv = Instance.new("BodyVelocity")
				bv.Name = "BFLFly"; bv.MaxForce = Vector3.new(1e5, 1e5, 1e5); bv.Velocity = Vector3.zero; bv.Parent = r
				Runtime.flyBV = bv
				local bg = Instance.new("BodyGyro")
				bg.Name = "BFLFlyG"; bg.MaxTorque = Vector3.new(1e5, 1e5, 1e5); bg.P = 1e4; bg.Parent = r
				Runtime.flyBG = bg
			end)
		end
		if Runtime.flyBV and Runtime.flyBG then
			local cam, h = WS.CurrentCamera, hum()
			local dir = h and (h.MoveDirection * S.flySpeed) or Vector3.zero
			if not UIS:GetFocusedTextBox() then
				if UIS:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0, S.flySpeed, 0) end
				if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then dir = dir - Vector3.new(0, S.flySpeed, 0) end
			end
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

-- ===================== تحديث الواجهة وحالة العالم =====================
local lastWeaponScan, lastWorldScan = 0, 0
local worldFlags = {mir = false, kit = false, xmas = false, lair = false}
local function statusTick()
	local lv = lvl()
	local exp, beli, frag = "?", 0, 0
	pcall(function()
		exp = tostring(lp.Data.Exp.Value)
		beli = lp.Data.Money.Value
		frag = lp.Data.Fragments and lp.Data.Fragments.Value or 0
	end)
	UIx.status.Text = string.format("🎯 المستوى: %d/3000  |  💰 %s  |  🔮 %s  |  ✨ %s", lv, tostring(beli), tostring(frag), exp)
	UIx.worldStatus.Text = string.format("🌊 البحر: %d  |  👥 اللاعبين: %d  |  ⚙️ %s", SEA, #Players:GetPlayers(), Runtime.currentTask)
	if whiteStatusLbl then
		whiteStatusLbl.Text = string.format("AFK • Lv.%d/3000 | Beli: %s | Frags: %s | %s", lv, tostring(beli), tostring(frag), Runtime.currentTask)
	end

	local f, _ = findNearestFruit()
	if os.clock() - lastWorldScan > 4 then
		lastWorldScan = os.clock()
		local map = WS:FindFirstChild("Map")
		worldFlags.mir = map and map:FindFirstChild("MysticIsland") ~= nil or false
		worldFlags.kit = map and map:FindFirstChild("KitsuneIsland") ~= nil or false
		worldFlags.xmas = map and (map:FindFirstChild("North Pole") ~= nil or map:FindFirstChild("Christmas Island") ~= nil) or false
		worldFlags.lair = false
		if map then
			for _, ch in ipairs(map:GetChildren()) do
				local nl = ch.Name:lower()
				if nl:find("lair", 1, true) or nl:find("sea dungeon", 1, true) then
					worldFlags.lair = true
					break
				end
			end
		end
	end
	UIx.liveEvents.Text = string.format(
		"🍇 فاكهة: %s | 🌙 Mirage: %s | 🦊 Kitsune: %s | 🎄 Xmas: %s | 🌊 Lair: %s",
		f and f.Name or "لا",
		worldFlags.mir and "✅" or "❌",
		worldFlags.kit and "✅" or "❌",
		worldFlags.xmas and "✅" or "❌",
		worldFlags.lair and "✅" or "❌"
	)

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
				local list, seen = {"auto"}, {auto = true}
				local function scanTools(container)
					if not container then return end
					for _, t in ipairs(container:GetChildren()) do
						if t:IsA("Tool") and not seen[t.Name] then
							seen[t.Name] = true
							list[#list + 1] = t.Name
						end
					end
				end
				scanTools(char())
				scanTools(backpack())
				UIx.weaponDrop.setOptions(list)
			end)
		end
	end
end)

-- تحميل الإعدادات المحفوظة تلقائياً عند التشغيل وحفظها دورياً
if type(readfile) == "function" and type(isfile) == "function" and isfile("BFLegend_Config_v8.json") then
	pcall(function()
		local data = HttpService:JSONDecode(readfile("BFLegend_Config_v8.json"))
		if type(data) == "table" and data.autoSaveCfg ~= false then
			for k, v in pairs(data) do
				if S[k] ~= nil and type(S[k]) == type(v) then S[k] = v end
			end
			UI.refreshAll()
			UI.fitScreen()
			applyWhiteScreen(S.whiteScreen)
			local h = hum()
			if h then
				if not getBoat() then h.WalkSpeed = S.walkSpeed end
				h.UseJumpPower = true; h.JumpPower = S.jumpPower
			end
		end
	end)
end

task.spawn(function()
	local lastSaved = ""
	while not STOP.stopped do
		task.wait(4)
		if S.autoSaveCfg and type(writefile) == "function" then
			pcall(function()
				local enc = HttpService:JSONEncode(S)
				if enc ~= lastSaved then
					lastSaved = enc
					writefile("BFLegend_Config_v8.json", enc)
				end
			end)
		end
	end
end)

toast("Blox Fruits Legend Ultra 8.0", "تم التحميل ✅ موجة وقفل الهدف + ضرب جميع البوتات + سرعة مثالية")
