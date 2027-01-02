-- Pending class trainer skills, ranks, levels, and costs.

local ADDON, ns = ...

ns.Skills = {}
local Skills = ns.Skills
local Compat = ns.Compat
local L = ns.L

local function rankNumber(rank)
	if type(rank) ~= "string" then
		return nil
	end
	return tonumber(rank:match("(%d+)"))
end

local function raceAllows(need)
	if not need or need == "" then
		return true
	end
	local race = Compat.PlayerRace()
	if not race then
		return true
	end
	for token in need:gmatch("[^,]+") do
		if token:lower():gsub("%s+", "") == race then
			return true
		end
	end
	return false
end

-- Mages learn the way to the cities of their own side.
local function sideAllows(side)
	return not side or side == Compat.Call(UnitFactionGroup, "player")
end

local function spellKey(name, rank)
	name = type(name) == "string" and name:lower() or ""
	rank = type(rank) == "string" and rank:lower() or ""
	return name .. "|" .. rank
end

local function fillSpell(entry)
	if entry.spellID then
		local info = Compat.SpellInfo(entry.spellID)
		if info then
			entry.name = info.name or entry.name
			entry.icon = entry.icon or info.icon
		end
	end
	return entry
end

-- The list is written in English. The game knows what it calls each spell.
-- Every row is compared with every other one, so each name is asked for once.
local spoken = {}

local function sameSpell(row, name)
	if row.name:lower() == name then
		return true
	end
	local said = spoken[row.id]
	if said == nil then
		local info = Compat.SpellInfo(row.id)
		said = info and info.name and info.name:lower() or false
		spoken[row.id] = said
	end
	return said == name
end

local function catalogForClass()
	local classFile = Compat.PlayerClass()
	return classFile and ns.ClassSpells and ns.ClassSpells[classFile] or nil
end

local function alreadyHave(spellID, name, rank)
	if Compat.HasSpellRank(spellID, name, rank) then
		return true
	end
	local list = catalogForClass()
	if not list or type(name) ~= "string" then
		return false
	end
	local want = rankNumber(rank)
	local wantName = name:lower()
	for i = 1, #list do
		local row = list[i]
		if sameSpell(row, wantName) and Compat.SpellKnown(row.id) then
			local have = rankNumber(row.rank) or 0
			if not want or have >= want or have == 0 then
				return true
			end
		end
	end
	return false
end

local function catalogMatch(name, rank)
	local list = catalogForClass()
	if not list or type(name) ~= "string" then
		return nil
	end
	local wantRank = rankNumber(rank)
	local wantName = name:lower()
	for i = 1, #list do
		local row = list[i]
		if sameSpell(row, wantName) then
			local rowRank = rankNumber(row.rank) or (row.rank == "-" and nil or tonumber(row.rank))
			if (not wantRank and not rowRank) or wantRank == rowRank then
				return row
			end
		end
	end
	return nil
end

-- A trainer of the own class with a higher rank in store, and nothing for now, has nothing left to teach.
-- One who only opens portals, or stops at level 6, does not say that.
local function teachesOn(later)
	for i = 1, #later do
		local rank = rankNumber(later[i].rank)
		if rank and rank > 1 and catalogMatch(later[i].name, later[i].rank) then
			return true
		end
	end
	return false
end

function Skills:FromTrainer()
	local trainerType = Compat.TrainerType()
	if trainerType and trainerType ~= 0 then
		return nil
	end
	local services, later = Compat.OpenTrainerServices()
	if #services == 0 then
		if later and teachesOn(later) then
			self.live, self.learned = nil, true
			return {}
		end
		return nil
	end
	self.learned = nil
	local pending = {}
	for i = 1, #services do
		local service = services[i]
		local catalog = catalogMatch(service.name, service.rank)
		local spellID = catalog and catalog.id or nil
		if not alreadyHave(spellID, service.name, service.rank) then
			local info = catalog and Compat.SpellInfo(catalog.id)
			pending[#pending + 1] = fillSpell({
				spellID = spellID,
				name = service.name,
				rank = service.rank,
				icon = service.icon or (info and info.icon),
				level = service.level > 0 and service.level or (catalog and catalog.level) or 0,
				cost = service.cost,
				exact = service.cost ~= nil,
			})
		end
	end
	self.live = pending
	return pending
end

function Skills:FromSpellbook()
	local future = Compat.FutureSpells()
	if #future == 0 then
		return nil
	end
	local level = ns:PlayerLevel()
	local pending = {}
	for i = 1, #future do
		local spell = future[i]
		if (spell.level or 0) <= level and not alreadyHave(spell.spellID, spell.name, spell.rank) then
			local catalog = catalogForClass()
			local cost, exact, elsewhere = nil, false, false
			if catalog then
				for c = 1, #catalog do
					if catalog[c].id == spell.spellID then
						cost = catalog[c].cost
						exact = cost ~= nil
						elsewhere = not exact
						break
					end
				end
			end
			if not elsewhere then
				pending[#pending + 1] = fillSpell({
					spellID = spell.spellID,
					name = spell.name,
					rank = spell.rank,
					icon = spell.icon,
					level = spell.level or 0,
					cost = cost,
					exact = exact,
				})
			end
		end
	end
	if #pending == 0 then
		return nil
	end
	return pending
end

function Skills:FromCatalog()
	local list = catalogForClass()
	if not list then
		return {}
	end
	local level = ns:PlayerLevel()
	local nextByName = {}
	for i = 1, #list do
		local row = list[i]
		if raceAllows(row.race) and sideAllows(row.side) and not alreadyHave(row.id, row.name, row.rank) then
			local current = nextByName[row.name]
			if not current or row.level < current.level or (row.level == current.level and row.id < current.id) then
				nextByName[row.name] = row
			end
		end
	end
	local pending = {}
	for _, row in pairs(nextByName) do
		-- No cost: a quest, a book, or a pet teaches it, and the higher ranks wait for that one.
		if row.level <= level and row.cost and (not row.needs or Compat.SpellKnown(row.needs)) then
			pending[#pending + 1] = fillSpell({
				spellID = row.id,
				name = row.name,
				rank = row.rank ~= "-" and L["Rank %s"]:format(row.rank) or "",
				level = row.level,
				cost = row.cost,
				exact = row.cost ~= nil,
			})
		end
	end
	table.sort(pending, function(a, b)
		if a.level ~= b.level then
			return a.level < b.level
		end
		return (a.name or "") < (b.name or "")
	end)
	return pending
end

-- Scanning the spellbook is slow, and one refresh asks for this list several times.
function Skills:Invalidate()
	self.fresh = nil
	-- A name the game did not have yet is asked for again.
	for id, name in pairs(spoken) do
		if not name then
			spoken[id] = nil
		end
	end
end

function Skills:Pending()
	local level = ns:PlayerLevel()
	if not self.fresh or self.freshLevel ~= level then
		self.list = self:Scan()
		self.fresh = true
		self.freshLevel = level
	end
	return self.list
end

function Skills:Scan()
	local live = self:FromTrainer()
	if live then
		return live
	end
	if self.live and #self.live > 0 then
		local still = {}
		for i = 1, #self.live do
			local entry = self.live[i]
			if not alreadyHave(entry.spellID, entry.name, entry.rank) then
				still[#still + 1] = entry
			end
		end
		self.live = still
		if #still > 0 then
			return still
		end
	end
	-- Seen at the trainer, until the next level.
	if self.learned then
		return {}
	end
	local book = self:FromSpellbook()
	if book then
		return book
	end
	return self:FromCatalog()
end

function Skills:Count()
	return #(self:Pending())
end

function Skills:TotalCost()
	local total = 0
	local exact = true
	local list = self:Pending()
	for i = 1, #list do
		local cost = list[i].cost
		if cost then
			total = total + cost
		else
			exact = false
		end
		if list[i].exact == false then
			exact = false
		end
	end
	return total, exact, #list
end

function Skills:CostText()
	local total, exact = self:TotalCost()
	if total <= 0 then
		return nil
	end
	local text = ns:FormatMoney(total)
	return L["Cost: %s."]:format(exact and text or L["about %s"]:format(text))
end

-- What tells one lesson from another, wherever the list came from.
local function lesson(entry)
	return (entry.name or tostring(entry.spellID)):lower() .. (rankNumber(entry.rank) or "")
end

-- Lessons the player has not waved off yet.
function Skills:HasNews()
	local told = ns.char.skillsTold or {}
	local list = self:Pending()
	for i = 1, #list do
		if not told[lesson(list[i])] then
			return true
		end
	end
	return false
end

function Skills:Told()
	ns.char.skillsTold = ns.char.skillsTold or {}
	local list = self:Pending()
	for i = 1, #list do
		ns.char.skillsTold[lesson(list[i])] = true
	end
end

function Skills:Fingerprint()
	local list = self:Pending()
	local parts = { tostring(ns:PlayerLevel()) }
	for i = 1, #list do
		parts[#parts + 1] = tostring(list[i].spellID or list[i].name or i)
	end
	return table.concat(parts, ":")
end

function Skills:ClearLive()
	self.live, self.learned = nil, nil
	self:Invalidate()
end
