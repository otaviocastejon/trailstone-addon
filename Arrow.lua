-- On-screen arrow and current objective text.

local ADDON, ns = ...

ns.Arrow = {}
local Arrow = ns.Arrow
local Compat = ns.Compat
local L = ns.L
local Skin = ns.Skin

local ARRIVE_YARDS = 12
local UPDATE_INTERVAL = 0.05

local math_sqrt = math.sqrt
local math_atan2 = math.atan2

local tick = {
	stamp = 0,
	mapId = nil,
	px = nil,
	py = nil,
	facing = 0,
	point = nil,
	dist = nil,
	angle = nil,
}

local function pointKey(point)
	if not point then
		return nil
	end
	return tostring(point.mapId) .. ":" .. tostring(point.x) .. ":" .. tostring(point.y)
end

local function snapshotPlayer()
	tick.mapId = Compat.PlayerMap() or tick.mapId
	tick.facing = Compat.Facing() or tick.facing or 0
	if tick.mapId then
		local px, py = Compat.PlayerMapPos(tick.mapId)
		if px then
			tick.px, tick.py = px, py
		end
	end
end

local function measure(point)
	tick.dist = nil
	tick.angle = nil
	tick.point = point
	if not point or not tick.px then
		return
	end

	local playerMap = tick.mapId
	local px, py = tick.px, tick.py
	if playerMap ~= point.mapId then
		-- Stay on the waypoint map when the client reports a child map.
		local parentPosX, parentPosY = Compat.PlayerMapPos(point.mapId)
		if parentPosX then
			playerMap = point.mapId
			px, py = parentPosX, parentPosY
		end
	end

	local continent1, wx1, wy1 = Compat.WorldPos(playerMap or point.mapId, px * 100, py * 100)
	local continent2, wx2, wy2 = Compat.PlaceWorldPos(point.mapId, point.x, point.y)
	if wx1 and wx2 and (not continent1 or not continent2 or continent1 == continent2) then
		-- World +x is north, +y is west. Facing 0 is north and grows toward west.
		local dx = wx2 - wx1
		local dy = wy2 - wy1
		tick.dist = math_sqrt(dx * dx + dy * dy)
		tick.angle = math_atan2(dy, dx) - (tick.facing or 0)
		return
	end

	if point.mapId ~= tick.mapId then
		return
	end

	-- Map +x is east, +y is south.
	local north = tick.py - (point.y / 100)
	local west = tick.px - (point.x / 100)
	tick.dist = math_sqrt(north * north + west * west) * 1000
	tick.angle = math_atan2(west, north) - (tick.facing or 0)
end

function Arrow:Prepare(point, force)
	local now = GetTime and GetTime() or 0
	if not force and tick.stamp == now and pointKey(tick.point) == pointKey(point) then
		return
	end
	tick.stamp = now
	snapshotPlayer()
	measure(point)
end

function Arrow:Create()
	if self.frame and self.frame.skinVersion == Skin.VERSION then
		return
	end

	Skin.RetireOlder("TrailstoneArrow")
	Skin.RetireOlder("TrailstoneArrowHud")
	local db = ns.db.arrow
	local frameName = "TrailstoneArrowHud" .. Skin.VERSION
	local existing = _G[frameName]
	if existing and existing.skinVersion == Skin.VERSION and existing.job then
		self.frame = existing
		self.elapsed = 0
		self.wasArrived = false
		self:ApplyLock()
		if ns.ApplyScale then
			ns:ApplyScale()
		end
		return
	end
	if existing then
		existing:Hide()
		existing:SetParent(nil)
	end

	local frame = CreateFrame("Button", frameName, UIParent)
	frame:SetSize(120, 76)
	frame:SetClampedToScreen(true)
	frame:SetPoint(db.point or "TOP", UIParent, db.point or "TOP", db.x or 0, db.y or -140)
	frame:SetMovable(true)
	frame:EnableMouse(true)
	frame:RegisterForDrag("LeftButton")
	frame:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	frame.dragged = false
	frame:SetScript("OnDragStart", function(self)
		if ns.db.locked then
			return
		end
		self.dragged = true
		self:StartMoving()
	end)
	frame:SetScript("OnDragStop", function(self)
		self:StopMovingOrSizing()
		local point, _, _, x, y = self:GetPoint(1)
		ns.db.arrow.point = point
		ns.db.arrow.x = x
		ns.db.arrow.y = y
	end)
	frame:SetScript("OnMouseUp", function(self, button)
		if self.dragged then
			self.dragged = false
			return
		end
		if button == "RightButton" then
			ns:ClearTrainerNav()
			ns:ResumeFollow()
		elseif ns.Viewer then
			ns.Viewer:Toggle()
		end
	end)
	frame.skinVersion = Skin.VERSION

	-- Two layers: a dark outline that holds up against snow and sky, and the colour.
	local function layer(level, inkless)
		local tex = frame:CreateTexture(nil, level)
		tex:SetSize(48, 48)
		tex:SetPoint("TOP", 0, -2)
		if inkless then
			tex:SetVertexColor(0.05, 0.05, 0.06, 0.9)
		end
		return tex
	end
	frame.edge = layer("ARTWORK", true)
	frame.fill = layer("OVERLAY")

	frame.dist = Skin.Text(frame, "title")
	frame.dist:SetPoint("TOP", 0, -52)
	frame.job = Skin.Text(frame, "body")
	frame.job:SetPoint("TOP", frame.dist, "BOTTOM", 0, -2)
	frame.job:SetWidth(240)
	frame.job:SetWordWrap(false)
	for _, text in ipairs({ frame.dist, frame.job }) do
		-- No panel behind these, so they carry their own contrast in every skin.
		text:SetTextColor(0.96, 0.96, 0.97)
		text:SetShadowColor(0, 0, 0, 1)
		text:SetShadowOffset(1, -1)
	end

	frame:Hide()
	self.frame = frame
	self.elapsed = 0
	self.wasArrived = false
	self:ApplyLock()
	if ns.ApplyScale then
		ns:ApplyScale()
	end
end

function Arrow:ApplySkin()
	local frame = self.frame
	if not frame then
		return
	end
	for _, text in ipairs({ frame.dist, frame.job }) do
		text:SetTextColor(0.96, 0.96, 0.97)
		text:SetShadowColor(0, 0, 0, 1)
	end
	self.look = nil
	self:Update()
end

function Arrow:SetClickable(clickable)
	if self.frame then
		self.frame:EnableMouse(clickable)
	end
end

-- Textures and colours change only when the state does, not on every tick.
local function setLook(frame, look)
	if Arrow.look == look then
		return
	end
	Arrow.look = look
	local art = look == "here" and "ring" or Skin.style.arrow or "arrow"
	frame.edge:SetTexture("Interface\\AddOns\\Trailstone\\Media\\" .. art .. "-edge")
	frame.fill:SetTexture("Interface\\AddOns\\Trailstone\\Media\\" .. art .. "-fill")
	local color = look == "here" and Skin.skins[1].colors.done or Skin.colors.arrow
	frame.fill:SetVertexColor(color[1], color[2], color[3])
	frame.edge:SetShown(look ~= "none")
	frame.fill:SetShown(look ~= "none")
	if look ~= "arrow" then
		frame.edge:SetRotation(0)
		frame.fill:SetRotation(0)
	end
end

local function setText(font, text)
	if font.now ~= text then
		font.now = text
		font:SetText(text)
	end
end

function Arrow:ApplyLock()
	if not self.frame then
		return
	end
	self.frame:SetMovable(not ns.db.locked)
end

function Arrow:SetUpdating(enabled)
	local frame = self.frame
	if not frame or self.updating == enabled then
		return
	end
	self.updating = enabled
	if enabled then
		frame:SetScript("OnUpdate", function(_, elapsed)
			Arrow.elapsed = (Arrow.elapsed or 0) + elapsed
			if Arrow.elapsed < UPDATE_INTERVAL then
				return
			end
			Arrow.elapsed = 0
			ns.Events.Try(Arrow.Update, Arrow)
		end)
	else
		frame:SetScript("OnUpdate", nil)
	end
end

function Arrow:GetDistance(point)
	self:Prepare(point)
	return tick.dist
end

function Arrow:HasArrived(point, yards)
	self:Prepare(point, true)
	local limit = yards or ARRIVE_YARDS
	return tick.dist ~= nil and tick.dist <= limit
end

function Arrow:GetAngle(point)
	self:Prepare(point)
	return tick.angle
end

function Arrow:Update()
	if not self.frame then
		return
	end

	local step = ns.GetLiveStep and ns:GetLiveStep() or ns:GetCurrentStep()
	local nav = ns.nav
	if not step and not nav then
		self.frame:Hide()
		self:SetUpdating(false)
		self.wasArrived = false
		return
	end

	local point = ns:GetNavPoint()
	self:Prepare(point, true)
	ns.Places:Watch(point, step, tick.dist ~= nil and tick.dist <= ARRIVE_YARDS)
	if (ns.db and ns.db.showArrow == false) or ns:IsSidelined() then
		self.frame:Hide()
		self:SetUpdating(true)
		local arrivedHidden = tick.dist ~= nil and tick.dist <= ARRIVE_YARDS
		if arrivedHidden ~= self.wasArrived then
			self.wasArrived = arrivedHidden
			if arrivedHidden then
				ns:RequestRefresh()
			end
		end
		return
	end
	self:SetUpdating(true)
	local frame = self.frame
	if not point then
		frame:Hide()
		return
	end
	frame:Show()

	if tick.dist and tick.dist <= ARRIVE_YARDS then
		setLook(frame, "here")
		setText(frame.dist, ns.Places:Here(point, step))
	elseif tick.dist then
		setLook(frame, "arrow")
		frame.edge:SetRotation(tick.angle)
		frame.fill:SetRotation(tick.angle)
		setText(frame.dist, L["%d yd"]:format(tick.dist))
	else
		setLook(frame, "none")
		setText(frame.dist, Compat.MapName(point.mapId) or L["Another map"])
	end

	-- The card already says what to do. The arrow repeats it only when the card is away.
	if ns.Card and ns.Card:IsShown() then
		-- It does say which of several things is found where it points.
		setText(frame.job, not nav and point.targets and ns:SayList(point.targets) or "")
	else
		local info = nav and ns:DescribeTrainerNav() or ns:DescribeStep(step)
		setText(frame.job, info.way or nav and ns.Trips:Say(ns.Trips:Current()) or info.text or info.headline or "")
	end

	local arrived = tick.dist ~= nil and tick.dist <= ARRIVE_YARDS
	if arrived ~= self.wasArrived then
		self.wasArrived = arrived
		if arrived then
			ns:RequestRefresh()
		end
	end
end
