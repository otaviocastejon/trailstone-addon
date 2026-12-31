-- Original shaman class quests. Quest IDs, NPC roles, and coordinates are public Forever facts.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "class-shaman-fire",
	text = [[
guide Class quest: the call of fire
level 10 60
class
only Shaman

step
only Orc Troll Tauren Undead Shaman
note Report to Kranal Fiss in northern The Barrens.
turnin 1522
turnin 1523
turnin 2983
turnin 2984
goto 1413 56.03 19.89

step
only Orc Troll Tauren Undead Shaman
note Take the torch from Kranal Fiss in northern The Barrens.
accept 1524
goto 1413 56.03 19.89

step
only Orc Troll Tauren Undead Shaman
note Bring the torch to Telf Joolam on the ridge in western Durotar.
tip A path climbs the ridge from the south.
turnin 1524
goto 1411 38.55 58.96

step
only Orc Troll Tauren Undead Shaman
note Telf Joolam wants two things for a sapta. Take it.
after 1524
accept 1525
goto 1411 38.55 58.96

step
only Orc Troll Tauren Undead Shaman
note Take fire tar from the Razormane quilboar east of The Crossroads.
collect 1525
carry 5026
goto 1413 55.42 26.65

step
only Orc Troll Tauren Undead Shaman
note Take a reagent pouch from the Burning Blade cultists in Durotar.
collect 1525
carry 6652
goto 1411 52.67 25.36

step
only Orc Troll Tauren Undead Shaman
note Bring Telf Joolam the tar and the pouch.
turnin 1525
goto 1411 38.55 58.96

step
only Orc Troll Tauren Undead Shaman
note Take the trial of fire from Telf Joolam.
after 1525
accept 1526
goto 1411 38.55 58.96

step
only Orc Troll Tauren Undead Shaman
note Drink the sapta on the ridge, and defeat the Minor Manifestation of Fire.
tip You only see it while the sapta lasts. Telf hands out another one if you run out.
collect 1526
goto 1411 38.72 58.29

step
only Orc Troll Tauren Undead Shaman
note Put the ember in the brazier on the ridge.
turnin 1526
goto 1411 38.96 58.22

step
only Orc Troll Tauren Undead Shaman
note Take the lit torch from the brazier.
after 1526
accept 1527
goto 1411 38.96 58.22

step
only Orc Troll Tauren Undead Shaman
note Return to Kranal Fiss for your fire totem.
turnin 1527
goto 1413 56.03 19.89

step
only Human Dwarf Gnome NightElf Shaman
note Report to Bruegs Kindleborn in eastern Dun Morogh.
turnin 94449
goto 1426 87.94 44.80

step
only Human Dwarf Gnome NightElf Shaman
note Take the torch from Bruegs Kindleborn in eastern Dun Morogh.
accept 94465
goto 1426 87.94 44.80

step
only Human Dwarf Gnome NightElf Shaman
note Bring the torch to Braldir Ashmantle in Loch Modan.
turnin 94465
goto 1432 32.17 65.97

step
only Human Dwarf Gnome NightElf Shaman
note Braldir Ashmantle wants two things for a sapta. Take it.
after 94465
accept 94466
goto 1432 32.17 65.97

step
only Human Dwarf Gnome NightElf Shaman
note Take fire tar in the northwest of Loch Modan.
collect 94466
carry 5026
goto 1432 36.64 25.14

step
only Human Dwarf Gnome NightElf Shaman
note Take a reagent pouch from the Stonesplinter seers in the southwest.
collect 94466
carry 6652
goto 1432 30.09 83.99

step
only Human Dwarf Gnome NightElf Shaman
note Bring Braldir Ashmantle the tar and the pouch.
turnin 94466
goto 1432 32.17 65.97

step
only Human Dwarf Gnome NightElf Shaman
note Take the trial of fire from Braldir Ashmantle.
after 94466
accept 94467
goto 1432 32.17 65.97

step
only Human Dwarf Gnome NightElf Shaman
note Drink the sapta near the shrine, and defeat the Minor Manifestation of Fire.
tip You only see it while the sapta lasts. Braldir hands out another one if you run out.
collect 94467
goto 1432 31.96 64.42

step
only Human Dwarf Gnome NightElf Shaman
note Put the ember in the brazier at the shrine.
turnin 94467
goto 1432 31.79 64.52

step
only Human Dwarf Gnome NightElf Shaman
note Take the lit torch from the brazier.
after 94467
accept 94468
goto 1432 31.79 64.52

step
only Human Dwarf Gnome NightElf Shaman
note Return to Bruegs Kindleborn for your fire totem.
turnin 94468
goto 1426 87.94 44.80

step
only Skyborne Shaman
note Report to Sessaria Skystride in Valanaar.
turnin 98517
goto 2521 58.31 78.51

step
only Skyborne Shaman
note Take the torch from Sessaria Skystride in Valanaar.
accept 97243
goto 2521 58.31 78.51

step
only Skyborne Shaman
note Bring the torch to Olariaan Swiftburn at the Shrine of Flames.
turnin 97243
goto 2521 51.24 86.19

step
only Skyborne Shaman
note Olariaan Swiftburn wants the heart of a skypriest. Take it.
after 97243
accept 97244
goto 2521 51.24 86.19

step
only Skyborne Shaman
note Defeat Skypriest Faladiel and take the heart.
collect 97244
goto 2521 64.43 63.71

step
only Skyborne Shaman
note Bring Olariaan Swiftburn the heart.
turnin 97244
goto 2521 51.24 86.19

step
only Skyborne Shaman
note Olariaan Swiftburn wants a mask next. Take it.
after 97244
accept 97245
goto 2521 51.24 86.19

step
only Skyborne Shaman
note Find Kuramaa's home in the Shen'dar Highlands, defeat the spirit, and take the mask.
collect 97245
goto 2521 42.44 68.75

step
only Skyborne Shaman
note Bring Olariaan Swiftburn the mask.
turnin 97245
goto 2521 51.24 86.19

step
only Skyborne Shaman
note Take the ritual from Olariaan Swiftburn. A timer runs, so rest first.
after 97245
accept 97257
goto 2521 51.24 86.19

step
only Skyborne Shaman
note Follow the ritual at the brazier here, then run the flame to Valanaar before the time is up.
tip Do as Olariaan says. The second brazier stands beside Sessaria Skystride.
collect 97257
goto 2521 58.35 78.84

step
only Skyborne Shaman
note Finish with Sessaria Skystride for your fire totem.
turnin 97257
goto 2521 58.31 78.51
]],
})

ns:RegisterGuide({
	id = "class-shaman-water",
	text = [[
guide Class quest: the call of water
level 20 60
class
only Shaman

step
only Horde Shaman
note Report to Islen Waterseer on the coast south of Ratchet.
turnin 1528
turnin 1529
turnin 2985
turnin 2986
goto 1413 65.83 43.78

step
only Horde Shaman
note Take the way to Brine from Islen Waterseer, on the coast south of Ratchet.
accept 1530
goto 1413 65.83 43.78

step
only Horde Shaman
note Find Brine in her hut in the far south of The Barrens.
turnin 1530
goto 1413 43.42 77.41

step
only Horde Shaman
note Take the brown waterskin from Brine.
after 1530
accept 1535
goto 1413 43.42 77.41

step
only Horde Shaman
note Fill the brown waterskin at the watering hole below the hut.
collect 1535
goto 1413 44.28 76.75

step
only Horde Shaman
note Bring Brine the brown waterskin.
turnin 1535
goto 1413 43.42 77.41

step
only Horde Shaman
note Take the red waterskin from Brine.
after 1535
accept 1536
goto 1413 43.42 77.41

step
only Horde Shaman
note Fill the red waterskin at the well in Tarren Mill.
tip The zeppelin from Orgrimmar is the way over to Undercity. Tarren Mill lies southeast of there.
collect 1536
goto 1424 62.18 20.79

step
only Horde Shaman
note Bring Brine the red waterskin.
turnin 1536
goto 1413 43.42 77.41

step
only Horde Shaman
note Take the blue waterskin from Brine.
after 1536
accept 1534
goto 1413 43.42 77.41

step
only Horde Shaman
note Fill the blue waterskin at the fountain in the Ruins of Stardust in Ashenvale.
collect 1534
goto 1440 33.55 67.47

step
only Horde Shaman
note Bring Brine the blue waterskin.
turnin 1534
goto 1413 43.42 77.41

step
only Horde Shaman
note Take the vial of purest water from Brine.
after 1534
accept 220
goto 1413 43.42 77.41

step
only Horde Shaman
note Bring the vial to Islen Waterseer.
turnin 220
goto 1413 65.83 43.78

step
only Horde Shaman
note Take the trial of water from Islen Waterseer.
after 220
accept 63
goto 1413 65.83 43.78

step
only Horde Shaman
note Drink the sapta by the brazier in Silverpine Forest, and defeat the corrupt manifestation.
tip It is level 22, and you only see it while the sapta lasts. The brazier stands just west of The Sepulcher.
collect 63
goto 1421 38.78 44.26

step
only Horde Shaman
note Put the bracers in the brazier.
turnin 63
goto 1421 38.26 44.56

step
only Horde Shaman
note Take the next part from the brazier.
after 63
accept 100
goto 1421 38.26 44.56

step
only Horde Shaman
note Speak with the Minor Manifestation of Water before the sapta ends.
tip Too late? Tiev Mordune stands close by and trades you a new meeting for a sapta.
turnin 100
goto 1421 38.65 44.58

step
only Horde Shaman
note Take the shard of water from the manifestation.
after 100
accept 96
goto 1421 38.65 44.58

step
only Horde Shaman
note Return to Islen Waterseer for your water totem.
turnin 96
goto 1413 65.83 43.78

step
only Alliance Shaman
note Take the way to Norric Lochthane from Eldrun Stormbreaker in Ironforge.
accept 94494
goto 1455 47.10 13.79

step
only Alliance Shaman
note Find Norric Lochthane in the north of Loch Modan.
turnin 94494
goto 1432 41.77 19.05

step
only Alliance Shaman
note Take the way to Hervdana Saegrund from Norric Lochthane.
after 94494
accept 94495
goto 1432 41.77 19.05

step
only Alliance Shaman
note Find Hervdana Saegrund in her cave by the falls in the southern Wetlands.
turnin 94495
goto 1437 65.76 76.52

step
only Alliance Shaman
note Take the brown waterskin from Hervdana Saegrund.
after 94495
accept 94497
goto 1437 65.76 76.52

step
only Alliance Shaman
note Fill the brown waterskin at the bottom of the falls below the cave.
tip The arrow points at the cave. The exact spot in the water is not known to us.
collect 94497
goto 1437 65.76 76.52

step
only Alliance Shaman
note Bring Hervdana Saegrund the brown waterskin.
turnin 94497
goto 1437 65.76 76.52

step
only Alliance Shaman
note Take the red waterskin from Hervdana Saegrund.
after 94497
accept 94499
goto 1437 65.76 76.52

step
only Alliance Shaman
note Fill the red waterskin at Stonewatch Falls in the Redridge Mountains.
tip The arrow points at the murlocs beside the falls. The exact spot in the water is not known to us.
collect 94499
goto 1433 75.71 58.54

step
only Alliance Shaman
note Bring Hervdana Saegrund the red waterskin.
turnin 94499
goto 1437 65.76 76.52

step
only Alliance Shaman
note Take the blue waterskin from Hervdana Saegrund.
after 94499
accept 94500
goto 1437 65.76 76.52

step
only Alliance Shaman
note Fill the blue waterskin in the water around Astranaar.
tip Boats leave Menethil Harbor for Auberdine. Ashenvale lies south of there.
collect 94500
goto 1440 36.10 52.60

step
only Alliance Shaman
note Bring Hervdana Saegrund the blue waterskin.
turnin 94500
goto 1437 65.76 76.52

step
only Alliance Shaman
note Take the vial of purest water from Hervdana Saegrund.
after 94500
accept 94501
goto 1437 65.76 76.52

step
only Alliance Shaman
note Bring the vial to Norric Lochthane in Loch Modan.
turnin 94501
goto 1432 41.77 19.05

step
only Alliance Shaman
note Take the trial of water from Norric Lochthane.
after 94501
accept 94502
goto 1432 41.77 19.05

step
only Alliance Shaman
note Drink the sapta at Stendel's Pond in Westfall, and defeat the corrupt manifestation.
tip It is level 22, and you only see it while the sapta lasts.
collect 94502
goto 1436 45.60 59.92

step
only Alliance Shaman
note Put the bracers in the shrine at the pond.
turnin 94502
goto 1436 45.60 59.92

step
only Alliance Shaman
note Take the next part from the shrine.
after 94502
accept 94503
goto 1436 45.60 59.92

step
only Alliance Shaman
note Speak with the Minor Manifestation of Water before the sapta ends.
turnin 94503
goto 1436 45.60 59.92

step
only Alliance Shaman
note Take the shard of water from the manifestation.
after 94503
accept 94505
goto 1436 45.60 59.92

step
only Alliance Shaman
note Return to Norric Lochthane for your water totem.
turnin 94505
goto 1432 41.77 19.05
]],
})

ns:RegisterGuide({
	id = "class-shaman-air",
	text = [[
guide Class quest: the call of air
level 30 60
class
only Shaman

step
only Horde Shaman
note Take Call of Air from Searn Firewarder in Orgrimmar.
unless 1532 96136
accept 1531
goto 1454 37.96 37.73

step
only Horde Shaman
note Find Prate Cloudseer in Thousand Needles for your air totem.
tip The cave is high up in the cliff. Look for the path up from the canyon floor.
turnin 1531
turnin 1532
turnin 96136
goto 1441 53.54 42.65

step
only Alliance Shaman
note Take Call of Air from Eldrun Stormbreaker in Ironforge.
accept 94789
goto 1455 47.10 13.79

step
only Alliance Shaman
note Find Veyric Thunderhame in the Arathi Highlands for your air totem.
turnin 94789
goto 1417 59.84 27.57
]],
})
