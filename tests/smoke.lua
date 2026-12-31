-- The addon loads, logs in, and draws every tab in every skin without an error.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
local ns = Client:Load(root)
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
Client:Fire("PLAYER_ENTERING_WORLD")

local failed = 0
local function try(name, fn, ...)
	local ok, err = pcall(fn, ...)
	if not ok then
		failed = failed + 1
		print("FAIL  " .. name .. ": " .. tostring(err))
	end
end

local toc = io.open(root .. "/Trailstone.toc", "r"):read("*a")
if toc:match("## Version: ([%d%.]+)") ~= ns.VERSION then
	failed = failed + 1
	print("FAIL  the toc and Core.lua disagree on the version")
end
for i = 1, #ns.guides do
	local guide = ns.guides[i]
	local after = guide.next and ns.guidesById[guide.next]
	if after and after.minLevel < guide.minLevel - 1 and after.fits < guide.fits - 1 then
		failed = failed + 1
		print("FAIL  " .. guide.id .. " leads back to lower levels in " .. after.id)
	end
	-- The next route is written twice, and the header line is only read when the field is missing.
	local header = ns.Parser:ReadHeader(guide.text)
	if header.next and header.next ~= guide.next then
		failed = failed + 1
		print("FAIL  next differs: " .. guide.id .. " " .. tostring(guide.next) .. " / " .. header.next)
	end
	if guide.next and not ns.guidesById[guide.next] then
		failed = failed + 1
		print("FAIL  " .. guide.id .. " points at a missing route " .. guide.next)
	end
end

for i = 1, #ns.guides do
	local guide = ns:EnsureParsed(ns.guides[i])
	local also = 0
	for _ in guide.text:gmatch("\nalso ") do
		also = also + 1
	end
	for _, step in ipairs(guide.steps) do
		also = also - (step.spots and #step.spots - 1 or 0)
		for _, spot in ipairs(step.spots or {}) do
			if spot.x > 100 or spot.y > 100 or spot.mapId ~= step.gotoPoint.mapId then
				failed = failed + 1
				print("FAIL  " .. guide.id .. " step " .. step.index .. " has a place off its map")
			end
		end
		-- A quest in several steps: each says what ends it, or the first would wait for the whole quest.
		local sister, later = false, false
		for _, other in ipairs(guide.steps) do
			if other ~= step and step.quest and other.quest == step.quest and other.action == step.action and other.only == step.only then
				sister = true
				later = later or other.index > step.index
			end
		end
		local hunt = step.action == "kill" or step.action == "collect"
		if hunt and later and not step.carry and not (step.gotoPoint and step.gotoPoint.targets) then
			failed = failed + 1
			print("FAIL  " .. guide.id .. " step " .. step.index .. " does not say which part of the quest it is")
		end
		if not step.spots and (step.each or step.gotoPoint and step.gotoPoint.targets and not sister) then
			failed = failed + 1
			print("FAIL  " .. guide.id .. " step " .. step.index .. " names places but has only one")
		end
	end
	local via = 0
	for _ in guide.text:gmatch("\nvia ") do
		via = via + 1
	end
	for _, step in ipairs(guide.steps) do
		for _, want in ipairs(step.keep or {}) do
			if step.action ~= "accept" or want.count < 1 then
				failed = failed + 1
				print("FAIL  " .. guide.id .. " step " .. step.index .. " keeps items without taking the quest")
			end
		end
		for _, point in ipairs(step.via or {}) do
			via = via - 1
			if point.x > 100 or point.y > 100 or not point.targets or not step.gotoPoint or step.destPoint then
				failed = failed + 1
				print("FAIL  " .. guide.id .. " step " .. step.index .. " has a bad point to pass")
			end
		end
	end
	if via ~= 0 then
		failed = failed + 1
		print("FAIL  " .. guide.id .. " lost " .. via .. " points to pass while loading")
	end
	if also ~= 0 then
		failed = failed + 1
		print("FAIL  " .. guide.id .. " lost " .. also .. " places while loading")
	end
end

if not ns.SkillsWindow.frame then ns.SkillsWindow:Create() end
if ns.SkillsWindow.frame:IsShown() ~= (ns.Skills:Count() > 0 and ns.Crossroads.settled == true) then
	failed = failed + 1
	print("FAIL  the skills window should open for lessons, and only for them")
end
if ns.Viewer.frame:IsShown() or not ns.Card.frame:IsShown() then
	failed = failed + 1
	print("FAIL  login should show the card and not the window")
end
ns.Viewer:Open("guide")
for _, skin in ipairs(ns.Skin.skins) do
	try("skin " .. skin.id, ns.SetSkin, ns, skin.id)
	for _, role in ipairs({ "text", "soft", "muted", "past", "accent", "done", "warn", "danger", "primary" }) do
		if not ns.Skin.colors[role] then
			failed = failed + 1
			print("FAIL  " .. skin.id .. " has no colour for " .. role)
		end
	end
	for _, tab in ipairs({ "guide", "guides", "trainers", "professions", "dungeons" }) do
		try(skin.id .. " " .. tab, ns.Viewer.ShowTab, ns.Viewer, tab)
		try(skin.id .. " " .. tab .. " refresh", ns.Refresh, ns)
	end
end
for _, size in ipairs({ "small", "large", "nonsense", "normal" }) do
	try("text size " .. size, ns.SetTextSize, ns, size)
	for _, tab in ipairs({ "guide", "guides", "trainers", "professions", "dungeons" }) do
		try("text " .. size .. " " .. tab, ns.Viewer.ShowTab, ns.Viewer, tab)
	end
end
if ns.db.textSize ~= "normal" then
	failed = failed + 1
	print("FAIL  an unknown text size was saved")
end
for _, cmd in ipairs({ "", "", "skip", "prev", "follow", "lock", "lock", "skills", "card", "card", "status", "repair", "vendor", "trainer", "corpse", "spirit", "dungeons", "list", "config", "text large", "text normal", "help" }) do
	try("/trailstone " .. cmd, ns.HandleSlash, ns, cmd)
	try("refresh after " .. cmd, ns.Refresh, ns)
end
for i = 1, #Client.errors do
	failed = failed + 1
	print("FAIL  " .. Client.errors[i])
end
print(("version %s, %d routes, %d problems"):format(ns.VERSION, #ns.guides, failed))
if failed > 0 then os.exit(1) end
