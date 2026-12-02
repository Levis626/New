local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TeleportService = game:GetService("TeleportService")
local MarketplaceService = game:GetService("MarketplaceService")
local VirtualUser = game:GetService("VirtualUser")
local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local Stats = game:GetService("Stats")
local Workspace = workspace

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local Config = {
	Version = "1.0.0",
	WindowSize = UDim2.new(0, 540, 0, 340),
	BgColor = Color3.fromRGB(14, 15, 18),
	SidebarColor = Color3.fromRGB(20, 22, 26),
	ContainerColor = Color3.fromRGB(28, 30, 36),
	ContainerActive = Color3.fromRGB(44, 48, 58),
	Accent = Color3.fromRGB(255, 255, 255),
	RedGlow = Color3.fromRGB(235, 65, 75),
	GoldPremium = Color3.fromRGB(255, 196, 64),
	RiskYellow = Color3.fromRGB(255, 210, 74),
	TextPrimary = Color3.fromRGB(242, 246, 255),
	TextSecondary = Color3.fromRGB(145, 152, 165),
	CloseRed = Color3.fromRGB(255, 75, 75),
	DeveloperUserId = 11298109458,
	DeveloperProfileUrl = "https://www.roblox.com/users/11298109458/profile",
	DiscordInviteUrl = "https://discord.gg/R5awAM2YFb"
}

local CARD_W, CARD_H = 176, 58

-- Language state (chosen on the language screen before the hub loads).
local CurrentLang = "en"
local LanguageOptions = {
	{code = "en", label = "English", badge = "EN"},
	{code = "tr", label = "Türkçe", badge = "TR"},
	{code = "ar", label = "العربية", badge = "AR"},
}

-- Tab names stay fixed in English. Feature labels and Dashboard text use this table.
local Strings = {
	chooseLang = {en = "Please choose your language", tr = "Lütfen dilinizi seçin", ar = "يرجى اختيار لغتك"},
	continueBtn = {en = "Continue", tr = "Devam Et", ar = "متابعة"},
	announcement = {en = "ANNOUNCEMENT", tr = "DUYURU", ar = "إعلان"},
	welcome = {en = "Welcome to Rivals Hub %s. Configure your visual experience below.", tr = "Rivals Hub %s sürümüne hoş geldin. Görsel ayarlarını aşağıdan yapılandır.", ar = "مرحباً بك في Rivals Hub %s. اضبط تجربتك البصرية من الأسفل."},
	scriptVersion = {en = "SCRIPT VERSION  •  %s", tr = "SCRIPT SÜRÜMÜ  •  %s", ar = "إصدار السكربت  •  %s"},
	releaseDesc = {en = "Release %s: Premium ESP cards, color swatches, language select and extra settings.", tr = "Sürüm %s: Premium ESP kartları, renk seçimi, dil seçimi ve ek ayarlar.", ar = "الإصدار %s: بطاقات ESP مميزة، اختيار الألوان، اختيار اللغة وإعدادات إضافية."},
	game = {en = "GAME", tr = "OYUN", ar = "اللعبة"},
	executor = {en = "EXECUTOR", tr = "EXECUTOR", ar = "المنفذ"},
	detecting = {en = "Detecting...", tr = "Algılanıyor...", ar = "جارٍ الكشف..."},
	matchTeam = {en = "Match / Team", tr = "Maç / Takım", ar = "المباراة / الفريق"},
	lobby = {en = "Lobby / None", tr = "Lobi / Yok", ar = "الردهة / لا يوجد"},
	rejoin = {en = "Rejoin", tr = "Yeniden Gir", ar = "إعادة الانضمام"},
	joining = {en = "Joining...", tr = "Katılıyor...", ar = "جارٍ الانضمام..."},
	copyJob = {en = "Copy JobId", tr = "JobId Kopyala", ar = "نسخ JobId"},
	copied = {en = "Copied", tr = "Kopyalandı", ar = "تم النسخ"},
	copiedBang = {en = "Copied!", tr = "Kopyalandı!", ar = "تم النسخ!"},
	playersMatch = {en = "Players / Match", tr = "Oyuncular / Maç", ar = "اللاعبون / المباراة"},
	friendsServer = {en = "Friends in Server", tr = "Sunucudaki Arkadaşlar", ar = "الأصدقاء في الخادم"},
	pingFps = {en = "Ping / FPS", tr = "Ping / FPS", ar = "Ping / FPS"},
	serverSession = {en = "Server / Session", tr = "Sunucu / Oturum", ar = "الخادم / الجلسة"},
	community = {en = "Community Server  •  Discord", tr = "Topluluk Sunucusu  •  Discord", ar = "خادم المجتمع  •  Discord"},
	copyInvite = {en = "Copy Invite", tr = "Davet Kopyala", ar = "نسخ الدعوة"},
	socialTitle = {en = "OUR SOCIAL MEDIA ACCOUNTS", tr = "SOSYAL MEDYA HESAPLARIMIZ", ar = "حساباتنا على مواقع التواصل"},
	linkSoon = {en = "Link not added yet", tr = "Bağlantı henüz eklenmedi", ar = "لم تتم إضافة الرابط بعد"},
	soon = {en = "SOON", tr = "YAKINDA", ar = "قريباً"},
	developer = {en = "DEVELOPER", tr = "GELİŞTİRİCİ", ar = "المطور"},
	loading = {en = "Loading...", tr = "Yükleniyor...", ar = "جارٍ التحميل..."},
	copyProfile = {en = "Copy Profile", tr = "Profil Kopyala", ar = "نسخ الملف"},
	followDev = {en = "Follow the developer to show your support.", tr = "Destek olmak için geliştiriciyi takip et.", ar = "تابع المطور لدعم المشروع."},
	resetScript = {en = "Reset Script (Double Click)", tr = "Scripti Sıfırla (Çift Tık)", ar = "إعادة تعيين السكربت (نقرتان)"},
	resetAgain = {en = "Click Again to Reset", tr = "Sıfırlamak için tekrar tıkla", ar = "انقر مرة أخرى للإعادة"},
	stage1 = {en = "STAGE 1/4  •  GAME CHECK", tr = "AŞAMA 1/4  •  OYUN KONTROLÜ", ar = "المرحلة 1/4  •  فحص اللعبة"},
	sub1 = {en = "Verifying game and place data...", tr = "Oyun ve harita verileri doğrulanıyor...", ar = "جارٍ التحقق من بيانات اللعبة..."},
	stage2 = {en = "STAGE 2/4  •  LOADING DATA", tr = "AŞAMA 2/4  •  VERİ YÜKLENİYOR", ar = "المرحلة 2/4  •  تحميل البيانات"},
	sub2 = {en = "Loading hub data and visual modules...", tr = "Hub verileri ve görsel modüller yükleniyor...", ar = "جارٍ تحميل بيانات المركز والوحدات..."},
	stage3 = {en = "STAGE 3/4  •  EXECUTOR CHECK", tr = "AŞAMA 3/4  •  EXECUTOR KONTROLÜ", ar = "المرحلة 3/4  •  فحص المنفذ"},
	sub3 = {en = "Detecting executor & environment...", tr = "Executor ve ortam algılanıyor...", ar = "جارٍ الكشف عن المنفذ والبيئة..."},
	stage4 = {en = "STAGE 4/4  •  READY", tr = "AŞAMA 4/4  •  HAZIR", ar = "المرحلة 4/4  •  جاهز"},
	sub4 = {en = "Data loaded! Opening Rivals Hub...", tr = "Veriler yüklendi! Rivals Hub açılıyor...", ar = "تم تحميل البيانات! جارٍ فتح Rivals Hub..."},
	player = {en = "Player", tr = "Oyuncu", ar = "اللاعب"},
	infStamina = {en = "Infinite Stamina", tr = "Sonsuz Stamina", ar = "ستامينا لا نهائية"},
	noclip = {en = "Noclip [RISK]", tr = "Noclip [RISK]", ar = "اختراق الجدران [RISK]"},
	legitSpeed = {en = "Legit Speed (+2 Max)", tr = "Legit Hız (+2 Maks)", ar = "سرعة شرعية (+2 حد أقصى)"},
	speedInfo = {en = "Adds up to 2 studs to the current in-game walk speed.", tr = "Oyundaki mevcut yürüme hızına en fazla 2 stud ekler.", ar = "يضيف حتى 2 ستود إلى سرعة المشي الحالية."},
	visualPreview = {en = "Visual Preview", tr = "Görsel Önizleme", ar = "معاينة مرئية"},
	cardOptions = {en = "Card Options", tr = "Kart Ayarları", ar = "خيارات البطاقة"},
	showProfile = {en = "Show Profile Picture", tr = "Profil Resmini Göster", ar = "إظهار صورة الملف"},
	showHealth = {en = "Show Health Bar & HP", tr = "Can Barını & HP'yi Göster", ar = "إظهار شريط الصحة و HP"},
	showDistance = {en = "Show Distance", tr = "Mesafeyi Göster", ar = "إظهار المسافة"},
	showCard = {en = "Show Player Card", tr = "Oyuncu Kartını Göster", ar = "إظهار بطاقة اللاعب"},
	cardSize = {en = "Card Size", tr = "Kart Boyutu", ar = "حجم البطاقة"},
	cardGap = {en = "Card Gap", tr = "Kart Boşluğu", ar = "المسافة فوق الرأس"},
	killerColor = {en = "Killer Color", tr = "Katil Rengi", ar = "لون القاتل"},
	playerColor = {en = "Player Color", tr = "Oyuncu Rengi", ar = "لون اللاعب"},
	espControls = {en = "ESP Controls", tr = "ESP Kontrolleri", ar = "أدوات ESP"},
	killerEsp = {en = "Killer ESP", tr = "Katil ESP", ar = "ESP للقاتل"},
	playerEsp = {en = "Player ESP", tr = "Oyuncu ESP", ar = "ESP للاعبين"},
	generatorAlert = {en = "Generator Alert", tr = "Jeneratör Uyarısı", ar = "تنبيه المولد"},
	killerTag = {en = "KILLER", tr = "KATİL", ar = "القاتل"},
	playerTag = {en = "PLAYER", tr = "OYUNCU", ar = "لاعب"},
	interface = {en = "Interface", tr = "Arayüz", ar = "الواجهة"},
	uiScale = {en = "UI Scale", tr = "Arayüz Ölçeği", ar = "حجم الواجهة"},
	resetUiScale = {en = "Reset UI Scale", tr = "Ölçeği Sıfırla", ar = "إعادة ضبط الحجم"},
	startup = {en = "Startup", tr = "Başlangıç", ar = "البدء"},
	autoExec = {en = "Auto Execute Preference", tr = "Otomatik Çalıştırma Tercihi", ar = "تفضيل التشغيل التلقائي"},
	autoInfo = {en = "Auto-start requires your executor's AutoExec folder and a hosted script URL. This toggle stores your preference only.", tr = "Otomatik başlatma, executor'ın AutoExec klasörünü ve barındırılan bir script URL'sini gerektirir. Bu anahtar yalnızca tercihi saklar.", ar = "يتطلب التشغيل التلقائي مجلد AutoExec في المنفذ ورابط سكربت مستضاف. يحفظ هذا الخيار التفضيل فقط."},
	extras = {en = "Extras", tr = "Ekstralar", ar = "إضافات"},
	antiAfk = {en = "Anti-AFK", tr = "Anti-AFK", ar = "مكافحة الخمول"},
	toggleKey = {en = "Hide UI with RightShift", tr = "RightShift ile Arayüzü Gizle", ar = "إخفاء الواجهة بـ RightShift"},
	fpsWatermark = {en = "FPS Watermark", tr = "FPS Göstergesi", ar = "مؤشر FPS"},
	configMgr = {en = "Config Manager", tr = "Config Yöneticisi", ar = "مدير الإعدادات"},
	enterName = {en = "Enter config name", tr = "Config adı gir", ar = "أدخل اسم الإعداد"},
	saveConfig = {en = "Save Config", tr = "Config Kaydet", ar = "حفظ الإعداد"},
	loadConfig = {en = "Load Config", tr = "Config Yükle", ar = "تحميل الإعداد"},
	deleteConfig = {en = "Delete Config", tr = "Config Sil", ar = "حذف الإعداد"},
	refreshList = {en = "Refresh Config List", tr = "Config Listesini Yenile", ar = "تحديث قائمة الإعدادات"},
	premium = {en = "PREMIUM", tr = "PREMIUM", ar = "PREMIUM"},
}

local function T(key, ...)
	local entry = Strings[key]
	local text = entry and (entry[CurrentLang] or entry.en) or tostring(key)
	if select("#", ...) > 0 then
		return string.format(text, ...)
	end
	return text
end

-- Arabic labels align to the right; everything else keeps its default side.
local function TextAlign(leftByDefault)
	if CurrentLang == "ar" then return Enum.TextXAlignment.Right end
	return leftByDefault and Enum.TextXAlignment.Left or Enum.TextXAlignment.Right
end

-- Shared palette used by Killer and Player color swatches.
local ColorPalette = {
	{name = "Red", color = Color3.fromRGB(245, 55, 65)},
	{name = "Orange", color = Color3.fromRGB(255, 145, 55)},
	{name = "Gold", color = Color3.fromRGB(255, 200, 70)},
	{name = "Green", color = Color3.fromRGB(80, 220, 125)},
	{name = "Cyan", color = Color3.fromRGB(60, 220, 235)},
	{name = "Blue", color = Color3.fromRGB(70, 145, 255)},
	{name = "Purple", color = Color3.fromRGB(175, 105, 255)},
	{name = "Pink", color = Color3.fromRGB(255, 105, 170)},
}

local function makeRound(parent, radius)
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, radius or 8)
	corner.Parent = parent
	return corner
end

-- Connections that must be dropped when the hub is rebuilt or closed.
local GlobalConns = {}
local function trackConn(conn)
	table.insert(GlobalConns, conn)
	return conn
end

local AntiAfkConn = nil
local function setAntiAfk(enabled)
	if AntiAfkConn then
		AntiAfkConn:Disconnect()
		AntiAfkConn = nil
	end
	if enabled then
		AntiAfkConn = LocalPlayer.Idled:Connect(function()
			pcall(function()
				VirtualUser:CaptureController()
				VirtualUser:ClickButton2(Vector2.new())
			end)
		end)
	end
end

local PreviousCleanup = nil
local BuildRivalsHub -- forward declaration, defined below

local function DetectExecutor()
	local name, ver = "Unknown Executor", ""
	if type(identifyexecutor) == "function" then
		local ok, n, v = pcall(identifyexecutor)
		if ok and n and tostring(n) ~= "" then
			name = tostring(n)
			if v and tostring(v) ~= "" then ver = tostring(v) end
		end
	elseif type(getexecutorname) == "function" then
		local ok, n, v = pcall(getexecutorname)
		if ok and n and tostring(n) ~= "" then
			name = tostring(n)
			if v and tostring(v) ~= "" then ver = tostring(v) end
		end
	end
	if ver ~= "" then
		return name .. " (" .. ver .. ")"
	end
	return name
end

local function FetchGameInfo()
	local info = {
		Name = "Roblox Experience",
		Thumbnail = "rbxthumb://type=GameIcon&id=" .. tostring(game.GameId) .. "&w=256&h=256"
	}
	pcall(function()
		local productInfo = MarketplaceService:GetProductInfoAsync(game.PlaceId, Enum.InfoType.Asset)
		if productInfo and productInfo.Name and tostring(productInfo.Name) ~= "" then
			info.Name = tostring(productInfo.Name)
		end
	end)
	if info.Name == "Roblox Experience" then
		pcall(function()
			local productInfo = MarketplaceService:GetProductInfo(game.PlaceId)
			if productInfo and productInfo.Name and tostring(productInfo.Name) ~= "" then
				info.Name = tostring(productInfo.Name)
			end
		end)
	end
	return info
end

local function MakeDraggable(obj)
	local dragging, dragStart, startPos
	obj.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = obj.Position
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local delta = input.Position - dragStart
			obj.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
		end
	end)
	obj.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end)
end

local function ApplyRedWhiteGradient(guiObject, speed)
	local grad = Instance.new("UIGradient")
	grad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(235, 65, 75)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 105, 115))
	})
	grad.Parent = guiObject

	local angle = 0
	RunService.RenderStepped:Connect(function(dt)
		if not grad.Parent then return end
		angle = (angle + dt * (speed or 45)) % 360
		grad.Rotation = angle
	end)
	return grad
end

local function ApplyGoldGradient(guiObject)
	local grad = Instance.new("UIGradient")
	grad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 226, 130)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 180, 40)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 220, 110))
	})
	grad.Rotation = 35
	grad.Parent = guiObject
	return grad
end

local function CreateDrawnMegaphoneIcon(parent, pos, zIndex)
	local icon = Instance.new("Frame", parent)
	icon.Name = "DrawnMegaphone"
	icon.Size = UDim2.fromOffset(18, 14)
	icon.Position = pos
	icon.BackgroundTransparency = 1
	icon.ZIndex = zIndex or 6

	local handle = Instance.new("Frame", icon)
	handle.Size = UDim2.fromOffset(3, 6)
	handle.Position = UDim2.fromOffset(4, 7)
	handle.Rotation = -18
	handle.BackgroundColor3 = Config.TextPrimary
	handle.BorderSizePixel = 0
	handle.ZIndex = zIndex or 6
	Instance.new("UICorner", handle).CornerRadius = UDim.new(1, 0)

	local body = Instance.new("Frame", icon)
	body.Size = UDim2.fromOffset(6, 6)
	body.Position = UDim2.fromOffset(2, 4)
	body.BackgroundColor3 = Config.TextPrimary
	body.BorderSizePixel = 0
	body.ZIndex = zIndex or 6
	Instance.new("UICorner", body).CornerRadius = UDim.new(0, 2)

	local horn = Instance.new("Frame", icon)
	horn.Size = UDim2.fromOffset(5, 10)
	horn.Position = UDim2.fromOffset(7, 2)
	horn.BackgroundColor3 = Config.RedGlow
	horn.BorderSizePixel = 0
	horn.ZIndex = zIndex or 6
	Instance.new("UICorner", horn).CornerRadius = UDim.new(0, 2)

	local wave1 = Instance.new("Frame", icon)
	wave1.Size = UDim2.fromOffset(2, 6)
	wave1.Position = UDim2.fromOffset(14, 4)
	wave1.BackgroundColor3 = Config.TextPrimary
	wave1.BorderSizePixel = 0
	wave1.ZIndex = zIndex or 6
	Instance.new("UICorner", wave1).CornerRadius = UDim.new(1, 0)

	local wave2 = Instance.new("Frame", icon)
	wave2.Size = UDim2.fromOffset(2, 10)
	wave2.Position = UDim2.fromOffset(17, 2)
	wave2.BackgroundColor3 = Config.RedGlow
	wave2.BorderSizePixel = 0
	wave2.ZIndex = zIndex or 6
	Instance.new("UICorner", wave2).CornerRadius = UDim.new(1, 0)

	return icon
end

local function CreateDrawnDiscordIcon(parent, pos, zIndex)
	local icon = Instance.new("Frame", parent)
	icon.Name = "DrawnDiscordIcon"
	icon.Size = UDim2.fromOffset(20, 16)
	icon.Position = pos
	icon.BackgroundColor3 = Config.RedGlow
	icon.BorderSizePixel = 0
	icon.ZIndex = zIndex or 6
	Instance.new("UICorner", icon).CornerRadius = UDim.new(0, 6)

	local innerShell = Instance.new("Frame", icon)
	innerShell.Size = UDim2.new(1, -2, 1, -2)
	innerShell.Position = UDim2.fromOffset(1, 1)
	innerShell.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
	innerShell.BorderSizePixel = 0
	innerShell.ZIndex = (zIndex or 6) + 1
	Instance.new("UICorner", innerShell).CornerRadius = UDim.new(0, 5)

	local leftEye = Instance.new("Frame", innerShell)
	leftEye.Size = UDim2.fromOffset(4, 4)
	leftEye.Position = UDim2.fromOffset(4, 5)
	leftEye.BackgroundColor3 = Config.TextPrimary
	leftEye.BorderSizePixel = 0
	leftEye.ZIndex = (zIndex or 6) + 2
	Instance.new("UICorner", leftEye).CornerRadius = UDim.new(1, 0)

	local rightEye = Instance.new("Frame", innerShell)
	rightEye.Size = UDim2.fromOffset(4, 4)
	rightEye.Position = UDim2.fromOffset(10, 5)
	rightEye.BackgroundColor3 = Config.TextPrimary
	rightEye.BorderSizePixel = 0
	rightEye.ZIndex = (zIndex or 6) + 2
	Instance.new("UICorner", rightEye).CornerRadius = UDim.new(1, 0)

	local footLeft = Instance.new("Frame", icon)
	footLeft.Size = UDim2.fromOffset(4, 2)
	footLeft.Position = UDim2.fromOffset(3, 15)
	footLeft.Rotation = -12
	footLeft.BackgroundColor3 = Config.RedGlow
	footLeft.BorderSizePixel = 0
	footLeft.ZIndex = (zIndex or 6) + 1
	Instance.new("UICorner", footLeft).CornerRadius = UDim.new(1, 0)

	local footRight = Instance.new("Frame", icon)
	footRight.Size = UDim2.fromOffset(4, 2)
	footRight.Position = UDim2.fromOffset(13, 15)
	footRight.Rotation = 12
	footRight.BackgroundColor3 = Config.RedGlow
	footRight.BorderSizePixel = 0
	footRight.ZIndex = (zIndex or 6) + 1
	Instance.new("UICorner", footRight).CornerRadius = UDim.new(1, 0)

	return icon
end

local function CreateDrawnTikTokIcon(parent, pos, zIndex)
	local z = zIndex or 6
	local icon = Instance.new("Frame", parent)
	icon.Name = "DrawnTikTokIcon"
	icon.Size = UDim2.fromOffset(18, 18)
	icon.Position = pos
	icon.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
	icon.BorderSizePixel = 0
	icon.ZIndex = z
	Instance.new("UICorner", icon).CornerRadius = UDim.new(0, 5)

	local stroke = Instance.new("UIStroke", icon)
	stroke.Thickness = 1
	stroke.Transparency = 0.45
	ApplyRedWhiteGradient(stroke, 70)

	local stem = Instance.new("Frame", icon)
	stem.Size = UDim2.fromOffset(2.5, 9)
	stem.Position = UDim2.fromOffset(9, 4)
	stem.BackgroundColor3 = Config.TextPrimary
	stem.BorderSizePixel = 0
	stem.ZIndex = z + 2
	Instance.new("UICorner", stem).CornerRadius = UDim.new(1, 0)

	local topCurve = Instance.new("Frame", icon)
	topCurve.Size = UDim2.fromOffset(5, 2.5)
	topCurve.Position = UDim2.fromOffset(10, 4)
	topCurve.Rotation = 18
	topCurve.BackgroundColor3 = Config.RedGlow
	topCurve.BorderSizePixel = 0
	topCurve.ZIndex = z + 2
	Instance.new("UICorner", topCurve).CornerRadius = UDim.new(1, 0)

	local noteHead = Instance.new("Frame", icon)
	noteHead.Size = UDim2.fromOffset(6, 6)
	noteHead.Position = UDim2.fromOffset(5, 10)
	noteHead.BackgroundColor3 = Config.TextPrimary
	noteHead.BorderSizePixel = 0
	noteHead.ZIndex = z + 2
	Instance.new("UICorner", noteHead).CornerRadius = UDim.new(1, 0)

	return icon
end

local function CreateDrawnYouTubeIcon(parent, pos, zIndex)
	local z = zIndex or 6
	local icon = Instance.new("Frame", parent)
	icon.Name = "DrawnYouTubeIcon"
	icon.Size = UDim2.fromOffset(20, 15)
	icon.Position = pos
	icon.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
	icon.BorderSizePixel = 0
	icon.ZIndex = z
	Instance.new("UICorner", icon).CornerRadius = UDim.new(0, 4)

	local stroke = Instance.new("UIStroke", icon)
	stroke.Thickness = 1
	stroke.Transparency = 0.4
	ApplyRedWhiteGradient(stroke, 70)

	local playBase = Instance.new("Frame", icon)
	playBase.Size = UDim2.fromOffset(3, 7)
	playBase.Position = UDim2.fromOffset(8, 4)
	playBase.BackgroundColor3 = Config.RedGlow
	playBase.BorderSizePixel = 0
	playBase.ZIndex = z + 2
	Instance.new("UICorner", playBase).CornerRadius = UDim.new(1, 0)

	local playTip = Instance.new("Frame", icon)
	playTip.Size = UDim2.fromOffset(5, 4)
	playTip.Position = UDim2.fromOffset(9.5, 5.5)
	playTip.BackgroundColor3 = Config.TextPrimary
	playTip.BorderSizePixel = 0
	playTip.ZIndex = z + 2
	Instance.new("UICorner", playTip).CornerRadius = UDim.new(0, 2)

	return icon
end

function BuildRivalsHub()
	-- Drop everything the previous build started so a reset never double-runs.
	if PreviousCleanup then pcall(PreviousCleanup) end
	PreviousCleanup = nil
	for _, c in ipairs(GlobalConns) do c:Disconnect() end
	table.clear(GlobalConns)
	setAntiAfk(false)

	for _, guiName in ipairs({ "RivalsHubUI", "InfStaminaUI", "BLR_BallHitbox" }) do
		local existing = PlayerGui:FindFirstChild(guiName)
		if existing then
			existing:Destroy()
		end
	end

	local hubReady = false
	local SettingsState = {AntiAFK = false, HideKey = true, FPS = false}

	local MainGui = Instance.new("ScreenGui")
	MainGui.Name = "RivalsHubUI"
	MainGui.ResetOnSpawn = false
	MainGui.IgnoreGuiInset = true
	MainGui.DisplayOrder = 100
	MainGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	MainGui.Parent = PlayerGui

	local FpsWatermark = Instance.new("TextLabel", MainGui)
	FpsWatermark.Name = "FpsWatermark"
	FpsWatermark.Size = UDim2.fromOffset(170, 18)
	FpsWatermark.Position = UDim2.fromOffset(10, 10)
	FpsWatermark.BackgroundColor3 = Config.SidebarColor
	FpsWatermark.BackgroundTransparency = 0.25
	FpsWatermark.Text = "FPS --"
	FpsWatermark.TextColor3 = Config.TextPrimary
	FpsWatermark.Font = Enum.Font.GothamBold
	FpsWatermark.TextSize = 10
	FpsWatermark.Visible = false
	FpsWatermark.ZIndex = 50
	makeRound(FpsWatermark, 5)

	local TopPill = Instance.new("TextButton", MainGui)
	TopPill.Name = "TopPill"
	TopPill.Size = UDim2.new(0, 156, 0, 32)
	TopPill.Position = UDim2.new(0.5, 0, 0, 10)
	TopPill.AnchorPoint = Vector2.new(0.5, 0)
	TopPill.BackgroundColor3 = Config.SidebarColor
	TopPill.BackgroundTransparency = 0.08
	TopPill.Text = "Rivals Hub"
	TopPill.TextColor3 = Config.TextPrimary
	TopPill.Font = Enum.Font.GothamBold
	TopPill.TextSize = 13
	TopPill.Visible = false
	Instance.new("UICorner", TopPill).CornerRadius = UDim.new(0, 8)
	ApplyRedWhiteGradient(TopPill, 55)

	local PillStroke = Instance.new("UIStroke", TopPill)
	PillStroke.Thickness = 1.4
	PillStroke.Transparency = 0.25
	ApplyRedWhiteGradient(PillStroke, 70)

	local MainFrame = Instance.new("Frame", MainGui)
	MainFrame.Name = "MainFrame"
	MainFrame.Size = Config.WindowSize
	MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
	MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
	MainFrame.BackgroundColor3 = Config.BgColor
	MainFrame.BackgroundTransparency = 0.06
	MainFrame.BorderSizePixel = 0
	MainFrame.ClipsDescendants = true
	MainFrame.Visible = false
	Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)

	local MainScale = Instance.new("UIScale", MainFrame)
	MainScale.Scale = 1.0

	local MainStroke = Instance.new("UIStroke", MainFrame)
	MainStroke.Thickness = 1.6
	MainStroke.Transparency = 0.2
	ApplyRedWhiteGradient(MainStroke, 40)

	local SparkleHolder = Instance.new("Frame", MainFrame)
	SparkleHolder.Name = "FallingDots"
	SparkleHolder.Size = UDim2.new(1, 0, 1, 0)
	SparkleHolder.BackgroundTransparency = 1
	SparkleHolder.BorderSizePixel = 0
	SparkleHolder.ZIndex = 1
	SparkleHolder.ClipsDescendants = true

	local rng = Random.new()
	for i = 1, 24 do
		local dot = Instance.new("Frame", SparkleHolder)
		local size = rng:NextInteger(2, 4)
		dot.Size = UDim2.fromOffset(size, size)
		dot.Position = UDim2.new(rng:NextNumber(0.03, 0.97), 0, rng:NextNumber(0, 1), 0)
		dot.BackgroundColor3 = (i % 2 == 0) and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(255, 105, 115)
		dot.BackgroundTransparency = rng:NextNumber(0.55, 0.82)
		dot.BorderSizePixel = 0
		dot.ZIndex = 1
		Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

		local speed = rng:NextNumber(14, 28)
		local driftX = rng:NextNumber(-8, 8)
		task.spawn(function()
			while dot.Parent and MainGui.Parent do
				local startX = dot.Position.X.Scale
				local startY = dot.Position.Y.Scale
				if startY >= 1.03 then
					startX = rng:NextNumber(0.03, 0.97)
					startY = -0.03
					dot.Position = UDim2.new(startX, 0, startY, 0)
					dot.BackgroundTransparency = rng:NextNumber(0.55, 0.82)
				end
				local dt = RunService.RenderStepped:Wait()
				if dot.Parent then
					local nextY = startY + (speed * 0.015) * dt
					local nextXOffset = math.sin(os.clock() * 1.5 + i) * (driftX * 0.15)
					dot.Position = UDim2.new(startX, nextXOffset, nextY, 0)
				end
			end
		end)
	end

	local TopBar = Instance.new("Frame", MainFrame)
	TopBar.Size = UDim2.new(1, 0, 0, 36)
	TopBar.BackgroundTransparency = 1
	TopBar.ZIndex = 3

	local Title = Instance.new("TextLabel", TopBar)
	Title.Text = "Rivals Hub"
	Title.Size = UDim2.new(0, 220, 1, 0)
	Title.Position = UDim2.new(0, 14, 0, 0)
	Title.BackgroundTransparency = 1
	Title.TextColor3 = Config.TextPrimary
	Title.Font = Enum.Font.GothamBlack
	Title.TextSize = 15
	Title.TextXAlignment = Enum.TextXAlignment.Left
	ApplyRedWhiteGradient(Title, 50)

	local CloseBtn = Instance.new("TextButton", TopBar)
	CloseBtn.Size = UDim2.new(0, 28, 0, 28)
	CloseBtn.Position = UDim2.new(1, -34, 0, 4)
	CloseBtn.BackgroundTransparency = 1
	CloseBtn.Text = "×"
	CloseBtn.TextColor3 = Config.CloseRed
	CloseBtn.Font = Enum.Font.GothamBold
	CloseBtn.TextSize = 21

	local MinimizeBtn = Instance.new("TextButton", TopBar)
	MinimizeBtn.Size = UDim2.new(0, 28, 0, 28)
	MinimizeBtn.Position = UDim2.new(1, -62, 0, 4)
	MinimizeBtn.BackgroundTransparency = 1
	MinimizeBtn.Text = "-"
	MinimizeBtn.TextColor3 = Config.TextSecondary
	MinimizeBtn.Font = Enum.Font.GothamBold
	MinimizeBtn.TextSize = 20

	local Sidebar = Instance.new("Frame", MainFrame)
	Sidebar.Size = UDim2.new(0, 150, 0, 250)
	Sidebar.Position = UDim2.new(0, 10, 0, 46)
	Sidebar.BackgroundColor3 = Config.SidebarColor
	Sidebar.BackgroundTransparency = 0.15
	Sidebar.ZIndex = 2
	Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 8)

	local SidebarStroke = Instance.new("UIStroke", Sidebar)
	SidebarStroke.Thickness = 1
	SidebarStroke.Transparency = 0.65
	ApplyRedWhiteGradient(SidebarStroke, 60)

	local TabContainer = Instance.new("Frame", Sidebar)
	TabContainer.Size = UDim2.new(1, -12, 1, -12)
	TabContainer.Position = UDim2.new(0, 6, 0, 6)
	TabContainer.BackgroundTransparency = 1
	TabContainer.ZIndex = 3

	local TabList = Instance.new("UIListLayout", TabContainer)
	TabList.SortOrder = Enum.SortOrder.LayoutOrder
	TabList.Padding = UDim.new(0, 5)

	local PagesContainer = Instance.new("Frame", MainFrame)
	PagesContainer.Size = UDim2.new(1, -184, 1, -56)
	PagesContainer.Position = UDim2.new(0, 174, 0, 46)
	PagesContainer.BackgroundTransparency = 1
	PagesContainer.ZIndex = 2

	local Tabs, Pages = {}, {}
	-- Tab names are fixed in English on purpose; only feature labels translate.
	local function CreateTab(name, layoutOrder)
		local TabBtn = Instance.new("TextButton", TabContainer)
		TabBtn.Size = UDim2.new(1, 0, 0, 34)
		TabBtn.BackgroundColor3 = (layoutOrder == 1) and Config.ContainerActive or Config.ContainerColor
		TabBtn.BackgroundTransparency = 0.15
		TabBtn.Text = "  " .. name
		TabBtn.TextColor3 = Config.TextPrimary
		TabBtn.Font = Enum.Font.GothamBold
		TabBtn.TextSize = 11
		TabBtn.TextXAlignment = Enum.TextXAlignment.Left
		TabBtn.LayoutOrder = layoutOrder
		TabBtn.AutoButtonColor = false
		TabBtn.ZIndex = 4
		Instance.new("UICorner", TabBtn).CornerRadius = UDim.new(0, 6)

		local tabScale = Instance.new("UIScale", TabBtn)
		tabScale.Scale = 1
		ApplyRedWhiteGradient(TabBtn, 50)

		local tabStroke = Instance.new("UIStroke", TabBtn)
		tabStroke.Thickness = 1
		tabStroke.Transparency = (layoutOrder == 1) and 0.35 or 0.85
		ApplyRedWhiteGradient(tabStroke, 65)

		local Page = Instance.new("ScrollingFrame", PagesContainer)
		Page.Size = UDim2.new(1, 0, 1, 0)
		Page.BackgroundTransparency = 1
		Page.ScrollBarThickness = 2
		Page.AutomaticCanvasSize = Enum.AutomaticSize.None
		Page.CanvasSize = UDim2.new(0, 0, 0, 0)
		Page.Visible = (layoutOrder == 1)
		Page.ClipsDescendants = true
		Page.ZIndex = 3

		local PageLayout = Instance.new("UIListLayout", Page)
		PageLayout.SortOrder = Enum.SortOrder.LayoutOrder
		PageLayout.Padding = UDim.new(0, 6)

		local function UpdatePageCanvas()
			Page.CanvasSize = UDim2.new(0, 0, 0, math.ceil(PageLayout.AbsoluteContentSize.Y + 8))
		end
		PageLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(UpdatePageCanvas)
		task.defer(UpdatePageCanvas)

		Tabs[name] = {Button = TabBtn, Stroke = tabStroke, Scale = tabScale}
		Pages[name] = Page

		TabBtn.MouseEnter:Connect(function()
			TweenService:Create(tabScale, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Scale = 1.03}):Play()
		end)
		TabBtn.MouseLeave:Connect(function()
			TweenService:Create(tabScale, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Scale = 1}):Play()
		end)
		TabBtn.MouseButton1Click:Connect(function()
			TweenService:Create(tabScale, TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Scale = 0.96}):Play()
			task.delay(0.08, function()
				if tabScale and tabScale.Parent then
					TweenService:Create(tabScale, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
				end
			end)
			for _, item in pairs(Tabs) do
				TweenService:Create(item.Button, TweenInfo.new(0.22), {BackgroundColor3 = Config.ContainerColor}):Play()
				TweenService:Create(item.Stroke, TweenInfo.new(0.22), {Transparency = 0.85}):Play()
			end
			for _, p in pairs(Pages) do
				p.Visible = false
			end
			TweenService:Create(TabBtn, TweenInfo.new(0.22), {BackgroundColor3 = Config.ContainerActive}):Play()
			TweenService:Create(tabStroke, TweenInfo.new(0.22), {Transparency = 0.35}):Play()
			Page.Visible = true
			Page.CanvasPosition = Vector2.zero
		end)

		return Page
	end

	local function CreateSectionHeader(parent, text)
		local Header = Instance.new("TextLabel", parent)
		Header.Size = UDim2.new(1, -6, 0, 18)
		Header.BackgroundTransparency = 1
		Header.Text = string.upper(text)
		Header.TextColor3 = Config.TextPrimary
		Header.Font = Enum.Font.GothamBold
		Header.TextSize = 9.5
		Header.TextXAlignment = TextAlign(true)
		Header.ZIndex = 4
		ApplyRedWhiteGradient(Header, 55)
		return Header
	end

	-- Gold pill that marks premium sections.
	local function CreatePremiumBadge(header)
		local badge = Instance.new("TextLabel", header)
		badge.Name = "PremiumBadge"
		badge.Size = UDim2.fromOffset(58, 14)
		badge.Position = UDim2.new(1, -62, 0, 2)
		badge.BackgroundColor3 = Config.GoldPremium
		badge.Text = T("premium")
		badge.TextColor3 = Color3.fromRGB(28, 20, 6)
		badge.Font = Enum.Font.GothamBlack
		badge.TextSize = 8
		badge.ZIndex = 5
		Instance.new("UICorner", badge).CornerRadius = UDim.new(0, 4)
		ApplyGoldGradient(badge)
		return badge
	end

	local function CreateStatBox(parent, titleText, valueText)
		local Box = Instance.new("Frame", parent)
		Box.BackgroundColor3 = Config.ContainerColor
		Box.BackgroundTransparency = 0.14
		Box.BorderSizePixel = 0
		Box.ZIndex = 4
		Instance.new("UICorner", Box).CornerRadius = UDim.new(0, 7)

		local stroke = Instance.new("UIStroke", Box)
		stroke.Thickness = 1
		stroke.Transparency = 0.76
		ApplyRedWhiteGradient(stroke, 75)

		local Tbl = Instance.new("TextLabel", Box)
		Tbl.Size = UDim2.new(1, -14, 0, 13)
		Tbl.Position = UDim2.fromOffset(8, 5)
		Tbl.BackgroundTransparency = 1
		Tbl.Text = string.upper(titleText)
		Tbl.TextColor3 = Config.TextSecondary
		Tbl.Font = Enum.Font.GothamBold
		Tbl.TextSize = 8
		Tbl.TextXAlignment = TextAlign(true)
		Tbl.ZIndex = 5

		local Vbl = Instance.new("TextLabel", Box)
		Vbl.Size = UDim2.new(1, -14, 0, 18)
		Vbl.Position = UDim2.fromOffset(8, 20)
		Vbl.BackgroundTransparency = 1
		Vbl.Text = valueText
		Vbl.TextColor3 = Config.TextPrimary
		Vbl.Font = Enum.Font.GothamBold
		Vbl.TextSize = 11
		Vbl.TextXAlignment = TextAlign(true)
		Vbl.TextTruncate = Enum.TextTruncate.AtEnd
		Vbl.ZIndex = 5

		return Box, Vbl
	end

	local function CreateButton(parent, text, callback)
		local Btn = Instance.new("TextButton", parent)
		Btn.Size = UDim2.new(1, -6, 0, 30)
		Btn.BackgroundColor3 = Config.ContainerColor
		Btn.BackgroundTransparency = 0.15
		Btn.Text = text
		Btn.TextColor3 = Config.TextPrimary
		Btn.Font = Enum.Font.GothamBold
		Btn.TextSize = 10.5
		Btn.AutoButtonColor = false
		Btn.ZIndex = 4
		Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 6)

		local btnScale = Instance.new("UIScale", Btn)
		btnScale.Scale = 1

		local stroke = Instance.new("UIStroke", Btn)
		stroke.Thickness = 1
		stroke.Transparency = 0.72
		ApplyRedWhiteGradient(stroke, 75)

		Btn.MouseEnter:Connect(function()
			TweenService:Create(btnScale, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Scale = 1.02}):Play()
			TweenService:Create(stroke, TweenInfo.new(0.15), {Transparency = 0.35}):Play()
		end)
		Btn.MouseLeave:Connect(function()
			TweenService:Create(btnScale, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Scale = 1}):Play()
			TweenService:Create(stroke, TweenInfo.new(0.18), {Transparency = 0.72}):Play()
		end)
		Btn.MouseButton1Click:Connect(function()
			TweenService:Create(btnScale, TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Scale = 0.96}):Play()
			task.delay(0.08, function()
				if btnScale and btnScale.Parent then
					TweenService:Create(btnScale, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
				end
			end)
			if callback then callback() end
		end)
		return Btn
	end

	local function CreateToggle(parent, text, defaultState, callback)
		local state = defaultState
		local Frame = Instance.new("Frame", parent)
		Frame.Size = UDim2.new(1, -6, 0, 30)
		Frame.BackgroundColor3 = Config.ContainerColor
		Frame.BackgroundTransparency = 0.15
		Frame.ZIndex = 4
		Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 6)

		local stroke = Instance.new("UIStroke", Frame)
		stroke.Thickness = 1
		stroke.Transparency = 0.78
		ApplyRedWhiteGradient(stroke, 75)

		local Label = Instance.new("TextLabel", Frame)
		Label.Size = UDim2.new(0.76, 0, 1, 0)
		Label.Position = UDim2.fromOffset(10, 0)
		Label.BackgroundTransparency = 1
		-- Any [RISK] tag is drawn in yellow so it stands out from the label.
		if string.find(text, "[RISK]", 1, true) then
			Label.RichText = true
			text = (string.gsub(text, "%[RISK%]", '<font color="#FFD24A">[RISK]</font>'))
		end
		Label.Text = text
		Label.TextColor3 = Config.TextPrimary
		Label.Font = Enum.Font.GothamMedium
		Label.TextSize = 10.5
		Label.TextXAlignment = TextAlign(true)
		Label.TextTruncate = Enum.TextTruncate.AtEnd
		Label.ZIndex = 5

		local Ind = Instance.new("TextButton", Frame)
		Ind.Size = UDim2.fromOffset(36, 18)
		Ind.Position = UDim2.new(1, -44, 0.5, -9)
		Ind.BackgroundColor3 = state and Config.RedGlow or Color3.fromRGB(40, 43, 50)
		Ind.Text = state and "ON" or "OFF"
		Ind.TextColor3 = Config.Accent
		Ind.Font = Enum.Font.GothamBold
		Ind.TextSize = 9
		Ind.AutoButtonColor = false
		Ind.ZIndex = 5
		Instance.new("UICorner", Ind).CornerRadius = UDim.new(0, 9)

		local indScale = Instance.new("UIScale", Ind)
		indScale.Scale = 1

		local function setState(v, silent)
			state = v
			TweenService:Create(indScale, TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Scale = 0.88}):Play()
			task.delay(0.08, function()
				if indScale and indScale.Parent then
					TweenService:Create(indScale, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
				end
			end)
			TweenService:Create(Ind, TweenInfo.new(0.18), {
				BackgroundColor3 = state and Config.RedGlow or Color3.fromRGB(40, 43, 50)
			}):Play()
			Ind.Text = state and "ON" or "OFF"
			if not silent and callback then callback(state) end
		end

		Ind.MouseButton1Click:Connect(function()
			setState(not state, false)
		end)

		return Frame, setState
	end

	local function CreateStepper(parent, labelText, initialText, onMinus, onPlus)
		local Frame = Instance.new("Frame", parent)
		Frame.Size = UDim2.new(1, -6, 0, 32)
		Frame.BackgroundColor3 = Config.ContainerColor
		Frame.BackgroundTransparency = 0.15
		Frame.ZIndex = 4
		Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 6)

		local stroke = Instance.new("UIStroke", Frame)
		stroke.Thickness = 1
		stroke.Transparency = 0.78
		ApplyRedWhiteGradient(stroke, 75)

		local Lbl = Instance.new("TextLabel", Frame)
		Lbl.Size = UDim2.new(1, -78, 1, 0)
		Lbl.Position = UDim2.fromOffset(10, 0)
		Lbl.BackgroundTransparency = 1
		Lbl.Text = labelText .. ": " .. initialText
		Lbl.TextColor3 = Config.TextPrimary
		Lbl.Font = Enum.Font.GothamMedium
		Lbl.TextSize = 10.5
		Lbl.TextXAlignment = TextAlign(true)
		Lbl.TextTruncate = Enum.TextTruncate.AtEnd
		Lbl.ZIndex = 5

		local minusBtn = Instance.new("TextButton", Frame)
		minusBtn.Size = UDim2.fromOffset(24, 22)
		minusBtn.Position = UDim2.new(1, -58, 0.5, -11)
		minusBtn.BackgroundColor3 = Config.SidebarColor
		minusBtn.Text = "-"
		minusBtn.TextColor3 = Config.TextPrimary
		minusBtn.Font = Enum.Font.GothamBold
		minusBtn.TextSize = 12
		minusBtn.AutoButtonColor = false
		minusBtn.ZIndex = 6
		Instance.new("UICorner", minusBtn).CornerRadius = UDim.new(0, 5)

		local plusBtn = Instance.new("TextButton", Frame)
		plusBtn.Size = UDim2.fromOffset(24, 22)
		plusBtn.Position = UDim2.new(1, -30, 0.5, -11)
		plusBtn.BackgroundColor3 = Config.ContainerActive
		plusBtn.Text = "+"
		plusBtn.TextColor3 = Config.TextPrimary
		plusBtn.Font = Enum.Font.GothamBold
		plusBtn.TextSize = 12
		plusBtn.AutoButtonColor = false
		plusBtn.ZIndex = 6
		Instance.new("UICorner", plusBtn).CornerRadius = UDim.new(0, 5)
		ApplyRedWhiteGradient(plusBtn, 60)

		minusBtn.MouseButton1Click:Connect(function()
			if onMinus then
				local newVal = onMinus()
				if newVal then Lbl.Text = labelText .. ": " .. tostring(newVal) end
			end
		end)
		plusBtn.MouseButton1Click:Connect(function()
			if onPlus then
				local newVal = onPlus()
				if newVal then Lbl.Text = labelText .. ": " .. tostring(newVal) end
			end
		end)

		return Frame, Lbl
	end

	-- Row of round color swatches. The selected swatch gets a bright ring and grows slightly.
	local function CreateColorRow(parent, labelText, defaultIndex, onChange)
		local Frame = Instance.new("Frame", parent)
		Frame.Size = UDim2.new(1, -6, 0, 44)
		Frame.BackgroundColor3 = Config.ContainerColor
		Frame.BackgroundTransparency = 0.15
		Frame.ZIndex = 4
		Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 6)

		local stroke = Instance.new("UIStroke", Frame)
		stroke.Thickness = 1
		stroke.Transparency = 0.7
		ApplyRedWhiteGradient(stroke, 75)

		local Lbl = Instance.new("TextLabel", Frame)
		Lbl.Size = UDim2.new(1, -20, 0, 14)
		Lbl.Position = UDim2.fromOffset(10, 5)
		Lbl.BackgroundTransparency = 1
		Lbl.Text = labelText
		Lbl.TextColor3 = Config.TextSecondary
		Lbl.Font = Enum.Font.GothamBold
		Lbl.TextSize = 9
		Lbl.TextXAlignment = TextAlign(true)
		Lbl.ZIndex = 5

		local Row = Instance.new("Frame", Frame)
		Row.Size = UDim2.new(1, -20, 0, 18)
		Row.Position = UDim2.fromOffset(10, 21)
		Row.BackgroundTransparency = 1
		Row.ZIndex = 5
		local RowLayout = Instance.new("UIListLayout", Row)
		RowLayout.FillDirection = Enum.FillDirection.Horizontal
		RowLayout.SortOrder = Enum.SortOrder.LayoutOrder
		RowLayout.Padding = UDim.new(0, 7)

		local swatches = {}
		local selected = defaultIndex

		local function paint()
			for i, sw in ipairs(swatches) do
				local active = (i == selected)
				sw.ring.Transparency = active and 0 or 0.75
				sw.ring.Thickness = active and 2 or 1
				TweenService:Create(sw.scale, TweenInfo.new(0.15, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
					Scale = active and 1.15 or 1
				}):Play()
			end
		end

		for i, entry in ipairs(ColorPalette) do
			local sw = Instance.new("TextButton", Row)
			sw.Name = entry.name
			sw.Size = UDim2.fromOffset(18, 18)
			sw.BackgroundColor3 = entry.color
			sw.Text = ""
			sw.AutoButtonColor = false
			sw.LayoutOrder = i
			sw.ZIndex = 6
			Instance.new("UICorner", sw).CornerRadius = UDim.new(1, 0)
			local scale = Instance.new("UIScale", sw)
			scale.Scale = 1
			local ring = Instance.new("UIStroke", sw)
			ring.Color = Color3.fromRGB(255, 255, 255)
			ring.Thickness = 1
			ring.Transparency = 0.75
			swatches[i] = {button = sw, ring = ring, scale = scale}
			sw.MouseButton1Click:Connect(function()
				selected = i
				paint()
				if onChange then onChange(i) end
			end)
		end
		paint()

		local function setSelected(i, silent)
			selected = math.clamp(i, 1, #ColorPalette)
			paint()
			if not silent and onChange then onChange(selected) end
		end

		return Frame, setSelected
	end

	local DashboardPage = CreateTab("Dashboard", 1)
	local MainPage      = CreateTab("Main", 2)
	local KillerPage    = CreateTab("Killer", 3)
	local EspPage       = CreateTab("Visual", 4)
	local SettingsPage  = CreateTab("Settings", 5)
	local ConfigPage    = CreateTab("Config", 6)

	-- MAIN: player options
	CreateSectionHeader(MainPage, T("player"))

	local MainState = {
		InfiniteStamina = false,
		Noclip = false,
		LegitSpeed = false,
		BaseWalkSpeed = nil,
		NoclipConnection = nil,
		NoclipOriginal = {},
		StaminaConnection = nil,
		SpeedConnection = nil
	}
	local MainToggleSetters = {}

	local function getCharacterHumanoid()
		local character = LocalPlayer.Character
		return character and character:FindFirstChildOfClass("Humanoid")
	end

	local function findStaminaValues()
		local found = {}
		local roots = {LocalPlayer.Character, PlayerGui}
		for _, root in ipairs(roots) do
			if root then
				for _, obj in ipairs(root:GetDescendants()) do
					if (obj:IsA("NumberValue") or obj:IsA("IntValue")) then
						local n = string.lower(obj.Name)
						if string.find(n, "stamina", 1, true) or string.find(n, "energy", 1, true) then
							table.insert(found, obj)
						end
					end
				end
			end
		end
		return found
	end

	local function setNoclip(enabled)
		MainState.Noclip = enabled
		if MainState.NoclipConnection then
			MainState.NoclipConnection:Disconnect()
			MainState.NoclipConnection = nil
		end
		if not enabled then
			for part, originalCanCollide in pairs(MainState.NoclipOriginal) do
				if part and part.Parent then part.CanCollide = originalCanCollide end
			end
			table.clear(MainState.NoclipOriginal)
			return
		end
		MainState.NoclipConnection = RunService.Stepped:Connect(function()
			local character = LocalPlayer.Character
			if not character then return end
			for _, part in ipairs(character:GetDescendants()) do
				if part:IsA("BasePart") then
					if MainState.NoclipOriginal[part] == nil then
						MainState.NoclipOriginal[part] = part.CanCollide
					end
					part.CanCollide = false
				end
			end
		end)
	end

	local function setLegitSpeed(enabled)
		MainState.LegitSpeed = enabled
		if MainState.SpeedConnection then
			MainState.SpeedConnection:Disconnect()
			MainState.SpeedConnection = nil
		end
		if not enabled then
			local humanoid = getCharacterHumanoid()
			if humanoid and MainState.BaseWalkSpeed then
				humanoid.WalkSpeed = MainState.BaseWalkSpeed
			end
			MainState.BaseWalkSpeed = nil
			return
		end
		local humanoid = getCharacterHumanoid()
		if not humanoid then return end
		MainState.BaseWalkSpeed = humanoid.WalkSpeed
		local lastAppliedSpeed = nil
		MainState.SpeedConnection = humanoid:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
			if MainState.LegitSpeed and humanoid.Parent then
				local current = humanoid.WalkSpeed
				if lastAppliedSpeed ~= nil and math.abs(current - lastAppliedSpeed) < 0.001 then return end
				MainState.BaseWalkSpeed = current
				lastAppliedSpeed = MainState.BaseWalkSpeed + 2
				humanoid.WalkSpeed = lastAppliedSpeed
			end
		end)
		lastAppliedSpeed = MainState.BaseWalkSpeed + 2
		humanoid.WalkSpeed = lastAppliedSpeed
	end

	local _, setStaminaToggle = CreateToggle(MainPage, T("infStamina"), false, function(enabled)
		MainState.InfiniteStamina = enabled
		if MainState.StaminaConnection then
			MainState.StaminaConnection:Disconnect()
			MainState.StaminaConnection = nil
		end
		if enabled then
			MainState.StaminaConnection = RunService.Heartbeat:Connect(function()
				for _, value in ipairs(findStaminaValues()) do
					if value.Parent then
						local maxValue = value:GetAttribute("Max") or value:GetAttribute("MaxValue")
						if typeof(maxValue) == "number" then
							value.Value = maxValue
						elseif value.Value < 100 then
							value.Value = 100
						end
					end
				end
			end)
		end
	end)
	MainToggleSetters.InfiniteStamina = setStaminaToggle

	local _, setNoclipToggle = CreateToggle(MainPage, T("noclip"), false, setNoclip)
	local _, setSpeedToggle = CreateToggle(MainPage, T("legitSpeed"), false, setLegitSpeed)
	MainToggleSetters.Noclip = setNoclipToggle
	MainToggleSetters.LegitSpeed = setSpeedToggle
	local speedInfo = Instance.new("TextLabel", MainPage)
	speedInfo.Size = UDim2.new(1, -8, 0, 28)
	speedInfo.BackgroundTransparency = 1
	speedInfo.Text = T("speedInfo")
	speedInfo.TextColor3 = Config.TextSecondary
	speedInfo.Font = Enum.Font.Gotham
	speedInfo.TextSize = 9
	speedInfo.TextWrapped = true
	speedInfo.TextXAlignment = TextAlign(true)
	speedInfo.ZIndex = 4

	CreateSectionHeader(MainPage, "Janitor")

	-- VISUAL ESP
	CreateSectionHeader(EspPage, T("visualPreview"))
	local ESPState = {
		Killer = false, Player = false, Generator = false,
		ShowProfile = true, ShowHealth = true, ShowDistance = true, ShowCard = true,
		CardScale = 1, CardGap = 4,
		KillerColorIndex = 1, PlayerColorIndex = 4
	}
	local function getKillerColor() return ColorPalette[ESPState.KillerColorIndex].color end
	local function getPlayerColor() return ColorPalette[ESPState.PlayerColorIndex].color end
	local trackedGenerators = {}
	local GENERATOR_KEYS = {"generator", "jenerator", "jenerat", "gen", "machine", "objective"}
	local avatarCache = {}
	-- Remembers which role each character currently wears on screen.
	local ActiveRole = setmetatable({}, {__mode = "k"})

	local function getESPPart(target)
		if not target then return nil end
		if target:IsA("BasePart") then return target end
		if target:IsA("Model") then
			return target:FindFirstChild("Head") or target.PrimaryPart
				or target:FindFirstChild("HumanoidRootPart")
				or target:FindFirstChildWhichIsA("BasePart", true)
		end
		return nil
	end

	local function getLocalRoot()
		local character = LocalPlayer.Character
		return character and (character:FindFirstChild("HumanoidRootPart") or character:FindFirstChildWhichIsA("BasePart"))
	end

	local function isGenerator(obj)
		if not obj or not obj.Parent or not (obj:IsA("Model") or obj:IsA("BasePart")) then return false end
		if game:GetService("CollectionService"):HasTag(obj, "GameGen") then return true end
		local lowerName = string.lower(obj.Name)
		for _, key in ipairs(GENERATOR_KEYS) do
			if string.find(lowerName, key, 1, true) then return true end
		end
		return obj:GetAttribute("IsGenerator") == true
	end

	local function isKillerPlayer(player)
		if player.Team then
			local teamName = string.lower(player.Team.Name)
			if string.find(teamName, "killer", 1, true) or string.find(teamName, "katil", 1, true) then return true end
		end
		return player:GetAttribute("Role") == "Killer" or player:GetAttribute("IsKiller") == true
	end

	local function getAvatar(userId)
		if avatarCache[userId] then return avatarCache[userId] end
		local image = ""
		local ok, content = pcall(function()
			return Players:GetUserThumbnailAsync(userId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
		end)
		if ok then image = content end
		avatarCache[userId] = image
		return image
	end

	local function removeESP(target, key)
		if not target then return end
		local highlight = target:FindFirstChild("RivalsHub_" .. key .. "_Highlight")
		if highlight then highlight:Destroy() end
		local billboard = target:FindFirstChild("RivalsHub_" .. key .. "_Card")
		if billboard then billboard:Destroy() end
		local oldLabel = target:FindFirstChild("RivalsHub_" .. key .. "_Label")
		if oldLabel then oldLabel:Destroy() end
	end

	-- Places the card so its bottom edge sits gapPx pixels above the head top,
	-- regardless of distance. Size and gap are measured in screen pixels.
	local function updateCardPlacement(card, adornee, scale, gapPx)
		local shell = card:FindFirstChild("Shell")
		local shellScale = shell and shell:FindFirstChildOfClass("UIScale")
		if shellScale and shellScale.Scale ~= scale then
			shellScale.Scale = scale
		end
		local camera = Workspace.CurrentCamera
		if not camera then return end
		local dist = math.max((camera.CFrame.Position - adornee.Position).Magnitude, 0.1)
		local pxPerStud = camera.ViewportSize.Y / (2 * dist * math.tan(math.rad(camera.FieldOfView) / 2))
		local offsetY = adornee.Size.Y / 2 + (gapPx + (CARD_H * scale) / 2) / pxPerStud
		local newOffset = Vector3.new(0, offsetY, 0)
		if (card.StudsOffset - newOffset).Magnitude > 0.003 then
			card.StudsOffset = newOffset
		end
	end

	local function applyPlayerCard(player, character, roleName, roleColor, distance)
		if not ESPState.ShowCard then
			local existingCard = character:FindFirstChild("RivalsHub_" .. roleName .. "_Card")
			if existingCard then existingCard:Destroy() end
			return
		end
		local adornee = character:FindFirstChild("Head") or getESPPart(character)
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if not adornee or not humanoid then return end

		local card = character:FindFirstChild("RivalsHub_" .. roleName .. "_Card")
		if not card then
			card = Instance.new("BillboardGui")
			card.Name = "RivalsHub_" .. roleName .. "_Card"
			card.Size = UDim2.fromOffset(CARD_W, CARD_H)
			card.AlwaysOnTop = true
			card.LightInfluence = 0
			card.MaxDistance = 1000
			card.Parent = character

			-- Shell is scaled from its center, so the card keeps its size in pixels
			-- and the Size slider only changes how big the contents look.
			local shell = Instance.new("Frame")
			shell.Name = "Shell"
			shell.AnchorPoint = Vector2.new(0.5, 0.5)
			shell.Position = UDim2.fromScale(0.5, 0.5)
			shell.Size = UDim2.fromScale(1, 1)
			shell.BackgroundColor3 = Color3.fromRGB(17, 19, 24)
			shell.BackgroundTransparency = 0.08
			shell.BorderSizePixel = 0
			shell.Parent = card
			makeRound(shell, 10)
			Instance.new("UIScale", shell).Scale = 1

			local shellStroke = Instance.new("UIStroke")
			shellStroke.Name = "RoleStroke"
			shellStroke.Thickness = 1.25
			shellStroke.Transparency = 0.12
			shellStroke.Parent = shell

			local avatar = Instance.new("ImageLabel")
			avatar.Name = "Avatar"
			avatar.Size = UDim2.fromOffset(38, 38)
			avatar.Position = UDim2.fromOffset(8, 10)
			avatar.BackgroundColor3 = Color3.fromRGB(38, 41, 49)
			avatar.BorderSizePixel = 0
			avatar.ScaleType = Enum.ScaleType.Crop
			avatar.Parent = shell
			makeRound(avatar, 19)
			local avatarStroke = Instance.new("UIStroke")
			avatarStroke.Thickness = 1
			avatarStroke.Transparency = 0.18
			avatarStroke.Parent = avatar

			local nameLabel = Instance.new("TextLabel")
			nameLabel.Name = "PlayerName"
			nameLabel.Size = UDim2.new(1, -58, 0, 16)
			nameLabel.Position = UDim2.fromOffset(54, 7)
			nameLabel.BackgroundTransparency = 1
			nameLabel.Font = Enum.Font.GothamBold
			nameLabel.TextSize = 10
			nameLabel.TextXAlignment = Enum.TextXAlignment.Left
			nameLabel.TextTruncate = Enum.TextTruncate.AtEnd
			nameLabel.TextColor3 = Color3.fromRGB(245, 247, 250)
			nameLabel.Parent = shell

			local roleLabel = Instance.new("TextLabel")
			roleLabel.Name = "Role"
			roleLabel.Size = UDim2.new(1, -58, 0, 12)
			roleLabel.Position = UDim2.fromOffset(54, 23)
			roleLabel.BackgroundTransparency = 1
			roleLabel.Font = Enum.Font.GothamBold
			roleLabel.TextSize = 8
			roleLabel.TextXAlignment = Enum.TextXAlignment.Left
			roleLabel.Parent = shell

			local healthBack = Instance.new("Frame")
			healthBack.Name = "HealthBack"
			healthBack.Size = UDim2.new(1, -64, 0, 5)
			healthBack.Position = UDim2.fromOffset(54, 40)
			healthBack.BackgroundColor3 = Color3.fromRGB(55, 58, 65)
			healthBack.BorderSizePixel = 0
			healthBack.Parent = shell
			makeRound(healthBack, 4)

			local healthFill = Instance.new("Frame")
			healthFill.Name = "HealthFill"
			healthFill.Size = UDim2.fromScale(1, 1)
			healthFill.BackgroundColor3 = Color3.fromRGB(90, 220, 135)
			healthFill.BorderSizePixel = 0
			healthFill.Parent = healthBack
			makeRound(healthFill, 4)

			local hpLabel = Instance.new("TextLabel")
			hpLabel.Name = "HP"
			hpLabel.Size = UDim2.new(1, -64, 0, 10)
			hpLabel.Position = UDim2.fromOffset(54, 46)
			hpLabel.BackgroundTransparency = 1
			hpLabel.Font = Enum.Font.GothamMedium
			hpLabel.TextSize = 7.5
			hpLabel.TextColor3 = Color3.fromRGB(190, 196, 207)
			hpLabel.TextXAlignment = Enum.TextXAlignment.Left
			hpLabel.Parent = shell
		end

		card.Adornee = adornee
		updateCardPlacement(card, adornee, ESPState.CardScale, ESPState.CardGap)

		local shell = card:FindFirstChild("Shell")
		if not shell then return end
		local avatar = shell:FindFirstChild("Avatar")
		local nameLabel = shell:FindFirstChild("PlayerName")
		local roleLabel = shell:FindFirstChild("Role")
		local healthBack = shell:FindFirstChild("HealthBack")
		local hpLabel = shell:FindFirstChild("HP")
		local stroke = shell:FindFirstChild("RoleStroke")
		local health = math.max(0, humanoid.Health)
		local maxHealth = math.max(1, humanoid.MaxHealth)
		local ratio = math.clamp(health / maxHealth, 0, 1)

		if avatar then
			avatar.Visible = ESPState.ShowProfile
			if ESPState.ShowProfile and avatar.Image == "" then
				task.spawn(function()
					local image = getAvatar(player.UserId)
					if avatar and avatar.Parent then avatar.Image = image end
				end)
			end
		end
		if nameLabel then
			nameLabel.Text = player.DisplayName ~= player.Name and (player.DisplayName .. "  @" .. player.Name) or player.Name
			nameLabel.Position = ESPState.ShowProfile and UDim2.fromOffset(54, 7) or UDim2.fromOffset(9, 7)
			nameLabel.Size = ESPState.ShowProfile and UDim2.new(1, -58, 0, 16) or UDim2.new(1, -18, 0, 16)
		end
		if roleLabel then
			roleLabel.Text = roleName == "Killer" and T("killerTag") or T("playerTag")
			roleLabel.TextColor3 = roleColor
			roleLabel.Position = ESPState.ShowProfile and UDim2.fromOffset(54, 23) or UDim2.fromOffset(9, 23)
			roleLabel.Size = ESPState.ShowProfile and UDim2.new(1, -58, 0, 12) or UDim2.new(1, -18, 0, 12)
		end
		if stroke then stroke.Color = roleColor end
		if healthBack then
			healthBack.Visible = ESPState.ShowHealth
			healthBack.Position = ESPState.ShowProfile and UDim2.fromOffset(54, 40) or UDim2.fromOffset(9, 40)
			healthBack.Size = ESPState.ShowProfile and UDim2.new(1, -64, 0, 5) or UDim2.new(1, -18, 0, 5)
			local fill = healthBack:FindFirstChild("HealthFill")
			if fill then
				fill.Size = UDim2.new(ratio, 0, 1, 0)
				fill.BackgroundColor3 = ratio > 0.55 and Color3.fromRGB(85, 215, 130) or (ratio > 0.25 and Color3.fromRGB(255, 190, 75) or Color3.fromRGB(245, 75, 80))
			end
		end
		if hpLabel then
			hpLabel.Visible = ESPState.ShowHealth
			hpLabel.Text = string.format("HP  %d / %d", math.floor(health), math.floor(maxHealth))
			hpLabel.Position = ESPState.ShowProfile and UDim2.fromOffset(54, 46) or UDim2.fromOffset(9, 46)
			hpLabel.Size = ESPState.ShowProfile and UDim2.new(1, -58, 0, 10) or UDim2.new(1, -18, 0, 10)
		end
		local distanceLabel = shell:FindFirstChild("Distance")
		if not distanceLabel then
			distanceLabel = Instance.new("TextLabel")
			distanceLabel.Name = "Distance"
			distanceLabel.Size = UDim2.fromOffset(42, 12)
			distanceLabel.Position = UDim2.new(1, -48, 0, 7)
			distanceLabel.BackgroundTransparency = 1
			distanceLabel.Font = Enum.Font.GothamBold
			distanceLabel.TextSize = 8
			distanceLabel.TextXAlignment = Enum.TextXAlignment.Right
			distanceLabel.TextColor3 = Color3.fromRGB(210, 215, 225)
			distanceLabel.Parent = shell
		end
		distanceLabel.Visible = ESPState.ShowDistance and distance ~= nil
		if distanceLabel.Visible then distanceLabel.Text = tostring(distance) .. "m" end
	end

	local function applyHighlight(target, key, color)
		if not target or not target.Parent then return end
		local highlight = target:FindFirstChild("RivalsHub_" .. key .. "_Highlight")
		if not highlight then
			highlight = Instance.new("Highlight")
			highlight.Name = "RivalsHub_" .. key .. "_Highlight"
			highlight.Adornee = target
			highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
			highlight.Parent = target
		end
		highlight.FillColor = color
		highlight.OutlineColor = color:Lerp(Color3.new(1, 1, 1), 0.55)
		highlight.FillTransparency = 0.78
		highlight.OutlineTransparency = 0.08
	end

	local function applyGeneratorMarker(obj)
		local part = getESPPart(obj)
		if not part then return end
		local marker = obj:FindFirstChild("RivalsHub_Generator_Card")
		if not marker then
			marker = Instance.new("BillboardGui")
			marker.Name = "RivalsHub_Generator_Card"
			marker.Size = UDim2.fromOffset(22, 22)
			marker.StudsOffset = Vector3.new(0, 2.5, 0)
			marker.AlwaysOnTop = true
			marker.LightInfluence = 0
			marker.Parent = obj
			local bubble = Instance.new("Frame")
			bubble.Name = "Bubble"
			bubble.Size = UDim2.fromScale(1, 1)
			bubble.BackgroundColor3 = Color3.fromRGB(255, 205, 65)
			bubble.BorderSizePixel = 0
			bubble.Parent = marker
			makeRound(bubble, 11)
			local outline = Instance.new("UIStroke")
			outline.Thickness = 1.2
			outline.Color = Color3.fromRGB(255, 255, 255)
			outline.Parent = bubble
			local exclamation = Instance.new("TextLabel")
			exclamation.Size = UDim2.fromScale(1, 1)
			exclamation.BackgroundTransparency = 1
			exclamation.Text = "!"
			exclamation.TextColor3 = Color3.fromRGB(25, 25, 25)
			exclamation.Font = Enum.Font.GothamBlack
			exclamation.TextSize = 15
			exclamation.Parent = bubble
		end
		marker.Adornee = part
	end

	local function clearAllESP(key)
		for _, player in ipairs(Players:GetPlayers()) do
			if player.Character then removeESP(player.Character, key) end
		end
		for _, obj in ipairs(Workspace:GetDescendants()) do
			if obj:IsA("Model") or obj:IsA("BasePart") then removeESP(obj, key) end
		end
	end

	-- Preview card: settings can be checked before turning an ESP type on.
	local PreviewCard = Instance.new("Frame", EspPage)
	PreviewCard.Name = "ESPPreviewCard"
	PreviewCard.Size = UDim2.new(1, -6, 0, 78)
	PreviewCard.BackgroundColor3 = Color3.fromRGB(17, 19, 24)
	PreviewCard.BorderSizePixel = 0
	PreviewCard.ZIndex = 4
	makeRound(PreviewCard, 9)
	local previewStroke = Instance.new("UIStroke", PreviewCard)
	previewStroke.Color = getKillerColor()
	previewStroke.Transparency = 0.15
	local previewAvatar = Instance.new("ImageLabel", PreviewCard)
	previewAvatar.Size = UDim2.fromOffset(42, 42)
	previewAvatar.Position = UDim2.fromOffset(10, 18)
	previewAvatar.BackgroundColor3 = Config.ContainerActive
	previewAvatar.Image = getAvatar(LocalPlayer.UserId)
	previewAvatar.ScaleType = Enum.ScaleType.Crop
	previewAvatar.ZIndex = 5
	makeRound(previewAvatar, 21)
	local previewName = Instance.new("TextLabel", PreviewCard)
	previewName.Size = UDim2.new(1, -68, 0, 16)
	previewName.Position = UDim2.fromOffset(62, 12)
	previewName.BackgroundTransparency = 1
	previewName.Text = "SamplePlayer"
	previewName.TextColor3 = Config.TextPrimary
	previewName.Font = Enum.Font.GothamBold
	previewName.TextSize = 10
	previewName.TextXAlignment = Enum.TextXAlignment.Left
	previewName.ZIndex = 5
	local previewRole = Instance.new("TextLabel", PreviewCard)
	previewRole.Size = UDim2.new(1, -68, 0, 12)
	previewRole.Position = UDim2.fromOffset(62, 29)
	previewRole.BackgroundTransparency = 1
	previewRole.Text = T("killerTag") .. "  •  24m"
	previewRole.TextColor3 = getKillerColor()
	previewRole.Font = Enum.Font.GothamBold
	previewRole.TextSize = 8
	previewRole.TextXAlignment = Enum.TextXAlignment.Left
	previewRole.ZIndex = 5
	local previewHealthBack = Instance.new("Frame", PreviewCard)
	previewHealthBack.Size = UDim2.new(1, -78, 0, 5)
	previewHealthBack.Position = UDim2.fromOffset(62, 47)
	previewHealthBack.BackgroundColor3 = Color3.fromRGB(55, 58, 65)
	previewHealthBack.BorderSizePixel = 0
	previewHealthBack.ZIndex = 5
	makeRound(previewHealthBack, 4)
	local previewHealthFill = Instance.new("Frame", previewHealthBack)
	previewHealthFill.Size = UDim2.new(0.72, 0, 1, 0)
	previewHealthFill.BackgroundColor3 = Color3.fromRGB(90, 220, 135)
	previewHealthFill.BorderSizePixel = 0
	previewHealthFill.ZIndex = 6
	makeRound(previewHealthFill, 4)
	local previewHP = Instance.new("TextLabel", PreviewCard)
	previewHP.Size = UDim2.new(1, -78, 0, 10)
	previewHP.Position = UDim2.fromOffset(62, 55)
	previewHP.BackgroundTransparency = 1
	previewHP.Text = "HP  72 / 100"
	previewHP.TextColor3 = Config.TextSecondary
	previewHP.Font = Enum.Font.GothamMedium
	previewHP.TextSize = 7.5
	previewHP.TextXAlignment = Enum.TextXAlignment.Left
	previewHP.ZIndex = 5

	local function updatePreview()
		previewAvatar.Visible = ESPState.ShowProfile
		previewName.Position = ESPState.ShowProfile and UDim2.fromOffset(62, 12) or UDim2.fromOffset(10, 12)
		previewName.Size = ESPState.ShowProfile and UDim2.new(1, -68, 0, 16) or UDim2.new(1, -20, 0, 16)
		previewRole.Position = ESPState.ShowProfile and UDim2.fromOffset(62, 29) or UDim2.fromOffset(10, 29)
		previewRole.Size = ESPState.ShowProfile and UDim2.new(1, -68, 0, 12) or UDim2.new(1, -20, 0, 12)
		previewRole.TextColor3 = getKillerColor()
		previewHealthBack.Visible = ESPState.ShowHealth
		previewHP.Visible = ESPState.ShowHealth
		previewHealthBack.Position = ESPState.ShowProfile and UDim2.fromOffset(62, 47) or UDim2.fromOffset(10, 47)
		previewHealthBack.Size = ESPState.ShowProfile and UDim2.new(1, -78, 0, 5) or UDim2.new(1, -20, 0, 5)
		previewHP.Position = ESPState.ShowProfile and UDim2.fromOffset(62, 55) or UDim2.fromOffset(10, 55)
		previewHP.Size = ESPState.ShowProfile and UDim2.new(1, -78, 0, 10) or UDim2.new(1, -20, 0, 10)
		previewRole.Text = T("killerTag") .. (ESPState.ShowDistance and "  •  24m" or "")
		previewStroke.Color = getKillerColor()
	end

	CreateSectionHeader(EspPage, T("cardOptions")).Name = "CardOptionsHeader"
	local cardOptionsHeader = EspPage:FindFirstChild("CardOptionsHeader")
	if cardOptionsHeader then CreatePremiumBadge(cardOptionsHeader) end

	local ESPOptionSetters = {}
	local _, setProfileOption = CreateToggle(EspPage, T("showProfile"), true, function(v) ESPState.ShowProfile = v; updatePreview() end)
	local _, setHealthOption = CreateToggle(EspPage, T("showHealth"), true, function(v) ESPState.ShowHealth = v; updatePreview() end)
	local _, setDistanceOption = CreateToggle(EspPage, T("showDistance"), true, function(v) ESPState.ShowDistance = v; updatePreview() end)
	local _, setCardOption = CreateToggle(EspPage, T("showCard"), true, function(v) ESPState.ShowCard = v; updatePreview() end)
	ESPOptionSetters.ShowProfile = setProfileOption
	ESPOptionSetters.ShowHealth = setHealthOption
	ESPOptionSetters.ShowDistance = setDistanceOption
	ESPOptionSetters.ShowCard = setCardOption

	-- Card size: 60% to 160%, step 10%. Changes apply live to every card.
	local function changeCardScale(delta)
		ESPState.CardScale = math.clamp(math.floor((ESPState.CardScale + delta) * 10 + 0.5) / 10, 0.6, 1.6)
		return math.floor(ESPState.CardScale * 100 + 0.5) .. "%"
	end
	CreateStepper(EspPage, T("cardSize"), "100%", function()
		return changeCardScale(-0.1)
	end, function()
		return changeCardScale(0.1)
	end)

	-- Card gap: distance in pixels between the top of the head and the card.
	CreateStepper(EspPage, T("cardGap"), ESPState.CardGap .. " px", function()
		ESPState.CardGap = math.clamp(ESPState.CardGap - 2, 0, 16)
		return ESPState.CardGap .. " px"
	end, function()
		ESPState.CardGap = math.clamp(ESPState.CardGap + 2, 0, 16)
		return ESPState.CardGap .. " px"
	end)

	local _, setKillerColorRow = CreateColorRow(EspPage, T("killerColor"), ESPState.KillerColorIndex, function(i)
		ESPState.KillerColorIndex = i
		updatePreview()
	end)
	local _, setPlayerColorRow = CreateColorRow(EspPage, T("playerColor"), ESPState.PlayerColorIndex, function(i)
		ESPState.PlayerColorIndex = i
		updatePreview()
	end)

	CreateSectionHeader(EspPage, T("espControls"))
	local ESPToggleSetters = {}
	local _, setKillerToggle = CreateToggle(EspPage, T("killerEsp"), false, function(v)
		ESPState.Killer = v
		if not v then clearAllESP("Killer") end
	end)
	local _, setPlayerToggle = CreateToggle(EspPage, T("playerEsp"), false, function(v)
		ESPState.Player = v
		if not v then clearAllESP("Player") end
	end)
	local _, setGeneratorToggle = CreateToggle(EspPage, T("generatorAlert"), false, function(v)
		ESPState.Generator = v
		if not v then clearAllESP("Generator") end
	end)
	ESPToggleSetters.Killer = setKillerToggle
	ESPToggleSetters.Player = setPlayerToggle
	ESPToggleSetters.Generator = setGeneratorToggle

	task.spawn(function()
		while MainGui.Parent do
			if ESPState.Generator then
				table.clear(trackedGenerators)
				for _, obj in ipairs(Workspace:GetDescendants()) do
					if isGenerator(obj) then table.insert(trackedGenerators, obj) end
				end
			end
			task.wait(1.5)
		end
	end)

	-- One pass per frame: each player is either a Killer or a Player.
	-- Only the toggle for that role decides whether they get ESP.
	local espErrorShown = false
	local function updatePlayerESP(player, myRoot)
			local character = player ~= LocalPlayer and player.Character
			if character and character.Parent then
				local killer = isKillerPlayer(player)
				local role = killer and "Killer" or "Player"
				local otherRole = killer and "Player" or "Killer"
				local enabled = killer and ESPState.Killer or ((not killer) and ESPState.Player)
				local root = getESPPart(character)

				if enabled and root then
					-- Role changed (for example a new round): remove the old role's visuals first.
					if ActiveRole[character] ~= role then
						removeESP(character, otherRole)
						ActiveRole[character] = role
					end
					local distance = nil
					if myRoot then
						distance = math.floor((myRoot.Position - root.Position).Magnitude)
					end
					local color = killer and getKillerColor() or getPlayerColor()
					applyHighlight(character, role, color)
					applyPlayerCard(player, character, role, color, distance)
				elseif ActiveRole[character] then
					removeESP(character, ActiveRole[character])
					ActiveRole[character] = nil
				end
			end
	end

	local espConnection = trackConn(RunService.RenderStepped:Connect(function()
		local myRoot = getLocalRoot()
		for _, player in ipairs(Players:GetPlayers()) do
			local ok, err = pcall(updatePlayerESP, player, myRoot)
			if not ok and not espErrorShown then
				espErrorShown = true
				warn("[Rivals Hub] ESP error: " .. tostring(err))
			end
		end
		if ESPState.Generator then
			for _, obj in ipairs(trackedGenerators) do
				if obj and obj.Parent then applyGeneratorMarker(obj) end
			end
		end
	end))

	local function cleanupMainFeatures()
		if MainState.Noclip then setNoclip(false) end
		if MainState.LegitSpeed then setLegitSpeed(false) end
		if MainState.StaminaConnection then MainState.StaminaConnection:Disconnect(); MainState.StaminaConnection = nil end
		for _, c in ipairs(GlobalConns) do c:Disconnect() end
		table.clear(GlobalConns)
		setAntiAfk(false)
		clearAllESP("Killer")
		clearAllESP("Player")
		clearAllESP("Generator")
	end
	PreviousCleanup = cleanupMainFeatures

	-- SETTINGS & CONFIGURATION
	local HttpService = game:GetService("HttpService")
	local ConfigFolder = "RivalsHub/Configs"
	local PreferencesFile = "RivalsHub/Preferences.json"
	local uiScaleValue = 1
	local autoExecutePreference = false

	local function ensureConfigFolder()
		if type(isfolder) == "function" and type(makefolder) == "function" then
			pcall(function()
				if not isfolder("RivalsHub") then makefolder("RivalsHub") end
				if not isfolder(ConfigFolder) then makefolder(ConfigFolder) end
			end)
		end
	end

	local function setStatus(parent, message, isError)
		local status = parent:FindFirstChild("RivalsHubStatus")
		if not status then
			status = Instance.new("TextLabel")
			status.Name = "RivalsHubStatus"
			status.Size = UDim2.new(1, -8, 0, 24)
			status.BackgroundTransparency = 1
			status.TextXAlignment = Enum.TextXAlignment.Left
			status.Font = Enum.Font.GothamMedium
			status.TextSize = 9
			status.Parent = parent
		end
		status.Text = message
		status.TextColor3 = isError and Color3.fromRGB(255, 105, 110) or Color3.fromRGB(125, 220, 155)
	end

	CreateSectionHeader(SettingsPage, T("interface"))
	CreateStepper(SettingsPage, T("uiScale"), "100%", function()
		uiScaleValue = math.clamp(uiScaleValue - 0.05, 0.75, 1.25)
		MainScale.Scale = uiScaleValue
		return math.floor(uiScaleValue * 100) .. "%"
	end, function()
		uiScaleValue = math.clamp(uiScaleValue + 0.05, 0.75, 1.25)
		MainScale.Scale = uiScaleValue
		return math.floor(uiScaleValue * 100) .. "%"
	end)
	CreateButton(SettingsPage, T("resetUiScale"), function()
		uiScaleValue = 1
		MainScale.Scale = 1
	end)

	CreateSectionHeader(SettingsPage, T("startup"))
	local _, setAutoExecuteToggle = CreateToggle(SettingsPage, T("autoExec"), false, function(enabled)
		autoExecutePreference = enabled
		if type(writefile) == "function" then
			pcall(function()
				ensureConfigFolder()
				writefile(PreferencesFile, HttpService:JSONEncode({AutoExecute = enabled}))
			end)
		end
	end)
	local autoInfo = Instance.new("TextLabel", SettingsPage)
	autoInfo.Size = UDim2.new(1, -8, 0, 38)
	autoInfo.BackgroundTransparency = 1
	autoInfo.Text = T("autoInfo")
	autoInfo.TextColor3 = Config.TextSecondary
	autoInfo.Font = Enum.Font.Gotham
	autoInfo.TextSize = 8.5
	autoInfo.TextWrapped = true
	autoInfo.TextXAlignment = TextAlign(true)
	autoInfo.ZIndex = 4

	-- Restore saved startup preference when the executor file APIs are available.
	if type(isfile) == "function" and type(readfile) == "function" then
		pcall(function()
			if isfile(PreferencesFile) then
				local pref = HttpService:JSONDecode(readfile(PreferencesFile))
				autoExecutePreference = pref.AutoExecute == true
				setAutoExecuteToggle(autoExecutePreference, true)
			end
		end)
	end

	-- New extras: anti-AFK, hide-UI keybind and an FPS watermark.
	CreateSectionHeader(SettingsPage, T("extras"))
	local MainToggleSettersSettings = {}
	local _, setAntiAfkToggle = CreateToggle(SettingsPage, T("antiAfk"), false, function(v)
		SettingsState.AntiAFK = v
		setAntiAfk(v)
	end)
	local _, setHideKeyToggle = CreateToggle(SettingsPage, T("toggleKey"), true, function(v)
		SettingsState.HideKey = v
	end)
	local _, setFpsToggle = CreateToggle(SettingsPage, T("fpsWatermark"), false, function(v)
		SettingsState.FPS = v
		FpsWatermark.Visible = v
	end)
	MainToggleSettersSettings.AntiAFK = setAntiAfkToggle
	MainToggleSettersSettings.HideKey = setHideKeyToggle
	MainToggleSettersSettings.FPS = setFpsToggle

	-- Config page
	local ConfigHeader = CreateSectionHeader(ConfigPage, T("configMgr"))
	CreatePremiumBadge(ConfigHeader)

	local configNameBox = Instance.new("TextBox", ConfigPage)
	configNameBox.Size = UDim2.new(1, -8, 0, 30)
	configNameBox.BackgroundColor3 = Config.ContainerColor
	configNameBox.BackgroundTransparency = 0.08
	configNameBox.BorderSizePixel = 0
	configNameBox.PlaceholderText = T("enterName")
	configNameBox.Text = ""
	configNameBox.ClearTextOnFocus = false
	configNameBox.TextColor3 = Config.TextPrimary
	configNameBox.PlaceholderColor3 = Config.TextSecondary
	configNameBox.Font = Enum.Font.GothamMedium
	configNameBox.TextSize = 10
	configNameBox.ZIndex = 5
	makeRound(configNameBox, 6)
	local configBoxStroke = Instance.new("UIStroke", configNameBox)
	configBoxStroke.Color = Config.GoldPremium
	configBoxStroke.Thickness = 1
	configBoxStroke.Transparency = 0.45

	local function sanitizeConfigName(name)
		name = tostring(name or ""):gsub("[^%w_%-]", "")
		return name:sub(1, 32)
	end

	local function buildConfigData()
		return {
			Version = Config.Version,
			Main = {
				InfiniteStamina = MainState.InfiniteStamina,
				Noclip = MainState.Noclip,
				LegitSpeed = MainState.LegitSpeed
			},
			ESP = {
				Killer = ESPState.Killer,
				Player = ESPState.Player,
				Generator = ESPState.Generator,
				ShowProfile = ESPState.ShowProfile,
				ShowHealth = ESPState.ShowHealth,
				ShowDistance = ESPState.ShowDistance,
				ShowCard = ESPState.ShowCard,
				CardScale = ESPState.CardScale,
				CardGap = ESPState.CardGap,
				KillerColorIndex = ESPState.KillerColorIndex,
				PlayerColorIndex = ESPState.PlayerColorIndex
			},
			Settings = {
				AntiAFK = SettingsState.AntiAFK,
				HideKey = SettingsState.HideKey,
				FPS = SettingsState.FPS
			},
			UI = {Scale = uiScaleValue, Language = CurrentLang}
		}
	end

	local function configFile(name)
		return ConfigFolder .. "/" .. name .. ".json"
	end

	CreateButton(ConfigPage, T("saveConfig"), function()
		local name = sanitizeConfigName(configNameBox.Text)
		if name == "" then setStatus(ConfigPage, "Enter a valid config name.", true); return end
		if type(writefile) ~= "function" then setStatus(ConfigPage, "Executor file API is unavailable.", true); return end
		local ok = pcall(function()
			ensureConfigFolder()
			writefile(configFile(name), HttpService:JSONEncode(buildConfigData()))
		end)
		setStatus(ConfigPage, ok and ("Saved config: " .. name) or "Could not save config.", not ok)
	end)

	CreateButton(ConfigPage, T("loadConfig"), function()
		local name = sanitizeConfigName(configNameBox.Text)
		if name == "" then setStatus(ConfigPage, "Enter a config name first.", true); return end
		if type(isfile) ~= "function" or type(readfile) ~= "function" then setStatus(ConfigPage, "Executor file API is unavailable.", true); return end
		local ok, data = pcall(function() return HttpService:JSONDecode(readfile(configFile(name))) end)
		if not ok or type(data) ~= "table" then setStatus(ConfigPage, "Config not found or invalid.", true); return end
		if data.Main then
			if data.Main.InfiniteStamina ~= nil then MainToggleSetters.InfiniteStamina(data.Main.InfiniteStamina, false) end
			if data.Main.Noclip ~= nil then MainToggleSetters.Noclip(data.Main.Noclip, false) end
			if data.Main.LegitSpeed ~= nil then MainToggleSetters.LegitSpeed(data.Main.LegitSpeed, false) end
		end
		if data.ESP then
			local e = data.ESP
			if e.Killer ~= nil then ESPToggleSetters.Killer(e.Killer, false) end
			if e.Player ~= nil then ESPToggleSetters.Player(e.Player, false) end
			if e.Generator ~= nil then ESPToggleSetters.Generator(e.Generator, false) end
			if e.ShowProfile ~= nil then ESPOptionSetters.ShowProfile(e.ShowProfile, false) end
			if e.ShowHealth ~= nil then ESPOptionSetters.ShowHealth(e.ShowHealth, false) end
			if e.ShowDistance ~= nil then ESPOptionSetters.ShowDistance(e.ShowDistance, false) end
			if e.ShowCard ~= nil then ESPOptionSetters.ShowCard(e.ShowCard, false) end
			if tonumber(e.CardScale) then ESPState.CardScale = math.clamp(tonumber(e.CardScale), 0.6, 1.6) end
			if tonumber(e.CardGap) then ESPState.CardGap = math.clamp(tonumber(e.CardGap), 0, 16) end
			if e.KillerColorIndex then setKillerColorRow(math.clamp(tonumber(e.KillerColorIndex) or 1, 1, #ColorPalette), true) end
			if e.PlayerColorIndex then setPlayerColorRow(math.clamp(tonumber(e.PlayerColorIndex) or 4, 1, #ColorPalette), true) end
			updatePreview()
		end
		if data.Settings then
			local s = data.Settings
			if s.AntiAFK ~= nil then MainToggleSettersSettings.AntiAFK(s.AntiAFK, false); SettingsState.AntiAFK = s.AntiAFK; setAntiAfk(s.AntiAFK) end
			if s.HideKey ~= nil then MainToggleSettersSettings.HideKey(s.HideKey, true); SettingsState.HideKey = s.HideKey end
			if s.FPS ~= nil then MainToggleSettersSettings.FPS(s.FPS, true); SettingsState.FPS = s.FPS; FpsWatermark.Visible = s.FPS end
		end
		if data.UI and tonumber(data.UI.Scale) then
			uiScaleValue = math.clamp(tonumber(data.UI.Scale), 0.75, 1.25)
			MainScale.Scale = uiScaleValue
		end
		setStatus(ConfigPage, "Loaded config: " .. name, false)
	end)

	CreateButton(ConfigPage, T("deleteConfig"), function()
		local name = sanitizeConfigName(configNameBox.Text)
		if name == "" then setStatus(ConfigPage, "Enter a config name first.", true); return end
		if type(isfile) ~= "function" or type(delfile) ~= "function" then setStatus(ConfigPage, "Executor file API is unavailable.", true); return end
		local ok = pcall(function()
			if not isfile(configFile(name)) then error("missing config") end
			delfile(configFile(name))
		end)
		setStatus(ConfigPage, ok and ("Deleted config: " .. name) or "Config not found or could not be deleted.", not ok)
	end)

	CreateButton(ConfigPage, T("refreshList"), function()
		if type(listfiles) ~= "function" then setStatus(ConfigPage, "Executor listfiles API is unavailable.", true); return end
		local ok, files = pcall(function() ensureConfigFolder(); return listfiles(ConfigFolder) end)
		if not ok then setStatus(ConfigPage, "Could not read config folder.", true); return end
		local names = {}
		for _, file in ipairs(files) do
			local base = tostring(file):match("([^/]+)%.json$")
			if base then table.insert(names, base) end
		end
		table.sort(names)
		setStatus(ConfigPage, #names > 0 and ("Configs: " .. table.concat(names, ", ")) or "No saved configs yet.", false)
	end)

	-- DASHBOARD (text follows the language chosen at startup)
	local BannerCard = Instance.new("Frame", DashboardPage)
	BannerCard.Size = UDim2.new(1, -6, 0, 56)
	BannerCard.BackgroundColor3 = Config.ContainerColor
	BannerCard.BackgroundTransparency = 0.12
	BannerCard.ZIndex = 4
	Instance.new("UICorner", BannerCard).CornerRadius = UDim.new(0, 8)
	local bStroke = Instance.new("UIStroke", BannerCard)
	bStroke.Thickness = 1.1
	bStroke.Transparency = 0.62
	ApplyRedWhiteGradient(bStroke, 60)

	local AvatarImg = Instance.new("ImageLabel", BannerCard)
	AvatarImg.Size = UDim2.fromOffset(40, 40)
	AvatarImg.Position = UDim2.fromOffset(8, 8)
	AvatarImg.BackgroundColor3 = Config.SidebarColor
	AvatarImg.Image = "rbxthumb://type=AvatarHeadShot&id=" .. LocalPlayer.UserId .. "&w=150&h=150"
	AvatarImg.ZIndex = 5
	Instance.new("UICorner", AvatarImg).CornerRadius = UDim.new(1, 0)

	local PlayerTitle = Instance.new("TextLabel", BannerCard)
	PlayerTitle.Size = UDim2.new(1, -138, 0, 17)
	PlayerTitle.Position = UDim2.fromOffset(55, 9)
	PlayerTitle.BackgroundTransparency = 1
	PlayerTitle.Text = LocalPlayer.DisplayName .. " (@" .. LocalPlayer.Name .. ")"
	PlayerTitle.TextColor3 = Config.TextPrimary
	PlayerTitle.Font = Enum.Font.GothamBold
	PlayerTitle.TextSize = 11
	PlayerTitle.TextXAlignment = TextAlign(true)
	PlayerTitle.TextTruncate = Enum.TextTruncate.AtEnd
	PlayerTitle.ZIndex = 5

	local MatchInfoLbl = Instance.new("TextLabel", BannerCard)
	MatchInfoLbl.Size = UDim2.new(1, -138, 0, 15)
	MatchInfoLbl.Position = UDim2.fromOffset(55, 29)
	MatchInfoLbl.BackgroundTransparency = 1
	MatchInfoLbl.Text = T("matchTeam") .. ": " .. (LocalPlayer.Team and LocalPlayer.Team.Name or T("lobby"))
	MatchInfoLbl.TextColor3 = Config.TextSecondary
	MatchInfoLbl.Font = Enum.Font.GothamMedium
	MatchInfoLbl.TextSize = 9
	MatchInfoLbl.TextXAlignment = TextAlign(true)
	MatchInfoLbl.TextTruncate = Enum.TextTruncate.AtEnd
	MatchInfoLbl.ZIndex = 5

	local RejoinBtn = Instance.new("TextButton", BannerCard)
	RejoinBtn.Size = UDim2.fromOffset(68, 22)
	RejoinBtn.Position = UDim2.new(1, -76, 0, 7)
	RejoinBtn.BackgroundColor3 = Config.ContainerActive
	RejoinBtn.Text = T("rejoin")
	RejoinBtn.TextColor3 = Config.TextPrimary
	RejoinBtn.Font = Enum.Font.GothamBold
	RejoinBtn.TextSize = 9.5
	RejoinBtn.ZIndex = 5
	Instance.new("UICorner", RejoinBtn).CornerRadius = UDim.new(0, 6)
	ApplyRedWhiteGradient(RejoinBtn, 65)
	RejoinBtn.MouseButton1Click:Connect(function()
		RejoinBtn.Text = T("joining")
		pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer) end)
	end)

	local CopyJobBtn = Instance.new("TextButton", BannerCard)
	CopyJobBtn.Size = UDim2.fromOffset(68, 18)
	CopyJobBtn.Position = UDim2.new(1, -76, 0, 31)
	CopyJobBtn.BackgroundColor3 = Config.SidebarColor
	CopyJobBtn.Text = T("copyJob")
	CopyJobBtn.TextColor3 = Config.TextSecondary
	CopyJobBtn.Font = Enum.Font.GothamBold
	CopyJobBtn.TextSize = 8
	CopyJobBtn.ZIndex = 5
	Instance.new("UICorner", CopyJobBtn).CornerRadius = UDim.new(0, 5)
	CopyJobBtn.MouseButton1Click:Connect(function()
		if setclipboard then
			pcall(function() setclipboard(tostring(game.JobId)) end)
			CopyJobBtn.Text = T("copied")
			task.delay(1.2, function()
				if CopyJobBtn and CopyJobBtn.Parent then CopyJobBtn.Text = T("copyJob") end
			end)
		end
	end)

	local VersionCard = Instance.new("Frame", DashboardPage)
	VersionCard.Name = "ScriptVersionCard"
	VersionCard.Size = UDim2.new(1, -6, 0, 62)
	VersionCard.BackgroundColor3 = Config.ContainerColor
	VersionCard.BackgroundTransparency = 0.12
	VersionCard.ZIndex = 4
	Instance.new("UICorner", VersionCard).CornerRadius = UDim.new(0, 8)
	local verStroke = Instance.new("UIStroke", VersionCard)
	verStroke.Thickness = 1.1
	verStroke.Transparency = 0.62
	ApplyRedWhiteGradient(verStroke, 60)

	local verBadge = Instance.new("TextLabel", VersionCard)
	verBadge.Size = UDim2.fromOffset(62, 24)
	verBadge.Position = UDim2.fromOffset(9, 19)
	verBadge.BackgroundColor3 = Config.ContainerActive
	verBadge.Text = "v" .. Config.Version
	verBadge.TextColor3 = Config.TextPrimary
	verBadge.Font = Enum.Font.GothamBlack
	verBadge.TextSize = 12
	verBadge.ZIndex = 5
	Instance.new("UICorner", verBadge).CornerRadius = UDim.new(0, 6)
	ApplyRedWhiteGradient(verBadge, 70)

	local verHeader = Instance.new("TextLabel", VersionCard)
	verHeader.Size = UDim2.new(1, -86, 0, 16)
	verHeader.Position = UDim2.fromOffset(78, 8)
	verHeader.BackgroundTransparency = 1
	verHeader.Text = T("scriptVersion", Config.Version)
	verHeader.TextColor3 = Config.TextPrimary
	verHeader.Font = Enum.Font.GothamBold
	verHeader.TextSize = 10
	verHeader.TextXAlignment = TextAlign(true)
	verHeader.ZIndex = 5
	ApplyRedWhiteGradient(verHeader, 50)

	local verDesc = Instance.new("TextLabel", VersionCard)
	verDesc.Size = UDim2.new(1, -86, 0, 28)
	verDesc.Position = UDim2.fromOffset(78, 25)
	verDesc.BackgroundTransparency = 1
	verDesc.Text = T("releaseDesc", Config.Version)
	verDesc.TextColor3 = Config.TextSecondary
	verDesc.Font = Enum.Font.GothamMedium
	verDesc.TextSize = 8.5
	verDesc.TextXAlignment = TextAlign(true)
	verDesc.TextWrapped = true
	verDesc.ZIndex = 5

	local GameExecCard = Instance.new("Frame", DashboardPage)
	GameExecCard.Name = "GameAndExecutorCard"
	GameExecCard.Size = UDim2.new(1, -6, 0, 58)
	GameExecCard.BackgroundColor3 = Config.ContainerColor
	GameExecCard.BackgroundTransparency = 0.12
	GameExecCard.ZIndex = 4
	Instance.new("UICorner", GameExecCard).CornerRadius = UDim.new(0, 8)
	local geStroke = Instance.new("UIStroke", GameExecCard)
	geStroke.Thickness = 1.1
	geStroke.Transparency = 0.65
	ApplyRedWhiteGradient(geStroke, 62)

	local GameThumb = Instance.new("ImageLabel", GameExecCard)
	GameThumb.Size = UDim2.fromOffset(42, 42)
	GameThumb.Position = UDim2.fromOffset(8, 8)
	GameThumb.BackgroundColor3 = Config.SidebarColor
	GameThumb.Image = "rbxthumb://type=GameIcon&id=" .. tostring(game.GameId) .. "&w=256&h=256"
	GameThumb.ZIndex = 5
	Instance.new("UICorner", GameThumb).CornerRadius = UDim.new(0, 8)

	local GameNameLbl = Instance.new("TextLabel", GameExecCard)
	GameNameLbl.Size = UDim2.new(1, -62, 0, 17)
	GameNameLbl.Position = UDim2.fromOffset(56, 9)
	GameNameLbl.BackgroundTransparency = 1
	GameNameLbl.Text = T("game") .. "  •  " .. T("detecting")
	GameNameLbl.TextColor3 = Config.TextPrimary
	GameNameLbl.Font = Enum.Font.GothamBold
	GameNameLbl.TextSize = 10.5
	GameNameLbl.TextXAlignment = TextAlign(true)
	GameNameLbl.TextTruncate = Enum.TextTruncate.AtEnd
	GameNameLbl.ZIndex = 5
	ApplyRedWhiteGradient(GameNameLbl, 50)

	local ExecutorLbl = Instance.new("TextLabel", GameExecCard)
	ExecutorLbl.Size = UDim2.new(1, -62, 0, 16)
	ExecutorLbl.Position = UDim2.fromOffset(56, 28)
	ExecutorLbl.BackgroundTransparency = 1
	ExecutorLbl.Text = T("executor") .. "  •  " .. T("detecting")
	ExecutorLbl.TextColor3 = Config.TextSecondary
	ExecutorLbl.Font = Enum.Font.GothamMedium
	ExecutorLbl.TextSize = 9
	ExecutorLbl.TextXAlignment = TextAlign(true)
	ExecutorLbl.TextTruncate = Enum.TextTruncate.AtEnd
	ExecutorLbl.ZIndex = 5

	local StatsGrid = Instance.new("Frame", DashboardPage)
	StatsGrid.Size = UDim2.new(1, -6, 0, 92)
	StatsGrid.BackgroundTransparency = 1
	StatsGrid.ZIndex = 4
	local GridLayout = Instance.new("UIGridLayout", StatsGrid)
	GridLayout.CellSize = UDim2.new(0.494, 0, 0, 43)
	GridLayout.CellPadding = UDim2.new(0.012, 0, 0, 6)
	GridLayout.SortOrder = Enum.SortOrder.LayoutOrder

	local _, PlayersVal = CreateStatBox(StatsGrid, T("playersMatch"), "0 / 0")
	local _, FriendsVal = CreateStatBox(StatsGrid, T("friendsServer"), "0")
	local _, PingVal    = CreateStatBox(StatsGrid, T("pingFps"), "0 ms | 0")
	local _, TimeVal    = CreateStatBox(StatsGrid, T("serverSession"), "00:00")

	local DiscordCard = Instance.new("Frame", DashboardPage)
	DiscordCard.Name = "CommunityServerCard"
	DiscordCard.Size = UDim2.new(1, -6, 0, 48)
	DiscordCard.BackgroundColor3 = Config.ContainerColor
	DiscordCard.BackgroundTransparency = 0.12
	DiscordCard.ZIndex = 4
	Instance.new("UICorner", DiscordCard).CornerRadius = UDim.new(0, 8)
	local dStroke = Instance.new("UIStroke", DiscordCard)
	dStroke.Thickness = 1.1
	dStroke.Transparency = 0.68
	ApplyRedWhiteGradient(dStroke, 70)

	CreateDrawnDiscordIcon(DiscordCard, UDim2.fromOffset(9, 16), 6)

	local DiscordTitle = Instance.new("TextLabel", DiscordCard)
	DiscordTitle.Size = UDim2.new(1, -124, 0, 16)
	DiscordTitle.Position = UDim2.fromOffset(36, 6)
	DiscordTitle.BackgroundTransparency = 1
	DiscordTitle.Text = T("community")
	DiscordTitle.TextColor3 = Config.TextPrimary
	DiscordTitle.Font = Enum.Font.GothamBold
	DiscordTitle.TextSize = 10.5
	DiscordTitle.TextXAlignment = TextAlign(true)
	DiscordTitle.ZIndex = 5
	ApplyRedWhiteGradient(DiscordTitle, 55)

	local DiscordSub = Instance.new("TextLabel", DiscordCard)
	DiscordSub.Size = UDim2.new(1, -124, 0, 15)
	DiscordSub.Position = UDim2.fromOffset(36, 25)
	DiscordSub.BackgroundTransparency = 1
	DiscordSub.Text = Config.DiscordInviteUrl
	DiscordSub.TextColor3 = Config.RedGlow
	DiscordSub.Font = Enum.Font.GothamMedium
	DiscordSub.TextSize = 8.5
	DiscordSub.TextXAlignment = TextAlign(true)
	DiscordSub.TextTruncate = Enum.TextTruncate.AtEnd
	DiscordSub.ZIndex = 5

	local CopyDiscordBtn = Instance.new("TextButton", DiscordCard)
	CopyDiscordBtn.Size = UDim2.fromOffset(74, 24)
	CopyDiscordBtn.Position = UDim2.new(1, -82, 0.5, -12)
	CopyDiscordBtn.BackgroundColor3 = Config.ContainerActive
	CopyDiscordBtn.Text = T("copyInvite")
	CopyDiscordBtn.TextColor3 = Config.TextPrimary
	CopyDiscordBtn.Font = Enum.Font.GothamBold
	CopyDiscordBtn.TextSize = 9
	CopyDiscordBtn.AutoButtonColor = false
	CopyDiscordBtn.ZIndex = 6
	Instance.new("UICorner", CopyDiscordBtn).CornerRadius = UDim.new(0, 6)
	ApplyRedWhiteGradient(CopyDiscordBtn, 65)
	CopyDiscordBtn.MouseButton1Click:Connect(function()
		if setclipboard then
			pcall(function() setclipboard(Config.DiscordInviteUrl) end)
		end
		CopyDiscordBtn.Text = T("copiedBang")
		task.delay(1.2, function()
			if CopyDiscordBtn and CopyDiscordBtn.Parent then
				CopyDiscordBtn.Text = T("copyInvite")
			end
		end)
	end)

	local SocialCard = Instance.new("Frame", DashboardPage)
	SocialCard.Name = "SocialMediaAccountsCard"
	SocialCard.Size = UDim2.new(1, -6, 0, 86)
	SocialCard.BackgroundColor3 = Config.ContainerColor
	SocialCard.BackgroundTransparency = 0.12
	SocialCard.ZIndex = 4
	Instance.new("UICorner", SocialCard).CornerRadius = UDim.new(0, 8)
	local socStroke = Instance.new("UIStroke", SocialCard)
	socStroke.Thickness = 1.1
	socStroke.Transparency = 0.68
	ApplyRedWhiteGradient(socStroke, 68)

	local SocialHeader = Instance.new("TextLabel", SocialCard)
	SocialHeader.Size = UDim2.new(1, -16, 0, 16)
	SocialHeader.Position = UDim2.fromOffset(9, 6)
	SocialHeader.BackgroundTransparency = 1
	SocialHeader.Text = T("socialTitle")
	SocialHeader.TextColor3 = Config.TextPrimary
	SocialHeader.Font = Enum.Font.GothamBold
	SocialHeader.TextSize = 9.5
	SocialHeader.TextXAlignment = TextAlign(true)
	SocialHeader.ZIndex = 5
	ApplyRedWhiteGradient(SocialHeader, 55)

	local function makeSocialRow(yPos, iconFn, labelText)
		local row = Instance.new("Frame", SocialCard)
		row.Size = UDim2.new(1, -16, 0, 27)
		row.Position = UDim2.fromOffset(8, yPos)
		row.BackgroundColor3 = Config.SidebarColor
		row.BackgroundTransparency = 0.2
		row.BorderSizePixel = 0
		row.ZIndex = 5
		Instance.new("UICorner", row).CornerRadius = UDim.new(0, 6)
		iconFn(row, UDim2.fromOffset(7, 4.5), 6)
		local lbl = Instance.new("TextLabel", row)
		lbl.Size = UDim2.new(1, -110, 1, 0)
		lbl.Position = UDim2.fromOffset(32, 0)
		lbl.BackgroundTransparency = 1
		lbl.Text = labelText
		lbl.TextColor3 = Config.TextPrimary
		lbl.Font = Enum.Font.GothamBold
		lbl.TextSize = 9.5
		lbl.TextXAlignment = TextAlign(true)
		lbl.TextTruncate = Enum.TextTruncate.AtEnd
		lbl.ZIndex = 6
		local status = Instance.new("TextLabel", row)
		status.Size = UDim2.fromOffset(64, 18)
		status.Position = UDim2.new(1, -70, 0.5, -9)
		status.BackgroundColor3 = Config.ContainerColor
		status.Text = T("soon")
		status.TextColor3 = Config.TextSecondary
		status.Font = Enum.Font.GothamBold
		status.TextSize = 8.5
		status.ZIndex = 6
		Instance.new("UICorner", status).CornerRadius = UDim.new(0, 5)
	end
	makeSocialRow(24, CreateDrawnTikTokIcon, "TikTok  •  " .. T("linkSoon"))
	makeSocialRow(54, CreateDrawnYouTubeIcon, "YouTube  •  " .. T("linkSoon"))

	local InformPanel = Instance.new("Frame", DashboardPage)
	InformPanel.Name = "AnnouncementPanel"
	InformPanel.Size = UDim2.new(1, -6, 0, 54)
	InformPanel.BackgroundColor3 = Config.ContainerColor
	InformPanel.BackgroundTransparency = 0.12
	InformPanel.ZIndex = 4
	Instance.new("UICorner", InformPanel).CornerRadius = UDim.new(0, 8)
	local infStroke = Instance.new("UIStroke", InformPanel)
	infStroke.Thickness = 1.1
	infStroke.Transparency = 0.65
	ApplyRedWhiteGradient(infStroke, 70)

	CreateDrawnMegaphoneIcon(InformPanel, UDim2.fromOffset(8, 8), 6)

	local InformHeader = Instance.new("TextLabel", InformPanel)
	InformHeader.Size = UDim2.new(1, -40, 0, 16)
	InformHeader.Position = UDim2.fromOffset(32, 7)
	InformHeader.BackgroundTransparency = 1
	InformHeader.Text = T("announcement")
	InformHeader.TextColor3 = Config.TextPrimary
	InformHeader.Font = Enum.Font.GothamBold
	InformHeader.TextSize = 9.5
	InformHeader.TextXAlignment = TextAlign(true)
	InformHeader.ZIndex = 5
	ApplyRedWhiteGradient(InformHeader, 55)

	local InformBody = Instance.new("TextLabel", InformPanel)
	InformBody.Size = UDim2.new(1, -18, 0, 18)
	InformBody.Position = UDim2.fromOffset(10, 27)
	InformBody.BackgroundTransparency = 1
	InformBody.Text = T("welcome", Config.Version)
	InformBody.TextColor3 = Config.TextSecondary
	InformBody.Font = Enum.Font.GothamMedium
	InformBody.TextSize = 9.5
	InformBody.TextXAlignment = TextAlign(true)
	InformBody.ZIndex = 5

	local DevCard = Instance.new("Frame", DashboardPage)
	DevCard.Name = "DeveloperCard"
	DevCard.Size = UDim2.new(1, -6, 0, 74)
	DevCard.BackgroundColor3 = Config.ContainerColor
	DevCard.BackgroundTransparency = 0.12
	DevCard.ZIndex = 4
	Instance.new("UICorner", DevCard).CornerRadius = UDim.new(0, 8)
	local devStroke = Instance.new("UIStroke", DevCard)
	devStroke.Thickness = 1.1
	devStroke.Transparency = 0.65
	ApplyRedWhiteGradient(devStroke, 65)

	local DevAvatar = Instance.new("ImageLabel", DevCard)
	DevAvatar.Size = UDim2.fromOffset(42, 42)
	DevAvatar.Position = UDim2.fromOffset(9, 9)
	DevAvatar.BackgroundColor3 = Config.SidebarColor
	DevAvatar.Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(Config.DeveloperUserId) .. "&w=150&h=150"
	DevAvatar.ZIndex = 5
	Instance.new("UICorner", DevAvatar).CornerRadius = UDim.new(1, 0)

	local DevHeader = Instance.new("TextLabel", DevCard)
	DevHeader.Size = UDim2.new(1, -138, 0, 15)
	DevHeader.Position = UDim2.fromOffset(58, 7)
	DevHeader.BackgroundTransparency = 1
	DevHeader.Text = T("developer") .. "  •  " .. T("loading")
	DevHeader.TextColor3 = Config.TextPrimary
	DevHeader.Font = Enum.Font.GothamBold
	DevHeader.TextSize = 10
	DevHeader.TextXAlignment = TextAlign(true)
	DevHeader.TextTruncate = Enum.TextTruncate.AtEnd
	DevHeader.ZIndex = 5
	ApplyRedWhiteGradient(DevHeader, 50)

	local DevLinkLbl = Instance.new("TextLabel", DevCard)
	DevLinkLbl.Size = UDim2.new(1, -138, 0, 13)
	DevLinkLbl.Position = UDim2.fromOffset(58, 22)
	DevLinkLbl.BackgroundTransparency = 1
	DevLinkLbl.Text = Config.DeveloperProfileUrl
	DevLinkLbl.TextColor3 = Config.RedGlow
	DevLinkLbl.Font = Enum.Font.GothamMedium
	DevLinkLbl.TextSize = 8
	DevLinkLbl.TextXAlignment = TextAlign(true)
	DevLinkLbl.TextTruncate = Enum.TextTruncate.AtEnd
	DevLinkLbl.ZIndex = 5

	local DevThanksLbl = Instance.new("TextLabel", DevCard)
	DevThanksLbl.Size = UDim2.new(1, -18, 0, 16)
	DevThanksLbl.Position = UDim2.fromOffset(9, 54)
	DevThanksLbl.BackgroundTransparency = 1
	DevThanksLbl.Text = T("followDev")
	DevThanksLbl.TextColor3 = Config.TextSecondary
	DevThanksLbl.Font = Enum.Font.GothamMedium
	DevThanksLbl.TextSize = 8.5
	DevThanksLbl.TextXAlignment = TextAlign(true)
	DevThanksLbl.TextTruncate = Enum.TextTruncate.AtEnd
	DevThanksLbl.ZIndex = 5

	local CopyDevBtn = Instance.new("TextButton", DevCard)
	CopyDevBtn.Size = UDim2.fromOffset(74, 24)
	CopyDevBtn.Position = UDim2.new(1, -82, 0, 12)
	CopyDevBtn.BackgroundColor3 = Config.ContainerActive
	CopyDevBtn.Text = T("copyProfile")
	CopyDevBtn.TextColor3 = Config.TextPrimary
	CopyDevBtn.Font = Enum.Font.GothamBold
	CopyDevBtn.TextSize = 9
	CopyDevBtn.AutoButtonColor = false
	CopyDevBtn.ZIndex = 5
	Instance.new("UICorner", CopyDevBtn).CornerRadius = UDim.new(0, 6)
	ApplyRedWhiteGradient(CopyDevBtn, 65)
	CopyDevBtn.MouseButton1Click:Connect(function()
		if setclipboard then pcall(function() setclipboard(Config.DeveloperProfileUrl) end) end
		CopyDevBtn.Text = T("copiedBang")
		task.delay(1.2, function()
			if CopyDevBtn and CopyDevBtn.Parent then CopyDevBtn.Text = T("copyProfile") end
		end)
	end)

	task.spawn(function()
		local ok, name = pcall(function() return Players:GetNameFromUserIdAsync(Config.DeveloperUserId) end)
		if ok and name and DevHeader and DevHeader.Parent then
			DevHeader.Text = T("developer") .. "  •  @" .. tostring(name) .. " (" .. tostring(Config.DeveloperUserId) .. ")"
		elseif DevHeader and DevHeader.Parent then
			DevHeader.Text = T("developer") .. "  •  ID: " .. tostring(Config.DeveloperUserId)
		end
	end)

	local lastResetClick = 0
	local ResetScriptBtn = CreateButton(DashboardPage, T("resetScript"), function()
		local now = os.clock()
		if now - lastResetClick <= 0.7 then
			lastResetClick = 0
			BuildRivalsHub()
		else
			lastResetClick = now
			ResetScriptBtn.Text = T("resetAgain")
			task.delay(0.7, function()
				if ResetScriptBtn and ResetScriptBtn.Parent and lastResetClick ~= 0 then
					lastResetClick = 0
					ResetScriptBtn.Text = T("resetScript")
				end
			end)
		end
	end)

	local startClock = os.clock()
	local fpsCounter, fpsTick = 0, os.clock()
	local currentFps = 60

	trackConn(RunService.RenderStepped:Connect(function()
		fpsCounter += 1
		local now = os.clock()
		if now - fpsTick >= 1 then
			currentFps = fpsCounter
			fpsCounter = 0
			fpsTick = now
		end
	end))

	task.spawn(function()
		while MainGui.Parent do
			task.wait(1)
			local allPlrs = Players:GetPlayers()
			local friendCount = 0
			for _, p in ipairs(allPlrs) do
				if p ~= LocalPlayer then
					local ok, isFriend = pcall(function() return LocalPlayer:IsFriendsWith(p.UserId) end)
					if ok and isFriend then friendCount += 1 end
				end
			end

			local ping = 0
			pcall(function() ping = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue()) end)

			local elapsed = math.floor(os.clock() - startClock)
			local mins = math.floor(elapsed / 60)
			local secs = elapsed % 60

			PlayersVal.Text = tostring(#allPlrs) .. " / " .. tostring(Players.MaxPlayers)
			FriendsVal.Text = tostring(friendCount)
			PingVal.Text = tostring(ping) .. " ms | " .. tostring(currentFps) .. " FPS"
			TimeVal.Text = string.format("%02d:%02d", mins, secs)
			MatchInfoLbl.Text = T("matchTeam") .. ": " .. (LocalPlayer.Team and LocalPlayer.Team.Name or T("lobby")) .. "  •  PlaceId: " .. tostring(game.PlaceId)
			if SettingsState.FPS then
				FpsWatermark.Text = string.format("FPS %d  •  %d ms", currentFps, ping)
			end
		end
	end))

	-- Loader toast (4 stages), shown after the language is chosen.
	local BottomRightToast = Instance.new("Frame", MainGui)
	BottomRightToast.Name = "BottomRightLoaderToast"
	BottomRightToast.Size = UDim2.fromOffset(268, 74)
	BottomRightToast.Position = UDim2.new(1, 290, 1, -18)
	BottomRightToast.AnchorPoint = Vector2.new(1, 1)
	BottomRightToast.BackgroundColor3 = Config.BgColor
	BottomRightToast.BackgroundTransparency = 1
	BottomRightToast.BorderSizePixel = 0
	BottomRightToast.ZIndex = 120
	Instance.new("UICorner", BottomRightToast).CornerRadius = UDim.new(0, 10)

	local toastScale = Instance.new("UIScale", BottomRightToast)
	toastScale.Scale = 0.88

	local toastStroke = Instance.new("UIStroke", BottomRightToast)
	toastStroke.Thickness = 1.6
	toastStroke.Transparency = 1
	ApplyRedWhiteGradient(toastStroke, 55)

	local ToastRBox = Instance.new("Frame", BottomRightToast)
	ToastRBox.Size = UDim2.fromOffset(42, 42)
	ToastRBox.Position = UDim2.fromOffset(11, 14)
	ToastRBox.BackgroundColor3 = Config.ContainerColor
	ToastRBox.BackgroundTransparency = 1
	ToastRBox.BorderSizePixel = 0
	ToastRBox.ZIndex = 121
	Instance.new("UICorner", ToastRBox).CornerRadius = UDim.new(0, 9)

	local toastRStroke = Instance.new("UIStroke", ToastRBox)
	toastRStroke.Thickness = 1.5
	toastRStroke.Transparency = 1
	ApplyRedWhiteGradient(toastRStroke, 150)

	local ToastRLetter = Instance.new("TextLabel", ToastRBox)
	ToastRLetter.Size = UDim2.fromScale(1, 1)
	ToastRLetter.BackgroundTransparency = 1
	ToastRLetter.Text = "R"
	ToastRLetter.TextColor3 = Config.TextPrimary
	ToastRLetter.TextTransparency = 1
	ToastRLetter.Font = Enum.Font.GothamBlack
	ToastRLetter.TextSize = 21
	ToastRLetter.ZIndex = 122
	ApplyRedWhiteGradient(ToastRLetter, 80)

	local ToastTitle = Instance.new("TextLabel", BottomRightToast)
	ToastTitle.Size = UDim2.new(1, -68, 0, 18)
	ToastTitle.Position = UDim2.fromOffset(61, 12)
	ToastTitle.BackgroundTransparency = 1
	ToastTitle.Text = "Rivals Hub • v" .. Config.Version
	ToastTitle.TextColor3 = Config.TextPrimary
	ToastTitle.TextTransparency = 1
	ToastTitle.Font = Enum.Font.GothamBold
	ToastTitle.TextSize = 11.5
	ToastTitle.TextXAlignment = Enum.TextXAlignment.Left
	ToastTitle.ZIndex = 122
	ApplyRedWhiteGradient(ToastTitle, 60)

	local ToastSub = Instance.new("TextLabel", BottomRightToast)
	ToastSub.Size = UDim2.new(1, -68, 0, 18)
	ToastSub.Position = UDim2.fromOffset(61, 32)
	ToastSub.BackgroundTransparency = 1
	ToastSub.Text = T("sub1")
	ToastSub.TextColor3 = Config.TextSecondary
	ToastSub.TextTransparency = 1
	ToastSub.Font = Enum.Font.GothamMedium
	ToastSub.TextSize = 9
	ToastSub.TextXAlignment = TextAlign(true)
	ToastSub.TextTruncate = Enum.TextTruncate.AtEnd
	ToastSub.ZIndex = 122

	local ToastStageLbl = Instance.new("TextLabel", BottomRightToast)
	ToastStageLbl.Size = UDim2.new(1, -68, 0, 12)
	ToastStageLbl.Position = UDim2.fromOffset(61, 48)
	ToastStageLbl.BackgroundTransparency = 1
	ToastStageLbl.Text = T("stage1")
	ToastStageLbl.TextColor3 = Config.RedGlow
	ToastStageLbl.TextTransparency = 1
	ToastStageLbl.Font = Enum.Font.GothamBold
	ToastStageLbl.TextSize = 7.5
	ToastStageLbl.TextXAlignment = TextAlign(true)
	ToastStageLbl.ZIndex = 122

	local ToastProgressTrack = Instance.new("Frame", BottomRightToast)
	ToastProgressTrack.Size = UDim2.new(1, -18, 0, 4)
	ToastProgressTrack.Position = UDim2.new(0, 9, 1, -8)
	ToastProgressTrack.BackgroundColor3 = Config.SidebarColor
	ToastProgressTrack.BackgroundTransparency = 1
	ToastProgressTrack.BorderSizePixel = 0
	ToastProgressTrack.ZIndex = 121
	Instance.new("UICorner", ToastProgressTrack).CornerRadius = UDim.new(1, 0)

	local ToastProgressFill = Instance.new("Frame", ToastProgressTrack)
	ToastProgressFill.Size = UDim2.new(0.08, 0, 1, 0)
	ToastProgressFill.BackgroundColor3 = Config.RedGlow
	ToastProgressFill.BackgroundTransparency = 1
	ToastProgressFill.BorderSizePixel = 0
	ToastProgressFill.ZIndex = 122
	Instance.new("UICorner", ToastProgressFill).CornerRadius = UDim.new(1, 0)
	ApplyRedWhiteGradient(ToastProgressFill, 90)

	task.spawn(function()
		local spinActive = true
		task.spawn(function()
			while spinActive and ToastRBox.Parent do
				local t = TweenService:Create(ToastRBox, TweenInfo.new(0.85, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
					Rotation = ToastRBox.Rotation + 360
				})
				t:Play()
				t.Completed:Wait()
			end
		end)

		TweenService:Create(BottomRightToast, TweenInfo.new(0.55, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
			Position = UDim2.new(1, -16, 1, -18),
			BackgroundTransparency = 0.06
		}):Play()
		TweenService:Create(toastScale, TweenInfo.new(0.55, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1.0}):Play()
		TweenService:Create(toastStroke, TweenInfo.new(0.5), {Transparency = 0.2}):Play()
		TweenService:Create(ToastRBox, TweenInfo.new(0.5), {BackgroundTransparency = 0.1}):Play()
		TweenService:Create(toastRStroke, TweenInfo.new(0.5), {Transparency = 0.15}):Play()
		TweenService:Create(ToastRLetter, TweenInfo.new(0.5), {TextTransparency = 0}):Play()
		TweenService:Create(ToastTitle, TweenInfo.new(0.5), {TextTransparency = 0}):Play()
		TweenService:Create(ToastSub, TweenInfo.new(0.5), {TextTransparency = 0}):Play()
		TweenService:Create(ToastStageLbl, TweenInfo.new(0.5), {TextTransparency = 0}):Play()
		TweenService:Create(ToastProgressTrack, TweenInfo.new(0.5), {BackgroundTransparency = 0.1}):Play()
		TweenService:Create(ToastProgressFill, TweenInfo.new(0.5), {BackgroundTransparency = 0}):Play()

		ToastStageLbl.Text = T("stage1")
		ToastSub.Text = T("sub1")
		TweenService:Create(ToastProgressFill, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			Size = UDim2.new(0.28, 0, 1, 0)
		}):Play()
		task.wait(1.15)

		local gameInfo = FetchGameInfo()
		GameNameLbl.Text = T("game") .. "  •  " .. gameInfo.Name
		GameThumb.Image = gameInfo.Thumbnail

		ToastStageLbl.Text = T("stage2")
		ToastSub.Text = T("sub2")
		TweenService:Create(ToastProgressFill, TweenInfo.new(1.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			Size = UDim2.new(0.58, 0, 1, 0)
		}):Play()
		task.wait(1.2)

		ToastStageLbl.Text = T("stage3")
		ToastSub.Text = T("sub3")
		local execName = DetectExecutor()
		ExecutorLbl.Text = T("executor") .. "  •  " .. execName
		TweenService:Create(ToastProgressFill, TweenInfo.new(1.0, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			Size = UDim2.new(0.85, 0, 1, 0)
		}):Play()
		task.wait(1.1)

		ToastStageLbl.Text = T("stage4")
		ToastSub.Text = T("sub4")
		TweenService:Create(ToastProgressFill, TweenInfo.new(0.65, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			Size = UDim2.new(1, 0, 1, 0)
		}):Play()
		task.wait(0.85)

		spinActive = false
		TweenService:Create(toastScale, TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {Scale = 0.9}):Play()
		local hideToast = TweenService:Create(BottomRightToast, TweenInfo.new(0.42, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
			Position = UDim2.new(1, 290, 1, -18),
			BackgroundTransparency = 1
		})
		hideToast:Play()
		hideToast.Completed:Wait()
		if BottomRightToast and BottomRightToast.Parent then BottomRightToast:Destroy() end

		MainFrame.Visible = true
		hubReady = true
		MainScale.Scale = 0.78
		TweenService:Create(MainScale, TweenInfo.new(0.58, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1.0}):Play()
	end)

	-- RightShift hides or shows the hub when the setting is on.
	trackConn(UserInputService.InputBegan:Connect(function(input, gameProcessed)
		if gameProcessed or not hubReady or not SettingsState.HideKey then return end
		if input.KeyCode ~= Enum.KeyCode.RightShift then return end
		if MainFrame.Visible then
			MainFrame.Visible = false
			TopPill.Visible = true
		else
			MainFrame.Visible = true
			TopPill.Visible = false
		end
	end))

	MinimizeBtn.MouseButton1Click:Connect(function()
		local shrink = TweenService:Create(MainScale, TweenInfo.new(0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {Scale = 0.88})
		shrink:Play()
		shrink.Completed:Connect(function()
			MainFrame.Visible = false
			TopPill.Visible = true
		end)
	end)

	TopPill.MouseButton1Click:Connect(function()
		MainFrame.Visible = true
		TopPill.Visible = false
		MainScale.Scale = 0.88
		TweenService:Create(MainScale, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1.0}):Play()
	end)

	CloseBtn.MouseButton1Click:Connect(function()
		cleanupMainFeatures()
		local closeAnim = TweenService:Create(MainScale, TweenInfo.new(0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {Scale = 0.8})
		closeAnim:Play()
		closeAnim.Completed:Connect(function() MainGui:Destroy() end)
	end)

	MakeDraggable(MainFrame)
	MakeDraggable(TopPill)
end

-- Language selection screen: shown before the hub and its loader.
local function ShowLanguageSelect()
	local old = PlayerGui:FindFirstChild("RivalsLanguageUI")
	if old then old:Destroy() end

	local gui = Instance.new("ScreenGui")
	gui.Name = "RivalsLanguageUI"
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = 150
	gui.Parent = PlayerGui

	local dim = Instance.new("Frame", gui)
	dim.Size = UDim2.fromScale(1, 1)
	dim.BackgroundColor3 = Color3.new(0, 0, 0)
	dim.BackgroundTransparency = 0.45
	dim.BorderSizePixel = 0

	local card = Instance.new("Frame", gui)
	card.Size = UDim2.fromOffset(330, 316)
	card.AnchorPoint = Vector2.new(0.5, 0.5)
	card.Position = UDim2.fromScale(0.5, 0.5)
	card.BackgroundColor3 = Config.BgColor
	card.BorderSizePixel = 0
	makeRound(card, 12)
	local cardScale = Instance.new("UIScale", card)
	cardScale.Scale = 0.85
	local cardStroke = Instance.new("UIStroke", card)
	cardStroke.Thickness = 1.6
	ApplyRedWhiteGradient(cardStroke, 40)
	TweenService:Create(cardScale, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()

	local title = Instance.new("TextLabel", card)
	title.Size = UDim2.new(1, 0, 0, 26)
	title.Position = UDim2.fromOffset(0, 18)
	title.BackgroundTransparency = 1
	title.Text = "RIVALS HUB"
	title.TextColor3 = Config.TextPrimary
	title.Font = Enum.Font.GothamBlack
	title.TextSize = 18
	ApplyRedWhiteGradient(title, 50)

	local subtitle = Instance.new("TextLabel", card)
	subtitle.Size = UDim2.new(1, 0, 0, 14)
	subtitle.Position = UDim2.fromOffset(0, 44)
	subtitle.BackgroundTransparency = 1
	subtitle.Text = "Language  •  Dil  •  اللغة"
	subtitle.TextColor3 = Config.TextSecondary
	subtitle.Font = Enum.Font.GothamMedium
	subtitle.TextSize = 9.5

	local selected = 1
	local buttons = {}
	local paint
	for i, opt in ipairs(LanguageOptions) do
		local btn = Instance.new("TextButton", card)
		btn.Size = UDim2.new(1, -40, 0, 44)
		btn.Position = UDim2.fromOffset(20, 70 + (i - 1) * 54)
		btn.BackgroundColor3 = Config.ContainerColor
		btn.Text = ""
		btn.AutoButtonColor = false
		makeRound(btn, 8)
		local btnStroke = Instance.new("UIStroke", btn)
		btnStroke.Color = Config.RedGlow
		btnStroke.Thickness = 1.5
		btnStroke.Transparency = 1

		local badge = Instance.new("TextLabel", btn)
		badge.Size = UDim2.fromOffset(34, 26)
		badge.Position = UDim2.new(0, 9, 0.5, -13)
		badge.BackgroundColor3 = Config.SidebarColor
		badge.Text = opt.badge
		badge.TextColor3 = Config.TextPrimary
		badge.Font = Enum.Font.GothamBlack
		badge.TextSize = 10
		makeRound(badge, 6)

		local name = Instance.new("TextLabel", btn)
		name.Size = UDim2.new(1, -66, 1, 0)
		name.Position = UDim2.fromOffset(54, 0)
		name.BackgroundTransparency = 1
		name.Text = opt.label
		name.TextColor3 = Config.TextPrimary
		name.Font = Enum.Font.GothamBold
		name.TextSize = 12
		name.TextXAlignment = Enum.TextXAlignment.Left

		buttons[i] = {btn = btn, stroke = btnStroke}
		btn.MouseButton1Click:Connect(function()
			selected = i
			paint()
		end)
	end

	local hint = Instance.new("TextLabel", card)
	hint.Size = UDim2.new(1, -40, 0, 18)
	hint.Position = UDim2.fromOffset(20, 240)
	hint.BackgroundTransparency = 1
	hint.TextColor3 = Config.TextSecondary
	hint.Font = Enum.Font.GothamMedium
	hint.TextSize = 10

	local continueBtn = Instance.new("TextButton", card)
	continueBtn.Size = UDim2.new(1, -40, 0, 32)
	continueBtn.Position = UDim2.new(0, 20, 1, -44)
	continueBtn.BackgroundColor3 = Config.ContainerActive
	continueBtn.TextColor3 = Config.TextPrimary
	continueBtn.Font = Enum.Font.GothamBold
	continueBtn.TextSize = 11
	continueBtn.AutoButtonColor = false
	makeRound(continueBtn, 6)
	ApplyRedWhiteGradient(continueBtn, 65)

	paint = function()
		local opt = LanguageOptions[selected]
		hint.Text = Strings.chooseLang[opt.code]
		continueBtn.Text = Strings.continueBtn[opt.code]
		for i, b in ipairs(buttons) do
			local active = (i == selected)
			b.stroke.Transparency = active and 0 or 1
			b.btn.BackgroundColor3 = active and Config.ContainerActive or Config.ContainerColor
		end
	end

	continueBtn.MouseButton1Click:Connect(function()
		CurrentLang = LanguageOptions[selected].code
		TweenService:Create(cardScale, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {Scale = 0.85}):Play()
		task.delay(0.3, function()
			if gui.Parent then gui:Destroy() end
			BuildRivalsHub()
		end)
	end)

	paint()
end

local okStart, startErr = pcall(ShowLanguageSelect)
if not okStart then
	warn("[Rivals Hub] Could not start: " .. tostring(startErr))
end
