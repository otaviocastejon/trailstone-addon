-- Original Night Elf Teldrassil guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1438 Teldrassil, 1457 Darnassus.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "teldrassil-nightelf",
	title = "Teldrassil (Night Elf)",
	minLevel = 5,
	maxLevel = 12,
	only = "NightElf",
	next = "darkshore-nightelf",
	text = [[
# Original Trailstone route for a Night Elf leaving Shadowglen.
guide Teldrassil (Night Elf)
level 5 12
only NightElf
next darkshore-nightelf

step
only NightElf
note Meet Lyreena Duskblade at the campfire northeast of Dolanaar.
turnin 96630
goto 1438 57.58 56.64

step
only NightElf
note Take The Great Outdoors from Lyreena Duskblade.
accept 96606
goto 1438 57.58 56.64

step
only NightElf
note Sit by the campfire until the rest bonus shows up.
quest 96606
goto 1438 57.66 56.74

step
only NightElf
note Tell Lyreena you are rested.
turnin 96606
goto 1438 57.58 56.64

step
only NightElf
note Take Camping 101: Cooking from Lyreena. It leads to a cooking teacher.
after 96606
accept 96634
goto 1438 57.58 56.64

step
only NightElf
note Deliver Tenaron's vessel to Corithras Moonrage in Dolanaar.
turnin 928
goto 1438 56.14 61.71

step
only NightElf
note Learn cooking from Zarrin, then speak with Zarrin again.
turnin 96634
goto 1438 57.12 61.30

step
only NightElf
note Hand Dolanaar Delivery to Innkeeper Keldamyr.
turnin 2159
goto 1438 55.62 59.79

step
only NightElf
note Make the Dolanaar inn your home with Innkeeper Keldamyr.
tip Set your hearth here. Teldrassil roads loop back to this inn.
confirm
goto 1438 55.62 59.79

step
only NightElf
note Accept the next Crown of the Earth from Corithras Moonrage.
accept 929
goto 1438 56.14 61.71

step
only NightElf
note Fill the Jade Phial at the Starbreeze moonwell.
collect 929
goto 1438 63.38 58.12

step
only NightElf
note Return the Jade Phial to Corithras Moonrage.
turnin 929
goto 1438 56.14 61.71

step
only NightElf
note Accept Denalan's Earth from Syral Bladeleaf.
accept 997
goto 1438 56.08 57.72

step
only NightElf
note Accept A Troubling Breeze from Athridas Bearmantle.
accept 475
goto 1438 55.70 57.28

step
only NightElf
note Accept The Emerald Dreamcatcher from Tallonkai Swiftroot.
accept 2438
goto 1438 55.57 56.95

step
only NightElf
note Take Soft Saber Pelts from Aldia.
accept 87288
goto 1438 55.51 57.15

step
only NightElf
note Accept The Road to Darnassus from Moon Priestess Amara.
accept 487
goto 1438 54.30 58.30

step
only NightElf
note Seek Gaerolas Talvethren in Starbreeze Village.
turnin 475
goto 1438 66.26 58.52

step
only NightElf
note Accept Gnarlpine Corruption from Gaerolas.
after 475
accept 476
goto 1438 66.26 58.52

step
only NightElf
note Recover Tallonkai's dresser from Starbreeze Village.
collect 2438
goto 1438 68.00 59.70

step
only NightElf
note Return to Athridas Bearmantle with Gaerolas's warning.
turnin 476
goto 1438 55.70 57.28

step
only NightElf
note Bring the Emerald Dreamcatcher back to Tallonkai Swiftroot.
turnin 2438
goto 1438 55.57 56.95

step
only NightElf
note Kill nightsabers, strigid owls, and webwood spiders for Zenn's list.
held
collect 488
goto 1438 49.71 55.30 Nightsaber Fang
also 1438 52.05 56.36 Strigid Owl Feather
also 1438 51.02 53.85 Webwood Spider Silk

step
only NightElf
note Kill Nightsabers west of Dolanaar for 6 soft pelts.
collect 87288
goto 1438 51.50 60.20
also 1438 49.70 52.40

step
only NightElf
note Kill Gnarlpine Ambushers below Amara's road vantage.
kill 487
goto 1438 47.10 54.40

step
only NightElf
note Return the ambusher hunt to Amara.
turnin 487
goto 1438 54.30 58.30

step
only NightElf
note Bring the pelts to Aldia.
turnin 87288
goto 1438 55.51 57.15

step
only NightElf
note Bring the fangs, feathers, and silk to Zenn Foulhoof.
held
turnin 488
goto 1438 60.35 56.16

step
only NightElf
note Pick up 3 Fel Cones under the trees.
held
collect 489
goto 1438 54.28 61.90

step
only NightElf
note Give the Fel Cones to Zenn Foulhoof.
held
turnin 489
goto 1438 60.35 56.16

step
only NightElf
note Take Denalan's Earth to Denalan at Lake Al'Ameth.
turnin 997
goto 1438 60.90 68.49

step
only NightElf
note Accept Timberling Seeds from Denalan.
accept 918
goto 1438 60.90 68.49

step
only NightElf
note Accept Timberling Sprouts from Denalan.
accept 919
goto 1438 60.90 68.49

step
only NightElf
note Collect timberling seeds around Lake Al'Ameth.
collect 918
goto 1438 59.40 67.20

step
only NightElf
note Collect timberling sprouts around Lake Al'Ameth.
collect 919
goto 1438 59.40 67.20

step
only NightElf
note Return Timberling Seeds to Denalan.
turnin 918
goto 1438 60.90 68.49

step
only NightElf
note Return Timberling Sprouts to Denalan.
turnin 919
goto 1438 60.90 68.49

step
only NightElf
note Accept Rellian Greenspyre from Denalan.
after 918
accept 922
goto 1438 60.90 68.49

step
only NightElf
note Accept The Relics of Wakening from Athridas Bearmantle.
after 476
accept 483
goto 1438 55.70 57.28

step
only NightElf
note Recover the four relics from the Ban'ethil barrow den.
collect 483
goto 1438 43.80 59.40

step
only NightElf
note Take The Sleeping Druid from Oben Rageclaw if he offers it.
optional
accept 2541
goto 1438 44.90 61.60

step
only NightElf
note Recover a shaman voodoo charm in the den.
collect 2541
goto 1438 44.90 61.60

step
only NightElf
note Return The Sleeping Druid to Oben Rageclaw.
turnin 2541
goto 1438 44.90 61.60

step
only NightElf
note Kill Rageclaw in the den and use the voodoo charm on the body.
held
kill 2561
goto 1438 45.53 58.58

step
only NightElf
note Return to Oben Rageclaw.
held
turnin 2561
goto 1438 44.94 61.59

step
only NightElf
note Kill Gnarlpine furbolgs for 15 fangs.
held
collect 490
goto 1438 44.63 56.70

step
only NightElf
note Take Escaping Ban'ethil from Sentinel Lynessa Duskblossom.
tip The walk starts at once. Rest first.
accept 99053
goto 1438 44.68 58.91

step
only NightElf
note Lead Lynessa out of the barrow den.
tip Stay close to Lynessa.
quest 99053
goto 1438 43.08 51.65

step
only NightElf
note Return the Relics of Wakening to Athridas Bearmantle.
turnin 483
goto 1438 55.70 57.28

step
only NightElf
note Tell Sentinel Kyra Starsong in Dolanaar that Lynessa is safe.
turnin 99053
goto 1438 56.00 59.52

step
only NightElf
note Take The Lost Runner from Kyra.
accept 99046
unless 99047
goto 1438 56.00 59.52

step
only NightElf
note Accept Crown of the Earth again from Corithras Moonrage.
after 929
accept 933
goto 1438 56.14 61.71

step
only NightElf
note Fill the Tourmaline Phial at the Pools of Arlithrien moonwell.
collect 933
goto 1438 42.52 67.07

step
only NightElf
note Return the Tourmaline Phial to Corithras Moonrage.
turnin 933
goto 1438 56.14 61.71

step
only NightElf
note Accept Ferocitas the Dream Eater from Tallonkai Swiftroot.
after 2438
accept 2459
goto 1438 55.57 56.95

step
only NightElf
note Kill Ferocitas the Dream Eater and recover the necklace and Tallonkai's jewel.
kill 2459
goto 1438 69.37 53.41

step
only NightElf
note Hunt Gnarlpine Mystics if Ferocitas's work still asks for them.
collect 2459
goto 1438 68.60 52.20

step
only NightElf
note Return Ferocitas's work to Tallonkai Swiftroot.
turnin 2459
goto 1438 55.57 56.95

step
only NightElf
note Take Twisted Hatred from Tallonkai Swiftroot.
accept 932
goto 1438 55.57 56.95

step
only NightElf
note Recover Lord Melenas's head from Fel Rock cave north of Dolanaar.
collect 932
via 1438 54.65 52.45 Fel Rock
goto 1438 51.20 50.80

step
only NightElf
note Return Lord Melenas's head to Tallonkai Swiftroot.
turnin 932
goto 1438 55.57 56.95

step
only NightElf
note Take the next Twisted Hatred from Tallonkai Swiftroot.
after 932
accept 98403
goto 1438 55.57 56.95

step
only NightElf
note Kill Befouled Webwoods in The Cleft northwest of Dolanaar.
kill 98403
goto 1438 49.40 46.70

step
only NightElf
note Kill Xethorr the Wicked in the Cleft cave and take the Mature Fel Moss. He is elite. Bring help if the spiders overwhelm you.
collect 98403
goto 1438 51.40 44.20

step
only NightElf
note Return the Cleft work to Tallonkai Swiftroot.
turnin 98403
goto 1438 55.57 56.95

step
only NightElf
note Take the next Crown of the Earth from Corithras Moonrage if he offers the Amethyst Phial.
after 933
accept 7383
goto 1438 56.14 61.71

step
only NightElf
note Speak with Rellian Greenspyre in the Darnassus Cenarion Enclave.
turnin 922
goto 1457 38.19 21.63

step
only NightElf
note Bring the fangs to Sentinel Shayla Nightbreeze on the Darnassus road.
held
turnin 490
goto 1438 40.46 50.73

step
only NightElf
note Speak with Sister Aquinne in Darnassus.
held
turnin 98391
goto 1457 28.94 45.80

step
only NightElf
note Speak with Priestess A'moora in the Temple of the Moon.
held
turnin 2519
goto 1457 36.65 85.93

step
only NightElf
note Accept Tumors from Rellian Greenspyre.
after 922
accept 923
goto 1457 38.19 21.63

step
only NightElf
note Collect mossy tumors from the timberlings near Wellspring Lake.
collect 923
goto 1438 43.90 27.00

step
only NightElf
note Kill Lady Sathrah in the north and take the silvery spinnerets.
held
collect 2518
goto 1438 41.40 25.20

step
only NightElf
note If Blackmoss the Fetid drops the Moss-twined Heart, start that plant work. Skip if the heart did not drop.
accept 927
goto 1438 44.00 29.60

step
only NightElf
note Take The Enchanted Glade from Sentinel Arynia Cloudsbreak.
opens 6
accept 937
goto 1438 38.30 34.50

step
only NightElf
note Collect Bloodfeather Belts from the harpies at Oracle Glade.
collect 937
goto 1438 38.30 34.50

step
only NightElf
note Return The Enchanted Glade to Sentinel Arynia Cloudsbreak.
turnin 937
goto 1438 38.30 34.50

step
only NightElf
note Take Darkness in the Glade from Sentinel Arynia Cloudsbreak.
opens 6
after 937
accept 98392
goto 1438 38.30 34.50

step
only NightElf
note Kill the three harpy leaders Hatescreech, Gaedress, and Arysa west of the glade, and loot their amulets.
collect 98392
goto 1438 35.05 39.29 Hatescreech's Amulet
also 1438 33.18 36.13 Windmistress Gaedress' Amulet
also 1438 34.22 27.94 Witchmother Arysa's Amulet
each

step
only NightElf
note Lead Mist to Sentinel Arynia Cloudsbreak.
held
tip Stay close to Mist.
quest 938
goto 1438 31.54 31.61

step
only NightElf
note Fill the Amethyst Phial at the moonwell in Oracle Glade.
collect 7383
goto 1438 38.44 34.06

step
only NightElf
note Find Sentinel Eralya Leafshadow on the road to the Oracle Glade.
turnin 99046
goto 1438 37.54 36.81

step
only NightElf
note Take Not Dead Yet from Eralya.
accept 99047
goto 1438 37.54 36.81

step
only NightElf
note Tell Arynia that Mist is safe.
held
turnin 938
goto 1438 38.32 34.36

step
only NightElf
note Return the amulets to Sentinel Arynia Cloudsbreak.
turnin 98392
goto 1438 38.30 34.50

step
only NightElf
note Take The Oracle Tree from Sentinel Arynia Cloudsbreak.
opens 6
after 98392
accept 98398
goto 1438 38.30 34.50

step
only NightElf
note Read the bark at the foot of the Oracle Tree.
turnin 98398
goto 1438 36.97 34.04

step
only NightElf
note Take Teldrassil from the Oracle Tree bark.
opens 6
after 98398
accept 940
goto 1438 36.97 34.04

step
only NightElf
note A fronded plant in the northwest grows a shimmering frond. Pick it to start the errand. Skip if the plant is bare.
after 918
accept 931
goto 1438 34.61 28.76

step
only NightElf
note Return the tumors to Rellian Greenspyre in Darnassus.
turnin 923
goto 1457 38.19 21.63

step
only NightElf
note Take Rellian's word back to Denalan.
after 923
accept 2498
goto 1457 38.19 21.63

step
only NightElf
note Deliver the inscribed bark to Fandral Staghelm in Darnassus.
turnin 940
goto 1457 34.80 9.30

step
only NightElf
note Bring the spinnerets to Priestess A'moora in the Temple of the Moon.
held
turnin 2518
goto 1457 36.65 85.93

step
only NightElf
note Place the spinnerets at the fountain inside the temple.
held
quest 2520
goto 1457 39.18 85.59

step
only NightElf
note Speak with Priestess A'moora again.
held
turnin 2520
goto 1457 36.65 85.93

step
only NightElf
note Return the Amethyst Phial to Corithras Moonrage.
turnin 7383
goto 1438 56.14 61.71

step
only NightElf
note Ask Byancie in Dolanaar for help.
turnin 99047
goto 1438 55.29 56.82

step
only NightElf
note Take The Great Tree Provides from Byancie.
after 99047
tip Buy an Empty Vial and a Refreshing Spring Water in Dolanaar before you leave.
accept 99050
goto 1438 55.29 56.82

step
only NightElf
note Take the Filled Vessel from Corithras Moonrage if he offers the last Crown of the Earth.
after 7383
accept 935
goto 1438 56.14 61.71

step
only NightElf
note Accept Ursal the Mauler from Athridas Bearmantle.
after 483
accept 486
goto 1438 55.70 57.28

step
only NightElf
note Kill Ursal the Mauler in the western Gnarlpine hold.
kill 486
goto 1438 38.80 79.40

step
only NightElf
note A strange plant south of Dolanaar carries glowing fruit. Pick it to start the errand. Skip if the plant is bare.
after 918
accept 930
goto 1438 42.61 76.19

step
only NightElf
note Collect the glowing fruit near Wellspring.
collect 930
goto 1438 42.60 75.90

step
only NightElf
note Collect the shimmering frond near Wellspring.
collect 931
goto 1438 42.60 75.90

step
only NightElf
note Return to Athridas Bearmantle after Ursal falls.
turnin 486
goto 1438 55.70 57.28

step
only NightElf
note Return to Denalan at Lake Al'Ameth.
turnin 2498
goto 1438 60.90 68.49

step
only NightElf
note Kill lashers near Lake Al'Ameth for 6 dewy fronds.
collect 99050
goto 1438 57.60 69.50
also 1438 53.00 70.70

step
only NightElf
note Take Oakenscowl from Denalan.
after 2498
accept 2499
goto 1438 60.90 68.49

step
only NightElf
note Kill Oakenscowl in the cave on the lake's southern bank.
collect 2499
goto 1438 53.20 73.60

step
only NightElf
note Return Oakenscowl to Denalan.
turnin 2499
goto 1438 60.90 68.49

step
only NightElf
note Take the Moss-twined Heart to Denalan.
turnin 927
goto 1438 60.90 68.49

step
only NightElf
note Take The Moss-twined Heart follow-up from Denalan.
after 927
optional
opens 9
accept 941
goto 1438 60.90 68.49

step
only NightElf
note Plant the tainted heart in Denalan's Planter.
quest 941
goto 1438 60.90 68.49

step
only NightElf
note Return the planter work to Denalan.
turnin 941
goto 1438 60.90 68.49

step
only NightElf
note Return the glowing fruit to Denalan.
turnin 930
goto 1438 60.90 68.49

step
only NightElf
note Return the shimmering frond to Denalan.
turnin 931
goto 1438 60.90 68.49

step
only NightElf
note Bring the fronds, the vial, and the water to Byancie.
turnin 99050
goto 1438 55.29 56.82

step
only NightElf
note Deliver Corithras's filled vessel to Fandral.
turnin 935
goto 1457 34.80 9.30

step
only NightElf
note Take the Drained Vessel from Fandral Staghelm if he offers the next Crown of the Earth.
after 935
optional
accept 98046
goto 1457 34.80 9.30

step
only NightElf
note Carry the Drained Vessel to Lariia in the Temple of the Moon.
turnin 98046
goto 1457 40.40 88.70

step
only NightElf
note Take the Moonwell Remnants from Lariia if she offers them.
after 98046
optional
accept 98065
goto 1457 40.40 88.70

step
only NightElf
note Deliver the Moonwell Remnants to Tyrande Whisperwind upstairs in the Temple of the Moon.
turnin 98065
goto 1457 39.10 81.60

step
only NightElf
note Take the salve to Sentinel Eralya Leafshadow.
held
turnin 99073
goto 1438 37.54 36.81

step
only NightElf
note Teldrassil is done for now.
tip Darkshore is the next Night Elf map. Take Nessa's bounty in Rut'theran and fly to Auberdine.
confirm
]],
})
