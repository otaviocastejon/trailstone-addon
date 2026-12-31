-- Every skin knows every role, and going through the skins makes nothing new.
local Client = dofile("tests/client.lua")
Client.level, Client.class, Client.classFile = 24, "Mage", "MAGE"
Client.race, Client.raceFile, Client.faction, Client.map = "Orc", "Orc", "Horde", 1454
local made = 0
function CreateColor(r, g, b, a) made = made + 1 return { r = r, g = g, b = b, a = a } end
function GetLocale() return "enUS" end
local ns = Client:Load(".")
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
Client:Fire("PLAYER_ENTERING_WORLD")
local wrong = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then wrong = wrong + 1 end
end
local Skin = ns.Skin

local first = Skin.skins[1].colors
for _, skin in ipairs(Skin.skins) do
	local missing = {}
	for role in pairs(first) do if not skin.colors[role] then missing[#missing + 1] = role end end
	for role in pairs(skin.colors) do if not first[role] then missing[#missing + 1] = "extra " .. role end end
	check(skin.name .. " has the same roles as the first", #missing == 0, table.concat(missing, " "))
	for role in pairs(skin.style and skin.style.fades or {}) do
		if not skin.colors[role] then missing[#missing + 1] = role end
	end
	check(skin.name .. " fades only roles it has", #missing == 0, table.concat(missing, " "))
end

-- Contrast, as the eye takes it: 4.5 to 1 for anything to be read.
local function light(c)
	local sum = 0
	for i, part in ipairs({ 0.2126, 0.7152, 0.0722 }) do
		local v = c[i]
		sum = sum + part * (v <= 0.03928 and v / 12.92 or ((v + 0.055) / 1.055) ^ 2.4)
	end
	return sum
end
local function contrast(a, b)
	local x, y = light(a), light(b)
	return (math.max(x, y) + 0.05) / (math.min(x, y) + 0.05)
end
-- What a color becomes over a ground, and a ground over the world behind the window.
local function over(top, under)
	local a, out = top[4] or 1, {}
	for i = 1, 3 do out[i] = top[i] * a + under[i] * (1 - a) end
	return out
end
local PAIRS = { { "text", "bg" }, { "text", "current" }, { "soft", "current" }, { "muted", "current" }, { "muted", "inset" }, { "past", "bg" },
	{ "accent", "current" }, { "done", "current" }, { "warn", "current" }, { "buttonText", "button" }, { "buttonText", "buttonHover" },
	{ "headText", "header" }, { "headMuted", "header" }, { "headWarn", "header" }, { "title", "header" }, { "quest", "current" }, { "quest", "bg" },
	{ "primaryText", "primary" }, { "primaryText", "primaryHover" } }
for _, skin in ipairs(Skin.skins) do
	for _, pair in ipairs(PAIRS) do
		for name, world in pairs({ night = { 0, 0, 0 }, snow = { 1, 1, 1 } }) do
			local bg, fades = skin.colors.bg, skin.style.fades
			local thin = fades.bg and fades.bg.alpha or bg[4] or 1
			local ground = over({ bg[1], bg[2], bg[3], thin }, world)
			if pair[2] ~= "bg" then ground = over(skin.colors[pair[2]], ground) end
			local ratio = contrast(skin.colors[pair[1]], ground)
			if ratio < 4.5 then check(("%s: %s on %s can be read in %s"):format(skin.name, pair[1], pair[2], name), false, ("%.1f"):format(ratio)) end
		end
	end
end

ns.Viewer:Open("guide")
for _, tab in ipairs({ "trainers", "professions", "dungeons", "guides", "guide" }) do ns.Viewer:Open(tab) end
ns.Config:Toggle()
ns.SkillsWindow:ShowNow()
local function round() for _, skin in ipairs(Skin.skins) do ns:SetSkin(skin.id) end end
round()
local widgets, colors = #Client.frames, made
for _ = 1, 10 do round() end
check("ten rounds of skins make no new widgets", #Client.frames == widgets, #Client.frames - widgets)
check("nor new colors", made == colors, made - colors)
ns:SetSkin("night")
local line = ns.Viewer.frame.skinRings[1][1].color
check("the line around a window is as faint as the skin says", math.abs(line[4] - Skin.colors.border[4]) < 0.001, line[4])
local shadow = ns.Viewer.frame.skinRings[4][1].color
check("and the shadow outside it too", math.abs(shadow[4] - 0.2 * Skin.colors.shade[4]) < 0.001, shadow[4])
ns:SetSkin("no such skin")
check("Forest is gone, and who had it gets Night", (function() ns:SetSkin("forest") return ns.db.skin end)() == "night", ns.db.skin)
ns:SetSkin("no such skin")
check("an unknown skin becomes Night", ns.db.skin == "night", ns.db.skin)

check("Ember is gone, and who had it gets Classic", (function() ns:SetSkin("ember") return ns.db.skin end)() == "classic", ns.db.skin)
check("Classic draws its rim", ns.Viewer.frame.skinArt.shown and ns.Viewer.frame.skinArt.backdrop and true)
ns:SetSkin("night")
check("Night takes it away again", not ns.Viewer.frame.skinArt.shown)

check("Parchment is gone, and who had it gets Journal", (function() ns:SetSkin("parchment") return ns.db.skin end)() == "journal", ns.db.skin)
check("Journal sets only names in its book letters", TrailstoneHead:GetFont():find("MORPHEUS") and not TrailstoneBody:GetFont():find("MORPHEUS"))
ns:SetSkin("night")

-- Pixel: the accent is the class's own color, light enough to read, and only Latin letters get its font.
local CLASSES = { WARRIOR = { 0.78, 0.61, 0.43 }, SHAMAN = { 0, 0.44, 0.87 }, WARLOCK = { 0.53, 0.53, 0.93 }, PRIEST = { 1, 1, 1 }, ROGUE = { 1, 0.96, 0.41 } }
C_ClassColor = { GetClassColor = function(file) local c = CLASSES[file] return c and { r = c[1], g = c[2], b = c[3] } end }
for file in pairs(CLASSES) do
	Client.classFile = file
	ns:SetSkin("pixel")
	for _, ground in ipairs({ "current", "buttonHover", "button" }) do
		local ratio = contrast(Skin.colors.accent, Skin.colors[ground])
		check("Pixel: " .. file .. " can be read on " .. ground, ratio >= 4.5, ratio)
	end
end
check("Pixel sets its own letters", TrailstoneBody:GetFont() == "Fonts\\ARIALN.TTF", TrailstoneBody:GetFont())
local tongue = GetLocale
function GetLocale() return "ruRU" end
ns:SetSkin("pixel")
check("a Russian client keeps the game's letters", TrailstoneBody:GetFont() ~= "Fonts\\ARIALN.TTF", TrailstoneBody:GetFont())
GetLocale = tongue
ns:SetSkin("night")
check("Night gives them back", TrailstoneBody:GetFont() ~= "Fonts\\ARIALN.TTF" and Skin.fontAdd == 0)
check("and its own blue", Skin.colors.accent[1] == Skin.skins[1].colors.accent[1])

-- Each block belongs to Skin.lua. Windows do not crop pictures or paint their own marks.
for _, file in ipairs({ "Card.lua", "Viewer.lua", "SkillsWindow.lua", "Config.lua", "Crossroads.lua", "Reminders.lua", "Report.lua" }) do
	for line in io.lines(file) do
		if line:find("SetTexCoord", 1, true) or line:find("Skin.current ==", 1, true) then check(file .. " leaves drawing to the skin", false, line) end
	end
end
check("no errors", #Client.errors == 0, Client.errors[1])
os.exit(wrong == 0 and 0 or 1)
