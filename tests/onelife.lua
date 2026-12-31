-- Hardcore care: one life, so no second-life advice, no group quests by surprise, and a word before a hard fight.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level = 20
local ns = Client:Load(root)
ns:RegisterGuide({ id = "test", title = "Test", minLevel = 18, maxLevel = 25, text = [[
step
kill 1
goto 1429 50.00 50.00
step
kill 2
group
goto 1429 60.00 50.00
]] })
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local Compat = ns.Compat
local guide = ns:EnsureParsed(ns.guidesById.test)
ns.FindSuggestedGuide = function() return guide end
ns.char.currentGuideId, ns.char.followGuideId, ns.char.currentStep = "test", "test", 1
Client:Accept(1) Client:Accept(2)
Compat.QuestLevel = function() return 23 end
Compat.LowestDurabilityPct = function() return 100 end
Compat.FreeBagSlots = function() return 9 end
local function need(id)
	for _, n in ipairs(ns:GetNeeds()) do if n.id == id then return n end end
end
local function offers(kind)
	for _, s in ipairs(ns.Viewer:Services()) do if s.kind == kind then return true end end
	return false
end
check("a normal realm changes nothing", not ns:OneLife() and not need("risky") and offers("spirit") and not ns:IsStepSkipped(guide.steps[2], guide))
C_GameRules = { IsHardcoreActive = function() return true end }
check("a Hardcore realm is noticed", ns:OneLife())
check("a hard quest gets a warning on the card", need("risky") and need("risky").card)
check("group quests are left out", ns:IsStepSkipped(guide.steps[2], guide))
ns:ChooseGroup(2, "do")
check("unless the player wants them", not ns:IsStepSkipped(guide.steps[2], guide))
check("no spirit healer", not offers("spirit"))
Compat.QuestLevel = function() return 21 end
check("a fair quest gets none", not need("risky"))
Compat.IsDead, Compat.IsGhost = function() return true end, function() return true end
ns:UpdateDeathNav()
check("no arrow to a corpse", ns.nav == nil)
check("a plain goodbye", ns.Card:Describe().text:find("one life", 1, true) and not ns.Card:Describe().button)
ns.char.hardcore = "off"
check("the setting wins", not ns:OneLife())
check("no errors", #Client.errors == 0, Client.errors[1])
os.exit(failed == 0 and 0 or 1)
