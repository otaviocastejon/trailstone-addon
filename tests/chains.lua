-- Every dungeon trip played to the end: a chain leads to its last quest, and nobody is sent for one that is not open.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
local side, race, class, level = arg and arg[2] or "Horde", arg and arg[3] or "Scourge", arg and arg[4] or "PRIEST", tonumber(arg and arg[5] or 60)
Client.level, Client.faction, Client.race, Client.raceFile = level, side, race, race
UnitClass = function() return class, class, 1 end
local ns = Client:Load(root)
local instance
function IsInInstance() return instance ~= nil end
function GetInstanceInfo() if instance then return instance, "party", 1, "Normal", 5, 0, false, 2999 end end
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
ns.Print = function() end
local D, failed = ns.Dungeons, 0
local function check(name, bad)
	print((#bad == 0 and "ok    " or "FAIL  ") .. name .. (#bad > 0 and " (got " .. table.concat(bad, ", ") .. ")" or ""))
	if #bad > 0 then failed = failed + 1 end
end
local function look() ns.Quest.dirty = true ns:Refresh() end
local stuck, missed, early, shut = {}, {}, {}, {}
for _, dungeon in ipairs(D.list) do
	local quests = D:VisibleQuests(dungeon)
	D:StartJourney(dungeon.id)
	look()
	local count = 0
	while ns:OnJourney() and count < 200 do
		count = count + 1
		local step = ns:GetCurrentStep()
		if step.enter then
			for _, quest in ipairs(quests) do
				if level >= (quest.minLevel or 1) and D:QuestStatus(quest) == "ready" then missed[#missed + 1] = dungeon.id .. " " .. quest.id end
			end
			instance = dungeon.name
			look()
			for _, quest in ipairs(quests) do
				if D:StartsInside(quest) then Client:Accept(quest.id) end
				if ns.Quest:IsOnQuest(quest.id) then Client:Finish(quest.id) end
			end
			look()
			instance = nil
		elseif step.action == "accept" then
			for _, quest in ipairs(quests) do
				if quest.id == step.quest and D:Gate(quest) then shut[#shut + 1] = dungeon.id .. " " .. quest.id end
			end
			Client:Accept(step.quest)
		elseif step.action == "turnin" then
			-- A dungeon quest is not done before the door.
			if not ns.Quest:IsReadyToTurnIn(step.quest) then
				for _, quest in ipairs(quests) do
					if quest.id == step.quest then early[#early + 1] = dungeon.id .. " " .. quest.id end
				end
			end
			if not ns.Quest:IsOnQuest(step.quest) then Client:Accept(step.quest) end
			Client:Finish(step.quest)
			Client:TurnIn(step.quest)
		elseif step.quest then
			Client:Finish(step.quest)
		else
			ns:SetStepConfirmed(step, ns:GetCurrentGuide(), true)
		end
		look()
		if ns:OnJourney() and ns:GetCurrentStep() == step then break end
	end
	if ns:OnJourney() then
		stuck[#stuck + 1] = dungeon.id .. " at " .. tostring(ns:GetCurrentStep().notes[1])
		ns:ResumeFollow()
		look()
	end
end
local who = " (" .. side .. " " .. class .. " " .. level .. ")"
check("every trip ends" .. who, stuck)
check("nobody stands at the door without a quest that is open" .. who, missed)
check("nobody is sent for a quest that is not open" .. who, shut)
check("no dungeon quest is asked for before the door" .. who, early)
check("no errors" .. who, Client.errors)
if not (arg and arg[2]) then
	for _, other in ipairs({ "Alliance Human PALADIN 60", "Alliance NightElf DRUID 24", "Horde Orc WARLOCK 40", "Horde Tauren SHAMAN 19" }) do
		local done = os.execute(('""%s" "%s" "%s" %s"'):format(arg[-1], arg[0], root, other))
		if done ~= 0 and done ~= true then failed = failed + 1 end
	end
end
os.exit(failed == 0 and 0 or 1)
