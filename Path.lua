-- Points to pass on the way to a step: a cave mouth, the foot of a ramp. The arrow takes them in order.

local ADDON, ns = ...

ns.Path = {}
local Path = ns.Path
local Compat = ns.Compat

local PASSED = 20
-- This close to the end, or this close to the line between two points, the player is already on the way.
local CLOSE = 40
local BESIDE = 20
-- A longer pause or a bigger jump means an errand, a death, or a portal. Look again from the start.
local PAUSE = 5
local JUMP = 150
local LOOK_EVERY = 0.2

local function between(a, b)
	local c1, x1, y1 = Compat.WorldPos(a.mapId, a.x, a.y)
	local c2, x2, y2 = Compat.PlaceWorldPos(b.mapId, b.x, b.y)
	if x1 and x2 and (not c1 or not c2 or c1 == c2) then
		return math.sqrt((x1 - x2) ^ 2 + (y1 - y2) ^ 2)
	end
end

-- How far the player is from the line between two points, from the three distances alone.
local function besideLine(toA, toB, length)
	if not (toA and toB and length) or length < 1 then
		return nil
	end
	local along = (toA * toA - toB * toB + length * length) / (2 * length)
	if along < 0 or along > length then
		return nil
	end
	return math.sqrt(math.max(0, toA * toA - along * along))
end

local function indoors()
	return IsIndoors and Compat.Call(IsIndoors) and true or false
end

-- The place in the path to aim for, for a player who has just turned to this step.
local function startAt(points)
	local last = #points
	local toEnd = ns.Arrow:GetDistance(points[last])
	if not toEnd then
		return 1
	end
	local inside = between(points[last - 1], points[last])
	if toEnd <= CLOSE or (indoors() and inside and toEnd <= inside + CLOSE) then
		return last
	end
	for i = last - 1, 1, -1 do
		local here = ns.Arrow:GetDistance(points[i])
		if here and here <= PASSED then
			return i + 1
		end
		local beside = besideLine(here, ns.Arrow:GetDistance(points[i + 1]), between(points[i], points[i + 1]))
		if beside and beside <= BESIDE then
			return i + 1
		end
	end
	return 1
end

-- Not "path": that word on a step means it only teaches a flight path.
local function pathOf(step)
	if not step.passage then
		step.passage = {}
		for i = 1, #step.via do
			step.passage[i] = step.via[i]
		end
		step.passage[#step.passage + 1] = step.gotoPoint
	end
	return step.passage
end

local function look(step, now)
	local points = pathOf(step)
	local state = Path.state
	local yards = state and state.step == step and ns.Arrow:GetDistance(points[state.at])
	local fresh = not state or state.step ~= step or now - state.seen > PAUSE
		or (yards and state.yards and math.abs(yards - state.yards) > JUMP)
	if not fresh and state.at == #points then
		-- Gone back out, for a vendor or a fight elsewhere.
		local first = between(points[1], points[#points])
		fresh = yards and first and yards > first + JUMP
	end
	if fresh then
		state = { step = step, at = startAt(points) }
		Path.state = state
	else
		-- Reaching a later point counts for the ones before it.
		for i = #points - 1, state.at, -1 do
			local here = ns.Arrow:GetDistance(points[i])
			if here and here <= PASSED then
				state.at = i + 1
				break
			end
		end
	end
	state.seen = now
	state.yards = ns.Arrow:GetDistance(points[state.at])
	return state
end

-- The next point to pass, or nil once only the step's own place is left.
function ns:NextOnPath(step)
	if not step or not step.via or not step.gotoPoint then
		return nil
	end
	local now = GetTime and Compat.Number(GetTime()) or 0
	local state = Path.state
	if not state or state.step ~= step or now - state.seen >= LOOK_EVERY then
		state = look(step, now)
	end
	return step.via[state.at], state.at
end
