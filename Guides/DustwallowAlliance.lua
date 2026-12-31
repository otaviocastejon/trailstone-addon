-- Original Alliance Dustwallow guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1445 Dustwallow Marsh, 1437 Wetlands, 1441 Thousand Needles, 1435 Swamp of Sorrows.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "dustwallow-alliance",
	title = "Dustwallow Marsh (Alliance)",
	minLevel = 35,
	maxLevel = 42,
	only = "Alliance",
	next = "badlands-alliance",
	text = [[
# Original Trailstone route for Alliance entering Dustwallow Marsh.
guide Dustwallow Marsh (Alliance)
level 35 42
only Alliance
next badlands-alliance

step
only Alliance
note Fly to Menethil Harbor. The southern pier has the Theramore boat.
tip The north pier is the Southshore loop. Stay on the south dock for Dustwallow.
fly 1437 9.50 59.70
goto 1437 9.50 59.70

step
only Alliance
note Walk to the south pier and take the boat to Theramore Isle.
boat 1445 71.70 56.70
goto 1437 4.70 63.80

step
only Alliance
note Walk into Theramore and take the flight path from Baldruc.
tip Bind at Innkeeper Janene in the north inn. Hans Weston repairs by the forge.
goto 1445 67.50 51.20

step
only Alliance
note Report to Commander Samaul in the keep.
turnin 1264
goto 1445 68.00 48.70

step
only Alliance
note Take the next part of The Missing Diplomat from Commander Samaul.
accept 1265
goto 1445 68.00 48.70

step
only Alliance
note Search Sentry Point, the tower north of the Theramore road.
quest 1265
goto 1445 59.90 40.90

step
only Alliance
note Tell Archmage Tervosh the tower is empty. Tervosh is in Jaina's tower.
turnin 1265
goto 1445 66.40 49.30

step
only Alliance
note Take the next part of The Missing Diplomat from Archmage Tervosh.
after 1265
accept 1266
goto 1445 66.40 49.30

step
only Alliance
note Take Morgan Stern from Angus Stern in Stormwind before the boat.
accept 1260
unless 1204
goto 1453 51.79 93.64

step
only Alliance
note Take Skuerto's letter to Archmage Malin in the Mage Quarter.
turnin 697
goto 1453 50.50 87.47

step
only Alliance
note Give Angus's word to Morgan Stern in the Theramore inn.
turnin 1260
goto 1445 66.34 45.47

step
only Alliance
note Take Mudrock Soup and Bugs from Morgan Stern.
accept 1204
goto 1445 66.34 45.47

step
only Alliance
note Take Highperch Venom from Fiora Longears.
accept 1135
goto 1445 66.40 45.70

step
only Alliance
note Kill mudrock turtles on the Dreadmurk Shore east of Theramore and loot their tongues.
tip Stay on the sand.
collect 1204
goto 1445 64.00 41.00

step
only Alliance
note Return the tongues to Morgan Stern.
turnin 1204
goto 1445 66.30 45.50

step
only Alliance
note Take ...and Bugs from Morgan Stern.
after 1204
accept 1258
goto 1445 66.30 45.50

step
only Alliance
note Kill crawlers on the Swamp of Sorrows coast and loot 12 pristine legs.
tip The Muckshells near Theramore do not drop them.
collect 1258
goto 1435 88.00 65.00
also 1435 95.60 70.40

step
only Alliance
note Return the crawler legs to Morgan Stern.
turnin 1258
goto 1445 66.30 45.50

step
only Alliance
note Buy three Soothing Spices from Helenia Olden, near the flight master.
goto 1445 66.40 51.50

step
only Alliance
note Take Soothing Spices from Swamp Eye Jarl at Swamplight Manor, west of Theramore.
tip He wants three. Helenia Olden sells them in Theramore.
accept 1218
keep 3713 3 quiet
goto 1445 55.40 26.30

step
only Alliance
note Give Jarl the spices.
turnin 1218
goto 1445 55.40 26.30

step
only Alliance
note Take Jarl Needs Eyes from Swamp Eye Jarl.
after 1218
accept 1206
goto 1445 55.40 26.30

step
only Alliance
note Kill Darkmist spiders around Darkmist Cavern, north of Brackenwall, and loot their eyes.
collect 1206
goto 1445 35.00 23.00

step
only Alliance
note Take Hungry! from Mudcrush Durtfeet, south of Brackenwall.
accept 1177
goto 1445 35.00 38.00

step
only Alliance
note Kill Mirefin murlocs at the pond north of Swamplight Manor and loot their heads.
collect 1177
goto 1445 56.00 22.00

step
only Alliance
note Return the heads to Mudcrush.
turnin 1177
goto 1445 35.00 38.00

step
only Alliance
note Return the eyes to Jarl.
turnin 1206
goto 1445 55.40 26.30

step
only Alliance
note Take Jarl Needs a Blade from Swamp Eye Jarl.
tip He wants a Moonsteel Broadsword, which blacksmiths make.
after 1206
accept 1203
goto 1445 55.40 26.30

step
only Alliance
note Give Jarl the broadsword.
turnin 1203
goto 1445 55.40 26.30

step
only Alliance
note Take Stinky's Escape from Stinky Ignatz, north of North Point Tower.
tip Clear the raptors before you start the escort.
accept 1222
goto 1445 46.00 17.00

step
only Alliance
note Stay with Stinky while he finds bogbean leaves, then wait until he reaches the road.
quest 1222
goto 1445 49.00 25.00

step
only Alliance
note Speak with Private Hendel, camped just south of here with two companions.
turnin 1266
goto 1445 45.20 24.70

step
only Alliance
note Take the next part of The Missing Diplomat from Private Hendel.
tip The fight starts at once, so be at full health.
after 1266
accept 1324
goto 1445 45.20 24.70

step
only Alliance
note Beat Hendel until he gives up. Turn on his companions first if you can.
kill 1324
goto 1445 45.20 24.70

step
only Alliance
note Tell Morgan Stern in the Theramore inn that Stinky is safe.
turnin 1222
goto 1445 66.30 45.50

step
only Alliance
note Report Hendel's surrender to Archmage Tervosh.
turnin 1324
goto 1445 66.40 49.30

step
only Alliance
note Take the last part of The Missing Diplomat from Lady Jaina Proudmoore.
after 1324
accept 1267
goto 1445 66.30 49.00

step
only Alliance
note Speak with Jaina again to close the story.
turnin 1267
goto 1445 66.30 49.00

step
only Alliance
note Take They Call Him Smiling Jim from Guard Byron in Theramore.
accept 1282
goto 1445 66.15 46.07

step
only Alliance
note Ask Captain Garran Vimes in the keep about Smiling Jim.
turnin 1282
goto 1445 68.20 48.60

step
only Alliance
note Take The Orc Report from the loose dirt outside Shady Rest Inn.
accept 1219
goto 1445 55.44 25.92

step
only Alliance
note Take Suspicious Hoofprints from the tracks just outside the ruined doorway.
accept 1284
goto 1445 29.70 47.70

step
only Alliance
note Take The Black Shield from the blackened shield on the chimney inside the ruin.
accept 1253
goto 1445 29.60 48.50

step
only Alliance
note Take Lieutenant Paval Reethe from the badge on the lone plank inside the inn.
tip The badge is only a tiny glint.
accept 1252
goto 1445 29.80 48.20

step
only Alliance
note Take the spy report to the Theramore Lieutenant.
turnin 1219
goto 1445 65.00 47.00

step
only Alliance
note Take Captain Vimes from the Theramore Lieutenant.
after 1219
accept 1220
goto 1445 65.00 47.00

step
only Alliance
note Report the spy, hoofprints, shield, and badge to Captain Vimes.
turnin 1220
turnin 1284
turnin 1253
turnin 1252
goto 1445 68.20 48.60

step
only Alliance
note Take the next part of The Black Shield from Captain Garran Vimes.
after 1253
accept 1319
goto 1445 68.20 48.60

step
only Alliance
note Show the black shield to Caz Twosprocket.
turnin 1319
goto 1445 64.75 50.43

step
only Alliance
note Take Caz Twosprocket's findings about the shield.
after 1319
accept 1320
goto 1445 64.75 50.43

step
only Alliance
note Take the next part of Lieutenant Paval Reethe from Captain Garran Vimes.
after 1252
optional
accept 1259
goto 1445 67.90 48.20

step
only Alliance
note Report the shield to Captain Garran Vimes and Reethe's badge to Adjutant Tesoran.
turnin 1320
turnin 1259
goto 1445 68.20 48.60

step
only Alliance
note Take Daelin's Men from Adjutant Tesoran.
after 1259
accept 1285
goto 1445 68.05 48.11

step
only Alliance
note Return Daelin's Men to Captain Garran Vimes.
turnin 1285
goto 1445 68.20 48.60

step
only Alliance
note Take The Deserters' Lost Point search from Captain Vimes.
after 1285
accept 1286
goto 1445 68.20 48.60

step
only Alliance
note Speak with Balos Jacken at Lost Point tower, southeast of Shady Rest Inn.
turnin 1286
goto 1445 36.10 54.30

step
only Alliance
note Take the next part of The Deserters from Balos Jacken.
after 1286
accept 1287
goto 1445 36.10 54.30

step
only Alliance
note Return Balos's answer to Captain Vimes.
turnin 1287
goto 1445 68.20 48.60

step
only Alliance
note Kill wyverns at Highperch in Thousand Needles and loot ten venom sacs.
collect 1135
via 1441 14.75 32.83 Foot of the ramp
goto 1441 13.00 36.00

step
only Alliance
note Return the venom sacs to Fiora in Theramore.
turnin 1135
goto 1445 66.40 45.70

step
only Alliance
note Dustwallow is done for Alliance. The Badlands come next.
tip Take the Theramore boat back to Menethil, then fly to Thelsamar. Train in Stormwind or Ironforge if skills are waiting.
confirm
]],
})
