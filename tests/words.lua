-- The routes in another language: every line is there, names come from the game, and nothing but the wording changes.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
function GetLocale() return "ptBR" end
C_Map.GetAreaInfo = function(id) return "Lugar" .. id end
C_Item = { GetItemNameByID = function(id) return "Item" .. id end }
Client.level, Client.race, Client.raceFile, Client.faction, Client.map = 6, "Morto-vivo", "Scourge", "Horde", 1420
local ns = Client:Load(root)
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end

local function numbers(text)
	local out = {}
	for n in text:gmatch("%d[%d%.]*") do out[#out + 1] = (n:gsub("%.$", "")) end
	table.sort(out)
	return table.concat(out, " ")
end
local area, title = C_Map.GetAreaInfo, ns.Quest.Title
ns.Quest.Title = function() end
C_Map.GetAreaInfo = function() return "Lugar" end
local itemName = C_Item.GetItemNameByID
C_Item.GetItemNameByID = function() return "Coisa" end
local lines, missing, first, braces, titles, mixed = 0, 0, nil, nil, nil, nil
for _, guide in ipairs(ns.guides) do
	ns:EnsureParsed(guide)
	if ns:GuideTitle(guide) == guide.title then titles = guide.title end
	for _, step in ipairs(guide.steps) do
		for _, list in ipairs({ step.notes, step.tips }) do
			for _, text in ipairs(list) do
				lines = lines + 1
				local said = ns:Say(text)
				if said == text then
					missing = missing + 1
					first = first or (guide.id .. ": " .. text)
				end
				if said:find("[{}|]") then braces = said end
				if numbers(said) ~= numbers(text) then mixed = text .. " / " .. said end
			end
		end
	end
end
check("every step and tip is translated, " .. lines, missing == 0, missing .. ", first " .. tostring(first))
C_Map.GetAreaInfo, ns.Quest.Title, C_Item.GetItemNameByID = area, title, itemName
-- The game reads only the block of the route in use, so a step moved to another route must take its line along.
local file, route, english = io.open(root .. "/Locales/ptBR_guides.lua"), nil, nil
local own = {}
for line in file:lines() do
	line = line:gsub("\r$", "")
	local opened = line:match('^ns:RegisterWords%("([^"]+)", %[%[$')
	if opened then
		route, english = opened, nil
		own[route] = own[route] or {}
	elseif line == "]])" then
		route = nil
	elseif route and line ~= "" then
		if english then
			own[route][english], english = true, nil
		else
			english = line
		end
	end
end
file:close()
local astray, where = 0, nil
for _, guide in ipairs(ns.guides) do
	for _, step in ipairs(guide.steps) do
		for _, list in ipairs({ step.notes, step.tips }) do
			for _, text in ipairs(list) do
				if not guide.dungeon and not (own[guide.id] and own[guide.id][text]) then
					astray = astray + 1
					where = where or (guide.id .. ": " .. text)
				end
			end
		end
	end
end
check("every line stands with its own route", astray == 0, astray .. ", first " .. tostring(where))
check("no line carries another line's numbers", mixed == nil, mixed)
check("every token is filled in", braces == nil, braces)
check("every route has a title", titles == nil, titles)
check("a place has the game's name", ns:Say("Goldshire") == "Lugar87", ns:Say("Goldshire"))
check("an item has the game's name", ns:Say("Burning Key") == "Item4483", ns:Say("Burning Key"))
C_Map.GetAreaInfo = nil
check("without one the written name stands in", ns:Say("Goldshire") == "Goldshire", ns:Say("Goldshire"))
C_Map.GetAreaInfo = function() return "O Sepulcro" end
ns:RegisterWords("test", "From here\nDe onde estou, vá de {a1|X} para {a1|X}, em {a1|X}.")
ns:LoadWords("test")
check("an article joins the word before it", ns:Say("From here") == "De onde estou, vá do Sepulcro para o Sepulcro, no Sepulcro.", ns:Say("From here"))
C_Map.GetAreaInfo = nil
check("a list keeps its commas", ns:SayList("Goldshire, Nobody") == "Goldshire, Nobody", ns:SayList("Goldshire, Nobody"))

local guide = ns:GetCurrentGuide()
local step
for _, s in ipairs(guide.steps) do if s.action == "turnin" and s.tips[1] then step = s break end end
step = step or guide.steps[2]
check("the card says the translated note", ns:DescribeStep(step).text == ns:Say(step.notes[1]), ns:DescribeStep(step).text)
check("progress keeps its English keys", step.notes[1] ~= ns:Say(step.notes[1]))
for _, dungeon in ipairs(ns.Dungeons:VisibleList()) do
	if ns.Dungeons:DungeonVisible(dungeon) then ns.Dungeons:StartJourney(dungeon.id) end
end
ns:HandleSlash("")
ns:HandleSlash("dungeons")
ns:HandleSlash("profession")
check("no errors", #Client.errors == 0, Client.errors[1])
os.exit(failed == 0 and 0 or 1)
