-- Original Night Elf Darkshore guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1439 Darkshore, 1438 Teldrassil, 1457 Darnassus.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "darkshore-nightelf",
	title = "Darkshore (Night Elf)",
	minLevel = 10,
	maxLevel = 20,
	only = "NightElf",
	next = "ashenvale-alliance",
	text = [[
# Original Trailstone route for a Night Elf leaving Teldrassil.
guide Darkshore (Night Elf)
level 10 20
fits 11
only NightElf
next ashenvale-alliance

step
only NightElf
note Take The Bounty of Teldrassil from Nessa Shadowsong in Rut'theran Village.
tip This is the clean handoff off the tree. Finish Teldrassil first if you still have work there.
accept 6341
goto 1438 56.30 92.40

step
only NightElf
note Give Nessa's collection to Vesprystus at the hippogryph landing.
turnin 6341
goto 1438 58.40 94.00

step
only NightElf
note Take Flight to Auberdine from Vesprystus.
after 6341
accept 6342
goto 1438 58.40 94.00

step
only NightElf
note Fly to Auberdine with Vesprystus.
tip The flight is the quest. Stay on the bird until you land in Darkshore.
fly 1439 36.34 45.57
goto 1438 58.40 94.00

step
only NightElf
note Hand Flight to Auberdine to Laird in the inn.
turnin 6342
goto 1439 36.77 44.28

step
only NightElf
note Take Flight to Auberdine's follow-up from Laird.
after 6342
accept 6343
goto 1439 36.77 44.28

step
only NightElf
note Make the Auberdine inn your home with Innkeeper Shaussiy.
tip Set your hearth here. Darkshore loops keep coming back to this dock town.
confirm
goto 1439 37.04 44.13

step
only NightElf
note Take the Auberdine flight path from Caylais Moonfeather.
tip Darnassus is the trainer hub. Even levels send you back to the tree.
path
goto 1439 36.34 45.57

step
only NightElf
note Accept Buzzbox 827 from Wizbang Cranktoggle upstairs in the inn.
accept 983
goto 1439 36.98 44.14

step
only NightElf
note Accept Washed Ashore from Gwennyth Bly'Leggonde by the flight master.
opens 11
accept 3524
goto 1439 36.62 45.59

step
only NightElf
note Accept The Family and the Fishing Pole from Gubber Blump on the dock.
tip Pair this with any fishing you do off the Auberdine pier.
accept 1141
goto 1439 36.10 44.90

step
only NightElf
note Accept Bashal'Aran from Thundris Windweaver.
accept 954
goto 1439 37.40 40.13

step
only NightElf
note Accept Tools of the Highborne from Thundris Windweaver.
accept 958
goto 1439 37.40 40.13

step
only NightElf
note Accept For Love Eternal from Cerellean Whiteclaw on the dock.
opens 11
accept 963
goto 1439 35.75 43.71

step
only NightElf
note Accept The Absent Minded Prospector from Archaeologist Hollee.
opens 15
accept 729
goto 1439 37.44 41.84

step
only NightElf
note Accept Deep Ocean, Vast Sea from Gorbold Steelhand.
opens 13
accept 982
goto 1439 38.11 41.16

step
only NightElf
note Accept The Red Crystal from Sentinel Glynda Nal'Shea.
opens 12
accept 4811
goto 1439 37.70 43.39

step
only NightElf
note Accept Cave Mushrooms from Barithras Moonshade.
opens 12
accept 947
goto 1439 37.32 43.64

step
only NightElf
note Accept Plagued Lands from Tharnariun Treetender.
accept 2118
goto 1439 38.84 43.42

step
only NightElf
note Accept How Big a Threat? from Terenthis.
accept 984
goto 1439 39.37 43.48

step
only NightElf
note Accept The Tower of Althalaxx from Sentinel Elissa Starbreeze.
opens 13
accept 965
goto 1439 39.04 43.55

step
only NightElf
note Read the WANTED posters by the Auberdine road.
tip Take both Murkdeep and Jai'vhanel if the boards offer them.
opens 15
accept 4740
goto 1439 37.22 44.22

step
only NightElf
note Take WANTED: Jai'vhanel from the same poster board.
accept 98025
goto 1439 37.22 44.22

step
only NightElf
note Drop Wizbang's sample in Buzzbox 827 just south of the inn.
collect 983
goto 1439 36.65 46.25

step
only NightElf
note Return Buzzbox 827 to Wizbang Cranktoggle.
turnin 983
goto 1439 36.64 46.26

step
only NightElf
note Take Buzzbox 411 from Wizbang Cranktoggle.
after 983
accept 1001
goto 1439 36.64 46.26

step
only NightElf
note Inspect the beached sea creature south of Auberdine for Gwennyth.
collect 3524
goto 1439 36.50 50.50

step
only NightElf
note Return the first Washed Ashore to Gwennyth Bly'Leggonde.
turnin 3524
goto 1439 36.62 45.59

step
only NightElf
note Take the next Washed Ashore from Gwennyth Bly'Leggonde.
opens 11
after 3524
accept 4681
goto 1439 36.62 45.59

step
only NightElf
note Dive west of the Auberdine dock and loot the skeletal turtle.
tip The remains sit underwater near the wreck. Watch your breath.
collect 4681
goto 1439 31.50 46.00

step
only NightElf
note Return the second Washed Ashore to Gwennyth Bly'Leggonde.
turnin 4681
goto 1439 36.62 45.59

step
only NightElf
note Walk the Darkshore beaches and click any other stranded turtles or threshers.
tip Each carcass starts its own short report. Carry one sample at a time back to Gwennyth.
confirm
goto 1439 36.70 62.00

step
only NightElf
note Catch Darkshore groupers off the Auberdine pier for Gubber Blump.
collect 1141
goto 1439 35.40 43.80

step
only NightElf
note Return The Family and the Fishing Pole to Gubber Blump.
turnin 1141
goto 1439 36.10 44.90

step
only NightElf
note Accept Fruit of the Sea from Gubber Blump when you are ready for the crab work.
opens 15
accept 1138
goto 1439 36.10 44.90

step
only NightElf
note Collect fine crab chunks from reef crawlers along the northern beaches.
collect 1138
goto 1439 47.20 20.40

step
only NightElf
note Return Fruit of the Sea to Gubber Blump.
turnin 1138
goto 1439 36.10 44.90

step
only NightElf
note Find Asterion in the Bashal'Aran ruins northeast of town.
turnin 954
goto 1439 44.17 36.29

step
only NightElf
note Take Bashal'Aran's next step from Asterion.
after 954
accept 955
goto 1439 44.17 36.29

step
only NightElf
note Collect grell earrings around Bashal'Aran for Asterion.
collect 955
goto 1439 45.80 37.40

step
only NightElf
note Return the earrings to Asterion.
turnin 955
goto 1439 44.17 36.29

step
only NightElf
note Take Bashal'Aran's next step from Asterion.
after 955
accept 956
goto 1439 44.17 36.29

step
only NightElf
note Collect the satyr seal from Bashal'Aran for Asterion.
collect 956
goto 1439 46.20 38.10

step
only NightElf
note Return the seal to Asterion.
turnin 956
goto 1439 44.17 36.29

step
only NightElf
note Take Bashal'Aran's last step from Asterion.
after 956
accept 957
goto 1439 44.17 36.29

step
only NightElf
note Destroy the Ancient Moonstone Seal in Ameth'Aran for Asterion.
collect 957
goto 1439 42.40 61.80

step
only NightElf
note Return to Asterion after the seal breaks.
turnin 957
goto 1439 44.17 36.29

step
only NightElf
note Hunt Jai'vhanel north of Ameth'Aran, near the mountain wall.
tip Skirt the ruins. The owl fights alone.
collect 98025
goto 1439 45.00 58.00

step
only NightElf
note Find the large red crystal at the foot of the eastern mountains.
quest 4811
goto 1439 47.30 48.70

step
only NightElf
note Claim the Jai'vhanel bounty from Sentinel Glynda Nal'Shea.
turnin 98025
goto 1439 37.70 43.39

step
only NightElf
note Search Ameth'Aran for Highborne tools.
collect 958
goto 1439 42.00 58.20

step
only NightElf
note Speak with Sentinel Tysha Moonblade in Ameth'Aran.
accept 953
goto 1439 40.30 59.73

step
only NightElf
note Read the Fall of Ameth'Aran tablets in the ruins.
collect 953
goto 1439 42.70 63.10

step
only NightElf
note Return The Fall of Ameth'Aran to Sentinel Tysha Moonblade.
turnin 953
goto 1439 40.30 59.73

step
only NightElf
note Find Anaya Dawnrunner in Ameth'Aran for Cerellean.
kill 963
goto 1439 42.60 60.00

step
only NightElf
note Return For Love Eternal to Cerellean Whiteclaw.
turnin 963
goto 1439 35.75 43.71

step
only NightElf
note Return Tools of the Highborne to Thundris Windweaver.
turnin 958
goto 1439 37.40 40.13

step
only NightElf
note Tell Sentinel Glynda Nal'Shea in Auberdine what you saw at the red crystal.
turnin 4811
goto 1439 37.70 43.41

step
only NightElf
note Take the moonwell water errand from Sentinel Glynda Nal'Shea.
opens 12
after 4811
accept 4812
goto 1439 37.70 43.41

step
only NightElf
note Fill the crystal vial at the Auberdine moonwell.
collect 4812
goto 1439 37.80 44.00

step
only NightElf
note Wash the red crystal with the moonwell water.
turnin 4812
goto 1439 47.30 48.70

step
only NightElf
note Take The Fragments Within from the red crystal.
opens 12
after 4812
accept 4813
goto 1439 47.30 48.70

step
only NightElf
note Report The Fragments Within to Sentinel Glynda Nal'Shea.
tip Stay alive on the walk back. The follow-up only appears at the crystal.
turnin 4813
goto 1439 37.70 43.39

step
only NightElf
note Find the corrupt furbolg camp south of Auberdine for Terenthis.
confirm
goto 1439 39.50 53.00

step
only NightElf
note Return How Big a Threat? to Terenthis.
turnin 984
goto 1439 39.37 43.48

step
only NightElf
note Take the next How Big a Threat? from Terenthis.
after 984
accept 985
goto 1439 39.37 43.48

step
only NightElf
note Kill Blackwood pathfinders and windtalkers in the southern camp.
kill 985
goto 1439 39.20 54.80

step
only NightElf
note Return the second threat report to Terenthis.
turnin 985
goto 1439 39.37 43.48

step
only NightElf
note Take Thundris Windweaver from Terenthis.
opens 11
after 984
accept 4761
goto 1439 39.37 43.48

step
only NightElf
note Speak with Thundris Windweaver about the corrupted furbolgs.
turnin 4761
goto 1439 37.40 40.13

step
only NightElf
note Take The Cliffspring River from Thundris Windweaver.
opens 11
after 4761
accept 4762
goto 1439 37.40 40.13

step
only NightElf
note Fill Thundris's bowl at the Cliffspring waterfall.
collect 4762
goto 1439 50.80 25.60

step
only NightElf
note Return the river sample to Thundris Windweaver.
turnin 4762
goto 1439 37.40 40.13

step
only NightElf
note Take The Blackwood Corrupted from Thundris Windweaver.
opens 15
after 4762
accept 4763
goto 1439 37.40 40.13

step
only NightElf
note Fill the cleansing bowl at the Auberdine moonwell.
collect 4763
carry 12347
goto 1439 37.80 44.00

step
only NightElf
note Gather the Blackwood fruit, nuts, and grain from the northern camps.
collect 4763
carry 12341
carry 12342
carry 12343
goto 1439 51.80 33.50

step
only NightElf
note Mix the bowl at the northern bonfire, kill the satyr, and loot the talisman.
tip The talisman sits in a bag on the ground. Do not leave without it.
collect 4763
goto 1439 52.30 33.40

step
only NightElf
note Return The Blackwood Corrupted to Thundris Windweaver.
turnin 4763
goto 1439 37.40 40.13

step
only NightElf
note Trap a rabid thistle bear with Tharnariun's bait.
collect 2118
goto 1439 51.50 38.20

step
only NightElf
note Return Plagued Lands to Tharnariun Treetender.
turnin 2118
goto 1439 38.84 43.42

step
only NightElf
note Take Cleansing of the Infected from Tharnariun Treetender.
after 2118
accept 2138
goto 1439 38.84 43.42

step
only NightElf
note Cleanse infected wildlife around the Blackwood camps.
kill 2138
goto 1439 51.20 36.40

step
only NightElf
note Return Cleansing of the Infected to Tharnariun Treetender.
turnin 2138
goto 1439 38.84 43.42

step
only NightElf
note Take Tharnariun's Hope from Tharnariun Treetender.
after 2138
accept 2139
goto 1439 38.84 43.42

step
only NightElf
note Find the Den Mother in the cave east of the Blackwood camp.
kill 2139
goto 1439 52.40 37.00

step
only NightElf
note Return Tharnariun's Hope to Tharnariun Treetender.
turnin 2139
goto 1439 38.84 43.42

step
only NightElf
note Place Buzzbox 411 north of Auberdine and fill it.
collect 1001
goto 1439 41.90 28.60
also 1439 34.39 29.63

step
only NightElf
note Return Buzzbox 411 to Wizbang Cranktoggle.
turnin 1001
goto 1439 41.96 28.62

step
only NightElf
note Take Buzzbox 323 from Wizbang Cranktoggle.
after 1001
accept 1002
goto 1439 41.96 28.62

step
only NightElf
note Place Buzzbox 323 near Cliffspring and fill it.
collect 1002
goto 1439 51.30 24.60

step
only NightElf
note Return Buzzbox 323 to Wizbang Cranktoggle.
turnin 1002
goto 1439 51.29 24.57

step
only NightElf
note Take Buzzbox 525 from Wizbang Cranktoggle.
after 1002
accept 1003
goto 1439 51.29 24.57

step
only NightElf
note Gather cave mushrooms from the cave east of Auberdine.
collect 947
goto 1439 55.00 33.40

step
only NightElf
note Return Cave Mushrooms to Barithras Moonshade.
turnin 947
goto 1439 37.32 43.64

step
only NightElf
note Take Onu from Barithras Moonshade.
opens 12
after 947
accept 948
goto 1439 37.32 43.64

step
only NightElf
note Find Onu at the Grove of the Ancients.
turnin 948
goto 1439 43.55 76.29

step
only NightElf
note Take The Master's Glaive from Onu.
opens 12
after 948
accept 944
goto 1439 43.55 76.29

step
only NightElf
note Scout the Master's Glaive south of the grove.
collect 944
goto 1439 38.60 86.20

step
only NightElf
note Set down the bowl at the Master's Glaive and look into it.
turnin 944
goto 1439 38.60 86.20

step
only NightElf
note The scrying bowl shows a Twilight camp. Take that lead.
opens 12
after 944
accept 949
goto 1439 38.60 86.20

step
only NightElf
note Take the Twilight Tome from the camp at the Master's Glaive.
collect 949
goto 1439 38.50 86.10

step
only NightElf
note Return Twilight Camp to Onu.
turnin 949
goto 1439 38.54 86.05

step
only NightElf
note Take the last lead from the Twilight Tome in the camp.
opens 12
after 949
accept 950
goto 1439 38.54 86.05

step
only NightElf
note Speak with Onu to finish Return to Onu.
turnin 950
goto 1439 43.55 76.29

step
only NightElf
note Find Prospector Remtravel in southern Darkshore.
turnin 729
goto 1439 35.70 83.70

step
only NightElf
note Take The Absent Minded Prospector from Prospector Remtravel.
opens 15
after 729
accept 731
goto 1439 35.70 83.70

step
only NightElf
note Escort Prospector Remtravel through the southern dig.
tip Stay close. Let him pull, then take the enemies off him before he drops.
confirm
goto 1439 35.70 83.70

step
only NightElf
note Return The Absent Minded Prospector to Archaeologist Hollee.
turnin 731
goto 1439 37.44 41.84

step
only NightElf
note Accept A Lost Master from Terenthis after the furbolg reports.
after 985
accept 986
goto 1439 39.37 43.48

step
only NightElf
note Collect fine moonstalker pelts in southern Darkshore for Terenthis.
collect 986
goto 1439 38.40 80.20

step
only NightElf
note Return A Lost Master to Terenthis.
turnin 986
goto 1439 39.37 43.48

step
only NightElf
note Take the next A Lost Master from Terenthis. He hands you the Enchanted Moonstalker Cloak.
after 986
accept 993
goto 1439 39.37 43.48

step
only NightElf
note Wave to Grimclaw on the southern road, then deliver the cloak to Volcor in the cave south of Blackwood Den.
turnin 993
goto 1439 45.00 85.30

step
only NightElf
note Take Escape Through Stealth if you can use the cloak and sneak Volcor out. Skip if you would rather fight him to the road.
after 993
accept 995
goto 1439 45.00 85.30

step
only NightElf
note Sneak Volcor out of the furbolg cave. Skip if Escape Through Stealth is not open.
confirm
goto 1439 45.00 85.30

step
only NightElf
note Report the stealth escape to Terenthis in Auberdine.
turnin 995
goto 1439 39.37 43.48

step
only NightElf
note Take Escape Through Force if stealth is not the plan. Skip if Escape Through Stealth already finished.
after 993
accept 994
goto 1439 45.00 85.30

step
only NightElf
note Fight Volcor down to the southern road. Skip if Escape Through Force is not open.
confirm
goto 1439 45.00 85.30

step
only NightElf
note Report the force escape to Terenthis.
turnin 994
goto 1439 39.37 43.48

step
only NightElf
note Take Trek to Ashenvale from Sentinel Selarin if she offers it after Volcor. Skip if she is not there.
opens 15
accept 990
goto 1439 39.30 43.50

step
only NightElf
note Kill Murkdeep at the southern murloc camp when you are ready for the bounty.
tip This is a tougher shoreline fight. Bring help if the camp overwhelms you.
kill 4740
goto 1439 36.50 76.50

step
only NightElf
note Claim the Murkdeep bounty from Sentinel Glynda Nal'Shea.
turnin 4740
goto 1439 37.70 43.39

step
only NightElf
note Recover the ship logs from the wrecks north of Auberdine.
collect 982
goto 1439 38.30 28.80

step
only NightElf
note Return Deep Ocean, Vast Sea to Gorbold Steelhand.
turnin 982
goto 1439 38.11 41.16

step
only NightElf
note Find Balthule Shadowstrike near the Tower of Althalaxx.
turnin 965
goto 1439 54.97 24.89

step
only NightElf
note Take The Tower of Althalaxx from Balthule Shadowstrike.
opens 13
after 965
accept 966
goto 1439 54.97 24.89

step
only NightElf
note Collect worn scrolls from the dark strand satyrs for Balthule.
collect 966
goto 1439 55.40 26.80

step
only NightElf
note Return The Tower of Althalaxx to Balthule Shadowstrike.
turnin 966
goto 1439 54.97 24.89

step
only NightElf
note Take The Tower of Althalaxx's Ashenvale delivery from Balthule Shadowstrike.
opens 13
after 966
accept 967
goto 1439 54.97 24.89

step
only NightElf
note Place Buzzbox 525 on the southern cliffs and fill it.
collect 1003
goto 1439 41.40 80.60

step
only NightElf
note Return Buzzbox 525 to Wizbang Cranktoggle.
turnin 1003
goto 1439 41.39 80.56

step
only NightElf
note Speak with Gelkak Gyromast on the northern shore.
opens 14
accept 2098
goto 1439 56.70 13.50

step
only NightElf
note Recover Gyromast's three ship parts along the northern coast.
collect 2098
goto 1439 55.20 18.40 Bottom of Gelkak's Key, Middle of Gelkak's Key
also 1439 61.62 12.25 Bottom of Gelkak's Key, Top of Gelkak's Key

step
only NightElf
note Return Gyromast's Retrieval to Gelkak Gyromast.
turnin 2098
goto 1439 56.70 13.50

step
only NightElf
note Accept Researching the Corruption from Gershala Nightwhisper when you are ready for Blackfathom.
tip This dungeon work waits until about level 18. The Deeps sit in Ashenvale.
group
opens 18
accept 1275
goto 1439 38.30 43.00

step
only NightElf
note Accept Holy Diver from Gwennyth Bly'Leggonde after the beach reports are done.
optional
opens 15
accept 87760
goto 1439 36.62 45.59

step
only NightElf
note Hunt the Stormscale beastmistress off the northern naga shore.
collect 87760
goto 1439 50.21 15.68

step
only NightElf
note Return Holy Diver to Gwennyth Bly'Leggonde.
turnin 87760
goto 1439 36.62 45.59

step
only NightElf
note Return to Nessa Shadowsong in Rut'theran with Laird's reply if you still carry it.
turnin 6343
goto 1438 56.30 92.40

step
only NightElf
note Darkshore is done for now.
tip Ashenvale is the next Night Elf map. Take the south road out of Auberdine. Balthule's last Althalaxx step waits at Maestra's Post.
confirm
]],
})
