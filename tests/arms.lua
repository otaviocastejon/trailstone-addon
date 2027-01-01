-- A weapon that clearly hits harder is worth a word: for the hand a class fights with, and only against its own kind.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level = 20
local class = "WARRIOR"
-- name, damage a second, slot, level, quality, kind
local items = {
	[1] = { "Worn Sword", 10, "INVTYPE_WEAPON", 5, 2, 7 }, [2] = { "Good Sword", 12, "INVTYPE_WEAPON", 15, 2, 7 }, [3] = { "Near Sword", 11, "INVTYPE_WEAPON", 15, 2, 7 },
	[4] = { "Big Axe", 18, "INVTYPE_2HWEAPON", 15, 2, 1 }, [5] = { "White Sword", 12.5, "INVTYPE_WEAPON", 15, 1, 7 }, [6] = { "Later Sword", 30, "INVTYPE_WEAPON", 40, 2, 7 },
	[7] = { "Fine Dagger", 13, "INVTYPE_WEAPON", 15, 2, 15 }, [8] = { "Old Wand", 10, "INVTYPE_RANGEDRIGHT", 5, 1, 19 }, [9] = { "Long Wand", 20, "INVTYPE_RANGEDRIGHT", 15, 2, 19 },
	[10] = { "Plain Boots", nil, "INVTYPE_FEET", 5, 2, 1 }, [11] = { "Foreign Sword", 40, "INVTYPE_WEAPON", 5, 2, 7 }, [12] = { "Throwing Knife", 30, "INVTYPE_THROWN", 5, 2, 16 },
}
local bag, worn = {}, { [16] = 1 }
local function id(v) return tonumber(tostring(v):match("(%d+)$")) end
C_Item = {
	GetItemInfo = function(v) local i = items[id(v)] if i then return i[1], "item:" .. id(v), i[5], 20, i[4], "", "", 1, i[3], 1, 5 end end,
	GetItemStats = function(v) local i = items[id(v)] return i and { ITEM_MOD_DAMAGE_PER_SECOND_SHORT = i[2] } end,
	GetItemInfoInstant = function(v) return id(v), "Weapon", "Kind", items[id(v)][3], 1, 2, items[id(v)][6] end,
}
C_PlayerInfo = { CanUseItem = function(v) return v ~= 11 end }
C_Container = {
	GetContainerNumSlots = function(b) return b == 0 and #bag or 0 end,
	GetContainerItemInfo = function(_, s) return { itemID = bag[s], stackCount = 1, quality = items[bag[s]][5], hyperlink = "item:" .. bag[s] } end,
}
function GetInventoryItemLink(_, slot) return worn[slot] and "item:" .. worn[slot] end
local ns = Client:Load(root)
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
ns.Compat.PlayerClass = function() return class end
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local function best(...) bag = { ... } return ns.Compat.BagUpgrade() end
check("a fifth more damage counts", best(2) == "Good Sword" and select(2, best(2)) == true, best(2))
check("a tenth does not", best(3) == nil, best(3))
check("two hands are another way to fight", best(4) == nil, best(4))
check("a lower quality must hit much harder", best(5) == nil, best(5))
check("not before its level", best(6) == nil, best(6))
check("not what this character cannot wield", best(11) == nil, best(11))
check("thrown knives are no weapon for this", best(12) == nil, best(12))
check("the hardest hitting one wins", best(2, 7) == "Fine Dagger", best(2, 7))
class = "ROGUE"
check("a rogue with a sword is not sent to a dagger", best(7) == nil, best(7))
class = "PRIEST"
check("a priest does not fight with the hand", best(2) == nil, best(2))
check("an empty wand slot counts", best(8) == "Old Wand", best(8))
worn[18] = 8
check("and so does a better wand", best(9) == "Long Wand", best(9))
class = "DRUID"
check("a druid fights in a form", best(2, 9) == nil, best(2, 9))
class = "WARRIOR"
bag = { 2 }
Client:Fire("BAG_UPDATE_DELAYED")
local function told() for _, n in ipairs(ns:GetNeeds()) do if n.id == "bagUpgrade" then return n end end end
check("the card says it", told() and told().card and told().text == "Good Sword in your bags hits harder than your weapon.", told() and told().text)
local reward = ns.Compat.QuestRewardUpgrade({ { itemId = 2, link = "item:2", choice = true }, { itemId = 3, link = "item:3", choice = true } })
check("a quest reward is judged the same", reward and reward.name == "Good Sword" and reward.weapon and reward.choice, reward and reward.name)
worn[16] = 2
Client:Fire("PLAYER_EQUIPMENT_CHANGED")
check("in the hand, it goes away", told() == nil)
check("no errors", #Client.errors == 0, Client.errors[1])
os.exit(failed == 0 and 0 or 1)
