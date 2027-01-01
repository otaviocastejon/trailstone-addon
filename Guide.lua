-- Guide helpers and player-facing step text.

local ADDON, ns = ...

local L = ns.L
local Compat = ns.Compat

local STEP_ICON = {
	accept = "Interface\\GossipFrame\\AvailableQuestIcon",
	turnin = "Interface\\GossipFrame\\ActiveQuestIcon",
	talk = "Interface\\GossipFrame\\GossipGossipIcon",
	kill = "Interface\\Icons\\Ability_DualWield",
	collect = "Interface\\Icons\\INV_Misc_Bag_10",
	fly = "Interface\\Icons\\Ability_Mount_Wyvern_01",
	boat = "Interface\\Icons\\INV_Misc_Anchor",
	zeppelin = "Interface\\Icons\\INV_Misc_EngGizmos_06",
	tram = "Interface\\Icons\\INV_Misc_Gear_01",
	hearth = "Interface\\Icons\\INV_Misc_Rune_01",
}

local function firstNote(step)
	return step and step.notes and step.notes[1] or nil
end

local function stepIcon(step)
	return STEP_ICON[step and (step.speak and "talk" or step.action)]
end

local function withIcon(step, text)
	local icon = stepIcon(step)
	if icon and text then
		return "|T" .. icon .. ":14:14|t " .. text
	end
	return text
end

function ns:GetStepTitle(step)
	if not step then
		return "No step"
	end
	if step.notes[1] then
		return step.notes[1]
	end
	if step.action and step.quest then
		return step.action .. " quest " .. step.quest
	end
	return "Step " .. tostring(step.index)
end

-- What a quest opens up on the same route, and how many follow after that. Known from the "after" lines.
function ns:UnlockLine(questId)
	local guide = self:GetCurrentGuide()
	if not questId or not guide or not guide.steps then
		return nil
	end
	if not guide.unlocks then
		guide.unlocks = {}
		for i = 1, #guide.steps do
			local step = guide.steps[i]
			if step.after and step.action == "accept" and self:IsStepVisible(step) then
				for a = 1, #step.after do
					local list = guide.unlocks[step.after[a]] or {}
					guide.unlocks[step.after[a]] = list
					list[#list + 1] = step.quest
				end
			end
		end
	end
	local direct = guide.unlocks[questId]
	if not direct or self.Quest:IsTurnedIn(questId) then
		return nil
	end
	local names, counted, later = {}, { [questId] = true }, 0
	local function follow(list, first)
		for i = 1, #(list or {}) do
			local id = list[i]
			if not counted[id] then
				counted[id] = true
				if first and #names < 3 then
					names[#names + 1] = self.Quest:Title(id) or L["Quest %d"]:format(id)
				else
					later = later + 1
				end
			end
		end
		for i = 1, #(list or {}) do
			if guide.unlocks[list[i]] and not counted[-list[i]] then
				counted[-list[i]] = true
				follow(guide.unlocks[list[i]])
			end
		end
	end
	follow(direct, true)
	local text = L["Unlocks: %s"]:format(table.concat(names, ", "))
	return later > 0 and text .. L[", then %d more"]:format(later) or text
end

-- The notes are written in English. Elsewhere the game's own quest name leads, and the note goes under it.
local LEADS = { accept = "Accept %s", turnin = "Turn in %s", kill = "Kill for %s", collect = "Collect for %s", talk = "Talk for %s" }
local function translated()
	local locale = Compat.Call(GetLocale)
	return type(locale) == "string" and locale ~= "enUS" and locale ~= "enGB"
end

function ns:DescribeStep(step)
	local info = {
		headline = L["Travel"],
		detail = nil,
		objectives = nil,
		lines = {},
	}
	if not step then
		info.headline = L["No guide loaded"]
		info.lines[1] = info.headline
		return info
	end

	local questTitle = step.quest and self.Quest:Title(step.quest) or nil
	local written = firstNote(step)
	local note = ns:Say(written)

	local lead = note and note == written and questTitle and LEADS[step.action] and translated()
	if lead then
		info.headline = L[LEADS[step.action]]:format(questTitle)
		info.detail = note
	elseif note then
		info.headline = note
	elseif step.action == "accept" then
		info.headline = questTitle and L["Accept %s"]:format(questTitle) or L["Accept the quest"]
	elseif step.action == "turnin" then
		info.headline = questTitle and L["Turn in %s"]:format(questTitle) or L["Turn in the quest"]
	elseif step.action == "kill" then
		info.headline = questTitle and L["Kill for %s"]:format(questTitle) or L["Kill the targets"]
	elseif step.action == "collect" then
		info.headline = questTitle and L["Collect for %s"]:format(questTitle) or L["Collect the items"]
	elseif step.action == "talk" then
		info.headline = questTitle and L["Talk for %s"]:format(questTitle) or L["Talk to the NPC"]
	elseif step.action == "fly" then
		info.headline = L["Take the flight"]
	elseif step.action == "boat" then
		info.headline = L["Take the boat"]
	elseif step.action == "zeppelin" then
		info.headline = L["Take the zeppelin"]
	elseif step.action == "tram" then
		info.headline = L["Take the tram"]
	elseif step.action == "hearth" then
		info.headline = L["Use your hearthstone"]
	elseif step.confirm then
		info.headline = L["Confirm this step"]
	end
	info.text = info.headline
	info.icon = stepIcon(step) or "Interface\\Icons\\INV_Misc_Map_01"
	info.headline = withIcon(step, info.headline)

	if questTitle and note and not lead and not note:find(questTitle, 1, true) then
		info.detail = questTitle
	end

	info.notice = self.Setbacks:Notice(step) or self.Flights:Notice(step)

	info.way = self.Trips:Way(step)
	info.place = not self.nav and self.Places:Line(step) or nil

	local opens = self:OpensAt(step)
	if opens then
		info.hint = self.Experience:With(L["Opens at level %d."]:format(opens), opens)
	elseif step.maybe and not step.after and step.action == "accept" then
		info.hint = L["Only if it is offered."]
	end
	if step.quest then
		info.reward = self.Quest:RewardLine(step.quest)
	end

	if (step.action == "kill" or step.action == "collect") and step.quest then
		info.objectives = self.Quest:ObjectiveLines(step.quest, step.action)
	elseif step.quest and self.Quest:IsOnQuest(step.quest) then
		info.objectives = self.Quest:ObjectiveLines(step.quest)
	end

	info.objectives = self:GoalsHere(step, info.objectives)

	info.lines[#info.lines + 1] = info.headline
	if info.detail then
		info.lines[#info.lines + 1] = info.detail
	end
	if info.notice then
		info.lines[#info.lines + 1] = info.notice
	end
	if info.way then
		info.lines[#info.lines + 1] = info.way
	end
	if info.place then
		info.lines[#info.lines + 1] = info.place
	end
	if info.hint then
		info.lines[#info.lines + 1] = info.hint
	end
	if info.reward then
		info.lines[#info.lines + 1] = info.reward
	end
	if info.objectives then
		for i = 1, #info.objectives do
			info.lines[#info.lines + 1] = info.objectives[i]
		end
	end
	if step.tips then
		for i = 1, #step.tips do
			info.lines[#info.lines + 1] = ns:Say(step.tips[i])
		end
	end
	if step.action == "hearth" and Compat and Compat.HearthReady and not Compat.HearthReady() then
		info.lines[#info.lines + 1] = L["Your hearthstone is cooling down. Wait, or take the long road."]
	end
	return info
end
