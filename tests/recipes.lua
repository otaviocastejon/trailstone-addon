-- Recipes for sale: only what this character can use and does not know, near the seller on the card, everything in the Professions page.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level, Client.faction, Client.race, Client.raceFile = 18, "Horde", "Undead", "Scourge"
local known, loaded, bag = {}, true, nil
ITEM_SPELL_KNOWN = "Already known"
C_Item = C_Item or {}
C_Item.GetItemInfo = function(id) if loaded then return "Recipe " .. id, "item:" .. id, 1, 10, 1, "", "", 1, "", 1, 5 end end
C_TooltipInfo = { GetItemByID = function(id)
	local lines = { { leftText = "Recipe " .. id }, { leftText = "Requires something" } }
	if known[id] then lines[3] = { leftText = ITEM_SPELL_KNOWN } end
	return { lines = lines }
end }
local ns = Client:Load(root)
Client.map, Client.x, Client.y = 1421, 0.4322, 0.4066
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local Recipes = ns.Recipes
local skills = {}
ns.Professions.List = function() return skills end
ns.Professions.Scan = function() return skills end
ns.Professions.SortedList = function() return skills end
local function skill(name, rank) skills[#skills + 1] = { name = name, rank = rank, maxRank = 150, primary = true } Client:Fire("SKILL_LINES_CHANGED") end
local bags = {}
ns.Compat.BagCounts = function() return bags end
local function list()
	local text = {}
	for _, offer in ipairs(Recipes:Here()) do for _, r in ipairs(offer) do text[#text + 1] = offer.seller.name .. " " .. r.item .. (r.open and "" or " later") end end
	table.sort(text)
	return table.concat(text, ", ")
end

check("nothing without a profession", list() == "" and Recipes:Need() == nil and not Recipes:Matters(), list())
skill("Leatherworking", 90)
check("what the skill allows, and what comes soon", list() == "Andrew Hilbert 5786, Andrew Hilbert 5787 later", list())
local need = Recipes:Need()
check("one line, with the name", need and need.card and need.text == "Andrew Hilbert sells Recipe 5786 for your Leatherworking.", need and need.text)
skill("Tailoring", 75)
need = Recipes:Need()
check("more than one as a number", need and need.text == "Andrew Hilbert sells 3 recipes you can learn now.", need and need.text)
known[5771] = true
Client:Fire("BAG_UPDATE_DELAYED")
check("not one already known", not list():find("5771", 1, true), list())
bags[6272] = 1
Client:Fire("BAG_UPDATE_DELAYED")
check("nor one in the bags", not list():find("6272", 1, true), list())
bags = {}
Client.x, Client.y = 0.6, 0.8
need = Recipes:Need()
check("far from the seller it stays off the card", need and not need.card)
Client.faction = "Alliance"
Client:Fire("BAG_UPDATE_DELAYED")
check("not from the other side", list() == "", list())
Client.faction = "Horde"
Client:Fire("BAG_UPDATE_DELAYED")
Client.map = 1420
check("another map, other sellers", not list():find("Andrew", 1, true), list())
Client.map, Client.x, Client.y = 1421, 0.4322, 0.4066

local found
for _, any in ipairs(ns:GetNeeds()) do if any.id == "recipe" then found = any end end
check("it is among the advice", found ~= nil)
ns.Reminders:SetOff("recipes", true)
check("and can be turned off", found and not ns.Reminders:Wanted(found))
ns.Reminders:SetOff("recipes", false)

ns:RunAction("recipe", found.target)
check("the button leads there", ns.nav and ns.nav.kind == "recipe" and ns.nav.x == 43.22)
local told = ns:DescribeTrainerNav()
check("with what to buy", told.headline:find("Andrew Hilbert", 1, true) and told.detail:find("Recipe 5786", 1, true), told.detail)
Client.x = 0.6
Client:Fire("MERCHANT_SHOW")
Client:Fire("MERCHANT_CLOSED")
check("another vendor does not end it", ns.nav ~= nil)
Client.x = 0.4322
Client:Fire("MERCHANT_SHOW")
Client:Fire("MERCHANT_CLOSED")
check("the visit does", ns.nav == nil)
check("and it is not said again", Recipes:Need() == nil and list() ~= "")

ns.Viewer:Open("professions")
local rows = ns.Viewer.recipeRows
check("the page lists them", rows[1] and rows[1]:IsShown() and rows[1].name:GetText():find("Recipe ", 1, true))
check("with a warning when the seller has few", rows[1].sub:GetText():find("sold out", 1, true), rows[1].sub:GetText())
rows[1].go:GetScript("OnClick")(rows[1].go)
check("and its button", ns.nav and ns.nav.kind == "recipe")
ns:ClearTrainerNav()
Client.map = 1441
ns.Viewer:UpdateProfessions()
Client.map = 9999
ns.Viewer:UpdateProfessions()
check("an empty map says so", ns.Viewer.frame.recipeNone:IsShown() and not rows[1]:IsShown())
Client.map = 1421
loaded = false
Client:Fire("BAG_UPDATE_DELAYED")
check("names that are not loaded yet are waited for", list() == "" and Recipes.waiting)
loaded = true
Client:Fire("GET_ITEM_INFO_RECEIVED", 5786, true)
check("and then shown", list() ~= "", list())
C_TooltipInfo = nil
Client:Fire("BAG_UPDATE_DELAYED")
Recipes.visited = nil
check("when the game cannot say what is known, list but do not advise", list() ~= "" and Recipes:Need() == nil)

-- The list itself.
local used = {}
for _, s in ipairs(ns.RecipeList.sellers) do
	local ok = #s[1] > 0 and (s[2] == "Both" or s[2] == "Horde" or s[2] == "Alliance") and s[4] > 0 and s[4] < 100 and s[5] > 0 and s[5] < 100 and #s[6] > 0
	for _, item in ipairs(s[6]) do used[item] = true ok = ok and ns.RecipeList.items[item] ~= nil end
	if not ok then check("a good line for " .. s[1], false) end
end
for item, r in pairs(ns.RecipeList.items) do
	if not used[item] or r[2] < 1 or r[2] > 300 or ns.Professions:Icon(r[1]) == "Interface\\Icons\\INV_Misc_Note_01" then check("a good line for item " .. item, false) end
end
check("no errors", #Client.errors == 0, Client.errors[1])
if failed > 0 then os.exit(1) end
