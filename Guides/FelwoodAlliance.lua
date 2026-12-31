-- Original Alliance Felwood guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1448 Felwood, 1413 The Barrens, 1440 Ashenvale, 1457 Darnassus, 1452 Winterspring.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "felwood-alliance",
	title = "Felwood (Alliance)",
	minLevel = 48,
	maxLevel = 55,
	only = "Alliance",
	next = "burning-alliance",
	text = [[
# Original Trailstone route for Alliance entering Felwood.
guide Felwood (Alliance)
level 48 55
fits 51
only Alliance
next burning-alliance

step
only Alliance
note Ride north from Astranaar into Felwood. The Emerald Sanctuary sits on the south road.
tip Talonbranch Glade is the north flight path at 62.50, 24.20.
goto 1448 51.10 82.20

step
only Alliance
note Take A Sampling of Putrescence from Kelek Skykeeper at the Emerald Sanctuary.
accept 86577
goto 1448 51.10 81.80

step
only Alliance
note Take Forces of Jaedenar from Greta Mosshoof.
accept 5155
goto 1448 51.10 82.20

step
only Alliance
note Take Verifying the Corruption from Taronn Redfeather.
accept 5156
goto 1448 50.90 81.70

step
only Alliance
note Take Cleansing Felwood from Arathandris Silversky.
accept 4101
goto 1448 54.10 86.80

step
only Alliance
note Take The Corruption of the Jadefire from Eridan Bluewind.
opens 49
accept 4421
goto 1448 51.30 81.50

step
only Alliance
note Take To Winterspring! from Ivy Leafrunner.
opens 53
accept 5249
unless 5244
goto 1448 51.00 81.60

step
only Alliance
note Kill Jaedenar hounds, guardians, adepts, and cultists in the ruined hold north of the sanctuary.
kill 5155
goto 1448 36.20 60.20

step
only Alliance
note Return the Jaedenar hunt to Greta Mosshoof.
turnin 5155
goto 1448 51.10 82.20

step
only Alliance
note Take Collection of the Corrupt Water from Greta Mosshoof.
after 5155
accept 5157
goto 1448 51.10 82.20

step
only Alliance
note Fill Greta's empty canteen at the corrupt moonwell in the center of Jaedenar.
quest 5157
goto 1448 35.20 59.80

step
only Alliance
note Return the corrupt water to Greta Mosshoof.
turnin 5157
goto 1448 51.10 82.20

step
only Alliance
note Take Seeking Spiritual Aid from Greta Mosshoof.
after 5157
accept 5158
goto 1448 51.10 82.20

step
only Alliance
note Deliver the corrupt water to Islen Waterseer on the Barrens coast.
turnin 5158
goto 1413 65.80 43.80

step
only Alliance
note Take Cleansed Water Returns to Felwood from Islen Waterseer.
after 5158
accept 5159
goto 1413 65.80 43.80

step
only Alliance
note Carry the purified water back to Greta Mosshoof.
turnin 5159
goto 1448 51.10 82.20

step
only Alliance
note Take Dousing the Flames of Protection from Greta Mosshoof.
after 5159
accept 5165
goto 1448 51.10 82.20

step
only Alliance
note Douse the four braziers inside Shadow Hold with the purified water.
quest 5165
via 1448 35.41 58.69 Shadow Hold
goto 1448 36.50 55.20

step
only Alliance
note Tell Greta Mosshoof the braziers are out.
turnin 5165
goto 1448 51.10 82.20

step
only Alliance
note Take A Final Blow from Greta Mosshoof.
after 5165
accept 5242
goto 1448 51.10 82.20

step
only Alliance
note Kill Moora and Salia in the lower hold.
kill 5242
goto 1448 38.90 46.80

step
only Alliance
note Kill Shadow Lord Fel'dan in the lower hold and loot his head.
collect 5242
goto 1448 39.70 47.10

step
only Alliance
note Return Fel'dan's head to Greta.
turnin 5242
goto 1448 51.10 82.20

step
only Alliance
note Use the Blood Red Key in your bags to start A Strange Red Key.
opens 49
drop 13140
accept 5202

step
only Alliance
note Speak with Captured Arko'narin in the Shadow Hold cage.
turnin 5202
via 1448 35.41 58.69 Shadow Hold
goto 1448 36.20 55.50

step
only Alliance
note Take Rescue From Jaedenar from Captured Arko'narin.
after 5202
optional
opens 49
accept 5203
goto 1448 36.20 55.50

step
only Alliance
note Escort Arko'narin to her gear and then out of Shadow Hold.
quest 5203
goto 1448 36.20 55.50

step
only Alliance
note Report the rescue to Jessir Moonbow.
turnin 5203
goto 1448 51.30 82.10

step
only Alliance
note Take Retribution of the Light from Jessir Moonbow.
opens 49
after 5203
accept 5204
goto 1448 51.30 82.10

step
only Alliance
note Kill Rakaiah near the hold.
kill 5204
goto 1448 38.50 50.40

step
only Alliance
note Loot the Remains of Trey Lightforge from the altar after Rakaiah falls.
turnin 5204
goto 1448 38.50 50.40

step
only Alliance
note Take The Remains of Trey Lightforge from the altar.
opens 49
after 5204
accept 5385
goto 1448 38.50 50.40

step
only Alliance
note Return Trey's remains to Jessir Moonbow.
turnin 5385
goto 1448 51.30 82.10

step
only Alliance
note Kill two Entropic Beasts and two Entropic Horrors in the Shatter Scar craters.
quest 5156
goto 1448 41.20 42.00

step
only Alliance
note Return the survey to Taronn Redfeather.
turnin 5156
goto 1448 50.90 81.70

step
only Alliance
note Kill Warpwood elementals in Irontree Cavern for fifteen Blood Amber.
collect 4101
via 1448 55.88 17.15 Irontree Cavern
goto 1448 56.90 19.20

step
only Alliance
note Return the amber to Arathandris.
turnin 4101
goto 1448 54.10 86.80

step
only Alliance
note Take Timbermaw Ally from Grazle south of the Emerald Sanctuary.
accept 8460
goto 1448 51.00 85.00

step
only Alliance
note Kill six Deadwood warriors, six pathfinders, and six gardeners in the camps west of Grazle.
kill 8460
goto 1448 48.20 89.40

step
only Alliance
note Return the Deadwood hunt to Grazle.
turnin 8460
goto 1448 51.00 85.00

step
only Alliance
note Take Speak to Nafien from Grazle.
after 8460
accept 8462
goto 1448 51.00 85.00

step
only Alliance
note Speak with Nafien outside Timbermaw Hold.
turnin 8462
goto 1448 64.80 8.20

step
only Alliance
note Take Deadwood of the North from Nafien.
accept 8461
goto 1448 64.80 8.20

step
only Alliance
note Kill six Deadwood den watchers, six avengers, and six shamans in Felpaw Village west of Nafien.
kill 8461
goto 1448 60.20 10.40

step
only Alliance
note Return the northern Deadwood hunt to Nafien.
turnin 8461
goto 1448 64.80 8.20

step
only Alliance
note Take Speak to Salfa from Nafien.
after 8461
accept 8465
goto 1448 64.80 8.20

step
only Alliance
note Travel through Timbermaw Hold and speak with Salfa on the Winterspring side.
turnin 8465
goto 1452 27.70 34.50

step
only Alliance
note Kill Angerclaw bears and maulers south of the sanctuary for eight Putrescent Bear Organs.
collect 86577
goto 1448 46.70 72.50 Putrescent Bear Organs

step
only Alliance
note Kill Felpaw wolves and scavengers for ten Putrescent Wolf Organs.
collect 86577
goto 1448 46.90 74.30 Putrescent Wolf Organs

step
only Alliance
note Return the organ samples to Kelek Skykeeper.
turnin 86577
goto 1448 51.10 81.80

step
only Alliance
note Take The Source of the Corruption from Greta Mosshoof.
tip Keep it for Mount Hyjal: Ketharas waits there.
optional
opens 55
accept 91952
goto 1448 51.20 82.10

step
only Alliance
note Take Stag Lord's Bauble from the Statue of Malorne.
optional
accept 86611
goto 1448 42.10 47.40

step
only Alliance
note Deliver the Stag Lord's Bauble to Golhine the Hooded in Talonbranch Glade.
turnin 86611
goto 1448 61.90 24.50

step
only Alliance
note Kill Jadefire felsworn, shadowstalkers, and rogues at the Ruins of Constellas, then kill Xavathras.
kill 4421
goto 1448 34.10 66.60

step
only Alliance
note Return the first Jadefire hunt to Eridan Bluewind.
turnin 4421
goto 1448 51.30 81.50

step
only Alliance
note Take Further Corruption from Eridan Bluewind.
opens 49
after 4421
accept 4906
goto 1448 51.30 81.50

step
only Alliance
note Kill Jadefire hellcallers, betrayers, and tricksters at the northern camp, then kill Xavaric.
kill 4906
goto 1448 39.10 22.40

step
only Alliance
note Loot the flute from Xavaric and use it to start Flute of Xavaric.
opens 49
accept 939
goto 1448 39.10 22.40

step
only Alliance
note Kill Jadefire satyrs around the northern camp for five Jadefire Felbind.
collect 939
goto 1448 39.10 22.40

step
only Alliance
note Return the second hunt and the flute to Eridan Bluewind.
turnin 4906
turnin 939
goto 1448 51.30 81.50

step
only Alliance
note Take Felbound Ancients from Eridan Bluewind.
after 939
optional
opens 49
accept 4441
goto 1448 51.30 81.50

step
only Alliance
note Fill Eridan's vial at the Temple of the Moon in Darnassus.
quest 4441
goto 1457 39.20 84.00

step
only Alliance
note Return the filled vial to Eridan Bluewind.
turnin 4441
goto 1448 51.30 81.50

step
only Alliance
note Take Purified! from Eridan Bluewind.
opens 49
after 4441
accept 4442
goto 1448 51.30 81.50

step
only Alliance
note Wait for Eridan to purify the flute, then speak again.
turnin 4442
goto 1448 51.30 81.50

step
only Alliance
note Take Ancient Spirit from Arei in northern Felwood.
opens 49
after 4442
accept 4261
goto 1448 49.57 29.60

step
only Alliance
note Escort Arei until she is clear of the northern camp.
quest 4261
goto 1448 49.40 14.40

step
only Alliance
note Report Arei's rescue to Kayneth Stillwind at Forest Song.
turnin 4261
goto 1440 85.20 44.70

step
only Alliance
note Felwood is done. The Burning Steppes are the next Alliance map.
tip Take the Auberdine boat to Menethil Harbor. Fly to Morgan's Vigil if the path is known, or ride south through Searing Gorge.
confirm
]],
})
