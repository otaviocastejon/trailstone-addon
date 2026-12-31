-- Inside a dungeon the game gives no position, so there is no arrow. The card lists the quests instead.

local ADDON, ns = ...

ns.Inside = {}
local Inside = ns.Inside
local Compat = ns.Compat
local L = ns.L

-- Which dungeons of the list share one instance. Others are found by name.
local BY_INSTANCE = {
	[33] = { "sfk" }, [34] = { "stockade" }, [36] = { "deadmines" }, [43] = { "wc" }, [47] = { "rfk" }, [48] = { "bfd" },
	[70] = { "uldaman" }, [90] = { "gnomer" }, [109] = { "st" }, [129] = { "rfd" }, [189] = { "smgy", "smlib", "smarm", "smcath" },
	[209] = { "zf" }, [229] = { "lbrs", "ubrs" }, [230] = { "brd" }, [289] = { "scholo" }, [329] = { "stratlive", "stratud" },
	[349] = { "marawicked", "marafoul", "marafalls" }, [389] = { "rfc" }, [429] = { "dme", "dmw", "dmn" },
}

local function plain(name)
	return (name:lower():gsub("^the ", ""):gsub("[^%w]", ""))
end

function Inside:Dungeons()
	if not Compat.InInstance() or not GetInstanceInfo then
		return nil
	end
	local ok, name, kind, _, _, _, _, _, instance = pcall(GetInstanceInfo)
	if not ok or Compat.IsSecret(name) or Compat.IsSecret(kind) or kind ~= "party" then
		return nil
	end
	local list = {}
	local ids = BY_INSTANCE[Compat.Number(instance) or 0]
	for i = 1, #(ids or {}) do
		list[#list + 1] = ns.Dungeons:ById(ids[i])
	end
	if #list == 0 and type(name) == "string" and name ~= "" then
		local all = ns.Dungeons:VisibleList()
		for i = 1, #all do
			if plain(all[i].name) == plain(name) then
				list[1] = all[i]
			end
		end
	end
	return #list > 0 and list or nil, name
end

function Inside:Active()
	return ns.db and not ns.db.hidden and not ns.nav and self:Dungeons() ~= nil
end

-- The card's content in here: the first open quest in full, the others below, then what can still be picked up.
function Inside:View()
	local dungeons, name = self:Dungeons()
	if not dungeons then
		return nil
	end
	local open, ready, pickup, seen = {}, 0, {}, {}
	for d = 1, #dungeons do
		local quests = ns.Dungeons:VisibleQuests(dungeons[d])
		for i = 1, #quests do
			local quest = quests[i]
			local status = not seen[quest.id] and ns.Dungeons:QuestStatus(quest)
			seen[quest.id] = true
			if status == "log" and ns.Quest:IsReadyToTurnIn(quest.id) then
				ready = ready + 1
			elseif status == "log" then
				open[#open + 1] = quest
			elseif status == "inside" and not quest.drop and ns:PlayerLevel() >= (quest.minLevel or 1) then
				pickup[#pickup + 1] = quest
			end
		end
	end
	local total = #open + ready
	local view = {
		title = #dungeons == 1 and dungeons[1].name or type(name) == "string" and name or dungeons[1].name,
		objectives = {}, here = {}, more = math.max(0, #open - 4), next = {}, inside = true,
		progress = total > 0 and ready / total or 0,
		count = total > 0 and L["%d of %d"]:format(ready, total) or nil,
		icon = "Interface\\Icons\\INV_Misc_Bag_10",
	}
	if open[1] then
		view.icon = "Interface\\Icons\\Ability_DualWield"
		view.text = ns.Dungeons:QuestTitle(open[1])
		local lines = ns.Quest:ObjectiveLines(open[1].id) or {}
		for i = 1, math.min(3, #lines) do
			view.objectives[i] = lines[i]
		end
		for i = 2, math.min(4, #open) do
			local have, need = ns.Quest:Count(open[i].id)
			local title = ns.Dungeons:QuestTitle(open[i])
			view.here[i - 1] = { icon = view.icon, note = title, text = need > 0 and ("%s  %d/%d"):format(title, have, need) or title }
		end
	elseif ready > 0 then
		view.icon = "Interface\\GossipFrame\\ActiveQuestIcon"
		view.text = L["Every quest you brought is done. Hand them in outside."]
	else
		view.text = L["You carry no quest for this dungeon."]
	end
	for i = 1, math.min(2, #pickup) do
		view.next[i] = { icon = "Interface\\GossipFrame\\AvailableQuestIcon", text = L["Pick up inside: %s"]:format(ns.Dungeons:QuestTitle(pickup[i])) }
	end
	return view
end
