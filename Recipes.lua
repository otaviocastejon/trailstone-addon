-- Recipes for sale on the map the player is on, for the professions this character has and does not know yet.

local ADDON, ns = ...

ns.Recipes = {}
local Recipes = ns.Recipes
local Compat = ns.Compat
local L = ns.L

-- A recipe that opens within this many skill points is listed too, but never brought up.
local SOON = 25
-- A seller this close, in yards, is worth a line on the card.
local NEAR = 250
-- The window that opened belongs to the seller this close.
local BESIDE = 30
local MAX_NAMES = 3
-- The game sends item names a little later. Until then the answer is looked up again.
local WAIT = 3

local byMap = {}
for i = 1, #ns.RecipeList.sellers do
	local name, side, mapId, x, y, items = unpack(ns.RecipeList.sellers[i])
	byMap[mapId] = byMap[mapId] or {}
	table.insert(byMap[mapId], { name = name, side = side, mapId = mapId, x = x, y = y, items = items })
end

local function yards(seller)
	local mapId = Compat.PlayerMap()
	local px, py = Compat.PlayerMapPos(mapId)
	if not px then
		return nil
	end
	local c1, x1, y1 = Compat.WorldPos(mapId, px * 100, py * 100)
	local c2, x2, y2 = Compat.PlaceWorldPos(seller.mapId, seller.x, seller.y)
	if not x1 or not x2 or c1 ~= c2 then
		return nil
	end
	return math.sqrt((x1 - x2) ^ 2 + (y1 - y2) ^ 2)
end

local function ranks()
	local found = {}
	local list = ns.Professions:List()
	for i = 1, #list do
		found[list[i].name] = list[i].rank or 0
	end
	return found
end

-- true, false, or nil when the game does not say. What was learned once stays learned.
function Recipes:Knows(item)
	self.known = self.known or {}
	if not self.known[item] then
		self.known[item] = Compat.RecipeKnown(item)
	end
	return self.known[item]
end

local function look(mapId)
	local found, waiting = {}, false
	local side = Compat.Call(UnitFactionGroup, "player")
	local skill, bags = ranks(), nil
	local sellers = byMap[mapId] or {}
	for i = 1, #sellers do
		local seller = sellers[i]
		local offer
		for n = 1, (seller.side == "Both" or seller.side == side) and #seller.items or 0 do
			local item = seller.items[n]
			local needs, rank, few = unpack(ns.RecipeList.items[item])
			if skill[needs] and rank <= skill[needs] + SOON then
				bags = bags or Compat.BagCounts()
				local info = not bags[item] and Compat.ItemInfo(item)
				if info and info.name then
					local known = Recipes:Knows(item)
					-- Its tooltip may still be on the way.
					waiting = waiting or (known == nil and C_TooltipInfo ~= nil)
					if known ~= true then
						offer = offer or { seller = seller, now = 0 }
						local open = rank <= skill[needs]
						offer[#offer + 1] = { item = item, name = info.name, skill = needs, rank = rank, few = few, open = open, sure = known == false }
						offer.now = offer.now + ((open and known == false) and 1 or 0)
					end
				elseif not bags[item] then
					waiting = true
				end
			end
		end
		if offer then
			table.sort(offer, function(a, b)
				if a.rank ~= b.rank then
					return a.rank < b.rank
				end
				return a.item < b.item
			end)
			found[#found + 1] = offer
		end
	end
	return found, waiting
end

-- What each seller on the map has for this character, the next lesson first. Kept until something changes.
function Recipes:Here()
	local mapId, time = Compat.PlayerMap(), GetTime()
	if self.stale or self.mapId ~= mapId or not self.offers or (self.waiting and time - self.time > WAIT) then
		self.mapId, self.time, self.stale = mapId, time, nil
		self.offers, self.waiting = look(mapId)
	end
	return self.offers
end

-- Professions that somebody sells recipes for.
function Recipes:Matters()
	local skill = ranks()
	for _, item in pairs(ns.RecipeList.items) do
		if skill[item[1]] then
			return true
		end
	end
	return false
end

-- The nearest seller with something to learn now, once until his window was open.
function Recipes:Need()
	local best, bestAway
	local offers = self:Here()
	for i = 1, #offers do
		local offer = offers[i]
		local going = ns.nav and ns.nav.kind == "recipe" and ns.nav.seller == offer.seller
		if offer.now > 0 and not going and not (self.visited and self.visited[offer.seller]) then
			local away = yards(offer.seller) or 100000
			if not bestAway or away < bestAway then
				best, bestAway = offer, away
			end
		end
	end
	if not best then
		return nil
	end
	local first, about = nil, best.seller.name
	for i = 1, #best do
		if best[i].open and best[i].sure then
			first = first or best[i]
			about = about .. ":" .. best[i].item
		end
	end
	return {
		id = "recipe", about = about, card = bestAway <= NEAR, quiet = true, icon = "Interface\\Icons\\INV_Scroll_03",
		text = best.now == 1 and L["%s sells %s for your %s."]:format(best.seller.name, first.name, L[first.skill])
			or L["%s sells %d recipes you can learn now."]:format(best.seller.name, best.now),
		action = "recipe", target = best.seller,
	}
end

-- What to buy there, in words.
function Recipes:Names(seller)
	local names, more = {}, 0
	local offers = self:Here()
	for i = 1, #offers do
		if offers[i].seller == seller then
			for n = 1, #offers[i] do
				if offers[i][n].open and #names < MAX_NAMES then
					names[#names + 1] = offers[i][n].name
				elseif offers[i][n].open then
					more = more + 1
				end
			end
		end
	end
	local text = table.concat(names, ", ")
	return more > 0 and L["%s and %d more"]:format(text, more) or text ~= "" and text or nil
end

function Recipes:Go(seller)
	ns.nav = { kind = "recipe", seller = seller, name = seller.name, town = Compat.MapName(seller.mapId) or "", mapId = seller.mapId, x = seller.x, y = seller.y }
	ns:RequestRefresh()
end

local function stale()
	Recipes.stale = true
end
ns.Events:On("BAG_UPDATE_DELAYED", stale)
ns.Events:On("SKILL_LINES_CHANGED", stale)
ns.Events:On("TRADE_SKILL_CLOSE", stale)
ns.Events:On("GET_ITEM_INFO_RECEIVED", function()
	if Recipes.waiting then
		stale()
	end
end)

-- The player has seen what is there, so it is not brought up again before the next login.
ns.Events:On("MERCHANT_SHOW", function()
	local sellers = byMap[Compat.PlayerMap() or 0] or {}
	for i = 1, #sellers do
		local away = yards(sellers[i])
		if away and away <= BESIDE then
			Recipes.visited = Recipes.visited or {}
			Recipes.visited[sellers[i]] = true
		end
	end
end)
ns.Events:On("MERCHANT_CLOSED", function()
	if ns.nav and ns.nav.kind == "recipe" and Recipes.visited and Recipes.visited[ns.nav.seller] then
		ns:ClearTrainerNav()
		ns:RequestRefresh()
	end
end)
