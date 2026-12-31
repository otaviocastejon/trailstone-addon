-- The route window: asked once on a first login, again when a route ends, and never when it is not wanted.
-- Then the reminders: any of them can be hidden, one by one or by kind.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level, Client.faction, Client.race, Client.raceFile = 24, "Horde", "Undead", "Scourge"
Client.class, Client.classFile = "Mage", "MAGE"
local ns = Client:Load(root)
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local wrong = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then wrong = wrong + 1 end
end
local Roads = ns.Crossroads
local function shown() return Roads.frame and Roads.frame:IsShown() or false end
local combat = false
function InCombatLockdown() return combat end

check("not before the world is there", not shown())
combat = true
Client:Fire("PLAYER_ENTERING_WORLD")
check("not in a fight", not shown())
combat = false
Client:Fire("PLAYER_REGEN_ENABLED")
check("a first login at level 24 asks", shown())
local list = Roads:List()
check("with more than one route", #list >= 2 and #list <= 4, #list)
check("the recommended one is first and is the one followed", list[1].best and list[1].guide.id == ns.char.followGuideId, list[1].guide.id)
local names = {}
for i, item in ipairs(list) do
	names[i] = item.guide.id
	check(item.guide.id .. " suits the level", ns:IsGuideInLevelRange(item.guide) and item.left > 0 and not (i > 1 and item.best), item.left)
end
print("      " .. table.concat(names, ", ") .. " | " .. Roads.frame.rows[1].facts:GetText())
combat = true
Client:Fire("PLAYER_REGEN_DISABLED")
check("a fight puts it away", not shown())
combat = false
Client:Fire("PLAYER_REGEN_ENABLED")
check("and it comes back", shown())
Roads.frame.rows[2].scripts.OnClick(Roads.frame.rows[2])
check("a click takes that route", ns.char.followGuideId == names[2] and ns.char.currentGuideId == names[2] and not shown(), ns.char.followGuideId)
ns:SyncProgress("level")
ns:Refresh()
check("and the addon keeps it", ns.char.followGuideId == names[2] and not shown(), ns.char.followGuideId)
Client:Fire("PLAYER_ENTERING_WORLD")
check("asked only once", not shown())

local function finish(id)
	for _, step in ipairs(ns:EnsureParsed(ns.guidesById[id]).steps) do
		ns:RememberStep(step, ns.guidesById[id])
		for _, entry in ipairs(ns:StepQuestEntries(step)) do Client.done[entry.quest] = true end
	end
	ns.Quest:NoteQuest()
	ns:SyncProgress("refresh")
	ns:Refresh()
end
finish(names[2])
check("the end of a route asks again", ns.char.followGuideId ~= names[2] and shown() == (#Roads:List() > 1), ns.char.followGuideId)
ns:HandleSlash("routes")
check("it can be opened by hand", shown() or ns.Viewer.frame:IsShown())
Roads.frame:Hide()
Roads.frame.ask.onToggle(false)
Roads:Ask()
Roads:Try()
check("turned off, it stays away", not shown())
Roads.frame.ask.onToggle(true)

local Reminders = ns.Reminders
ns.Compat.LowestDurabilityPct = function() return 20 end
ns:Refresh()
local need = ns:GetNeed(true)
check("worn gear is said", need and need.id == "repair")
Reminders:Hide(need)
ns.Compat.LowestDurabilityPct = function() return 18 end
need = ns:GetNeed(true)
check("hidden, it stays hidden while the gear is worn", not need or need.id ~= "repair")
ns.Compat.LowestDurabilityPct = function() return 90 end
ns:GetNeeds()
ns.Compat.LowestDurabilityPct = function() return 20 end
need = ns:GetNeed(true)
check("worn again after a repair is news", need and need.id == "repair")
Reminders:SetOff("gear", true)
need = ns:GetNeed(true)
check("a whole kind can be off", not need or need.id ~= "repair")
Reminders:SetOff("gear", false)
Reminders:Hide(ns:GetNeed(true))
Reminders:BringBack()
check("hidden ones can come back", ns:GetNeed(true).id == "repair")
check("the way back from an errand cannot be hidden", not Reminders:CanHide({ id = "errand" }) and Reminders:Wanted({ id = "corpse", text = "x" }))
ns.Card:Update()
check("the card has the button", ns.Card.frame.needHide:IsShown())
ns:HandleSlash("reminders")
check("the list opens", Reminders.frame:IsShown() and #Reminders.frame.toggles == #Reminders.kinds)
local known, file = {}, nil
for _, kind in ipairs(Reminders.kinds) do for _, id in ipairs(kind.needs) do known[id] = true end end
for _, name in ipairs({ "Advice", "Setbacks", "Flights", "Keep", "Nearby", "Professions" }) do
	file = io.open(root .. "/" .. name .. ".lua"):read("*a")
	for id in file:gmatch('id = "([%a]+)",? ?[%a]') do
		if not known[id] and not ({ corpse = 1, spirit = 1, errand = 1, dead = 1, ghost = 1 })[id] then check(name .. ": " .. id .. " belongs to a kind", false) end
	end
end
check("no errors", #Client.errors == 0, Client.errors[1])
if wrong > 0 then os.exit(1) end
