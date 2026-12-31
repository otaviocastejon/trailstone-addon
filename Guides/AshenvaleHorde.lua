-- Original Horde Ashenvale guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1440 Ashenvale, 1454 Orgrimmar, 1456 Thunder Bluff, 1413 The Barrens, 1434 Stranglethorn.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "ashenvale-horde",
	title = "Ashenvale (Horde)",
	minLevel = 18,
	maxLevel = 30,
	only = "Horde",
	next = "thousand-needles-horde",
	text = [[
# Original Trailstone route for Horde work on the Zoram Strand and around Splintertree.
guide Ashenvale (Horde)
level 18 30
fits 21
only Horde
next thousand-needles-horde

step
only Horde
note Zoram'gar Outpost is the west camp. Bind there if you are starting on the coast.
tip Splintertree Post is the east hub once the strand work is done. Blackfathom Deeps sits on this coast if you have a group.
goto 1440 12.20 33.80

step
only Horde
note Take Naga at the Zoram Strand from Marukai.
accept 6442
goto 1440 11.70 34.90

step
only Horde
note Take Between a Rock and a Thistlefur from Karang Amakkar.
opens 21
accept 216
goto 1440 11.90 34.50

step
only Horde
note Take Troll Charm from Mitsuwa.
opens 19
accept 6462
goto 1440 11.70 34.90

step
only Horde
note Kill the Wrathtail naga on the beach north of the outpost and loot their heads.
collect 6442
goto 1440 12.50 24.00

step
only Horde
note Return the heads to Marukai.
turnin 6442
goto 1440 11.70 34.90

step
only Horde
note Take Vorsha the Lasher from Muglash.
group
opens 20
accept 6641
goto 1440 12.10 34.60

step
only Horde
note Escort Muglash to the brazier, douse it, then help him kill Vorsha.
confirm
goto 1440 9.60 27.60

step
only Horde
note Report Vorsha's death to the Warsong Runner at Zoram'gar.
turnin 6641
goto 1440 12.20 34.20

step
only Horde
note Kill Thistlefur avengers and shaman in Thistlefur Village, north of the road before Astranaar.
kill 216
goto 1440 32.50 40.00

step
only Horde
note Bring the furbolg count back to Karang.
turnin 216
goto 1440 11.90 34.50

step
only Horde
note Take King of the Foulweald from Karang Amakkar.
after 216
optional
opens 21
accept 6621
goto 1440 11.90 34.50

step
only Horde
note Plant Karang's banner on the Foulweald totem mound, hold the furbolgs off it, and take Murgut's totem. Bring a group.
group
quest 6621
goto 1440 56.40 63.50

step
only Horde
note Take Murgut's totem from its basket.
collect 6621
goto 1440 56.40 63.50

step
only Horde
note Return Murgut's totem to Karang Amakkar.
turnin 6621
goto 1440 11.90 34.50

step
only Horde
note Open the troll chests in Thistlefur Hold and take the charms.
collect 6462
goto 1440 38.60 30.70

step
only Horde
note Return the troll charms to Mitsuwa.
turnin 6462
goto 1440 11.70 34.90

step
only Horde
note Take Never Coming Back from Va'xug Firefure, northwest of Fallen Sky Lake.
optional
accept 98251
goto 1440 40.50 61.40

step
only Horde
note Hunt Shadowhorn Stags and Ashenvale Bears around Va'xug's camp.
kill 98251
goto 1440 42.90 63.60

step
only Horde
note Return Never Coming Back to Va'xug Firefure.
turnin 98251
goto 1440 40.50 61.40

step
only Horde
note Take A Void Path from Va'xug Firefure.
after 98251
optional
accept 98252
goto 1440 40.50 61.40

step
only Horde
note Show Va'xug's Eye of Kilrogg the way back to the main Ashenvale road.
turnin 98252
goto 1440 44.37 56.48

step
only Horde
note Take Dragonslayer's Helm from Alonso.
optional
group
accept 78132
goto 1440 42.40 70.00

step
only Horde
note Find the Discarded Helm for Alonso.
collect 78132
goto 1440 42.40 70.00

step
only Horde
note Return Alonso's dragon work to him.
turnin 78132
goto 1440 42.40 70.00

step
only Horde
note Ride east to Splintertree Post and make the inn your home.
goto 1440 73.20 61.50

step
only Horde
note Report The Ashenvale Hunt to Senani Thunderheart.
turnin 235
goto 1440 73.80 61.50

step
only Horde
note Report The Ashenvale Hunt to Senani Thunderheart.
turnin 742
goto 1440 73.80 61.50

step
only Horde
note Report The Ashenvale Hunt to Senani Thunderheart.
turnin 6382
goto 1440 73.80 61.50

step
only Horde
note Take The Ashenvale Hunt from Senani Thunderheart.
opens 20
accept 6383
goto 1440 73.80 61.50

step
only Horde
note Speak with Senani Thunderheart to start the trophy hunts.
turnin 6383
goto 1440 73.80 61.50

step
only Horde
note Loot the trophies of Sharptalon, Ursangous, and Shadumbra. Use each one to start its quest.
opens 20
after 6383
accept 2
accept 23
accept 24
goto 1440 73.70 61.50

step
only Horde
note Take Stonetalon Standstill from Mastok Wrilehiss.
opens 23
accept 25
goto 1440 73.60 60.00

step
only Horde
note Take Satyr Horns from Pixel.
opens 21
accept 6441
goto 1440 73.10 61.50

step
only Horde
note Take Ashenvale Outrunners from Kuray'bin, just south of Splintertree on the road.
opens 19
accept 6503
goto 1440 71.10 68.10

step
only Horde
note Take The Lost Pages from Gurda Ragescar.
optional
opens 23
accept 6504
goto 1440 70.00 71.20

step
only Horde
note Take Warsong Supplies from Locke Okarr.
optional
opens 22
accept 6571
goto 1440 71.40 67.60

step
only Horde
note Take Warsong Saw Blades from Pixel.
tip He wants a Deadly Blunderbuss, which engineers make.
optional
opens 22
accept 6581
goto 1440 73.10 61.50

step
only Horde
note Bring Pixel a Deadly Blunderbuss in trade for the Warsong Saw Blades.
turnin 6581
goto 1440 73.10 61.50

step
only Horde
note Kill Sharptalon the hippogryph north of Splintertree and loot his claw.
collect 2
goto 1440 75.00 71.00

step
only Horde
note Kill Ursangous the bear in the woods around Splintertree and loot his paw.
collect 23
goto 1440 67.00 70.00

step
only Horde
note Kill Shadumbra the nightsaber south of the post and loot her head.
collect 24
goto 1440 62.00 56.00

step
only Horde
note Return all three trophies to Senani.
turnin 2
turnin 23
turnin 24
goto 1440 73.70 61.50

step
only Horde
note Take The Hunt Completed from Senani Thunderheart.
opens 20
after 2 23 24
accept 247
goto 1440 73.70 61.50

step
only Horde
note Return The Hunt Completed to Senani Thunderheart.
turnin 247
goto 1440 73.70 61.50

step
only Horde
note Kill Befouled Water Elementals in Mystral Lake, then scout the gazebo above the Alliance outpost.
kill 25
goto 1440 48.90 69.60

step
only Horde
note Return the gazebo scout to Mastok Wrilehiss.
turnin 25
goto 1440 73.70 61.50

step
only Horde
note Use the Befouled Water Globe in your bags to start The Befouled Element.
opens 23
drop 16408
accept 1918

step
only Horde
note Bring the globe to Mastok Wrilehiss.
turnin 1918
goto 1440 73.60 60.00

step
only Horde
note Take Je'neu of the Earthen Ring from Mastok.
after 1918
optional
opens 23
accept 824
goto 1440 73.60 60.00

step
only Horde
note Deliver the globe to Je'neu at Zoram'gar Outpost.
turnin 824
goto 1440 11.60 34.30

step
only Horde
note Take Freedom to Ruul from Ruul Snowhoof, caged at the back of the Thistlefur cave.
tip Clear the way out before you start the escort.
optional
opens 19
accept 6482
goto 1440 41.50 34.50

step
only Horde
note Protect Ruul until he is out of the village.
confirm
goto 1440 41.50 34.50

step
only Horde
note Speak with Yama Snowhoof at the Splintertree inn after Ruul is free.
turnin 6482
goto 1440 74.10 60.90

step
only Horde
note Kill Ashenvale Outrunners under the trees south of the post.
tip They are stealthed, so walk slowly and watch for them.
kill 6503
goto 1440 70.00 74.00

step
only Horde
note Return to Kuray'bin.
turnin 6503
goto 1440 71.10 68.10

step
only Horde
note Hunt satyrs for horns at Night Run or Satyrnaar.
collect 6441
goto 1440 66.00 55.00

step
only Horde
note Return the satyr horns to Pixel.
turnin 6441
goto 1440 73.10 61.50

step
only Horde
note Collect the twelve missing Shredder Operating Manual pages. They drop from forest mobs around Splintertree.
collect 6504
goto 1440 70.00 71.20

step
only Horde
note Return the assembled chapters to Gurda Ragescar.
turnin 6504
goto 1440 70.00 71.20

step
only Horde
note Kill Thistlefur or Foulweald furbolgs until the Logging Rope drops.
collect 6571
goto 1440 36.00 35.00 Logging Rope

step
only Horde
note Pick up Warsong Oil in a satyr camp at Night Run, Satyrnaar, or Xavian.
collect 6571
goto 1440 66.00 55.00 Warsong Oil

step
only Horde
note Take the Ratchet boat to Booty Bay and loot the Warsong Axe Shipment beside Wharfmaster Lozgil.
collect 6571
goto 1434 26.40 73.30 Warsong Axe Shipment

step
only Horde
note Return the Warsong Supplies to Locke Okarr.
turnin 6571
goto 1440 71.40 67.60

step
only Horde
note Take Torek's Assault from Torek.
optional
group
opens 20
accept 6544
goto 1440 68.30 75.30

step
only Horde
note Stay with Torek through the Silverwing fight.
confirm
goto 1440 68.30 75.30

step
only Horde
note Report Torek's Assault to Ertog Ragetusk at Splintertree.
turnin 6544
goto 1440 73.00 62.50

step
only Horde
note For Blackfathom Deeps, open the Dungeons tab.
tip Allegiance to the Old Gods, The Essence of Aku'Mai, Amongst the Ruins, and Baron Aquanis are dungeon work.
confirm
goto 1440 11.60 34.30

step
only Horde
note Ashenvale is done for now.
tip Thousand Needles is next. The Great Lift is south of the Barrens.
confirm
]],
})
