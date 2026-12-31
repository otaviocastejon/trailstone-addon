-- Items a later quest wants: told once, named at the vendor, and never counted as junk.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level = 40
local ns = Client:Load(root)
local function route(id, low, high, nextId, text)
	ns:RegisterGuide({ id = id, title = id, minLevel = low, maxLevel = high, next = nextId, text = text })
end
route("one", 38, 45, "two", [[
step
accept 1
goto 1429 50.00 50.00
step
note Two quests, one spot.
accept 2
accept 3
keep 700 4 quiet
goto 1429 52.00 50.00
]])
route("two", 44, 50, "three", [[
step
accept 4
keep 4306 15
keep 700 2
goto 1429 50.00 50.00
step
accept 3
keep 700 4
goto 1429 50.00 60.00
]])
route("three", 55, 60, nil, [[
step
accept 5
keep 900 1
goto 1429 50.00 50.00
]])
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local Compat = ns.Compat
local names = { [4306] = "Silk Cloth", [700] = "Meat", [900] = "Horn" }
local bags, free = {}, 10
Compat.ItemInfo = function(id) return names[id] and { name = names[id] } or nil end
local realCounts = Compat.BagCounts
Compat.BagCounts = function() return bags end
Compat.FreeBagSlots = function() return free end
Compat.LowestDurabilityPct = function() return 100 end
Compat.UnspentTalents = function() return 0 end
ns.Skills.Count = function() return 0 end
ns.Professions.Need = function() return nil end
local guide = ns:EnsureParsed(ns.guidesById.one)
ns.char.currentGuideId, ns.char.followGuideId, ns.char.currentStep = "one", "one", 1
ns.FindSuggestedGuide = function() return guide end
local function need(id)
	for _, n in ipairs(ns:GetNeeds()) do if n.id == id then return n end end
end
local function wants(item)
	local entry = ns.Keep:List().byItem[item]
	return entry and entry.count or 0
end

check("a second quest on the step keeps its own item", guide.steps[2].keep[1].quest == 3)
check("the same quest on two routes counts once", wants(700) == 6, wants(700))
check("a route too far ahead waits", wants(900) == 0)

names[4306] = nil
check("no news until the game knows the name", need("keep") == nil)
names[4306] = "Silk Cloth"
local news = need("keep")
check("news names the items", news and news.text == "Keep for later: 6 Meat, 15 Silk Cloth.", news and news.text)
check("the card shows it", ns:GetNeed(true) and ns:GetNeed(true).id == "keep")
ns:RunAction(news.action, news.target)
check("told once", need("keep") == nil)

check("nothing to say with empty bags", ns.Keep:HeldNames() == nil)
bags = { [4306] = 9, [700] = 1, [55] = 3 }
free = 1
check("full bags name what to keep", need("bags").text == "Bags nearly full, 1 free. Sell, but keep Meat, 9 Silk Cloth.", need("bags").text)
free = 10
Client:Fire("MERCHANT_SHOW")
check("the vendor line comes first", ns:GetNeed(true) and ns:GetNeed(true).id == "sell")
ns.char.previewOnly, ns.nav = false, nil
Client:Fire("MERCHANT_CLOSED")
check("it leaves with the vendor", need("sell") == nil)

C_Container = {
	GetContainerNumSlots = function(bag) return bag == 0 and 3 or 0 end,
	GetContainerItemInfo = function(_, slot)
		return ({ { itemID = 700, stackCount = 2, quality = 0, hyperlink = "item:700" }, { itemID = 55, stackCount = 1, quality = 0, hyperlink = "item:55" }, { itemID = 700, stackCount = 3, quality = 0, hyperlink = "item:700" } })[slot]
	end,
}
check("bags add up stacks", realCounts()[700] == 5, realCounts()[700])
check("a gray item a quest wants is not junk", Compat.JunkInBags(ns.Keep:List().byItem) == 1, (Compat.JunkInBags(ns.Keep:List().byItem)))
check("without the list it would be", Compat.JunkInBags() == 6, (Compat.JunkInBags()))

local line = ns.Keep:TooltipLine(4306)
check("the tooltip says how many and where", line and line:find("Keep 15 for", 1, true) and line:find("Route: two.", 1, true), line)
check("other items stay clean", ns.Keep:TooltipLine(55) == nil)

ns.db.showAdvice = false
check("advice off is quiet everywhere", ns.Keep:TooltipLine(4306) == nil and ns.Keep:HeldNames() == nil and ns.Keep:NewsNeed() == nil)
ns.db.showAdvice = true

Client:Accept(4)
check("a held quest still wants it", wants(4306) == 15, wants(4306))
Client:TurnIn(4)
check("a finished quest lets it go", wants(4306) == 0, wants(4306))
ns:SetStepSkipped(guide.steps[2], guide, true)
check("a skipped offer falls back to the next route", wants(700) == 4, wants(700))
os.exit(failed == 0 and 0 or 1)
