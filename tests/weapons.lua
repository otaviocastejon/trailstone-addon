-- Weapon masters: only what this class can learn and does not know, every teacher of it, and the way there.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level, Client.faction, Client.race, Client.raceFile, Client.class, Client.classFile = 15, "Horde", "Undead", "Scourge", "Priest", "PRIEST"
local known, money = { [198] = true }, 5000
function IsSpellKnown(id) return known[id] or false end
function GetMoney() return money end
local ns = Client:Load(root)
Client.map, Client.x, Client.y = 1421, 0.4322, 0.4066
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local Weapons, class = ns.Weapons, "PRIEST"
-- The test world has every map on its own continent, so the ways are given here.
ns.Trainers.Distance = function(_, entry) return entry.mapId == 1458 and 900 or 20000 end
ns.Trips.Plan = function() end
ns.Compat.PlayerClass = function() return class:lower() end
local function list()
	Weapons:Stale()
	local text = {}
	for _, offer in ipairs(Weapons:Masters()) do text[#text + 1] = offer.master.name .. " " .. offer.cost end
	table.sort(text)
	return table.concat(text, ", ")
end
check("a priest learns staves and daggers", select(2, Weapons:Missing()) == 2, select(2, Weapons:Missing()))
check("every teacher of them, own side only", list() == "Ansekhwa 1000, Archibald 1000, Hanashi 1000, Sayoc 1000", list())
check("the nearest is first", Weapons:Masters()[1].master.name == "Archibald", Weapons:Masters()[1].master.name)
check("silent outside the city", Weapons:Need() == nil)
Client.map = 1458
check("said in the city", Weapons:Need() and Weapons:Need().target.name == "Archibald")
money = 500
check("not without the money", Weapons:Need() == nil)
money = 5000
ns.Viewer:Open("trainers")
ns.Viewer:UpdateTrainers()
local card
for _, c in ipairs(ns.Viewer.trainCards) do if c:IsShown() and c.service.weapon and c.service.target.name == "Archibald" then card = c end end
check("on the Services page", card and card.go:IsShown())
if card then card.go.scripts.OnClick(card.go) end
check("Go leads there", ns.nav and ns.nav.kind == "weapon" and ns.nav.mapId == 1458)
check("the card says what to learn", ns:DescribeTrainerNav().detail:find("Daggers", 1, true), ns:DescribeTrainerNav().detail)
known[1180] = true
Client:Fire("SKILL_LINES_CHANGED")
check("learned, the errand is over", ns.nav == nil)
check("only staves are left", list() == "Ansekhwa 1000, Hanashi 1000", list())
known[227] = true
Weapons:Stale()
check("nothing is left", list() == "" and select(2, Weapons:Missing()) == 0 and Weapons:Missing() ~= nil, list())
local said
for _, s in ipairs(ns.Viewer:Services()) do said = said or s.kind == "weapon" and s.note end
check("and it says so", said == "You know every weapon you can use.", said)
known = {}
check("no answer from the game, no claim", list() == "" and Weapons:Missing() == nil)
known, class = { [201] = true }, "WARRIOR"
Weapons:Stale()
check("polearms wait for level 20", not Weapons:Missing()[200])
Client.level = 20
Weapons:Stale()
check("then they are there", Weapons:Missing()[200])
check("no errors", #Client.errors == 0, Client.errors[1])
if failed > 0 then os.exit(1) end
