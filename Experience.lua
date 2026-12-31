-- How much experience is missing for a level, with the finished quests in the log counted in.

local ADDON, ns = ...

ns.Experience = {}
local Experience = ns.Experience
local Compat = ns.Compat
local L = ns.L

-- What each level takes, from 1. The game tells only the current one, and the rest is scaled by it.
local TAKES = {
	400, 900, 1400, 2100, 2800, 3600, 4500, 5400, 6500, 7600, 8800, 10100, 11400, 12900, 14400, 16000, 17700, 19400, 21300, 23200,
	25200, 27300, 29400, 31700, 34000, 36400, 38900, 41400, 44300, 47400, 50800, 54500, 58600, 62800, 67100, 71600, 76100, 80800, 85700, 90700,
	95800, 101000, 106300, 111800, 117500, 123200, 129100, 135100, 141200, 147500, 153900, 160400, 167100, 173900, 180800, 187900, 195000, 202300, 209800,
}
-- More than this many levels is no gap to fight away, so no number is said.
local WORTH_SAYING = 1.5
local SECONDS = 5

-- Experience from here to the start of a level.
function Experience:Until(target)
	local level = ns:PlayerLevel()
	local have, need = Compat.LevelXP()
	if not need or not target or target <= level or not TAKES[level] or not TAKES[target - 1] then
		return nil
	end
	local later = 0
	for i = level + 1, target - 1 do
		later = later + TAKES[i]
	end
	return need - have + later * need / TAKES[level], need
end

-- What the finished quests in the log will give.
function Experience:Banked()
	local quest, time = ns.Quest, GetTime()
	quest:Scan()
	local kept = self.kept
	if kept and kept.generation == quest.generation and time - kept.time < SECONDS then
		return kept.sum
	end
	local sum = 0
	for id in pairs(quest.complete) do
		local reward = quest:IsOnQuest(id) and quest:Rewards(id)
		sum = sum + (reward and reward.xp or 0)
	end
	self.kept = { generation = quest.generation, time = time, sum = sum }
	return sum
end

local function rounded(xp)
	local step = xp >= 1000 and 100 or 50
	return math.ceil(xp / step) * step
end

-- One sentence for a level that is close, or nothing.
function Experience:Line(target)
	local short, need = self:Until(target)
	if not short then
		return nil
	end
	local banked = self:Banked()
	if banked >= short then
		self.said = true
		return L["Your finished quests are enough for that: hand them in."]
	end
	if short - banked > need * WORTH_SAYING then
		return nil
	end
	self.said = true
	return (banked > 0 and L["About %d XP to go, finished quests counted in."] or L["About %d XP to go."]):format(rounded(short - banked))
end

function Experience:With(text, target)
	local line = self:Line(target)
	return line and text .. " " .. line or text
end

-- The number is on the screen, so it follows the fights.
ns.Events:On("PLAYER_XP_UPDATE", function()
	if Experience.said then
		Experience.said = nil
		ns:RequestRefresh()
	end
end)
