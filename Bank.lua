-- What to leave in the bank for a later quest, and what to take out because its quest is next.

local ADDON, ns = ...

ns.Bank = {}
local Bank = ns.Bank
local Compat = ns.Compat
local L = ns.L

local ICON = "Interface\\Icons\\INV_Box_02"

-- The bank shows its content only while it is open, so the last look is kept.
function Bank:Look()
	local counts = self.open and Compat.BankCounts()
	if not counts or not ns.char then
		return
	end
	local kept = {}
	local list = ns.Keep:List()
	for i = 1, #list do
		kept[list[i].item] = counts[list[i].item]
	end
	ns.char.bank = kept
end

-- The quest is held, or the route of now hands it out.
local function isSoon(entry)
	return ns.Quest:IsOnQuest(entry.quest) or entry.route == ns:GetLiveGuide()
end

local function active()
	return ns.char and ns.db.showAdvice ~= false
end

-- Two lists for an open bank: take and leave, each with the number in "have".
function Bank:Sort()
	local take, leave = {}, {}
	local list, bags, bank = ns.Keep:List(), Compat.BagCounts(), ns.char.bank or {}
	for i = 1, #list do
		local entry = list[i]
		local carried, stored = bags[entry.item] or 0, bank[entry.item] or 0
		if isSoon(entry) then
			local short = math.min(stored, entry.count - carried)
			if short > 0 then
				take[#take + 1] = { item = entry.item, count = short }
			end
		elseif carried > 0 and stored < entry.count then
			leave[#leave + 1] = { item = entry.item, count = math.min(carried, entry.count - stored) }
		end
	end
	return take, leave
end

-- Away from the bank: the step of now is about a quest whose things lie there.
local function forgotten()
	local step = ns:GetLiveStep()
	local entries = step and ns:StepQuestEntries(step) or {}
	local bank = ns.char.bank
	if not bank or not next(bank) or #entries == 0 then
		return nil
	end
	local about = {}
	for i = 1, #entries do
		about[entries[i].quest] = true
	end
	local list, bags = ns.Keep:List(), Compat.BagCounts()
	for i = 1, #list do
		local entry = list[i]
		local short = about[entry.quest] and math.min(bank[entry.item] or 0, entry.count - (bags[entry.item] or 0)) or 0
		if short > 0 then
			return { { item = entry.item, count = short } }
		end
	end
end

function Bank:Need()
	if not active() then
		return nil
	end
	if self.open then
		local take, leave = self:Sort()
		local out = #take > 0 and ns.Keep:Names(take)
		local away = #leave > 0 and ns.Keep:Names(leave)
		if not out and not away then
			return nil
		end
		return {
			id = "bank", about = "", card = true, urgent = true, icon = ICON,
			text = out and L["Take out of the bank: %s."]:format(out) or L["Leave in the bank for later: %s."]:format(away),
		}
	end
	local left = forgotten()
	local text = left and ns.Keep:Names(left)
	if text then
		return { id = "bank", about = left[1].item, card = true, quiet = true, icon = ICON, text = L["In your bank for this quest: %s."]:format(text) }
	end
end

local function changed()
	if Bank.open then
		Bank:Look()
		ns:RequestRefresh()
	end
end

ns.Events:On("BANKFRAME_OPENED", function()
	Bank.open = true
	changed()
end)
ns.Events:On("BANKFRAME_CLOSED", function()
	Bank.open = false
	-- Hidden for this visit only.
	ns.Reminders:Again("bank")
	ns:RequestRefresh()
end)
ns.Events:On("PLAYERBANKSLOTS_CHANGED", changed)
ns.Events:On("BAG_UPDATE_DELAYED", changed)
