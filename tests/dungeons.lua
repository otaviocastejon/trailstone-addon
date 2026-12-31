-- The dungeon list: the first quest is open beside it, and the portrait is only shown once the game has drawn it.
local root = arg and arg[1] or "."
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end

local function run(faction, race, tongue)
	for name in pairs(_G) do
		if type(name) == "string" and name:find("^Trailstone") then _G[name] = nil end
	end
	local Client = dofile(root .. "/tests/client.lua")
	function GetLocale() return tongue end
	Client.level, Client.faction, Client.race, Client.raceFile = 24, faction, race, race
	local ns = Client:Load(root)
	Client:Fire("ADDON_LOADED", "Trailstone")
	Client:Fire("PLAYER_LOGIN")
	local V, D = ns.Viewer, ns.Dungeons
	local at = " (" .. faction .. ")"
	V:OpenDungeon("wc")
	local panel = V.frame.dungeonDetail
	local first = D:VisibleQuests(D:ById("wc"))
	local known, asked = {}, {}
	function panel.model:SetCreature(id)
		asked[#asked + 1] = id
		if known[id] then self:GetScript("OnModelLoaded")(self) end
	end
	local function timers()
		local list = Client.timers
		Client.timers = {}
		for i = 1, #list do list[i]() end
	end
	check("the first quest is open" .. at, panel:IsShown() and V.dungeonQuestId == first[1].id, V.dungeonQuestId)
	check("and marked in the list" .. at, V.frame.dungeonRows[1].current)
	V:Update()
	check("an update keeps it" .. at, V.dungeonQuestId == first[1].id)
	local go = V.frame.dungeonStart
	check("the button fetches quests" .. at, go.label:GetText() == ns.L["Get the quests"], go.label:GetText())
	for _, quest in ipairs(first) do if quest.start then for _, link in ipairs(quest.chain or {}) do Client.done[link.id] = true end Client:Accept(quest.id) end end
	V:UpdateDungeons()
	check("or leads to the entrance" .. at, go.label:GetText() == ns.L["Go to the entrance"], go.label:GetText())
	panel.close:GetScript("OnClick")(panel.close)
	V:UpdateDungeons()
	check("closed stays closed" .. at, not panel:IsShown() and not V.dungeonQuestId)
	V.dungeonId = nil
	V:UpdateDungeons()
	check("the list of dungeons has no panel" .. at, not panel:IsShown())
	local row = V.frame.dungeonRows[2]
	row:GetScript("OnClick")(row)
	check("a click on a dungeon opens its first quest" .. at, panel:IsShown() and V.dungeonQuestId == D:VisibleQuests(D:ById(V.dungeonId))[1].id)

	-- Portraits
	local with, without
	for _, dungeon in ipairs(D.list) do
		for _, quest in ipairs(D:VisibleQuests(dungeon)) do
			if D:Giver(quest) and not (with and with[2]) then
				with = with or {}
				if not with[1] or D:Giver(with[1]) ~= D:Giver(quest) then with[#with + 1] = quest end
			end
			if not D:Giver(quest) then without = without or quest end
		end
	end
	local a, b = with[1], with[2]
	V:HideDungeonDetail()
	timers()
	V:ShowDungeonDetail(a)
	check("an unknown creature shows the icon" .. at, panel.fallback:IsShown() and panel.model:GetAlpha() == 0)
	known[D:Giver(a)] = true
	timers()
	check("and the portrait once it is known" .. at, not panel.fallback:IsShown() and panel.model:GetAlpha() == 1)
	V:ShowDungeonDetail(b)
	check("the next one does not keep the last face" .. at, panel.fallback:IsShown() and panel.model:GetAlpha() == 0)
	local count = 0
	while #Client.timers > 0 and count < 20 do count = count + 1 timers() end
	check("it stops asking" .. at, count < 20 and panel.fallback:IsShown(), count)
	V:ShowDungeonDetail(without)
	check("a quest without a giver shows the icon" .. at, panel.fallback:IsShown() and panel.model:GetAlpha() == 0)

	-- Every quest in the panel
	local bad, told = 0, {}
	for _, dungeon in ipairs(D.list) do
		V.dungeonId = dungeon.id
		for _, quest in ipairs(D:VisibleQuests(dungeon)) do
			V:ShowDungeonDetail(quest)
			for _, clash in ipairs(Client.Screen.clashes(panel)) do
				if not told[clash] then told[clash] = true bad = bad + 1 print("  " .. dungeon.id .. " " .. quest.id .. ": " .. clash) end
			end
		end
	end
	check("every quest fits the panel" .. at, bad == 0, bad)
	check("no errors" .. at, #Client.errors == 0, Client.errors[1])
end

run("Horde", "Orc", "enUS")
run("Alliance", "Human", "ptBR")
os.exit(failed == 0 and 0 or 1)
