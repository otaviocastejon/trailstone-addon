-- Riding: from which level, what it costs, who teaches this race, and how much money is missing.

local ADDON, ns = ...

ns.Riding = {}
local Riding = ns.Riding
local Compat = ns.Compat
local L = ns.L

local LEVEL, COST = 40, 1000000
local FAST_LEVEL, FAST_COST = 60, 10000000
local APPRENTICE, JOURNEYMAN, SKILL = 33388, 33391, 762
-- The horses of the class quests: warlock, then paladins of both sides.
local CLASS_MOUNTS = { 5784, 13819, 34769 }
local SECONDS = 10
-- Said this many levels early, so the money is not spent on something else. The Services page says it sooner.
local EARLY, LISTED = 2, 10

-- By race. A trainer of another race wants a long reputation first.
local TEACHERS = {
	human = { name = "Randal Hunter", mapId = 1429, x = 84.32, y = 64.87, town = "Eastvale Logging Camp" },
	nightelf = { name = "Jartsam", mapId = 1457, x = 38.69, y = 15.84, town = "Darnassus" },
	dwarf = { name = "Ultham Ironhorn", mapId = 1426, x = 63.67, y = 50.14, town = "Amberstill Ranch" },
	gnome = { name = "Binjy Featherwhistle", mapId = 1426, x = 49.15, y = 48.13, town = "Steelgrill's Depot" },
	orc = { name = "Kildar", mapId = 1454, x = 69.41, y = 13.10, town = "Orgrimmar" },
	troll = { name = "Xar'Ti", mapId = 1411, x = 55.28, y = 75.49, town = "Sen'jin Village" },
	tauren = { name = "Kar Stormsinger", mapId = 1412, x = 46.79, y = 61.97, town = "Bloodhoof Village" },
	scourge = { name = "Velma Warnam", mapId = 1420, x = 60.08, y = 52.57, town = "Brill" },
	skyborne = { name = "Genn Fairweather", mapId = 2521, x = 53.80, y = 81.30, town = "Fairweather Stables" },
}

function Riding:Teacher()
	local race = Compat.PlayerRace() or ""
	return TEACHERS[race] or race:find("skyborne", 1, true) and TEACHERS.skyborne or nil
end

-- A character seen on a mount can ride, whatever the spell list says.
function Riding:Known()
	if ns.char.rides then
		return true
	end
	if Compat.IsMounted() and not Compat.OnTaxi() then
		ns.char.rides = true
		return true
	end
	local time = GetTime()
	if self.asked and time - self.asked < SECONDS then
		return false
	end
	self.asked = time
	local line = Compat.SkillLineByID(SKILL)
	local known = Compat.SpellKnown(APPRENTICE) or Compat.SpellKnown(JOURNEYMAN) or (line and (line.rank or 0) > 0)
	for i = 1, #CLASS_MOUNTS do
		known = known or Compat.SpellKnown(CLASS_MOUNTS[i])
	end
	ns.char.rides = known and true or nil
	return ns.char.rides or false
end

-- The lesson that is next: its level, its price, and what the purse lacks for it.
function Riding:Lesson()
	local level, cost = LEVEL, COST
	if self:Known() then
		-- Without the first spell on the list, the game may not show the second one either.
		if not Compat.SpellKnown(APPRENTICE) or Compat.SpellKnown(JOURNEYMAN) then
			return nil
		end
		level, cost = FAST_LEVEL, FAST_COST
	end
	local class = (Compat.PlayerClass() or ""):lower()
	return {
		level = level, cost = cost, short = math.max(0, cost - (Compat.Money() or 0)), teacher = self:Teacher(),
		free = level == LEVEL and (class == "paladin" or class == "warlock"), fast = level == FAST_LEVEL,
	}
end

-- What to put on the Services page, from ten levels before.
function Riding:Listed()
	local lesson = self:Lesson()
	return lesson and lesson.teacher and not lesson.free and ns:PlayerLevel() >= lesson.level - LISTED and lesson or nil
end

function Riding:Need()
	local lesson, level = self:Lesson(), ns:PlayerLevel()
	if not lesson or not lesson.teacher or level < lesson.level - (lesson.fast and 0 or EARLY) or (ns.nav and ns.nav.kind == "ride") then
		return nil
	end
	local open = level >= lesson.level
	local need = { id = "ride", about = lesson.level .. (open and lesson.short == 0 and " now" or ""), icon = "Interface\\Icons\\Ability_Mount_RidingHorse" }
	if lesson.free then
		if not open then
			return nil
		end
		need.text, need.card = L["A class quest gives you a mount and teaches you to ride, for free. Ask your class trainer."], true
	elseif lesson.short > 0 then
		need.text = L["Riding opens at level %d and costs %s. You still need %s."]:format(lesson.level, ns:FormatMoney(lesson.cost), ns:FormatMoney(lesson.short))
	elseif open then
		need.text = lesson.fast and L["%s in %s teaches you to ride faster."]:format(lesson.teacher.name, lesson.teacher.town)
			or L["%s in %s teaches you to ride. The first mount comes with it."]:format(lesson.teacher.name, lesson.teacher.town)
		need.detail, need.card, need.action, need.target = L["About %s"]:format(ns:FormatMoney(lesson.cost)), true, "ride", lesson.teacher
	else
		return nil
	end
	return need
end

function Riding:Go()
	local lesson, teacher = self:Lesson(), self:Teacher()
	if not lesson or not teacher then
		return
	end
	ns.nav = { kind = "ride", name = teacher.name, town = teacher.town, mapId = teacher.mapId, x = teacher.x, y = teacher.y }
	ns:Print(L["Guiding to %s in %s. Training costs %s."]:format(teacher.name, teacher.town, L["about %s"]:format(ns:FormatMoney(lesson.cost))))
	ns:RequestRefresh()
end

-- The errand is over once the lesson is learned.
local function learned()
	Riding.asked = nil
	local nav = ns.nav
	if nav and nav.kind == "ride" then
		local lesson = Riding:Lesson()
		if not lesson or lesson.level > ns:PlayerLevel() then
			ns:ClearTrainerNav()
			ns:RequestRefresh()
		end
	end
end

for _, event in ipairs({ "SKILL_LINES_CHANGED", "LEARNED_SPELL_IN_TAB", "SPELLS_CHANGED", "TRAINER_CLOSED" }) do
	ns.Events:On(event, learned)
end
