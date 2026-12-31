-- Guide text in other languages. The routes stay in English; a language brings its own lines, found by the English ones.
-- {q12|Name}, {a87|Name} and {i4483|Name} are a quest, a place, and an item: the game says their names, the written one is the spare.

local ADDON, ns = ...

local Compat = ns.Compat
-- Text waiting to be read, by route. Only the routes in use are taken apart.
local blocks = {}
local words = {}
-- "de" and "O Sepulcro" make "do Sepulcro": a language lists its own pairs.
ns.Contractions = {}

function ns:RegisterWords(id, text)
	blocks[id] = text
end

function ns:LoadWords(id)
	local text = blocks[id]
	if not text then
		return
	end
	blocks[id] = nil
	local english
	for line in text:gmatch("[^\r\n]+") do
		if english then
			words[english] = line
			english = nil
		else
			english = line
		end
	end
end

local function nameOf(kind, id, spare)
	id = tonumber(id)
	local name
	if kind == "q" then
		name = ns.Quest and ns.Quest:Title(id)
	elseif kind == "a" then
		name = Compat.AreaName(id)
	elseif kind == "i" then
		name = Compat.ItemName(id)
	end
	return name or spare
end

function ns:Say(text)
	local line = text and words[text]
	if not line then
		return text
	end
	if line:find("{", 1, true) then
		line = line:gsub("(%a+) {a(%d+)|([^}]*)}", function(word, id, spare)
			local name = nameOf("a", id, spare)
			local article, rest = name:match("^(%a+) (.+)$")
			local joined = article and ns.Contractions[word .. " " .. article]
			return joined and (joined .. " " .. rest) or (word .. " " .. name)
		end)
		line = line:gsub("{(%a)(%d+)|([^}]*)}", nameOf)
	end
	return line
end

-- A list written as "one, two, three", each with its own name.
function ns:SayList(text)
	if type(text) == "table" then
		text = table.concat(text, ", ")
	end
	if not text or not next(words) then
		return text
	end
	return (text:gsub("[^,]+", function(part)
		local lead, name = part:match("^(%s*)(.-)$")
		return lead .. ns:Say(name)
	end))
end

function ns:GuideTitle(guide)
	return self:Say(guide.title or guide.id)
end

-- Short names are needed from the start: towns, dungeons, route titles.
ns.Events:On("PLAYER_LOGIN", function()
	ns:LoadWords("names")
	if not next(words) then
		return
	end
	if ns.Trainers and ns.Trainers.Translate then
		ns.Trainers:Translate()
	end
	ns.Dungeons:Translate()
end)
