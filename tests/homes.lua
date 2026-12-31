-- The inn to set the hearthstone at: worth it on what is left of the route, better than the home of now, and said in the inn only.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level, Client.faction, Client.race, Client.raceFile, Client.class, Client.classFile = 20, "Horde", "Orc", "Orc", "Warrior", "WARRIOR"
local bind = nil
function GetBindLocation() return bind end
local ns = Client:Load(root)
-- The Barrens and Durotar side by side, 100 yards to a point. All other maps lie over the sea.
local EAST = { [1413] = 0, [1411] = 10000 }
C_Map.GetWorldPosFromMapPos = function(id, v) return EAST[id] and 1 or 0, { x = v.y * 10000, y = v.x * 10000 + (EAST[id] or 0) } end
Client.map, Client.x, Client.y = 1413, 0.52, 0.299
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local Homes = ns.Homes
local function route(text)
	local id = "r" .. #ns.guides
	ns:RegisterGuide({ id = id, title = id, minLevel = 10, maxLevel = 30, text = text })
	ns:EnsureParsed(ns.guidesById[id])
	ns:LoadGuide(id)
	ns.char.currentStep, Homes.kept = 1, nil
end
local function kill(q, x, y) return ("\nstep\nkill %d\ngoto 1413 %.2f %.2f\n"):format(q, x, y) end
local function hand(q, x, y) return ("\nstep\nturnin %d\ngoto 1413 %.2f %.2f\n"):format(q, x, y) end
local function need() Homes.kept = nil return Homes:Need() end
for q = 1, 9 do Client:Accept(q) end
-- The Crossroads inn stands at 52.00 29.90, Ratchet's at 62.00 39.40, Camp Taurajo's at 45.60 59.00.
route(kill(1, 52, 95) .. hand(1, 52, 30) .. kill(2, 50, 31))
check("a long way back to this town", need() and need().text:find("Boorand", 1, true) and need().card, need() and need().text)
check("with the minutes", need() and need().text:find("about 15 minutes", 1, true), need() and need().text)
Client.x = 0.70
check("not on the road", not need())
check("but the Services page knows it", (function() for _, s in ipairs(ns.Viewer:Services()) do if s.target and s.kind == "inn" then return s.at.town == "the Crossroads" end end end)())
Client.x = 0.52
ns.char.home = { town = "Here", mapId = 1413, x = 52, y = 29.9 }
bind = "Here"
check("not twice", not need())
ns.char.home.x = 53
ns.char.home.y = 36
check("nor for a home just as good", not need(), need() and need().text)
ns.char.home.y = 90
check("a worse home is no reason to be silent", need())
bind = nil
route(kill(1, 52, 34) .. hand(1, 52, 30) .. kill(2, 50, 31))
check("short ways need no stone", not need())
route(kill(1, 52, 95) .. hand(1, 46, 60) .. kill(2, 46, 62))
check("the route comes back to another town", not need(), need() and need().text)
route(kill(1, 52, 95) .. hand(1, 52, 30) .. "\nstep\nnote Make the Crossroads inn your home.\nconfirm\ngoto 1413 52.00 29.90\n")
local step = ns.guidesById[ns.char.currentGuideId].steps[3]
check("a step that asks for a home is open", not ns:IsStepComplete(step))
ns.char.currentStep = 3
local liveStep = ns.GetLiveStep
ns.GetLiveStep = function() return step, ns.guidesById[ns.char.currentGuideId] end
check("and says it itself", not need())
bind = "Here"
Client:Fire("HEARTHSTONE_BOUND")
check("the inn itself ticks it off", ns:IsStepComplete(step))
ns.GetLiveStep = liveStep
bind, ns.char.home = nil, nil
ns:RegisterGuide({ id = "beyond", title = "beyond", minLevel = 10, maxLevel = 30, text = hand(5, 52, 31) })
ns:RegisterGuide({ id = "first", title = "first", minLevel = 10, maxLevel = 30, next = "beyond", text = kill(3, 54, 30) .. kill(4, 52, 95) })
ns:LoadGuide("first")
ns.char.currentStep = 1
check("the way to the next map counts", need(), "nothing")
ns.nav = nil
ns:RunAction("inn", Homes:Best())
check("Go leads to the inn", ns.nav and ns.nav.kind == "inn" and ns.nav.town == "the Crossroads")
bind = "Here"
Client:Fire("HEARTHSTONE_BOUND")
check("set, the errand is over", ns.nav == nil)
check("no errors", #Client.errors == 0, Client.errors[1])
os.exit(failed == 0 and 0 or 1)
