-- Original Alliance Hinterlands guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1425 The Hinterlands, 1419 Blasted Lands, 1434 Stranglethorn, 1438 Teldrassil.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "hinterlands-alliance",
	title = "The Hinterlands (Alliance)",
	minLevel = 40,
	maxLevel = 50,
	only = "Alliance",
	next = "tanaris-alliance",
	text = [[
# Original Trailstone route for Alliance entering the Hinterlands.
guide The Hinterlands (Alliance)
level 40 50
fits 44
only Alliance
next tanaris-alliance

step
only Alliance
note Fly to Aerie Peak. The gryphon master stands beside the roost cave.
tip Bind at Innkeeper Thulfram. Truk Wildbeard repairs in town.
fly 1425 11.10 46.10
goto 1425 14.40 48.00

step
only Alliance
note Take Treaty Obligations from Tove Redstone in Wildhammer Keep.
accept 86615
goto 1425 11.80 46.80

step
only Alliance
note Pick up the satchel in the keep inn, in the steam-tank room between the two tanks.
collect 86615
goto 1425 13.45 42.52

step
only Alliance
note Return the satchel to Tove Redstone.
turnin 86615
goto 1425 11.80 46.80

step
only Alliance
note Take Fledgling Rescue from Gryphon Master Talonaxe.
accept 86620
goto 1425 9.80 44.40

step
only Alliance
note Collect six lost gryphon eggs at the bases of the trees around Aerie Peak.
collect 86620
goto 1425 12.40 47.60

step
only Alliance
note Return the eggs to Talonaxe.
turnin 86620
goto 1425 9.80 44.40

step
only Alliance
note Take To The Hinterlands from Brohann Caskbelly in Stormwind.
optional
accept 1449
goto 1453 69.45 40.40

step
only Alliance
note Bring Brohann's request to Falstad Wildhammer at Aerie Peak.
turnin 1449
goto 1425 11.80 46.80

step
only Alliance
note Take Gryphon Master Talonaxe from Falstad Wildhammer.
after 1449
accept 1450
goto 1425 11.80 46.80

step
only Alliance
note Speak with Gryphon Master Talonaxe inside the aviary.
turnin 1450
goto 1425 9.80 44.40

step
only Alliance
note Take Rhapsody Shindigger from Gryphon Master Talonaxe.
after 1450
accept 1451
goto 1425 9.80 44.40

step
only Alliance
note Find Rhapsody Shindigger at his brew camp east of Aerie Peak.
turnin 1451
goto 1425 26.80 48.40

step
only Alliance
note Take Rhapsody's Kalimdor Kocktail from Rhapsody Shindigger.
after 1451
accept 1452
goto 1425 26.80 48.40

step
only Alliance
note Collect three Roc Gizzards in Tanaris, and three Ironfur Livers and three Groddoc Livers in Feralas.
tip Keep Rhapsody's Kalimdor Kocktail in the log until Tanaris and Feralas are done.
goto 1425 26.80 48.40

step
only Alliance
note Take Favored of Elune? from Erelas Ambersky in Rut'theran Village.
opens 42
accept 3661
goto 1438 55.40 92.00

step
only Alliance
note Pick up fifteen Wildkin Feathers from the ground in the central hills.
collect 3661
goto 1425 36.20 52.80

step
only Alliance
note Return the feathers to Erelas at Rut'theran.
turnin 3661
goto 1438 55.40 92.00

step
only Alliance
note Take Skulk Rock Clean-up and Troll Necklace Bounty from Fraggar Thundermantle.
accept 2877
accept 2880
keep 9259 5 quiet
goto 1425 14.80 44.60

step
only Alliance
note Take Witherbark Cages from Gryphon Master Talonaxe.
accept 2988
goto 1425 9.80 44.50

step
only Alliance
note Check the first two cages at Zun'watha.
quest 2988
goto 1425 23.30 58.80

step
only Alliance
note Check the third cage at Hiri'watha.
quest 2988
goto 1425 32.00 57.30

step
only Alliance
note Return to Gryphon Master Talonaxe and report on the cages.
turnin 2988
goto 1425 9.80 44.50

step
only Alliance
note Take The Altar of Zul from Gryphon Master Talonaxe.
after 2988
accept 2989
goto 1425 9.80 44.50

step
only Alliance
note Take Repurposed Totems from Farseer Maret Firetend north of the keep.
opens 45
accept 86616
goto 1425 14.40 42.60

step
only Alliance
note Kill ten Green Sludges and ten Jade Oozes at Skulk Rock.
kill 2877
goto 1425 48.80 51.10

step
only Alliance
note Kill Witherbark trolls for five tribal necklaces.
collect 2880
goto 1425 46.13 64.37

step
only Alliance
note Return the cleanup and the necklaces to Fraggar.
turnin 2877
turnin 2880
goto 1425 14.80 44.60

step
only Alliance
note Walk to the top of the Altar of Zul.
tip The elites there are dangerous; a group is safer.
group
quest 2989
goto 1425 48.80 68.40

step
only Alliance
note Pick up twelve Vilebranch totems from the ground around the Altar of Zul.
tip Soothsayers drop them too, but less often.
collect 86616
goto 1425 48.80 68.40

step
only Alliance
note Return the totems to Farseer Maret Firetend.
turnin 86616
goto 1425 14.40 42.60

step
only Alliance
note Return to Gryphon Master Talonaxe and tell him what you saw at the altar.
turnin 2989
goto 1425 9.80 44.50

step
only Alliance
note Take Thadius Grimshade from Gryphon Master Talonaxe.
after 2989
accept 2990
goto 1425 9.80 44.50

step
only Alliance
note Deliver the feather to Thadius Grimshade in the mage tower at Nethergarde Keep.
turnin 2990
goto 1419 66.90 19.50

step
only Alliance
note Take Nekrum's Medallion from Thadius Grimshade.
group
after 2990
accept 2991
goto 1419 66.90 19.50

step
only Alliance
note Bring a group into Zul'Farrak and kill Nekrum Gutchewer for Nekrum's Medallion.
collect 2991
goto 1446 38.70 19.90

step
only Alliance
note Return the medallion and wait while Grimshade performs the divination.
turnin 2991
goto 1419 66.90 19.50

step
only Alliance
note Take The Divination from Thadius Grimshade.
after 2991
accept 2992
goto 1419 66.90 19.50

step
only Alliance
note Wait for Thadius Grimshade to finish the ritual, then speak with him.
quest 2992
goto 1419 66.90 19.50

step
only Alliance
note Speak with Thadius Grimshade again.
turnin 2992
goto 1419 66.90 19.50

step
only Alliance
note Take Return to the Hinterlands from Thadius Grimshade.
after 2992
accept 2993
goto 1419 66.90 19.50

step
only Alliance
note Return to Gryphon Master Talonaxe at Aerie Peak.
turnin 2993
goto 1425 9.80 44.50

step
only Alliance
note Take Saving Sharpbeak from Gryphon Master Talonaxe.
group
after 2993
accept 2994
goto 1425 9.80 44.50

step
only Alliance
note Climb Jintha'Alor and kill Vile Priestess Hexx for the cage key.
collect 2994
goto 1425 53.38 67.11

step
only Alliance
note Free Sharpbeak from the cage on the ridge.
quest 2994
goto 1425 53.40 67.10

step
only Alliance
note Return Sharpbeak's rescue to Talonaxe.
turnin 2994
goto 1425 9.80 44.50

step
only Alliance
note Use the OOX-09/HL Distress Beacon in your bags to start Find OOX-09/HL!
opens 43
drop 8704
accept 485

step
only Alliance
note Restore OOX-09/HL near Skulk Rock.
turnin 485
goto 1425 49.40 37.70

step
only Alliance
note Take Rescue OOX-09/HL from the homing robot.
after 485
optional
opens 43
accept 836
goto 1425 49.40 37.70

step
only Alliance
note Escort OOX-09/HL to the Overlook Cliffs shore.
quest 836
goto 1425 86.30 59.00

step
only Alliance
note Report the robot rescue to Oglethorpe Obnoticus in Booty Bay.
turnin 836
goto 1434 28.30 76.40

step
only Alliance
note The Hinterlands are done. Tanaris is the next Alliance map.
tip Fly to Gadgetzan if the path is known, or fly to Theramore and ride south. Zul'Farrak sits northwest of Gadgetzan.
confirm
]],
})
