-- Riding: said two levels early with the missing money, on the card once it can be paid, silent once known.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level, Client.faction, Client.race, Client.raceFile, Client.class, Client.classFile = 29, "Horde", "Undead", "Scourge", "Priest", "PRIEST"
local known, money, mounted, taxi = { [198] = true }, 400000, false, false
function IsSpellKnown(id) return known[id] or false end
function GetMoney() return money end
function IsMounted() return mounted end
function UnitOnTaxi() return taxi end
local ns = Client:Load(root)
Client.map, Client.x, Client.y = 1420, 0.6, 0.5
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local Riding, class, race = ns.Riding, "priest", "scourge"
ns.Compat.PlayerClass = function() return class end
ns.Compat.PlayerRace = function() return race end
local function need() Riding.asked = nil return Riding:Need() end
local function service() Riding.asked = nil for _, s in ipairs(ns.Viewer:Services()) do if s.kind == "ride" then return s end end end
check("nothing at 29", not need() and not service())
Client.level = 30
check("the Services page says it from 30", service() and service().note:find("60", 1, true) and not service().need, service() and service().note)
check("and the advice does not", not need())
Client.level = 38
check("two levels early with the missing money", need() and need().text:find("40", 1, true) and need().text:find("60", 1, true) and not need().card, need() and need().text)
money = 1000000
check("early, but with the money: silent", not need())
Client.level, money = 40, 999999
check("a copper short is not enough", need() and not need().card)
money = 1000000
check("with the money it is on the card", need() and need().card and need().text:find("Velma Warnam", 1, true) and need().action == "ride", need() and need().text)
check("and a need on the Services page", service() and service().need and service().at.town == "Brill")
ns.Viewer:Open("trainers")
ns.Viewer:UpdateTrainers()
ns:RunAction("ride")
check("Go leads there", ns.nav and ns.nav.kind == "ride" and ns.nav.mapId == 1420)
check("the card says for what", ns:DescribeTrainerNav().detail == "Riding")
check("no second word on the way", not need())
known[33388] = true
Client:Fire("SKILL_LINES_CHANGED")
check("learned, the errand is over", ns.nav == nil)
check("and it is silent", not need() and not service() and Riding:Known())
Client.level = 60
check("at 60 the faster one, and what is missing", need() and need().text:find("900", 1, true), need() and need().text)
known[33391] = true
check("both known: nothing", not need() and not service())
known, ns.char.rides, Client.level = { [198] = true }, nil, 40
taxi, mounted = true, true
check("a flight is no mount", need())
taxi = false
check("seen on a mount: can ride", not need())
mounted = false
check("and it is remembered", not need())
ns.char.rides, class = nil, "warlock"
check("a warlock gets it from a class quest", need() and need().text:find("for free", 1, true) and not need().action and not service(), need() and need().text)
known[5784] = true
check("and then has it", not need())
known, class = { [198] = true }, "priest"
for _, r in ipairs({ "human", "nightelf", "dwarf", "gnome", "orc", "troll", "tauren", "scourge", "skyborne" }) do
	race, ns.char.rides = r, nil
	local teacher = Riding:Teacher()
	check("a teacher for " .. r, teacher and teacher.mapId and need(), teacher)
end
race = "murloc"
check("an unknown race: no claim", not need() and not service())
check("no errors", #Client.errors == 0, Client.errors[1])
os.exit(failed == 0 and 0 or 1)
