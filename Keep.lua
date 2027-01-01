-- Ordinary items a later quest will ask for, so they are not sold on the way there.

local ADDON, ns = ...

ns.Keep = {}
local Keep = ns.Keep
local Compat = ns.Compat
local L = ns.L

-- How far ahead to look, in levels and in routes.
local LEVELS_AHEAD = 10
local ROUTES_AHEAD = 12
local MAX_NAMES = 3

local function keepSteps(guide)
	if not guide.keeps then
		guide.keeps = {}
		-- Reading a route takes time, so routes without such items stay unread.
		if guide.text:find("\nkeep ", 1, true) then
			ns:EnsureParsed(guide)
			for i = 1, #guide.steps do
				if guide.steps[i].keep then
					guide.keeps[#guide.keeps + 1] = i
				end
			end
		end
	end
	return guide.keeps
end

-- The quest is held, or this route will still offer it.
local function stillAhead(quest, step, guide, index)
	if not ns:IsStepVisible(step) or ns.Quest:IsTurnedIn(quest) then
		return false
	end
	if ns.Quest:IsOnQuest(quest) then
		return true
	end
	if ns:IsStepSkipped(step, guide) then
		return false
	end
	local passed = ns:IsOfferPassed(step, guide, index)
	return not passed or passed == "locked" or passed == "soon"
end

function Keep:Forget()
	self.list = nil
end

-- One entry for each item: how many to keep, and for which quest first.
function Keep:List()
	local guide = ns:GetLiveGuide()
	local level = ns:PlayerLevel()
	local list = self.list
	if list and list.guide == guide and list.level == level and list.generation == ns.Quest.generation then
		return list
	end
	list = { guide = guide, level = level, generation = ns.Quest.generation, byItem = {} }
	self.list = list
	local seen = {}
	for _ = 1, ROUTES_AHEAD do
		if not guide or guide.dungeon or (guide.minLevel or 1) > level + LEVELS_AHEAD then
			break
		end
		if ns:IsGuideVisible(guide) then
			local steps = keepSteps(guide)
			for i = 1, #steps do
				local step = guide.steps[steps[i]]
				for k = 1, #step.keep do
					local want = step.keep[k]
					-- Two routes can offer the same quest. It wants its items once.
				local key = "q" .. want.quest
					if (seen[key] or step) == step and stillAhead(want.quest, step, guide, steps[i]) then
						seen[key] = step
						local entry = list.byItem[want.item]
						if entry then
							entry.count = entry.count + want.count
							entry.quiet = entry.quiet and want.quiet
						else
							entry = { item = want.item, count = want.count, quiet = want.quiet, quest = want.quest, route = guide }
							list.byItem[want.item] = entry
							list[#list + 1] = entry
						end
					end
				end
			end
		end
		guide = ns.guidesById[ns:GuideNextId(guide) or ""]
	end
	return list
end

local function active()
	return ns.char and ns.db.showAdvice ~= false
end

-- "15 Silk Cloth, Healing Potion and 2 more". Nil until the game has sent every name.
local function names(entries, amount)
	local parts = {}
	for i = 1, math.min(MAX_NAMES, #entries) do
		local info = Compat.ItemInfo(entries[i].item)
		if not info or not info.name then
			return nil
		end
		local count = amount and amount(entries[i]) or entries[i].count
		parts[i] = count > 1 and L["%d %s"]:format(count, info.name) or info.name
	end
	local text = table.concat(parts, ", ")
	return #entries > MAX_NAMES and L["%s and %d more"]:format(text, #entries - MAX_NAMES) or text
end

function Keep:Names(entries)
	return names(entries)
end

-- What is in the bags right now and wanted later.
function Keep:Held()
	local list, held = self:List(), {}
	if #list == 0 then
		return held
	end
	local bags = Compat.BagCounts()
	for i = 1, #list do
		local have = bags[list[i].item]
		if have then
			held[#held + 1] = list[i]
			list[i].have = math.min(have, list[i].count)
		end
	end
	return held
end

function Keep:HeldNames()
	if not active() then
		return nil
	end
	local held = self:Held()
	return #held > 0 and names(held, function(entry) return entry.have end) or nil
end

-- With a vendor open, the card says what not to sell.
function Keep:VendorNeed()
	local text = self.vendorOpen and self:HeldNames()
	if text then
		return { id = "sell", card = true, urgent = true, icon = "Interface\\Icons\\INV_Misc_Coin_01", text = L["Do not sell: %s."]:format(text) }
	end
end

-- Told once, when the quest comes within reach.
function Keep:NewsNeed()
	if not active() then
		return nil
	end
	local told, news = ns.char.keepTold or {}, {}
	local list = self:List()
	for i = 1, #list do
		if not list[i].quiet and not told[list[i].item] then
			news[#news + 1] = list[i]
		end
	end
	local text = #news > 0 and names(news)
	if text then
		return {
			id = "keep", card = true, quiet = true, icon = "Interface\\Icons\\INV_Misc_Bag_10",
			text = L["Keep for later: %s."]:format(text), action = "keepTold", target = news, button = L["Got it"], short = L["OK"],
		}
	end
end

function Keep:Told(news)
	ns.char.keepTold = ns.char.keepTold or {}
	for i = 1, #news do
		ns.char.keepTold[news[i].item] = true
	end
	ns:Refresh()
end

function Keep:TooltipLine(itemId)
	itemId = Compat.Number(itemId)
	local entry = itemId and active() and self:List().byItem[itemId]
	if entry then
		return L["Keep %d for %s. Route: %s."]:format(entry.count, ns.Quest:Title(entry.quest) or L["a later quest"], ns:GuideTitle(entry.route))
	end
end

function Keep:HookTooltip()
	if self.hooked then
		return
	end
	self.hooked = true
	local function add(tooltip, itemId)
		local ok, line = pcall(Keep.TooltipLine, Keep, itemId)
		if ok and line then
			tooltip:AddLine(line, 0.45, 0.68, 1, true)
		end
	end
	if TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall and Enum and Enum.TooltipDataType then
		TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Item, function(tooltip, data)
			if tooltip == GameTooltip and type(data) == "table" and not Compat.IsSecret(data) then
				add(tooltip, data.id)
			end
		end)
	elseif GameTooltip and GameTooltip.HasScript and GameTooltip:HasScript("OnTooltipSetItem") then
		GameTooltip:HookScript("OnTooltipSetItem", function(tooltip)
			local _, link = tooltip:GetItem()
			if type(link) == "string" and not Compat.IsSecret(link) then
				add(tooltip, tonumber(link:match("item:(%d+)")))
			end
		end)
	end
end

ns.Events:On("PLAYER_LOGIN", function()
	Keep:HookTooltip()
end)
ns.Events:On("MERCHANT_SHOW", function()
	Keep.vendorOpen = true
	ns:RequestRefresh()
end)
ns.Events:On("MERCHANT_CLOSED", function()
	Keep.vendorOpen = false
	ns:RequestRefresh()
end)
ns.Events:On("BAG_UPDATE_DELAYED", function()
	if Keep.vendorOpen then
		ns:RequestRefresh()
	end
end)
