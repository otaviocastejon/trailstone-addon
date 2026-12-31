-- Original Horde Barrens guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1413 The Barrens, 1454 Orgrimmar, 1456 Thunder Bluff.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "barrens-horde",
	title = "The Barrens (Horde)",
	minLevel = 10,
	maxLevel = 22,
	only = "Horde",
	next = "stonetalon-horde",
	text = [[
# Original Trailstone route for a Horde traveler reaching the Crossroads.
guide The Barrens (Horde)
level 10 22
fits 12
only Horde
next stonetalon-horde

step
only Undead
note Take the Undercity zeppelin to Orgrimmar if you are still in Tirisfal.
tip The tower stands between Brill and Undercity. The west platform goes to Orgrimmar.
zeppelin 1413 52.00 29.90
goto 1420 60.60 58.90

step
only Orc Troll
note Take the letter from Razor Hill to Kargal Battlescar at Far Watch Post.
turnin 840
goto 1413 62.20 19.40

step
only Orc Troll
note Accept Crossroads Conscription from Kargal.
after 840
accept 842
goto 1413 62.20 19.40

step
only Orc Troll
note Report Crossroads Conscription to Sergra Darkthorn if you still have it.
turnin 842
goto 1413 52.20 31.00

step
only Tauren
note Take Journey to the Crossroads to Thork if you still carry it.
turnin 854
goto 1413 51.50 30.90

step
only Tauren
note Report Sergra Darkthorn if Melor sent you from Thunder Bluff.
turnin 860
goto 1413 52.20 31.00

step
only Horde
note Make the Crossroads inn your home with Innkeeper Boorand Plainswind.
tip Set your hearth here. The Barrens is a long ride between camps.
confirm
goto 1413 52.00 29.90

step
only Horde
note Learn new skills. The Crossroads has a few trainers; Orgrimmar has the rest.
tip Even levels are trainer levels. Train before the long hunts.
confirm
goto 1413 52.20 31.00

step
only Horde
note Accept Plainstrider Menace from Sergra Darkthorn.
accept 844
goto 1413 52.20 31.00

step
only Horde
note Accept Raptor Thieves from Gazrog.
accept 869
goto 1413 51.90 30.30

step
only Horde
note Accept Disrupt the Attacks from Thork.
accept 871
goto 1413 51.50 30.90

step
only Horde
note Accept Fungal Spores from Apothecary Helbrim.
accept 848
goto 1413 51.40 30.20

step
only Horde
note Accept The Forgotten Pools from Tonga Runetotem.
accept 870
goto 1413 52.20 31.90

step
only Horde
note Accept Lost in Battle from Mankrik.
opens 14
accept 4921
goto 1413 52.00 31.60

step
only Horde
note Hunt plainstriders in the grass around the Crossroads.
collect 844
goto 1413 48.40 20.40

step
only Horde
note Return the plainstrider hunt to Sergra Darkthorn.
turnin 844
goto 1413 52.20 31.00

step
only Horde
note Take The Zhevra from Sergra Darkthorn.
after 844
accept 845
goto 1413 52.20 31.00

step
only Horde
note Hunt zhevra north of the Crossroads.
collect 845
goto 1413 52.50 17.80

step
only Horde
note Break the Razormane raids northeast of town.
collect 871
goto 1413 57.80 24.40

step
only Horde
note Recover the stolen raptor heads south of the Crossroads.
collect 869
goto 1413 55.90 51.30

step
only Horde
note Search the waters of the Forgotten Pools for Tonga's source of power.
quest 870
goto 1413 45.10 22.50

step
only Horde
note Collect fungal spores from the Forgotten Pools while you are there.
collect 848
goto 1413 45.40 23.60

step
only Horde
note Return The Zhevra to Sergra Darkthorn.
turnin 845
goto 1413 52.20 31.00

step
only Horde
note Take Prowlers of the Barrens from Sergra Darkthorn.
after 845
accept 903
goto 1413 52.20 31.00

step
only Horde
note Report the Razormane raids to Thork.
turnin 871
goto 1413 51.50 30.90

step
only Horde
note Take The Disruption Ends from Thork.
after 871
accept 872
goto 1413 51.50 30.90

step
only Horde
note Return the raptor heads to Gazrog.
turnin 869
goto 1413 51.90 30.30

step
only Horde
note Take Stolen Silver from Gazrog.
after 869
accept 3281
goto 1413 51.90 30.30

step
only Horde
note Return the spores to Helbrim.
turnin 848
goto 1413 51.40 30.20

step
only Horde
note Return The Forgotten Pools to Tonga Runetotem.
turnin 870
goto 1413 52.20 31.90

step
only Horde
note Take The Stagnant Oasis from Tonga Runetotem.
after 870
accept 877
goto 1413 52.20 31.90

step
only Horde
note Accept Harpy Raiders from Darsok Swiftdagger.
opens 12
accept 867
goto 1413 51.60 30.90

step
only Horde
note Hunt savannah prowlers southwest of the Crossroads.
collect 903
goto 1413 41.45 24.18

step
only Horde
note Kill Kreenig Snarlsnout at the Razormane camp.
kill 872
goto 1413 58.50 27.00

step
only Horde
note Hunt Witchwing harpies in the dry hills to the northwest.
collect 867
goto 1413 40.60 16.50

step
only Horde
note Accept Centaur Bracers from Regthar Deathgate west of town.
accept 855
goto 1413 45.30 28.40

step
only Horde
note Collect centaur bracers from the Kolkar west of the Crossroads.
collect 855
goto 1413 47.80 37.40

step
only Horde
note Return the prowler hunt to Sergra Darkthorn.
turnin 903
goto 1413 52.20 31.00

step
only Horde
note Take Echeyakee from Sergra Darkthorn.
after 903
accept 881
goto 1413 52.20 31.00

step
only Horde
note Return The Disruption Ends to Thork.
turnin 872
goto 1413 51.50 30.90

step
only Horde
note Return Harpy Raiders to Darsok Swiftdagger.
turnin 867
goto 1413 51.60 30.90

step
only Horde
note Take Harpy Lieutenants from Darsok Swiftdagger.
opens 12
after 867
accept 875
goto 1413 51.60 30.90

step
only Horde
note Return the centaur bracers to Regthar Deathgate.
turnin 855
goto 1413 45.30 28.40

step
only Horde
note Take Kolkar Leaders from Regthar Deathgate.
opens 11
accept 850
goto 1413 45.30 28.40

step
only Horde
note Kill Barak Kodobane near the Forgotten Pools.
collect 850
goto 1413 42.80 23.50

step
only Horde
note Place Tonga's dried seeds in the Stagnant Oasis fissure.
quest 877
goto 1413 55.60 42.70

step
only Horde
note Return Kolkar Leaders to Regthar Deathgate.
turnin 850
goto 1413 45.30 28.40

step
only Horde
note Take Verog the Dervish from Regthar Deathgate.
opens 11
after 850
accept 851
goto 1413 45.30 28.40

step
only Horde
note Return The Stagnant Oasis to Tonga Runetotem.
turnin 877
goto 1413 52.20 31.90

step
only Horde
note Take Altered Beings from Tonga Runetotem.
after 877
accept 880
goto 1413 52.20 31.90

step
only Horde
note Collect harpy lieutenant rings from Witchwing Slayers in the Dry Hills.
collect 875
goto 1413 40.50 18.40

step
only Horde
note Hunt Kolkar around the Stagnant Oasis until Verog appears.
collect 851
goto 1413 53.00 41.50

step
only Horde
note Return Verog the Dervish to Regthar Deathgate.
turnin 851
goto 1413 45.30 28.40

step
only Horde
note Take Hezrul Bloodmark from Regthar Deathgate.
opens 11
after 851
accept 852
goto 1413 45.30 28.40

step
only Horde
note Collect altered snapjaw shells around the oases.
collect 880
goto 1413 55.60 42.70

step
only Horde
note Return Harpy Lieutenants to Darsok Swiftdagger.
turnin 875
goto 1413 51.60 30.90

step
only Horde
note Take Serena Bloodfeather from Darsok Swiftdagger.
opens 12
after 875
accept 876
goto 1413 51.60 30.90

step
only Horde
note Return Altered Beings to Tonga Runetotem.
turnin 880
goto 1413 52.20 31.90

step
only Horde
note Hunt Echeyakee in the northern grass and take the hide.
kill 881
goto 1413 56.10 17.40

step
only Horde
note Return Echeyakee to Sergra Darkthorn.
turnin 881
goto 1413 52.20 31.00

step
only Horde
note Take The Angry Scytheclaws from Sergra Darkthorn.
after 881
accept 905
goto 1413 52.20 31.00

step
only Horde
note Hunt Sunscale raptors and use their feathers on the scytheclaw nests.
collect 905
goto 1413 52.40 46.20

step
only Horde
note Kill Hezrul Bloodmark at Lushwater Oasis.
collect 852
goto 1413 46.00 41.10

step
only Horde
note Return Hezrul Bloodmark to Regthar Deathgate.
turnin 852
goto 1413 45.30 28.40

step
only Horde
note Take Counterattack! from Regthar Deathgate. Be ready for Kolkar waves.
opens 11
after 852
accept 4021
goto 1413 45.30 28.40

step
only Horde
note Hold the camp through the Kolkar waves, then plant the banner.
quest 4021
goto 1413 45.30 28.40

step
only Horde
note Loot the Kolkar banner piece if Counterattack still asks for it.
collect 4021
goto 1413 45.30 28.40

step
only Horde
note Return Counterattack! to Regthar Deathgate.
turnin 4021
goto 1413 45.30 28.40

step
only Horde
note Kill Serena Bloodfeather and take her head.
collect 876
goto 1413 39.20 12.20

step
only Horde
note Return Serena's head to Darsok Swiftdagger.
turnin 876
goto 1413 51.60 30.90

step
only Horde
note Return The Angry Scytheclaws to Sergra Darkthorn.
turnin 905
goto 1413 52.20 31.00

step
only Horde
note Take Jorn Skyseer from Sergra Darkthorn.
after 905
accept 3261
goto 1413 52.20 31.00

step
only Horde
note Ride east to Ratchet.
goto 1413 62.70 36.20

step
only Horde
note Take Southsea Freebooters from Gazlowe.
accept 887
goto 1413 62.70 36.20

step
only Horde
note Hunt Southsea pirates on the coast south of Ratchet.
kill 887
goto 1413 63.60 49.10

step
only Horde
note Return Southsea Freebooters to Gazlowe.
turnin 887
goto 1413 62.70 36.20

step
only Horde
note Take The Missing Shipment from Gazlowe.
after 887
accept 890
goto 1413 62.70 36.20

step
only Horde
note Take Gazlowe's ledger to Wharfmaster Dizzywig.
turnin 890
goto 1413 63.30 38.40

step
only Horde
note Take The Missing Shipment's reply from Dizzywig.
after 890
accept 892
goto 1413 63.30 38.40

step
only Horde
note Return Dizzywig's reply to Gazlowe.
turnin 892
goto 1413 62.70 36.20

step
only Horde
note Take Stolen Booty from Gazlowe.
after 892
accept 888
goto 1413 62.70 36.20

step
only Horde
note Recover the stolen boots and lens from the Southsea camps.
collect 888
goto 1413 63.60 49.10

step
only Horde
note Return Stolen Booty to Gazlowe.
turnin 888
goto 1413 62.70 36.20

step
only Horde
note Take WANTED: Baron Longshore from the Ratchet wanted poster.
opens 11
accept 895
goto 1413 62.60 37.50

step
only Horde
note Kill Baron Longshore on the south coast.
collect 895
goto 1413 64.20 47.10

step
only Horde
note Return Baron Longshore's head to Gazlowe.
turnin 895
goto 1413 62.70 36.20

step
only Horde
note Accept Raptor Horns from Mebok Mizzyrix.
opens 13
accept 865
goto 1413 62.40 37.60

step
only Horde
note Accept Samophlange from Sputtervalve.
accept 894
goto 1413 63.00 37.20

step
only Horde
note Accept Miner's Fortune from Wharfmaster Dizzywig.
opens 13
accept 896
goto 1413 63.30 38.40

step
only Horde
note Collect intact raptor horns from Sunscale Scytheclaws.
collect 865
goto 1413 57.40 53.80

step
only Horde
note Recover the stolen silver from the raptor nests south of Ratchet.
collect 3281
goto 1413 57.30 54.00

step
only Horde
note Take Sputtervalve's papers to the Control Console at the Sludge Fen.
turnin 894
goto 1413 52.40 11.70

step
only Horde
note Take The Escape from the Control Console.
after 894
accept 900
goto 1413 52.40 11.70

step
only Horde
note Close the valves at the Sludge Fen.
quest 900
goto 1413 52.40 11.70

step
only Horde
note Return The Escape to the Control Console.
turnin 900
goto 1413 52.40 11.70

step
only Horde
note Take Samophlange Manual from the Control Console.
after 900
accept 901
goto 1413 52.40 11.70

step
only Horde
note Recover the key from Tinkerer Sniggles and take the Samophlange.
collect 901
goto 1413 52.40 11.70

step
only Horde
note Return the Samophlange pages to the Control Console.
turnin 901
goto 1413 52.40 11.70

step
only Horde
note Take The Samophlange from the Control Console.
after 901
accept 902
goto 1413 52.40 11.70

step
only Horde
note Bring the machine's story to Sputtervalve in Ratchet.
turnin 902
goto 1413 62.98 37.22

step
only Horde
note Sputtervalve sends you on to Wenikee Boltbucket. Take that errand.
after 902
accept 3921
goto 1413 62.98 37.22

step
only Horde
note Speak with Wenikee about the slugs.
turnin 3921
goto 1413 49.00 11.20

step
only Horde
note Take the next Nugget Slugs hunt from Wenikee Boltbucket.
after 3921
accept 3922
goto 1413 49.00 11.20

step
only Horde
note Collect nugget slugs from Venture Company tool buckets.
collect 3922
goto 1413 54.80 8.20

step
only Horde
note Collect a Cats Eye Emerald in Boulder Lode Mine.
collect 896
goto 1413 59.63 3.78

step
only Horde
note Return Wenikee's slugs.
turnin 3922
goto 1413 49.00 11.20

step
only Horde
note Take Rilli Greasygob from Wenikee Boltbucket.
after 3922
accept 3923
goto 1413 49.00 11.20

step
only Horde
note Deliver Wenikee's machine to Rilli Greasygob in Orgrimmar.
turnin 3923
goto 1454 76.20 24.60

step
only Horde
note Rilli Greasygob in Orgrimmar wants a Samophlange manual pieced together. Take it when you pass through. Skip if Rilli has no work for you.
after 3923
accept 3924
goto 1454 76.52 24.41

step
only Horde
note Collect the Samophlange Manual cover and pages around Boulder Lode Mine.
collect 3924
goto 1413 51.20 7.40

step
only Horde
note Take the assembled manual to Rilli Greasygob.
turnin 3924
goto 1454 76.20 24.60

step
only Horde
note If Margoz sent you with a collar, take it to Neeru Fireblade.
turnin 829
goto 1454 49.50 50.60

step
only Horde
note Take Ak'Zeloth from Neeru Fireblade if the collar chain is open.
optional
accept 809
goto 1454 49.50 50.60

step
only Horde
note Speak with Ak'Zeloth at Far Watch Post.
turnin 809
goto 1413 62.40 20.00

step
only Horde
note Return the Samophlange to Sputtervalve.
turnin 902
goto 1413 63.00 37.20

step
only Horde
note Return Miner's Fortune to Wharfmaster Dizzywig.
turnin 896
goto 1413 63.30 38.40

step
only Horde
note Return Raptor Horns to Mebok Mizzyrix.
turnin 865
goto 1413 62.40 37.60

step
only Horde
note Return Stolen Silver to Gazrog at the Crossroads.
turnin 3281
goto 1413 51.90 30.30

step
only Horde
note Take Ignition from Wizzlecrank's Shredder.
opens 13
accept 858
goto 1413 56.60 7.50

step
only Horde
note Recover the ignition key from the derrick supervisor.
collect 858
goto 1413 56.60 7.50

step
only Horde
note Return the key to Wizzlecrank's Shredder.
turnin 858
goto 1413 56.60 7.50

step
only Horde
note Take The Escape from Wizzlecrank's Shredder.
opens 13
after 858
accept 863
goto 1413 56.60 7.50

step
only Horde
note Escort the shredder away from the drill site.
confirm
goto 1413 56.60 7.50

step
only Horde
note Report the shredder escape to Sputtervalve.
turnin 863
goto 1413 63.00 37.20

step
only Horde
note If Chen's Empty Keg drops, take it. Skip if the keg did not drop.
opens 11
accept 819
goto 1413 62.30 38.40

step
only Horde
note Take Chen's Empty Keg to Brewmaster Drohn.
turnin 819
goto 1413 62.30 38.40

step
only Horde
note Take Chen's Empty Keg's brew step if Drohn offers it.
after 819
optional
opens 11
accept 821
goto 1413 62.30 38.40

step
only Horde
note Gather the Stormstout ingredients Drohn asked for.
collect 821
goto 1413 55.90 51.30 Thunder Lizard Horn, Plainstrider Kidney
also 1413 42.70 34.63 Savannah Lion Tusk, Plainstrider Kidney

step
only Horde
note Return the Stormstout brew to Drohn.
turnin 821
goto 1413 62.30 38.40

step
only Horde
note Take the next Chen keg if Drohn offers Trogg Brew.
after 821
optional
opens 11
accept 822
goto 1413 62.30 38.40

step
only Horde
note Gather the Trogg Brew ingredients.
collect 822
goto 1413 48.70 76.50 Lightning Gland
also 1413 46.87 76.19 Thunderhawk Saliva Gland, Lightning Gland
also 1413 46.91 67.13 Kodo Liver, Lightning Gland
also 1413 47.41 51.29 Kodo Liver
also 1413 52.65 43.44 Kodo Liver

step
only Horde
note Return Trogg Brew to Drohn.
turnin 822
goto 1413 62.30 38.40

step
only Horde
note Take The Demon Seed from Ak'Zeloth if he offers it.
after 809
optional
accept 924
goto 1413 62.40 20.00

step
only Horde
note Use the Flawed Power Stone at the Altar of Fire on Dreadmist Peak within the time limit.
quest 924
goto 1413 48.10 19.10

step
only Horde
note Return The Demon Seed to Ak'Zeloth.
turnin 924
goto 1413 62.40 20.00

step
only Horde
note Captain Thalo'thas wants Northwatch work when you are ready for that fight. Skip if you would rather leave Northwatch for later.
opens 13
accept 891
goto 1413 62.30 39.10

step
only Horde
note Collect Theramore medals from the Northwatch troops.
collect 891
goto 1413 62.01 51.66

step
only Horde
note Kill the Northwatch officers if that hunt still asks for them.
kill 891
goto 1413 62.01 51.66

step
only Horde
note Return the Northwatch work to Captain Thalo'thas.
turnin 891
goto 1413 62.30 39.10

step
only Horde
note Look over Wailing Caverns west of the Crossroads.
tip Around level 16, Wailing Caverns is a good dungeon if you have a group.
confirm
goto 1413 46.00 36.40

step
only Horde
note Take Report to Kadrak from Thork.
opens 17
accept 6541
unless 6543
goto 1413 51.50 30.90

step
only Horde
note Deliver Report to Kadrak at the north watch tower.
turnin 6541
goto 1413 48.10 5.40

step
only Horde
note The northern Barrens route is done for now.
tip Stonetalon Mountains is the next Horde map. Take the west road to Seereth Stonebreak. Jorn Skyseer waits at Camp Taurajo for the southern hunts.
confirm
]],
})
