-- Original Alliance Redridge guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1433 Redridge Mountains, 1429 Elwynn Forest, 1453 Stormwind City.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "redridge-alliance",
	title = "Redridge Mountains (Alliance)",
	minLevel = 13,
	maxLevel = 30,
	only = "Alliance",
	next = "duskwood-alliance",
	text = [[
# Original Trailstone route for an Alliance traveler entering Redridge.
guide Redridge Mountains (Alliance)
level 13 30
fits 16
only Alliance
next duskwood-alliance

step
only NightElf
note Take the Auberdine boat to Menethil Harbor.
tip The south pier is the Menethil ship.
boat 1437 9.60 59.60
goto 1439 32.30 44.10

step
only NightElf
note Learn the Menethil Harbor flight path from Shellei Brondir.
path
goto 1437 9.50 59.70

step
only NightElf
note Follow the road to Thelsamar and learn the flight path from Thorgrum Borrelson.
tip Take the road east out of Menethil, then south through the Dun Algaz tunnels. Dragonmaw orcs stand by the road there: stay on it and keep moving.
path
goto 1432 33.90 51.00

step
only NightElf
note Follow the road to Ironforge and learn the flight path from Gryth Thurden.
tip Take the South Gate tunnel west out of Loch Modan, then the road through Dun Morogh.
path
goto 1455 55.50 47.80

step
only NightElf
note Take the Deeprun Tram from Ironforge to Stormwind.
tip Tinker Town holds the Ironforge platform. The tram runs about every minute.
tram 1453 69.60 30.30
goto 1455 76.40 51.10

step
only NightElf
note Learn the Stormwind flight path from Dungar Longdrink.
path
goto 1453 71.30 72.20

step
only Alliance
note Follow the east road out of Elwynn to Guard Parker at the Redridge gate.
goto 1433 10.20 71.50

step
only Alliance
note Take Encroaching Gnolls from Guard Parker.
accept 244
goto 1433 10.20 71.50

step
only Alliance
note Carry Parker's warning to Deputy Feldon south of Lakeshire.
turnin 244
goto 1433 25.60 60.00

step
only Alliance
note Take Assessing the Threat from Deputy Feldon.
after 244
accept 246
goto 1433 25.60 60.00

step
only Alliance
note Take Show of Force from Deputy Feldon.
after 244
accept 98407
goto 1433 25.60 60.00

step
only Alliance
note Learn the Lakeshire flight path from Ariena Stormfeather.
path
goto 1433 25.50 59.40

step
only Alliance
note Make the Lakeshire inn your home with Innkeeper Brianna.
tip Set your hearth here. Most Redridge loops return to this town.
confirm
goto 1433 21.90 44.80

step
only Alliance
note Take Hilary's Necklace from Shawn on the Lakeshire dock.
accept 3741
goto 1433 24.20 53.60

step
only Alliance
note Dive for the glinting mud just off the dock and recover the necklace.
collect 3741
goto 1433 22.80 56.10

step
only Alliance
note Return Hilary's Necklace to Hilary on the dock.
turnin 3741
goto 1433 24.20 53.60

step
only Alliance
note Take The Lost Tools from Foreman Oslow on the Lakeshire bridge.
opens 15
accept 125
goto 1433 27.10 48.60

step
only Alliance
note Swim to the sunken chest in Lake Everstill and recover Oslow's toolbox.
collect 125
goto 1433 36.40 54.70

step
only Alliance
note Return the toolbox to Foreman Oslow.
turnin 125
goto 1433 27.10 48.60

step
only Alliance
note Take The Everstill Bridge from Foreman Oslow.
opens 15
after 125
accept 89
goto 1433 27.10 48.60

step
only Alliance
note Take A Free Lunch from Darcy in the Lakeshire inn.
accept 129
goto 1433 21.50 44.30

step
only Alliance
note Take Redridge Goulash from Chef Breanna.
opens 15
accept 92
keep 1081 5
keep 2296 5 quiet
keep 1080 5 quiet
goto 1433 17.60 43.80

step
only Alliance
note Take Selling Fish from Dockmaster Baren.
opens 16
accept 127
goto 1433 22.60 47.40

step
only Alliance
note Take The Price of Shoes from Verner Osgood.
opens 14
accept 118
goto 1433 25.90 47.30

step
only Alliance
note Deliver Parker's lunch on the south road.
turnin 129
goto 1433 10.20 71.50

step
only Alliance
note Take Visit the Herbalist from Guard Parker.
after 129
accept 130
goto 1433 10.20 71.50

step
only Alliance
note Hunt Redridge Thrashers near the west road for their spiked collars.
collect 98407
goto 1433 10.70 65.90

step
only Alliance
note Clear Redridge Mongrels and Poachers along the southern road.
kill 246
goto 1433 26.30 83.10

step
only Alliance
note Report the southern gnolls to Deputy Feldon.
turnin 246
goto 1433 25.60 60.00

step
only Alliance
note Return the spiked collars to Deputy Feldon.
turnin 98407
goto 1433 25.60 60.00

step
only Alliance
note Deliver the herbalist note to Martie Jainrose west of Lakeshire.
turnin 130
goto 1433 16.80 46.30

step
only Alliance
note Take Delivering Daffodils from Martie Jainrose.
after 130
accept 131
goto 1433 16.80 46.30

step
only Alliance
note Bring Martie's daffodils back to Darcy in the inn.
turnin 131
goto 1433 21.50 44.30

step
only Alliance
note Take Verner's shoe order to Smith Argus in Goldshire.
turnin 118
goto 1429 41.70 65.50

step
only Alliance
note Take Return to Verner from Smith Argus.
after 118
accept 119
goto 1429 41.70 65.50

step
only Alliance
note Bring Argus's reply back to Verner Osgood in Lakeshire.
turnin 119
goto 1433 25.90 47.30

step
only Alliance
note Take Underbelly Scales from Verner Osgood.
opens 14
after 119
accept 122
goto 1433 25.90 47.30

step
only Alliance
note Hunt black dragon whelps south of Lakeshire for underbelly scales.
collect 122
goto 1433 27.30 74.80
also 1433 29.42 66.16
also 1433 48.74 76.22

step
only Alliance
note Return the whelp scales to Verner Osgood.
turnin 122
goto 1433 25.90 47.30

step
only Alliance
note Gather goretusk snouts, condor meat, and spider meat for Chef Breanna.
tip Great goretusks roam west of town. Condors hunt the southern ridges. Spiders sit in the eastern hills.
collect 92
goto 1433 11.40 51.40 Great Goretusk Snout
also 1433 43.52 34.95 Tough Condor Meat, Crisp Spider Meat
also 1433 49.25 40.28 Tough Condor Meat, Crisp Spider Meat
also 1433 13.42 43.63 Great Goretusk Snout
also 1433 41.13 17.11 Great Goretusk Snout

step
only Alliance
note Return the goulash ingredients to Chef Breanna.
turnin 92
goto 1433 17.60 43.80

step
only Alliance
note Hunt Lake Everstill murlocs for spotted sunfish.
collect 127
goto 1433 51.70 52.50

step
only Alliance
note Return the sunfish to Dockmaster Baren.
turnin 127
goto 1433 22.60 47.40

step
only Alliance
note Take Murloc Poachers from Dockmaster Baren once you are high enough.
opens 20
accept 150
keep 1468 8
goto 1433 22.60 47.40

step
only Alliance
note Hunt the same lakeshore murlocs for their fins.
collect 150
goto 1433 51.70 52.50

step
only Alliance
note Return the murloc fins to Dockmaster Baren.
turnin 150
goto 1433 22.60 47.40

step
only Alliance
note Hunt Redridge gnolls in the northern hills for iron pikes and rivets.
collect 89
goto 1433 18.70 32.70

step
only Alliance
note Return the bridge supplies to Foreman Oslow.
turnin 89
goto 1433 27.10 48.60

step
only Alliance
note Take Alther's Mill from Foreman Oslow.
opens 15
after 89
accept 98386
goto 1433 27.10 48.60

step
only Alliance
note Take A Baying of Gnolls from Verner Osgood.
opens 15
after 119
accept 124
goto 1433 25.90 47.30

step
only Alliance
note Clear Redridge Brutes and Mystics in the hills north of Lakeshire.
kill 124
goto 1433 17.10 36.10 Redridge Brute, Redridge Mystic
also 1433 33.80 31.77 Redridge Brute, Redridge Mystic
also 1433 22.97 28.89 Redridge Mystic

step
only Alliance
note Return the gnoll report to Verner Osgood.
turnin 124
goto 1433 25.90 47.30

step
only Alliance
note Clear Greater Tarantulas and their eggs at Alther's Mill.
kill 98386
goto 1433 51.60 43.70

step
only Alliance
note Return the mill report to Foreman Oslow.
turnin 98386
goto 1433 27.10 48.60

step
only Alliance
note Take Blackrock Blockade from Marshal Marris.
opens 18
accept 98387
goto 1433 28.40 49.00

step
only Alliance
note Take Blackrock Menace from Marshal Marris.
opens 18
accept 20
goto 1433 28.40 49.00

step
only Alliance
note Recover stolen weapons and Blackrock supplies southeast of Stonewatch.
collect 98387
goto 1433 72.10 67.10

step
only Alliance
note Hunt Blackrock orcs around Stonewatch for battleworn axes.
collect 20
goto 1433 63.30 55.70

step
only Alliance
note Return the recovered weapons to Marshal Marris.
turnin 98387
goto 1433 28.40 49.00

step
only Alliance
note Return the battleworn axes to Marshal Marris.
turnin 20
goto 1433 28.40 49.00

step
only Alliance
note Take Shadow Magic from Marshal Marris.
group
opens 18
after 20 98387
accept 115
goto 1433 28.40 49.00

step
only Alliance
note Take Solomon's Law from Bailiff Conacher in the town hall.
opens 17
accept 91
goto 1433 24.60 44.30

step
only Alliance
note Read the wanted poster for Lieutenant Fangore.
opens 15
accept 180
goto 1433 21.70 46.40

step
only Alliance
note Read the wanted poster for Gath'Ilzogg.
group
opens 15
accept 169
goto 1433 24.50 46.20

step
only Alliance
note Take An Unwelcome Guest from Martie Jainrose.
opens 18
accept 34
goto 1433 16.80 46.30

step
only Alliance
note Hunt Bellygrub in the fields southwest of Lakeshire.
collect 34
goto 1433 10.60 49.30

step
only Alliance
note Return Bellygrub's tusk to Martie Jainrose.
turnin 34
goto 1433 16.80 46.30

step
only Alliance
note Collect midnight orbs from Blackrock shadowcasters at Stonewatch.
tip Shadowcasters are elite. Bring a group if the keep is crowded.
collect 115
goto 1433 63.30 55.70

step
only Alliance
note Return the midnight orbs to Marshal Marris.
turnin 115
goto 1433 28.40 49.00

step
only Alliance
note Hunt Shadowhide gnolls in the eastern foothills for their pendants.
collect 91
goto 1433 73.20 38.80

step
only Alliance
note Return the Shadowhide pendants to Bailiff Conacher.
turnin 91
goto 1433 24.60 44.30

step
only Alliance
note Kill Lieutenant Fangore in the eastern gnoll camps.
collect 180
goto 1433 75.10 38.00

step
only Alliance
note Take Fangore's paw to Magistrate Solomon.
turnin 180
goto 1433 24.90 44.50

step
only Alliance
note Take Howling in the Hills from Verner Osgood.
opens 15
after 124
accept 126
goto 1433 25.90 47.30

step
only Alliance
note Hunt Yowler in the northern gnoll hills.
tip Yowler hits harder than the rest of the pack. Pull him away from nearby gnolls.
collect 126
goto 1433 22.60 21.40

step
only Alliance
note Return Yowler's paw to Verner Osgood.
turnin 126
goto 1433 25.90 47.30

step
only Alliance
note Take Tharil'zun from Marshal Marris.
group
opens 18
after 20 98387
accept 19
goto 1433 28.40 49.00

step
only Alliance
note Hunt Tharil'zun near Stonewatch Keep.
tip Tharil'zun is elite. Bring help if you can.
collect 19
goto 1433 64.40 59.40

step
only Alliance
note Return Tharil'zun's head to Marshal Marris.
turnin 19
goto 1433 28.40 49.00

step
only Alliance
note Take Blackrock Bounty from Guard Howe by the Lakeshire bridge.
opens 20
accept 128
goto 1433 26.50 57.90

step
only Alliance
note Hunt Blackrock Champions in Render's Valley north of Lakeshire.
kill 128
goto 1433 24.10 14.30

step
only Alliance
note Return the champion count to Guard Howe.
turnin 128
goto 1433 26.50 57.90

step
only Alliance
note Kill Gath'Ilzogg inside Stonewatch Keep.
tip Gath'Ilzogg is elite and sits among other Blackrock orcs. Bring a group.
collect 169
goto 1433 64.50 55.80

step
only Alliance
note Take Gath'Ilzogg's head to Magistrate Solomon.
turnin 169
goto 1433 24.90 44.50

step
only Alliance
note Redridge is done for now.
tip Duskwood is the next Alliance map. Follow the south road to Darkshire.
confirm
]],
})
