-- A friend's count on the quest in hand. Only between party members who both turned it on.

local ADDON, ns = ...

ns.Party = { friends = {} }
local Party = ns.Party
local Compat = ns.Compat
local L = ns.L

local PREFIX = "Trailstone"
local PAUSE = 3

Party.modes = {
	{ id = "off", name = "Off" },
	{ id = "on", name = "On" },
}

local function active()
	return ns.db and ns.db.partyLine == "on" and IsInGroup and IsInGroup() and not (IsInRaid and IsInRaid())
end

-- "quest have need", summed over what the quest asks for. Nothing else ever leaves the game.
local function message()
	local step = ns:GetLiveStep()
	local quest = step and step.quest
	if not quest or not ns.Quest:IsOnQuest(quest) then
		return nil
	end
	local have, need = ns.Quest:Count(quest)
	return need > 0 and ("%d %d %d"):format(quest, have, need) or nil
end

function Party:Send()
	self.queued = nil
	local text = active() and message()
	if not text or text == self.sent or not (C_ChatInfo and C_ChatInfo.SendAddonMessage) then
		return
	end
	self.sent = text
	pcall(C_ChatInfo.SendAddonMessage, PREFIX, text, "PARTY")
end

-- Kills come in bursts. One message covers them.
function Party:Note()
	if self.queued or not active() then
		return
	end
	self.queued = true
	ns.Events.After(PAUSE, function() Party:Send() end)
end

function Party:Receive(prefix, text, channel, sender)
	if Compat.IsSecret(prefix) or Compat.IsSecret(text) or Compat.IsSecret(channel) or Compat.IsSecret(sender) then
		return
	end
	if prefix ~= PREFIX or channel ~= "PARTY" or type(text) ~= "string" or type(sender) ~= "string" or not active() then
		return
	end
	local quest, have, need = text:match("^(%d%d?%d?%d?%d?%d?%d?) (%d%d?%d?%d?) (%d%d?%d?%d?)$")
	local name = sender:match("^[^-]+")
	if not quest or not name or name == Compat.Call(UnitName, "player") then
		return
	end
	-- Someone new to the line has not heard this count yet.
	if not self.friends[name] then
		self.sent = nil
		self:Note()
	end
	self.friends[name] = { quest = tonumber(quest), have = tonumber(have), need = tonumber(need) }
	ns:RequestRefresh()
end

-- "4/10 Name", in the shape of an objective.
function Party:Lines(quest)
	local lines = {}
	if active() then
		for name, friend in pairs(self.friends) do
			if friend.quest == quest then
				lines[#lines + 1] = ("%d/%d %s"):format(friend.have, friend.need, name)
			end
		end
		table.sort(lines)
	end
	return lines
end

ns.Events:On("PLAYER_LOGIN", function()
	if C_ChatInfo and C_ChatInfo.RegisterAddonMessagePrefix then
		pcall(C_ChatInfo.RegisterAddonMessagePrefix, PREFIX)
	end
end)
ns.Events:On("CHAT_MSG_ADDON", function(_, ...)
	Party:Receive(...)
end)
-- Someone came or went. Everyone left says their count again.
ns.Events:On("GROUP_ROSTER_UPDATE", function()
	wipe(Party.friends)
	Party.sent = nil
	Party:Note()
	ns:RequestRefresh()
end)
ns.Events:On("QUEST_LOG_UPDATE", function()
	Party:Note()
end)
