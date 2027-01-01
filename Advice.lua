-- Leveling advice: trainers, nearby dungeons, and when to change maps.

local ADDON, ns = ...

local Compat = ns.Compat
local L = ns.L

-- Quests brought out of a dungeon, when neither a trip nor the route in hand hands them in.
local function homeNeed()
	if ns:OnJourney() then
		return nil
	end
	local live, list = ns:GetLiveGuide(), ns.Dungeons:VisibleList()
	for i = 1, #list do
		local entry = list[i]
		local ready, count = ns.Dungeons:Homework(entry), 0
		for r = 1, #ready do
			local covered
			for _, route in ipairs(ns.Carried:TurnIns()[ready[r]] or {}) do
				covered = covered or route == live
			end
			count = count + (covered and 0 or 1)
		end
		local need = count > 0 and { id = "dungeon", about = entry.id .. ":home", card = true, quiet = true, icon = ns.Dungeons:DungeonIcon(entry), action = "dungeonHome", target = entry.id, button = L["Hand them in"],
			text = count == 1 and L["%s: 1 quest to hand in."]:format(entry.name) or L["%s: %d quests to hand in."]:format(entry.name, count) }
		if need and ns.Reminders:Wanted(need) then
			return need
		end
	end
end

-- The best fitting dungeon with quests left for this character. One whose quests are held wins, then the current map.
-- One across the sea is only named when its quests are held.
-- A dungeon the player waved off makes room for the next one.
local function dungeonNeed(level)
	local home = homeNeed()
	if home then
		return home
	end
	local mapId = Compat.PlayerMap()
	-- Any point of a map tells its continent.
	local here = mapId and Compat.PlaceWorldPos(mapId, 50, 50)
	local best, bestScore
	local list = ns.Dungeons:VisibleList()
	for i = 1, #list do
		local entry = list[i]
		local low, high = entry.minLevel or 1, entry.maxLevel or 60
		if level >= low and level <= high then
			local left, held = ns.Dungeons:Count(entry)
			local score = low + (entry.mapId == mapId and 100 or 0) + held * 200
			local there = here and entry.mapId and entry.x and Compat.PlaceWorldPos(entry.mapId, entry.x, entry.y)
			local far = here and there and here ~= there and held == 0
			if left > 0 and not far and (not best or score > bestScore) then
				local need = { id = "dungeon", about = entry.id, card = true, quiet = true, icon = ns.Dungeons:DungeonIcon(entry), action = "dungeon", target = entry.id, button = L["See quests"] }
				if ns.Reminders:Wanted(need) then
					best, bestScore = need, score
					need.text = L["%s fits your level."]:format(entry.name) .. " " .. (left == 1 and L["1 quest for it"] or L["%d quests for it"]:format(left)) .. (held > 0 and L[", you hold %d"]:format(held) or "") .. "."
				end
			end
		end
	end
	return best
end

local function currentUpgrade()
	local step = ns.GetLiveStep and ns:GetLiveStep() or (ns.GetCurrentStep and ns:GetCurrentStep())
	if not step or step.action ~= "turnin" or not step.quest then
		return nil
	end
	if not ns.Quest or not ns.Quest:IsReadyToTurnIn(step.quest) then
		return nil
	end
	return Compat.QuestRewardUpgrade and Compat.QuestRewardUpgrade(ns.Quest:RewardItems(step.quest))
end

-- Looked up again only when the bags, the gear, or the level change.
local spareGear = {}

local function bagUpgrade(level)
	if spareGear.level ~= level then
		spareGear.level = level
		spareGear.name, spareGear.weapon = Compat.BagUpgrade()
	end
	return spareGear.name, spareGear.weapon
end

local function forgetSpareGear()
	spareGear.level = nil
end
ns.Events:On("BAG_UPDATE_DELAYED", forgetSpareGear)
ns.Events:On("PLAYER_EQUIPMENT_CHANGED", forgetSpareGear)
ns.Events:On("GET_ITEM_INFO_RECEIVED", function(_, itemId)
	if Compat.AskedAboutItem(itemId) then
		forgetSpareGear()
	end
end)

local function nextZoneAdvice(guide, level)
	if not guide or guide.class then
		return nil
	end
	local complete = ns:IsGuideComplete(guide)
	local wait = complete and ns:Waiting()
	if wait and wait.guide then
		return ns.Experience:With(L["Nothing is left here. %s opens at level %d."]:format(ns:GuideTitle(wait.guide), wait.level), wait.level)
	end
	local nextGuide = ns.guidesById[ns:GuideNextId(guide)]
	if complete then
		nextGuide = ns:ChooseRoute(guide) or nextGuide
	end
	local liveStep = ns.GetLiveStep and ns:GetLiveStep()
	local step = liveStep or (ns.char and guide.steps and guide.steps[ns.char.currentStep or 1])
	local stepIndex = step and step.index or (ns.char and ns.char.currentStep) or 1
	local nearEnd = guide.steps and stepIndex >= math.max(1, #guide.steps - 3)

	if nextGuide and ns:IsGuideVisible(nextGuide) then
		if complete or (nearEnd and guide.maxLevel and level >= guide.maxLevel) then
			return L["This route is done. Next map: %s."]:format(ns:GuideTitle(nextGuide))
		end
		if nearEnd then
			return L["A few steps remain. After that, travel to %s."]:format(ns:GuideTitle(nextGuide))
		end
	elseif complete then
		return L["You reached the end of the written routes."]
	end
	if step and step.notes and step.notes[1] and step.notes[1]:find("done for now", 1, true) then
		return L["This map is wrapping up. Check the next guide before you wander off."]
	end
	return nil
end

local ICON = "Interface\\Icons\\"

-- One ordered list of what the character needs. Each line brings its own button,
-- so the words and the action can never disagree.
--   card = true    worth showing on the step card
-- The level a route expects at the current stop, spread evenly over its length.
local LEVELS_BEHIND = 3
-- A hunt whose quest is this many levels above the character gets a warning, sooner with one life.
local RISKY = 5
local RISKY_ONE_LIFE = 2
local LEVELS_AHEAD = 4
-- How many stops ahead count as close.
local SOON = 8

function ns:ExpectedLevel()
	local guide = self:GetLiveGuide()
	local index, plan = self:GetPlanIndex()
	if not guide or guide.dungeon or guide.class or guide ~= self:GetCurrentGuide() or not index or not guide.minLevel or not guide.maxLevel or (plan.stops or 0) < 2 then
		return nil
	end
	return math.floor(guide.minLevel + (guide.maxLevel - guide.minLevel) * (plan[index].stop - 1) / (plan.stops - 1))
end

-- The hunt on the card is far above this character. Errands and pickups are no fight, so they stay silent.
-- Waved off, it stays away for the rest of the route. With one life every quest is said on its own.
function ns:RiskyNeed(level)
	local step = self:GetCurrentStep()
	local entries = step and self:StepQuestEntries(step) or {}
	local hardest, quest
	for i = 1, #entries do
		local entry = entries[i]
		if (entry.action == "kill" or entry.action == "collect") and not self:QuestActionDone(entry) then
			local questLevel = Compat.QuestLevel(entry.quest)
			if questLevel and (not hardest or questLevel > hardest) then
				hardest, quest = questLevel, entry.quest
			end
		end
	end
	local once = self:OneLife()
	if not hardest or hardest < level + (once and RISKY_ONE_LIFE or RISKY) then
		return nil
	end
	local fair = hardest - (once and RISKY_ONE_LIFE or RISKY) + 1
	local short = self.Experience:Line(fair)
	return {
		id = "risky", about = once and quest or self.char.currentGuideId, card = true, quiet = not once, icon = ICON .. "INV_Misc_Bone_HumanSkull_01",
		text = short and L["Level %d quest, and you are %d. Fair from level %d."]:format(hardest, level, fair) .. " " .. short
			or L["Level %d quest, and you are %d. Come back stronger, or bring help."]:format(hardest, level),
	}
end

-- Red fights are close on the route, so the number is worth the card before the player stands in them.
function ns:HardAhead(level)
	local index, plan = self:GetPlanIndex()
	for i = index or 1, index and math.min(#plan, index + SOON) or 0 do
		local entries = self:StepQuestEntries(plan[i].step)
		for e = 1, #entries do
			local entry = entries[e]
			if (entry.action == "kill" or entry.action == "collect") and (Compat.QuestLevel(entry.quest) or 0) >= level + RISKY then
				return true
			end
		end
	end
	return false
end

-- The step hands out a quest and the log has no room. A quest no route needs is the one to let go.
function ns:FullLogNeed()
	if not self.Quest:IsFull() then
		self.Reminders:Again("full")
		return nil
	end
	local step = self:GetLiveStep()
	local entries = step and self:StepQuestEntries(step) or {}
	for i = 1, #entries do
		if entries[i].action == "accept" and not self.Quest:IsAcceptedOrDone(entries[i].quest) then
			local spare = self.Carried:List()[1]
			return {
				id = "full", about = "", card = true, urgent = true, icon = ICON .. "INV_Misc_Note_02",
				text = spare and L["Your quest log is full. %s is not on your way."]:format(spare.title) or L["Your quest log is full. Hand in a quest first."],
				action = spare and "carried", button = spare and L["See quests"],
			}
		end
	end
end

function ns:GetNeeds()
	local needs = {}
	local function add(need)
		needs[#needs + 1] = need
	end
	local level = self:PlayerLevel()

	local selling = self.Keep:VendorNeed()
	if selling then
		add(selling)
	end
	local bank = self.Bank:Need()
	if bank and bank.urgent then
		add(bank)
	end
	if self.nav then
		local info = self:DescribeTrainerNav()
		local text = info.detail and info.detail ~= "" and L["%s. %s"]:format(info.headline, info.detail) or info.headline
		if self.nav.kind == "corpse" then
			add({ id = "corpse", text = text, action = "spirit", button = L["Spirit healer"] })
		elseif Compat.IsGhost() then
			add({ id = "spirit", text = text, action = "corpse", button = L["Return to your corpse"] })
		else
			add({ id = "errand", text = text, action = "stop", button = L["Back to route"] })
			-- On an errand the player still walks and flies.
			local danger, landing = self.Danger:Need(), self.Flights:LandingNeed()
			if danger then
				add(danger)
			end
			if landing then
				add(landing)
			end
		end
		return needs
	end
	if Compat.IsDead() then
		if self:OneLife() then
			add({ id = "dead", text = L["This was your one life. Thank you for walking with Trailstone."] })
		elseif Compat.IsGhost() then
			add({ id = "ghost", text = L["You are a ghost. Follow the arrow to your corpse, or visit the spirit healer."], action = "spirit", button = L["Spirit healer"] })
		else
			add({ id = "dead", text = L["You are dead. Release, then follow the arrow to your corpse."] })
		end
		return needs
	end

	local running = self.Setbacks:TimeNeed()
	if running then
		add(running)
	end
	local landing = self.Flights:LandingNeed()
	if landing then
		add(landing)
	end
	local failed = self.Setbacks:FailedNeed(self:GetLiveStep())
	if failed then
		add(failed)
	end

	local full = self:FullLogNeed()
	if full then
		add(full)
	end

	-- Said for a moment only, and before the player walks into it.
	local danger = self.Danger:Need()
	if danger then
		add(danger)
	end

	local durability = Compat.LowestDurabilityPct()
	if durability and durability >= 35 then
		self.Reminders:Again("repair")
	elseif durability then
		local pct = math.floor(durability + 0.5)
		local smith = self.Trainers:FindNearest("repair")
		add({
			id = "repair", about = "", card = true, urgent = true, icon = ICON .. "INV_Hammer_20",
			text = smith and L["Gear at %d%%. Repair in %s."]:format(pct, smith.town) or L["Gear at %d%%. Repair soon."]:format(pct),
			action = smith and "repair",
		})
	end

	local bags = Compat.FreeBagSlots()
	local junk, value = Compat.JunkInBags(self.Keep:List().byItem)
	if bags and bags > 2 then
		self.Reminders:Again("bags")
	end
	if (junk or 0) == 0 then
		self.Reminders:Again("junk")
	end
	if bags and bags <= 2 then
		local wanted = self.Keep:HeldNames()
		local bagText = wanted and L["Bags nearly full, %d free. Sell, but keep %s."]:format(bags, wanted) or L["Bags nearly full, %d free. Time to sell."]:format(bags)
		add({ id = "bags", about = "", card = true, urgent = true, icon = ICON .. "INV_Misc_Bag_10", text = bagText, action = "vendor" })
	elseif (junk or 0) >= 5 and (value or 0) > 0 then
		add({ id = "junk", about = "", text = L["%d gray items to sell, worth %s."]:format(junk, self:FormatMoney(value)), action = "vendor" })
	end

	-- Said only while the player walks past, so it goes before what stays true for longer.
	local flight = self.Flights:Need(self:GetLiveStep())
	if flight then
		add(flight)
	end
	local risky = self:RiskyNeed(level)
	if risky then
		add(risky)
	end

	local calm = not Compat.InInstance() and not (InCombatLockdown and InCombatLockdown())
	local food = calm and self.Food:Need()
	if food then
		add(food)
	end

	local pending = self.Skills:Count()
	local trainer = pending > 0 and self.Trainers:FindNearest("class")
	if trainer then
		add({
			id = "skills", about = pending, card = not self.SkillsWindow:IsShown(), icon = ICON .. "INV_Misc_Book_09",
			text = pending == 1 and L["1 skill to learn in %s."]:format(trainer.town) or L["%d skills to learn in %s."]:format(pending, trainer.town),
			detail = self.Skills:CostText(),
			action = "class",
		})
		local line = needs[#needs]
		line.text = line.detail and line.text .. " " .. line.detail or line.text
	end

	if bank and not bank.urgent then
		add(bank)
	end
	local news = self.Keep:NewsNeed()
	if news then
		add(news)
	end

	-- Said until the player looks at it or waves it off, and never as something new in a fight.
	local class = calm and self.ClassQuests:Need()
	if class then
		add(class)
	end
	local weapon = calm and self.Weapons:Need()
	if weapon then
		add(weapon)
	end
	local starter = self.Drops:Need()
	if starter then
		add(starter)
	end
	local home = calm and self.Homes:Need()
	if home then
		add(home)
	end
	local ride = calm and self.Riding:Need()
	if ride then
		add(ride)
	end
	local recipe = calm and self.Recipes:Need()
	if recipe then
		add(recipe)
	end
	local dungeon = calm and dungeonNeed(level)
	if dungeon then
		add(dungeon)
	end

	local upgrade = currentUpgrade()
	if upgrade and upgrade.name then
		add({ id = "upgrade", card = true, icon = upgrade.texture or ICON .. "INV_Chest_Leather_08", text = (upgrade.weapon and L["%s hits harder than your weapon."] or L["%s is better than what you wear."]):format(upgrade.name) })
	end

	local spare, hitsHarder = bagUpgrade(level)
	if spare and hitsHarder then
		add({ id = "bagUpgrade", about = spare, card = calm, icon = ICON .. "INV_Sword_04", text = L["%s in your bags hits harder than your weapon."]:format(spare) })
	elseif spare then
		add({ id = "bagUpgrade", text = L["%s in your bags looks better than what you wear."]:format(spare) })
	end

	local talents = Compat.UnspentTalents() or 0
	if talents > 0 then
		add({ id = "talents", text = talents == 1 and L["1 talent point to spend."] or L["%d talent points to spend."]:format(talents) })
	end

	local need = self.Professions:Need()
	if need then
		add(need)
	end

	local nextZone = nextZoneAdvice(self:GetLiveGuide() or self:GetCurrentGuide(), level)
	if nextZone then
		add({ id = "next", text = nextZone, action = "routes", button = L["Change route"] })
	end

	local expected = self:ExpectedLevel()
	if expected and level <= expected - LEVELS_BEHIND then
		local fair = expected - LEVELS_BEHIND + 1
		local short = self.Experience:Line(fair)
		add({
			id = "behind", about = self.char.currentGuideId, card = short and self:HardAhead(level) or nil, quiet = true, icon = ICON .. "INV_Misc_PocketWatch_01",
			text = short and L["The next fights are hard below level %d."]:format(fair) .. " " .. short .. " " .. L["Fight what you meet on the way."]
				or L["This part of the route expects level %d. Some fights will be hard."]:format(expected),
		})
	elseif expected and level >= expected + LEVELS_AHEAD and self:RouteFits(self:ChooseRoute(self:GetLiveGuide())) then
		add({ id = "ahead", about = self.char.currentGuideId, text = L["This part of the route expects level %d. You can move on."]:format(expected), action = "routes", button = L["Change route"] })
	end

	return needs
end

-- The first need a surface may show.
function ns:GetNeed(onCard)
	if self.db and self.db.showAdvice == false and not (self.nav or Compat.IsDead()) then
		local running = self.Setbacks:TimeNeed()
		return running and self.Reminders:Wanted(running) and running or nil
	end
	local needs = self:GetNeeds()
	for i = 1, #needs do
		if (not onCard or needs[i].card) and self.Reminders:Wanted(needs[i]) then
			return needs[i]
		end
	end
	return nil
end

local ACTIONS = {
	follow = function() ns:ResumeFollow() end,
	confirm = function() ns:ConfirmStep() end,
	stop = function() ns:ClearTrainerNav() ns:RequestRefresh() end,
	corpse = function() ns:GuideToCorpse() end,
	spirit = function() ns:GuideToSpiritHealer() end,
	repair = function() ns:GuideToRepair() end,
	vendor = function() ns:GuideToVendor() end,
	class = function() ns:GuideToClassTrainer() end,
	profession = function(skill) ns:GuideToProfessionTrainer(skill) end,
	arrived = function() ns.char.arrived = "told" ns:Refresh() end,
	groupDo = function(quest) ns:ChooseGroup(quest, "do") end,
	groupSkip = function(quest) ns:ChooseGroup(quest, "skip") end,
	failedTold = function(quest) ns.Setbacks:Told(quest) end,
	keepTold = function(news) ns.Keep:Told(news) end,
	nearby = function(step) ns.Nearby:Go(step) end,
	flight = function(id) ns.Flights:Go(id) end,
	recipe = function(seller) ns.Recipes:Go(seller) end,
	weapon = function(master) ns.Weapons:Go(master) end,
	ride = function() ns.Riding:Go() end,
	inn = function(inn) ns.Homes:Go(inn) end,
	routes = function() ns.Crossroads:Open() end,
	classQuest = function(id) ns.ClassQuests:Go(id) end,
	professions = function() ns.Viewer:Open("professions") end,
	carried = function() ns.Viewer:Open("guide") ns.Viewer:ShowCarried() end,
	dungeonHome = function(id) ns.Dungeons:StartJourney(id, true) end,
	dungeon = function(id)
		ns.Reminders:Hide({ id = "dungeon", about = id })
		ns.Viewer:OpenDungeon(id)
	end,
}

function ns:RunAction(action, target)
	local run = ACTIONS[action]
	if run then
		self.Events.Try(run, target)
	end
end
