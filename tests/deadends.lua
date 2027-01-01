-- Places where a player once got stuck, lost a step, or was sent the wrong way.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level, Client.faction = 20, "Alliance"
local ns = Client:Load(root)
local bag = {}
ns.Compat.BagCounts = function() return bag end
-- Two lands with the sea between them.
local place = ns.Compat.PlaceWorldPos
local EAST = { [1429] = true, [1433] = true, [1453] = true, [1448] = true, [1452] = true }
ns.Compat.PlaceWorldPos = function(mapId, x, y)
	local _, wx, wy = place(mapId, x, y)
	return EAST[mapId] and 0 or 1, wx, wy
end
Client.map, Client.x, Client.y = 1429, 0.9, 0.1
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end

-- Every step needs something that can finish it.
local inert
for i = 1, #ns.guides do
	local guide = ns:EnsureParsed(ns.guides[i])
	for s = 1, #guide.steps do
		local step = guide.steps[s]
		if not step.confirm and not step.gotoPoint and not step.destPoint and not step.drop and #ns:StepQuestEntries(step) == 0 then
			inert = inert or guide.id .. " " .. s
		end
	end
end
check("no step is without an end", not inert, inert)

local function route(id, text, low, high)
	ns:RegisterGuide({ id = id, title = id, minLevel = low or 1, maxLevel = high or 60, text = text })
	return ns:EnsureParsed(ns.guidesById[id])
end
local real = ns.FindSuggestedGuide
local function start(id, level)
	Client.level, Client.done, Client.log = level or 20, {}, {}
	ns.char.confirmed, ns.char.skipped = {}, {}
	ns.char.currentGuideId, ns.char.followGuideId, ns.char.currentStep = id, id, 1
	ns.char.manualHold, ns.char.previewOnly, ns.char.autoSync = false, false, true
	ns.FindSuggestedGuide = function() return ns.guidesById[id] end
	Client:Fire("QUEST_LOG_UPDATE")
end
local function at() return ns.char.currentStep end
local function go(map, x, y)
	Client.map, Client.x, Client.y = map, x / 100, y / 100
	Client:Fire("ZONE_CHANGED_NEW_AREA")
	Client:Fire("QUEST_LOG_UPDATE")
end

-- A cave is not a flight path.
local cave = route("cave", "step\naccept 1\ngoto 1448 36.00 55.00\nstep\nquest 1\ngoto 1448 36.50 55.20\nvia 1448 36.00 54.00 Cave\nstep\nturnin 1\ngoto 1448 51.00 82.00\nstep\naccept 2\ngoto 1452 50.00 50.00")
start("cave")
Client:Accept(1)
go(1448, 30, 50)
check("the cave step comes", at() == 2, at())
ns:GetNavPoint()
local knows = ns.Flights.Knows
ns.Flights.Knows = function() return true end
Client:Fire("QUEST_LOG_UPDATE")
check("a known flight master next to it does not finish it", at() == 2, at())
ns.Flights.Knows = knows
go(1452, 50, 50)
check("and it stays when the player is on the next map", at() == 2, at())

-- The tower stands on a map the route comes back to.
route("tower", "step\nzeppelin 1448 60.00 50.00\ngoto 1433 50.00 10.00\nstep\naccept 1\ngoto 1448 61.00 50.00\nstep\naccept 2\ngoto 1433 50.00 50.00")
start("tower")
go(1429, 50, 50)
check("the way to the tower is shown", at() == 1, at())
go(1433, 20, 20)
check("and still is on the map of the tower", at() == 1, at())

-- Reading another route, then following again.
route("mine", "step\naccept 51\ngoto 1429 50.00 50.00\nstep\nturnin 51\ngoto 1429 51.00 50.00", 18, 24)
route("far", "step\naccept 61\ngoto 1448 50.00 50.00", 50, 55)
start("mine")
ns.FindSuggestedGuide = real
ns:LoadGuide("far", true)
check("a far route is only read", ns.char.previewOnly and ns.char.followGuideId == "mine", ns.char.followGuideId)
ns:ResumeFollow()
check("Follow leads back to the route", ns.char.currentGuideId == "mine", ns.char.currentGuideId)
ns:LoadGuide("far", true)
ns:SyncProgress("level")
check("so does a new level", ns.char.currentGuideId == "mine", ns.char.currentGuideId)

-- A route picked from the list is followed.
ns:PickGuide("mine")
Client:Accept(51)
Client:Fire("QUEST_LOG_UPDATE")
check("a picked route moves on", at() == 2 and not ns.char.manualHold, at())
ns:PickGuide("far")
check("a far one is still only read", ns.char.previewOnly and ns.char.manualHold)

-- Home over the sea by hearthstone.
route("sea", "step\nboat 1439 30.00 40.00\ngoto 1429 80.00 80.00\nstep\naccept 3\ngoto 1439 35.00 40.00\nstep\nturnin 3\ngoto 1439 36.00 40.00")
start("sea")
go(1439, 30, 40)
check("the boat is behind on the far side", at() == 2, at())
Client:Accept(3)
Client:Fire("QUEST_LOG_UPDATE")
check("the quest over there is next", at() == 3, at())
go(1429, 40, 40)
check("back over the sea the boat is shown again", at() == 1, at())
local view = ns.Card:Describe()
check("and the card names it", ns:GetNavPoint() and ns:GetNavPoint().mapId == 1429, view.text)
go(1439, 30, 40)
check("after it the route goes on", at() == 3, at())

-- A hunt left out.
route("hunt", "step\naccept 1\ngoto 1429 10.00 10.00\nstep\nkill 1\ngoto 1429 30.00 10.00\nstep\nturnin 1\ngoto 1429 10.00 10.00\nstep\naccept 2\ngoto 1429 50.00 50.00")
start("hunt")
go(1429, 90, 10)
Client:Accept(1)
Client:Fire("QUEST_LOG_UPDATE")
ns:SkipCurrentStep()
check("a skipped hunt takes its turn-in along", at() == 4, at())
Client:Finish(1)
Client:Fire("QUEST_LOG_UPDATE")
check("done after all, it is handed in", at() == 3, at())

-- Things that went with the quest.
route("thing", "step\naccept 2\ngoto 1429 50.00 50.00\nstep\ncarry 555\nquest 2\ngoto 1429 60.00 60.00\nstep\nkill 2\ngoto 1429 65.00 60.00\nstep\nturnin 2\ngoto 1429 50.00 50.00")
start("thing")
Client:Accept(2)
bag = { [555] = 1 }
Client:Fire("BAG_UPDATE_DELAYED")
Client:Fire("QUEST_LOG_UPDATE")
check("with the thing in the bags its step is over", at() == 3, at())
bag, Client.log = {}, {}
Client:Fire("QUEST_REMOVED", 2)
Client:Accept(2)
Client:Fire("QUEST_LOG_UPDATE")
check("after giving the quest up it is fetched again", at() == 2, at())

-- Another quest took its place.
route("closed", "step\nunless 901\naccept 902\ngoto 1429 50.00 50.00\nstep\nturnin 901\ngoto 1429 50.00 50.00")
start("closed")
ns.db.autoQuest = "both"
local open = ns.AutoQuest:Wanted(902, "accept")
Client:Accept(901)
Client:Fire("QUEST_LOG_UPDATE")
check("a closed offer is not taken", not ns.AutoQuest:Wanted(902, "accept"), open)

-- Without auto-sync.
start("hunt")
ns:SetAutoSync(false)
Client:Accept(1)
Client:Fire("QUEST_LOG_UPDATE")
ns:MovePlan(1)
check("one press of Next does not stop the card", not ns.char.manualHold)
Client:Finish(1) Client:TurnIn(1)
Client:Fire("QUEST_LOG_UPDATE")
check("it still moves on", at() == 4, at())
ns:MovePlan(-1)
check("a finished step can still be read", ns.char.manualHold and at() == 3, at())
check("no errors", #Client.errors == 0, Client.errors[1])
os.exit(failed == 0 and 0 or 1)
