-- Original Alliance Western Plaguelands guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1422 Western Plaguelands, 1423 Eastern Plaguelands, 1435 Swamp of Sorrows, 1453 Stormwind, 1457 Darnassus.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "plaguelands-alliance",
	title = "Western Plaguelands (Alliance)",
	minLevel = 50,
	maxLevel = 58,
	only = "Alliance",
	next = "winterspring-alliance",
	text = [[
# Original Trailstone route for Alliance entering the Western Plaguelands.
guide Western Plaguelands (Alliance)
level 50 58
fits 52
only Alliance
next winterspring-alliance

step
only Alliance
note Fly to Chillwind Camp. The Alliance flight master stands on the south road.
fly 1422 42.90 85.00
goto 1422 42.70 84.00

step
only Alliance
note Hand the city call to Commander Ashlam Valorfist if one is still in your log.
turnin 5066
turnin 5090
turnin 5091
goto 1422 42.70 84.00

step
only Alliance
note Take Clear the Way from Commander Ashlam Valorfist.
accept 5092
goto 1422 42.70 84.00

step
only Alliance
note Kill ten Skeletal Flayers and ten Slavering Ghouls at Sorrow Hill.
kill 5092
goto 1422 38.80 55.00

step
only Alliance
note Return the Sorrow Hill hunt to Commander Ashlam Valorfist.
turnin 5092
goto 1422 42.70 84.00

step
only Alliance
note Take All Along the Watchtowers from Commander Ashlam Valorfist.
after 5092
accept 5097
goto 1422 42.70 84.00

step
only Alliance
note Stand in the doorway of the first Andorhal tower and use the Beacon Torch.
tip All four towers are marked the same way.
quest 5097
goto 1422 40.05 71.60

step
only Alliance
note Mark the second Andorhal tower from its doorway.
quest 5097
goto 1422 42.33 66.24

step
only Alliance
note Mark the third Andorhal tower from its doorway.
quest 5097
goto 1422 44.30 63.25

step
only Alliance
note Mark the fourth Andorhal tower from its doorway.
quest 5097
goto 1422 46.62 71.05

step
only Alliance
note Return the tower marks to Commander Ashlam Valorfist.
turnin 5097
goto 1422 42.70 84.00

step
only Alliance
note Take Alas, Andorhal from Commander Ashlam Valorfist.
group
after 5097
optional
accept 211
goto 1422 42.70 84.00

step
only Alliance
note Kill Araj the Summoner in the middle of Andorhal and take the shard from his phylactery.
tip Araj is elite, so bring a group.
collect 211
goto 1422 45.30 69.20

step
only Alliance
note Return Araj's phylactery shard to Commander Ashlam Valorfist at Chillwind.
turnin 211
goto 1422 42.70 84.00

step
only Alliance
note Take The Scourge Cauldrons from Commander Ashlam Valorfist.
after 5092
accept 5215
goto 1422 42.70 84.00

step
only Alliance
note Speak with High Priestess MacDonnell.
turnin 5215
goto 1422 43.00 84.50

step
only Alliance
note Take Target: Felstone Field from High Priestess MacDonnell.
after 5215
accept 5216
goto 1422 43.00 84.50

step
only Alliance
note Defeat Cauldron Lord Bilemaw and take the cauldron key.
kill 5216
goto 1422 37.60 57.20

step
only Alliance
note Unlock the Felstone cauldron and fill the bottle.
quest 5216
goto 1422 37.60 57.20

step
only Alliance
note Use the key on the Felstone cauldron and shut it down.
turnin 5216
goto 1422 37.25 56.78

step
only Alliance
note Take Return to Chillwind Camp from the Felstone cauldron.
after 5216
accept 5217
goto 1422 37.25 56.78

step
only Alliance
note Return the Felstone sample to High Priestess MacDonnell.
turnin 5217
goto 1422 43.00 84.50

step
only Alliance
note Take Target: Dalson's Tears from High Priestess MacDonnell.
after 5217
accept 5219
goto 1422 43.00 84.50

step
only Alliance
note Defeat Cauldron Lord Malvinious and take the cauldron key.
kill 5219
goto 1422 46.60 52.00

step
only Alliance
note Unlock the Dalson's Tears cauldron and fill the bottle.
quest 5219
goto 1422 46.60 52.00

step
only Alliance
note Use the key on the Dalson's Tears cauldron and shut it down.
turnin 5219
goto 1422 46.18 51.90

step
only Alliance
note Take Return to Chillwind Camp from the Dalson's Tears cauldron.
after 5219
accept 5220
goto 1422 46.18 51.90

step
only Alliance
note Return the Dalson's Tears sample to High Priestess MacDonnell.
turnin 5220
goto 1422 43.00 84.50

step
only Alliance
note Take Target: Writhing Haunt from High Priestess MacDonnell.
after 5220
accept 5222
goto 1422 43.00 84.50

step
only Alliance
note Defeat Cauldron Lord Razarch and take the cauldron key.
kill 5222
goto 1422 52.50 65.80

step
only Alliance
note Unlock the Writhing Haunt cauldron and fill the bottle.
quest 5222
goto 1422 52.50 65.80

step
only Alliance
note Use the key on the Writhing Haunt cauldron and shut it down.
turnin 5222
goto 1422 53.02 65.61

step
only Alliance
note Take Return to Chillwind Camp from the Writhing Haunt cauldron.
after 5222
accept 5223
goto 1422 53.02 65.61

step
only Alliance
note Return the Writhing Haunt sample to High Priestess MacDonnell.
turnin 5223
goto 1422 43.00 84.50

step
only Alliance
note Take Target: Gahrron's Withering from High Priestess MacDonnell.
after 5223
accept 5225
goto 1422 43.00 84.50

step
only Alliance
note Defeat Cauldron Lord Soulwrath and take the cauldron key.
kill 5225
goto 1422 62.50 58.60

step
only Alliance
note Unlock the Gahrron's Withering cauldron and fill the bottle.
quest 5225
goto 1422 62.50 58.60

step
only Alliance
note Use the key on the Gahrron's Withering cauldron and shut it down.
turnin 5225
goto 1422 62.54 58.47

step
only Alliance
note Take Return to Chillwind Camp from the Gahrron's Withering cauldron.
after 5225
accept 5226
goto 1422 62.54 58.47

step
only Alliance
note Return the final sample to MacDonnell.
turnin 5226
goto 1422 43.00 84.50

step
only Alliance
note Take Mission Accomplished from Ashlam.
after 5226
accept 5237
goto 1422 42.70 84.00

step
only Alliance
note Deliver Mission Accomplished to Commander Ashlam Valorfist.
turnin 5237
goto 1422 42.70 84.00

step
only Alliance
note Take A Matter of Time from Chromie in the Andorhal inn.
opens 53
accept 4971
goto 1422 39.50 66.80

step
only Alliance
note Use the temporal displacer near the Andorhal silos and kill the parasites.
kill 4971
goto 1422 47.60 61.50

step
only Alliance
note Return to Chromie and report the parasites dead.
turnin 4971
goto 1422 39.50 66.80

step
only Alliance
note Take Counting Out Time from Chromie.
opens 53
after 4971
accept 4972
goto 1422 39.50 66.80

step
only Alliance
note Collect five Andorhal watches from the lockboxes among the ruined buildings.
collect 4972
goto 1422 43.00 70.10

step
only Alliance
note Return the watches to Chromie.
turnin 4972
goto 1422 39.50 66.80

step
only Alliance
note Take The Wildlife Suffers Too from Mulgris Deepriver at the Writhing Haunt.
opens 51
accept 4984
goto 1422 53.80 64.70

step
only Alliance
note Kill eight Diseased Wolves in the fields north of the haunt.
kill 4984
goto 1422 45.40 48.00

step
only Alliance
note Return the wolf hunt to Mulgris Deepriver.
turnin 4984
goto 1422 53.80 64.70

step
only Alliance
note Take the next part of The Wildlife Suffers Too from Mulgris Deepriver.
opens 51
after 4984
accept 4985
goto 1422 53.80 64.70

step
only Alliance
note Kill eight Diseased Grizzlies near the eastern border.
kill 4985
goto 1422 55.60 51.80

step
only Alliance
note Return the second wildlife hunt to Mulgris Deepriver.
turnin 4985
goto 1422 53.80 64.70

step
only Alliance
note Take Glyphed Oaken Branch from Mulgris Deepriver.
opens 51
after 4985
accept 4986
goto 1422 53.80 64.70

step
only Alliance
note Deliver the Glyphed Oaken Branch to Mathrengyl Bearwalker in the Cenarion Enclave.
turnin 4986
goto 1457 35.20 8.00

step
only Alliance
only Paladin
note Report to Commander Ashlam Valorfist.
turnin 8415
goto 1422 42.70 84.00

step
only Alliance
only Paladin
note Take Dispelling Evil from Commander Ashlam Valorfist.
optional
accept 8414
goto 1422 42.70 84.00

step
only Alliance
only Paladin
note Kill Scourge around Andorhal and Sorrow Hill for twenty Minion's Scourgestones.
collect 8414
goto 1422 45.70 68.00

step
only Alliance
only Paladin
note Deliver the scourgestones to High Priest Thel'danis at Uther's Tomb.
turnin 8414
goto 1422 52.10 83.30

step
only Alliance
only Paladin
note Take Inert Scourgestones from High Priest Thel'danis.
after 8414
optional
accept 8416
goto 1422 52.10 83.30

step
only Alliance
only Paladin
note Carry the inert stone back to Commander Ashlam Valorfist.
turnin 8416
goto 1422 42.70 84.00

step
only Alliance
only Paladin
note Take Forging the Mightstone from Commander Ashlam Valorfist.
group
after 8416
accept 8418
goto 1422 42.70 84.00

step
only Alliance
only Paladin
note Bring a group to the Sunken Temple and kill its trolls for two amber, two blue, and two green voodoo feathers.
collect 8418
goto 1435 70.00 53.50

step
only Alliance
only Paladin
note Return the feathers to Commander Ashlam Valorfist.
turnin 8418
goto 1422 42.70 84.00

step
only Alliance
note Take Argent Dawn Commission from Argent Officer Pureheart.
accept 5401
goto 1422 42.70 84.00

step
only Alliance
note Speak with Argent Officer Pureheart again for the commission trinket.
turnin 5401
goto 1422 42.70 84.00

step
only Alliance
note Take Unfinished Business from Kirsta Deepshadow west of Hearthglen.
accept 6004
goto 1422 51.90 28.10

step
only Alliance
note Kill two Scarlet medics, hunters, magi, and knights along Hearthglen Pass.
kill 6004
goto 1422 50.40 43.20 Scarlet Mage, Scarlet Medic, Scarlet Hunter, Scarlet Knight
also 1422 53.60 37.67 Scarlet Mage, Scarlet Knight
also 1422 40.27 52.16 Scarlet Medic, Scarlet Hunter
also 1422 47.05 34.40 Scarlet Knight

step
only Alliance
note Return the patrol hunt to Kirsta Deepshadow.
turnin 6004
goto 1422 51.90 28.10

step
only Alliance
note Take the next part of Unfinished Business from Kirsta Deepshadow.
after 6004
accept 6023
goto 1422 51.90 28.10

step
only Alliance
note Kill Huntsman Radley and Cavalier Durgen along Hearthglen Pass.
kill 6023
goto 1422 57.83 36.10 Huntsman Radley
also 1422 55.00 24.00 Cavalier Durgen
each

step
only Alliance
note Return the officer hunt to Kirsta Deepshadow.
turnin 6023
goto 1422 51.90 28.10

step
only Alliance
note Take the last part of Unfinished Business from Kirsta Deepshadow.
after 6023
accept 6025
goto 1422 51.90 28.10

step
only Alliance
note Enter Hearthglen, find a high vantage, and gauge the Scarlet forces.
quest 6025
goto 1422 45.40 18.40

step
only Alliance
note Return the Hearthglen report to Kirsta Deepshadow.
turnin 6025
goto 1422 51.90 28.10

step
only Alliance
note Take Mrs. Dalson's Diary from the diary in the Dalson's Tears farmhouse.
opens 52
accept 5058
goto 1422 47.80 50.60

step
only Alliance
note Read Mrs. Dalson's Diary in the same farmhouse.
turnin 5058
goto 1422 47.80 50.60

step
only Alliance
note Take Locked Away from the locked cabinet.
opens 52
accept 5060
goto 1422 47.80 50.60

step
only Alliance
note Kill Farmer Dalson at the outhouse for the cabinet key.
tip The outhouse key drops from the Wandering Skeleton.
quest 5060
goto 1422 47.40 49.60

step
only Alliance
note Open the locked cabinet with the key.
turnin 5060
goto 1422 47.40 49.60

step
only Alliance
note Take Better Late Than Never from Janice Felstone at Felstone Field.
optional
accept 5021
goto 1422 38.40 54.00

step
only Alliance
note Find Janice's Parcel in the barn beside the house.
turnin 5021
goto 1422 38.80 55.20

step
only Alliance
note Take the next part of Better Late Than Never from Janice's Parcel.
after 5021
optional
accept 5022
goto 1422 38.80 55.20

step
only Alliance
note Deliver Janice's Parcel to Royal Factor Bathrilor in Stormwind.
turnin 5022
goto 1453 57.20 48.10

step
only Alliance
note Take Good Natured Emma from Royal Factor Bathrilor.
after 5022
optional
accept 5048
goto 1453 57.20 48.10

step
only Alliance
note Carry the parcel to Ol' Emma in Stormwind.
turnin 5048
goto 1453 60.20 57.03

step
only Alliance
note Take Good Luck Charm from Ol' Emma.
optional
accept 5050
goto 1453 60.20 57.03

step
only Alliance
note Return the half-charm to Janice Felstone.
turnin 5050
goto 1422 38.40 54.00

step
only Alliance
note Take Two Halves Become One from Janice Felstone.
after 5050
optional
accept 5051
goto 1422 38.40 54.00

step
only Alliance
note Kill Jabbering Ghouls around Felstone Field for the other half-charm, then combine the halves.
collect 5051
goto 1422 38.00 56.40

step
only Alliance
note Return the assembled charm to Janice Felstone.
turnin 5051
goto 1422 38.40 54.00

step
only Alliance
note Take A Plague Upon Thee from Nathaniel Dumah at Chillwind Camp.
accept 5903
goto 1422 43.40 84.80

step
only Alliance
note Use the Empty Termite Jar on Large Termite Mounds in Plaguewood until you have one hundred termites.
collect 5903
goto 1423 32.40 31.20

step
only Alliance
note Return the termites to Nathaniel Dumah.
turnin 5903
goto 1422 43.40 84.80

step
only Alliance
note Take the next part of A Plague Upon Thee from Nathaniel Dumah.
after 5903
accept 5904
goto 1422 43.40 84.80

step
only Alliance
note Place the Barrel of Plagueland Termites in the center of Northridge Lumber Mill.
turnin 5904
goto 1422 48.30 32.00

step
only Alliance
note Take the last part of A Plague Upon Thee from the termite barrel.
after 5904
optional
accept 6389
goto 1422 48.30 32.00

step
only Alliance
note Return the barrel to Nathaniel Dumah.
turnin 6389
goto 1422 43.40 84.80

step
only Alliance
note Take Little Pamela from Marlene Redpath south of Andorhal.
accept 5142
unless 5149
goto 1422 49.20 78.60

step
only Alliance
note Take A Cousin Abroad from Argent Officer Pureheart.
tip Keep it for Mount Hyjal.
optional
opens 55
accept 92842
goto 1422 43.00 83.50

step
only Alliance
note The Western Plaguelands are done. Winterspring is the next Alliance map.
tip Fly to Menethil Harbor, take the boat to Auberdine, then fly to Everlook if the path is known. Otherwise go through Timbermaw Hold in northern Felwood.
confirm
]],
})
