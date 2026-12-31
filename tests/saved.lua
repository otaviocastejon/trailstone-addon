-- What a player keeps between versions: new data, data of an older version, and data without one.
-- Then one price for class training everywhere, and the first errors in a report.
local root = arg and arg[1] or "."
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local Client, ns
local function login(account, character, level)
	for name in pairs(_G) do
		if type(name) == "string" and name:find("^Trailstone") then _G[name] = nil end
	end
	Client = dofile(root .. "/tests/client.lua")
	Client.level = level or 6
	TrailstoneDB, TrailstoneCharDB = account, character
	ns = Client:Load(root)
	Client:Fire("ADDON_LOADED", "Trailstone")
	Client:Fire("PLAYER_LOGIN")
	Client:Flush()
end
local function noErrors(what) check(what .. ": no errors", #Client.errors == 0, Client.errors[1]) end

login(nil, nil)
check("a new player gets the current version", ns.db.schemaVersion == ns.SCHEMA and ns.char.schemaVersion == ns.SCHEMA)
check("and the defaults", ns.db.skin == "night" and ns.db.minimap.hide == false and type(ns.char.skipped) == "table")
noErrors("new")

login({ schemaVersion = ns.SCHEMA, showArrow = false, scale = 1.2 }, { schemaVersion = ns.SCHEMA, confirmed = { mine = true }, skipped = { that = true } })
check("the current version keeps the progress", ns.char.confirmed.mine and ns.char.skipped.that)
check("and the settings", ns.db.showArrow == false and ns.db.scale == 1.2)
noErrors("current")

login({ schemaVersion = 7, showArrow = false }, { schemaVersion = 7, confirmed = { ["3"] = true }, skipped = { ["4"] = true } })
check("version 7 drops the old step numbers", next(ns.char.confirmed) == nil and next(ns.char.skipped) == nil)
check("but keeps the settings", ns.db.showArrow == false)
check("and is current afterwards", ns.char.schemaVersion == ns.SCHEMA)
noErrors("version 7")

login({ showArrow = false }, { confirmed = { ["3"] = true } })
check("data without a version is upgraded, not taken as current", next(ns.char.confirmed) == nil and ns.db.showArrow == true)
noErrors("no version")

for _, level in ipairs({ 1, 12, 40 }) do
	login(nil, nil, level)
	local total = ns.Skills:TotalCost()
	local price = ns:FormatMoney(total)
	local note
	for _, service in ipairs(ns.Viewer:Services()) do
		if service.kind == "class" then note = service.note end
	end
	check("level " .. level .. ": the services name the price of the skills", total > 0 and note and note:find(price, 1, true) ~= nil, note)
	ns:GuideToClassTrainer()
	local said = Client.chat[#Client.chat]
	check("level " .. level .. ": so does the chat", said:find(price, 1, true) ~= nil, said)
	noErrors("level " .. level)
end

login(nil, nil)
debugstack = function() return "Card.lua:12: in function" end
local function breakWith(text, times)
	local update = ns.Card.Update
	ns.Card.Update = function() error(text, 0) end
	for _ = 1, times do
		Client:Fire("QUEST_LOG_UPDATE")
		Client:Flush()
	end
	ns.Card.Update = update
end
breakWith("the first", 5)
breakWith("the second", 1)
breakWith("the third", 1)
breakWith("the fourth", 1)
local text = ns.Report:Text()
check("the report starts with the first error", text:find("5 times: the first", 1, true) ~= nil)
check("and says where it was", text:find("Card.lua:12", 1, true) ~= nil)
check("three are kept and the rest counted", text:find("the third", 1, true) and not text:find("the fourth", 1, true) and text:find("Other errors: 1", 1, true) ~= nil)
check("the game hears of each once", #Client.errors == 4, #Client.errors)
Client.errors = {}
local heard
ns.Events:On("QUEST_TURNED_IN", function(event, a, b, c, d) heard = table.concat({ event, tostring(a), tostring(b), tostring(c), tostring(d) }, " ") end)
Client:Fire("QUEST_TURNED_IN", 1, nil, false, 4)
check("an event keeps all its values", heard == "QUEST_TURNED_IN 1 nil false 4", heard)
debugstack = nil
os.exit(failed == 0 and 0 or 1)
