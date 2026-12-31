-- Original Horde Felwood guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1448 Felwood, 1413 The Barrens, 1456 Thunder Bluff, 1452 Winterspring.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "felwood-horde",
	title = "Felwood (Horde)",
	minLevel = 48,
	maxLevel = 55,
	only = "Horde",
	next = "burning-horde",
	text = [[
# Original Trailstone route for Horde entering Felwood.
guide Felwood (Horde)
level 48 55
fits 52
only Horde
next burning-horde

step
only Horde
note Ride north from Splintertree or fly to Bloodvenom Post once the path is known.
tip Bloodvenom Post is the Horde camp at 34.40, 53.90. Emerald Sanctuary still holds the shared Jaedenar work.
fly 1448 34.40 53.90
goto 1448 34.40 53.90

step
only Horde
note Take A Husband's Last Battle from Dreka'Sur at Bloodvenom Post.
accept 6162
goto 1448 34.80 52.70

step
only Horde
note Take A Sampling of Putrescence from Kelek Skykeeper at the Emerald Sanctuary.
accept 86577
goto 1448 51.10 81.80

step
only Horde
note Take Forces of Jaedenar from Greta Mosshoof.
accept 5155
goto 1448 51.10 82.20

step
only Horde
note Take Verifying the Corruption from Taronn Redfeather.
accept 5156
goto 1448 50.90 81.70

step
only Horde
note Take Cleansing Felwood from Maybess Riverbreeze.
accept 4102
goto 1448 46.80 83.00

step
only Horde
note Take Well of Corruption from Winna Hazzard at Bloodvenom Post.
opens 49
accept 4505
goto 1448 34.20 52.30

step
only Horde
note Take Wild Guardians from Trull Failbane at Bloodvenom Post.
opens 52
accept 4521
goto 1448 34.70 52.70

step
only Horde
note Kill Jaedenar hounds, guardians, adepts, and cultists in the ruined hold north of the sanctuary.
kill 5155
goto 1448 36.20 60.20

step
only Horde
note Return the Jaedenar hunt to Greta Mosshoof.
turnin 5155
goto 1448 51.10 82.20

step
only Horde
note Take Collection of the Corrupt Water from Greta Mosshoof.
after 5155
accept 5157
goto 1448 51.10 82.20

step
only Horde
note Fill Greta's empty canteen at the corrupt moonwell in the center of Jaedenar.
quest 5157
goto 1448 35.20 59.80

step
only Horde
note Return the corrupt water to Greta Mosshoof.
turnin 5157
goto 1448 51.10 82.20

step
only Horde
note Take Seeking Spiritual Aid from Greta Mosshoof.
after 5157
accept 5158
goto 1448 51.10 82.20

step
only Horde
note Carry the corrupt water to Islen Waterseer south of Ratchet.
turnin 5158
goto 1413 65.80 43.80

step
only Horde
note Take Cleansed Water Returns to Felwood from Islen Waterseer.
after 5158
accept 5159
goto 1413 65.80 43.80

step
only Horde
note Carry the purified water back to Greta Mosshoof.
turnin 5159
goto 1448 51.10 82.20

step
only Horde
note Take Dousing the Flames of Protection from Greta Mosshoof.
after 5159
accept 5165
goto 1448 51.10 82.20

step
only Horde
note Douse the four braziers inside Shadow Hold with the purified water.
quest 5165
via 1448 35.41 58.69 Shadow Hold
goto 1448 36.50 55.20

step
only Horde
note Tell Greta Mosshoof the braziers are out.
turnin 5165
goto 1448 51.10 82.20

step
only Horde
note Take A Final Blow from Greta Mosshoof.
after 5165
accept 5242
goto 1448 51.10 82.20

step
only Horde
note Kill Moora and Salia in the lower hold.
kill 5242
goto 1448 38.90 46.80

step
only Horde
note Kill Shadow Lord Fel'dan in the lower hold and loot his head.
collect 5242
goto 1448 39.70 47.10

step
only Horde
note Return Fel'dan's head to Greta Mosshoof.
turnin 5242
goto 1448 51.10 82.20

step
only Horde
note Use the Blood Red Key in your bags to start A Strange Red Key.
opens 49
drop 13140
accept 5202

step
only Horde
note Speak with Captured Arko'narin in the Shadow Hold cage.
turnin 5202
via 1448 35.41 58.69 Shadow Hold
goto 1448 36.20 55.50

step
only Horde
note Take Rescue From Jaedenar from Captured Arko'narin.
after 5202
optional
opens 49
accept 5203
goto 1448 36.20 55.50

step
only Horde
note Escort Arko'narin to her gear and then out of Shadow Hold.
quest 5203
goto 1448 36.20 55.50

step
only Horde
note Report the rescue to Jessir Moonbow.
turnin 5203
goto 1448 51.30 82.10

step
only Horde
note Take Retribution of the Light from Jessir Moonbow.
opens 49
after 5203
accept 5204
goto 1448 51.30 82.10

step
only Horde
note Kill Rakaiah near the hold.
kill 5204
goto 1448 38.50 50.40

step
only Horde
note Loot the Remains of Trey Lightforge from the altar after Rakaiah falls.
turnin 5204
goto 1448 38.50 50.40

step
only Horde
note Take The Remains of Trey Lightforge from the altar.
opens 49
after 5204
accept 5385
goto 1448 38.50 50.40

step
only Horde
note Return Trey's remains to Jessir Moonbow.
turnin 5385
goto 1448 51.30 82.10

step
only Horde
note Kill two Entropic Beasts and two Entropic Horrors in the Shatter Scar craters.
quest 5156
goto 1448 41.20 42.00

step
only Horde
note Return the survey to Taronn Redfeather.
turnin 5156
goto 1448 50.90 81.70

step
only Horde
note Kill Warpwood elementals in Irontree Cavern for fifteen Blood Amber.
collect 4102
via 1448 55.88 17.15 Irontree Cavern
goto 1448 56.90 19.20

step
only Horde
note Return the amber to Maybess Riverbreeze.
turnin 4102
goto 1448 46.80 83.00

step
only Horde
note Take Timbermaw Ally from Grazle south of the Emerald Sanctuary.
accept 8460
goto 1448 51.00 85.00

step
only Horde
note Kill six Deadwood warriors, six pathfinders, and six gardeners in the camps west of Grazle.
kill 8460
goto 1448 48.20 89.40

step
only Horde
note Return the Deadwood hunt to Grazle.
turnin 8460
goto 1448 51.00 85.00

step
only Horde
note Take Speak to Nafien from Grazle.
after 8460
accept 8462
goto 1448 51.00 85.00

step
only Horde
note Speak with Nafien outside Timbermaw Hold.
turnin 8462
goto 1448 64.80 8.20

step
only Horde
note Take Deadwood of the North from Nafien.
accept 8461
goto 1448 64.80 8.20

step
only Horde
note Kill six Deadwood den watchers, six avengers, and six shamans in Felpaw Village west of Nafien.
kill 8461
goto 1448 60.20 10.40

step
only Horde
note Return the northern Deadwood hunt to Nafien.
turnin 8461
goto 1448 64.80 8.20

step
only Horde
note Take Speak to Salfa from Nafien.
after 8461
accept 8465
goto 1448 64.80 8.20

step
only Horde
note Travel through Timbermaw Hold and speak with Salfa on the Winterspring side.
turnin 8465
goto 1452 27.70 34.50

step
only Horde
note Kill Overlord Ror in the southern Deadwood village near the Ashenvale border and loot his claw.
tip Clear the guards first; he fears and calls for help.
collect 6162
goto 1448 48.20 94.30

step
only Horde
note Return Overlord Ror's claw to Dreka'Sur.
turnin 6162
goto 1448 34.80 52.70

step
only Horde
note Kill Angerclaw bears and maulers south of the sanctuary for eight Putrescent Bear Organs.
collect 86577
goto 1448 46.70 72.50 Putrescent Bear Organs

step
only Horde
note Kill Felpaw wolves and scavengers for ten Putrescent Wolf Organs.
collect 86577
goto 1448 46.90 74.30 Putrescent Wolf Organs

step
only Horde
note Return the organ samples to Kelek Skykeeper.
turnin 86577
goto 1448 51.10 81.80

step
only Horde
note Take The Source of the Corruption from Greta Mosshoof.
tip Keep it for Mount Hyjal: Ketharas waits there.
optional
opens 55
accept 91952
goto 1448 51.20 82.10

step
only Horde
note Take Stag Lord's Bauble from the Statue of Malorne.
optional
accept 86612
goto 1448 42.10 47.40

step
only Horde
note Deliver the Stag Lord's Bauble to Winna Hazzard at Bloodvenom Post.
turnin 86612
goto 1448 34.20 52.40

step
only Horde
note Fill Winna's flask at the corrupted moonwell the Jadefire satyrs hold.
quest 4505
goto 1448 32.32 66.56

step
only Horde
note Return the filled flask to Winna Hazzard.
turnin 4505
goto 1448 34.20 52.40

step
only Horde
note Take Corrupted Sabers from Winna Hazzard.
opens 49
after 4505
accept 4506
goto 1448 34.20 52.40

step
only Horde
note Release Winna's kitten at the same moonwell.
quest 4506
goto 1448 32.32 66.56

step
only Horde
note Bring the corrupted cat back to Winna Hazzard.
turnin 4506
goto 1448 34.20 52.40

step
only Horde
note Kill fifteen ragged and fifteen raging owlbeasts in Winterspring.
kill 4521
goto 1452 44.00 37.60 Ragged Owlbeast
also 1452 56.63 32.11 Raging Owlbeast, Ragged Owlbeast
also 1452 47.38 42.78 Ragged Owlbeast
also 1452 52.52 38.13 Ragged Owlbeast

step
only Horde
note Return the first owlbeast hunt to Trull Failbane.
turnin 4521
goto 1448 34.70 52.70

step
only Horde
note Take the second part of Wild Guardians from Trull Failbane.
opens 52
after 4521
accept 4741
goto 1448 34.70 52.70

step
only Horde
note Kill thirteen Moontouched Owlbeasts in the woods south of Everlook.
kill 4741
goto 1452 60.20 58.10

step
only Horde
note Return the second owlbeast hunt to Trull Failbane.
turnin 4741
goto 1448 34.70 52.70

step
only Horde
note Take the third part of Wild Guardians from Trull Failbane.
opens 52
after 4741
accept 4721
goto 1448 34.70 52.70

step
only Horde
note Kill ten Berserk Owlbeasts in northern Winterspring.
kill 4721
goto 1452 65.67 22.28

step
only Horde
note Return the last owlbeast hunt to Trull Failbane.
turnin 4721
goto 1448 34.70 52.70

step
only Horde
note Use the Blue-feathered Necklace in your bags to start Guarding Secrets.
opens 52
drop 12558
accept 4882

step
only Horde
note Show the necklace to Trull Failbane.
turnin 4882
goto 1448 34.70 52.70

step
only Horde
note Take Guarding Secrets from Trull Failbane.
after 4882
optional
opens 52
accept 4883
goto 1448 34.70 52.70

step
only Horde
note Deliver the necklace to Nara Wildmane.
turnin 4883
goto 1456 75.60 31.20

step
only Horde
note Kill Angerclaw grizzlies and Felpaw ravagers in northern Felwood.
kill 4120
goto 1448 55.80 10.40 Felpaw Ravager, Angerclaw Grizzly
also 1448 58.26 16.88 Felpaw Ravager, Angerclaw Grizzly
also 1448 53.81 27.74 Felpaw Ravager, Angerclaw Grizzly

step
only Horde
note Return Talo's Felwood hunt to Camp Mojache.
turnin 4120
goto 1444 76.10 43.80

step
only Horde
note Felwood is done. The Burning Steppes are the next Horde map.
tip Fly to Orgrimmar, take the zeppelin to Grom'gol, then fly to Kargath. The first Burning Steppes work starts there.
confirm
]],
})
