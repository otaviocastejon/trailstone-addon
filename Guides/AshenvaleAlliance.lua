-- Original Alliance Ashenvale guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1440 Ashenvale, 1442 Stonetalon, 1457 Darnassus, 1413 The Barrens, 1434 Stranglethorn, 1431 Duskwood, 1439 Darkshore, 1424 Hillsbrad, 1415 Eastern Kingdoms.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "ashenvale-alliance",
	title = "Ashenvale (Alliance)",
	minLevel = 18,
	maxLevel = 30,
	only = "NightElf",
	next = "wetlands-alliance",
	text = [[
# Original Trailstone route for a Night Elf leaving Darkshore.
guide Ashenvale (Alliance)
level 18 30
fits 23
only NightElf
next wetlands-alliance

step
only NightElf
note Take Trek to Ashenvale from Sentinel Selarin in Auberdine.
optional
accept 990
goto 1439 39.30 43.50

step
only NightElf
note Follow the south road out of Auberdine into Ashenvale. Maestra's Post is the first camp.
tip Set your hearth in Astranaar once the inn is open. The flight master is on the west side of town.
goto 1440 26.80 36.80

step
only NightElf
note Deliver Balthule's letter to Delgren the Purifier at Maestra's Post.
turnin 967
goto 1440 26.20 38.40

step
only NightElf
note Take Supplies to Auberdine from Feero Ironhand to walk him north.
optional
opens 19
accept 976
goto 1440 26.20 38.40

step
only NightElf
note Guard Feero along the north road toward Darkshore. Stay on him through the last ambush, then speak with Delgren at Maestra's Post.
confirm
goto 1440 26.20 38.40

step
only NightElf
note Report Feero's walk to Delgren the Purifier.
turnin 976
goto 1440 26.20 38.40

step
only NightElf
note Ride east to Astranaar and make the inn your home with Innkeeper Kimlya.
goto 1440 37.00 49.20

step
only NightElf
note Report Trek to Ashenvale to Raene Wolfrunner.
turnin 990
goto 1440 36.60 49.60

step
only NightElf
note Take Raene's Cleansing from Raene.
accept 991
goto 1440 36.60 49.60

step
only NightElf
note Take Culling the Threat from Raene.
accept 1054
goto 1440 36.60 49.60

step
only NightElf
note Take The Zoram Strand from Shindrell Swiftfire.
accept 1008
goto 1440 34.70 48.80

step
only NightElf
note Take On Guard in Stonetalon from Sentinel Thenysil. Alliance Stonetalon remains a pickable parallel road.
accept 1070
unless 1085
goto 1440 34.90 49.80

step
only NightElf
note Take Bathran's Hair from Orendil Broadleaf at Maestra's Post.
opens 20
accept 1010
goto 1440 26.40 38.60

step
only NightElf
note Gather Bathran's Hair from the plant bundles in the ruins north of Maestra's Post. They sit low and blend into the ground.
collect 1010
goto 1440 31.50 23.00

step
only NightElf
note Return the hair to Orendil Broadleaf.
turnin 1010
goto 1440 26.40 38.60

step
only NightElf
note Take Orendil's Cure from Orendil.
opens 20
after 1010
accept 1020
goto 1440 26.40 38.60

step
only NightElf
note Give Orendil's Cure to Pelturas Whitemoon in Astranaar.
turnin 1020
goto 1440 37.40 51.80

step
only NightElf
note Take Elune's Tear from Pelturas.
opens 20
after 1020
accept 1033
goto 1440 37.40 51.80

step
only NightElf
note Kill Dal Bloodclaw at Thistlefur Village north of Astranaar.
kill 1054
goto 1440 37.20 34.80

step
only NightElf
note Return Culling the Threat to Raene.
turnin 1054
goto 1440 36.60 49.60

step
only NightElf
note Find Teronis on the island in Lake Falathim, west of Maestra's Post.
turnin 991
goto 1440 20.30 42.30

step
only NightElf
note Take the next part of Raene's Cleansing from Teronis.
after 991
accept 1023
goto 1440 20.30 42.30

step
only NightElf
note Kill the murlocs around Lake Falathim until the Glowing Gem drops.
collect 1023
goto 1440 20.80 42.80

step
only NightElf
note Return Teronis's journal and the gem to Raene in Astranaar.
turnin 1023
goto 1440 36.60 49.60

step
only NightElf
note Take Raene's Cleansing from Raene after the gem is back.
after 1023
accept 1024
goto 1440 36.60 49.60

step
only NightElf
note Take An Aggressive Defense from Raene.
after 1023
accept 1025
goto 1440 36.60 49.60

step
only NightElf
note Hunt Foulweald furbolgs south of the east road for An Aggressive Defense.
kill 1025
goto 1440 50.19 59.63

step
only NightElf
note Return An Aggressive Defense to Raene.
turnin 1025
goto 1440 36.60 49.60

step
only NightElf
note Carry the gem to Shael'dryn at the moonwell east of Iris Lake.
turnin 1024
goto 1440 53.50 46.20

step
only NightElf
note Take the next Raene's Cleansing from Shael'dryn. You need a Wooden Key before the chest will open.
after 1024
accept 1026
goto 1440 53.50 46.20

step
only NightElf
note Kill Crazed Ancients and Withered Ancients along the Felwood road until a Wooden Key drops.
goto 1440 58.20 33.70

step
only NightElf
note Open the Worn Chest west of the Felwood road, among the broken white pillars, and take the Iron Shaft.
collect 1026
goto 1440 54.40 35.40

step
only NightElf
note Return the Iron Shaft to Shael'dryn.
turnin 1026
goto 1440 53.50 46.20

step
only NightElf
note Take the next Raene's Cleansing from Shael'dryn. The last piece is the Iron Pommel.
after 1026
accept 1027
goto 1440 53.50 46.20

step
only NightElf
note Kill Rotting Slimes east of the Barrens road. A Rusty Chest sits on the ground after the corpse is looted. Keep going until the Iron Pommel is in a chest.
collect 1027
goto 1440 70.00 75.00

step
only NightElf
note Return the Iron Pommel to Shael'dryn.
turnin 1027
goto 1440 53.50 46.20

step
only NightElf
note Take Raene's Cleansing from Shael'dryn. She hands you the Reconstructed Rod.
after 1027
accept 1028
goto 1440 53.50 46.20

step
only NightElf
note Follow the spiraling path southeast of the moonwell. Place the rod in the Hidden Shrine inside the hollowed tree.
turnin 1028
goto 1440 56.40 49.20

step
only NightElf
note Take the next part of Raene's Cleansing from the Hidden Shrine.
after 1028
accept 1055
goto 1440 56.40 49.20

step
only NightElf
note Tell Shael'dryn the rod is complete.
turnin 1055
goto 1440 53.50 46.20

step
only NightElf
note Take Raene's Cleansing from Shael'dryn and keep Dartol's Rod of Transformation.
after 1055
accept 1029
goto 1440 53.50 46.20

step
only NightElf
note Carry the charged rod back to Raene Wolfrunner.
turnin 1029
goto 1440 36.60 49.60

step
only NightElf
note Take Raene's Cleansing from Raene.
after 1029
accept 1030
goto 1440 36.60 49.60

step
only NightElf
note Use the rod and speak with Krolg southeast of Mystral Lake.
turnin 1030
goto 1440 50.80 75.10

step
only NightElf
note Take Raene's Cleansing from Krolg.
after 1030
accept 1045
goto 1440 50.80 75.10

step
only NightElf
note Kill four Bloodtooth Guards around Ran Bloodtooth at the southern village.
kill 1045
goto 1440 54.80 79.60

step
only NightElf
note Kill Ran Bloodtooth and loot his skull.
collect 1045
goto 1440 54.80 79.60

step
only NightElf
note Return Ran's skull to Krolg.
turnin 1045
goto 1440 50.80 75.10

step
only NightElf
note Take Raene's Cleansing from Krolg.
after 1045
accept 1046
goto 1440 50.80 75.10

step
only NightElf
note Return Krolg's skull and the rod to Raene.
turnin 1046
goto 1440 36.60 49.60

step
only NightElf
note Take Elune's Tear from the island in Iris Lake, east of Astranaar.
collect 1033
goto 1440 46.20 46.20

step
only NightElf
note Return the tear to Pelturas.
turnin 1033
goto 1440 37.40 51.80

step
only NightElf
note Take The Ruins of Stardust from Pelturas.
opens 20
after 1033
accept 1034
goto 1440 37.40 51.80

step
only NightElf
note Gather handfuls of stardust from the bushes in the Ruins of Stardust, south of town.
collect 1034
goto 1440 33.50 67.00

step
only NightElf
note Bring the dust back to Pelturas.
turnin 1034
goto 1440 37.40 51.80

step
only NightElf
note Take Fallen Sky Lake from Pelturas.
opens 20
after 1034
accept 1035
goto 1440 37.40 51.80

step
only NightElf
note Kill the Wrathtail naga along the Zoram Strand and loot their heads.
collect 1008
goto 1440 14.50 24.00

step
only NightElf
note Take The Ancient Statuette from Talen on the western coast.
opens 19
accept 1007
goto 1440 14.80 31.30

step
only NightElf
note Recover Talen's Ancient Statuette from the naga camps north of him.
collect 1007
goto 1440 14.00 20.00

step
only NightElf
note Return the statuette to Talen.
turnin 1007
goto 1440 14.80 31.30

step
only NightElf
note Take Ruuzel from Talen.
opens 20
after 1007
accept 1009
goto 1440 14.80 31.30

step
only NightElf
note Kill Ruuzel on the island off the northwest strand and loot the Ring of Zoram.
tip Lady Vespia on the beach can also drop the ring.
collect 1009
goto 1440 6.00 14.00

step
only NightElf
note Return the Ring of Zoram to Talen.
turnin 1009
goto 1440 14.80 31.30

step
only NightElf
note Bring the naga heads back to Shindrell Swiftfire in Astranaar.
turnin 1008
goto 1440 34.70 48.80

step
only NightElf
note Take Pridewings of Stonetalon from Shindrell.
after 1008
accept 1134
goto 1440 34.70 48.80

step
only NightElf
note Take Elemental Bracers from Sentinel Velene Starstrike west of Mystral Lake.
opens 20
accept 1016
goto 1440 49.80 67.20

step
only NightElf
note Kill Befouled Water Elementals in Mystral Lake until five Intact Elemental Bracers drop. Use the Divining Scroll once you hold five.
collect 1016
goto 1440 48.90 70.40

step
only NightElf
note Return the Divined Scroll to Velene.
turnin 1016
goto 1440 49.80 67.20

step
only NightElf
note Take Slowing the Orc Advance from Shandrina at Silverwind Refuge.
optional
opens 25
accept 86757
goto 1440 49.50 67.10

step
only NightElf
note Kill Horde grunts and scouts east of Fallen Sky Lake for jagged swords and curved daggers.
collect 86757
goto 1440 87.60 59.70

step
only NightElf
note Return the orc weapons to Shandrina.
turnin 86757
goto 1440 49.50 67.10

step
only NightElf
note Take Mage Summoner from Velene.
opens 20
after 1016
accept 1017
goto 1440 49.80 67.20

step
only NightElf
note Kill Sarilus Foulborne on top of Dreadmist Peak in the northern Barrens.
tip Climb the south ridge and clear the acolytes before you pull him.
collect 1017
goto 1413 48.20 19.10

step
only NightElf
note Return Sarilus Foulborne's head to Velene at Silverwind Refuge.
turnin 1017
goto 1440 49.80 67.20

step
only NightElf
note Kill the Shadethicket Oracle on the island in Fallen Sky Lake and loot the moonstone.
collect 1035
goto 1440 66.40 82.00

step
only NightElf
note Bring the moonstone to Pelturas. That closes the cure chain.
turnin 1035
goto 1440 37.40 51.80

step
only NightElf
note Take Gleaming Crescent Necklace from the pendant in the river south of Mystral Lake.
opens 22
accept 98027
goto 1440 63.00 71.50

step
only NightElf
note Bring the Gleaming Crescent Necklace to Maliynn in Astranaar.
turnin 98027
goto 1440 36.60 50.00

step
only NightElf
note Kill Pridewings at Mirkfallon Lake in Stonetalon and loot their venom sacs.
tip Go through the Talondeep Path south of Astranaar.
collect 1134
goto 1442 51.50 44.00

step
only NightElf
note Hand the sacs to Shindrell.
turnin 1134
goto 1440 34.70 48.80

step
only NightElf
note Take Kayneth Stillwind from Shindrell.
opens 24
accept 4581
unless 1011
goto 1440 34.70 48.80

step
only NightElf
note Find Kaela Shadowspear on the rise at the south end of Windshear Crag.
turnin 1070
goto 1442 59.90 66.80

step
only NightElf
note Take Vile Satyr! Dryads in Danger! from Illiyana at the Shrine of Aessina.
opens 26
accept 1021
goto 1440 21.70 53.30

step
only NightElf
note Speak with Anilia in the ruined temple at Xavian.
turnin 1021
goto 1440 78.30 44.80

step
only NightElf
note Take The Branch of Cenarius from Anilia.
opens 26
after 1021
accept 1031
goto 1440 78.30 44.80

step
only NightElf
note Kill Geltharis north of Anilia and take the Branch of Cenarius.
collect 1031
goto 1440 78.00 42.40

step
only NightElf
note Return the branch to Illiyana at the Shrine of Aessina.
turnin 1031
goto 1440 21.70 53.30

step
only NightElf
note Take Satyr Slaying from Illiyana.
opens 26
after 1031
accept 1032
goto 1440 21.70 53.30

step
only NightElf
note Kill satyrs in Xavian and the camps nearby and loot their horns.
collect 1032
goto 1440 78.30 44.80

step
only NightElf
note Return the horns to Illiyana.
turnin 1032
goto 1440 21.70 53.30

step
only NightElf
note Deliver Shindrell's note to Kayneth Stillwind in Forest Song.
turnin 4581
goto 1440 85.20 44.70

step
only NightElf
note Take Forsaken Diseases from Kayneth.
opens 24
accept 1011
goto 1440 85.20 44.70

step
only NightElf
note Steal a Bottle of Disease from the table at the Forsaken camp near Dor'danil Barrow Den. Stealthed rogues sit on that camp.
collect 1011
goto 1440 75.30 71.90

step
only NightElf
note Return the bottle to Kayneth.
turnin 1011
goto 1440 85.20 44.70

step
only NightElf
note Take Insane Druids from Kayneth.
opens 24
after 1011
accept 1012
goto 1440 85.20 44.70

step
only NightElf
note Defeat Taneel Darkwood, Uthil Mooncall, and Mavoris Cloudsbreak in Dor'danil Barrow Den.
kill 1012
goto 1440 75.20 72.00

step
only NightElf
note Return Insane Druids to Kayneth.
turnin 1012
goto 1440 85.20 44.70

step
only NightElf
note Take Vengeful Trail from Maseara Autumnmoon at Forest Song.
optional
opens 23
accept 98417
goto 1440 86.20 45.90

step
only NightElf
note Search the Satyrnaar tents west of Forest Song for the Vine-Wrapped Scroll. It sparkles and can sit in more than one tent.
collect 98417
goto 1440 81.20 50.20

step
only NightElf
note Return the Vine-Wrapped Scroll to Maseara.
turnin 98417
goto 1440 86.20 45.90

step
only NightElf
note Take Shared Fury from Maseara Autumnmoon.
opens 23
after 98417
accept 98418
goto 1440 86.20 45.90

step
only NightElf
note Kill Xavian rogues, felsworn, hellcallers, and betrayers in Satyrnaar.
tip Betrayers are scarce, so kill each one you see.
kill 98418
goto 1440 78.30 44.80

step
only NightElf
note Return Shared Fury to Maseara.
turnin 98418
goto 1440 86.20 45.90

step
only NightElf
note Take The Howling Vale from Sentinel Melyria Frostshadow at the Shrine of Aessina.
opens 25
accept 1022
goto 1440 22.20 53.00

step
only NightElf
note Follow the cave path west of the Felwood road and read the Tome of Mel'Thandris on the table in the vale.
quest 1022
goto 1440 50.50 39.10

step
only NightElf
note Return The Howling Vale to Melyria.
turnin 1022
goto 1440 22.20 53.00

step
only NightElf
note Take Velinde Starsong from Melyria.
opens 25
after 1022
accept 1037
goto 1440 22.20 53.00

step
only NightElf
note Fly from Astranaar to Auberdine.
fly 1439 36.34 45.57
goto 1440 34.40 48.00

step
only NightElf
note Fly from Auberdine to Rut'theran Village.
fly 1438 58.40 94.00
goto 1439 36.34 45.57

step
only NightElf
note Take the Rut'theran portal into Darnassus.
goto 1457 36.00 50.00

step
only NightElf
note Ask Thyn'tel Bladeweaver about Velinde Starsong.
turnin 1037
goto 1457 61.80 39.20

step
only NightElf
note Take Velinde's Effects from Thyn'tel. She hands you the key.
opens 25
after 1037
accept 1038
goto 1457 61.80 39.20

step
only NightElf
note Open Velinde's Locker on the second floor of the Sentinels' bunkhouse on Tradesman's Terrace and take the journal.
collect 1038
goto 1457 62.30 83.30

step
only NightElf
note Return the journal and the key to Thyn'tel.
turnin 1038
goto 1457 61.80 39.20

step
only NightElf
note Take The Barrens Port from Thyn'tel.
opens 25
after 1038
accept 1039
goto 1457 61.80 39.20

step
only NightElf
note Take the Darnassus portal to Rut'theran Village, fly to Auberdine, and head south to Ratchet in the Barrens.
goto 1438 58.40 94.00

step
only NightElf
note Ride or fly toward Ratchet. Ask Wharfmaster Dizzywig about Velinde's passage.
turnin 1039
goto 1413 63.40 38.50

step
only NightElf
note Take Passage to Booty Bay from Dizzywig.
opens 25
after 1039
accept 1040
goto 1413 63.40 38.50

step
only NightElf
note Take the Ratchet boat to Booty Bay.
boat 1434 27.00 77.20
goto 1413 63.70 38.60

step
only NightElf
note Speak with Caravaneer Ruzzgot in Booty Bay.
turnin 1040
goto 1434 27.40 74.10

step
only NightElf
note Take The Caravan Road from Ruzzgot.
opens 25
after 1040
accept 1041
goto 1434 27.40 74.10

step
only NightElf
note Go to Clerk Daltry in the Darkshire town hall, north of Booty Bay.
turnin 1041
goto 1431 72.50 46.90

step
only NightElf
note Take The Carevin Family from Clerk Daltry.
opens 25
after 1041
accept 1042
goto 1431 72.50 46.90

step
only NightElf
note Speak with Jonathan Carevin in Darkshire.
turnin 1042
goto 1431 75.30 49.00

step
only NightElf
note Take The Scythe of Elune from Jonathan Carevin.
opens 25
after 1042
accept 1043
goto 1431 75.30 49.00

step
only NightElf
note Search the Mound of Dirt at the back of Roland's Doom, the worgen mine south of Darkshire.
quest 1043
via 1431 73.05 75.14 Roland's Doom
goto 1431 73.50 79.10

step
only NightElf
note Return The Scythe of Elune to Jonathan Carevin.
turnin 1043
goto 1431 75.30 49.00

step
only NightElf
note Take Answered Questions from Jonathan Carevin.
opens 25
after 1043
accept 1044
goto 1431 75.30 49.00

step
only NightElf
note Fly from Darkshire to Stormwind if that path is known, then make for Auberdine by Menethil or the Wetlands road.
fly 1453 71.00 72.60
goto 1431 77.50 44.30

step
only NightElf
note Fly from Auberdine to Rut'theran and take the portal into Darnassus.
fly 1438 58.40 94.00
goto 1439 36.34 45.57

step
only NightElf
note Carry the completed investigation back to Thyn'tel Bladeweaver in Darnassus.
turnin 1044
goto 1457 61.80 39.20

step
only NightElf
note Leave Darnassus by the Rut'theran portal and fly to Auberdine.
fly 1439 36.34 45.57
goto 1438 58.40 94.00

step
only NightElf
note Take the Auberdine boat to Menethil Harbor.
boat 1437 9.60 59.60
goto 1439 32.30 44.10

step
only NightElf
note Take the Menethil boat to Southshore.
tip The north pier goes to Southshore, then Auberdine. Leave at the first stop.
boat 1424 50.70 70.40
goto 1437 4.50 56.70

step
only NightElf
note Ashenvale is done for now.
tip The Wetlands are the next Alliance map. Take the boat from Auberdine to Menethil Harbor. Blackfathom Deeps is the nearby dungeon if you want a group run before you leave.
confirm
]],
})
