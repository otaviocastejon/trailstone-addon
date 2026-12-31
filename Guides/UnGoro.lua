-- Original Un'Goro guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1449 Un'Goro Crater, 1446 Tanaris, 1413 The Barrens, 1457 Darnassus, 1454 Orgrimmar.
-- Linken's quests and the work that leads on to Winterspring, Feralas, and the Sunken Temple are in LinkenStory.lua.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "ungoro",
	title = "Un'Goro Crater",
	minLevel = 48,
	maxLevel = 55,
	next = "felwood-alliance",
	nextHorde = "felwood-horde",
	text = [[
# Original Trailstone route for Un'Goro Crater.
guide Un'Goro Crater
level 48 55
fits 50
next felwood-alliance
nextHorde felwood-horde

step
note Take Super Sticky from Tran'rek in Gadgetzan.
accept 4504
goto 1446 51.60 26.80

step
only Alliance
note Take Bungle in the Jungle from Alchemist Pestlezugg in Gadgetzan.
opens 50
after 4493
accept 4496
keep 11018 5 quiet
goto 1446 50.90 27.00

step
only Horde
note Take Bungle in the Jungle from Alchemist Pestlezugg in Gadgetzan.
opens 50
after 4494
accept 4496
keep 11018 5 quiet
goto 1446 50.90 27.00

step
note Take The Dunemaul Compound from Andi Lynn in Gadgetzan.
accept 5863
goto 1446 52.82 27.40

step
note Kill ten Dunemaul Brutes, ten Dunemaul Enforcers, and Gor'marok the Ravager on the way to the crater.
tip The compound is southwest of Gadgetzan. Gor'marok stands at its southern end.
kill 5863
goto 1446 40.00 54.50 Dunemaul Brute, Dunemaul Enforcer
also 1446 41.50 57.81 Gor'marok

step
note Ride west out of Tanaris into Un'Goro and take The Apes of Un'Goro from Torwa Pathfinder.
accept 4289
goto 1449 71.60 76.00

step
note Take The Fare of Lar'korwi from Torwa Pathfinder.
accept 4290
goto 1449 71.60 76.00

step
note Take Uncanny Crystal from Torwa Pathfinder.
opens 50
accept 87492
goto 1449 71.60 76.00

step
only Druid
note Take Bloodpetal Poison from Torwa Pathfinder.
opens 50
accept 9052
goto 1449 71.60 76.00

step
note Pick up the Damaged Blue Crystal west of Torwa.
collect 87492
goto 1449 66.30 75.20

step
note Find the fresh threshadon carcass north of Torwa and cut a piece from it.
collect 4290
goto 1449 68.70 56.70

step
note Return the piece of carcass to Torwa Pathfinder.
turnin 4290
goto 1449 71.60 76.00

step
note Take The Scent of Lar'korwi from Torwa Pathfinder.
after 4290
accept 4291
goto 1449 71.60 76.00

step
note Return the damaged crystal to Torwa Pathfinder.
turnin 87492
goto 1449 71.60 76.00

step
note Kill Lar'korwi's mates beside their eggs and take two pheromone glands.
collect 4291
goto 1449 62.00 76.00
also 1449 67.00 62.70

step
note Return the glands to Torwa Pathfinder.
turnin 4291
goto 1449 71.60 76.00

step
note Take The Bait for Lar'korwi from Torwa Pathfinder. Keep the bait in your bags for now.
after 4291
accept 4292
goto 1449 71.60 76.00

step
note Find the wrecked raft in the pond northwest of Torwa and read it.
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
note Ride to Marshal's Refuge on the north rim and learn its flight path from Gryfe.
tip There is no inn here. The refuge vendors repair.
path
goto 1449 45.20 5.80

step
note Take Expedition Salvation from Williden Marshal.
accept 3881
goto 1449 44.00 7.10

step
note Take Alien Ecology from Hol'anyee Marshal.
accept 3883
goto 1449 43.90 7.20

step
note Take Roll the Bones from Spark Nilminer.
opens 49
accept 3882
goto 1449 43.50 7.40

step
note Take Lost! from Spraggle Frock.
opens 50
accept 4492
goto 1449 43.60 8.50

step
note Read the Beware of Pterrordax notice beside Spraggle Frock and take its hunt.
opens 49
accept 4501
goto 1449 43.50 8.40

step
only Alliance
note Take Muigin and Larion from Muigin on the west side of the refuge.
accept 4141
goto 1449 42.90 9.60

step
note Take Shizzle's Flyer from Shizzle.
opens 49
accept 4503
goto 1449 44.20 11.60

step
note Take the things from the pack to Linken at Marshal's Refuge.
tip The rest of his quests are a route of their own, Linken's Story: a long trip through four other maps. From level 50 on you can pick it in the routes list.
turnin 3845
goto 1449 44.70 8.10

step
only Horde
note Take Larion and Muigin from Larion on the east side of the refuge.
accept 4145
goto 1449 45.50 8.70

step
note Take Crystals of Power from J.D. Collie in the refuge cave.
accept 4284
goto 1449 41.90 2.70

step
note Take Chasing A-Me 01 from Karna Remtravel.
tip Have a Mithril Casing in your bags before you go to Fungal Rock. Engineers make it.
accept 4243
goto 1449 46.40 13.40

step
only Druid
note Loot Bloodpetal Sprouts on the ground until you have eight Bloodcaps.
collect 9052
goto 1449 62.90 21.40 Bloodcap

step
note Kill tar beasts and tar creepers until you have the Super Sticky Tar for Tran'rek.
collect 4504
goto 1449 61.40 24.90
also 1449 60.60 32.10
also 1449 47.40 33.10

step
only Alliance
note Kill Bloodpetal plants until you have fifteen Bloodpetals for Muigin.
collect 4141
goto 1449 67.50 30.20
also 1449 59.50 37.80
also 1449 56.30 17.20

step
only Horde
note Kill five Bloodpetal Lashers and five Bloodpetal Threshers.
kill 4145
goto 1449 67.50 30.20 Bloodpetal Lasher, Bloodpetal Thresher

step
note Take the Crate of Foodstuffs from the abandoned camp in the northeast.
collect 3881
goto 1449 68.50 36.50 Crate of Foodstuffs

step
note Pick up seven power crystals of each color: red, yellow, green, and blue.
collect 4284
goto 1449 67.80 24.30
also 1449 76.50 39.70
also 1449 56.90 11.30
also 1449 74.60 61.50

step
note Kill gorillas, stompers, and thunderers around Fungal Rock and take their pelts.
collect 4289
goto 1449 66.10 16.10

step
note Find A-Me 01 in Fungal Rock and speak with her.
turnin 4243
goto 1449 67.70 16.80

step
note Take the repair, also called Chasing A-Me 01, from A-Me 01.
after 4243
accept 4244
keep 10561 1
goto 1449 67.70 16.80

step
note Bring a Mithril Casing to A-Me 01. Engineers make it.
collect 4244
goto 1449 67.70 16.80

step
note Give the Mithril Casing to A-Me 01.
turnin 4244
goto 1449 67.70 16.80

step
note Offer to walk A-Me 01 home, and be ready to leave at once.
after 4244
accept 4245
goto 1449 67.70 16.80

step
note Stay with A-Me 01 and protect her until she reaches Karna Remtravel.
quest 4245
goto 1449 46.40 13.40

step
note Tell Karna Remtravel that A-Me 01 is home.
turnin 4245
goto 1449 46.40 13.40

step
note Return the crystals to J.D. Collie.
turnin 4284
goto 1449 41.90 2.70

step
note Take The Northern Pylon from J.D. Collie.
after 4284
accept 4285
goto 1449 41.90 2.70

step
note Take The Eastern Pylon from J.D. Collie.
after 4284
accept 4287
goto 1449 41.90 2.70

step
note Take The Western Pylon from J.D. Collie.
after 4284
accept 4288
goto 1449 41.90 2.70

step
note Examine the Northern Crystal Pylon on the north rim.
quest 4285
goto 1449 56.50 12.50

step
note Examine the Eastern Crystal Pylon at the east wall of the crater.
quest 4287
goto 1449 77.20 50.00

step
note Lay Torwa's bait on the flat rock beside the pylon, kill Lar'korwi when he comes, and take his head.
collect 4292
goto 1449 79.90 49.90

step
note Return Lar'korwi's head to Torwa Pathfinder.
turnin 4292
goto 1449 71.60 76.00

step
note Return the pelts to Torwa Pathfinder.
turnin 4289
goto 1449 71.60 76.00

step
note Take The Mighty U'cha from Torwa Pathfinder.
opens 50
after 4289
accept 4301
goto 1449 71.60 76.00

step
note Use the Crystal Infused Scale in your bags to start Microcrystal Contamination.
drop 280459
accept 87494

step
note Take the Crystal Infused Scale to Torwa Pathfinder.
turnin 87494
goto 1449 71.60 76.00

step
only Druid
note Kill Gorishi wasps in the southern hive until you have eight Gorishi Stings.
collect 9052
via 1449 49.95 81.70 The southern hive
goto 1449 50.20 76.90 Gorishi Sting

step
note Kill Gorishi workers and reavers in the hive for a scent gland, and loot dirt piles on the crater floor for the soil.
collect 4496
goto 1449 48.40 79.90 Un'Goro Soil, Gorishi Scent Gland
also 1449 32.00 67.00 Un'Goro Soil
also 1449 46.40 53.40 Un'Goro Soil
also 1449 53.70 45.50 Un'Goro Soil

step
note Use Hol'anyee's scraping vial at the larva hatchery in the southern hive.
quest 3883
via 1449 49.95 81.70 The southern hive
goto 1449 48.70 85.30

step
only Horde
note Kill five Bloodpetal Flayers and five Bloodpetal Trappers.
kill 4145
goto 1449 50.10 65.30 Bloodpetal Flayer
also 1449 34.00 73.40 Bloodpetal Trapper
also 1449 35.90 38.80 Bloodpetal Trapper

step
note Take the Research Equipment from the abandoned camp in the southwest.
collect 3881
goto 1449 38.50 66.10 Research Equipment

step
note Pick up dinosaur bones from the ground, or kill diemetradons and stegodons for them.
collect 3882
goto 1449 32.10 74.00

step
note Kill diemetradons for their webbed scales.
collect 4503
goto 1449 38.60 70.50 Webbed Diemetradon Scale

step
note Use A Mangled Journal in your bags to start Williden's Journal.
drop 11116
accept 3884

step
note Examine the Western Crystal Pylon at the west wall of the crater.
quest 4288
goto 1449 23.90 59.20

step
note Kill Frenzied Pterrordaxes along the west wall.
kill 4501
goto 1449 28.30 41.40 Frenzied Pterrordax

step
note Kill pterrordaxes along the west wall for their webbed scales.
collect 4503
goto 1449 28.30 41.40 Webbed Pterrordax Scale

step
note Take Finding the Source from Krakle at the edge of Golakka Hot Springs.
opens 51
accept 974
goto 1449 30.90 50.40

step
note Climb Fire Plume Ridge and use Krakle's thermometer at the hot spot.
quest 974
goto 1449 49.70 45.60

step
note Kill fire elementals on Fire Plume Ridge for Liv Rizzlefix's Un'Goro Ash.
collect 4502
goto 1449 51.60 47.40

step
note Find Ringo at Fire Plume Ridge and speak with him.
turnin 4492
goto 1449 51.90 49.90

step
note Take A Little Help From My Friends from Ringo, and be ready to leave at once.
opens 50
after 4492
accept 4491
goto 1449 51.90 49.90

step
note Walk Ringo to Spraggle Frock at Marshal's Refuge. Use Spraggle's canteen on him when he faints.
quest 4491
goto 1449 43.60 8.50

step
note Tell Spraggle Frock that Ringo is safe.
turnin 4491
goto 1449 43.60 8.50

step
note Return the hive wall sample to Hol'anyee Marshal.
turnin 3883
goto 1449 43.90 7.20

step
note Return the supplies to Williden Marshal.
turnin 3881
goto 1449 44.00 7.10

step
note Give the mangled journal to Williden Marshal.
turnin 3884
goto 1449 44.00 7.10

step
note Return the bones to Spark Nilminer.
turnin 3882
goto 1449 43.50 7.40

step
note Return the webbed scales to Shizzle.
turnin 4503
goto 1449 44.20 11.60

step
only Alliance
note Return the Bloodpetals to Muigin.
turnin 4141
goto 1449 42.90 9.60

step
only Horde
note Tell Larion that the Bloodpetals are thinned out.
turnin 4145
goto 1449 45.50 8.70

step
note Tell J.D. Collie about all three pylons.
turnin 4285
turnin 4287
turnin 4288
goto 1449 41.90 2.70

step
note Take Making Sense of It from J.D. Collie.
after 4285 4287 4288
accept 4321
goto 1449 41.90 2.70

step
note Speak with J.D. Collie again to finish Making Sense of It.
turnin 4321
goto 1449 41.90 2.70

step
note Fly to Gadgetzan and give the scent gland and the soil to Alchemist Pestlezugg.
turnin 4496
goto 1446 50.90 27.00

step
note Tell Andi Lynn that the compound is broken.
turnin 5863
goto 1446 52.82 27.40

step
note Take Pawn Captures Queen from Alchemist Pestlezugg.
opens 50
after 4496
accept 4507
goto 1446 50.90 27.00

step
note Kill pterrordaxes on the north rim, east of Marshal's Refuge.
kill 4501
goto 1449 55.50 10.40 Pterrordax

step
note Kill U'cha in the ape cave and take his pelt.
collect 4301
via 1449 63.95 16.40 Ape cave
goto 1449 68.30 12.20

step
note Return U'cha's pelt to Torwa Pathfinder.
turnin 4301
goto 1449 71.60 76.00

step
only Druid
note Return the bloodcaps and stings to Torwa Pathfinder.
turnin 9052
goto 1449 71.60 76.00

step
only Druid
note Take Toxic Test from Torwa Pathfinder.
opens 50
after 9052
accept 9051
goto 1449 71.60 76.00

step
only Druid
note Use Torwa's poisoned barb on a devilsaur.
quest 9051
goto 1449 57.30 61.80

step
only Druid
note Tell Torwa Pathfinder what the poison did.
turnin 9051
goto 1449 71.60 76.00

step
note Use the Gorishi queen lure at the silithid crystal in the southern hive, kill the queen, and take her brain.
collect 4507
via 1449 49.95 81.70 The southern hive
goto 1449 43.50 81.00

step
note Return the thermometer to Krakle.
turnin 974
goto 1449 30.90 50.40

step
note Tell Spraggle Frock that the pterrordaxes are dealt with.
turnin 4501
goto 1449 43.60 8.50

step
note At level 55, take Hol'anyee's Big Book of Big Lizards from Hol'anyee Marshal. Keep it for the summit of Mount Hyjal.
optional
opens 55
accept 92020
goto 1449 43.90 7.20

step
note Fly to Gadgetzan and give the queen's brain to Alchemist Pestlezugg.
turnin 4507
goto 1446 50.90 27.00

step
only Alliance
note Take Calm Before the Storm from Alchemist Pestlezugg.
opens 50
after 4507
accept 4508
goto 1446 50.90 27.00

step
only Horde
note Take Calm Before the Storm from Alchemist Pestlezugg.
opens 50
after 4507
accept 4509
goto 1446 50.90 27.00

step
note Give the tar to Tran'rek in Gadgetzan.
turnin 4504
goto 1446 51.60 26.80

step
note Bring the Un'Goro Ash to Liv Rizzlefix in Ratchet.
turnin 4502
goto 1413 62.50 38.70

step
only Alliance
note Carry Pestlezugg's report to Gracina Spiritmight in Darnassus.
turnin 4508
goto 1457 41.80 85.60

step
only Alliance
note Take the bank voucher, also called Calm Before the Storm, from Gracina Spiritmight.
opens 50
after 4508
accept 4510
goto 1457 41.80 85.60

step
only Alliance
note Give the bank voucher to Idriana in the Darnassus bank.
turnin 4510
goto 1457 39.40 42.40

step
only Horde
note Carry Pestlezugg's report to Zilzibin Drumlore in Orgrimmar.
turnin 4509
goto 1454 56.30 46.70

step
only Horde
note Take the bank voucher, also called Calm Before the Storm, from Zilzibin Drumlore.
opens 50
after 4509
accept 4511
goto 1454 56.30 46.70

step
only Horde
note Give the bank voucher to Karus in the Orgrimmar bank.
turnin 4511
goto 1454 49.60 69.10

step
only Alliance
note Un'Goro is done. Felwood is the next map.
tip Fly to Astranaar in Ashenvale, then follow the road east and north into Felwood.
confirm

step
only Horde
note Un'Goro is done. Felwood is the next map.
tip Fly to Splintertree Post in Ashenvale, then follow the road north into Felwood.
confirm
]],
})
