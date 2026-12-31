-- Another language: every line is covered, its blanks match the English ones, and nothing relies on English names.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
function GetLocale() return "ptBR" end
Client.level, Client.class, Client.classFile = 6, "Ladino", "ROGUE"
Client.race, Client.raceFile, Client.faction, Client.map = "Morto-vivo", "Scourge", "Horde", 1420
local ns = Client:Load(root)
local L = ns.L

local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local function keysOf(path)
	local keys = {}
	for line in io.lines(root .. "/Locales/" .. path) do
		local key, value = line:gsub("\r", ""):match('^L%["(.-)"%] = "(.*)"$')
		if key then keys[key] = value end
	end
	return keys
end
local function blanks(text)
	local list = {}
	for mark in text:gsub("%%%%", ""):gmatch("%%[%d%.]*%a") do list[#list + 1] = mark end
	return table.concat(list, " ")
end
local english, other = keysOf("enUS.lua"), keysOf("ptBR.lua")
local wrong
for key, value in pairs(other) do
	if blanks(key) ~= blanks(value) then wrong = key end
end
check("the blanks match", wrong == nil, wrong)

-- Names and commands stay as they are. Everything that reads like a sentence must be there.
local same = { ["Trailstone"] = 1, ["%d %s"] = 1, ["%s. %s"] = 1, ["%d-%d"] = 1, ["OK"] = 1, ["Normal"] = 1, ["Ankh"] = 1, ["Total"] = 1, ["Pixel"] = 1 }
local names = {}
for _, file in ipairs({ "Trainers.lua", "Advice.lua" }) do
	for line in io.lines(root .. "/" .. file) do
		line = line:gsub('L%["[^"]*"%]', "")
		for name in line:gmatch('"([^"]+)"') do names[name] = true end
	end
end
local missing = {}
for key in pairs(english) do
	if not other[key] and not same[key] and not key:find("^/trailstone") and (key:find("%%") or key:find("%.$") or not names[key]) then
		missing[#missing + 1] = key
	end
end
table.sort(missing)
check("nothing is left in English", #missing == 0, table.concat(missing, " | "))

-- Choices in the settings and the report are looked up by their names.
local choices = {}
for _, file in ipairs({ "Core.lua", "AutoQuest.lua", "Combat.lua", "Report.lua", "Skin.lua", "Config.lua" }) do
	for line in io.lines(root .. "/" .. file) do
		local name = line:match('{ id = "[^"]+", name = "([^"]+)"')
		if name and L[name] == name and name ~= "Auto" and name ~= "Normal" then choices[#choices + 1] = name end
	end
end
check("every choice is translated", #choices == 0, table.concat(choices, ", "))

local spells = { [1752] = "Golpe Sinistro" }
C_Spell = { GetSpellInfo = function(id) return { name = spells[id] or ("Feitico " .. id), iconID = 1, spellID = id } end }
local rows, sinister = ns.ClassSpells.rogue, nil
for i = 1, #rows do
	if rows[i].name == "Sinister Strike" then
		spells[rows[i].id] = "Golpe Sinistro"
		if tostring(rows[i].rank):find("2") then sinister = rows[i] end
	end
end
Enum = { SpellBookSpellBank = { Player = 0 }, SpellBookItemType = { FutureSpell = 2 } }
C_SpellBook = {
	GetNumSpellBookSkillLines = function() return 1 end,
	GetSpellBookSkillLineInfo = function() return { itemIndexOffset = 0, numSpellBookItems = 1 } end,
	GetSpellBookItemInfo = function() return { itemType = 1, spellID = 999999, name = "Golpe Sinistro", subName = "Grau 3" } end,
}
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
check("a known rank is known in any language", sinister and ns.Compat.HasSpellRank(sinister.id, sinister.name, sinister.rank) == true)

local guide, step = ns:GetCurrentGuide()
for i = 1, #guide.steps do
	local s = guide.steps[i]
	if s.action == "turnin" and s.notes and s.notes[1] then step = s break end
end
C_QuestLog.GetTitleForQuestID = function() return "Campos de Pesar" end
wipe(ns.Quest.titles)
local written, say = step.notes[1], ns.Say
ns.Say = function(self, text) return text end
local info = ns:DescribeStep(step)
check("the game's quest name leads", info.text == "Entregue Campos de Pesar", info.text)
check("the note goes under it", info.detail == written, info.detail)
ns.Say = say
info = ns:DescribeStep(step)
check("a translated note leads", info.text == say(ns, written) and info.text ~= written, info.text)
ns:HandleSlash("")
ns:HandleSlash("profession")
ns:HandleSlash("config")
check("no errors", #Client.errors == 0, Client.errors[1])

function GetLocale() return "enUS" end
ns.Say = function(self, text) return text end
info = ns:DescribeStep(step)
check("in English the note leads", info.text == written, info.text)
os.exit(failed == 0 and 0 or 1)
