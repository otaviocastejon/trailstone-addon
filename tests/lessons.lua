-- Lessons at the class trainer: what quests, books, and pets teach is never one, and an open trainer has the last word.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level, Client.faction, Client.race, Client.raceFile, Client.class, Client.classFile = 21, "Horde", "Undead", "Scourge", "Priest", "PRIEST"
local ns = Client:Load(root)
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local known = {}
ns.Compat.SpellKnown = function(id) return known[id] or false end
ns.Compat.HasSpellRank = function(id) return known[id] or false end
local function list()
	ns.Skills:Invalidate()
	local names = {}
	for _, skill in ipairs(ns.Skills:Pending()) do names[#names + 1] = skill.name .. " " .. (skill.rank or "") end
	table.sort(names)
	return table.concat(names, ", ")
end
local function learn(class, level, except)
	known = {}
	for _, row in ipairs(ns.ClassSpells[class]) do
		if row.level <= level and not (except and except[row.id]) then known[row.id] = true end
	end
end

learn("priest", 21, { [1277324] = true })
check("Dark Sacrifice comes from a quest", list() == "", list())
learn("priest", 21, { [1277324] = true, [9578] = true })
check("a real lesson is still told", list():find("^Fade") ~= nil, list())
learn("priest", 21, { [2652] = true, [19261] = true })
check("a higher rank waits for the quest", list() == "", list())
learn("priest", 21, { [6346] = true })
check("an Undead is taught Fear Ward", list():find("Fear Ward", 1, true) ~= nil, list())

-- At the trainer.
local rows, filter = {}, true
C_Trainer = { GetTrainerType = function() return 0 end }
function GetNumTrainerServices() return #rows end
function GetTrainerServiceInfo(i) return unpack(rows[i]) end
function GetTrainerServiceTypeFilter() return filter end
rows = { { "Portal: Undercity", "", "unavailable" } }
check("a trainer of other things says nothing", list() ~= "", list())
rows = { { "Smite", "Rank 4", "unavailable" } }
filter = false
check("nor one whose lessons are hidden", list() ~= "", list())
filter = true
check("the own trainer has nothing now", list() == "", list())
rows = {}
check("and that holds after the talk", list() == "", list())
Client.level = 22
Client:Fire("PLAYER_LEVEL_UP", 22)
check("until the next level", list():find("Fear Ward", 1, true) ~= nil, list())

Client.class, Client.classFile, Client.level = "Rogue", "ROGUE", 30
ns.Compat.PlayerClass = function() return "rogue" end
learn("rogue", 30, { [8681] = true, [3420] = true, [5763] = true, [8687] = true, [2835] = true })
check("poisons wait for their quest", list() == "", list())
known[8681] = true
check("then the trainer has them", list():find("Crippling Poison", 1, true) and list():find("Instant Poison", 1, true), list())

ns.Compat.PlayerClass = function() return "warlock" end
Client.level = 60
known = {}
for _, row in ipairs(ns.ClassSpells.warlock) do if row.cost then known[row.id] = true end end
check("what a demon learns is no lesson", list() == "", list())
check("no errors", #Client.errors == 0, Client.errors[1])
os.exit(failed == 0 and 0 or 1)
