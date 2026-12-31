-- Original guide for Linken's quests. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1449 Un'Goro Crater, 1452 Winterspring, 1444 Feralas, 1446 Tanaris, 1448 Felwood, 1413 The Barrens, 1435 Swamp of Sorrows.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "linken-story",
	title = "Linken's Story",
	minLevel = 50,
	maxLevel = 60,
	text = [[
# Original Trailstone route for Linken's quests. A trip beside the road: the player picks it.
guide Linken's Story
level 50 60
side

step
note Find the wrecked raft in the pond in the southeast of Un'Goro and read it.
accept 3844
goto 1449 63.00 68.60

step
note Dive beside the raft and open the Small Pack.
turnin 3844
goto 1449 63.10 69.10

step
note Take the next part of It's a Secret to Everybody from the Small Pack.
tip Then open the Small Pack in your bags and take everything out.
after 3844
accept 3845
goto 1449 63.10 69.10

step
only Druid
note Take A Better Ingredient from Torwa Pathfinder.
tip It needs a group for the Sunken Temple.
group
after 9051
accept 9053
goto 1449 71.60 76.00

step
note Take The New Springs from Krakle at the edge of Golakka Hot Springs.
opens 51
after 974
accept 980
goto 1449 30.90 50.40

step
note Take the things from the pack to Linken at Marshal's Refuge.
turnin 3845
goto 1449 44.70 8.10

step
note Take the last part of It's a Secret to Everybody from Linken.
tip Later on you drink a potion that kills you for a moment. A character with one life cannot go past that part.
after 3845
accept 3908
goto 1449 44.70 8.10

step
only Alliance
note Take A Visit to Gregan from Muigin.
after 4141
accept 4142
goto 1449 42.90 9.60

step
only Horde
note Take Marvon's Workshop from Larion.
after 4145
accept 4147
goto 1449 45.50 8.70

step
only Horde
note Stop in Ratchet on the way north and give Larion's request to Liv Rizzlefix.
turnin 4147
goto 1413 62.50 38.70

step
only Horde
note Take Zapper Fuel from Liv Rizzlefix.
tip It needs a group for the Sunken Temple.
group
after 4147
accept 4146
goto 1413 62.50 38.70

step
note Take Linken's Training Sword to Donova Snowden at the hot springs in western Winterspring.
tip On foot, the way into Winterspring is through Timbermaw Hold in the north of Felwood.
turnin 3908
goto 1452 31.30 45.20

step
note Take The Videre Elixir from Donova Snowden.
after 3908
accept 3909
goto 1452 31.30 45.20

step
note Give Krakle's report to Donova Snowden.
turnin 980
goto 1452 31.30 45.20

step
note Take Strange Sources from Donova Snowden.
opens 51
after 980
accept 4842
goto 1452 31.30 45.20

step
note Ride to Darkwhisper Gorge in the far south of Winterspring until the quest counts it as found.
tip You come back to Donova Snowden with the elixir, so there is no need to return now.
quest 4842
goto 1452 59.80 74.20

step
only Alliance
note Give Muigin's Bloodpetal to Gregan Brewspewer in northern Feralas.
turnin 4142
goto 1444 45.10 25.60

step
only Alliance
note Take Haze of Evil from Gregan Brewspewer.
tip It needs a group for the Sunken Temple.
group
after 4142
accept 4143
goto 1444 45.10 25.60

step
note Ask Gregan Brewspewer in northern Feralas about the Videre Elixir and buy his bait.
collect 3909
carry 11141
goto 1444 45.10 25.60

step
note Set the bait down beside Miblon Snarltooth and pick up the Evoroot behind him.
collect 3909
carry 11242
goto 1444 44.60 10.50

step
note Take the Evoroot to Gregan Brewspewer and get the Videre Elixir from him.
collect 3909
goto 1444 45.10 25.60

step
note Return the elixir to Donova Snowden in Winterspring.
turnin 3909
goto 1452 31.30 45.20

step
note Tell Donova Snowden about Darkwhisper Gorge.
turnin 4842
goto 1452 31.30 45.20

step
note Take Meet at the Grave from Donova Snowden.
after 3909
deadly
accept 3912
goto 1452 31.30 45.20

step
note Drink the Videre Elixir at the gravestone in the Gadgetzan graveyard. It kills you. Do not return to your body yet.
quest 3912
goto 1446 53.80 29.10

step
note Stay a ghost and speak with Gaeriyan, north of the graveyard.
turnin 3912
goto 1446 53.90 23.30

step
note Take A Grave Situation from Gaeriyan.
after 3912
accept 3913
goto 1446 53.90 23.30

step
note Return to life, then open the Conspicuous Gravestone.
turnin 3913
goto 1446 53.80 29.10

step
note Take Linken's Sword from the Conspicuous Gravestone.
after 3913
accept 3914
goto 1446 53.80 29.10

step
note Bring the sword to Linken at Marshal's Refuge.
turnin 3914
goto 1449 44.70 8.10

step
note Take A Gnome's Assistance from Linken.
after 3914
accept 3941
goto 1449 44.70 8.10

step
note Speak with J.D. Collie in the refuge cave.
turnin 3941
goto 1449 41.90 2.70

step
note Take Linken's Memory from J.D. Collie.
after 3941
accept 3942
goto 1449 41.90 2.70

step
note Find Eridan Bluewind at the Emerald Sanctuary in southern Felwood.
turnin 3942
goto 1448 51.40 81.50

step
note Take Silver Heart from Eridan Bluewind.
after 3942
accept 4084
goto 1448 51.40 81.50

step
note Kill bears and wolves for eleven Silvery Claws, then Irontree Stompers in the north for an Irontree Heart.
collect 4084
goto 1448 45.60 76.10 Silvery Claws
also 1448 49.80 23.80 Irontree Heart
also 1448 51.00 31.90 Silvery Claws

step
note Return the claws and the heart to Eridan Bluewind.
turnin 4084
goto 1448 51.40 81.50

step
note Take Aquementas from Eridan Bluewind.
after 4084
accept 4005
goto 1448 51.40 81.50

step
note Use the Book of Aquor in the circle of stones at Lost Rigger Cove in Tanaris, and wait for Aquementas to change the supplies.
collect 4005
goto 1446 70.40 49.90

step
only Druid
note Kill Atal'alarion in the Sunken Temple and take the Putrid Vine.
collect 9053
goto 1435 70.00 53.50

step
only Alliance
note Kill oozes and worms in the Sunken Temple for five Atal'ai Haze.
collect 4143
goto 1435 70.00 53.50

step
only Horde
note Kill oozes and worms in the Sunken Temple for five Atal'ai Haze.
collect 4146
goto 1435 70.00 53.50

step
only Druid
note Take the vine to Torwa Pathfinder in the southeast of Un'Goro.
turnin 9053
goto 1449 71.60 76.00

step
note Take the Silver Totem of Aquementas to J.D. Collie in the refuge cave.
turnin 4005
goto 1449 41.90 2.70

step
note Take Linken's Adventure from J.D. Collie.
after 4005
accept 3961
goto 1449 41.90 2.70

step
note Bring the totem to Linken.
turnin 3961
goto 1449 44.70 8.10

step
note Take It's Dangerous to Go Alone from Linken. Bring a group.
after 3961
group
accept 3962
goto 1449 44.70 8.10

step
only Alliance
note Give the Atal'ai Haze to Muigin.
turnin 4143
goto 1449 42.90 9.60

step
only Alliance
note Take Bloodpetal Sprouts from Muigin.
after 4143
accept 4144
goto 1449 42.90 9.60

step
only Horde
note Give the zapper and the Atal'ai Haze to Larion.
turnin 4146
goto 1449 45.50 8.70

step
only Horde
note Take Bloodpetal Zapper from Larion.
after 4146
accept 4148
goto 1449 45.50 8.70

step
only Alliance
note Pick up three Bloodpetal Sprouts from the ground.
collect 4144
goto 1449 37.10 23.70

step
only Horde
note Pick up one Bloodpetal Sprout from the ground.
collect 4148
goto 1449 37.10 23.70

step
note Use the Silver Totem on Blazerunner at Fire Plume Ridge and kill him, then take the Golden Flame from the Ornate Chest.
collect 3962
goto 1449 49.40 49.30 Blazerunner
also 1449 50.30 50.00 Golden Flame

step
note Bring the Golden Flame to Linken.
turnin 3962
goto 1449 44.70 8.10

step
only Alliance
note Give the sprouts to Muigin.
turnin 4144
goto 1449 42.90 9.60

step
only Horde
note Give the sprout to Larion.
turnin 4148
goto 1449 45.50 8.70

step
note Linken's story is told.
tip Trailstone takes you back to the route for your level.
confirm
]],
})
