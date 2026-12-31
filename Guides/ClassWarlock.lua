-- Original warlock class quests. Quest IDs, NPC roles, and coordinates are public Forever facts.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "class-warlock-voidwalker",
	text = [[
guide Class quest: the voidwalker
level 10 60
class
only Warlock

step
only Alliance Warlock
note Report to Gakin the Darkbinder under the Slaughtered Lamb.
turnin 1685
turnin 1715
goto 1453 39.22 85.23

step
only Alliance Warlock
note Take Surena Caledon from Gakin the Darkbinder in Stormwind City.
tip He waits in the cellar of the Slaughtered Lamb, in the Mage Quarter.
accept 1688
goto 1453 39.22 85.23

step
only Alliance Warlock
note Take the choker from Surena Caledon at the pumpkin patch in Elwynn Forest.
tip She does not stand alone. Pull her friends away one at a time.
collect 1688
goto 1429 71.01 80.77

step
only Alliance Warlock
note Bring Gakin the Darkbinder the choker.
turnin 1688
goto 1453 39.22 85.23

step
only Alliance Warlock
note Take The Binding from Gakin the Darkbinder.
after 1688
accept 1689
goto 1453 39.22 85.23

step
only Alliance Warlock
note Use the choker in the summoning circle in the crypt below, and defeat the voidwalker.
kill 1689
goto 1453 39.09 84.37

step
only Alliance Warlock
note Return to Gakin the Darkbinder. The voidwalker is yours.
turnin 1689
goto 1453 39.22 85.23

step
only Orc Warlock
note Report to Gan'rul Bloodeye in the Cleft of Shadow.
turnin 1506
goto 1454 48.25 45.28

step
only Orc Warlock
note Take Creature of the Void from Gan'rul Bloodeye in Orgrimmar.
accept 1501
goto 1454 48.25 45.28

step
only Orc Warlock
note Open the Burning Blade stash inside Skull Rock for the tablet.
tip The cave opens just east of the Orgrimmar gates and is full of cultists.
collect 1501
goto 1411 51.62 9.76

step
only Orc Warlock
note Bring Gan'rul Bloodeye the tablet.
turnin 1501
goto 1454 48.25 45.28

step
only Orc Warlock
note Take The Binding from Gan'rul Bloodeye.
after 1501
accept 1504
goto 1454 48.25 45.28

step
only Orc Warlock
note Use the glyphs in the circle in Neeru Fireblade's tent, and defeat the voidwalker.
kill 1504
goto 1454 49.43 50.04

step
only Orc Warlock
note Return to Gan'rul Bloodeye. The voidwalker is yours.
turnin 1504
goto 1454 48.25 45.28

step
only Undead Warlock
note Report to Carendin Halgar in the Magic Quarter.
turnin 1478
goto 1458 85.06 25.99

step
only Undead Warlock
note Take Creature of the Void from Carendin Halgar in Undercity.
accept 1473
goto 1458 85.06 25.99

step
only Undead Warlock
note Open Perrine's chest, south of Brill, for the grimoire.
collect 1473
goto 1420 51.06 67.57

step
only Undead Warlock
note Bring Carendin Halgar the grimoire.
turnin 1473
goto 1458 85.06 25.99

step
only Undead Warlock
note Take The Binding from Carendin Halgar.
after 1473
accept 1471
goto 1458 85.06 25.99

step
only Undead Warlock
note Use the runes in the summoning circle below, and defeat the voidwalker.
kill 1471
goto 1458 86.62 27.05

step
only Undead Warlock
note Return to Carendin Halgar. The voidwalker is yours.
turnin 1471
goto 1458 85.06 25.99
]],
})

ns:RegisterGuide({
	id = "class-warlock-succubus",
	text = [[
guide Class quest: the succubus
level 20 60
class
only Warlock

step
only Alliance Warlock
note Report to Gakin the Darkbinder under the Slaughtered Lamb.
turnin 1717
goto 1453 39.22 85.23

step
only Alliance Warlock
note Take Devourer of Souls from Gakin the Darkbinder in Stormwind City.
accept 1716
goto 1453 39.22 85.23

step
only Alliance Warlock
note Find Takar the Seer, southeast of Camp Taurajo in The Barrens.
tip Boats leave Menethil Harbor for Auberdine and Theramore. Keep clear of Camp Taurajo, it belongs to the Horde.
turnin 1716
goto 1413 49.31 57.10

step
only Alliance Warlock
note Take Heartswood from Takar the Seer.
tip He also offers a quest for an incubus. You only do one of the two now.
after 1716
unless 65602
accept 1738
goto 1413 49.31 57.10

step
only Alliance Warlock
note Bring Gakin the Darkbinder the figurine.
turnin 65602
goto 1453 39.22 85.23

step
only Alliance Warlock
note Take the heartswood from the ruins in northwestern Ashenvale.
collect 1738
goto 1440 31.55 31.57

step
only Alliance Warlock
note Bring Gakin the Darkbinder the heartswood in Stormwind City.
turnin 1738
goto 1453 39.22 85.23

step
only Alliance Warlock
note Take The Binding from Gakin the Darkbinder.
after 1738
accept 1739
goto 1453 39.22 85.23

step
only Alliance Warlock
note Use the heartswood core in the circle in the crypt below, and defeat the succubus.
kill 1739
goto 1453 39.09 84.37

step
only Alliance Warlock
note Return to Gakin the Darkbinder. The succubus is yours.
turnin 1739
goto 1453 39.22 85.23

step
only Orc Troll Tauren Horde Skyborne Warlock
note Take Devourer of Souls from Gan'rul Bloodeye in Orgrimmar.
unless 1472
accept 1507
goto 1454 48.25 45.28

step
only Orc Troll Tauren Horde Skyborne Warlock
note Speak with Cazul, a few steps away.
turnin 1507
goto 1454 47.06 46.43

step
only Orc Troll Tauren Horde Skyborne Warlock
note Take Blind Cazul from Cazul.
after 1507
unless 65601
accept 1508
goto 1454 47.06 46.43

step
only Orc Troll Tauren Horde Skyborne Warlock
note Find Zankaja in the city.
turnin 1508
goto 1454 37.04 59.45

step
only Orc Troll Tauren Horde Skyborne Warlock
note Take the first News of Dogran from Zankaja.
after 1508
accept 1509
goto 1454 37.04 59.45

step
only Orc Troll Tauren Horde Skyborne Warlock
note Ask Gazrog at The Crossroads.
turnin 1509
goto 1413 51.93 30.32

step
only Orc Troll Tauren Horde Skyborne Warlock
note Take the second News of Dogran from Gazrog.
after 1509
accept 1510
goto 1413 51.93 30.32

step
only Orc Troll Tauren Horde Skyborne Warlock
note See Ken'zigla at Malaka'jin, at the southern end of Stonetalon.
turnin 1510
goto 1442 73.25 95.13

step
only Orc Troll Tauren Horde Skyborne Warlock
note Take Ken'zigla's Draught from Ken'zigla.
after 1510
accept 1511
goto 1442 73.25 95.13

step
only Orc Troll Tauren Horde Skyborne Warlock
note Bring the draught to Grunt Logmar in Camp Taurajo.
turnin 1511
goto 1413 44.62 59.27

step
only Orc Troll Tauren Horde Skyborne Warlock
note Take Dogran's Captivity from Grunt Logmar.
after 1511
accept 1515
goto 1413 44.62 59.27

step
only Orc Troll Tauren Horde Skyborne Warlock
note Find Grunt Dogran among the quilboar, north of Camp Taurajo.
turnin 1515
goto 1413 43.30 47.89

step
only Orc Troll Tauren Horde Skyborne Warlock
note Take Love's Gift from Grunt Dogran.
after 1515
accept 1512
goto 1413 43.30 47.89

step
only Orc Troll Tauren Horde Skyborne Warlock
note Bring the pendant to Gan'rul Bloodeye in Orgrimmar.
turnin 1512
goto 1454 48.25 45.28

step
only Orc Troll Tauren Horde Skyborne Warlock
note Take The Binding from Gan'rul Bloodeye.
after 1512
accept 1513
goto 1454 48.25 45.28

step
only Orc Troll Tauren Horde Skyborne Warlock
note Use the pendant in the circle in Neeru Fireblade's tent, and defeat the succubus.
kill 1513
goto 1454 49.43 50.04

step
only Orc Troll Tauren Horde Skyborne Warlock
note Return to Gan'rul Bloodeye. The succubus is yours.
turnin 1513
goto 1454 48.25 45.28

step
only Undead Warlock
note Take Devourer of Souls from Carendin Halgar in Undercity.
unless 1507
accept 1472
goto 1458 85.06 25.99

step
only Undead Warlock
note Speak with Godrick Farsan, close by.
turnin 1472
goto 1458 84.81 14.83

step
only Undead Warlock
note Take Hearts of the Pure from Godrick Farsan.
after 1472
unless 65593
accept 1476
goto 1458 84.81 14.83

step
only Undead Warlock
note Defeat Dalin Forgewright in the far south of Silverpine Forest, and take his heart.
collect 1476
carry 6312
goto 1421 47.60 85.65

step
only Undead Warlock
note Defeat Corma Villard near Dun Modr in the north of the Wetlands, and take her heart.
tip She is level 22. The road from Hillsbrad crosses Arathi and the Thandol Span.
collect 1476
carry 6313
goto 1437 49.93 12.55

step
only Undead Warlock
note Bring both hearts to Carendin Halgar in Undercity.
turnin 1476
goto 1458 85.06 25.99

step
only Undead Warlock
note Take The Binding from Carendin Halgar.
after 1476
accept 1474
goto 1458 85.06 25.99

step
only Undead Warlock
note Use the hearts in the summoning circle below, and defeat the succubus.
kill 1474
goto 1458 86.62 27.05

step
only Undead Warlock
note Return to Carendin Halgar. The succubus is yours.
turnin 1474
goto 1458 85.06 25.99
]],
})

ns:RegisterGuide({
	id = "class-warlock-felhunter",
	text = [[
guide Class quest: the felhunter
level 30 60
class
only Warlock

step
only Alliance Warlock
note Report to Strahad Farsan in Ratchet.
turnin 1798
goto 1413 62.63 35.50

step
only Horde Warlock
note Report to Strahad Farsan in Ratchet.
turnin 2996
turnin 3001
goto 1413 62.63 35.50

step
only Alliance Warlock
note Take the first Tome of the Cabal from Strahad Farsan, on the hill above Ratchet.
accept 1758
goto 1413 62.63 35.50

step
only Horde Warlock
note Take the first Tome of the Cabal from Strahad Farsan, on the hill above Ratchet.
accept 1801
goto 1413 62.63 35.50

step
only Alliance Warlock
note See Krom Stoutarm in the library in Ironforge.
turnin 1758
goto 1455 74.19 9.39

step
only Horde Warlock
note See Jorah Annison in Undercity.
turnin 1801
goto 1458 75.92 37.89

step
only Alliance Warlock
note Take the search for the two books from Krom Stoutarm.
after 1758
accept 1802
goto 1455 74.19 9.39

step
only Horde Warlock
note Take the search for the two books from Jorah Annison.
after 1801
accept 1803
goto 1458 75.92 37.89

step
only Alliance Warlock
note Find the moldy tome in southwestern Hillsbrad Foothills.
collect 1802
carry 6931
goto 1424 27.78 72.79

step
only Horde Warlock
note Find the moldy tome in southwestern Hillsbrad Foothills.
collect 1803
carry 6931
goto 1424 27.78 72.79

step
only Alliance Warlock
note Open the damaged chest in northern Thousand Needles for the manuscript.
collect 1802
carry 6997
goto 1441 43.44 32.69

step
only Horde Warlock
note Open the damaged chest in northern Thousand Needles for the manuscript.
collect 1803
carry 6997
goto 1441 43.44 32.69

step
only Alliance Warlock
note Bring both books to Krom Stoutarm in Ironforge.
turnin 1802
goto 1455 74.19 9.39

step
only Horde Warlock
note Bring both books to Jorah Annison in Undercity.
turnin 1803
goto 1458 75.92 37.89

step
only Alliance Warlock
note Take the restored tome from Krom Stoutarm.
after 1802
accept 1804
goto 1455 74.19 9.39

step
only Horde Warlock
note Take the restored tome from Jorah Annison.
after 1803
accept 1805
goto 1458 75.92 37.89

step
only Alliance Warlock
note Take 3 channeling rods from the Dragonmaw casters in the Wetlands.
collect 1804
goto 1437 47.78 47.43

step
only Horde Warlock
note Take 3 channeling rods from the Dragonmaw casters in the Wetlands.
collect 1805
goto 1437 47.78 47.43

step
only Alliance Warlock
note Bring the tome and the rods to Strahad Farsan in Ratchet.
turnin 1804
goto 1413 62.63 35.50

step
only Horde Warlock
note Bring the tome and the rods to Strahad Farsan in Ratchet.
turnin 1805
goto 1413 62.63 35.50

step
only Warlock
note Take The Binding from Strahad Farsan.
accept 1795
goto 1413 62.63 35.50

step
only Warlock
note Use the tome in his summoning circle, and defeat the felhunter.
kill 1795
goto 1413 62.61 35.24

step
only Warlock
note Return to Strahad Farsan. The felhunter is yours.
turnin 1795
goto 1413 62.63 35.50
]],
})
