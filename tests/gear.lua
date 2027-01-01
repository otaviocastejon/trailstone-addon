-- Better armor in the bags is worth a word. Weapons of unknown damage, small steps, and things this class cannot wear are not.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level = 20
local ns = Client:Load(root)
local items = {
	[1] = { "Good Boots", 30, "INVTYPE_FEET", 20 }, [2] = { "Old Boots", 20, "INVTYPE_FEET", 10 }, [3] = { "Nearly Boots", 22, "INVTYPE_FEET", 15 },
	[4] = { "Big Axe", 60, "INVTYPE_2HWEAPON", 10 }, [5] = { "Plate Helm", 60, "INVTYPE_HEAD", 10 }, [6] = { "Later Boots", 60, "INVTYPE_FEET", 40 }, [7] = { "First Cloak", 12, "INVTYPE_CLOAK", 5 },
}
local bag, worn = {}, { [8] = 2 }
local asked = 0
local function id(v) return tonumber(tostring(v):match("(%d+)$")) end
C_Item = { GetItemInfo = function(v) local i = items[id(v)] if i then return i[1], "item:" .. id(v), 2, i[2], i[4], "", "", 1, i[3], 1, 5 end end }
C_PlayerInfo = { CanUseItem = function(v) return v ~= 5 end }
C_Container = {
	GetContainerNumSlots = function(b) return b == 0 and #bag or 0 end,
	GetContainerItemInfo = function(_, s) asked = asked + 1 return { itemID = bag[s], stackCount = 1, quality = 2, hyperlink = "item:" .. bag[s] } end,
}
function GetInventoryItemLink(_, slot) return worn[slot] and "item:" .. worn[slot] end
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local function best(...)
	bag = { ... }
	return ns.Compat.BagUpgrade()
end
check("clearly better boots", best(1) == "Good Boots", best(1))
check("a small step stays quiet", best(3) == nil)
check("a weapon the game gives no damage for stays quiet", best(4) == nil)
check("what the class cannot wear stays quiet", best(5) == nil)
check("what needs a higher level stays quiet", best(6) == nil)
check("an empty slot counts", best(7) == "First Cloak")
bag = { 1 }
Client:Fire("BAG_UPDATE_DELAYED")
local function told() for _, n in ipairs(ns:GetNeeds()) do if n.id == "bagUpgrade" then return n end end end
check("the window says it, the card does not", told() and told().text:find("Good Boots", 1, true) and not told().card)
worn[8] = 1
Client:Fire("PLAYER_EQUIPMENT_CHANGED")
check("worn, it goes away", told() == nil)

local calls = 0
local real = C_Map.GetWorldPosFromMapPos
C_Map.GetWorldPosFromMapPos = function(...) calls = calls + 1 return real(...) end
local _, x1, y1 = ns.Compat.PlaceWorldPos(1429, 12.34, 56.78)
ns.Compat.WorldPos(1429, 1, 1)
local _, x2, y2 = ns.Compat.PlaceWorldPos(1429, 12.34, 56.78)
check("a written place is asked about once", calls == 2 and x1 == x2 and y1 == y2, calls)
local _, x3 = ns.Compat.PlaceWorldPos(1429, 12.34, 56.79)
check("its neighbour is another place", x3 ~= x1)
check("no errors", #Client.errors == 0, Client.errors[1])
os.exit(failed == 0 and 0 or 1)
