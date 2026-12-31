-- Original Horde Winterspring guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1452 Winterspring, 1448 Felwood, 1446 Tanaris, 1449 Un'Goro, 1456 Thunder Bluff, 1423 Eastern Plaguelands, 1422 Western Plaguelands, 1420 Tirisfal Glades.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "winterspring-horde",
	title = "Winterspring (Horde)",
	minLevel = 52,
	maxLevel = 60,
	only = "Horde",
	next = "hyjal",
	text = [[
# Original Trailstone route for Horde entering Winterspring.
guide Winterspring (Horde)
level 52 60
fits 53
only Horde
next hyjal

step
only Horde
note Ride north through Timbermaw Hold or fly to Everlook. The Horde flight master stands on the west side of town.
tip Bind at Innkeeper Vizzie.
fly 1452 60.50 36.30
goto 1452 61.20 38.20

step
only Horde
note Take Trouble in Winterspring! from Meggi Peppinrocker in Everlook.
accept 6603
unless 5082
goto 1452 60.70 38.20

step
only Horde
note Carry Meggi's referral to Donova Snowden.
turnin 6603
goto 1452 31.30 45.20

step
only Horde
note Take Threat of the Winterfall from Donova Snowden at the hot springs in western Winterspring.
accept 5082
goto 1452 31.30 45.20

step
only Horde
note Take The Everlook Report from Gregor Greystone in Everlook.
accept 6029
goto 1452 61.30 39.00

step
only Horde
note Take Duke Nicholas Zverenhoff from Gregor Greystone.
accept 6030
goto 1452 61.35 38.97

step
only Horde
note Deliver Gregor's report to Argent Officer Garush at the Bulwark.
turnin 6029
goto 1420 83.10 68.90

step
only Horde
note Take A Strange One from Harlo Wigglesworth in Everlook.
accept 6605
unless 4505
goto 1452 61.10 38.40

step
only Horde
note Carry Harlo's request to Winna Hazzard at Bloodvenom Post.
turnin 6605
goto 1448 34.20 52.40

step
only Horde
note Take A Little Luck from Harlo Wigglesworth in Everlook.
opens 55
accept 6606
goto 1452 61.10 38.40

step
only Horde
note Speak with Witch Doctor Mau'ari about the lucky charm.
turnin 6606
goto 1452 61.90 38.30

step
only Horde
note Take Are We There, Yeti? from Umi Rumplesnicker in Everlook.
accept 3783
goto 1452 60.90 37.60

step
only Horde
note Take Luck Be With You from Witch Doctor Mau'ari in Everlook.
opens 55
accept 969
goto 1452 61.90 38.30

step
only Horde
note Take Ursius of the Shardtooth from Storm Shadowhoof in Everlook.
group
opens 53
accept 5054
goto 1452 61.90 38.40

step
only Horde
note Kill eight Winterfall Pathfinders, eight Den Watchers, and eight Totemics in the western woods.
tip Winterfall furbolgs can drop an Empty Firewater Flask. Keep it for Donova.
kill 5082
goto 1452 39.80 42.70 Winterfall Totemic, Winterfall Pathfinder
also 1452 32.41 37.65 Winterfall Den Watcher, Winterfall Totemic, Winterfall Pathfinder

step
only Horde
note Return the Winterfall hunt to Donova.
turnin 5082
goto 1452 31.30 45.20

step
only Horde
note Use the Empty Firewater Flask in your bags to start Winterfall Firewater.
drop 12771
accept 5083

step
only Horde
note Return the empty flask to Donova Snowden.
turnin 5083
goto 1452 31.30 45.20

step
only Horde
note Take Falling to Corruption from Donova Snowden.
after 5083
accept 5084
goto 1452 31.30 45.20

step
only Horde
note Inspect the Deadwood Cauldron in northern Felwood.
quest 5084
goto 1448 60.20 5.80

step
only Horde
note Search the Deadwood Cauldron to finish the quest.
turnin 5084
goto 1448 60.20 5.80

step
only Horde
note Take Mystery Goo from the Deadwood Cauldron.
after 5084
accept 5085
goto 1448 60.20 5.80

step
only Horde
note Carry the mystery goo back to Donova.
turnin 5085
goto 1452 31.30 45.20

step
only Horde
note Take Toxic Horrors from Donova Snowden.
after 5085
optional
accept 5086
goto 1452 31.30 45.20

step
only Horde
note Kill toxic horrors in Irontree Woods for three droplets.
collect 5086
goto 1448 48.91 24.66

step
only Horde
note Return the droplets to Donova Snowden.
turnin 5086
goto 1452 31.30 45.20

step
only Horde
note Take Winterfall Runners from Donova Snowden.
after 5086
optional
accept 5087
goto 1452 31.30 45.20

step
only Horde
note Kill Winterfall Runners on the road to Felwood and loot a Winterfall Crate.
collect 5087
goto 1452 27.90 34.48

step
only Horde
note Return the crate to Donova Snowden.
turnin 5087
goto 1452 31.30 45.20

step
only Horde
note Take High Chief Winterfall from Donova Snowden.
group
after 5087
optional
accept 5121
goto 1452 31.30 45.20

step
only Horde
note Kill High Chief Winterfall in Winterfall Village.
tip Loot the Crudely-written Log if he drops it. It starts The Final Piece.
kill 5121
goto 1452 69.60 38.30

step
only Horde
note Return the Winterfall hunt to Donova.
turnin 5121
goto 1452 31.30 45.20

step
only Horde
note Use the Crudely-written Log from your bags to start The Final Piece.
after 5087
accept 5123
goto 1452 31.30 45.20

step
only Horde
note Return the chief's log to Donova.
turnin 5123
goto 1452 31.30 45.20

step
only Horde
note Take Words of the High Chief from Donova Snowden.
after 5123
optional
accept 5128
goto 1452 31.30 45.20

step
only Horde
note Deliver the log to Kelek Skykeeper at the Emerald Sanctuary.
turnin 5128
goto 1448 51.10 81.80

step
only Horde
note Kill Ice Thistle yetis southeast of Everlook for ten Thick Yeti Furs.
collect 3783
goto 1452 67.00 44.20

step
only Horde
note Return the fur to Umi Rumplesnicker.
turnin 3783
goto 1452 60.90 37.60

step
only Horde
note Take the next part of Are We There, Yeti? from Umi Rumplesnicker.
after 3783
accept 977
goto 1452 60.90 37.60

step
only Horde
note Kill Ice Thistle patriarchs and matriarchs in the southeastern cave for two Pristine Yeti Horns.
collect 977
via 1452 67.65 41.75 Yeti cave
goto 1452 68.90 41.00

step
only Horde
note Return the horns to Umi Rumplesnicker.
turnin 977
goto 1452 60.90 37.60

step
only Horde
note Take the last part of Are We There, Yeti? from Umi Rumplesnicker.
after 977
accept 5163
goto 1452 60.90 37.60

step
only Horde
note Use Umi's Mechanical Yeti to scare Legacki in Everlook.
quest 5163
goto 1452 61.50 38.50

step
only Horde
note Scare Sprinkle in Gadgetzan with the mechanical yeti.
quest 5163
goto 1446 51.00 26.80

step
only Horde
note Scare Quixxil at Marshal's Refuge with the mechanical yeti.
quest 5163
goto 1449 43.60 9.40

step
only Horde
note Return Umi's Mechanical Yeti to Umi Rumplesnicker.
turnin 5163
goto 1452 60.90 37.60

step
only Horde
note Pick up ten Frostmaul Shards from the ground in the southern canyon.
tip The giants there are elite. They drop shards too, but you do not need to fight them.
collect 969
goto 1452 61.80 68.00

step
only Horde
note Return the Frostmaul shards to Witch Doctor Mau'ari.
turnin 969
goto 1452 61.80 38.30

step
only Horde
note Take Cache of Mau'ari from Witch Doctor Mau'ari.
opens 55
after 969
accept 975
goto 1452 61.80 38.30

step
only Horde
note Speak with Witch Doctor Mau'ari again to finish Cache of Mau'ari.
turnin 975
goto 1452 61.80 38.30

step
only Horde
note Kill Ursius north of Everlook.
kill 5054
goto 1452 60.90 32.90

step
only Horde
note Tell Storm Shadowhoof that Ursius is dead.
turnin 5054
goto 1452 61.90 38.40

step
only Horde
note Take Brumeran of the Chillwind from Storm Shadowhoof.
group
opens 53
after 5054
accept 5055
goto 1452 61.90 38.40

step
only Horde
note Kill Brumeran south of Everlook.
kill 5055
goto 1452 62.50 57.90

step
only Horde
note Tell Storm Shadowhoof that Brumeran is dead.
turnin 5055
goto 1452 61.90 38.40

step
only Horde
note Take Shy-Rotam from Storm Shadowhoof.
group
opens 53
after 5055
accept 5056
goto 1452 61.90 38.40

step
only Horde
note Kill frostsabers around Frostsaber Rock for their sacred meat.
collect 5056
goto 1452 49.80 9.80

step
only Horde
note Use the meat to summon Shy-Rotam and kill him.
kill 5056
goto 1452 49.80 9.80

step
only Horde
note Tell Storm Shadowhoof that Shy-Rotam is dead.
turnin 5056
goto 1452 61.90 38.40

step
only Horde
note Take Past Endeavors from Storm Shadowhoof.
after 5056
optional
opens 53
accept 5057
goto 1452 61.90 38.40

step
only Horde
note Speak with Storm Shadowhoof again to finish Past Endeavors.
turnin 5057
goto 1452 61.90 38.40

step
only Horde
note Take Shardtooth Pulling from Sarna Brownhorn in northern Winterspring.
optional
opens 55
accept 97264
goto 1452 58.30 12.80

step
only Horde
note Take Two-Headed Ravagers from Rilan Howard at the same camp.
optional
opens 55
accept 97403
goto 1452 58.30 12.90

step
only Horde
note Kill twelve Elder Shardtooth bears in the northern woods.
kill 97264
goto 1452 61.53 27.28

step
only Horde
note Kill fifteen Chillwind Ravagers around the northern camp.
kill 97403
goto 1452 54.50 20.90

step
only Horde
note Return the Elder Shardtooth hunt to Sarna Brownhorn.
turnin 97264
goto 1452 58.30 12.80

step
only Horde
note Return the Chillwind Ravager hunt to Rilan Howard.
turnin 97403
goto 1452 58.30 12.90

step
only Horde
note Take Too Bad to Bear from Sarna Brownhorn.
after 97264 97403
optional
opens 55
accept 97404
goto 1452 58.30 12.80

step
only Horde
note Kill Kuroma and Kamuro on the far north ridge and take both heads.
collect 97404
goto 1452 59.40 10.60

step
only Horde
note Return both matriarch heads to Sarna Brownhorn.
turnin 97404
goto 1452 58.30 12.80

step
only Horde
note Take Shroud of the Winter Wilds from Evie Whirlbrew in Everlook.
optional
opens 55
accept 92859
goto 1452 60.80 37.80

step
only Horde
note Kill Chillwind chimaeras north of Everlook for five Chillwind Chimaera Furs.
collect 92859
goto 1452 60.40 21.80 Chillwind Chimaera Fur

step
only Horde
note Kill Winterspring owls and screechers for five Winterspring Owl Feathers.
collect 92859
goto 1452 60.40 61.10 Winterspring Owl Feather

step
only Horde
note Return the fur and feathers to Evie Whirlbrew.
turnin 92859
goto 1452 60.80 37.80

step
only Horde
note Take Sister Pamela from Jessica Redpath in Everlook.
tip Keep it until the Eastern Plaguelands. Pamela is in Darrowshire.
accept 5601
unless 5149
goto 1452 61.30 39.00

step
only Horde
note Winterspring is done. Mount Hyjal is next.
tip Leave through Darkwhisper Gorge in the south. The tunnel at its end opens on Hyjal.
confirm
]],
})
