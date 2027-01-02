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

-- What the card has room for: the goals of the first quest, and the quests below it.
local GOALS, ROWS = 4, 7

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

-- Is the character in this very dungeon?
function Inside:IsIn(dungeonId)
	local list = self:Dungeons()
	for i = 1, list and #list or 0 do
		if list[i].id == dungeonId then
			return true
		end
	end
	return false
end

-- Kills still to count. Loot can be seen in the bags, kills only here.
local function wantsKills(questId)
	local objectives = ns.Quest.objectives[questId]
	for i = 1, objectives and #objectives or 0 do
		if objectives[i].type == "monster" and not objectives[i].finished then
			return true
		end
	end
	return false
end

function Inside:Active()
	return ns.db and not ns.db.hidden and not ns.nav and self:Dungeons() ~= nil
end

-- The card's content in here: one open quest in full, a quest with kills before the rest, the others below, then what can still start in here.
-- A thing in the bags that starts a quest comes before all of it.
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
			elseif status == "inside" and ns.Dungeons:StartsInside(quest) then
				local text, short, held, hint = ns.Dungeons:HowToStart(quest)
				table.insert(pickup, held and 1 or #pickup + 1, { text = text, short = short, held = held, hint = hint })
			end
		end
	end
	for i = 2, #open do
		if wantsKills(open[i].id) and not wantsKills(open[1].id) then
			table.insert(open, 1, table.remove(open, i))
		end
	end
	-- What is left to do before the portal comes last in here.
	local out = {}
	for i = #open, 1, -1 do
		local _, _, outside = ns.Dungeons:HowTo(open[i])
		if outside then
			table.insert(out, 1, table.remove(open, i))
		end
	end
	for i = 1, #out do
		open[#open + 1] = out[i]
	end
	local total = #open + ready
	local view = {
		title = #dungeons == 1 and dungeons[1].name or type(name) == "string" and name or dungeons[1].name,
		objectives = {}, here = {}, more = 0, next = {}, inside = true,
		progress = total > 0 and ready / total or 0,
		count = total > 0 and L["%d of %d"]:format(ready, total) or nil,
		icon = "Interface\\Icons\\INV_Misc_Bag_10",
	}
	local lead = pickup[1] and (pickup[1].held or not open[1]) and table.remove(pickup, 1)
	local first = lead and 1 or 2
	view.more = math.max(0, #open - first + 1 - ROWS)
	if lead then
		view.icon = "Interface\\GossipFrame\\AvailableQuestIcon"
		view.text, view.body = lead.text, lead.hint
	elseif open[1] then
		local how
		how, view.icon = ns.Dungeons:HowTo(open[1])
		view.text = ns.Dungeons:QuestTitle(open[1])
		-- Kills stand below, each with its count.
		view.body = not wantsKills(open[1].id) and how or nil
		local lines = ns.Quest:ObjectiveLines(open[1].id) or {}
		for i = 1, math.min(GOALS, #lines) do
			view.objectives[i] = lines[i]
		end
	elseif ready > 0 then
		view.icon = "Interface\\GossipFrame\\ActiveQuestIcon"
		view.text = L["Every quest you brought is done. Hand them in outside."]
	else
		local done = true
		for d = 1, #dungeons do
			done = done and ns.Dungeons:AllDone(dungeons[d])
		end
		view.text = done and L["You have done every quest in here."] or L["You carry no quest for this dungeon."]
	end
	for i = first, math.min(first + ROWS - 1, #open) do
		local have, need = ns.Quest:Count(open[i].id)
		local title = ns.Dungeons:QuestTitle(open[i])
		local goals = ns.Dungeons:GoalLines(open[i])
		local how, icon = ns.Dungeons:HowTo(open[i])
		view.here[#view.here + 1] = { icon = icon, how = how, note = title .. (goals[1] and ": " .. table.concat(goals, ", ") or ""), text = need > 0 and ("%s  %d/%d"):format(title, have, need) or title }
	end
	-- Something may still start in here, but nobody has to stay for it.
	if lead and not lead.held and ready > 0 then
		view.next[1] = { icon = "Interface\\GossipFrame\\ActiveQuestIcon", text = L["Every quest you brought is done. Hand them in outside."] }
	end
	local room = 2 - #view.next
	for i = 1, math.min(room, #pickup) do
		local text = i == room and #pickup > room and L["%d more quests start in here"]:format(#pickup - i + 1) or pickup[i].short
		view.next[#view.next + 1] = { icon = "Interface\\GossipFrame\\AvailableQuestIcon", text = text }
	end
	return view
end
