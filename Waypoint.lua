-- Minimap and world-map pins for the current guide waypoint.

local ADDON, ns = ...

ns.Waypoint = {}
local Waypoint = ns.Waypoint
local Compat = ns.Compat
local L = ns.L
local Skin = ns.Skin

local math_sqrt = math.sqrt
local math_sin = math.sin
local math_cos = math.cos
local EDGE_PAD = 8
local MEDIA = "Interface\\AddOns\\Trailstone\\Media\\"
local DARK = { 0.05, 0.05, 0.06 }

-- A stone stands on the place with its foot, so the game's own mark below stays readable.
-- Sizes in units: the picture, the part the pointer feels, the foot under the middle, the sign and its height above the middle.
local STONE = { size = 36, width = 26, height = 34, foot = 14.4, sign = 18.6, signUp = 4.8 }
-- On the minimap a coin, its middle on the place. The disc fills 30 of the 32 points of its picture.
local DISC = 32 / 30
local COIN = { edge = 23, fill = 19.4, sign = 14.4, nubAt = 11.5, nubEdge = 8, nubFill = 5 }
local DOT = { spot = { edge = 12, fill = 8 }, bend = { edge = 8.4, fill = 5 } }
-- Where the game puts a mark of its own, the stone stands a little higher.
local LIFT = 9
local LIFTED = { accept = true, turnin = true, kill = true, collect = true, talk = true, fly = true }
local POINTED_AT = 1.15

local ACTION_SIGN = {
	accept = "accept", turnin = "turnin", talk = "talk", kill = "kill", collect = "collect",
	fly = "fly", boat = "boat", zeppelin = "zeppelin", tram = "tram", hearth = "hearth",
}
local SERVICE_SIGN = {
	repair = "repair", corpse = "corpse", spirit = "spirit", vendor = "vendor", inn = "hearth", flight = "fly",
	food = "food", ammo = "ammo", class = "trainer", weapon = "trainer", ride = "trainer", profession = "trainer", recipe = "vendor",
}

local outdoorRadius = {
	[0] = 233.333,
	[1] = 200,
	[2] = 166.667,
	[3] = 133.333,
	[4] = 100,
	[5] = 66.667,
}
local indoorRadius = {
	[0] = 150,
	[1] = 120,
	[2] = 90,
	[3] = 60,
	[4] = 40,
	[5] = 25,
}


local function frameNumber(frame, method)
	if not frame or not frame[method] then
		return nil
	end
	local ok, value = pcall(frame[method], frame)
	if not ok then
		return nil
	end
	return Compat.Number(value)
end

local function viewRadius()
	if C_Minimap and C_Minimap.GetViewRadius then
		local radius = Compat.Number(Compat.Call(C_Minimap.GetViewRadius))
		if radius and radius > 0 then
			return radius
		end
	end
	if not Minimap or not Minimap.GetZoom then
		return outdoorRadius[0]
	end
	local zoom = Compat.Number(Compat.Call(Minimap.GetZoom, Minimap)) or 0
	local indoors = false
	if GetCVar and Minimap.GetZoom then
		local outdoorZoom = Compat.Number(tonumber(GetCVar("minimapZoom")))
		indoors = outdoorZoom ~= nil and outdoorZoom ~= zoom
	end
	local tableForZoom = indoors and indoorRadius or outdoorRadius
	return tableForZoom[zoom] or outdoorRadius[0]
end

local function rotateMinimap()
	return GetCVar and GetCVar("rotateMinimap") == "1"
end

local function mapSize(mapId)
	if not (C_Map and C_Map.GetMapWorldSize) then
		return nil
	end
	local width, height = Compat.Call(C_Map.GetMapWorldSize, mapId)
	width = Compat.Number(width)
	height = Compat.Number(height)
	if not width or not height or width <= 0 or height <= 0 then
		return nil
	end
	return width, height
end

local function playerOnMap(point)
	local playerMap = Compat.PlayerMap()
	if not playerMap then
		return nil
	end
	local px, py = Compat.PlayerMapPos(playerMap)
	if point and playerMap ~= point.mapId then
		-- Stay on the waypoint map when the client reports a child or indoor map.
		local parentX, parentY = Compat.PlayerMapPos(point.mapId)
		if parentX then
			return point.mapId, parentX, parentY
		end
	end
	if not px then
		return nil
	end
	return playerMap, px, py
end

local function worldDelta(point)
	if not point then
		return nil
	end
	local playerMap, px, py = playerOnMap(point)
	if not playerMap or not px then
		return nil
	end

	local continent1, wx1, wy1 = Compat.WorldPos(playerMap, px * 100, py * 100)
	local continent2, wx2, wy2 = Compat.PlaceWorldPos(point.mapId, point.x, point.y)
	if wx1 and wx2 and (not continent1 or not continent2 or continent1 == continent2) then
		return wx2 - wx1, wy2 - wy1
	end

	if playerMap ~= point.mapId then
		return nil
	end
	local width, height = mapSize(point.mapId)
	if not width then
		return nil
	end
	-- Map +x is east and +y is south. World +x is north and +y is west.
	local north = (py - (point.y / 100)) * height
	local west = (px - (point.x / 100)) * width
	return north, west
end

local function worldMapOpen()
	return WorldMapFrame and WorldMapFrame.IsShown and WorldMapFrame:IsShown()
end

-- The job first. Whose pin it is comes last.
local function showTooltip(self)
	if not GameTooltip then
		return
	end
	GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
	-- The pin marks the errand while one is running, not the step behind it.
	local info = ns.nav and ns.DescribeTrainerNav and ns:DescribeTrainerNav()
	if not info then
		local step = ns:GetLiveStep()
		info = step and ns:DescribeStep(step)
	end
	if info and info.headline then
		GameTooltip:SetText(info.headline, 1, 1, 1, 1, true)
		if ns.nav and info.detail then
			GameTooltip:AddLine(info.detail, 0.8, 0.8, 0.83, true)
		end
	else
		GameTooltip:SetText(L["Trailstone"])
	end
	local way = ns.nav and ns.Trips:Say(ns.Trips:Current())
	if way then
		GameTooltip:AddLine(way, 0.8, 0.8, 0.83, true)
	elseif info and info.way then
		GameTooltip:AddLine(info.way, 0.8, 0.8, 0.83, true)
	end
	if not ns.nav and self.spot and self.spot.targets then
		GameTooltip:AddLine(ns:SayList(self.spot.targets), 0.8, 0.8, 0.83, true)
	end
	if info and info.headline then
		GameTooltip:AddLine(L["Trailstone"], 0.6, 0.62, 0.67)
	end
	GameTooltip:Show()
end

local function ensurePin(name, parent)
	local pin = _G[name]
	if not pin then
		pin = CreateFrame("Frame", name, parent)
	end
	pin:SetParent(parent)
	pin:SetFrameStrata("TOOLTIP")
	pin:EnableMouse(true)
	-- A pin made by an older version keeps its pictures. They must not show under the new ones.
	for _, old in ipairs({ "glow", "dot", "icon", "ring", "rim" }) do
		if pin[old] then
			pin[old]:Hide()
		end
	end
	if not pin.sign then
		local function layer(name, level, sub)
			pin[name] = pin:CreateTexture(nil, level, nil, sub)
			pin[name]:SetPoint("CENTER")
		end
		layer("edge", "BACKGROUND", 1)
		layer("fill", "BACKGROUND", 2)
		layer("core", "BORDER", 1)
		layer("sign", "ARTWORK", 1)
		layer("nubEdge", "OVERLAY", 1)
		layer("nubFill", "OVERLAY", 2)
		for _, part in ipairs({ "nubEdge", "nubFill" }) do
			pin[part]:SetTexture(MEDIA .. "coin")
			pin[part]:Hide()
		end
		pin.edge:SetVertexColor(DARK[1], DARK[2], DARK[3], 0.95)
		pin.core:SetVertexColor(DARK[1], DARK[2], DARK[3])
		pin.nubEdge:SetVertexColor(DARK[1], DARK[2], DARK[3])
	end
	-- Paint everything again: the pictures may be from before a reload.
	pin.shape, pin.signName, pin.red = nil, nil, nil
	pin:SetScript("OnEnter", function(self)
		self.pointed = true
		showTooltip(self)
	end)
	-- A pin that is hidden under the pointer hears no leave.
	pin:SetScript("OnHide", function(self)
		self.pointed = false
	end)
	pin:SetScript("OnLeave", function(self)
		self.pointed = false
		if GameTooltip then
			GameTooltip:Hide()
		end
	end)
	return pin
end

local function worldMapCanvas()
	if WorldMapFrame and WorldMapFrame.GetCanvas then
		local ok, canvas = pcall(WorldMapFrame.GetCanvas, WorldMapFrame)
		if ok and canvas then
			return canvas
		end
	end
	return WorldMapDetailFrame or WorldMapButton
end

local function worldMapId()
	if WorldMapFrame and WorldMapFrame.GetMapID then
		local ok, mapId = pcall(WorldMapFrame.GetMapID, WorldMapFrame)
		if ok then
			return Compat.Number(mapId)
		end
	end
	return nil
end

local function minimapScreenCenter()
	if not Minimap or not Minimap.GetCenter then
		return nil
	end
	local ok, cx, cy = pcall(Minimap.GetCenter, Minimap)
	if not ok then
		return nil
	end
	cx = Compat.Number(cx)
	cy = Compat.Number(cy)
	local width = frameNumber(Minimap, "GetWidth")
	if not cx or not cy or not width or width <= 0 then
		return nil
	end
	local mapScale = frameNumber(Minimap, "GetEffectiveScale") or 1
	local uiScale = frameNumber(UIParent, "GetEffectiveScale") or 1
	if uiScale <= 0 then
		uiScale = 1
	end
	local scale = mapScale / uiScale
	return cx * scale, cy * scale, width * scale, scale
end

local function signFor(spot)
	if spot and spot.flight then
		return "fly"
	end
	if ns.nav then
		return SERVICE_SIGN[ns.nav.kind] or "vendor"
	end
	-- A point to pass is a place on the map, not the work at the end of the way.
	if spot and spot.passing then
		return "pass"
	end
	local step = (ns.GetLiveStep and ns:GetLiveStep()) or (ns.GetCurrentStep and ns:GetCurrentStep())
	return step and (ACTION_SIGN[step.action] or step.confirm and "confirm") or "pass"
end

local function sizeStone(pin, grow)
	-- It grows from its foot, so it stays on the place.
	local up = STONE.foot * (grow - 1)
	pin:SetSize(STONE.width, STONE.height)
	for _, part in ipairs({ "edge", "fill", "core" }) do
		pin[part]:SetSize(STONE.size * grow, STONE.size * grow)
		pin[part]:SetPoint("CENTER", 0, up)
	end
	pin.sign:SetSize(STONE.sign * grow, STONE.sign * grow)
	pin.sign:SetPoint("CENTER", 0, up + STONE.signUp * grow)
end

local function sizeDisc(pin, size)
	pin:SetSize(size.edge, size.edge)
	pin.edge:SetSize(size.edge * DISC, size.edge * DISC)
	pin.fill:SetSize(size.fill * DISC, size.fill * DISC)
	for _, part in ipairs({ "edge", "fill", "sign" }) do
		pin[part]:SetPoint("CENTER", 0, 0)
	end
	if size.sign then
		pin.sign:SetSize(size.sign, size.sign)
	end
end

-- shape: "stone" is where to go now, "hollow" where to go after that, "coin" the minimap, "spot" and "bend" the dots.
-- Asked many times a second, so only what changed is painted.
local function paintPin(pin, shape)
	local stone = shape == "stone" or shape == "hollow"
	local signed = stone or shape == "coin"
	local grow = stone and pin.pointed and POINTED_AT or 1
	local color = Skin.colors.arrow
	local fresh = pin.shape ~= shape
	if fresh then
		pin.edge:SetTexture(MEDIA .. (stone and "pin-edge" or "coin"))
		pin.fill:SetTexture(MEDIA .. (stone and "pin-fill" or "coin"))
		pin.core:SetTexture(MEDIA .. "pin-core")
		pin.core:SetShown(shape == "hollow")
		pin.sign:SetShown(signed)
		if not stone then
			sizeDisc(pin, shape == "coin" and COIN or DOT[shape])
		end
	end
	if stone and (fresh or pin.grown ~= grow) then
		sizeStone(pin, grow)
	end
	if fresh or pin.red ~= color[1] or pin.green ~= color[2] or pin.blue ~= color[3] then
		pin.red, pin.green, pin.blue = color[1], color[2], color[3]
		pin.fill:SetVertexColor(color[1], color[2], color[3])
		pin.nubFill:SetVertexColor(color[1], color[2], color[3])
		local ink = shape == "hollow" and color or DARK
		pin.sign:SetVertexColor(ink[1], ink[2], ink[3])
	end
	pin.shape, pin.grown = shape, grow
	local sign = signed and signFor(pin.spot) or nil
	if sign and pin.signName ~= sign then
		pin.signName = sign
		pin.sign:SetTexture(MEDIA .. "sign-" .. sign)
	end
end

-- A place outside the minimap: a small point on the rim of the coin, on the side where the place is.
local function paintNub(pin, east, up)
	local beyond = east ~= nil
	if beyond then
		pin.nubEdge:SetPoint("CENTER", east * COIN.nubAt, up * COIN.nubAt)
		pin.nubFill:SetPoint("CENTER", east * COIN.nubAt, up * COIN.nubAt)
	end
	if pin.beyond ~= beyond then
		pin.beyond = beyond
		pin.nubEdge:SetSize(COIN.nubEdge * DISC, COIN.nubEdge * DISC)
		pin.nubFill:SetSize(COIN.nubFill * DISC, COIN.nubFill * DISC)
		pin.nubEdge:SetShown(beyond)
		pin.nubFill:SetShown(beyond)
	end
end

local function mapPercentOnShownMap(point, shownMap)
	if not point then
		return nil
	end
	if not shownMap or shownMap == point.mapId then
		return point.x, point.y
	end
	local x, y = Compat.TranslateMapPos(point.mapId, point.x, point.y, shownMap)
	if not x then
		return nil
	end
	if x < 0 or x > 100 or y < 0 or y > 100 then
		return nil
	end
	return x, y
end

function Waypoint:Create()
	if UIParent then
		self.minimapPin = ensurePin("TrailstoneMinimapPin", UIParent)
		self.minimapPin:SetFrameLevel(200)
		self.minimapPin:Hide()
	end
	local canvas = worldMapCanvas()
	if canvas then
		self.worldPin = ensurePin("TrailstoneWorldMapPin", canvas)
		self.worldPin:Hide()
	end
	if not self.ticker then
		self.ticker = CreateFrame("Frame")
		self.ticker:SetScript("OnUpdate", function(_, elapsed)
			Waypoint.elapsed = (Waypoint.elapsed or 0) + elapsed
			if Waypoint.elapsed < 0.05 then
				return
			end
			Waypoint.elapsed = 0
			ns.Events.Try(Waypoint.Update, Waypoint)
		end)
	end
end

function Waypoint:UpdateMinimap(point)
	local pin = self.minimapPin
	if not pin or not Minimap then
		return
	end
	if worldMapOpen() or (Minimap.IsShown and not Minimap:IsShown()) then
		pin:Hide()
		return
	end
	local north, west = worldDelta(point)
	if not north then
		pin:Hide()
		return
	end

	local east = -west
	local up = north
	if rotateMinimap() then
		local facing = Compat.Facing() or 0
		local s, c = math_sin(facing), math_cos(facing)
		local across = east * c + up * s
		up = up * c - east * s
		east = across
	end

	local radius = viewRadius()
	local dist = math_sqrt(east * east + up * up)
	local beyond = dist > radius
	if beyond then
		local scale = radius / dist
		east = east * scale
		up = up * scale
	end

	local cx, cy, width = minimapScreenCenter()
	if not cx then
		pin:Hide()
		return
	end
	local half = width / 2
	local pixels = (half - EDGE_PAD) / radius
	-- Forever draws the minimap above ordinary frames, so keep the pin on UIParent
	-- and on the tooltip strata.
	pin:SetParent(UIParent)
	pin:SetFrameStrata("TOOLTIP")
	pin:SetFrameLevel(200)
	pin:ClearAllPoints()
	pin:SetPoint("CENTER", UIParent, "BOTTOMLEFT", cx + east * pixels, cy + up * pixels)
	pin.spot = point
	paintPin(pin, "coin")
	paintNub(pin, beyond and east / radius or nil, beyond and up / radius or nil)
	pin:Show()
end

-- The map draws its canvas larger while the player looks closer. The game's own marks undo that, and so do ours.
local function canvasScale()
	local scale = frameNumber(WorldMapFrame, "GetCanvasScale")
	return scale and scale > 0 and scale or 1
end

-- Over which other pins each one lies.
local LEVEL = { stone = 84, hollow = 82, spot = 80, bend = 80 }

local function placeOnMap(pin, point, shape)
	local canvas = worldMapCanvas()
	if not pin or not canvas then
		return
	end
	if pin:GetParent() ~= canvas then
		pin:SetParent(canvas)
	end
	local shown = worldMapOpen()
	local mapId = worldMapId()
	local x, y = mapPercentOnShownMap(point, mapId)
	if not shown or not x then
		pin:Hide()
		return
	end
	local width = frameNumber(canvas, "GetWidth")
	local height = frameNumber(canvas, "GetHeight")
	if not width or not height or width <= 0 or height <= 0 then
		pin:Hide()
		return
	end
	local scale = canvasScale()
	if pin.undone ~= scale then
		pin.undone = scale
		pin:SetScale(1 / scale)
	end
	pin.spot = point
	paintPin(pin, shape)
	pin:SetFrameLevel(LEVEL[shape])
	local up = 0
	if shape == "stone" or shape == "hollow" then
		up = STONE.foot + (LIFTED[pin.signName] and LIFT or 0)
	end
	-- Distances count in the pin's own scale.
	pin:ClearAllPoints()
	pin:SetPoint("CENTER", canvas, "TOPLEFT", (x / 100) * width * scale, -(y / 100) * height * scale + up)
	pin:Show()
end

function Waypoint:UpdateWorldMap(point)
	placeOnMap(self.worldPin, point, "stone")
end

function Waypoint:Update()
	if not self.minimapPin and not self.worldPin then
		self:Create()
	end
	local point = ns:GetNavPoint()
	if ns.db and (ns.db.showWaypoints == false or ns.db.hidden) then
		point = nil
	end
	if not point then
		if self.minimapPin then
			self.minimapPin:Hide()
		end
		if self.worldPin then
			self.worldPin:Hide()
		end
		self:UpdateOtherPins()
		return
	end
	self:UpdateMinimap(point)
	self:UpdateWorldMap(point)
	self:UpdateOtherPins(not ns.nav and ns:GetLiveStep(), point.flight)
end

-- The rest of the way, and the other places of a hunt, as dots. A place that comes after a flight is a hollow stone.
function Waypoint:UpdateOtherPins(step, flight)
	self.otherPins = self.otherPins or {}
	local open = worldMapOpen()
	local spots = step and open and ns:OtherSpots(step) or {}
	local passing = step and open and ns:NextOnPath(step) and true or false
	local after
	if flight and open then
		after = ns.nav or step and ns:StepPoint(step) or nil
		spots[#spots + 1] = after
	end
	for i = 1, #spots do
		local spot = spots[i]
		if not self.otherPins[i] and worldMapCanvas() then
			self.otherPins[i] = ensurePin("TrailstoneWorldMapSpot" .. i, worldMapCanvas())
		end
		if self.otherPins[i] then
			local last = spot == after or (passing and not flight and spot == step.gotoPoint)
			placeOnMap(self.otherPins[i], spot, last and "hollow" or passing and "bend" or "spot")
		end
	end
	for i = #spots + 1, #self.otherPins do
		self.otherPins[i]:Hide()
	end
end
