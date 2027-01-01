-- Original Night Elf starter guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Map 1438 is Teldrassil.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "shadowglen-nightelf",
	title = "Shadowglen (Night Elf)",
	minLevel = 1,
	maxLevel = 6,
	only = "NightElf",
	next = "teldrassil-nightelf",
	text = [[
# Original Trailstone route for a new Night Elf in Shadowglen.
guide Shadowglen (Night Elf)
level 1 6
only NightElf
next teldrassil-nightelf

step
only NightElf
note Speak with Conservator Ilthalaine on the Shadowglen path.
accept 456
goto 1438 58.69 44.27

step
only NightElf
note Hunt Young Nightsabers and Young Thistle Boars around the glen.
tip The first Balance of Nature is the saber and boar count.
kill 456
goto 1438 57.20 42.80

step
only NightElf
note Return to Ilthalaine after the first hunt.
turnin 456
goto 1438 58.69 44.27

step
only NightElf
note Accept the second Balance of Nature from Ilthalaine.
after 456
accept 457
goto 1438 58.69 44.27

step
only NightElf Warrior
note Take Ilthalaine's Simple Sigil to Alyissia.
after 456
accept 3116
goto 1438 58.69 44.27

step
only NightElf Warrior
note Speak with Alyissia on the ramp in Aldrassil.
turnin 3116
goto 1438 59.63 38.45

step
only NightElf Hunter
note Take Ilthalaine's Etched Sigil to Ayanna Everstride.
after 456
accept 3117
goto 1438 58.69 44.27

step
only NightElf Hunter
note Speak with Ayanna Everstride inside Aldrassil.
turnin 3117
goto 1438 58.70 40.50

step
only NightElf Rogue
note Take Ilthalaine's Encrypted Sigil to Frahun Shadewhisper.
after 456
accept 3118
goto 1438 58.69 44.27

step
only NightElf Rogue
note Speak with Frahun Shadewhisper in Aldrassil.
turnin 3118
goto 1438 59.64 38.66

step
only NightElf Priest
note Take Ilthalaine's Hallowed Sigil to Shanda.
after 456
accept 3119
goto 1438 58.69 44.27

step
only NightElf Priest
note Speak with Shanda upstairs in Aldrassil.
turnin 3119
goto 1438 59.17 40.44

step
only NightElf Druid
note Take Ilthalaine's Verdant Sigil to Mardant Strongoak.
after 456
accept 3120
goto 1438 58.69 44.27

step
only NightElf Druid
note Speak with Mardant Strongoak in Aldrassil.
turnin 3120
goto 1438 58.63 40.29

step
only NightElf
note Accept The Woodland Protector from Melithar Staghelm.
accept 458
goto 1438 59.93 42.48

step
only NightElf
note Find Tarindrella west of the path and report Melithar's request.
turnin 458
goto 1438 57.83 45.20

step
only NightElf
note Accept Nature's Call from Tarindrella.
after 458
accept 97977
goto 1438 57.83 45.20

step
only NightElf
note Kill grells and grellkin for 8 Fel Moss.
held
collect 459
goto 1438 55.77 41.55

step
only NightElf
note Bring the moss to Tarindrella.
held
turnin 459
goto 1438 57.83 45.21

step
only NightElf
note Hunt the second Balance of Nature: mangy nightsabers and thistle boars.
kill 457
goto 1438 60.40 40.10

step
only NightElf
note Collect Gnarlpine totems from the furbolgs near the western trees.
collect 97977
goto 1438 56.40 40.80

step
only NightElf
note Return the second Balance of Nature to Ilthalaine.
turnin 457
goto 1438 58.69 44.27

step
only NightElf
note Bring the Gnarlpine totems back to Tarindrella.
turnin 97977
goto 1438 57.83 45.20

step
only NightElf
note Accept A Good Friend from Dirania Silvershine.
opens 2
accept 4495
goto 1438 59.49 41.05

step
only NightElf
note Find Iverron by the northern moonwell.
turnin 4495
goto 1438 54.59 32.99

step
only NightElf
note Accept A Friend in Need from Iverron.
opens 2
after 4495
accept 3519
goto 1438 54.59 32.99

step
only NightElf
note Return to Dirania Silvershine with Iverron's plea.
turnin 3519
goto 1438 59.49 41.05

step
only NightElf
note Accept Iverron's Antidote from Dirania.
opens 2
after 3519
accept 3521
goto 1438 59.49 41.05

step
only NightElf
note Accept Webwood Venom from Gilshalan Windwalker.
opens 3
accept 916
goto 1438 57.81 41.65

step
only NightElf
note Gather moonpetal lilies, spider ichor, and Hyacinth mushrooms for Dirania.
collect 3521
goto 1438 57.40 37.80

step
only NightElf
note Hunt Webwood spiders for venom sacs near the cave.
collect 916
goto 1438 56.80 31.40

step
only NightElf
note Kill Githyiss the Vile in the back of the spider cave and loot the fang.
collect 97236
via 1438 56.79 31.41 Shadowthread Cave
goto 1438 56.70 28.90

step
only NightElf
note Bring the antidote reagents to Dirania Silvershine.
turnin 3521
goto 1438 59.49 41.05

step
only NightElf
note Take Dirania's finished antidote to Iverron.
opens 2
after 3521
accept 3522
goto 1438 59.49 41.05

step
only NightElf
note Give Iverron the antidote at the moonwell.
turnin 3522
goto 1438 54.59 32.99

step
only NightElf
note Return Webwood Venom to Gilshalan Windwalker.
turnin 916
goto 1438 57.81 41.65

step
only NightElf
note Deliver the Fang of Githyiss to Gilshalan.
turnin 97236
goto 1438 57.81 41.65

step
only NightElf
note Accept Webwood Egg from Gilshalan.
after 916
accept 917
goto 1438 57.81 41.65

step
only NightElf
note Collect a Webwood egg from the cave behind the venom spiders.
collect 917
via 1438 56.79 31.41 Shadowthread Cave
goto 1438 56.70 26.80

step
only NightElf
note Bring the egg back to Gilshalan Windwalker.
turnin 917
goto 1438 57.81 41.65

step
only NightElf
note Accept Tenaron's Summons from Gilshalan.
after 917
accept 920
goto 1438 57.81 41.65

step
only NightElf
note Climb Aldrassil and speak with Tenaron Stormgrip at the top.
turnin 920
goto 1438 59.06 39.45

step
only NightElf
note Accept Crown of the Earth from Tenaron.
after 920
accept 921
goto 1438 59.06 39.45

step
only NightElf
note Fill the Crystal Phial at the Shadowglen moonwell north of the tree.
collect 921
goto 1438 59.94 33.04

step
only NightElf
note Return the filled phial to Tenaron Stormgrip.
turnin 921
goto 1438 59.06 39.45

step
only NightElf
note Take Tenaron's vessel toward Dolanaar.
after 921
accept 928
goto 1438 59.06 39.45

step
only NightElf
note Read the lost journal beside Tenaron and take The Adventurer.
after 921
opens 4
unless 96606
accept 96630
goto 1438 59.07 39.55

step
only NightElf
note Pick up Dolanaar Delivery from Porthannius on the road out of the glen.
accept 2159
goto 1438 61.16 47.64

step
only NightElf
note Shadowglen is done. Follow the road southwest to Dolanaar.
tip Teldrassil is next. The road southwest out of the glen ends in Dolanaar.
confirm
]],
})
