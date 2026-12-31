-- Original Horde Western Plaguelands guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1422 Western Plaguelands, 1423 Eastern Plaguelands, 1420 Tirisfal Glades, 1458 Undercity, 1456 Thunder Bluff.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "plaguelands-horde",
	title = "Western Plaguelands (Horde)",
	minLevel = 50,
	maxLevel = 58,
	only = "Horde",
	next = "winterspring-horde",
	text = [[
# Original Trailstone route for Horde entering the Western Plaguelands.
guide Western Plaguelands (Horde)
level 50 58
fits 52
only Horde
next winterspring-horde

step
only Horde
note Ride east from Undercity to The Bulwark. High Executor Derrington holds the wall.
tip The Bulwark sits on the Tirisfal side of the gate at 83.10, 68.90.
goto 1420 83.10 68.90

step
only Horde
note Hand the city call to High Executor Derrington if one is still in your log.
turnin 5093
turnin 5094
turnin 5095
goto 1420 83.10 68.90

step
only Horde
note Take Scarlet Diversions from High Executor Derrington.
accept 5096
goto 1420 83.10 68.90

step
only Horde
note Take Flame in a Bottle from the incendiary box at the Bulwark.
collect 5096
goto 1420 83.10 69.10

step
only Horde
note Burn the Scarlet command tent between Felstone Field and Dalson's Tears, then plant the banner.
quest 5096
goto 1422 40.80 53.00

step
only Horde
note Return to High Executor Derrington and report the camp burned.
turnin 5096
goto 1420 83.10 68.90

step
only Horde
note Take All Along the Watchtowers from High Executor Derrington.
after 5096
accept 5098
goto 1420 83.10 68.90

step
only Horde
note Stand in the doorway of the first Andorhal tower and use the Beacon Torch.
tip All four towers are marked the same way.
quest 5098
goto 1422 40.05 71.60

step
only Horde
note Mark the second Andorhal tower from its doorway.
quest 5098
goto 1422 42.33 66.24

step
only Horde
note Mark the third Andorhal tower from its doorway.
quest 5098
goto 1422 44.30 63.25

step
only Horde
note Mark the fourth Andorhal tower from its doorway.
quest 5098
goto 1422 46.62 71.05

step
only Horde
note Return the tower marks to High Executor Derrington.
turnin 5098
goto 1420 83.10 68.90

step
only Horde
note Take The Scourge Cauldrons from High Executor Derrington.
after 5096
accept 5228
goto 1420 83.10 68.90

step
only Horde
note Speak with Shadow Priestess Vandis.
turnin 5228
goto 1420 83.00 71.90

step
only Horde
note Take Target: Felstone Field from Shadow Priestess Vandis.
after 5228
accept 5229
goto 1420 83.00 71.90

step
only Horde
note Defeat Cauldron Lord Bilemaw and take the cauldron key.
kill 5229
goto 1422 37.60 57.20

step
only Horde
note Unlock the Felstone cauldron and fill the bottle.
quest 5229
goto 1422 37.60 57.20

step
only Horde
note Use the key on the Felstone cauldron and shut it down.
turnin 5229
goto 1422 37.25 56.78

step
only Horde
note Take Return to the Bulwark from the Felstone cauldron.
after 5229
accept 5230
goto 1422 37.25 56.78

step
only Horde
note Return the Felstone sample to Shadow Priestess Vandis.
turnin 5230
goto 1420 83.00 71.90

step
only Horde
note Take Target: Dalson's Tears from Shadow Priestess Vandis.
after 5230
accept 5231
goto 1420 83.00 71.90

step
only Horde
note Defeat Cauldron Lord Malvinious and take the cauldron key.
kill 5231
goto 1422 46.60 52.00

step
only Horde
note Unlock the Dalson's Tears cauldron and fill the bottle.
quest 5231
goto 1422 46.60 52.00

step
only Horde
note Use the key on the Dalson's Tears cauldron and shut it down.
turnin 5231
goto 1422 46.18 51.90

step
only Horde
note Take Return to the Bulwark from the Dalson's Tears cauldron.
after 5231
accept 5232
goto 1422 46.18 51.90

step
only Horde
note Return the Dalson's Tears sample to Shadow Priestess Vandis.
turnin 5232
goto 1420 83.00 71.90

step
only Horde
note Take Target: Writhing Haunt from Shadow Priestess Vandis.
after 5232
accept 5233
goto 1420 83.00 71.90

step
only Horde
note Defeat Cauldron Lord Razarch and take the cauldron key.
kill 5233
goto 1422 52.50 65.80

step
only Horde
note Unlock the Writhing Haunt cauldron and fill the bottle.
quest 5233
goto 1422 52.50 65.80

step
only Horde
note Use the key on the Writhing Haunt cauldron and shut it down.
turnin 5233
goto 1422 53.02 65.61

step
only Horde
note Take Return to the Bulwark from the Writhing Haunt cauldron.
after 5233
accept 5234
goto 1422 53.02 65.61

step
only Horde
note Return the Writhing Haunt sample to Shadow Priestess Vandis.
turnin 5234
goto 1420 83.00 71.90

step
only Horde
note Take Target: Gahrron's Withering from Shadow Priestess Vandis.
after 5234
accept 5235
goto 1420 83.00 71.90

step
only Horde
note Defeat Cauldron Lord Soulwrath and take the cauldron key.
kill 5235
goto 1422 62.50 58.60

step
only Horde
note Unlock the Gahrron's Withering cauldron and fill the bottle.
quest 5235
goto 1422 62.50 58.60

step
only Horde
note Use the key on the Gahrron's Withering cauldron and shut it down.
turnin 5235
goto 1422 62.54 58.47

step
only Horde
note Take Return to the Bulwark from the Gahrron's Withering cauldron.
after 5235
accept 5236
goto 1422 62.54 58.47

step
only Horde
note Return the final sample to Vandis.
turnin 5236
goto 1420 83.00 71.90

step
only Horde
note Take Mission Accomplished from Derrington.
after 5236
accept 5238
goto 1420 83.10 68.90

step
only Horde
note Deliver Mission Accomplished to High Executor Derrington.
turnin 5238
goto 1420 83.10 68.90

step
only Horde
note Take A Matter of Time from Chromie in the Andorhal inn.
opens 53
accept 4971
goto 1422 39.50 66.80

step
only Horde
note Use the temporal displacer near the Andorhal silos and kill the parasites.
kill 4971
goto 1422 47.60 61.50

step
only Horde
note Return to Chromie and report the parasites dead.
turnin 4971
goto 1422 39.50 66.80

step
only Horde
note Take Counting Out Time from Chromie.
opens 53
after 4971
accept 4972
goto 1422 39.50 66.80

step
only Horde
note Collect five Andorhal watches from the lockboxes among the ruined buildings.
collect 4972
goto 1422 43.00 70.10

step
only Horde
note Return the watches to Chromie.
turnin 4972
goto 1422 39.50 66.80

step
only Horde
note Take Mrs. Dalson's Diary from the diary in the Dalson's Tears farmhouse.
opens 52
accept 5058
goto 1422 47.80 50.60

step
only Horde
note Read Mrs. Dalson's Diary in the same farmhouse.
turnin 5058
goto 1422 47.80 50.60

step
only Horde
note Take Locked Away from the locked cabinet.
opens 52
accept 5060
goto 1422 47.80 50.60

step
only Horde
note Kill Farmer Dalson at the outhouse for the cabinet key.
tip The outhouse key drops from the Wandering Skeleton.
quest 5060
goto 1422 47.40 49.60

step
only Horde
note Open the locked cabinet with the key.
turnin 5060
goto 1422 47.40 49.60

step
only Horde
note Take Better Late Than Never from Janice Felstone at Felstone Field.
optional
accept 5021
goto 1422 38.40 54.00

step
only Horde
note Find Janice's Parcel in the barn beside the house.
turnin 5021
goto 1422 38.80 55.20

step
only Horde
note Take the next part of Better Late Than Never from Janice's Parcel.
after 5021
optional
accept 5023
goto 1422 38.80 55.20

step
only Horde
note Deliver Janice's Parcel to Royal Overseer Bauhaus in Undercity.
turnin 5023
goto 1458 69.60 43.40

step
only Horde
note Take The Jeremiah Blues from Royal Overseer Bauhaus.
after 5023
optional
accept 5049
goto 1458 69.60 43.40

step
only Horde
note Carry the parcel to Jeremiah Payson in Undercity.
turnin 5049
goto 1458 67.40 43.80

step
only Horde
note Carry Rin'ji's Secret to Oran Snakewrithe in Undercity.
turnin 2782
goto 1458 73.06 32.85

step
only Horde
note Take Good Luck Charm from Jeremiah Payson.
optional
accept 5050
goto 1458 67.40 43.80

step
only Horde
note Return the half-charm to Janice Felstone.
turnin 5050
goto 1422 38.40 54.00

step
only Horde
note Take Two Halves Become One from Janice Felstone.
after 5050
optional
accept 5051
goto 1422 38.40 54.00

step
only Horde
note Kill Jabbering Ghouls around Felstone Field for the other half-charm, then combine the halves.
collect 5051
goto 1422 38.00 56.40

step
only Horde
note Return the assembled charm to Janice Felstone.
turnin 5051
goto 1422 38.40 54.00

step
only Horde
note Take A Plague Upon Thee from Mickey Levine at the Bulwark.
accept 5901
goto 1420 83.30 72.30

step
only Horde
note Use the Empty Termite Jar on Large Termite Mounds in Plaguewood until you have one hundred termites.
collect 5901
goto 1423 32.40 31.20

step
only Horde
note Return the termites to Mickey Levine.
turnin 5901
goto 1420 83.30 72.30

step
only Horde
note Take the next part of A Plague Upon Thee from Mickey Levine.
after 5901
accept 5902
goto 1420 83.30 72.30

step
only Horde
note Place the Barrel of Plagueland Termites in the center of Northridge Lumber Mill.
turnin 5902
goto 1422 48.30 32.00

step
only Horde
note Take the last part of A Plague Upon Thee from the termite barrel.
after 5902
optional
accept 6390
goto 1422 48.30 32.00

step
only Horde
note Return the barrel to Mickey Levine.
turnin 6390
goto 1420 83.30 72.30

step
only Horde
note Take Little Pamela from Marlene Redpath south of Andorhal.
accept 5142
unless 5149
goto 1422 49.20 78.60

step
only Horde
note Take A Cousin Abroad from Argent Officer Garush.
tip Keep it for Mount Hyjal.
optional
opens 55
accept 97319
goto 1420 83.20 68.50

step
only Horde
note Take Alas, Andorhal from High Executor Derrington.
group
after 5098
accept 105
goto 1420 83.10 68.90

step
only Horde
note Kill Araj the Summoner in the middle of Andorhal and take the shard from his phylactery.
tip Araj is elite, so bring a group.
collect 105
goto 1422 45.30 69.20

step
only Horde
note Return Araj's phylactery shard to High Executor Derrington at the Bulwark.
turnin 105
goto 1420 83.10 68.90

step
only Horde
note Take The Wildlife Suffers Too from Mulgris Deepriver at the Writhing Haunt.
opens 51
accept 4984
goto 1422 53.80 64.70

step
only Horde
note Kill eight Diseased Wolves in the fields north of the haunt.
kill 4984
goto 1422 45.40 48.00

step
only Horde
note Return the wolf hunt to Mulgris Deepriver.
turnin 4984
goto 1422 53.80 64.70

step
only Horde
note Take the next part of The Wildlife Suffers Too from Mulgris Deepriver.
opens 51
after 4984
accept 4985
goto 1422 53.80 64.70

step
only Horde
note Kill eight Diseased Grizzlies near the eastern border.
kill 4985
goto 1422 55.60 51.80

step
only Horde
note Return the second wildlife hunt to Mulgris Deepriver.
turnin 4985
goto 1422 53.80 64.70

step
only Horde
note Take Glyphed Oaken Branch from Mulgris Deepriver.
opens 51
after 4985
accept 4987
goto 1422 53.80 64.70

step
only Horde
note Deliver the Glyphed Oaken Branch to Nara Wildmane on Elder Rise.
turnin 4987
goto 1456 75.60 31.20

step
only Horde
note Take Argent Dawn Commission from Argent Officer Garush.
accept 5405
goto 1420 83.10 68.90

step
only Horde
note Speak with Argent Officer Garush again for the commission trinket.
turnin 5405
goto 1420 83.10 68.90

step
only Horde
note Take Unfinished Business from Kirsta Deepshadow west of Hearthglen.
accept 6004
goto 1422 51.90 28.10

step
only Horde
note Kill two Scarlet medics, hunters, magi, and knights along Hearthglen Pass.
kill 6004
goto 1422 50.40 43.20 Scarlet Mage, Scarlet Medic, Scarlet Hunter, Scarlet Knight
also 1422 53.60 37.67 Scarlet Mage, Scarlet Knight
also 1422 40.27 52.16 Scarlet Medic, Scarlet Hunter
also 1422 47.05 34.40 Scarlet Knight

step
only Horde
note Return the patrol hunt to Kirsta Deepshadow.
turnin 6004
goto 1422 51.90 28.10

step
only Horde
note Take the next part of Unfinished Business from Kirsta Deepshadow.
after 6004
accept 6023
goto 1422 51.90 28.10

step
only Horde
note Kill Huntsman Radley and Cavalier Durgen along Hearthglen Pass.
kill 6023
goto 1422 57.83 36.10 Huntsman Radley
also 1422 55.00 24.00 Cavalier Durgen
each

step
only Horde
note Return the officer hunt to Kirsta Deepshadow.
turnin 6023
goto 1422 51.90 28.10

step
only Horde
note Take the last part of Unfinished Business from Kirsta Deepshadow.
after 6023
accept 6025
goto 1422 51.90 28.10

step
only Horde
note Enter Hearthglen, find a high vantage, and gauge the Scarlet forces.
quest 6025
goto 1422 45.40 18.40

step
only Horde
note Return the Hearthglen report to Kirsta Deepshadow.
turnin 6025
goto 1422 51.90 28.10

step
only Horde
note The Western Plaguelands are done. Winterspring is the next Horde map.
tip Take the Undercity zeppelin to Orgrimmar, then fly to Everlook if the path is known. Otherwise go through Timbermaw Hold in northern Felwood.
confirm
]],
})
