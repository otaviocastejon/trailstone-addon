-- Original Alliance Stonetalon guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1442 Stonetalon Mountains, 1440 Ashenvale, 1455 Ironforge, 1453 Stormwind, 1436 Westfall, 1457 Darnassus, 1441 Thousand Needles, 1439 Darkshore, 1438 Teldrassil.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "stonetalon-alliance",
	title = "Stonetalon Mountains (Alliance)",
	minLevel = 17,
	maxLevel = 30,
	only = "Alliance",
	text = [[
# Original Trailstone route for Alliance work in Stonetalon. This is a pickable parallel road.
guide Stonetalon Mountains (Alliance)
level 17 30
side
fits 18
only Alliance

step
only Alliance
note Take On Guard in Stonetalon from Sentinel Thenysil in Astranaar.
accept 1070
unless 1085
goto 1440 34.90 49.80

step
only Alliance
note Find Kaela Shadowspear on the rise at the south end of Windshear Crag.
turnin 1070
goto 1442 59.90 66.80

step
only Alliance
note Take the next part of On Guard in Stonetalon from Kaela Shadowspear.
accept 1085
goto 1442 59.90 66.80

step
only Alliance
note Speak with Gaxim Rustfizzle at Kaela's camp.
turnin 1085
goto 1442 59.50 67.20

step
only Alliance
note Take A Gnome's Respite from Gaxim Rustfizzle.
after 1085
accept 1071
goto 1442 59.50 67.20

step
only Alliance
note Hunt Venture Co. loggers and deforesters in Windshear Crag.
kill 1071
goto 1442 62.40 54.20

step
only Alliance
note Return A Gnome's Respite to Gaxim.
turnin 1071
goto 1442 59.50 67.20

step
only Alliance
note Take An Old Colleague from Gaxim Rustfizzle.
after 1071
accept 1072
goto 1442 59.50 67.20

step
only Alliance
note Take A Scroll from Mauren from Gaxim Rustfizzle.
after 1071
accept 1075
goto 1442 59.50 67.20

step
only Alliance
note Ask Lomac Gearstrip in Ironforge's Tinker Town for NG-5.
turnin 1072
goto 1455 71.80 51.60

step
only Alliance
note Take Ineptitude + Chemicals = Fun from Lomac Gearstrip.
after 1072
accept 1073
keep 2455 4
keep 2458 2
goto 1455 71.80 51.60

step
only Alliance
note Bring Lomac 4 Minor Mana Potions and 2 Elixirs of Minor Fortitude.
collect 1073
goto 1455 71.80 51.60

step
only Alliance
note Return Ineptitude + Chemicals = Fun to Lomac Gearstrip.
turnin 1073
goto 1455 71.80 51.60

step
only Alliance
note Take the next part of Ineptitude + Chemicals = Fun from Lomac Gearstrip.
after 1073
accept 1074
goto 1455 71.80 51.60

step
only Alliance
note Carry Lomac's NG-5 back to Gaxim Rustfizzle.
turnin 1074
goto 1442 59.50 67.20

step
only Alliance
note Ask Collin Mauren in Stormwind's mage quarter about the messaging spell.
turnin 1075
goto 1453 53.02 86.64

step
only Alliance
note Take Devils in Westfall from Collin Mauren.
after 1075
accept 1076
goto 1453 53.02 86.64

step
only Alliance
note Kill dust devils in Westfall and loot their debris.
collect 1076
goto 1436 38.00 61.00
also 1436 33.27 49.27
also 1436 42.75 41.95
also 1436 35.38 34.90
also 1436 40.13 22.14
also 1436 60.80 34.97

step
only Alliance
note Return Devils in Westfall to Collin Mauren.
turnin 1076
goto 1453 53.02 86.64

step
only Alliance
note Take Special Delivery for Gaxim from Collin Mauren.
after 1076
accept 1077
goto 1453 53.02 86.64

step
only Alliance
note Carry Collin's scroll back to Gaxim Rustfizzle.
turnin 1077
goto 1442 59.50 67.20

step
only Alliance
note Take Covert Ops - Alpha from Gaxim Rustfizzle.
after 1077 1074
accept 1079
goto 1442 59.50 67.20

step
only Alliance
note Take Covert Ops - Beta from Gaxim Rustfizzle.
after 1077 1074
accept 1080
goto 1442 59.50 67.20

step
only Alliance
note Take the Venture Co. Engineering Plans from the lumber mill in Windshear Crag.
collect 1079
goto 1442 66.09 51.33

step
only Alliance
note Take the Venture Co. Letters from Windshear Mine, at the east end of Windshear Crag.
collect 1080
goto 1442 74.46 59.30

step
only Alliance
note Return Covert Ops - Alpha to Gaxim Rustfizzle.
turnin 1079
goto 1442 59.50 67.20

step
only Alliance
note Return Covert Ops - Beta to Gaxim Rustfizzle.
turnin 1080
goto 1442 59.50 67.20

step
only Alliance
note Take Kaela's Update from Gaxim Rustfizzle.
after 1079 1080
accept 1091
goto 1442 59.50 67.20

step
only Alliance
note Carry Gaxim's letters to Kaela Shadowspear.
turnin 1091
goto 1442 59.90 66.80

step
only Alliance
note Take Enraged Spirits from Kaela Shadowspear.
opens 20
after 1091
accept 1083
goto 1442 59.90 66.80

step
only Alliance
note Take Wounded Ancients from Kaela Shadowspear.
opens 22
after 1091
accept 1084
goto 1442 59.90 66.80

step
only Alliance
note Kill fire elementals in the Charred Vale and loot smoldering embers.
collect 1083
goto 1442 32.40 67.20
also 1442 32.64 73.51
also 1442 36.55 51.37

step
only Alliance
note Kill the burned ancients in the Charred Vale until Corroded Shrapnel drops.
collect 1084
goto 1442 32.40 67.20

step
only Alliance
note Return Enraged Spirits to Kaela Shadowspear.
turnin 1083
goto 1442 59.90 66.80

step
only Alliance
note Return Wounded Ancients to Kaela Shadowspear.
turnin 1084
goto 1442 59.90 66.80

step
only Alliance
note Take Update for Sentinel Thenysil from Kaela Shadowspear.
after 1083 1084
accept 1082
goto 1442 59.90 66.80

step
only Alliance
note Report Kaela's Vale work to Sentinel Thenysil in Astranaar.
turnin 1082
goto 1440 34.90 49.80

step
only Alliance
note Take Reception from Tyrande from Sentinel Thenysil.
after 1082
accept 1081
goto 1440 34.90 49.80

step
only Alliance
note Speak with Tyrande Whisperwind in Darnassus.
turnin 1081
goto 1457 39.10 81.60

step
only Alliance
note Take Journey to Stonetalon Peak from Faldreas Goeth'Shael in Astranaar.
opens 18
accept 1056
unless 1057
goto 1440 35.77 49.10

step
only Alliance
note Report Journey to Stonetalon Peak to Keeper Albagorm.
turnin 1056
goto 1442 37.10 8.10

step
only Alliance
note Take Reclaiming the Charred Vale from Keeper Albagorm.
opens 20
accept 1057
goto 1442 37.10 8.10

step
only Alliance
note Hunt Bloodfury harpies in the Charred Vale.
kill 1057
goto 1442 32.40 67.20 Bloodfury Ambusher, Bloodfury Slayer, Bloodfury Roguefeather, Bloodfury Harpy
also 1442 32.57 60.66 Bloodfury Ambusher, Bloodfury Harpy

step
only Alliance
note Return Reclaiming the Charred Vale to Keeper Albagorm.
turnin 1057
goto 1442 37.10 8.10

step
only Alliance
note Take Reclaiming the Charred Vale's report from Keeper Albagorm.
opens 20
after 1057
accept 1059
goto 1442 37.10 8.10

step
only Alliance
note Carry Albagorm's report to Falfindel Waywarder near the Feralas edge of Thousand Needles.
turnin 1059
goto 1444 89.64 46.57

step
only Alliance
note Take Pridewings of Stonetalon from Shindrell Swiftfire in Astranaar.
optional
opens 18
accept 1134
goto 1440 34.70 48.80

step
only Alliance
note Collect Pridewing venom sacs at Mirkfallon Lake.
collect 1134
goto 1442 51.50 44.00

step
only Alliance
note Return Pridewings of Stonetalon to Shindrell Swiftfire.
turnin 1134
goto 1440 34.70 48.80

step
only Alliance
note Take Gerenzo's Orders from Piznik and guard him while he mines.
optional
accept 1090
goto 1442 71.90 60.10

step
only Alliance
note Stay with Piznik and kill what attacks him until he is done mining.
confirm
goto 1442 71.90 60.10

step
only Alliance
note Speak with Piznik to get the ore he mined.
turnin 1090
goto 1442 71.90 60.10

step
only Alliance
note Take the next part of Gerenzo's Orders from Piznik.
after 1090
optional
accept 1092
goto 1442 71.90 60.10

step
only Alliance
note Deliver Gerenzo's Orders to Ziz Fizziks.
turnin 1092
goto 1442 59.00 62.60

step
only Alliance
note Take Ziz Fizziks from Sputtervalve when you pass through Ratchet.
accept 1483
unless 1093
goto 1413 62.98 37.22

step
only Alliance
note Hand Ziz's Super Reaper to Ziz Fizziks.
turnin 1483
goto 1442 59.00 62.60

step
only Alliance
note Take Super Reaper 6000 from Ziz Fizziks.
accept 1093
goto 1442 59.00 62.60

step
only Alliance
note Kill Venture Co. Operators in Windshear Crag until the shredder blueprints drop.
collect 1093
goto 1442 69.99 55.86

step
only Alliance
note Bring the blueprints to Ziz Fizziks.
turnin 1093
goto 1442 59.00 62.60

step
only Alliance
note Take Further Instructions from Ziz Fizziks.
after 1093
accept 1094
goto 1442 59.00 62.60

step
only Alliance
note Carry Ziz's envelope to Sputtervalve in Ratchet.
turnin 1094
goto 1413 63.00 37.20

step
only Alliance
note Take Further Instructions from Sputtervalve.
after 1094
optional
accept 1095
goto 1413 63.00 37.20

step
only Alliance
note Return Sputtervalve's instructions to Ziz Fizziks.
turnin 1095
goto 1442 59.00 62.60

step
only Alliance
note Take Gerenzo Wrenchwhistle from Ziz Fizziks.
after 1095
optional
accept 1096
goto 1442 59.00 62.60

step
only Alliance
note Kill Gerenzo Wrenchwhistle near the water wheel above Cragpool Lake.
collect 1096
goto 1442 63.40 39.70

step
only Alliance
note Return Gerenzo's defeat to Ziz Fizziks.
turnin 1096
goto 1442 59.00 62.60

step
only Alliance
note Alliance Stonetalon work is done.
tip Ashenvale remains the Night Elf road. Hillsbrad is the shared Alliance 30 stay.
confirm
]],
})
