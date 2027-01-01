-- Original Tauren Mulgore guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1412 Mulgore, 1456 Thunder Bluff, 1413 The Barrens.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "mulgore-tauren",
	title = "Mulgore (Tauren)",
	minLevel = 5,
	maxLevel = 12,
	only = "Tauren",
	next = "barrens-horde",
	text = [[
# Original Trailstone route for a Tauren leaving Camp Narache.
guide Mulgore (Tauren)
level 5 12
only Tauren
next barrens-horde

step
only Tauren
note Meet Kaga Wildhoof at the campfire south of Bloodhoof Village.
turnin 96659
goto 1412 46.13 67.40

step
only Tauren
note Take The Great Outdoors from Kaga Wildhoof.
accept 96605
goto 1412 46.13 67.40

step
only Tauren
note Sit by the campfire until the rest bonus shows up.
quest 96605
goto 1412 46.21 67.31

step
only Tauren
note Tell Kaga you are rested.
turnin 96605
goto 1412 46.13 67.40

step
only Tauren
note Take Camping 101: Cooking from Kaga. It leads to a cooking teacher.
after 96605
accept 96661
goto 1412 46.13 67.40

step
only Tauren
note Deliver Hawkwind's totem to Baine Bloodhoof in Bloodhoof Village.
turnin 763
goto 1412 46.67 63.38

step
only Tauren
note Hand Antur Fallow's furs to Innkeeper Kauth.
turnin 1656
goto 1412 45.90 64.20

step
only Tauren
note Make the Bloodhoof inn your home with Innkeeper Kauth.
tip Set your hearth here. Mulgore is open country and the inn is the hub.
confirm
goto 1412 45.90 64.20

step
only Tauren
note Accept Rite of Vision from Baine Bloodhoof.
accept 767
goto 1412 46.67 63.38

step
only Tauren
note Speak with Zarlman Two-Moons in Bloodhoof Village.
turnin 767
goto 1412 46.88 61.19

step
only Tauren
note Accept the next Rite of Vision from Zarlman Two-Moons.
after 767
accept 771
goto 1412 46.88 61.19

step
only Tauren
note Learn cooking from Pyall Silentstride, then speak with Pyall again.
turnin 96661
goto 1412 44.92 61.67

step
only Tauren
note Accept Poison Water from Mull Thunderhorn.
accept 748
goto 1412 47.52 63.58

step
only Tauren
note Take Sparring Match from Krang Stonehoof.
accept 99108
goto 1412 48.35 63.74

step
only Tauren
note Win 3 duels against the Novice Warriors beside Krang.
kill 99108
goto 1412 48.54 63.99

step
only Tauren
note Tell Krang you won.
turnin 99108
goto 1412 48.35 63.74

step
only Tauren
note Accept Sharing the Land from Baine Bloodhoof.
accept 745
goto 1412 46.67 63.38

step
only Tauren
note Accept Mazzranache from Maur Raincaller if he offers the bite remedy.
accept 766
goto 1412 46.30 60.80

step
only Tauren
note Take Kyle's Gone Missing! from Ahab Wheathoof.
accept 99411
goto 1412 47.28 57.63

step
only Tauren
note Collect Well Stones near the village wells and Ambercorn under the trees.
collect 771
goto 1412 53.40 64.80 Well Stone, Ambercorn
also 1412 46.87 70.10 Well Stone, Ambercorn
also 1412 56.41 58.49 Ambercorn

step
only Tauren
note Hunt Palemane gnolls around Palemane Rock.
kill 745
goto 1412 34.80 62.40

step
only Tauren
note Take The Longwalkers from Perith Stormhoof in Palemane Rock.
tip The walk starts at once. Clear the cave and rest first.
accept 98430
goto 1412 33.12 65.92

step
only Tauren
note Lead Perith out of Palemane Rock.
tip Stay close to Perith.
quest 98430
goto 1412 37.19 64.62

step
only Tauren
note Collect prairie wolf paws and plainstrider talons for Mull's first totem.
collect 748
goto 1412 45.80 66.20

step
only Tauren
note Kill Chakuyak near Palemane Rock and take the pelt.
held
collect 96130
goto 1412 39.46 66.18

step
only Tauren
note Collect the heart, femur, scale, and gizzard Maur needs for the Mazzranache remedy.
collect 766
goto 1412 47.20 58.80 Swoop Gizzard, Flatland Cougar Femur, Plainstrider Scale, Prairie Wolf Heart
also 1412 42.75 56.47 Swoop Gizzard, Flatland Cougar Femur, Plainstrider Scale, Prairie Wolf Heart
also 1412 38.37 65.41 Swoop Gizzard, Plainstrider Scale, Prairie Wolf Heart

step
only Tauren
note Get Tender Strider Meat from plainstriders, then use it beside Kyle, who runs around the village.
kill 99411
goto 1412 46.28 62.34

step
only Tauren
note Return the vision reagents to Zarlman Two-Moons.
turnin 771
goto 1412 46.88 61.19

step
only Tauren
note Tell Ahab that Kyle is fed.
turnin 99411
goto 1412 47.28 57.63

step
only Tauren
note Return Sharing the Land to Baine Bloodhoof.
turnin 745
goto 1412 46.67 63.38

step
only Tauren
note Return Poison Water to Mull Thunderhorn.
turnin 748
goto 1412 47.52 63.58

step
only Tauren
note Return the remedy parts to Maur Raincaller.
turnin 766
goto 1412 46.30 60.80

step
only Tauren
note Bring the pelt to Yaw Sharpmane.
held
turnin 96130
goto 1412 46.93 59.65

step
only Tauren
note Accept Winterhoof Cleansing from Mull Thunderhorn.
after 748
accept 754
goto 1412 47.52 63.58

step
only Tauren
note Use the Winterhoof Cleansing Totem at the Winterhoof well.
collect 754
goto 1412 51.82 68.49

step
only Tauren
note Return Winterhoof Cleansing to Mull Thunderhorn.
turnin 754
goto 1412 47.52 63.58

step
only Tauren
note Accept Thunderhorn Totem from Mull Thunderhorn.
after 754
accept 756
goto 1412 47.52 63.58

step
only Tauren
note Accept the next Rite of Vision from Zarlman Two-Moons.
after 771
accept 772
goto 1412 46.88 61.19

step
only Tauren
note Drink the Water of the Seers beside the tribal fire and follow the vision.
turnin 772
goto 1412 34.31 43.29

step
only Tauren
note Take Rite of Wisdom from Seer Wiserunner.
after 772
accept 773
goto 1412 34.31 43.29

step
only Tauren
note Kill the dwarves at the dig for 5 prospector's picks and break them at the forge.
held
collect 746
goto 1412 33.10 54.80

step
only Tauren
note Accept Dangers of the Windfury from Ruul Eagletalon.
accept 743
goto 1412 46.54 64.94

step
only Tauren
note Take Longwalker Malah from Brave Wildrunner.
accept 99079
goto 1412 46.68 63.83

step
only Tauren
note Collect stalker claws and flatland cougar claws for Mull's totem.
collect 756
goto 1412 50.20 66.80 Cougar Claws, Stalker Claws
also 1412 55.98 57.11 Cougar Claws, Stalker Claws

step
only Tauren
note Kill swoops north of the village for 8 quills.
held
collect 761
goto 1412 50.22 46.84

step
only Tauren
note Return Thunderhorn Totem to Mull Thunderhorn.
turnin 756
goto 1412 47.52 63.58

step
only Tauren
note Bring the quills to Harken Windtotem.
held
turnin 761
goto 1412 47.67 62.68

step
only Tauren
note Accept Thunderhorn Cleansing from Mull Thunderhorn.
after 756
accept 758
goto 1412 47.52 63.58

step
only Tauren
note Cleanse the Thunderhorn well with the new totem.
collect 758
goto 1412 44.18 51.19

step
only Tauren
note Return Thunderhorn Cleansing to Mull Thunderhorn.
turnin 758
goto 1412 47.52 63.58

step
only Tauren
note Kill Prairie Wolf Alphas for 8 teeth.
held
collect 759
goto 1412 60.97 64.08

step
only Tauren
note Find Malah Longwind east of the village.
turnin 99079
goto 1412 57.62 63.18

step
only Tauren
note Take Grim Tidings from Malah Longwind.
after 99079
accept 99081
goto 1412 57.62 63.18

step
only Tauren
note Hunt Windfury harpies on Windfury Ridge.
collect 743
goto 1412 62.40 68.80

step
only Tauren
note Return Dangers of the Windfury to Ruul Eagletalon.
turnin 743
goto 1412 46.54 64.94

step
only Tauren
note Bring Malah's report to Brave Wildrunner.
turnin 99081
goto 1412 46.68 63.83

step
only Tauren
note Take Our Ancient Enemy from Brave Wildrunner.
after 99081
accept 99101
goto 1412 46.68 63.83

step
only Tauren
note Take the report to Baine Bloodhoof.
turnin 99101
goto 1412 46.67 63.38

step
only Tauren
note Give the broken tools to Baine Bloodhoof.
held
turnin 746
goto 1412 46.67 63.38

step
only Tauren
note Bring the wolf teeth to Mull Thunderhorn.
held
turnin 759
goto 1412 47.52 63.58

step
only Tauren
note Use the cleansing totem at the Wildmane well in the north.
held
quest 760
goto 1412 42.70 24.98

step
only Tauren
note Tell Mull Thunderhorn the well is clean.
held
turnin 760
goto 1412 47.52 63.58

step
only Tauren
note Take Drive Them Out from Baine Bloodhoof.
after 99101
accept 99080
goto 1412 46.67 63.38

step
only Tauren
note Speak with Morin Cloudstalker on the road east of Bloodhoof.
accept 749
goto 1412 54.76 64.27

step
only Tauren
note Search the sealed supply crate at the ravaged caravan.
turnin 749
goto 1412 51.87 53.37

step
only Tauren
note Take the caravan supplies back from the crate.
after 749
accept 751
goto 1412 51.87 53.37

step
only Tauren
note Return The Ravaged Caravan to Morin Cloudstalker.
turnin 751
goto 1412 54.76 64.27

step
only Tauren
note Accept The Venture Co. from Morin Cloudstalker.
after 751
accept 764
goto 1412 54.76 64.27

step
only Tauren
note Accept Supervisor Fizsprocket from Morin Cloudstalker.
after 751
accept 765
goto 1412 54.76 64.27

step
only Tauren
note Kill the Galak centaurs near the east edge, and Herak the Pillager.
kill 99080
goto 1412 62.92 60.80 Galak Centaur, Galak Outrunner
also 1412 59.64 60.72 Herak's Head

step
only Tauren
note Kill Venture Co. workers and supervisors at the mine.
kill 764
goto 1412 61.20 47.20

step
only Tauren
note Kill Supervisor Fizsprocket and loot his clipboard.
collect 765
goto 1412 61.02 49.22

step
only Tauren
note Use the Mulgore Expansion Plans in your bags to start Fizsprocket's Notes.
drop 281031
accept 98424

step
only Tauren
note Pick up the other three pages inside the mine.
collect 98424
goto 1412 61.67 47.31 Barrens Operations Best Practices
also 1412 58.63 47.31 Shredder Operation Instructions
also 1412 59.02 46.41 One "Gerenzo", of Stonetalon
each

step
only Tauren
note Return The Venture Co. to Morin Cloudstalker.
turnin 764
goto 1412 54.76 64.27

step
only Tauren
note Return Supervisor Fizsprocket to Morin Cloudstalker.
turnin 765
goto 1412 54.76 64.27

step
only Tauren
note Hand all of Fizsprocket's pages to Morin Cloudstalker.
turnin 98424
goto 1412 54.76 64.27

step
only Tauren
note Bring the key to Morin Cloudstalker.
held
turnin 98427
goto 1412 54.76 64.27

step
only Tauren
note Bring Herak's head to Baine Bloodhoof.
turnin 99080
goto 1412 46.67 63.38

step
only Tauren
note Take The High Chieftain from Baine Bloodhoof.
after 99080
accept 99082
goto 1412 46.67 63.38

step
only Tauren
note Speak with the Ancestral Spirit at Red Rocks.
turnin 773
goto 1412 58.30 30.60

step
only Tauren
note Take Journey into Thunder Bluff from the Ancestral Spirit.
after 773
accept 775
goto 1412 58.31 30.70

step
only Tauren
note Take A Sacred Burial from Lorekeeper Raintotem.
opens 7
accept 833
goto 1412 57.00 34.50

step
only Tauren
note Clear the Bristleback Interlopers from Red Rocks.
kill 833
goto 1412 57.00 34.50

step
only Tauren
note Return A Sacred Burial to Lorekeeper Raintotem.
turnin 833
goto 1412 57.00 34.50

step
only Tauren
note Report to Cairne Bloodhoof atop Thunder Bluff's highest mesa.
turnin 775
goto 1456 60.00 51.70

step
only Tauren
note Bring Baine's news to Cairne Bloodhoof.
turnin 99082
goto 1456 60.30 51.68

step
only Tauren
note Tell Cairne that Perith is safe.
turnin 98430
goto 1456 60.30 51.68

step
only Tauren
note Take Mull's report to Arch Druid Hamuul Runetotem on Elder Rise.
held
turnin 98435
goto 1456 78.62 28.56

step
only Tauren
note Take Rite of Strength from Cairne Bloodhoof.
after 775
accept 776
goto 1456 60.00 51.70

step
only Tauren
note Hunt Arra'chea on Mulgore's plains and take his horn.
collect 776
goto 1412 50.20 27.70

step
only Tauren
note Kill Windfury harpies in the northwest for 6 azure and 6 bronze feathers.
held
collect 744
goto 1412 31.36 32.17 Azure Feather
also 1412 34.08 32.85 Bronze Feather

step
only Tauren
note Return Arra'chea's horn to Cairne Bloodhoof.
turnin 776
goto 1456 60.00 51.70

step
only Tauren
note Bring the feathers to Eyahn Eagletalon.
held
turnin 744
goto 1456 37.75 59.57

step
only Tauren
note If Skorn offers The Hunter's Way, take it.
optional
opens 10
accept 861
goto 1412 46.00 63.30

step
only Tauren
note Collect Flatland Prowler claws for The Hunter's Way.
collect 861
goto 1412 49.78 36.87

step
only Tauren
note Take the claws to Melor Stonehoof on Hunter Rise.
turnin 861
goto 1456 61.40 80.60

step
only Tauren
note If a Demon Scarred Cloak drops, take it to Skorn Whitecloud in Bloodhoof. Skip if the cloak did not drop.
opens 6
accept 770
goto 1412 46.00 63.30

step
only Tauren
note Return the Demon Scarred Cloak to Skorn Whitecloud.
turnin 770
goto 1412 46.00 63.30

step
only Tauren
note Accept Journey to the Crossroads from Kirge Sternhorn if you have reached Camp Taurajo.
opens 9
accept 854
goto 1413 44.90 58.60

step
only Tauren
note Mulgore is done for now.
tip The Barrens are next. Take the east road out of Mulgore to Camp Taurajo, then the road north to the Crossroads. Thork receives the Tauren referral there.
confirm
]],
})
