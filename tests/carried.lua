-- Quests nobody on the road ahead will finish, and what level a route expects.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level = 20
local ns = Client:Load(root)
local function route(id, low, high, text)
	ns:RegisterGuide({ id = id, title = id, minLevel = low, maxLevel = high, text = text })
end
local steps = {}
for i = 1, 11 do steps[i] = ("step\nnote Stop %d.\naccept %d\ngoto 1429 %d.00 50.00"):format(i, 990000 + i, i * 8) end
route("old", 5, 12, "\nstep\nturnin 990101\ngoto 1429 50.00 50.00\n")
route("now", 20, 30, "\n" .. table.concat(steps, "\n") .. "\nstep\nturnin 990102\ngoto 1429 95.00 50.00\n")
route("later", 30, 40, "\nstep\nturnin 990103\ngoto 1429 50.00 50.00\n")
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local guide = ns:EnsureParsed(ns.guidesById.now)
ns.char.currentGuideId, ns.char.followGuideId, ns.char.currentStep = "now", "now", 1
ns.FindSuggestedGuide = function() return guide end
for _, id in ipairs({ 990101, 990102, 990103, 990104 }) do Client:Accept(id) end
ns.char.currentGuideId, ns.char.followGuideId, ns.char.currentStep = "now", "now", 1
local why = {}
for _, item in ipairs(ns.Carried:List()) do why[item.quest] = item.text end
check("a quest of a route behind", why[990101] == "From old, which is behind you.", why[990101])
check("a quest of this route is fine", why[990102] == nil, why[990102])
check("a quest of a later route is fine", why[990103] == nil, why[990103])
check("a quest no route knows", why[990104] == "No route uses it.", why[990104])

ns.Viewer:Open("guide")
local head = ns.Viewer.carriedHead
check("the window has one folded line", head:IsShown() and head.text:GetText() == "+  2 quests you carry are not on your way" and not head.list:IsShown(), head.text:GetText())
head:GetScript("OnClick")()
check("it unfolds", head.list:IsShown() and head.list:GetText():find("which is behind you", 1, true))
Client:TurnIn(990101) Client:TurnIn(990104)
ns.Viewer:Update()
check("and leaves when nothing is left", not head:IsShown())

local function need(id)
	for _, n in ipairs(ns:GetNeeds()) do if n.id == id then return n end end
end
ns.char.currentStep = 1
check("on time, no word", ns:ExpectedLevel() == 20 and not need("behind") and not need("ahead"), ns:ExpectedLevel())
Client.level = 17
check("three levels behind", need("behind") ~= nil)
Client.level = 24
check("four levels ahead", need("ahead") and need("ahead").action == "routes")
check("neither reaches the card", not need("ahead").card)
check("no errors", #Client.errors == 0, Client.errors[1])
ns:RegisterGuide({ id = "chain", title = "chain", minLevel = 20, maxLevel = 30, text = "\nstep\naccept 1\nstep\nturnin 1\nstep\naccept 2\nafter 1\nstep\naccept 3\nafter 2\nstep\naccept 4\nafter 2 3\n" })
ns:EnsureParsed(ns.guidesById.chain)
ns.char.currentGuideId = "chain"
check("a chain names the next quest and counts the rest", ns:UnlockLine(1) == "Unlocks: Quest 2, then 2 more", ns:UnlockLine(1))
check("the last quest unlocks nothing", ns:UnlockLine(4) == nil)
os.exit(failed == 0 and 0 or 1)
