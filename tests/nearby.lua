-- One line about held work close by. It never moves the arrow by itself, and a click comes back to the route.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level = 6
local ns = Client:Load(root)
ns:RegisterGuide({ id = "test", title = "Test", minLevel = 1, maxLevel = 60, text = [[
step
note Kill the wolves.
kill 1
goto 1429 50.00 50.00
step
note Second stop.
kill 2
goto 1429 10.00 10.00
step
note Third stop.
kill 3
goto 1429 12.00 60.00
step
note Pick flowers.
collect 4
goto 1429 60.00 50.00
step
note Hand in to Bob.
turnin 5
goto 1429 60.50 50.00
step
note In the mine.
kill 6
via 1429 80.00 50.00 Mine
goto 1429 80.00 54.00
step
note Not yet held.
kill 7
goto 1429 90.00 90.00
step
note Far end.
kill 8
goto 1429 5.00 95.00
]] })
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
local inside = false
function IsIndoors() return inside end
for _, id in ipairs({ 1, 2, 3, 4, 5, 6, 8 }) do Client:Accept(id) end
-- One percent of this map is 40 yards.
local function at(x, y)
	Client.map, Client.x, Client.y = 1429, x / 100, y / 100
	ns.Nearby:Look()
	local need = ns.Card:Describe().need
	return need and need.id == "nearby" and need.target.index or nil
end
local need
local function skipLeft() return ns.char.skipped and next(ns.char.skipped) ~= nil end

check("following the first step", ns.char.currentStep == 1, ns.char.currentStep)
check("nothing close, no line", at(30, 30) == nil)
check("the step in hand is not repeated", at(50, 50) == nil)
check("the next two are on the card already", at(10, 10) == nil and at(12, 60) == nil)
check("a held hunt close by is named", at(59, 50) == 4, at(59, 50))
check("a hand-in that is not ready is not", at(61.9, 50) == 4)
check("the step has not moved", ns.char.currentStep == 1)
check("it stays a little past the edge", at(57.5, 50) == 4, at(57.5, 50))
check("and then goes", at(56, 50) == nil)
check("the edge is 80 yards", at(57.5, 50) == nil)
Client:Finish(5)
check("a ready hand-in comes first", at(59, 50) == 5, at(59, 50))
check("and says so", ns.Card:Describe().need.text == "Close by: hand in Quest 5.", ns.Card:Describe().need.text)
check("a quest not held is never named", at(90, 90) == nil)
check("above the mine is not close", at(80, 54) == nil)
check("its mouth is", at(80, 51) == 6)
inside = true
at(30, 30)
check("so is the inside", at(80, 53) == 6)
inside = false

at(59, 50)
Client.combat = true
need = ns.Card:Describe().need
check("quiet in a fight", not (need and need.id == "nearby") and at(59, 50) == nil, need and need.id)
Client.combat = false
local durability = ns.Compat.LowestDurabilityPct
ns.Compat.LowestDurabilityPct = function() return 20 end
at(59, 50)
check("worn gear comes first", ns.Card:Describe().need.id == "repair")
ns.Compat.LowestDurabilityPct = durability
ns.db.showAdvice = false
check("off with the advice", at(59, 50) == nil)
ns.db.showAdvice = true

at(59, 50)
need = ns.Card:Describe().need
ns:RunAction(need.action, need.target)
check("a click takes it on", ns.char.currentStep == 5, ns.char.currentStep)
check("the arrow follows", ns:GetNavPoint().x == 60.5)
check("with a way back", ns.Card:Describe().action == "follow")
Client.x = 0.40
Client:Fire("QUEST_LOG_UPDATE")
check("walking off does not drop it", ns.char.currentStep == 5)
Client:TurnIn(5)
check("done, the route goes on where it was", ns.char.currentStep == 1, ns.char.currentStep)
check("nothing was skipped", not skipLeft())

ns.char.currentStep = 2
at(80, 51)
need = ns.Card:Describe().need
ns:RunAction(need.action, need.target)
check("a hunt can be taken on", ns.char.currentStep == 6, ns.char.currentStep)
ns:ResumeFollow()
check("back to route returns to the hunt before it", ns.char.currentStep == 2, ns.char.currentStep)
at(80, 51)
need = ns.Card:Describe().need
ns:RunAction(need.action, need.target)
Client:Finish(6)
check("a finished hunt returns there too", ns.char.currentStep == 2, ns.char.currentStep)
ns:SetStep(3)
check("no line while looking ahead", at(80, 51) == nil)
for i = 1, #Client.errors do check("no errors", false, Client.errors[i]) end
print(failed == 0 and "PASS" or failed .. " FAILED")
os.exit(failed == 0 and 0 or 1)
