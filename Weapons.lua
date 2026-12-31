-- Weapon masters: what this character can still learn to wield, who teaches it, and the way there.

local ADDON, ns = ...

ns.Weapons = {}
local Weapons = ns.Weapons
local Compat = ns.Compat
local L = ns.L

local AXE, AXE2, MACE, MACE2, POLEARM, SWORD, SWORD2 = 196, 197, 198, 199, 200, 201, 202
local STAFF, BOW, GUN, DAGGER, THROWN, CROSSBOW, FIST = 227, 264, 266, 1180, 2567, 5011, 15590

local NAMES = {
	[AXE] = "One-Handed Axes", [AXE2] = "Two-Handed Axes", [MACE] = "One-Handed Maces", [MACE2] = "Two-Handed Maces",
	[POLEARM] = "Polearms", [SWORD] = "One-Handed Swords", [SWORD2] = "Two-Handed Swords", [STAFF] = "Staves", [BOW] = "Bows",
	[GUN] = "Guns", [DAGGER] = "Daggers", [THROWN] = "Thrown", [CROSSBOW] = "Crossbows", [FIST] = "Fist Weapons",
}

-- In copper. Polearms wait for level 20.
local COST, POLEARM_COST, POLEARM_LEVEL = 1000, 10000, 20

-- What a class may learn. The two-handed weapons of a shaman come from a talent, not from a master.
local CLASS = {
	warrior = { AXE, AXE2, MACE, MACE2, POLEARM, SWORD, SWORD2, STAFF, BOW, GUN, DAGGER, THROWN, CROSSBOW, FIST },
	paladin = { AXE, AXE2, MACE, MACE2, POLEARM, SWORD, SWORD2 },
	hunter = { AXE, AXE2, POLEARM, SWORD, SWORD2, STAFF, BOW, GUN, DAGGER, THROWN, CROSSBOW, FIST },
	rogue = { MACE, SWORD, BOW, GUN, DAGGER, THROWN, CROSSBOW, FIST },
	priest = { MACE, STAFF, DAGGER },
	shaman = { AXE, MACE, STAFF, DAGGER, FIST },
	mage = { SWORD, STAFF, DAGGER },
	warlock = { SWORD, STAFF, DAGGER },
	druid = { MACE, MACE2, STAFF, DAGGER, FIST },
}

local MASTERS = {
	{ name = "Woo Ping", faction = "Alliance", mapId = 1453, x = 63.88, y = 69.09, town = "Stormwind", teaches = { SWORD, SWORD2, DAGGER, STAFF, POLEARM, CROSSBOW } },
	{ name = "Buliwyf Stonehand", faction = "Alliance", mapId = 1455, x = 61.17, y = 89.52, town = "Ironforge", teaches = { AXE, AXE2, MACE, MACE2, FIST, GUN } },
	{ name = "Bixi Wobblebonk", faction = "Alliance", mapId = 1455, x = 62.23, y = 89.62, town = "Ironforge", teaches = { DAGGER, CROSSBOW, THROWN } },
	{ name = "Ilyenia Moonfire", faction = "Alliance", mapId = 1457, x = 57.56, y = 46.73, town = "Darnassus", teaches = { DAGGER, STAFF, FIST, BOW, THROWN } },
	{ name = "Hanashi", faction = "Horde", mapId = 1454, x = 81.53, y = 19.63, town = "Orgrimmar", teaches = { AXE, AXE2, STAFF, BOW, THROWN } },
	{ name = "Sayoc", faction = "Horde", mapId = 1454, x = 81.70, y = 19.55, town = "Orgrimmar", teaches = { AXE, AXE2, DAGGER, FIST, BOW, THROWN } },
	{ name = "Ansekhwa", faction = "Horde", mapId = 1456, x = 40.93, y = 62.73, town = "Thunder Bluff", teaches = { MACE, MACE2, STAFF, GUN } },
	{ name = "Archibald", faction = "Horde", mapId = 1458, x = 57.31, y = 32.77, town = "Undercity", teaches = { SWORD, SWORD2, DAGGER, POLEARM, CROSSBOW } },
}

local SECONDS = 10

local function costOf(id)
	return id == POLEARM and POLEARM_COST or COST
end

-- What is missing, by spell. Nil when the game does not say: every class starts with a weapon, so knowing none means no answer.
function Weapons:Missing()
	local time, level = GetTime(), ns:PlayerLevel()
	local kept = self.kept
	if kept and kept.level == level and time - kept.time < SECONDS then
		return kept.missing, kept.count
	end
	local missing, count, known = {}, 0, 0
	for _, id in ipairs(CLASS[(Compat.PlayerClass() or ""):lower()] or {}) do
		if Compat.SpellKnown(id) then
			known = known + 1
		elseif id ~= POLEARM or level >= POLEARM_LEVEL then
			missing[id], count = true, count + 1
		end
	end
	if known == 0 then
		missing, count = nil, 0
	end
	self.kept = { time = time, level = level, missing = missing, count = count }
	return missing, count
end

function Weapons:Stale()
	self.kept, self.masters = nil, nil
end

-- What one master still teaches this character, and what all of it costs.
function Weapons:Lesson(master)
	local missing = self:Missing()
	local names, cost = {}, 0
	for _, id in ipairs(missing and master.teaches or {}) do
		if missing[id] then
			local info = Compat.SpellInfo(id)
			names[#names + 1] = info and info.name or L[NAMES[id]]
			cost = cost + costOf(id)
		end
	end
	return #names > 0 and table.concat(names, ", ") or nil, cost
end

-- Every master with something to teach, the one reached soonest first.
function Weapons:Masters()
	local time = GetTime()
	if self.masters and time - self.masters.time < SECONDS then
		return self.masters
	end
	local list = { time = time }
	for _, master in ipairs(MASTERS) do
		local lesson, cost = self:Lesson(master)
		if lesson and ns.Trainers:Suits(master) then
			local yards = ns.Trainers:Distance(master)
			local plan = ns.Trips:Plan(master)
			list[#list + 1] = { master = master, lesson = lesson, cost = cost, yards = yards, seconds = plan and plan.seconds or 100000 + yards }
		end
	end
	table.sort(list, function(a, b)
		if a.seconds ~= b.seconds then
			return a.seconds < b.seconds
		end
		return a.master.name < b.master.name
	end)
	self.masters = list
	return list
end

-- Said only in the city of a master, and only with the money for one lesson.
function Weapons:Need()
	local _, count = self:Missing()
	if count == 0 or (Compat.Money() or 0) < COST then
		return nil
	end
	local mapId = Compat.PlayerMap()
	for _, master in ipairs(MASTERS) do
		if master.mapId == mapId and ns.Trainers:Suits(master) and not (ns.nav and ns.nav.kind == "weapon" and ns.nav.name == master.name) then
			local lesson, cost = self:Lesson(master)
			if lesson then
				return {
					id = "weapon", about = master.name, card = true, icon = "Interface\\Icons\\INV_Sword_04",
					text = L["%s teaches you new weapons: %s."]:format(master.name, lesson),
					detail = L["About %s"]:format(ns:FormatMoney(cost)),
					action = "weapon", target = master,
				}
			end
		end
	end
	return nil
end

function Weapons:Go(master)
	local lesson, cost = self:Lesson(master)
	ns.nav = { kind = "weapon", name = master.name, town = master.town, mapId = master.mapId, x = master.x, y = master.y, master = master }
	if lesson then
		ns:Print(L["Guiding to %s in %s. Training costs %s."]:format(master.name, master.town, L["about %s"]:format(ns:FormatMoney(cost))))
	else
		ns:Print(L["Guiding to %s in %s."]:format(master.name, master.town))
	end
	ns:RequestRefresh()
end

-- Everything this master teaches is learned, so the errand is over.
local function learned()
	Weapons:Stale()
	local nav = ns.nav
	if nav and nav.kind == "weapon" and Weapons:Missing() and not Weapons:Lesson(nav.master) then
		ns:ClearTrainerNav()
		ns:RequestRefresh()
	end
end

for _, event in ipairs({ "SKILL_LINES_CHANGED", "LEARNED_SPELL_IN_TAB", "SPELLS_CHANGED", "TRAINER_CLOSED" }) do
	ns.Events:On(event, learned)
end
