-- A hunt with several places: the nearest with work left, then on to the next when it runs dry.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level = 6
local ns = Client:Load(root)
ns:RegisterGuide({ id = "test", title = "Test", minLevel = 1, maxLevel = 60, text = [[
step
note Gather okra and snouts.
collect 1
goto 1429 50.00 50.00 Okra
also 1429 60.00 50.00 Snout
also 1429 70.00 50.00 Okra, Snout
step
note Light the towers.
collect 2
goto 1429 50.00 50.00
also 1429 55.00 50.00
also 1429 60.00 50.00
each
step
note One place.
collect 3
goto 1429 20.00 20.00
step
note The doll.
collect 4
goto 1429 30.00 50.00 Doll
step
note The locket.
collect 4
goto 1429 40.00 50.00 Locket
step
note Fill the bowl.
collect 5
carry 77 2
goto 1429 45.00 50.00
step
note Use the bowl.
collect 5
goto 1429 46.00 50.00
]] })
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local guide = ns:EnsureParsed(ns.guidesById.test)
local herbs, towers, single = guide.steps[1], guide.steps[2], guide.steps[3]
local objectives = {}
-- The log is the game's; only the counts matter here.
ns.Quest.Scan = function(self) self.objectives = objectives end
ns.Quest.objectives = objectives
local function count(quest, list)
	objectives[quest] = {}
	for i, o in ipairs(list) do
		objectives[quest][i] = { text = o[1], fulfilled = o[2], required = o[3], finished = o[2] >= o[3] }
	end
end
local function stand(x) Client.map, Client.x, Client.y = 1429, x / 100, 0.5 end
local function pass(step, seconds)
	local point
	for _ = 1, seconds do Client.clock = (Client.clock or 0) + 1 point = ns:StepPoint(step) end
	return point.x
end

count(9, { { "Ann's Note: 0/1", 0, 1 }, { "Bob's Note: 0/1", 0, 1 } })
local both = { "Ann's Note: 0/1", "Bob's Note: 0/1" }
local function goals(x, names) return table.concat(ns:GoalsHere({ quest = 9, gotoPoint = { targets = names }, index = x }, both), " ") end
check("a stop shows only its own goal", goals(1, { "Bob's Note" }) == "Bob's Note: 0/1", goals(1, { "Bob's Note" }))
check("a name the game does not know hides nothing", goals(1, { "Cal" }) == table.concat(both, " "))
check("no names, all goals", goals(1) == table.concat(both, " "))
check("a talk looks like a talk", ns:DescribeStep({ quest = 9, action = "collect", speak = true, notes = { "Ask." }, tips = {} }).icon:find("Gossip", 1, true) ~= nil)

check("the first place stays the step's own", herbs.gotoPoint.x == 50 and #herbs.spots == 3)
check("a plain step has no list", single.spots == nil and ns:StepPoint(single) == single.gotoPoint)
count(1, { { "Okra: 0/5", 0, 5 }, { "Snout: 0/5", 0, 5 } })
stand(58)
check("nearest place first", pass(herbs, 1) == 60, pass(herbs, 1))
stand(56)
check("no swinging between two", pass(herbs, 2) == 60)
stand(50.5)
check("a much closer place wins", pass(herbs, 2) == 50)
check("stays while the time is not up", pass(herbs, 100) == 50)
count(1, { { "Okra: 1/5", 1, 5 }, { "Snout: 0/5", 0, 5 } })
check("a gain starts the wait again", pass(herbs, 100) == 50)
check("moves on when nothing is gained", pass(herbs, 40) == 60)
check("other places are listed", #ns:OtherSpots(herbs) == 2, #ns:OtherSpots(herbs))
count(1, { { "Okra: 5/5", 5, 5 }, { "Snout: 0/5", 0, 5 } })
stand(50)
check("a place whose job is done is left", pass(herbs, 1) == 60, pass(herbs, 1))
check("and leaves the map", #ns:OtherSpots(herbs) == 1)
stand(60)
pass(herbs, 1)
check("next one after a dry spell", pass(herbs, 125) == 70)
stand(70)
check("and back round after the last", pass(herbs, 130) == 60)

count(2, { { "Towers lit: 0/3", 0, 3 } })
stand(50)
check("first tower", pass(towers, 1) == 50)
count(2, { { "Towers lit: 1/3", 1, 3 } })
check("a lit tower is done", pass(towers, 1) == 55)
stand(55)
pass(towers, 1)
count(2, { { "Towers lit: 2/3", 2, 3 } })
check("then the last", pass(towers, 1) == 60)

-- One quest, one step for each thing: the first is over when its own thing is held.
local doll, locket, bowl = guide.steps[4], guide.steps[5], guide.steps[6]
local onQuest = ns.Quest.IsOnQuest
ns.Quest.IsOnQuest = function(_, id) return id == 4 or id == 5 end
count(4, { { "Doll: 0/1", 0, 1 }, { "Locket: 0/1", 0, 1 } })
check("nothing held, nothing done", not ns:IsStepComplete(doll, guide) and ns:IsStickyHunt(doll, guide))
count(4, { { "Doll: 1/1", 1, 1 }, { "Locket: 0/1", 0, 1 } })
check("its own thing ends a step", ns:IsStepComplete(doll, guide) and not ns:IsStickyHunt(doll, guide))
check("the other goes on", not ns:IsStepComplete(locket, guide))
count(4, { { "Boneca: 1/1", 1, 1 }, { "Medalhao: 0/1", 0, 1 } })
check("a name the log does not show changes nothing", not ns:IsStepComplete(doll, guide))
count(5, { { "Talisman: 0/1", 0, 1 } })
local bags = { [77] = 1 }
ns.Compat.BagCounts = function() return bags end
check("one of two is not enough", not ns:IsStepComplete(bowl, guide))
bags = { [77] = 2 }
check("things in the bags end a step", ns:IsStepComplete(bowl, guide))
bags = {}
check("and using them up does not bring it back", ns:IsStepComplete(bowl, guide) and not ns:IsStickyHunt(bowl, guide))
check("the hunt after it is open", not ns:IsStepComplete(guide.steps[7], guide))
ns.Quest.IsOnQuest = onQuest
Client.map = 1
check("a point even with no distance", ns:StepPoint(towers) ~= nil)
print(failed == 0 and "PASS" or failed .. " FAILED")
os.exit(failed == 0 and 0 or 1)
