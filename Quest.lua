-- Quest state from the Forever client APIs.

local ADDON, ns = ...

ns.Quest = {
	inLog = {},
	complete = {},
	failed = {},
	objectives = {},
	titles = {},
	rewards = {},
	pending = {},
	itemPass = {},
	doneCache = {},
	heldCache = {},
	generation = 0,
	dirty = true,
}

local Quest = ns.Quest
local Compat = ns.Compat
local wipe = wipe

function Quest:NoteQuest()
	self.dirty = true
	self.generation = self.generation + 1
	wipe(self.doneCache)
	wipe(self.heldCache)
	wipe(self.rewards)
	wipe(self.itemPass)
end

function Quest:MarkQuestDataReady()
	self.questDataReady = true
	wipe(self.rewards)
	wipe(self.itemPass)
end

local function readObjectives(questId)
	local raw = Compat.QuestObjectives(questId)
	if not raw then
		return nil
	end
	local list = {}
	for i = 1, #raw do
		local objective = raw[i]
		if type(objective) == "table" and not Compat.IsSecret(objective) then
			list[#list + 1] = {
				type = type(objective.type) == "string" and objective.type or nil,
				text = type(objective.text) == "string" and not Compat.IsSecret(objective.text) and objective.text or nil,
				finished = objective.finished and true or false,
				fulfilled = Compat.Number(objective.numFulfilled),
				required = Compat.Number(objective.numRequired),
			}
		end
	end
	return list
end

function Quest:Scan()
	if not self.dirty then
		return
	end
	self.dirty = false

	wipe(self.inLog)
	wipe(self.complete)
	wipe(self.objectives)
	wipe(self.titles)

	if C_QuestLog and C_QuestLog.GetNumQuestLogEntries and C_QuestLog.GetInfo then
		local count = Compat.Number(Compat.Call(C_QuestLog.GetNumQuestLogEntries)) or 0
		for i = 1, count do
			local info = Compat.Call(C_QuestLog.GetInfo, i)
			if type(info) == "table" and not Compat.IsSecret(info) then
				local questId = Compat.Number(info.questID)
				if questId and not info.isHeader then
					self.inLog[questId] = true
					self.complete[questId] = Compat.QuestReadyForTurnIn(questId)
					self.objectives[questId] = readObjectives(questId)
					if type(info.title) == "string" and not Compat.IsSecret(info.title) and info.title ~= "" then
						self.titles[questId] = info.title
					end
				end
			end
		end
		ns.Setbacks:Read(self)
		return
	end

	if GetNumQuestLogEntries and GetQuestLogTitle then
		local count = Compat.Number(Compat.Call(GetNumQuestLogEntries)) or 0
		for i = 1, count do
			local _, _, _, isHeader, _, isComplete, _, questId = GetQuestLogTitle(i)
			questId = Compat.Number(questId)
			if questId and not isHeader then
				self.inLog[questId] = true
				self.complete[questId] = isComplete and true or false
			end
		end
	end
end

-- True when the game will not hand out another quest.
function Quest:IsFull()
	local most = C_QuestLog and Compat.Number(Compat.Call(C_QuestLog.GetMaxNumQuestsCanAccept))
	if not most or most <= 0 then
		return false
	end
	local _, held = Compat.Call(C_QuestLog.GetNumQuestLogEntries)
	held = Compat.Number(held)
	if not held then
		held = 0
		for _ in pairs(self.inLog) do
			held = held + 1
		end
	end
	return held >= most
end

function Quest:Title(questId)
	questId = Compat.Number(questId)
	if not questId then
		return nil
	end
	if self.titles[questId] then
		return self.titles[questId]
	end
	local title = Compat.QuestTitle(questId)
	if title then
		self.titles[questId] = title
	end
	return title
end

-- A failed quest is still in the log, but nothing can be done with it.
function Quest:IsOnQuest(questId)
	if self.failed[questId] then
		return false
	end
	if self.inLog[questId] then
		return true
	end
	local held = self.heldCache[questId]
	if held == nil then
		held = Compat.QuestOnQuest(questId)
		self.heldCache[questId] = held
	end
	return held
end

-- The game is asked once per quest event. Routes ask about hundreds of quests on every refresh.
function Quest:IsDone(questId)
	if not questId then
		return false
	end
	local done = self.doneCache[questId]
	if done == nil then
		done = Compat.QuestFlaggedCompleted(questId)
		self.doneCache[questId] = done
	end
	return done
end

function Quest:IsTurnedIn(questId)
	return self:IsDone(questId) and not self.inLog[questId]
end

function Quest:IsAcceptedOrDone(questId)
	return self:IsOnQuest(questId) or self:IsDone(questId)
end

function Quest:IsReadyToTurnIn(questId)
	if self.failed[questId] then
		return false
	end
	if self.complete[questId] then
		return true
	end
	return Compat.QuestReadyForTurnIn(questId)
end

local function objectiveMatches(objective, action)
	if not objective then
		return false
	end
	local kind = objective.type and objective.type:lower() or ""
	if action == "kill" then
		return kind == "" or kind == "monster" or kind == "object"
	end
	if action == "collect" then
		return kind == "" or kind == "item" or kind == "object"
	end
	return true
end

function Quest:ObjectiveLines(questId, action)
	local list = self.objectives[questId]
	if not list then
		return nil
	end
	local lines = {}
	for i = 1, #list do
		local objective = list[i]
		if objectiveMatches(objective, action) and objective.text then
			lines[#lines + 1] = objective.text
		end
	end
	if #lines == 0 then
		return nil
	end
	return lines
end

-- Everything a quest counts, added up.
function Quest:Count(questId)
	self:Scan()
	local have, need = 0, 0
	for _, objective in ipairs(self.objectives[questId] or {}) do
		have = have + (objective.fulfilled or 0)
		need = need + (objective.required or 0)
	end
	return have, need
end

function Quest:Rewards(questId)
	questId = Compat.Number(questId)
	if not questId then
		return nil
	end
	self:Scan()
	if self.rewards[questId] then
		return self.rewards[questId]
	end
	local reward = Compat.QuestRewards(questId)
	if reward and ((reward.xp or 0) > 0 or (reward.money or 0) > 0 or (reward.items and #reward.items > 0) or (reward.rep and #reward.rep > 0)) then
		local waitingItems = reward.itemsPending or ((not reward.items or #reward.items == 0) and not self.questDataReady)
		if (not reward.items or #reward.items == 0) and self.questDataReady and not self.itemPass[questId] then
			self.itemPass[questId] = true
			waitingItems = true
		end
		if waitingItems then
			if not self.pending[questId] then
				self.pending[questId] = true
			end
			Compat.RequestQuestData(questId)
			return reward
		end
		self.rewards[questId] = reward
		self.pending[questId] = nil
		return reward
	end
	if not self.pending[questId] then
		self.pending[questId] = true
		Compat.RequestQuestData(questId)
	end
	return nil
end

function Quest:RewardLine(questId)
	local reward = self:Rewards(questId)
	if not reward then
		return nil
	end
	local parts = {}
	if reward.xp and reward.xp > 0 then
		parts[#parts + 1] = ns:FormatXP(reward.xp)
	end
	if reward.money and reward.money > 0 then
		parts[#parts + 1] = ns:FormatMoney(reward.money)
	end
	if #parts == 0 then
		return nil
	end
	return table.concat(parts, "   ")
end

function Quest:RewardItems(questId)
	local reward = self:Rewards(questId)
	return reward and reward.items or nil
end

function Quest:AreObjectivesDone(questId, action)
	if self:IsReadyToTurnIn(questId) or self:IsTurnedIn(questId) then
		return true
	end
	if self.failed[questId] then
		return false
	end
	local list = self.objectives[questId]
	if not list or #list == 0 then
		return false
	end
	local sawMatch = false
	for i = 1, #list do
		local objective = list[i]
		if objectiveMatches(objective, action) then
			sawMatch = true
			if not objective.finished then
				if not (objective.required and objective.fulfilled and objective.fulfilled >= objective.required) then
					return false
				end
			end
		end
	end
	return sawMatch
end
