-- The bank: leave what a later quest wants, take out what the quest of now wants, and remember it away from there.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level = 40
local bag, vault = {}, {}
local function slots(b) return b == 0 and bag or b == -1 and vault.main or b == 6 and vault.extra or {} end
C_Container = {
	GetContainerNumSlots = function(b) return #(slots(b) or {}) end,
	GetContainerNumFreeSlots = function() return 10, 0 end,
	GetContainerItemInfo = function(b, s) local i = slots(b)[s] return i and i[1] and { itemID = i[1], stackCount = i[2], quality = 1 } or nil end,
}
local NAMES = { [4306] = "Silk Cloth", [700] = "Meat", [5] = "Rock" }
C_Item = { GetItemInfo = function(id) if NAMES[id] then return NAMES[id], "|Hitem:" .. id .. "|h", 1, 5, 1 end end }
local ns = Client:Load(root)
local function route(id, low, high, nextId, text)
	ns:RegisterGuide({ id = id, title = id, minLevel = low, maxLevel = high, next = nextId, text = text })
end
route("one", 38, 45, "two", "step\naccept 1\ngoto 1429 50.00 50.00\nstep\naccept 2\nkeep 700 4\ngoto 1429 52.00 50.00")
route("two", 44, 50, nil, "step\naccept 4\nkeep 4306 15\ngoto 1429 50.00 50.00")
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
ns.Compat.LowestDurabilityPct = function() return 100 end
local guide = ns:EnsureParsed(ns.guidesById.one)
ns.char.currentGuideId, ns.char.followGuideId, ns.char.currentStep = "one", "one", 1
ns.GetLiveGuide = function() return guide end
local index = 1
ns.GetLiveStep = function() return guide.steps[index], guide end
local function text()
	Client:Fire("BAG_UPDATE_DELAYED")
	local need = ns.Bank:Need()
	return need and need.text, need
end
bag = { { 4306, 10 }, { 700, 2 }, { 5, 1 } }
check("nothing is said away from the bank", not text(), text())
vault = { main = { {}, {} } }
Client:Fire("BANKFRAME_OPENED")
check("what a later map wants can stay here", (text() or ""):find("Leave in the bank for later: 10 Silk Cloth.", 1, true), text())
check("the quest of this map keeps its things in the bags", not (text() or ""):find("Meat"))
local _, need = text()
check("it comes first on the card", need.card and need.urgent and ns:GetNeed(true).id == "bank", ns:GetNeed(true).id)
bag, vault = { { 700, 1 } }, { main = { { 4306, 15 } }, extra = { { 700, 9 } } }
check("what this map wants comes out, and no more than that", text() == "Take out of the bank: 3 Meat.", text())
check("a full bank asks for nothing more", not (text() or ""):find("Silk"))
Client:Fire("BANKFRAME_CLOSED")
vault = {}
check("away from it, another step says nothing", not text(), text())
index = 2
check("the step of that quest remembers the bank", text() == "In your bank for this quest: 3 Meat.", text())
bag = { { 700, 4 } }
check("with all of it in the bags it is quiet", not text(), text())
Client:Fire("BANKFRAME_OPENED")
bag = { { 4306, 10 } }
check("a bank that shows no slots changes nothing", ns.char.bank[4306] == 15, ns.char.bank[4306])
ns.Reminders:SetOff("keep", true)
check("the kind can be turned off", not ns.Reminders:Wanted(need))
check("no errors", #Client.errors == 0, Client.errors[1])
os.exit(failed == 0 and 0 or 1)
