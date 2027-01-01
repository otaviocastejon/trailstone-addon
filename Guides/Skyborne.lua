-- Original Skyborne Zephras Isle guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 2521 Zephras Isle, 1416 Alterac Mountains, 1453 Stormwind, 1412 Mulgore, 1454 Orgrimmar.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "skyborne-zephras",
	title = "Zephras Isle (Skyborne)",
	minLevel = 1,
	maxLevel = 13,
	only = "Skyborne",
	next = "westfall-alliance",
	nextHorde = "barrens-horde",
	text = [[
# Original Trailstone route for a new Skyborne on Zephras Isle.
guide Zephras Isle (Skyborne)
level 1 13
only Skyborne
next westfall-alliance

step
only Skyborne
note Speak with Ailee Farheart in Thendal Village, then report to Rorian the Dayseeker at the greatfather tree.
accept 92460
goto 2521 42.80 23.40

step
only Skyborne
note Turn Coming of Age in to Rorian and take Harmony in Balance.
turnin 92460
goto 2521 42.10 23.50

step
only Skyborne
note Take Harmony in Balance from Rorian.
after 92460
accept 92461
goto 2521 42.10 23.50

step
only Skyborne
note Juvenile Vuldren are just east of the village. Skin them if you can.
kill 92461
goto 2521 43.00 26.00

step
only Skyborne
note Return to Rorian.
turnin 92461
goto 2521 42.10 23.50

step
only Skyborne
note Dalia the Collector, near the watchtower, wants raw windstones. Take Harvesting Windstones.
opens 2
after 92461
accept 93552
goto 2521 43.40 24.00

step
only Skyborne
note Take The Anchors of Zephras from Halaan Hawk-Eye at the tower.
opens 2
accept 94414
goto 2521 43.80 24.10

step
only Skyborne
note Talk to Halaan again and look at the pylon through the hawk's eyes.
quest 94414
goto 2521 43.80 24.10

step
only Skyborne
note Tell Halaan what you saw.
turnin 94414
goto 2521 43.80 24.10

step
only Skyborne
note Take Falling With Style from Myriaal Mistwake by the watchtower.
opens 2
accept 92474
goto 2521 43.70 24.10

step
only Skyborne
note Climb the tower, jump, and use Walk on Air to slow the fall. Land near Rorian.
quest 92474
goto 2521 43.70 24.10

step
only Skyborne
note Report the jump to Rorian.
turnin 92474
goto 2521 42.10 23.50

step
only Skyborne
note Take Infestation Investigation from Elatrell Featherlight.
after 92460
accept 92462
goto 2521 43.40 24.80

step
only Skyborne
note Pesky Cirrusflies swarm the eastern grove. Leave the queen for the next hunt.
kill 92462
goto 2521 45.80 25.00

step
only Skyborne
note Pick up raw windstones from the ground on your way back through the grove.
collect 93552
goto 2521 44.30 27.30

step
only Skyborne
note Return to Elatrell and take The Cirrusfly Queen.
turnin 92462
goto 2521 43.40 24.80

step
only Skyborne
note Hand the windstones to Dalia.
turnin 93552
goto 2521 43.40 24.00

step
only Skyborne
note Take The Cirrusfly Queen from Elatrell.
opens 2
after 92462
accept 92463
goto 2521 43.40 24.80

step
only Skyborne
note The queen sits deeper in the grove, ringed by soldiers. Pull her away from the hive if you can.
kill 92463
goto 2521 47.70 28.20

step
only Skyborne
note Bring the news back to Elatrell.
turnin 92463
goto 2521 43.40 24.80

step
only Skyborne
note Take Elemental Unrest from Rorian and find Yala Windwatcher by the northeast standing stones.
opens 2
accept 92464
goto 2521 42.10 23.50

step
only Skyborne
note Speak with Yala about the agitated winds.
turnin 92464
goto 2521 47.30 21.90

step
only Skyborne
note Take the agitated-winds hunt from Yala.
opens 2
accept 92465
goto 2521 47.30 21.90

step
only Skyborne
note Roiling Winds and Al'Aketh Converts are around those stones. Kill the converts first when they heal.
kill 92465
goto 2521 47.00 20.00

step
only Skyborne
note Return to Yala, then carry her word back to Rorian.
turnin 92465
goto 2521 47.30 21.90

step
only Skyborne
note Take Yala's report back for Rorian.
opens 3
after 92465
accept 92469
goto 2521 47.30 21.90

step
only Skyborne
note Report to Rorian, then speak with Aetheen of the Gales.
turnin 92469
goto 2521 42.10 23.50

step
only Skyborne
note Take the send-off to Aetheen of the Gales from Rorian.
opens 4
accept 92471
goto 2521 42.10 23.50

step
only Skyborne
note Find Aetheen in the village.
turnin 92471
goto 2521 42.70 23.60

step
only Horde Skyborne Shaman
note Take Call of Earth from Windshaper Boro. It leads to your earth totem.
opens 3
accept 92466
goto 2521 42.79 23.58

step
only Skyborne
note Take the ursera hunt from Aetheen.
opens 2
after 92471
accept 92470
goto 2521 42.70 23.60

step
only Skyborne
note Valreaa Valewind is on the south side of the village. Take Aggressive Encroachment.
opens 3
after 92471
accept 92473
goto 2521 42.40 25.20

step
only Skyborne
note Scrawny ursera wander between the village and the cave. Take their claws before you go in.
collect 92473
goto 2521 39.90 27.80

step
only Skyborne
note The ursera cave is west of Thendal. Clear scavengers on the way in and take Urs'anah's head.
tip Respawns are fast. Fight near the entrance and leave if the cave fills up.
kill 92470
via 2521 38.07 27.26 Ursera cave
goto 2521 35.70 26.10

step
only Skyborne
note Hanaa Nightwind waits south of the cave mouth. Take Al'Aketh Thugs.
opens 2
accept 92544
goto 2521 38.30 30.20

step
only Skyborne
note The cult camp is a short walk southwest. Pull its edges first and leave Malduko Cloudcrush for last.
kill 92544
goto 2521 35.10 33.30

step
only Horde Skyborne Shaman
note Kill Al'Aketh cultists in the same camp until the Signet of Akir drops.
collect 92466
goto 2521 35.40 33.30

step
only Skyborne
note Tell Hanaa the camp is cleared.
turnin 92544
goto 2521 38.30 30.20

step
only Skyborne
note Drop the claws off with Valreaa.
turnin 92473
goto 2521 42.40 25.20

step
only Skyborne
note Return the head to Aetheen.
turnin 92470
goto 2521 42.70 23.60

step
only Horde Skyborne Shaman
note Bring the signet to Windshaper Boro.
turnin 92466
goto 2521 42.79 23.58

step
only Horde Skyborne Shaman
note Take the earth sapta from Windshaper Boro.
after 92466
accept 92467
goto 2521 42.79 23.58

step
only Horde Skyborne Shaman
note Drink the sapta here, then speak with the Minor Manifestation of Earth.
tip You only see it while the sapta lasts.
turnin 92467
goto 2521 49.67 23.80

step
only Horde Skyborne Shaman
note Take the last part of Call of Earth from the manifestation.
after 92467
accept 92468
goto 2521 49.67 23.80

step
only Horde Skyborne Shaman
note Return to Windshaper Boro for your earth totem.
turnin 92468
goto 2521 42.79 23.58

step
only Skyborne
note Take Aetheen's Shen'dar delivery.
opens 3
after 92470
accept 92472
goto 2521 42.70 23.60

step
only Skyborne
note Aetheen also knows a camper near Shen'dar. Take The Adventurer.
opens 4
after 92470
accept 96638
unless 96101
goto 2521 42.70 23.60

step
only Skyborne
note Follow the south road to Shen'dar Village and report to Constable Aonda.
turnin 92472
goto 2521 45.60 45.50

step
only Skyborne Alliance
note Speak with Rathiril Sunlance in the lodge and with Coriella Calmbreeze at the inn, then return to Aonda.
opens 4
accept 93461
goto 2521 45.60 45.50

step
only Skyborne Alliance
note Check in with Rathiril.
talk 93461
goto 2521 45.00 46.40

step
only Skyborne Alliance
note Make the Shen'dar inn your home with Coriella Calmbreeze.
talk 93461
goto 2521 43.00 43.30

step
only Skyborne Alliance
note Return to Aonda.
turnin 93461
goto 2521 45.60 45.50

step
only Skyborne Horde
note Speak with Illaya Amberwind near the center of town and with Coriella Calmbreeze at the inn, then return to Aonda.
opens 4
accept 92514
goto 2521 45.60 45.50

step
only Skyborne Horde
note Check in with Illaya.
talk 92514
goto 2521 43.50 44.80

step
only Skyborne Horde
note Make the Shen'dar inn your home with Coriella Calmbreeze.
talk 92514
goto 2521 43.00 43.30

step
only Skyborne Horde
note Return to Aonda.
turnin 92514
goto 2521 45.60 45.50

step
only Skyborne
note Take The Criminal Element from Aonda.
opens 4
accept 92517
goto 2521 45.60 45.50

step
only Skyborne
note Take The Problem With Prideclaws from Indari Sunseam.
opens 4
accept 92515
goto 2521 44.70 44.50

step
only Skyborne
note Take A Little Beauty from Taleen Shimmerthread, a few steps from Indari.
opens 4
accept 93951
goto 2521 44.90 44.20

step
only Skyborne
note Take Hippogryph Harassment from Teeri Wellwind.
opens 4
accept 92516
goto 2521 44.50 45.00

step
only Skyborne
note Teeri also lost a load of windstones. Take Pilfered Windstones.
opens 4
accept 93319
goto 2521 44.50 45.00

step
only Skyborne Alliance
note Take The High Order from Rathiril Sunlance in the lodge.
opens 4
accept 92596
goto 2521 45.00 46.40

step
only Skyborne Alliance
note Sit down with Rathiril and hear the story out.
quest 92596
goto 2521 45.00 46.40

step
only Skyborne Alliance
note Finish the talk with Rathiril.
turnin 92596
goto 2521 45.00 46.40

step
only Skyborne Alliance
note Take A Magical Affront from Rathiril.
opens 4
after 92596
accept 94413
goto 2521 45.00 46.40

step
only Skyborne Horde
note Take The Windshapers from Illaya Amberwind.
opens 4
accept 92595
goto 2521 43.50 44.80

step
only Skyborne Horde
note Hear Illaya out.
quest 92595
goto 2521 43.50 44.80

step
only Skyborne Horde
note Finish the talk with Illaya.
turnin 92595
goto 2521 43.50 44.80

step
only Skyborne Horde
note Take Meddlesome Mages from Illaya.
opens 4
after 92595
accept 94411
goto 2521 43.50 44.80

step
only Skyborne
note The bounty board in Shen'dar names Vulgara, an elite. Take it if you have a partner.
group
opens 4
accept 93318
goto 2521 43.40 45.80

step
only Skyborne
note Take Restocking the Larders from Zerril Softbreeze.
opens 4
accept 92553
goto 2521 43.90 43.80

step
only Skyborne
note Raan Wildwind camps just west of Shen'dar.
turnin 96638
goto 2521 41.70 44.80

step
only Skyborne
note Take The Great Outdoors from Raan.
opens 4
accept 96101
goto 2521 41.70 44.80

step
only Skyborne
note Sit by the campfire until the rest bonus shows up.
quest 96101
goto 2521 41.70 44.80

step
only Skyborne
note Speak with Raan once you are rested.
turnin 96101
goto 2521 41.70 44.80

step
only Skyborne
note Raan can send you to a cooking teacher. Take Camping 101: Cooking.
opens 4
accept 96646
goto 2521 41.70 44.80

step
only Skyborne
note Prideclaws roam the hills south of the village. The pelts are a steady drop.
collect 92515
goto 2521 44.00 50.00

step
only Skyborne
note Vulgara prowls the slope south of the village. She is elite, so bring help.
group
kill 93318
goto 2521 42.70 52.80

step
only Skyborne
note Hippogryph youths are on the near side, protectors farther west, and the matriarch at the far end.
kill 92516
goto 2521 37.70 54.50 Hippogryph Youth
also 2521 35.6 53.7 Hippogryph Protector
also 2521 33 54.6 Hippogryph Matriarch

step
only Skyborne
note Loose down lies on the ground around the hippogryph nests.
collect 93951
goto 2521 36.00 54.30

step
only Skyborne Alliance
note The Windshaper seers practice north of the hippogryphs.
kill 94413
goto 2521 36.60 46.70

step
only Skyborne
note Bring the pelts back to Indari.
turnin 92515
goto 2521 44.70 44.50

step
only Skyborne
note Hand the down to Taleen.
turnin 93951
goto 2521 44.90 44.20

step
only Skyborne
note Tell Teeri the hippogryphs are thinned out.
turnin 92516
goto 2521 44.50 45.00

step
only Skyborne Alliance
note Report the seers to Rathiril.
turnin 94413
goto 2521 45.00 46.40

step
only Skyborne
note Bring Vulgara's head to Danarii Bellowveil.
group
turnin 93318
goto 2521 45.20 45.20

step
only Skyborne
note Zerril teaches cooking. Speak with Zerril to finish Camping 101: Cooking.
quest 96646
goto 2521 43.90 43.80

step
only Skyborne
note Speak with Zerril again.
turnin 96646
goto 2521 43.90 43.80

step
only Skyborne
note Foreststriders walk the slopes north of Shen'dar. Eggs come from the fleshrippers southwest of the village.
collect 92553
goto 2521 44.20 39.30 Strider Meat
also 2521 37.5 54.5 Small Egg

step
only Skyborne Horde
note The High Order apprentices study on the same northern slope.
kill 94411
goto 2521 44.70 38.30

step
only Skyborne
note The bandit cave is behind the waterfall north of Shen'dar. Clear the entrance before you go in for Badwind Bennic.
kill 92517
goto 2521 48.80 36.50

step
only Skyborne
note The bandits around the waterfall cave carry the stolen windstones.
collect 93319
goto 2521 47.50 36.10

step
only Skyborne
note Report the cave to Aonda.
turnin 92517
goto 2521 45.60 45.50

step
only Skyborne
note Hand the windstones back to Teeri.
turnin 93319
goto 2521 44.50 45.00

step
only Skyborne Horde
note Report the apprentices to Illaya.
turnin 94411
goto 2521 43.50 44.80

step
only Skyborne
note Drop the eggs and meat off with Zerril.
turnin 92553
goto 2521 43.90 43.80

step
only Skyborne
note Take the Shen'dar cult contact from Aonda.
opens 5
after 92517
accept 93036
goto 2521 45.60 45.50

step
only Skyborne
note Speak with Sania Silverstream in Shen'dar. She marks you for the cult.
turnin 93036
goto 2521 44.90 45.50

step
only Skyborne
note Take the Falaath approach from Sania Silverstream.
opens 5
after 93036
accept 92529
goto 2521 44.90 45.50

step
only Skyborne
note Keep the Mark of Akir. If it fades, speak with Sania again before you enter Falaath.
tip Without the mark the cultists turn hostile.
goto 2521 44.90 45.50

step
only Skyborne
note Report to Missionary Jasaan at the entrance to Falaath Village.
turnin 92529
goto 2521 46.90 56.20

step
only Skyborne
note Take the Falaath eavesdrop from Missionary Jasaan.
opens 5
after 92529
accept 92528
goto 2521 46.90 56.20

step
only Skyborne
note Go to the north inn, hide behind the wardrobe upstairs, and wait for the conversation to finish.
quest 92528
goto 2521 46.90 56.20

step
only Skyborne
note Carry what you heard back to Aonda.
turnin 92528
goto 2521 45.60 45.50

step
only Skyborne
note Take the Falaath raid from Aonda.
opens 5
after 92528
accept 92550
goto 2521 45.60 45.50

step
only Skyborne
note Take The Western Watch from Aonda as well.
opens 5
after 92528
accept 93926
goto 2521 45.60 45.50

step
only Skyborne
note Take Stolen Supplies from Danarii Bellowveil before you go back to Falaath.
opens 5
after 92528
accept 92551
goto 2521 45.20 45.20

step
only Skyborne
note Return to Falaath, now in ruins. Kill stormcallers and living lightning, then take Commander Cyclas's head from the southwest building by the water.
kill 92550
goto 2521 50.40 57.00

step
only Skyborne
note Open the supply caches between the houses. The stormcallers drop packs too.
collect 92551
goto 2521 49.00 53.80

step
only Skyborne
note Report the raid to Aonda.
turnin 92550
goto 2521 45.60 45.50

step
only Skyborne
note Return the supplies to Danarii.
turnin 92551
goto 2521 45.20 45.20

step
only Skyborne
note Peacekeeper Vaaniel lies by the road near the western watchtower. Interact with the body.
quest 93926
goto 2521 42.40 62.00

step
only Skyborne
note Finish The Western Watch at Vaaniel's body.
turnin 93926
goto 2521 42.40 62.00

step
only Skyborne
note Take the watchtower follow-up from Vaaniel's note.
after 93926
optional
opens 5
accept 93927
goto 2521 42.40 62.00

step
only Skyborne
note Read the note, then clear the watchtower. Kill Skypriest Aanders and take the feather and the Shadowsong signet.
quest 93927
goto 2521 41.00 64.30

step
only Skyborne
note Bring the tower news back to Aonda.
turnin 93927
goto 2521 45.60 45.50

step
only Skyborne
note Aonda wants the signet back with its family. Take Deliver the Signet.
opens 6
after 92550 93927
accept 93948
goto 2521 45.60 45.50

step
only Skyborne Alliance
note Deliver Aonda's report to Valennia Stormfist in Valanaar.
opens 6
after 92550 93927
accept 92701
goto 2521 45.60 45.50

step
only Skyborne Alliance
note Valennia is in Valanaar, on the southeast of the island.
turnin 92701
goto 2521 66.20 76.60

step
only Skyborne Alliance
note Take the High Order introduction from Valennia.
opens 4
after 92701
accept 92699
goto 2521 66.20 76.60

step
only Skyborne Alliance
note Find Elaadrin Evengale in the High Order lodge.
turnin 92699
goto 2521 66.60 79.90

step
only Skyborne Alliance
note Take Elaadrin's briefing.
opens 7
after 92699
accept 92709
goto 2521 66.60 79.90

step
only Skyborne Alliance
note Listen to Elaadrin's briefing, then speak with him again.
speak
quest 92709
goto 2521 66.60 79.90

step
only Skyborne Alliance
note Finish the briefing with Elaadrin.
turnin 92709
goto 2521 66.60 79.90

step
only Skyborne Horde
note Deliver Aonda's report to Valennia Stormfist in Valanaar.
opens 6
after 92550 93927
accept 92579
goto 2521 45.60 45.50

step
only Skyborne Horde
note Valennia is in Valanaar, on the southeast of the island.
turnin 92579
goto 2521 66.10 76.60

step
only Skyborne Horde
note Take the Windshaper introduction from Valennia.
opens 4
after 92579
accept 92700
goto 2521 66.10 76.60

step
only Skyborne Horde
note Find Ayessa Dawnsinger in the Windshaper lodge.
turnin 92700
goto 2521 59.10 79.70

step
only Skyborne Horde
note Take Ayessa's briefing.
opens 7
after 92700
accept 92708
goto 2521 59.10 79.70

step
only Skyborne Horde
note Listen to Ayessa's briefing, then speak with her again.
speak
quest 92708
goto 2521 59.10 79.70

step
only Skyborne Horde
note Finish the briefing with Ayessa.
turnin 92708
goto 2521 59.10 79.70

step
only Skyborne
note Give the signet to Talaanis Shadowsong, who stands beside Valennia.
turnin 93948
goto 2521 66.20 76.50

step
only Skyborne
note Take Bugged from Valennia.
opens 6
after 93948
accept 93949
goto 2521 66.10 76.70

step
only Skyborne Alliance
note A scholar never came back from the west. Take The Missing Scholar from Dondallion Whisperwind in the lodge.
opens 4
after 92699
accept 92727
goto 2521 66.30 79.80

step
only Skyborne
note Kill skyhoppers on the west side of town until the enchanted ones are dealt with.
kill 93949
goto 2521 62.30 76.70

step
only Skyborne
note Take Blood Tithe from Alvarion Windfield.
opens 5
accept 92679
goto 2521 62.10 73.30

step
only Skyborne
note Hear Alvarion's story. Alvarion will send you to the family orchard in the far west.
talk 92679
goto 2521 62.10 73.30

step
only Skyborne
note Take Crab Season from Nyalah Brightfire at the edge of town.
opens 4
accept 93317
goto 2521 60.60 72.70

step
only Skyborne Horde
note Take The Broken Construct from Ayessa.
opens 4
after 92700
accept 93735
goto 2521 59.10 79.80

step
only Skyborne Horde
note Riaani Nightwind works on the west side of Valanaar.
turnin 93735
goto 2521 59.10 73.00

step
only Skyborne Horde
note Take the next part of The Broken Construct from Riaani.
opens 4
after 93735
accept 93737
goto 2521 59.10 73.00

step
only Skyborne Horde
note Ask Riaani what the construct needs.
talk 93737
goto 2521 59.10 73.00

step
only Skyborne Alliance
note A bloodstained satchel lies in the grass west of Valanaar. Search it.
turnin 92727
goto 2521 53.30 72.10

step
only Skyborne Alliance
note The satchel points to a camp nearby. Take the next part of The Missing Scholar.
opens 4
after 92727
accept 92849
goto 2521 53.30 72.10

step
only Skyborne Alliance
note Search the bedroll at the camp, then look for Fillion Flamebreeze in the shriekling den just north of it.
quest 92849
goto 2521 52.10 69.40

step
only Skyborne Alliance
note Speak with Fillion back at the camp.
turnin 92849
goto 2521 52.10 69.40

step
only Skyborne Alliance
note Take the last part of The Missing Scholar from Fillion.
opens 4
after 92849
accept 92850
goto 2521 52.10 69.40

step
only Skyborne Alliance
note The Shriekling Matriarch is in the den. Clear a path before you pull her, and keep her head for Valanaar.
kill 92850
goto 2521 51.50 66.20

step
only Skyborne
note Windsong crawlers live along the water here. Keep the meat for Nyalah.
collect 93317
goto 2521 52.40 73.90

step
only Skyborne Horde
note Three sets of construct parts lie in the western lowlands. Search the wreck piles.
collect 93737
goto 2521 51.40 67.50 Crystallized Lightning
also 2521 43.3 74.5 Air Construct Core
also 2521 51.6 46.6 Enchanted Gyrozephyr

step
only Skyborne
note Aamelia Windfield is in the orchard at the southwest end of the lowlands.
turnin 92679
goto 2521 46.70 82.00

step
only Skyborne
note Take Make Yourself Useful from Aamelia.
opens 5
after 92679
accept 92682
goto 2521 46.70 82.00

step
only Skyborne
note Take Flutterfly Dust from Aamelia.
opens 5
after 92679
accept 92683
goto 2521 46.70 82.00

step
only Skyborne
note Take Ornery Ornery Galestriders from Aamelia.
opens 5
after 92679
accept 92684
goto 2521 46.70 82.00

step
only Skyborne
note Bandits and ripe stormapples are both between the trees around you.
kill 92682
goto 2521 46.40 80.60

step
only Skyborne
note A broken cyclone construct stands east of the orchard. Take What Is My Purpose? from it.
opens 5
after 92679
accept 92698
goto 2521 48.90 78.30

step
only Skyborne
note Click the flutterflies for their dust.
collect 92683
goto 2521 50.30 79.70

step
only Skyborne
note Ornery galestriders graze a little farther north.
collect 92684
goto 2521 51.10 76.90

step
only Skyborne
note Give Aamelia the apples.
turnin 92682
goto 2521 46.70 82.00

step
only Skyborne
note Give Aamelia the dust.
turnin 92683
goto 2521 46.70 82.00

step
only Skyborne
note Give Aamelia the meat.
turnin 92684
goto 2521 46.70 82.00

step
only Skyborne
note Tell Aamelia about the construct.
turnin 92698
goto 2521 46.70 82.00

step
only Skyborne
note Take The Hills Have Eyes from Aamelia.
opens 5
after 92682 92683 92684
accept 92685
goto 2521 46.70 82.00

step
only Skyborne
note The highwaymen hold the hills north of the orchard.
collect 92685
goto 2521 47.90 75.00

step
only Skyborne
note Bring the masks to Aamelia.
turnin 92685
goto 2521 46.70 82.00

step
only Skyborne
note Be at full health, then take Standing Our Ground from Aamelia.
opens 5
after 92685
accept 92693
goto 2521 46.70 82.00

step
only Skyborne
note Tell Aamelia you are ready and fight Ferauu the Bludgeon beside her.
quest 92693
goto 2521 46.70 82.00

step
only Skyborne
note Speak with Aamelia after the fight.
turnin 92693
goto 2521 46.70 82.00

step
only Skyborne
note Take Deliver the News from Aamelia and head back east to Valanaar.
opens 5
after 92693
accept 92703
goto 2521 46.70 82.00

step
only Skyborne
note Give Nyalah the crawler meat.
turnin 93317
goto 2521 60.60 72.70

step
only Skyborne
note Tell Alvarion the orchard is safe.
turnin 92703
goto 2521 62.10 73.30

step
only Skyborne
note Tell Valennia the skyhoppers are handled.
turnin 93949
goto 2521 66.10 76.70

step
only Skyborne Horde
note Bring the parts to Riaani.
turnin 93737
goto 2521 59.10 73.00

step
only Skyborne Horde
note Take Riaani's word back to Ayessa.
opens 4
after 93737
accept 93738
goto 2521 59.10 73.00

step
only Skyborne Horde
note Tell Ayessa what Riaani found.
turnin 93738
goto 2521 59.10 79.80

step
only Skyborne Horde
note Take A Firm Response from Ayessa.
opens 4
after 93738
accept 93746
goto 2521 59.10 79.80

step
only Skyborne Alliance
note Give Fillion the matriarch's head in the lodge.
turnin 92850
goto 2521 66.20 79.90

step
only Skyborne Alliance
note Take Fillion's Mission from Fillion.
opens 5
after 92850
accept 99260
goto 2521 66.20 79.90

step
only Skyborne Alliance
note Elaadrin is a few steps away.
turnin 99260
goto 2521 66.60 79.90

step
only Skyborne Alliance
note Take Catching Wind from Elaadrin. It leads back west.
opens 5
after 99260
accept 92840
goto 2521 66.60 79.90

step
only Skyborne
note Fendaal Windstone stands by the house where the lowlands meet the highlands. Take Al'Aketh Assassins.
opens 6
accept 98512
goto 2521 56.80 61.10

step
only Skyborne
note The assassins wait just west of the house. Pull them one at a time.
kill 98512
goto 2521 54.00 61.90

step
only Skyborne Alliance
note At the standing stones, use the Index Esoteria on the windstone formations.
quest 92840
goto 2521 47.00 69.00

step
only Skyborne
note Report to Fendaal.
turnin 98512
goto 2521 56.80 61.10

step
only Skyborne Horde
note Belathaan Brightwish waits on the road to the Shrine of Akir.
kill 93746
goto 2521 59.90 56.90

step
only Skyborne Alliance
note Bring the readings to Elaadrin.
turnin 92840
goto 2521 66.60 79.90

step
only Skyborne Alliance
note Take Avenged Tenfold from Elaadrin.
opens 6
after 92840
accept 92834
goto 2521 66.60 79.90

step
only Skyborne Alliance
note Take In Service of Zephras from Elaadrin.
opens 6
after 92840
accept 92860
goto 2521 66.60 79.90

step
only Skyborne Alliance
note Tell Valennia the High Order stands with her.
turnin 92860
goto 2521 66.10 76.70

step
only Skyborne Horde
note Tell Ayessa how it went.
turnin 93746
goto 2521 59.10 79.80

step
only Skyborne Horde
note Take Blood for Blood from Ayessa.
opens 6
after 93746
accept 93740
goto 2521 59.10 79.80

step
only Skyborne Horde
note Take In Service of Zephras from Ayessa.
opens 6
after 93746
accept 92871
goto 2521 59.10 79.80

step
only Skyborne Horde
note Tell Valennia the Windshapers stand with her.
turnin 92871
goto 2521 66.10 76.70

step
only Skyborne
note Take Tower Defense from Valennia.
opens 6
accept 93320
goto 2521 66.10 76.70

step
only Skyborne
note Yorana Windyreed holds the eastern watchtower, north of town.
turnin 93320
goto 2521 69.70 67.10

step
only Skyborne
note Take Disrupting Logistics from Yorana.
opens 6
after 93320
accept 92642
goto 2521 69.70 67.10

step
only Skyborne
note Take Breaking the Breaker from Yorana.
opens 6
after 93320
accept 92645
goto 2521 69.70 67.10

step
only Skyborne
note The cult camp is west of the tower. Drop the healers first.
kill 92642
goto 2521 64.40 67.10

step
only Skyborne
note Commander Belguilos is in the same camp. Clear around him before you pull.
kill 92645
goto 2521 64.70 67.80

step
only Skyborne Alliance
note The cultists north of the camp carry windstone charms.
collect 92834
goto 2521 63.20 64.30

step
only Skyborne Horde
note The cultists north of the camp carry windstone charms.
collect 93740
goto 2521 63.20 64.30

step
only Skyborne
note Report the camp to Yorana.
turnin 92642
goto 2521 69.70 67.10

step
only Skyborne
note Tell Yorana the commander is dead.
turnin 92645
goto 2521 69.70 67.10

step
only Skyborne
note Take Yorana's report to Valennia.
opens 6
after 92642 92645
accept 92880
goto 2521 69.70 67.10

step
only Skyborne
note Hand the report to Valennia.
turnin 92880
goto 2521 66.10 76.70

step
only Skyborne
note Take The High Elder's Request from Valennia.
opens 6
after 92880
accept 92881
goto 2521 66.10 76.70

step
only Skyborne
note Talaanis stands right beside her.
turnin 92881
goto 2521 66.20 76.50

step
only Skyborne
note Take The Turncoat from Talaanis.
opens 6
after 92881
accept 92643
goto 2521 66.20 76.50

step
only Skyborne Alliance
note Give Elaadrin the charms.
turnin 92834
goto 2521 66.60 79.90

step
only Skyborne Horde
note Give Ayessa the charms.
turnin 93740
goto 2521 59.10 79.80

step
only Skyborne
note Go back to the house near Fendaal and look for the turncoat.
quest 92643
goto 2521 56.20 60.60

step
only Skyborne
note The turncoat is dead behind the house. Search the body.
turnin 92643
goto 2521 56.30 59.20

step
only Skyborne
note Take Unfortunate News from the body.
opens 6
after 92643
accept 92644
goto 2521 56.30 59.20

step
only Skyborne
note Hand Talaanis the glowing crystal.
turnin 92644
goto 2521 66.20 76.50

step
only Skyborne
note Take The Cult's True Plans from Talaanis.
opens 6
after 92644
accept 94568
goto 2521 66.20 76.50

step
only Skyborne
note Talk to Talaanis and watch the scene to its end.
speak
quest 94568
goto 2521 66.20 76.50

step
only Skyborne
note Speak with Talaanis again.
turnin 94568
goto 2521 66.20 76.50

step
only Skyborne
note Take Desperate Times from Talaanis.
opens 6
after 94568
accept 92640
goto 2521 66.20 76.50

step
only Skyborne
note Speak with Valennia and do as she asks. She may send you to your faction leader in town.
quest 92640
goto 2521 66.10 76.70

step
only Skyborne
note Finish the plan with Valennia. The attack can wait until you have seen the forest.
turnin 92640
goto 2521 66.10 76.70

step
only Skyborne
note Take Unnerving Silence from Lotheluum Starbreeze on the north side of town.
opens 8
accept 94484
goto 2521 64.00 75.10

step
only Skyborne
note Take Aid For The Refugees from Ealaane Nimbuswalker.
opens 8
accept 94896
goto 2521 66.00 74.30

step
only Skyborne
note Take The Fate of a Loved One from Ealaane as well.
opens 8
accept 94897
goto 2521 66.00 74.30

step
only Skyborne Alliance
note Take Unwelcome Visitors from Iaadaria Bitterwind in the lodge.
opens 8
after 92699
accept 92741
goto 2521 66.30 79.50

step
only Skyborne Horde
note Take Unwelcome Spirits from Endaria Mistgaze.
opens 4
after 92700
accept 93736
goto 2521 58.10 78.30

step
only Skyborne
note Go north past the shrine into Shadowgale Forest. Elegael Thornpaw is in its northeast.
turnin 94484
goto 2521 61.80 39.10

step
only Skyborne
note Take Tears of the Lady from Elegael.
opens 8
accept 94485
goto 2521 61.80 39.10

step
only Skyborne
note Take Feathers for Binding from Elegael.
opens 8
accept 94486
goto 2521 61.80 39.10

step
only Skyborne
note Take Unwanted and Unworthy from Elegael.
opens 8
accept 94487
goto 2521 61.80 39.10

step
only Skyborne
note Vayn Moongaze is a little northeast. Take Mercy Falls on Deaf Ears.
opens 8
accept 93165
goto 2521 63.80 36.00

step
only Skyborne
note Footsoldiers and stormchasers patrol west of Vayn. They drop the heirlooms and the ears.
collect 94487
goto 2521 61.20 36.30

step
only Skyborne
note Stay with the same cultists until you have the ears.
collect 93165
goto 2521 62.10 36.80

step
only Skyborne
note The moss grows at the foot of the trees west of Elegael.
collect 94485
goto 2521 59.50 39.50

step
only Skyborne
note Shrieklings nest right next to the moss.
collect 94486
goto 2521 58.80 39.00

step
only Skyborne Alliance
note Keep killing shrieklings for the talons.
collect 92741
goto 2521 58.80 39.00

step
only Skyborne
note Give Elegael the moss.
turnin 94485
goto 2521 61.80 39.10

step
only Skyborne
note Give Elegael the feathers.
turnin 94486
goto 2521 61.80 39.10

step
only Skyborne
note Give Elegael the heirlooms.
turnin 94487
goto 2521 61.80 39.10

step
only Skyborne
note Take The Ties That Bind from Elegael.
opens 8
after 94485 94486 94487
accept 94488
goto 2521 61.80 39.10

step
only Skyborne
note Take The Wounds of Betrayal from Elegael.
opens 8
after 94485 94486 94487
accept 94489
goto 2521 61.80 39.10

step
only Skyborne
note Give Vayn the ears on the way to the den.
turnin 93165
goto 2521 63.80 36.00

step
only Skyborne
note Heal the wounded druids in the Nightfang Den and look for Jorel Windsinger.
quest 94489
goto 2521 65.00 35.00

step
only Skyborne
note Commander Haalien stands just southeast of the den.
collect 94488
goto 2521 65.50 36.30

step
only Skyborne
note Loot the ripped missive from Haalien and read it to start Ripped Missive.
opens 9
after 94485 94486 94487
accept 94490
goto 2521 65.50 36.30

step
only Skyborne
note Bring Haalien's head to Elegael.
turnin 94488
goto 2521 61.80 39.10

step
only Skyborne
note Tell Elegael what became of the den.
turnin 94489
goto 2521 61.80 39.10

step
only Skyborne
note Show Elegael the missive.
turnin 94490
goto 2521 61.80 39.10

step
only Skyborne
note Take The Fate of the Den from Elegael. It ends in Valanaar.
opens 8
after 94490
accept 94491
goto 2521 61.80 39.10

step
only Skyborne
note A hermit lives on the west side of the forest. Take The Strange Hermit.
opens 8
accept 93159
goto 2521 54.00 38.90

step
only Skyborne
note Ask the hermit a few questions.
talk 93159
goto 2521 54.00 38.90

step
only Skyborne
note Finish the talk with the hermit.
turnin 93159
goto 2521 54.00 38.90

step
only Skyborne
note Take The Forest's Bounty from the hermit.
opens 8
after 93159
accept 93160
goto 2521 54.00 38.90

step
only Skyborne
note Take Free the Hollows from the hermit.
opens 8
after 93159
accept 93172
goto 2521 54.00 38.90

step
only Skyborne
note Look for seed cones under the trees to the east.
collect 93160
goto 2521 58.90 38.70

step
only Skyborne
note Wind hollows drift around the ruins in the north.
kill 93172
goto 2521 56.60 31.70

step
only Skyborne Horde
note Keep killing wind hollows for their essence.
collect 93736
goto 2521 56.60 31.70

step
only Skyborne
note The refugees' belongings lie among the ruined houses.
collect 94896
goto 2521 57.60 31.00

step
only Skyborne
note Resaan Nimbuswalker is at the north end of the ruins.
collect 94897
goto 2521 57.10 29.40

step
only Skyborne
note Give the hermit the seeds.
turnin 93160
goto 2521 54.00 38.90

step
only Skyborne
note Tell the hermit the hollows are gone, then walk back south to Valanaar.
turnin 93172
goto 2521 54.00 38.90

step
only Skyborne
note Bring Lotheluum the news from the den.
turnin 94491
goto 2521 64.00 75.10

step
only Skyborne
note Give Ealaane the belongings.
turnin 94896
goto 2521 66.00 74.30

step
only Skyborne
note Give Ealaane the heirloom.
turnin 94897
goto 2521 66.00 74.30

step
only Skyborne Alliance
note Give Iaadaria the talons.
turnin 92741
goto 2521 66.30 79.50

step
only Skyborne Horde
note Give Endaria the essences.
turnin 93736
goto 2521 58.10 78.30

step
only Skyborne
note Sell, repair, and train first. Then take Prepare for Battle from Valennia.
opens 7
after 92640
accept 93065
goto 2521 66.10 76.70

step
only Skyborne
note Meet Valennia in the lowlands northwest of town.
quest 93065
goto 2521 61.20 70.90

step
only Skyborne
note Speak with Valennia again.
turnin 93065
goto 2521 61.20 70.90

step
only Skyborne
note Take Making Our Move from Valennia.
opens 7
after 93065
accept 92947
goto 2521 61.20 70.90

step
only Skyborne
note Fight up the slope to the Shrine of Akir. All three kinds of cultist stand close together.
kill 92947
goto 2521 62.80 50.00

step
only Skyborne
note Hyusaa Quickbreeze is at the shrine.
turnin 92947
goto 2521 63.80 50.50

step
only Skyborne
note Take The Inner Sanctum from Hyusaa.
opens 7
after 92947
accept 93958
goto 2521 63.80 50.50

step
only Skyborne
note Valennia waits inside the inner sanctum.
turnin 93958
goto 2521 65.20 50.40

step
only Skyborne Alliance
note Take Confront Lorthuna from Valennia. The portal to the spires is at the Shrine of Akir.
opens 7
after 93958
accept 93835
goto 2521 65.20 50.40

step
only Skyborne Horde
note Take Confront Lorthuna from Valennia. The portal to the spires is at the Shrine of Akir.
opens 7
after 93958
accept 92646
goto 2521 65.20 50.40

step
only Skyborne
note Wait for the wind bridge, cross, and stay with your faction leader through the fight. Take the portal back to Valanaar when it opens.
tip Do not take a leftover portal before the fight starts. It sends you back to town.
goto 2521 65.20 50.40

step
only Skyborne Alliance
note Report to Elaadrin after the confrontation.
turnin 93835
goto 2521 66.60 79.90

step
only Skyborne Alliance
note Take the Talaanis report from Elaadrin.
opens 7
after 93835
accept 94369
goto 2521 66.60 79.90

step
only Skyborne Alliance
note Tell Talaanis Shadowsong what happened above the shrine.
speak
quest 94369
goto 2521 66.20 76.50

step
only Skyborne Alliance
note Speak with Talaanis again.
turnin 94369
goto 2521 66.20 76.50

step
only Skyborne Alliance
note Take the leave-the-isle word from Talaanis.
opens 7
after 94369
accept 93089
goto 2521 66.20 76.50

step
only Skyborne Alliance
note Speak with Elaadrin when you are ready to leave the isle.
turnin 93089
goto 2521 66.60 79.90

step
only Skyborne Alliance
note Take the skycutter send-off from Elaadrin.
opens 7
after 93089
accept 94946
goto 2521 66.60 79.90

step
only Skyborne Alliance
note Board the skycutter on the smaller dock southeast of Valanaar. The ship waits about a minute.
boat 1416 12.30 56.30
goto 2521 65.90 83.50

step
only Skyborne Alliance
note Speak with Denaaris Stargale in the Sky Enclave when you land.
turnin 94946
goto 1416 12.30 56.30

step
only Skyborne Alliance
note Take the Stormwind report from Denaaris.
opens 7
accept 94947
goto 1416 12.30 56.30

step
only Skyborne Alliance
note Step through the Skyborne portal to Stormwind.
quest 94947
goto 1416 12.04 56.21

step
only Skyborne Alliance
note Report to Bolvar Fordragon in the keep.
turnin 94947
goto 1453 80.10 38.50

step
only Skyborne Horde
note Report to Ayessa after the confrontation.
turnin 92646
goto 2521 59.10 79.70

step
only Skyborne Horde
note Take the Talaanis report from Ayessa.
opens 7
after 92646
accept 93836
goto 2521 59.10 79.70

step
only Skyborne Horde
note Tell Talaanis Shadowsong what happened above the shrine.
speak
quest 93836
goto 2521 66.20 76.50

step
only Skyborne Horde
note Speak with Talaanis again.
turnin 93836
goto 2521 66.20 76.50

step
only Skyborne Horde
note Take the leave-the-isle word from Talaanis.
opens 7
after 93836
accept 93090
goto 2521 66.20 76.50

step
only Skyborne Horde
note Speak with Ayessa when you are ready to leave the isle.
turnin 93090
goto 2521 59.10 79.70

step
only Skyborne Horde
note Take the skycutter send-off from Ayessa.
opens 7
after 93090
accept 95349
goto 2521 59.10 79.70

step
only Skyborne Horde
note Board the skycutter on the western dock. The ship waits about a minute.
boat 1412 33.40 22.50
goto 2521 57.90 80.90

step
only Skyborne Horde
note Speak with Alaana Stormwalker when you land in Mulgore.
turnin 95349
goto 1412 33.40 22.50

step
only Skyborne Horde
note Take the Orgrimmar report from Alaana.
opens 7
accept 95350
goto 1412 33.40 22.50

step
only Skyborne Horde
note Fly from Thunder Bluff to Orgrimmar.
fly 1454 45.20 63.80
goto 1456 46.80 50.00

step
only Skyborne Horde
note Speak with Thrall in the Valley of Wisdom.
turnin 95350
goto 1454 31.70 37.80

step
only Skyborne Alliance
note Zephras Isle is done.
tip Westfall is next. Train in Stormwind first, then leave by the front gate, go south to Goldshire, and follow the road west.
confirm

step
only Skyborne Horde
note Zephras Isle is done.
tip The Barrens are next. From Orgrimmar, take the road west past Far Watch Post to the Crossroads.
confirm
]],
})
