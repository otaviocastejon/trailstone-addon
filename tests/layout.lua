-- No text lies on other text, leaves its window, or is never placed: every window, every text size, both languages.
-- Usage: lua tests/layout.lua [root] [language]. Without a language it runs both.
local root = arg and arg[1] or "."
local language = arg and arg[2]
local failed, looked = 0, 0

local function run(tongue)
	for name in pairs(_G) do
		if type(name) == "string" and name:find("^Trailstone") then _G[name] = nil end
	end
	local Client = dofile(root .. "/tests/client.lua")
	function GetLocale() return tongue end
	Client.level, Client.class, Client.classFile = 24, "Mage", "MAGE"
	Client.race, Client.raceFile, Client.faction, Client.map = "Orc", "Orc", "Horde", 1454
	C_QuestLog.GetQuestObjectives = function(id)
		return {
			{ text = "0/10 Bloodfeather Sister slain", type = "monster", finished = false, numFulfilled = 0, numRequired = 10 },
			{ text = "12/12 Withered Protector's Very Long Ceremonial Necklace", type = "item", finished = true, numFulfilled = 12, numRequired = 12 },
			{ text = "3/6 Sodium Nitrate", type = "item", finished = false, numFulfilled = 3, numRequired = 6 },
		}
	end
	local ns = Client:Load(root)
	Client:Fire("ADDON_LOADED", "Trailstone")
	Client:Fire("PLAYER_LOGIN")
	local told = {}
	local function look(name, frame)
		if not frame or not frame:IsShown() then
			failed = failed + 1
			print("FAIL  " .. tongue .. " " .. name .. " is not open")
			return
		end
		looked = looked + 1
		local bad = Client.Screen.clashes(frame)
		for i = 1, #bad do
			if not told[bad[i]] then
				told[bad[i]] = true
				failed = failed + 1
				print("FAIL  " .. tongue .. " " .. name .. ": " .. bad[i])
			end
		end
	end

	-- Night in every size; the other skins in the largest, where text is tightest.
	local looks = { { "night", "small" }, { "night", "normal" } }
	for _, skin in ipairs(ns.Skin.skins) do looks[#looks + 1] = { skin.id, "large" } end
	for _, pair in ipairs(looks) do
		local size = pair[2]
		ns:SetSkin(pair[1])
		ns:SetTextSize(size)
		local at = " (" .. pair[1] .. ", " .. size .. ")"
		ns.db.welcomed = false
		ns:Refresh()
		if ns.Viewer.frame and ns.Viewer.frame:IsShown() then ns.Viewer.frame:Hide() end
		ns.Card:Update()
		look("card with welcome" .. at, ns.Card.frame)
		ns.db.welcomed = true
		-- The card at many kinds of step, some with every line it can have.
		for _, id in ipairs({ "silverpine-horde", "southern-barrens-horde", "class-mage-robe" }) do
			local guide = ns:EnsureParsed(ns.guidesById[id])
			for i = 1, #guide.steps, 2 do
				local step = guide.steps[i]
				if ns:IsStepVisible(step) then
					ns.char.currentGuideId, ns.char.currentStep, ns.char.manualHold = id, i, true
					Client.log = i % 4 == 1 and step.quest and { { id = step.quest } } or {}
					ns.Compat.LowestDurabilityPct = function() return i % 3 == 0 and 20 or 100 end
					ns.Quest.dirty = true
					ns.Quest:Scan()
					ns.Card.fingerprint = nil
					ns.Card:Update()
					look("card at " .. id .. " " .. i .. at, ns.Card.frame)
				end
			end
		end
		-- The full window at steps with counts and long tips.
		ns.Viewer:Open("guide")
		for i = 1, 40, 5 do
			local step = ns.guidesById["southern-barrens-horde"].steps[i]
			ns.char.currentGuideId, ns.char.currentStep, ns.char.manualHold = "southern-barrens-horde", i, true
			Client.log = step.quest and { { id = step.quest } } or {}
			ns.Quest.dirty = true
			ns.Quest:Scan()
			ns.Viewer.fingerprint = nil
			ns.Viewer:Update()
			look("window at step " .. i .. at, ns.Viewer.frame)
		end
		Client.log = {}
		ns.char.currentGuideId, ns.char.followGuideId, ns.char.currentStep, ns.char.manualHold = "southern-barrens-horde", "southern-barrens-horde", 1, false
		ns:Refresh()
		for _, tab in ipairs({ "guide", "trainers", "professions", "dungeons", "guides" }) do
			ns.Viewer:Open(tab)
			ns.Viewer:Update()
			look("window, " .. tab .. at, ns.Viewer.frame)
		end
		ns.Viewer:OpenDungeon("wc")
		look("window, a dungeon" .. at, ns.Viewer.frame)
		ns.Viewer.frame:Hide()
		ns.Crossroads:Open()
		if ns.Crossroads.frame and ns.Crossroads.frame:IsShown() then look("route window" .. at, ns.Crossroads.frame) ns.Crossroads.frame:Hide() end
		ns.Reminders:Toggle() look("reminders" .. at, ns.Reminders.frame) ns.Reminders:Toggle()
		ns.char.record = { levels = {}, maps = {} }
		for i = 12, 24 do ns.char.record.levels[i] = { time = i * 300, xp = 9000, quests = 6000, deaths = i % 3, part = i == 12 or nil } end
		for i, map in ipairs({ 1454, 1411, 1413, 1421, 1442 }) do ns.char.record.maps[map] = { time = 4000 * i, xp = 9000 } end
		ns.Record:Toggle() look("record" .. at, ns.Record.frame) ns.Record:Toggle()
		ns.Report:Open() look("report" .. at, ns.Report.frame) ns.Report.frame:Hide()
		ns.Config:Toggle() look("settings" .. at, ns.Config.frame) ns.Config:Toggle()
		if ns.SkillsWindow.frame then
			ns.SkillsWindow.frame:Show()
			if ns.SkillsWindow.Update then ns.SkillsWindow:Update() end
			if ns.SkillsWindow.frame:IsShown() then look("skills" .. at, ns.SkillsWindow.frame) end
		end
	end
	if #Client.errors > 0 then failed = failed + 1 print("FAIL  " .. tongue .. " error: " .. Client.errors[1]) end
end

for _, tongue in ipairs(language and { language } or { "enUS", "ptBR" }) do run(tongue) end
print("ok    looked at " .. looked .. " screens, " .. failed .. " faults")
os.exit(failed == 0 and 0 or 1)
