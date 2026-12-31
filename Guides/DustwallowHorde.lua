-- Original Horde Dustwallow guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1445 Dustwallow Marsh, 1413 The Barrens, 1418 Badlands, 1434 Stranglethorn, 1454 Orgrimmar, 1456 Thunder Bluff.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "dustwallow-horde",
	title = "Dustwallow Marsh (Horde)",
	minLevel = 35,
	maxLevel = 42,
	only = "Horde",
	next = "shendralas",
	text = [[
# Original Trailstone route for Horde entering Dustwallow Marsh.
guide Dustwallow Marsh (Horde)
level 35 42
only Horde
next shendralas

step
only Horde
note Fly to Brackenwall Village if the path is known. Otherwise fly to the Crossroads and ride east into Dustwallow.
fly 1445 35.60 31.80
goto 1445 35.60 31.80

step
only Horde
note Take the Brackenwall flight path from Shardi.
tip Brackenwall has no inn. Bind in Ratchet if you need a hearth. Krak repairs by the flight tower.
path
goto 1445 35.60 31.80

step
only Horde
note Take the quests from Overlord Mok'Morokk, Tharg, and Draz'Zilb in Brackenwall.
opens 38
accept 1166
accept 1168
accept 1169
goto 1445 36.30 31.50

step
only Horde
note Take Theramore Spies from Nazeer Bloodpike.
accept 1201
goto 1445 35.20 30.70

step
only Horde
note Find Krog in Brackenwall. He takes the clues from Shady Rest Inn later.
goto 1445 36.40 31.80

step
only Horde
note Kill Theramore Infiltrators on the islands and in the tent camps east of Brackenwall.
tip They are stealthed.
kill 1201
goto 1445 41.00 26.00

step
only Horde
note Return Theramore Spies to Nazeer Bloodpike.
turnin 1201
goto 1445 35.20 30.70

step
only Horde
note Take the docks search from Nazeer Bloodpike.
after 1201
accept 1202
goto 1445 35.20 30.70

step
only Horde
note Take the Captain's Documents from the footlocker underwater at Theramore's eastern dock.
tip Swim around the isle. The footlocker sits by a piling.
collect 1202
goto 1445 71.00 51.00

step
only Horde
note Return the Captain's Documents to Nazeer.
turnin 1202
goto 1445 35.20 30.70

step
only Horde
note Take The Lost Report from the loose dirt in the yard at Swamplight Manor.
accept 1238
goto 1445 55.60 26.20

step
only Horde
note Take Soothing Spices from Swamp Eye Jarl.
tip He wants three. Ratchet or Theramore sells them.
accept 1218
keep 3713 3 quiet
goto 1445 55.40 26.30

step
only Horde
note Give Jarl the spices.
turnin 1218
goto 1445 55.40 26.30

step
only Horde
note Take Jarl Needs Eyes from Swamp Eye Jarl.
after 1218
accept 1206
goto 1445 55.40 26.30

step
only Horde
note Kill Darkmist spiders around Darkmist Cavern, north of Brackenwall, and loot their eyes.
collect 1206
goto 1445 35.00 23.00

step
only Horde
note Return the spy report to Nazeer Bloodpike.
turnin 1238
goto 1445 35.20 30.70

step
only Horde
note Take The Severed Head from the same loose dirt.
after 1238
accept 1239
goto 1445 55.60 26.20

step
only Horde
note Return the head to Nazeer Bloodpike.
turnin 1239
goto 1445 35.20 30.70

step
only Horde
note Take The Troll Witchdoctor from Nazeer Bloodpike.
after 1239
accept 1240
goto 1445 35.20 30.70

step
only Horde
note Take Hungry! from Mudcrush Durtfeet, south of Brackenwall.
accept 1177
goto 1445 35.00 38.00

step
only Horde
note Kill Mirefin murlocs at the pond north of Swamplight Manor and loot their heads.
collect 1177
goto 1445 56.00 22.00

step
only Horde
note Return the heads to Mudcrush.
turnin 1177
goto 1445 35.00 38.00

step
only Horde
note Take Deadmire from Melor Stonehoof in Thunder Bluff.
accept 1205
goto 1456 61.54 80.92

step
only Horde
note Kill Deadmire near the southern ponds and take his tooth.
collect 1205
goto 1445 47.00 55.00

step
only Horde
note Return the eyes to Jarl.
turnin 1206
goto 1445 55.40 26.30

step
only Horde
note Carry the defiled head to Kin'weelay at Grom'gol. The zeppelin from Orgrimmar is the short road.
turnin 1240
goto 1434 32.30 27.80

step
only Horde
note Take Marg Speaks from the bubbling cauldron in Stranglethorn.
after 1240
accept 1261
goto 1434 32.22 27.60

step
only Horde
note Kill Muckshell crabs near Theramore until the jeweled pendant drops.
collect 1261
goto 1445 58.73 47.41

step
only Horde
note Return the pendant to Nazeer Bloodpike.
turnin 1261
goto 1445 35.20 30.70

step
only Horde
note Take Report to Zor from Nazeer Bloodpike.
after 1261
accept 1262
goto 1445 35.20 30.70

step
only Horde
note Deliver Nazeer's pendant to Zor Lonetree in Orgrimmar.
turnin 1262
goto 1454 38.90 38.40

step
only Horde
note Take the shield, the hoofprints, and Reethe's badge at Shady Rest Inn.
tip The blackened shield hangs on the chimney.
accept 1251
accept 1268
accept 1269
goto 1445 29.60 48.50

step
only Horde
note Show the shield, hoofprints, and badge to Krog in Brackenwall.
turnin 1251
turnin 1268
turnin 1269
goto 1445 36.40 31.80

step
only Horde
note Take The Black Shield from Krog.
after 1251
accept 1321
goto 1445 36.40 31.80

step
only Horde
note Take Questioning Reethe from Ogron.
after 1269
optional
accept 1273
goto 1445 40.96 36.69

step
only Horde
note Follow Ogron to Paval Reethe and let him ask his questions.
quest 1273
goto 1445 42.60 38.10

step
only Horde
note Kill Darkfang spiders around Brackenwall and loot the venom Do'gol needs.
collect 1321
goto 1445 33.00 22.00

step
only Horde
note Return the venom to Do'gol.
turnin 1321
goto 1445 36.53 30.79

step
only Horde
note Take The Black Shield from Do'gol again.
after 1321
accept 1322
goto 1445 36.53 30.79

step
only Horde
note Kill Darkfang Venomspitters east of Brackenwall for six acidic venom sacs.
collect 1322
goto 1445 50.10 30.60

step
only Horde
note Return The Black Shield to Do'gol.
turnin 1322
goto 1445 36.53 30.79

step
only Horde
note Take the next part of The Black Shield from Do'gol.
after 1322
accept 1323
goto 1445 36.53 30.79

step
only Horde
note Give Do'gol's word to Krog.
turnin 1323
goto 1445 36.42 31.88

step
only Horde
note Report what Reethe said to Krog.
turnin 1273
goto 1445 36.40 31.80

step
only Horde
note Take The Black Shield from Krog in Brackenwall.
after 1273 1323
accept 1276
goto 1445 36.42 31.88

step
only Horde
note Carry the black shield to Mosarn in Thunder Bluff.
turnin 1276
goto 1456 54.00 80.70

step
only Horde
note Deliver Deadmire's tooth to Melor Stonehoof in Thunder Bluff.
turnin 1205
goto 1456 61.50 80.90

step
only Horde
note Take Mok'Morokk's snuff, grog, and strongbox from the Den of Flame and Stonemaul Ruins.
collect 1166
goto 1445 38.00 66.00 Mok'Morokk's Grog, Mok'Morokk's Strongbox
also 1445 44.53 66.04 Mok'Morokk's Snuff, Mok'Morokk's Grog
each

step
only Horde
note Kill Firemane scouts, ash tails, and scalebanes in the southern ruins.
kill 1168
goto 1445 42.00 70.00 Firemane Scalebane, Firemane Ash Tail, Firemane Scout
also 1445 51.66 74.73 Firemane Scalebane, Firemane Scout
also 1445 56.71 77.71 Firemane Scalebane

step
only Horde
note Kill searing whelps and hatchlings and loot their tongues and hearts.
collect 1169
goto 1445 45.00 68.00

step
only Horde
note Return the ogre work to Mok'Morokk, Tharg, and Draz'Zilb.
turnin 1166
turnin 1168
turnin 1169
goto 1445 36.30 31.50

step
only Horde
note Take The Brood of Onyxia from Draz'Zilb.
opens 38
after 1169
accept 1170
goto 1445 36.30 31.50

step
only Horde
note Tell Overlord Mok'Morokk about Draz'Zilb's warning.
turnin 1170
goto 1445 36.30 30.50

step
only Horde
note Take the next part of The Brood of Onyxia from Overlord Mok'Morokk.
opens 38
after 1170
accept 1171
goto 1445 36.30 30.50

step
only Horde
note Tell Draz'Zilb what Mok'Morokk said.
turnin 1171
goto 1445 37.10 33.10

step
only Horde
note Take The Brood of Onyxia from Draz'Zilb.
opens 38
after 1171
accept 1172
goto 1445 37.10 33.10

step
only Horde
note Destroy the eggs of Onyxia in the southern Wyrmbog.
quest 1172
goto 1445 48.50 75.00

step
only Horde
note Report the eggs to Draz'Zilb.
turnin 1172
goto 1445 37.10 33.10

step
only Horde
note Take Challenge Overlord Mok'Morokk from Overlord Mok'Morokk.
group
opens 38
after 1172
accept 1173
goto 1445 37.10 33.10

step
only Horde
note Fight Overlord Mok'Morokk until he leaves the village.
tip Beat him until he gives up. You do not have to kill him.
quest 1173
goto 1445 36.30 31.40

step
only Horde
note Report to Draz'Zilb that Mok'Morokk is gone.
turnin 1173
goto 1445 37.10 33.10

step
only Horde
note Take Stinky's Escape from Stinky Ignatz, north of North Point Tower.
tip Clear the raptors before you start the escort.
accept 1270
goto 1445 46.00 17.00

step
only Horde
note Escort Stinky until he finds the bogbean and reaches the road.
confirm
goto 1445 49.00 25.00

step
only Horde
note Tell Mebok Mizzyrix in Ratchet that Stinky is safe.
turnin 1270
goto 1413 62.50 37.60

step
only Horde
note Dustwallow is done. Shen'dralas, south of Desolace, is next.
tip Fly to Shadowprey Village and ride east.
confirm
]],
})
