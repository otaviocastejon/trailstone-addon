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
local MINIMAP_PIN_SIZE = 17
local WORLD_PIN_SIZE = 16
local OTHER_PIN_SIZE = 11
local EDGE_PAD = 8
-- The ring art leaves a hole of just this share for the icon.
local RING = 2.1
local MEDIA = "Interface\\AddOns\\Trailstone\\Media\\"

local ACTION_ICON = {
	accept = "Interface\\GossipFrame\\AvailableQuestIcon",
	turnin = "Interface\\GossipFrame\\ActiveQuestIcon",
	talk = "Interface\\GossipFrame\\GossipGossipIcon",
	kill = "Interface\\Icons\\Ability_DualWield",
	collect = "Interface\\Icons\\INV_Misc_Bag_10",
	fly = "Interface\\Icons\\Ability_Mount_Wyvern_01",
	boat = "Interface\\Icons\\INV_Misc_Anchor",
	zeppelin = "Interface\\Icons\\INV_Misc_EngGizmos_06",
	tram = "Interface\\Icons\\INV_Misc_Gear_01",
	hearth = "Interface\\Icons\\INV_Misc_Rune_01",
}
local SERVICE_ICON = {
	repair = "Interface\\Icons\\Trade_BlackSmithing",
	corpse = "Interface\\Icons\\INV_Misc_Bone_HumanSkull_01",
	spirit = "Interface\\Icons\\Spell_Holy_Resurrection",
	vendor = "Interface\\Icons\\INV_Misc_Coin_01",
	inn = "Interface\\Icons\\INV_Misc_Rune_01",
	flight = "Interface\\Icons\\Ability_Mount_Wyvern_01",
	food = "Interface\\Icons\\INV_Misc_Food_15",
	ammo = "Interface\\Icons\\INV_Ammo_Arrow_02",
	class = "Interface\\GossipFrame\\TrainerGossipIcon",
}
local PROFESSION_ICON = {
	Alchemy = "Interface\\Icons\\Trade_Alchemy",
	Blacksmithing = "Interface\\Icons\\Trade_BlackSmithing",
	Enchanting = "Interface\\Icons\\Trade_Engraving",
	Engineering = "Interface\\Icons\\Trade_Engineering",
	Herbalism = "Interface\\Icons\\Trade_Herbalism",
	Leatherworking = "Interface\\Icons\\Trade_LeatherWorking",
	Mining = "Interface\\Icons\\Trade_Mining",
	Skinning = "Interface\\Icons\\INV_Misc_Pelt_Wolf_01",
	Tailoring = "Interface\\Icons\\Trade_Tailoring",
	Cooking = "Interface\\Icons\\INV_Misc_Food_15",
	["First Aid"] = "Interface\\Icons\\Spell_Holy_SealOfSacrifice",
	Fishing = "Interface\\Icons\\Trade_Fishing",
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

local lastError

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

local function ensurePin(name, parent, size)
	local pin = _G[name]
	if not pin then
		pin = CreateFrame("Frame", name, parent)
	end
	pin:SetParent(parent)
	pin:SetSize(size, size)
	pin:SetFrameStrata("HIGH")
	pin:SetFrameLevel(80)
	pin:EnableMouse(true)
	if pin.glow then
		pin.glow:Hide()
	end
	if pin.dot then
		pin.dot:Hide()
	end
	if not pin.icon then
		pin.icon = pin:CreateTexture(nil, "ARTWORK")
	end
	pin.icon:SetAllPoints()
	pin.icon:Show()
	-- The game has its own quest marks on the map. The ring says this one is ours.
	if not pin.ring then
		pin.rim = pin:CreateTexture(nil, "BACKGROUND", nil, 1)
		pin.rim:SetTexture(MEDIA .. "ring-edge.tga")
		pin.rim:SetPoint("CENTER")
		pin.ring = pin:CreateTexture(nil, "BACKGROUND", nil, 2)
		pin.ring:SetTexture(MEDIA .. "ring-fill.tga")
		pin.ring:SetPoint("CENTER")
		if pin.CreateMaskTexture and pin.icon.AddMaskTexture then
			local round = pin:CreateMaskTexture()
			round:SetTexture("Interface\\CharacterFrame\\TempPortraitAlphaMask", "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
			round:SetAllPoints(pin.icon)
			pin.icon:AddMaskTexture(round)
		end
	end
	pin.rim:SetSize(size * RING, size * RING)
	pin.ring:SetSize(size * RING, size * RING)
	pin:SetAlpha(1)
	pin:SetScript("OnEnter", function(self)
		if not GameTooltip then
			return
		end
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:SetText(L["Trailstone"])
		-- The pin marks the errand while one is running, not the step behind it.
		local info = ns.nav and ns.DescribeTrainerNav and ns:DescribeTrainerNav()
		if not info then
			local step = ns:GetLiveStep()
			info = step and ns:DescribeStep(step)
		end
		if info and info.headline then
			GameTooltip:AddLine(info.headline, 1, 1, 1, true)
			if ns.nav and info.detail then
				GameTooltip:AddLine(info.detail, 0.8, 0.8, 0.83, true)
			end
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
		GameTooltip:Show()
	end)
	pin:SetScript("OnLeave", function()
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

local function isGameIcon(texture)
	return type(texture) == "string" and texture:find("Interface\\Icons\\", 1, true) == 1
end

local function pinTexture()
	if ns.nav then
		if ns.nav.kind == "profession" then
			return PROFESSION_ICON[ns.nav.skill] or "Interface\\Icons\\INV_Misc_Note_02"
		end
		return SERVICE_ICON[ns.nav.kind] or "Interface\\Icons\\INV_Misc_Bag_08"
	end
	local step = (ns.GetLiveStep and ns:GetLiveStep()) or (ns.GetCurrentStep and ns:GetCurrentStep())
	local action = step and step.action
	if action and ACTION_ICON[action] then
		return ACTION_ICON[action]
	end
	if step and step.confirm then
		return "Interface\\Icons\\INV_Misc_Note_01"
	end
	return "Interface\\Icons\\INV_Misc_Map_01"
end

local function paintPin(pin)
	if not pin or not pin.icon then
		return
	end
	-- A point to pass is a place on the map, not the work at the end of the way.
	local texture = pin.spot and pin.spot.flight and SERVICE_ICON.flight or not ns.nav and pin.spot and pin.spot.passing and "Interface\\Icons\\INV_Misc_Map_01" or pinTexture()
	local accent = Skin.colors.arrow
	pin.ring:SetVertexColor(accent[1], accent[2], accent[3])
	pin.icon:SetTexture(texture)
	if isGameIcon(texture) then
		pin.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
	else
		pin.icon:SetTexCoord(0, 1, 0, 1)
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
		self.minimapPin = ensurePin("TrailstoneMinimapPin", UIParent, MINIMAP_PIN_SIZE)
		self.minimapPin:SetFrameStrata("TOOLTIP")
		self.minimapPin:SetFrameLevel(200)
		self.minimapPin:Hide()
	end
	local canvas = worldMapCanvas()
	if canvas then
		self.worldPin = ensurePin("TrailstoneWorldMapPin", canvas, WORLD_PIN_SIZE)
		self.worldPin:SetFrameStrata("TOOLTIP")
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
			local ok, err = pcall(Waypoint.Update, Waypoint)
			if not ok and err ~= lastError then
				lastError = err
				ns.Events.lastError = tostring(err)
				if ns.Print then
					ns:Print(tostring(err))
				end
			end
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
	if dist > radius then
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
	paintPin(pin)
	pin:Show()
end

local function placeOnMap(pin, point)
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
	pin:ClearAllPoints()
	pin:SetPoint("CENTER", canvas, "TOPLEFT", (x / 100) * width, -(y / 100) * height)
	pin.spot = point
	paintPin(pin)
	pin:Show()
end

function Waypoint:UpdateWorldMap(point)
	placeOnMap(self.worldPin, point)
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
	self:UpdateOtherPins(not ns.nav and ns:GetLiveStep())
end

-- The other places of a hunt, smaller and fainter than the one the arrow takes.
function Waypoint:UpdateOtherPins(step)
	self.otherPins = self.otherPins or {}
	local spots = step and worldMapOpen() and ns:OtherSpots(step) or {}
	-- The arrow leads to a flight master first, so the place itself gets a small pin.
	if step and worldMapOpen() and ns.Trips:Point() then
		spots[#spots + 1] = ns:StepPoint(step)
	end
	for i = 1, #spots do
		if not self.otherPins[i] and worldMapCanvas() then
			self.otherPins[i] = ensurePin("TrailstoneWorldMapSpot" .. i, worldMapCanvas(), OTHER_PIN_SIZE)
			self.otherPins[i]:SetAlpha(0.7)
		end
		if self.otherPins[i] then
			placeOnMap(self.otherPins[i], spots[i])
		end
	end
	for i = #spots + 1, #self.otherPins do
		self.otherPins[i]:Hide()
	end
end
