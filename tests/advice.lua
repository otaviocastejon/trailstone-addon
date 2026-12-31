-- The advice text and its button always talk about the same thing.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level = 20
local ns = Client:Load(root)
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local Compat = ns.Compat
local gear, bags, talents, junk = 100, 10, 0, 0
Compat.LowestDurabilityPct = function() return gear end
Compat.FreeBagSlots = function() return bags end
Compat.UnspentTalents = function() return talents end
Compat.JunkInBags = function() return junk, junk * 10 end
ns.Skills.Count = function() return 0 end
ns.Professions.Need = function() return nil end

local function first(onCard)
	local need = ns:GetNeed(onCard)
	return need and need.id, need and need.action
end

-- One continent, so distance keeps no dungeon quiet here.
local realPlace = Compat.PlaceWorldPos
Compat.PlaceWorldPos = function(...) local _, x, y = realPlace(...) return 0, x, y end
ns.Reminders:SetOff("dungeon", true)
ns.Reminders:SetOff("class", true)
talents, junk = 1, 6
local id, action = first()
check("grey items bring a vendor", id == "junk" and action == "vendor", id)
junk = 0
id, action = first()
check("talents have no walk-to button", id == "talents" and action == nil, action)
check("talents stay off the card", first(true) == nil)
bags = 1
id, action = first(true)
check("full bags reach the card", id == "bags" and action == "vendor", id)
gear = 20
id, action = first(true)
check("worn gear comes first", id == "repair" and action == "repair", id)
gear, bags, talents = 100, 10, 0

ns.db.showAdvice = false
check("advice off means silence", first() == nil)
ns.nav = { kind = "repair", name = "Smith", town = "Town", mapId = 1429, x = 50, y = 50 }
id, action = first()
check("an errand can always be stopped", id == "errand" and action == "stop", id)
ns:RunAction("stop")
check("and it stops", ns.nav == nil)
ns.db.showAdvice = true

ns.Reminders:SetOff("dungeon", false)
local function dungeon()
	for _, n in ipairs(ns:GetNeeds()) do if n.id == "dungeon" then return n end end
end
local offer = dungeon()
check("a dungeon that fits reaches the card", offer and offer.card and offer.text:find("fits your level", 1, true), offer and offer.text)
local entry = ns.Dungeons:ById(offer.target)
local left, held = ns.Dungeons:Count(entry)
check("it counts the quests", left > 0 and held == 0 and offer.text:find(left == 1 and "1 quest" or left .. " quests", 1, true), offer.text)
Client:Accept(ns.Dungeons:VisibleQuests(entry)[1].id)
offer = dungeon()
check("and the ones you hold", offer.target == entry.id and offer.text:find("you hold 1", 1, true), offer.text)
function InCombatLockdown() return true end
check("not in a fight", dungeon() == nil)
InCombatLockdown = nil
ns.Reminders:Hide(offer)
check("waved off, it does not come back", not dungeon() or dungeon().target ~= entry.id)
ns.Reminders:BringBack()
ns:RunAction("dungeon", entry.id)
check("looked at, it was read", not dungeon() or dungeon().target ~= entry.id)
ns.Reminders:SetOff("dungeon", true)
check("dungeons can be turned off", (first()) ~= "dungeon")
ns.Reminders:SetOff("dungeon", false)
check("its button opens its quests", ns.Viewer.frame:IsShown() and ns.Viewer.tab == "dungeons" and ns.Viewer.dungeonId ~= nil)
ns.Viewer:Toggle()

local welcome = ns.Card.frame.welcome
check("the welcome shows once", welcome:IsShown())
welcome.ok.scripts.OnClick(welcome.ok)
ns:Refresh()
check("and never again", not welcome:IsShown() and ns.db.welcomed)
for i = 1, #Client.errors do check("no errors", false, Client.errors[i]) end
if failed > 0 then os.exit(1) end
