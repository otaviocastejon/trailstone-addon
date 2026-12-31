-- A hunt far above the character is said on the card, once per route, and never in front of what cannot wait.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level = 20
local ns = Client:Load(root)
local text = [[
step
accept 3
goto 1429 40.00 50.00
step
kill 1
collect 2
goto 1429 50.00 50.00
step
turnin 1
goto 1429 60.00 50.00
step
kill 4
goto 1429 60.00 50.00
]]
ns:RegisterGuide({ id = "test", title = "Test", minLevel = 18, maxLevel = 25, text = text })
ns:RegisterGuide({ id = "other", title = "Other", minLevel = 18, maxLevel = 25, text = text })
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local Compat = ns.Compat
local levels, gear = { 21, 25, 30, 29 }, 100
Compat.QuestLevel = function(id) return levels[id] end
Compat.LowestDurabilityPct = function() return gear end
Compat.FreeBagSlots = function() return 9 end
Compat.JunkInBags = function() return 0, 0 end
ns.Skills.Count = function() return 1 end
ns.ClassQuests.Need = function() return nil end
Client:Accept(1) Client:Accept(2) Client:Accept(4)
local function on(id, index)
	local guide = ns:EnsureParsed(ns.guidesById[id])
	ns.GetCurrentGuide = function() return guide end
	ns.GetLiveGuide = function() return guide end
	ns.GetCurrentStep = function() return guide.steps[index], guide end
	ns.GetLiveStep = ns.GetCurrentStep
	ns.char.currentGuideId, ns.char.followGuideId, ns.char.currentStep = id, id, index
end
local function risky()
	for _, n in ipairs(ns:GetNeeds()) do if n.id == "risky" then return n end end
end

on("test", 2)
local need = ns:GetNeed(true)
check("the card says it to everyone", need and need.id == "risky" and need.quiet, need and need.id)
check("with the hardest quest of the step", need.text:find("Level 25 quest, and you are 20", 1, true), need.text)
Client.level = 21
check("four levels are fine", not risky())
Client.level = 20
levels[2] = nil
check("a level the game does not tell is no warning", not risky())
levels[2] = 25
on("test", 1)
check("taking a quest is no fight", not risky())
on("test", 3)
check("nor is handing one in", not risky())
on("test", 2)
gear = 20
check("worn gear comes first", ns:GetNeed(true).id == "repair", ns:GetNeed(true).id)
gear = 100
local flights = ns.Flights.Need
ns.Flights.Need = function() return { id = "flight", card = true, text = "x" } end
check("and a flight master in passing", ns:GetNeed(true).id == "flight", ns:GetNeed(true).id)
ns.Flights.Need = flights

check("it can be waved off", ns.Reminders:CanHide(need))
ns.Reminders:Hide(need)
local function quiet() local n = ns:GetNeed(true) return not n or n.id ~= "risky" end
check("and it is gone", quiet())
Client.level = 19
check("another level does not bring it back", risky() and quiet())
on("test", 4)
check("nor does the next hard hunt of the route", risky() and quiet())
on("other", 2)
check("another route says it once more", not quiet())
ns.Reminders:SetOff("level", true)
check("the kind can be turned off", quiet())
ns.Reminders:SetOff("level", false)

ns.char.hardcore = "on"
Client.level = 20
on("test", 2)
need = risky()
check("one life warns louder, for each quest", ns:OneLife() and not quiet() and not need.quiet and need.about == 2, need and need.about)
ns.Reminders:Hide(need)
check("waved off, this quest is quiet", quiet())
on("test", 4)
check("but the next one is not", not quiet())
Client.level = 27
check("two levels are enough then", risky() ~= nil)
Client:Finish(4)
check("a finished hunt is no danger", not risky())
check("no errors", #Client.errors == 0, Client.errors[1])
os.exit(failed == 0 and 0 or 1)
