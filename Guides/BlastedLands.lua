-- Original Blasted Lands guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1419 Blasted Lands, 1435 Swamp of Sorrows, 1447 Azshara, 1434 Stranglethorn Vale, 1416 Alterac Mountains.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "blasted",
	title = "Blasted Lands",
	minLevel = 53,
	maxLevel = 60,
	next = "hyjal-return",
	text = [[
# Original Trailstone route for the Blasted Lands.
guide Blasted Lands
level 53 60
next hyjal-return

step
only Alliance
note Fly to Nethergarde Keep. The Alliance flight master stands on the keep road.
tip The Fallen Hero monument is on the Swamp of Sorrows side of the border at 34.20, 66.00.
fly 1419 65.50 24.40
goto 1419 66.50 21.40

step
only Horde
note Fly to Stonard, then ride south into the Blasted Lands.
tip The Fallen Hero monument is on the Swamp of Sorrows side of the border at 34.20, 66.00.
fly 1435 47.80 55.00
goto 1419 50.70 14.20

step
note Take Snickerfang Jowls from Bloodmage Drazial.
accept 2581
goto 1419 50.70 14.20

step
note Take A Boar's Vitality from Bloodmage Drazial.
accept 2583
goto 1419 50.70 14.20

step
note Take The Decisive Striker from Bloodmage Drazial.
accept 2585
goto 1419 50.70 14.20

step
note Take The Basilisk's Bite from Bloodmage Lynnore.
accept 2601
goto 1419 50.80 14.30

step
note Take Vulture's Vigor from Bloodmage Lynnore.
accept 2603
goto 1419 50.80 14.30

step
note Kill Snickerfang hyenas for three jowls, boars for two lungs, and scorpoks for one pincer.
collect 2581
goto 1419 48.00 36.00

step
note Kill boars for three lungs, scorpoks for two pincers, and basilisks for one brain.
collect 2583
goto 1419 52.00 32.00 Scorpok Pincer, Blasted Boar Lung
also 1419 45.17 28.15 Basilisk Brain, Scorpok Pincer, Blasted Boar Lung
also 1419 45.99 20.36 Basilisk Brain, Scorpok Pincer
also 1419 60.16 38.34 Basilisk Brain, Scorpok Pincer, Blasted Boar Lung

step
note Kill scorpoks for three pincers, vultures for two gizzards, and boars for one lung.
collect 2585
goto 1419 50.00 40.00 Vulture Gizzard, Scorpok Pincer, Blasted Boar Lung
also 1419 55.20 36.60 Vulture Gizzard, Scorpok Pincer, Blasted Boar Lung
also 1419 54.80 44.40 Vulture Gizzard, Scorpok Pincer, Blasted Boar Lung

step
note Kill Redstone basilisks for ten brains and vultures for two gizzards.
collect 2601
goto 1419 55.50 30.50 Basilisk Brain, Vulture Gizzard
also 1419 60.16 38.34 Basilisk Brain, Vulture Gizzard
also 1419 45.99 20.36 Basilisk Brain, Vulture Gizzard
also 1419 45.17 28.15 Basilisk Brain

step
note Kill bonepickers and black slayers for ten gizzards, and Snickerfang hyenas for two jowls.
collect 2603
goto 1419 56.00 36.00 Vulture Gizzard, Snickerfang Jowl
also 1419 54.80 44.40 Vulture Gizzard, Snickerfang Jowl
also 1419 60.40 27.00 Vulture Gizzard

step
note Return the jowls, lungs, and pincer to Bloodmage Drazial.
turnin 2581
goto 1419 50.70 14.20

step
note Return the lungs, pincers, and brain to Bloodmage Drazial.
turnin 2583
goto 1419 50.70 14.20

step
note Return the pincers, gizzards, and lung to Bloodmage Drazial.
turnin 2585
goto 1419 50.70 14.20

step
note Return the brains and gizzards to Bloodmage Lynnore.
turnin 2601
goto 1419 50.80 14.30

step
note Return the gizzards and jowls to Bloodmage Lynnore.
turnin 2603
goto 1419 50.80 14.30

step
note Report the Weathered Etching from Searing Gorge to Bloodmage Lynnore.
turnin 81900
goto 1419 50.80 14.30

step
note Take Chains That Bind from Bloodmage Lynnore.
accept 81917
goto 1419 50.80 14.30

step
note Kill Shadowsworn southeast of Lynnore for five Infernal Chain Links.
collect 81917
goto 1419 64.50 33.30

step
note Return the chain links to Bloodmage Lynnore.
turnin 81917
goto 1419 50.80 14.30

step
note Take Brought to Heel from Lynnore.
group
after 81917
optional
accept 81919
goto 1419 50.80 14.30

step
note Lasso and kill Calefactus the Unleashed, then loot the Fel Lifeblood. Bring a group.
collect 81919
goto 1419 48.80 39.10

step
note Return Calefactus's fel lifeblood to Lynnore.
turnin 81919
goto 1419 50.80 14.30

step
only Alliance
note Take Deflective Surface from Bernie Heisten at Nethergarde Keep.
optional
accept 87295
goto 1419 63.40 16.80

step
only Alliance
note Kill Redstone basilisks and crystalhides for ten Redstone Basilisk Scales.
collect 87295
goto 1419 55.50 30.50
also 1419 60.94 27.83
also 1419 60.16 38.34
also 1419 46.52 51.06

step
only Alliance
note Return the scales to Bernie Heisten.
turnin 87295
goto 1419 63.40 16.80

step
only Horde
note Use the Carved Stone Trinket in your bags to start Memories of Rockard.
drop 280390
accept 87451

step
only Horde
note Carry the Carved Stone Trinket to Dispatch Commander Ruag in Stonard.
turnin 87451
goto 1435 47.80 55.00

step
only Alliance
note Report to Lieutenant Connar at Nethergarde Keep.
turnin 96797
goto 1419 66.10 19.40

step
only Alliance
note Take Into the Darkness from Lieutenant Connar.
optional
accept 96798
goto 1419 66.10 19.40

step
only Alliance
note Find Sergeant Danneth in the Serpent's Coil caverns southeast of Nethergarde.
turnin 96798
goto 1419 66.70 31.70

step
only Alliance
note Take Escaping the Shadows from Sergeant Danneth.
after 96798
optional
accept 96811
goto 1419 66.70 31.70

step
only Alliance
note Escort Sergeant Danneth out of the Serpent's Coil and back to Nethergarde.
quest 96811
goto 1419 66.10 19.40

step
only Alliance
note Report Danneth's return to Lieutenant Connar.
turnin 96811
goto 1419 66.10 19.40

step
only Alliance
note Take A Heavy Responsibility from Lieutenant Connar.
after 96811
optional
accept 96799
goto 1419 66.10 19.40

step
only Alliance
note Speak with Sergeant Danneth at Nethergarde.
turnin 96799
goto 1419 65.20 15.30

step
only Alliance
note Take Thicker Than Water from Sergeant Danneth.
after 96799
optional
accept 96812
goto 1419 65.20 15.30

step
only Alliance
note Return to Orphan Matron Aria in Dalaran and report Danneth's intent.
turnin 96812
goto 1416 21.60 73.20

step
note Take To Serve Kum'isha from Kum'isha the Collector.
accept 2521
goto 1419 51.70 35.60

step
note Kill creatures in the Blasted Lands until one drops a Flawless Draenethyst Sphere.
tip The sphere is very rare. Look for it while you do other work here.
collect 2521
goto 1419 48.00 36.00

step
note Return the flawless sphere to Kum'isha the Collector.
turnin 2521
goto 1419 51.70 35.60

step
note Take Everything Counts In Large Amounts from Kum'isha the Collector.
accept 3501
goto 1419 51.70 35.60

step
note Kill creatures in the Blasted Lands until one drops an Imperfect Draenethyst Fragment.
collect 3501
goto 1419 48.00 36.00

step
note Return the imperfect fragments to Kum'isha.
turnin 3501
goto 1419 51.70 35.60

step
only Alliance
note Take Petty Squabbles from Ambassador Ardalan at Nethergarde Keep.
accept 2783
goto 1419 67.60 19.30

step
only Alliance
note Speak with the Fallen Hero of the Horde.
turnin 2783
goto 1435 34.20 66.00

step
only Horde
note Take Fall From Grace from the Fallen Hero of the Horde.
accept 2784
goto 1435 34.20 66.00

step
only Horde
note Sit through the Fallen Hero's Fall From Grace tale.
quest 2784
goto 1435 34.20 66.00

step
only Horde
note Finish Fall From Grace with the Fallen Hero.
turnin 2784
goto 1435 34.20 66.00

step
only Horde
note Take The Disgraced One from the Fallen Hero.
after 2784
optional
accept 2621
goto 1435 34.20 66.00

step
only Horde
note Report the Fallen Hero to Dispatch Commander Ruag in Stonard.
turnin 2621
goto 1435 47.80 55.00

step
only Horde
note Take The Missing Orders from Dispatch Commander Ruag.
after 2621
optional
accept 2622
goto 1435 47.80 55.00

step
only Horde
note Speak with Bengor in the Stonard inn about the missing orders.
turnin 2622
goto 1435 45.00 57.40

step
only Horde
note Take The Swamp Talker from Bengor.
after 2622
optional
accept 2623
goto 1435 45.00 57.40

step
only Horde
note Kill the Swamp Talker in Stagalbog cave east of Stonard and take the Warchief's Orders.
collect 2623
via 1435 66.37 76.54 Stagalbog Cave
goto 1435 62.40 84.60

step
only Horde
note Return the Swamp Talker's orders to the Fallen Hero.
turnin 2623
goto 1435 34.20 66.00

step
note Take A Tale of Sorrow from the Fallen Hero.
accept 2801
goto 1435 34.20 66.00

step
note Speak with the Fallen Hero again to hear A Tale of Sorrow.
speak
quest 2801
goto 1435 34.20 66.00

step
note Speak with the Fallen Hero again.
turnin 2801
goto 1435 34.20 66.00

step
note Take The Stones That Bind Us from the Fallen Hero.
after 2801
accept 2681
goto 1435 34.20 66.00

step
note Free nine Servants of Razelikh and three each of Sevine, Allistarj, and Grol. Bring a group.
tip Shatter the binding stones to free them, and stay close to the stones.
group
kill 2681
goto 1419 54.90 48.90 Servant of Razelikh
also 1419 41.22 14.43 Servant of Grol
also 1419 64.37 34.25 Servant of Allistarj
also 1419 41.00 40.10 Servant of Sevine

step
note Tell the Fallen Hero that the servants are free.
turnin 2681
goto 1435 34.20 66.00

step
note Take Heroes of Old from the Fallen Hero.
after 2681
accept 2702
goto 1435 34.20 66.00

step
note Speak with Corporal Thund Splithoof at the monument.
turnin 2702
goto 1435 33.40 66.00

step
note Take the next part of Heroes of Old from Corporal Thund Splithoof.
after 2702
accept 2701
goto 1435 33.40 66.00

step
note Open the Spectral Lockbox beside Corporal Thund Splithoof.
quest 2701
goto 1435 33.50 66.00

step
note Claim your reward from the Spectral Lockbox.
turnin 2701
goto 1435 33.40 66.00

step
note Take Kirith from the Fallen Hero.
after 2701
accept 2721
goto 1435 34.20 66.00

step
note Find the Spirit of Kirith in the Blasted Lands.
turnin 2721
goto 1419 68.40 31.20

step
note Take The Cover of Darkness from the Spirit of Kirith.
after 2721
accept 2743
goto 1419 68.40 31.20

step
note Tell the Fallen Hero what Kirith said.
turnin 2743
goto 1435 34.20 66.00

step
note Take The Demon Hunter from the Fallen Hero.
after 2743
accept 2744
goto 1435 34.20 66.00

step
note Find Loramus Thalipedes on the islands of Azshara.
quest 2744
goto 1447 60.80 66.40

step
note Speak with Loramus Thalipedes again.
turnin 2744
goto 1447 60.80 66.40

step
note Take Loramus from Loramus Thalipedes.
after 2744
accept 3141
goto 1447 60.80 66.40

step
note Listen to Loramus's story, then speak with him again.
speak
quest 3141
goto 1447 60.80 66.40

step
note Speak with Loramus again.
turnin 3141
goto 1447 60.80 66.40

step
note Take Breaking the Ward from Loramus Thalipedes.
after 3141
accept 3508
goto 1447 60.80 66.40

step
note Wait for Loramus to finish his spell, then speak with him again.
turnin 3508
goto 1447 60.80 66.40

step
note Take The Name of the Beast from Loramus Thalipedes.
after 3508
accept 3509
goto 1447 60.80 66.40

step
note Speak with Lord Arkkoroc in Azshara about Razelikh's true name.
turnin 3509
goto 1447 77.20 42.80

step
note Take the next part of The Name of the Beast from Lord Arkkoroc.
group
after 3509
accept 3510
goto 1447 77.20 42.80

step
note Recover Hetaera's three heads.
collect 3510
goto 1447 56.70 44.80

step
note Return the three heads to Lord Arkkoroc.
turnin 3510
goto 1447 77.20 42.80

step
note Take the last part of The Name of the Beast from Lord Arkkoroc.
after 3510
accept 3511
goto 1447 77.20 42.80

step
note Carry Hetaera's Blood back to Loramus Thalipedes.
turnin 3511
goto 1447 60.80 66.40

step
note Take Azsharite from Loramus Thalipedes.
after 3511
accept 3602
goto 1447 60.80 66.40

step
note Use Loramus's felhound tracker kit and recover twenty Crystallized Azsharite and both notes.
collect 3602
goto 1447 52.30 85.30
also 1447 60.13 86.56
also 1447 59.95 79.95

step
note Return the azsharite and the notes to Loramus Thalipedes.
turnin 3602
goto 1447 60.80 66.40

step
note Take The Formation of Felbane from Loramus Thalipedes.
after 3602
accept 3621
goto 1447 60.80 66.40

step
note Deliver Loramus's shipment to Galvan the Ancient in Stranglethorn.
turnin 3621
goto 1434 50.60 20.50

step
note Take Enchanted Azsharite Fel Weaponry from Galvan the Ancient.
after 3621
accept 3625
goto 1434 50.60 20.50

step
note Wait for Galvan the Ancient to finish forging, then speak with him again.
quest 3625
goto 1434 50.60 20.50

step
note Speak with Galvan again.
turnin 3625
goto 1434 50.60 20.50

step
note Take Return to the Blasted Lands from Galvan the Ancient.
after 3625
accept 3626
goto 1434 50.60 20.50

step
note Return to the Fallen Hero with the finished weapon.
turnin 3626
goto 1435 34.20 66.00

step
note Take Uniting the Shattered Amulet from the Fallen Hero.
group
after 3626
accept 3627
goto 1435 34.20 66.00

step
note Defeat Allistarj, Grol, and Sevine with the prepared weapon and recover the three amulets.
collect 3627
goto 1419 66.69 29.24 Amulet of Allistarj
also 1419 42.57 13.01 Amulet of Grol
also 1419 40.75 29.97 Amulet of Sevine
each

step
note Return the three amulets to the Fallen Hero.
turnin 3627
goto 1435 34.20 66.00

step
note Take You Are Rakh'likh, Demon from the Fallen Hero. Bring a group.
group
after 3627
accept 3628
goto 1435 34.20 66.00

step
note Use the teleport runes and the Ward of the Defiler at the altar, then summon Razelikh.
quest 3628
goto 1419 54.20 35.80

step
note Recover Razelikh's severed horn after the fight.
collect 3628
goto 1419 47.64 29.83

step
note Take Razelikh's severed horn to the Fallen Hero.
turnin 3628
goto 1435 34.20 66.00

step
note The Blasted Lands work is done. The last work on Mount Hyjal is next.
tip Fly to Everlook, then on to Bluebell in the Tainted Foothills.
confirm
]],
})
