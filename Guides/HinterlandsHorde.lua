-- Original Horde Hinterlands guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1425 The Hinterlands, 1454 Orgrimmar, 1458 Undercity, 1434 Stranglethorn, 1424 Hillsbrad, 1411 Durotar, 1435 Swamp of Sorrows.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "hinterlands-horde",
	title = "The Hinterlands (Horde)",
	minLevel = 40,
	maxLevel = 50,
	only = "Horde",
	next = "tanaris-horde",
	text = [[
# Original Trailstone route for Horde entering the Hinterlands.
guide The Hinterlands (Horde)
level 40 50
fits 45
only Horde
next tanaris-horde

step
only Horde
note Take Ripple Recovery from Dran Droffers in Orgrimmar.
optional
opens 42
accept 649
goto 1454 59.40 36.80

step
only Horde
note Speak with Malton Droffers.
turnin 649
goto 1454 59.50 36.40

step
only Horde
note Take Ripple Recovery from Malton Droffers.
opens 42
after 649
accept 650
goto 1454 59.50 36.40

step
only Horde
note Fly to Revantusk Village. The flight master stands on the east path.
tip Bind at Lard. Smith Slagtree repairs in the village.
fly 1425 81.70 81.90
goto 1425 78.30 79.50

step
only Horde
note Take Stalking the Stalkers, Hunt the Savages, and Avenging the Fallen from Huntsman Markhor.
opens 44
accept 7828
accept 7829
accept 7830
goto 1425 79.10 79.60

step
only Horde
note Take Vilebranch Hooligans from Smith Slagtree.
opens 44
accept 7839
goto 1425 77.30 80.00

step
only Horde
note Take Cannibalistic Cousins from Mystic Yayo'jin.
opens 44
accept 7844
goto 1425 78.80 78.40

step
only Horde
note Take Message to the Wildhammer from Otho Moji'ko.
opens 44
accept 7841
goto 1425 79.40 79.10

step
only Horde
note Take Lard Lost His Lunch from Lard.
opens 44
accept 7840
goto 1425 78.20 81.30

step
only Horde
note Take Gammerita, Mon! and Snapjaws, Mon! from Katoom the Angler.
opens 44
accept 7816
accept 7815
goto 1425 80.30 81.50

step
only Horde
note Take both bounties from the Revantusk wanted board.
group
opens 46
accept 7861
accept 7862
goto 1425 79.00 79.20

step
only Horde
note Take Witch Doctor Ti'ik from Qujo in Revantusk Village.
opens 45
accept 98203
goto 1425 78.00 77.80

step
only Horde
note Find Gilveradin Sunchaser near Quel'Danil Lodge.
turnin 650
goto 1425 26.60 48.50

step
only Horde
note Take A Sticky Situation from Gilveradin Sunchaser.
opens 42
after 650
accept 77
goto 1425 26.60 48.50

step
only Horde
note Collect ten bottles of Honey Ripple from the crates around Skulk Rock.
collect 77
goto 1425 45.56 41.12

step
only Horde
note Return the bottles to Gilveradin Sunchaser.
turnin 77
goto 1425 26.60 48.50

step
only Horde
note Take Ripple Delivery from Gilveradin Sunchaser.
opens 42
after 77
accept 81
goto 1425 26.60 48.50

step
only Horde
note Take Venom Bottles from a bottle on a table in the Witherbark camps.
tip Zun'watha is the closest village.
accept 2933
goto 1425 23.30 58.80

step
only Horde
note Carry the Venom Bottle to Apothecary Lydon in Tarren Mill.
turnin 2933
goto 1424 61.40 19.20

step
only Horde
note Take Undamaged Venom Sac from Apothecary Lydon.
after 2933
accept 2934
goto 1424 61.40 19.20

step
only Horde
note Kill Witherbark Broodguards near Shadra'Alor until one drops an undamaged venom sac.
collect 2934
goto 1425 33.60 75.20

step
only Horde
note Return the venom sac to Apothecary Lydon.
turnin 2934
goto 1424 61.40 19.20

step
only Horde
note Take Consult Master Gadrin from Apothecary Lydon.
after 2934
accept 2935
goto 1424 61.40 19.20

step
only Horde
note Speak with Master Gadrin in Sen'jin Village about the Witherbark venom.
turnin 2935
goto 1411 55.90 74.20

step
only Horde
note Take The Spider God from Master Gadrin.
after 2935
accept 2936
goto 1411 55.90 74.20

step
only Horde
note Deliver the packed barrel to Dran Droffers in Orgrimmar.
turnin 81
goto 1454 59.40 36.80

step
only Horde
note Bring a group into Zul'Farrak and read the Tablet of Theka.
quest 2936
goto 1446 38.70 19.90

step
only Horde
note Tell Master Gadrin the name of the spider god.
turnin 2936
goto 1411 55.90 74.20

step
only Horde
note Take Summoning Shadra from Master Gadrin.
after 2936
optional
accept 2937
goto 1411 55.90 74.20

step
only Horde
note Kill Shadra at the altar of Shadra'Alor and loot her venom.
collect 2937
goto 1425 33.80 73.00

step
only Horde
note Bring Shadra's venom to Apothecary Lydon in Tarren Mill.
turnin 2937
goto 1424 61.44 19.06

step
only Horde
note Take Venom to the Undercity from Apothecary Lydon.
after 2937
optional
accept 2938
goto 1424 61.44 19.06

step
only Horde
note Deliver Faranell's Parcel to Master Apothecary Faranell in the Undercity.
turnin 2938
goto 1458 48.40 69.40

step
only Horde
note Fly back to Revantusk, then kill Silvermane stalkers and howlers in the central hills.
kill 7828
goto 1425 53.20 48.10 Silvermane Stalker
also 1425 47.81 59.04 Silvermane Howler, Silvermane Stalker
also 1425 40.57 64.19 Silvermane Howler
also 1425 42.53 46.28 Silvermane Howler

step
only Horde
note Kill twenty Savage Owlbeasts in the same central hills.
kill 7829
goto 1425 49.80 52.40

step
only Horde
note Kill a Razorbeak Skylord and loot its plume.
collect 7830
goto 1425 53.20 48.10

step
only Horde
note Return the three hunts to Markhor.
turnin 7828
turnin 7829
turnin 7830
goto 1425 79.10 79.60

step
only Horde
note Kill Witch Doctor Ti'ik in the cave west of Hiri'watha and loot his head.
collect 98203
goto 1425 24.60 65.50

step
only Horde
note Return Ti'ik's head to Qujo.
turnin 98203
goto 1425 78.00 77.80

step
only Horde
note Kill Vilebranch scalpers and soothsayers at the river camps and around the Altar of Zul.
kill 7844
goto 1425 50.58 65.89 Vilebranch Soothsayer, Vilebranch Scalper
also 1425 71.92 48.45 Vilebranch Soothsayer, Vilebranch Scalper
also 1425 66.84 44.07 Vilebranch Soothsayer, Vilebranch Scalper

step
only Horde
note Find Slagtree's tools in a small pail at the Vilebranch camps or on top of Skulk Rock.
collect 7839
goto 1425 66.40 44.80
also 1425 71.00 48.60

step
only Horde
note Return the cousins hunt to Mystic Yayo'jin.
turnin 7844
goto 1425 78.80 78.25

step
only Horde
note Bring the tools to Smith Slagtree.
turnin 7839
goto 1425 77.23 80.13

step
only Horde
note Kill Highvale outrunners, scouts, marksmen, and rangers at Quel'Danil Lodge.
kill 7841
goto 1425 31.90 51.60

step
only Horde
note Return to Otho Moji'ko and report on Quel'Danil Lodge.
turnin 7841
goto 1425 79.40 79.10

step
only Horde
note Take Another Message to the Wildhammer from Otho Moji'ko.
opens 44
after 7841
accept 7842
keep 4589 10 quiet
goto 1425 79.40 79.10

step
only Horde
note Kill gryphons near Quel'Danil Lodge for ten Long Elegant Feathers.
kill 7842
goto 1425 29.50 47.80

step
only Horde
note Return the feathers to Otho Moji'ko.
turnin 7842
goto 1425 79.40 79.10

step
only Horde
note Take The Final Message to the Wildhammer from Otho Moji'ko.
opens 44
after 7842
accept 7843
goto 1425 79.40 79.10

step
only Horde
note Plant the Final Message by the well in Aerie Peak.
quest 7843
goto 1425 14.00 48.00

step
only Horde
note Tell Otho Moji'ko the message is planted.
turnin 7843
goto 1425 79.40 79.10

step
only Horde
note Kill the Vilebranch Kidnapper on the island north of Revantusk and loot Lard's lunch.
collect 7840
goto 1425 84.50 41.20

step
only Horde
note Return Lard's lunch.
turnin 7840
goto 1425 78.20 81.30

step
only Horde
note Kill Gammerita among the turtles on the east coast and loot Katoom's lure.
group
collect 7816
goto 1425 79.20 54.40

step
only Horde
note Kill fifteen Saltwater Snapjaws on the same beach.
kill 7815
goto 1425 79.20 54.40

step
only Horde
note Return Gammerita and the snapjaw count to Katoom.
turnin 7816
turnin 7815
goto 1425 80.30 81.50

step
only Horde
note Take Rin'ji is Trapped! from Rin'ji in Quel'Danil Lodge.
opens 42
accept 2742
goto 1425 30.70 47.00

step
only Horde
note Escort Rin'ji out of Quel'Danil Lodge.
quest 2742
goto 1425 30.70 47.00

step
only Horde
note Find Rin'ji's hidden secret on the Overlook Cliffs.
quest 2742
goto 1425 86.30 59.00

step
only Horde
note Open Rin'ji's hidden secret on the Overlook Cliffs.
turnin 2742
goto 1425 86.30 59.01

step
only Horde
note Take Rin'ji's Secret where he left it. Oran Snakewrithe in Undercity will want it later.
opens 42
after 2742
accept 2782
goto 1425 86.30 59.01

step
only Horde
note Use the OOX-09/HL Distress Beacon in your bags to start Find OOX-09/HL!
opens 43
drop 8704
accept 485

step
only Horde
note Restore OOX-09/HL near Skulk Rock.
turnin 485
goto 1425 49.40 37.70

step
only Horde
note Take Rescue OOX-09/HL from the homing robot.
after 485
optional
opens 43
accept 836
goto 1425 49.40 37.70

step
only Horde
note Escort OOX-09/HL to the Overlook Cliffs shore.
quest 836
goto 1425 86.30 59.00

step
only Horde
note Report the rescue to Oglethorpe in Booty Bay.
turnin 836
goto 1434 28.30 76.40

step
only Horde
note Take Kidnapped Elder Torntusk! from Primal Torntusk.
opens 46
accept 7845
goto 1425 78.20 81.20

step
only Horde
note Climb Jintha'Alor. Speak with Elder Torntusk on the altar.
turnin 7845
goto 1425 59.70 78.00

step
only Horde
note Take Recover the Key! from Elder Torntusk.
group
opens 46
after 7845
accept 7846
goto 1425 59.70 78.00

step
only Horde
note Kill Hitah'ya the Keeper in the cave behind the altar and loot the shackle key.
collect 7846
via 1425 58.61 79.19 Altar cave
goto 1425 57.10 86.20

step
only Horde
note Bring the key to Elder Torntusk and free him.
turnin 7846
goto 1425 59.70 78.00

step
only Horde
note Take Return to Primal Torntusk from Elder Torntusk.
opens 46
after 7846
accept 7847
goto 1425 59.70 78.00

step
only Horde
note Kill Vile Priestess Hexx and twenty Aman'zasi Guards at the top of Jintha'Alor.
kill 7861
goto 1425 59.50 79.10

step
only Horde
note Kill Vilebranch berserkers, shadow hunters, blood drinkers, and soul eaters in upper Jintha'Alor.
kill 7862
goto 1425 58.80 78.40 Vilebranch Soul Eater, Vilebranch Blood Drinker
also 1425 64.56 70.54 Vilebranch Berserker, Vilebranch Soul Eater, Vilebranch Shadow Hunter, Vilebranch Blood Drinker
also 1425 66.12 79.93 Vilebranch Soul Eater, Vilebranch Shadow Hunter, Vilebranch Blood Drinker
also 1425 60.79 65.61 Vilebranch Berserker, Vilebranch Soul Eater, Vilebranch Shadow Hunter, Vilebranch Blood Drinker

step
only Horde
note Return the rescue and both bounties to Primal Torntusk.
turnin 7847
turnin 7861
turnin 7862
goto 1425 78.20 81.20

step
only Horde
note Deliver Fel'zerul's artifact bundle to the Atal'ai Exile.
turnin 1429
goto 1425 33.60 75.20

step
only Horde
note Take Return to Fel'zerul from the Atal'ai Exile.
optional
accept 1444
goto 1425 33.60 75.20

step
only Horde
note Report the exile's findings to Fel'zerul in Stonard.
turnin 1444
goto 1435 48.00 55.00

step
only Horde
note The Hinterlands are done. Tanaris is the next Horde map.
tip Fly to Gadgetzan if the path is known, or fly to Hammerfall and ride west. Zul'Farrak sits northwest of Gadgetzan.
confirm
]],
})
