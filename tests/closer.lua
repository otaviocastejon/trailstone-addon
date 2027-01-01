-- A hunt at hand comes before one across the map, and a quest the route never asked for still gets its way shown.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level = 6
local ns = Client:Load(root)
ns:RegisterGuide({ id = "test", title = "Test", minLevel = 1, maxLevel = 60, text = [[
step
note Far pumpkins.
collect 1
goto 1429 20.00 50.00
step
note Branches here.
collect 2
goto 1429 58.00 50.00
step
note A strong one here.
kill 3
goto 1429 60.00 50.00
step
note Bring a friend.
group
kill 4
goto 1429 60.00 50.00
step
note Scarlets, if you took them.
held
kill 5
goto 1429 22.00 50.00
step
note Report it.
held
turnin 5
goto 1429 60.00 52.00
step
note Take six.
optional
accept 6
goto 1429 60.00 52.00
step
note The end.
confirm
]] })
local levels = { [3] = 10 }
C_QuestLog.GetQuestDifficultyLevel = function(id) return levels[id] or 6 end
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local guide = ns:EnsureParsed(ns.guidesById.test)
ns.char.currentGuideId, ns.char.followGuideId, ns.char.currentStep = "test", "test", 1
ns.FindSuggestedGuide = function() return guide end
-- One percent of this map is 40 yards.
local function at(x, y)
	Client.map, Client.x, Client.y = 1429, x / 100, y / 100
	ns:SyncProgress("sync")
	return ns.char.currentStep
end

Client:Accept(1)
Client:Accept(3)
Client:Accept(4)
check("nothing easier close by: the far hunt stays", at(60, 50) == 1, at(60, 50))
Client:Accept(2)
check("the hunt at hand comes first", at(60, 50) == 2, at(60, 50))
check("and is kept while it goes on", at(56, 50) == 2)
Client:Finish(2)
check("then the far one", at(58, 50) == 1, at(58, 50))
Client:TurnIn(2)

check("a quest not taken is not on the list", not ns:IsStepVisible(guide.steps[5]) and not ns:IsStepVisible(guide.steps[6]))
Client:Finish(1)
Client:TurnIn(1)
Client:Fire("QUEST_LOG_UPDATE")
ns:SetStepSkipped(guide.steps[3], guide, true)
ns:SetStepSkipped(guide.steps[4], guide, true)
local before = at(60, 50)
check("so the route goes past it", before == 7, before)
Client:Accept(5)
check("once taken, its hunt is shown", at(60, 50) == 5, at(60, 50))
check("it does not count as walking past an offer", ns:RouteProgress(guide).last < 7, ns:RouteProgress(guide).last)
Client:Finish(5)
check("then where to hand it in", at(60, 50) == 6, at(60, 50))
Client:TurnIn(5)
check("and the route goes on", at(60, 50) == 7, at(60, 50))
for i = 1, #Client.errors do check("no errors", false, Client.errors[i]) end
print(failed == 0 and "PASS" or failed .. " FAILED")
os.exit(failed == 0 and 0 or 1)
