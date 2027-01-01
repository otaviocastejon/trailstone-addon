-- Original Horde Riverglades guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Map 2548 is Riverglades.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "riverglades-horde",
	title = "Riverglades (Horde)",
	minLevel = 36,
	maxLevel = 48,
	only = "Horde",
	next = "hinterlands-horde",
	text = [[
# Original Trailstone route for Horde entering Riverglades.
guide Riverglades (Horde)
level 36 48
fits 37
only Horde
next hinterlands-horde

step
only Horde
note Fly to Rog'mar. The flight master stands in the river camp.
tip Bind at Innkeeper Toka. Kreza Darkthorn repairs in the camp.
fly 2548 59.60 45.10
goto 2548 58.20 45.20

step
only Horde
note Speak with Tan'jani, Tor'gan's brother.
turnin 95143
goto 2548 58.20 45.20

step
only Horde
note Hand Commander Aggro'gosh's report to Krom'rosh.
turnin 95141
goto 2548 59.40 45.80

step
only Horde
note Take A Message in Blood from Krom'rosh.
accept 93786
goto 2548 59.40 45.80

step
only Horde
note Take Food for the Taking from Krom'rosh.
accept 93787
goto 2548 59.40 45.80

step
only Horde
note Take Borrowed Blades from Kreza Darkthorn.
accept 93788
goto 2548 59.90 46.00

step
only Horde
note Take Fetch 'n' Fletch from Tan'jani.
accept 95951
goto 2548 58.20 45.20

step
only Horde
note Take Feathers for Fletching from Neza Bloodsnout.
accept 96107
goto 2548 60.50 47.80

step
only Horde
note Take WANTED: Ghostmaw from the wanted poster in Rog'mar.
group
opens 38
accept 95992
goto 2548 59.50 47.00

step
only Horde
note Kill Meadowsbrook farmhands on the southern farm, west of Wheeler's Grange.
kill 93786
goto 2548 44.10 80.70

step
only Horde
note Steal feed satchels from the same Meadowsbrook farm.
collect 93787
goto 2548 45.40 81.90

step
only Horde
note Return the blood message and the stolen feed to Krom'rosh.
turnin 93786
turnin 93787
goto 2548 59.40 45.80

step
only Horde
note Take the stolen-feed delivery for Gorg from Krom'rosh.
after 93787
accept 94480
goto 2548 59.40 45.80

step
only Horde
note Take Show Them How It's Done from Krom'rosh.
after 93786 93787
optional
accept 94483
goto 2548 59.40 45.80

step
only Horde
note Deliver the stolen feed to Gorg in Rog'mar.
turnin 94480
goto 2548 58.70 44.70

step
only Horde
note Take A Serving of Strength from Gorg.
after 94480
accept 94481
goto 2548 58.70 44.70

step
only Horde
note Feed eight Rog'mar trainees on the grounds north of camp. Use the stew Gorg gave you.
quest 94481
goto 2548 59.80 37.30

step
only Horde
note Return the feeding work to Gorg.
turnin 94481
goto 2548 58.70 44.70

step
only Horde
note Kill Farholde priests and scouts south of the river.
tip Priests share spawns with the scouts, so keep killing both.
kill 94483
goto 2548 46.40 65.40

step
only Horde
note Return the southern hunt to Krom'rosh.
turnin 94483
goto 2548 59.40 45.80

step
only Horde
note Take Encroaching Twilight and Twilight Missives from Tran'gul.
after 94483
accept 94672
accept 94680
goto 2548 59.50 44.00

step
only Horde
note Kill Twilight raiders, shadowmancers, and neophytes in Sunnyglade.
kill 94672
goto 2548 46.00 49.50

step
only Horde
note Kill Twilight shadowmancers and loot the missives.
collect 94680
goto 2548 47.10 48.20

step
only Horde
note Return Encroaching Twilight and Twilight Missives to Tran'gul.
turnin 94672
turnin 94680
goto 2548 59.50 44.00

step
only Horde
note Take the digging work from Tran'gul.
after 94672 94680
accept 94727
goto 2548 59.50 44.00

step
only Horde
note Enter the cellar under the ruined house in Sunnyglade and speak with Clubtoe.
talk 94727
goto 2548 50.00 47.00

step
only Horde
note Defeat Clubtoe. He turns hostile after you question him.
kill 94727
goto 2548 50.00 47.00

step
only Horde
note Speak with Clubtoe after the fight.
turnin 94727
goto 2548 50.00 47.00

step
only Horde
note Take the cave work from Clubtoe.
after 94727
accept 95417
goto 2548 50.00 47.00

step
only Horde
note Take Clubtoe's smashed-circle hunt.
after 94727
accept 95602
goto 2548 50.00 47.00

step
only Horde
note Go deeper into the cave and speak with the Twilight Brute.
turnin 95417
goto 2548 48.00 48.00

step
only Horde
note Take the Twilight Brute hunt from the cave.
after 95417
accept 95601
goto 2548 48.00 48.00

step
only Horde
note Kill the empowered brutes and Twilight ritualists in the cave.
kill 95601
goto 2548 48.40 49.90

step
only Horde
note Smash five Twilight ritual circles in the same cave.
quest 95602
goto 2548 48.20 49.90

step
only Horde
note Return The Purple Ones and Sickening Lights to Clubtoe.
turnin 95601
turnin 95602
goto 2548 50.00 47.00

step
only Horde
note Take Chogg'Zac's hunt from Clubtoe.
group
after 95601 95602
accept 95427
goto 2548 50.00 47.00

step
only Horde
note Kill Chogg'Zac at the end of the Sunnyglade cave and loot both heads.
collect 95427
goto 2548 45.70 50.90

step
only Horde
note Return Chogg'Zac's heads to Clubtoe.
turnin 95427
goto 2548 50.00 47.00

step
only Horde
note Take the head delivery from Clubtoe.
after 95427
accept 95418
goto 2548 50.00 47.00

step
only Horde
note Deliver Chogg's head to Tran'gul in Rog'mar.
turnin 95418
goto 2548 59.50 44.00

step
only Horde
note Take the Bolder'ok delivery from Tran'gul.
after 95418
accept 95420
goto 2548 59.50 44.00

step
only Horde
note Deliver Chogg's head to Clugfist in Bolder'ok, north of Rog'mar.
turnin 95420
goto 2548 64.50 14.70

step
only Horde
note Take Clugfist's strength proof.
after 95420
accept 95424
goto 2548 64.50 14.70

step
only Horde
note Take Clugfist's Skullbasher hunt.
after 95420
accept 95425
goto 2548 64.50 14.70

step
only Horde
note Kill Twilight maulers and firecallers on the eastern shore near Bolder'ok.
kill 95424
goto 2548 74.90 27.70

step
only Horde
note Kill Klunk in the eastern cave by the water and loot Skullbasher.
collect 95425
goto 2548 73.90 26.70

step
only Horde
note Return Might Makes Right and Unworthy Champion to Clugfist.
turnin 95424
turnin 95425
goto 2548 64.50 14.70

step
only Horde
note Take Clugfist's decree.
after 95424 95425
accept 95428
goto 2548 64.50 14.70

step
only Horde
note Report Clugfist's decree to Krom'rosh.
turnin 95428
goto 2548 59.40 45.80

step
only Horde
note Take the search for Da'grosh from Krom'rosh.
opens 38
after 95428
accept 94744
goto 2548 59.40 45.80

step
only Horde
note Speak with Da'grosh in the hut west of Rog'mar, near Twilight's Shroud.
turnin 94744
goto 2548 33.50 37.90

step
only Horde
note Take the path work from Da'grosh.
opens 38
after 94744
accept 94745
goto 2548 33.50 37.90

step
only Horde
note Take the rescued-scout hunt from Da'grosh.
opens 38
after 94744
accept 94748
goto 2548 33.50 37.90

step
only Horde
note Take the mine-cave introduction from Da'grosh.
opens 38
after 94744
accept 95431
goto 2548 33.50 37.90

step
only Horde
note Kill Twilight fanatics, corrupters, and champions in Twilight's Shroud.
kill 94745
goto 2548 27.60 43.00

step
only Horde
note Kill Twilight champions and loot the cage keys.
collect 94748
goto 2548 28.40 48.30

step
only Horde
note Free five Rog'mar scouts from the cages inside Twilight's Shroud.
quest 94748
goto 2548 25.80 42.50

step
only Horde
note Return Carving a Path and Break Their Chains to Da'grosh.
turnin 94745
turnin 94748
goto 2548 33.50 37.90

step
only Horde
note Take Kilgar's hunt from Da'grosh.
group
opens 38
after 94745 94748
accept 94768
goto 2548 33.50 37.90

step
only Horde
note Kill Overlord Kilgar deep in Twilight's Shroud with your group and loot his head.
collect 94768
goto 2548 25.90 44.20

step
only Horde
note Return Kilgar's head to Da'grosh.
turnin 94768
goto 2548 33.50 37.90

step
only Horde
note Find Crag'rog at the mine cave west of Da'grosh.
turnin 95431
goto 2548 27.30 37.00

step
only Horde
note Take the miner recruitment from Crag'rog.
after 95431
accept 95432
goto 2548 27.30 37.00

step
only Horde
note Speak with the ogre miners in the cave and recruit five of them.
speak
quest 95432
goto 2548 26.50 35.60

step
only Horde
note Return Rise Up! to Crag'rog.
turnin 95432
goto 2548 27.30 37.00

step
only Horde
note Take the executioner hunt from Crag'rog.
group
after 95432
accept 95433
goto 2548 27.30 37.00

step
only Horde
note Kill Executioner Morg in Twilight's Shroud with your group and loot his mace.
collect 95433
goto 2548 29.90 41.60

step
only Horde
note Return the executioner's mace to Clugfist in Bolder'ok.
turnin 95433
goto 2548 64.50 14.70

step
only Horde
note Kill low plains buzzards south of Rog'mar and loot their feathers.
collect 96107
goto 2548 64.30 56.10

step
only Horde
note Return the feathers to Neza Bloodsnout.
turnin 96107
goto 2548 60.50 47.80

step
only Horde
note Take the venom work from Neza Bloodsnout.
after 96107
accept 96108
goto 2548 60.50 47.80

step
only Horde
note Kill glade vipers at the southern pools and loot their venom.
collect 96108
goto 2548 61.70 58.70

step
only Horde
note Return the venom to Neza Bloodsnout.
turnin 96108
goto 2548 60.50 47.80

step
only Horde
note Take the lion-hide work from Neza Bloodsnout.
after 96108
accept 96109
goto 2548 60.50 47.80

step
only Horde
note Kill Wildplains lions on the central hill and loot prized hides.
collect 96109
goto 2548 59.00 53.60

step
only Horde
note Return the lion hides to Neza Bloodsnout.
turnin 96109
goto 2548 60.50 47.80

step
only Horde
note Take Gnoll Infestation from Neza Bloodsnout.
after 96109
accept 94532
goto 2548 60.50 47.80

step
only Horde
note Take Snargl's Snout from Neza Bloodsnout.
group
after 96109
accept 94533
goto 2548 60.50 47.80

step
only Horde
note Take Bristle Hills Bandits from Kreza Darkthorn.
after 96109
accept 94535
goto 2548 59.90 46.00

step
only Horde
note Kill Turner's mill lumberjacks and loot their axes.
tip Leave the woodworkers and Halligan Turner alone.
collect 93788
goto 2548 40.20 62.40

step
only Horde
note Collect the small wood piles around Turner's mill and fletch them into makeshift spears.
collect 95951
goto 2548 39.60 62.20

step
only Horde
note Kill Redridge mystics, trappers, and brutes in the Bristle Hills.
kill 94532
goto 2548 17.30 71.10

step
only Horde
note Kill the same gnolls until you have forty stolen ore.
collect 94535
goto 2548 19.90 69.30

step
only Horde
note Kill Snargl in his cave among the Bristle Hills and loot his snout.
collect 94533
goto 2548 16.00 73.20

step
only Horde
note Return the gnoll hunt and Snargl's snout to Neza Bloodsnout.
turnin 94532
turnin 94533
goto 2548 60.50 47.80

step
only Horde
note Return the axes and the stolen ore to Kreza Darkthorn.
turnin 93788
turnin 94535
goto 2548 59.90 46.00

step
only Horde
note Take the Powderfuse introduction from Kreza Darkthorn.
after 93788
accept 93976
goto 2548 59.90 46.00

step
only Horde
note Return the spears to Tan'jani.
turnin 95951
goto 2548 58.20 45.20

step
only Horde
note Take the crocolisk practice from Tan'jani.
after 95951
accept 95955
goto 2548 58.20 45.20

step
only Horde
note Throw the spears at freshwater crocolisks along the river. Plain attacks do not count.
quest 95955
goto 2548 51.80 53.80

step
only Horde
note Kill Ghostmaw, the white crocolisk that patrols the rivers, and loot the fang.
collect 95992
goto 2548 52.00 54.10

step
only Horde
note Return the crocolisk practice and Ghostmaw's fang to Tan'jani.
turnin 95955
turnin 95992
goto 2548 58.20 45.20

step
only Horde
note Deliver Kreza's blade to Friz Frazzlespark at Powderfuse Port.
turnin 93976
goto 2548 77.10 52.90

step
only Horde
note Take the smuggled-goods job from Friz Frazzlespark.
opens 38
accept 95288
goto 2548 77.10 52.90

step
only Horde
note Kill Eastsea buccaneers and musketeers on the Powderfuse shore and loot the smuggled goods.
collect 95288
goto 2548 85.70 38.00

step
only Horde
note Return the smuggled goods to Friz Frazzlespark.
turnin 95288
goto 2548 77.10 52.90

step
only Horde
note Take the crate for Captain Bentcoin from Friz Frazzlespark.
opens 38
after 95288
accept 95293
goto 2548 77.10 52.90

step
only Horde
note Bring the crate to Captain Bentcoin on his ship along Eastwind Shore.
turnin 95293
goto 2548 91.20 39.70

step
only Horde
note Take WANTED: Trapclaw from the wanted poster at Powderfuse.
accept 95254
goto 2548 78.50 53.90

step
only Horde
note Kill the crab Trapclaw on the sea floor under the Powderfuse docks and loot his pincer.
tip Pull him away from the guards.
collect 95254
goto 2548 84.40 51.20

step
only Horde
note Return Trapclaw's pincer to Fimbo Greasemitz.
turnin 95254
goto 2548 79.00 54.20

step
only Horde
note Take A Boar's Delight from Gobam at Bolder'ok.
optional
after 94733
accept 94734
goto 2548 67.00 17.20

step
only Horde
note Pick sweetberries at the east-coast farm near the pirates.
collect 94734
goto 2548 78.80 36.30 Sweetberry

step
only Horde
note Gather riverweed along the southern river.
collect 94734
goto 2548 51.60 52.80 Riverweed

step
only Horde
note Return the berries and riverweed to Gobam.
turnin 94734
goto 2548 67.00 17.20

step
only Horde
note Take Drive Them Back and Paletusk Harvesting from Na'zok at the paletusk farm.
opens 38
accept 95163
accept 95162
keep 769 10 quiet
goto 2548 70.70 28.10

step
only Horde
note Swat ten young paletusks with the staff Na'zok gave you.
quest 95163
goto 2548 73.43 37.78

step
only Horde
note Kill mature paletusks around the farm and loot boar meat.
collect 95162
goto 2548 71.60 35.00

step
only Horde
note Return the paletusk work to Na'zok.
turnin 95163
turnin 95162
goto 2548 70.70 28.10

step
only Horde
note Riverglades is done. The Hinterlands are the next Horde map.
tip Fly to Revantusk Village if the path is known, or fly to Hammerfall and ride north.
confirm
]],
})
