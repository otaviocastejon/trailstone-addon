-- Original Horde Thousand Needles guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1441 Thousand Needles, 1456 Thunder Bluff, 1454 Orgrimmar, 1413 The Barrens, 1424 Hillsbrad Foothills.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "thousand-needles-horde",
	title = "Thousand Needles (Horde)",
	minLevel = 25,
	maxLevel = 35,
	only = "Horde",
	next = "hillsbrad-horde",
	text = [[
# Original Trailstone route for Horde leaving the southern Barrens.
guide Thousand Needles (Horde)
level 25 35
fits 26
only Horde
next hillsbrad-horde

step
only Horde
note Hand Calling in the Reserves to Grish Longrunner at the Great Lift.
turnin 5881
goto 1441 31.90 21.70

step
only Horde
note Take Message to Freewind Post from Brave Moonhorn at the top of the Great Lift.
accept 4542
unless 4841
goto 1441 32.20 22.20

step
only Horde
note Ride the lift, follow the canyon road southeast, and climb the ropes into Freewind Post.
tip Bind at the inn and grab the flight master on the lower rise. Starn repairs in town.
goto 1441 45.70 50.70

step
only Horde
note Deliver the urgent message to Cliffwatcher Longhorn.
turnin 4542
goto 1441 45.70 50.70

step
only Horde
note Take Pacify the Centaur from Cliffwatcher Longhorn.
accept 4841
goto 1441 45.70 50.70

step
only Horde
note Take the quests from Hagar Lightninghoof, Elu, and Jandia in Freewind Post.
accept 4821
accept 4767
accept 98069
accept 98070
goto 1441 44.70 50.20

step
only Horde
note Kill Galak scouts, wranglers, and windchasers north of Freewind, along the canyon wall.
tip Windchasers heal. Pull them first when you can. The Galak messenger who drops the assassination note walks the road toward the lift.
kill 4841
goto 1441 45.00 42.00

step
only Horde
note Kill the Galak Messenger on the road to the lift and use the note he drops.
accept 4881
goto 1441 29.00 34.00

step
only Horde
note Return Pacify the Centaur to Cliffwatcher Longhorn.
turnin 4841
goto 1441 45.70 50.70

step
only Horde
note Take Grimtotem Spying from Cliffwatcher Longhorn.
after 4841
accept 5064
goto 1441 45.70 50.70

step
only Horde
note Warn Kanati Greycloud at Whitereach Post.
turnin 4881
goto 1441 21.20 32.10

step
only Horde
note Take Protect Kanati Greycloud from Kanati Greycloud.
after 4881
optional
accept 4966
goto 1441 21.20 32.10

step
only Horde
note Keep Kanati alive and kill the Galak assassins that rush the camp.
quest 4966
goto 1441 21.20 32.10

step
only Horde
note Report the defense to Kanati.
turnin 4966
goto 1441 21.20 32.10

step
only Horde
note Take the Alien Egg from a serpent den south or northeast of Freewind.
tip It moves between a few nests.
collect 4821
goto 1441 56.36 50.39
also 1441 37.63 56.13

step
only Horde
note Return the egg to Hagar Lightninghoof.
turnin 4821
goto 1441 44.70 50.20

step
only Horde
note Take Serpent Wild from Hagar Lightninghoof.
after 4821
accept 4865
goto 1441 44.70 50.20

step
only Horde
note Bring Serpent Wild to Motega Firemane at Whitereach Post.
turnin 4865
goto 1441 21.50 32.40

step
only Horde
note Take Sacred Fire from Motega Firemane.
after 4865
accept 5062
goto 1441 21.50 32.40

step
only Horde
note Gather Incendia Agave in the Boiling Pool northeast of Whitereach.
tip Many plants sit underwater.
collect 5062
goto 1441 35.40 35.50

step
only Horde
note Fly from Freewind to Thunder Bluff.
fly 1456 46.80 49.80
goto 1441 45.20 49.20

step
only Horde
note Bring the agave to Magatha Grimtotem on Elder Rise.
turnin 5062
goto 1456 69.80 30.90

step
only Horde
note Take Arikara from Magatha Grimtotem.
group
after 5062
accept 5088
goto 1456 69.80 30.90

step
only Horde
note Fly back to Freewind Post.
fly 1441 45.20 49.20
goto 1456 46.80 49.80

step
only Horde
note Take the secret notes from the chests on Darkcloud Pinnacle.
tip The path up starts at the antlered totem south of the lift. Secret Note #1 is on the northwest rise. Note #3 is in the east hut.
collect 5064
goto 1441 33.76 39.99 Secret Note #2
also 1441 39.34 41.53 Secret Note #3
also 1441 31.79 32.58 Secret Note #1

step
only Horde
note Take the bounty on Arnak Grimtotem from the wanted poster in Freewind.
accept 5147
goto 1441 46.00 51.50

step
only Horde
note Kill Arnak Grimtotem on the high Darkcloud rise and loot his hoof.
collect 5147
goto 1441 38.11 26.87

step
only Horde
note Take Free at Last from Lakota Windsong and walk her down the pinnacle.
accept 4904
goto 1441 37.95 26.45

step
only Horde
note Stay with Lakota. Grimtotem waves spawn on each plateau.
tip Pull one or two at a time off each platform before she walks onto it.
quest 4904
goto 1441 28.00 26.00

step
only Horde
note Report Lakota's escape to Thalia Amberhide in Freewind.
turnin 4904
goto 1441 45.10 51.20

step
only Horde
note Return the notes and Arnak's hoof to Cliffwatcher Longhorn.
turnin 5064
turnin 5147
goto 1441 45.70 50.70

step
only Horde
note Light the sacred fire on the isolated burial needle and kill Arikara. Loot her skin.
tip You must light the fire yourself. Arikara is elite.
quest 5088
goto 1441 38.00 35.00

step
only Horde
note Return Arikara's skin to Motega Firemane.
turnin 5088
goto 1441 21.50 32.40

step
only Horde
note Collect wyvern eggs at Highperch, northwest of Freewind.
collect 4767
via 1441 14.75 32.83 Foot of the ramp
goto 1441 13.00 36.00

step
only Horde
note Take Homeward Bound from Pao'ka Swiftmountain at the far end of Highperch.
accept 4770
goto 1441 18.00 41.00

step
only Horde
note Walk Pao'ka out of Highperch. He heals between fights.
quest 4770
goto 1441 18.00 41.00

step
only Horde
note Report Pao'ka's escape to Motega Firemane.
turnin 4770
goto 1441 21.50 32.40

step
only Horde
note Return Wind Rider to Elu in Freewind.
turnin 4767
goto 1441 44.90 48.90

step
only Horde
note Kill the screeching harpies west of Freewind.
tip The cave at 27.5, 49.5 holds all three kinds, plus Grenka for Dorn's trial.
kill 98070
goto 1441 27.50 49.50

step
only Horde
note Recover the stolen Freewind supplies from the harpy camp and the cave.
collect 98069
goto 1441 27.50 49.50

step
only Horde
note Return the harpy work to Jandia.
turnin 98069
turnin 98070
goto 1441 46.10 51.50

step
only Horde
note Take Test of Faith from Dorn Plainstalker on the high needle.
accept 1149
goto 1441 53.90 41.50

step
only Horde
note Jump off the needle as Dorn asks, then speak with him again.
turnin 1149
goto 1441 53.90 41.50

step
only Horde
note Take Test of Endurance from Dorn Plainstalker.
after 1149
accept 1150
goto 1441 53.90 41.50

step
only Horde
note Destroy the harpy food in Roguefeather Den to call Grenka, then loot her claw and the meat.
tip Grenka hits hard. Go in with full health.
collect 1150
goto 1441 27.00 51.00

step
only Horde
note Return Test of Endurance to Dorn Plainstalker.
turnin 1150
goto 1441 53.90 41.50

step
only Horde
note Take Test of Strength from Dorn Plainstalker.
group
after 1150
accept 1151
goto 1441 53.90 41.50

step
only Horde
note Kill Rok'Alim the Pounder on the flats and loot the fragments.
collect 1151
goto 1441 17.10 38.10

step
only Horde
note Return Test of Strength to Dorn Plainstalker.
turnin 1151
goto 1441 53.90 41.50

step
only Horde
note Take Salt Flat Venom from Fizzle Brassbolts on the Shimmering Flats, southeast of Freewind.
opens 28
accept 1104
goto 1441 78.06 77.13

step
only Horde
note Take Hardened Shells from Wizzle Brassbolts.
opens 28
accept 1105
goto 1441 78.14 77.12

step
only Horde
note Take Rocket Car Parts from Kravel Koalbeard.
opens 28
accept 1110
goto 1441 77.79 77.27

step
only Horde
note Take A Bump in the Road from Trackmaster Zherin.
opens 28
accept 1175
goto 1441 81.63 77.95

step
only Horde
note Take Load Lightening from Pozzik.
opens 29
accept 1176
goto 1441 80.18 75.88

step
only Horde
note Kill salty scorpids on the flats and loot their venom.
tip For the other quests, kill sparkleshell turtles, saltstone basilisks, and vultures, and pick up car parts as you pass.
collect 1104
goto 1441 77.00 80.00
also 1441 71.30 72.85
also 1441 76.96 67.70
also 1441 82.68 69.09

step
only Horde
note Gather rocket car parts from the rubble along the track.
collect 1110
goto 1441 79.40 86.70

step
only Horde
note Kill Saltstone crystalhides and gazers in the south of the flats.
kill 1175
goto 1441 78.30 86.50 Saltstone Crystalhide, Saltstone Gazer

step
only Horde
note Kill vultures east of the track for ten hollow bones.
collect 1176
goto 1441 83.00 70.70

step
only Horde
note Kill tortoises in the north of the flats for nine hardened shells.
collect 1105
goto 1441 81.30 52.70

step
only Horde
note Kill Saltstone basilisks in the northwest of the flats.
kill 1175
goto 1441 75.50 57.40 Saltstone Basilisk

step
only Horde
note Bring the scorpid venom to Fizzle Brassbolts.
turnin 1104
goto 1441 78.06 77.13

step
only Horde
note Bring the shells to Wizzle Brassbolts.
turnin 1105
goto 1441 78.14 77.12

step
only Horde
note Bring the car parts to Kravel Koalbeard.
turnin 1110
goto 1441 77.79 77.27

step
only Horde
note Report the cleared track to Trackmaster Zherin.
turnin 1175
goto 1441 81.63 77.95

step
only Horde
note Bring the hollow bones to Pozzik.
turnin 1176
goto 1441 80.18 75.88

step
only Horde
note Take Hypercapacitor Gizmo from Wizlo Bearingshiner by the wrecked caravan north of Freewind.
group
accept 5151
goto 1441 21.43 32.55

step
only Horde
note Kill the Enraged Panther near Wizlo's caravan and loot the gizmo.
collect 5151
goto 1441 22.76 24.62

step
only Horde
note Return the gizmo to Wizlo.
turnin 5151
goto 1441 21.43 32.55

step
only Horde
note Take The Swarm Grows from Korran when you pass through the Crossroads.
opens 29
accept 1145
goto 1413 51.10 29.60

step
only Horde
note Take Korran's note to Belgrom Rockmaul in Orgrimmar.
turnin 1145
goto 1454 75.20 34.20

step
only Horde
note Take The Swarm Grows from Belgrom Rockmaul.
opens 29
after 1145
accept 1146
goto 1454 75.20 34.20

step
only Horde
note Fly back toward Freewind and find Moktar Krin at the silithid dig site south of the flats.
turnin 1146
goto 1441 67.60 63.90

step
only Horde
note Take The Swarm Grows's hive hunt from Moktar Krin.
opens 29
after 1146
accept 1147
goto 1441 67.60 63.90

step
only Horde
note Kill silithid searchers, hive drones, and invaders around the hive.
kill 1147
goto 1441 69.91 82.48 Silithid Searcher, Silithid Invader, Silithid Hive Drone
also 1441 64.11 85.88 Silithid Searcher, Silithid Invader, Silithid Hive Drone

step
only Horde
note Report the hive to Moktar.
turnin 1147
goto 1441 67.60 63.90

step
only Horde
note Take Family Tree from Cliffwatcher Longhorn.
tip The letter goes to Desolace, so hold it until you get there.
opens 32
accept 5361
unless 1365
goto 1441 45.70 50.70

step
only Horde
note Fly from Freewind Post to Orgrimmar.
tip If Freewind is still locked, ride north through the Barrens first.
fly 1454 45.20 63.80
goto 1441 45.20 49.20

step
only Horde
note Take the Orgrimmar zeppelin to Undercity.
tip The tower is outside the east gate. The Undercity zeppelin leaves from the south platform.
zeppelin 1424 62.60 20.80
goto 1411 51.00 13.90

step
only Horde
note Thousand Needles is done. Hillsbrad is the next Horde map.
tip Tarren Mill is south of Undercity through Silverpine. Family Tree waits for Desolace.
confirm
]],
})
