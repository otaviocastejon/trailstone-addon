-- Original Alliance Winterspring guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1452 Winterspring, 1448 Felwood, 1446 Tanaris, 1449 Un'Goro, 1438 Teldrassil, 1457 Darnassus, 1423 Eastern Plaguelands, 1447 Azshara, 1422 Western Plaguelands.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "winterspring-alliance",
	title = "Winterspring (Alliance)",
	minLevel = 52,
	maxLevel = 60,
	only = "Alliance",
	next = "hyjal",
	text = [[
# Original Trailstone route for Alliance entering Winterspring.
guide Winterspring (Alliance)
level 52 60
fits 53
only Alliance
next hyjal

step
only Alliance
note Ride north through Timbermaw Hold or fly to Everlook. The Alliance flight master stands on the east side of town.
tip Bind at Innkeeper Vizzie. Everlook is the goblin town.
fly 1452 62.30 36.60
goto 1452 61.20 38.20

step
only Alliance
note Take Trouble in Winterspring! from Meggi Peppinrocker in Everlook.
accept 6603
unless 5082
goto 1452 60.70 38.20

step
only Alliance
note Carry Meggi's referral to Donova Snowden.
turnin 6603
goto 1452 31.30 45.20

step
only Alliance
note Take Threat of the Winterfall from Donova Snowden at the hot springs in western Winterspring.
accept 5082
goto 1452 31.30 45.20

step
only Alliance
note Take The Everlook Report from Gregor Greystone in Everlook.
accept 6028
goto 1452 61.30 39.00

step
only Alliance
note Take Duke Nicholas Zverenhoff from Gregor Greystone.
accept 6030
goto 1452 61.35 38.97

step
only Alliance
note Deliver Gregor's report to Argent Officer Pureheart at Chillwind Camp.
turnin 6028
goto 1422 43.60 84.50

step
only Alliance
note Take Are We There, Yeti? from Umi Rumplesnicker in Everlook.
accept 3783
goto 1452 60.90 37.60

step
only Alliance
note Take Luck Be With You from Witch Doctor Mau'ari in Everlook.
opens 55
accept 969
goto 1452 61.90 38.30

step
only Alliance
note Speak with Wynd Nightchaser in Starfall Village.
turnin 5250
turnin 5249
goto 1452 52.00 30.40

step
only Alliance
note Take The Ruins of Kel'Theril from Wynd Nightchaser.
opens 53
accept 5244
goto 1452 52.00 30.40

step
only Alliance
note Speak with Jaron Stoneshaper beside Wynd about the ruins of Kel'Theril.
turnin 5244
goto 1452 52.10 30.40

step
only Alliance
note Take Enraged Wildkin from Harlo Wigglesworth in Everlook.
opens 53
accept 6604
unless 4861
goto 1452 61.10 38.40

step
only Alliance
note Speak with Jaron Stoneshaper at Starfall.
turnin 6604
goto 1452 52.10 30.40

step
only Alliance
note Take the next part of Enraged Wildkin from Jaron Stoneshaper.
opens 53
accept 4861
goto 1452 52.10 30.40

step
only Alliance
note Kill eight Winterfall Pathfinders, eight Den Watchers, and eight Totemics in the western woods.
tip Winterfall furbolgs can drop an Empty Firewater Flask. Keep it for Donova.
kill 5082
goto 1452 39.80 42.70 Winterfall Totemic, Winterfall Pathfinder
also 1452 32.41 37.65 Winterfall Den Watcher, Winterfall Totemic, Winterfall Pathfinder

step
only Alliance
note Return the Winterfall hunt to Donova.
turnin 5082
goto 1452 31.30 45.20

step
only Alliance
note Use the Empty Firewater Flask in your bags to start Winterfall Firewater.
drop 12771
accept 5083

step
only Alliance
note Return the empty flask to Donova Snowden.
turnin 5083
goto 1452 31.30 45.20

step
only Alliance
note Take Falling to Corruption from Donova Snowden.
after 5083
accept 5084
goto 1452 31.30 45.20

step
only Alliance
note Inspect the Deadwood Cauldron in northern Felwood and take the goo sample.
quest 5084
goto 1448 60.20 5.80

step
only Alliance
note Search the Deadwood Cauldron to finish the quest.
turnin 5084
goto 1448 60.20 5.80

step
only Alliance
note Take Mystery Goo from the Deadwood Cauldron.
after 5084
accept 5085
goto 1448 60.20 5.80

step
only Alliance
note Carry the mystery goo back to Donova.
turnin 5085
goto 1452 31.30 45.20

step
only Alliance
note Take Toxic Horrors from Donova Snowden.
after 5085
optional
accept 5086
goto 1452 31.30 45.20

step
only Alliance
note Kill toxic horrors in Irontree Woods for three droplets.
collect 5086
goto 1448 48.91 24.66

step
only Alliance
note Return the droplets to Donova Snowden.
turnin 5086
goto 1452 31.30 45.20

step
only Alliance
note Take Winterfall Runners from Donova Snowden.
after 5086
optional
accept 5087
goto 1452 31.30 45.20

step
only Alliance
note Kill Winterfall Runners on the road to Felwood and loot a Winterfall Crate.
collect 5087
goto 1452 27.90 34.48

step
only Alliance
note Return the crate to Donova Snowden.
turnin 5087
goto 1452 31.30 45.20

step
only Alliance
note Take High Chief Winterfall from Donova Snowden.
group
after 5087
optional
accept 5121
goto 1452 31.30 45.20

step
only Alliance
note Kill High Chief Winterfall in Winterfall Village.
tip Loot the Crudely-written Log if he drops it. It starts The Final Piece.
kill 5121
goto 1452 69.60 38.30

step
only Alliance
note Return the Winterfall hunt to Donova.
turnin 5121
goto 1452 31.30 45.20

step
only Alliance
note Use the Crudely-written Log from your bags to start The Final Piece.
after 5087
accept 5123
goto 1452 31.30 45.20

step
only Alliance
note Return the chief's log to Donova.
turnin 5123
goto 1452 31.30 45.20

step
only Alliance
note Take Words of the High Chief from Donova Snowden.
after 5123
optional
accept 5128
goto 1452 31.30 45.20

step
only Alliance
note Deliver the log to Kelek Skykeeper at the Emerald Sanctuary.
turnin 5128
goto 1448 51.10 81.80

step
only Alliance
note Kill Ice Thistle yetis southeast of Everlook for ten Thick Yeti Furs.
collect 3783
goto 1452 67.00 44.20

step
only Alliance
note Return the fur to Umi Rumplesnicker.
turnin 3783
goto 1452 60.90 37.60

step
only Alliance
note Take the next part of Are We There, Yeti? from Umi Rumplesnicker.
after 3783
accept 977
goto 1452 60.90 37.60

step
only Alliance
note Kill Ice Thistle patriarchs and matriarchs in the southeastern cave for two Pristine Yeti Horns.
collect 977
via 1452 67.65 41.75 Yeti cave
goto 1452 68.90 41.00

step
only Alliance
note Return the horns to Umi Rumplesnicker.
turnin 977
goto 1452 60.90 37.60

step
only Alliance
note Take the last part of Are We There, Yeti? from Umi Rumplesnicker.
after 977
accept 5163
goto 1452 60.90 37.60

step
only Alliance
note Use Umi's Mechanical Yeti to scare Legacki in Everlook.
quest 5163
goto 1452 61.50 38.50

step
only Alliance
note Scare Sprinkle in Gadgetzan with the mechanical yeti.
quest 5163
goto 1446 51.00 26.80

step
only Alliance
note Scare Quixxil at Marshal's Refuge with the mechanical yeti.
quest 5163
goto 1449 43.60 9.40

step
only Alliance
note Return Umi's Mechanical Yeti to Umi Rumplesnicker.
turnin 5163
goto 1452 60.90 37.60

step
only Alliance
note Pick up ten Frostmaul Shards from the ground in the southern canyon.
tip The giants there are elite. They drop shards too, but you do not need to fight them.
collect 969
goto 1452 61.80 68.00

step
only Alliance
note Return the Frostmaul shards to Witch Doctor Mau'ari.
turnin 969
goto 1452 61.80 38.30

step
only Alliance
note Take Cache of Mau'ari from Witch Doctor Mau'ari.
opens 55
after 969
accept 975
goto 1452 61.80 38.30

step
only Alliance
note Speak with Witch Doctor Mau'ari again to finish Cache of Mau'ari.
turnin 975
goto 1452 61.80 38.30

step
only Alliance
note Inspect Jaron's damaged crate in southern Winterspring.
quest 4861
goto 1452 59.00 59.70

step
only Alliance
note Search the damaged crate to finish this part.
turnin 4861
goto 1452 58.99 59.79

step
only Alliance
note Take the next part of Enraged Wildkin from the damaged crate.
opens 53
after 4861
accept 4863
goto 1452 58.99 59.79

step
only Alliance
note Inspect Jaron's Wagon east of the crate.
quest 4863
goto 1452 61.40 60.70

step
only Alliance
note Look over Jaron's wagon.
turnin 4863
goto 1452 61.44 60.68

step
only Alliance
note Take the last part of Enraged Wildkin from Jaron's Wagon.
opens 53
after 4863
accept 4864
goto 1452 61.44 60.68

step
only Alliance
note Pick up Jaron's supplies by the wagon, then kill owlbeasts nearby for the Blue-feathered Amulet.
collect 4864
goto 1452 61.40 60.70

step
only Alliance
note Return Jaron's supplies and amulet to him at Starfall.
turnin 4864
goto 1452 52.00 30.40

step
only Alliance
note Take Troubled Spirits of Kel'Theril from Jaron Stoneshaper.
opens 53
after 5244
accept 5245
goto 1452 52.10 30.40

step
only Alliance
note Use Jaron's pick on the ice at Lake Kel'Theril to recover four relic fragments.
collect 5245
goto 1452 55.10 43.00

step
only Alliance
note Deliver the fragments to Aurora Skycaller near Northpass Tower.
turnin 5245
goto 1423 46.50 16.00

step
only Alliance
note Take Fragments of the Past from Aurora Skycaller.
opens 53
after 5245
accept 5246
goto 1423 46.50 16.00

step
only Alliance
note Recover the Sacred Highborne Writings from the Temple of Zin-Malor in Azshara.
collect 5246
goto 1447 41.50 52.50

step
only Alliance
note Return the Sacred Highborne Writings to Aurora Skycaller.
turnin 5246
goto 1423 46.50 16.00

step
only Alliance
note Take the next part of Fragments of the Past from Aurora Skycaller.
opens 53
after 5246
accept 5247
keep 12655 1 quiet
goto 1423 46.50 16.00

step
only Alliance
note Fill the vial at the dire pool along Eldreth Row in Dire Maul. Bring a group.
group
tip Aurora also wants an Enchanted Thorium Bar and five Crystal Restores.
collect 5247
goto 1444 58.90 36.00

step
only Alliance
note Return the bar, restores, and dire water to Aurora.
turnin 5247
goto 1423 46.50 16.00

step
only Alliance
note Take Tormented By the Past from Aurora Skycaller.
after 5247
optional
opens 53
accept 5248
goto 1423 46.50 16.00

step
only Alliance
note Speak with the Remorseful Highborne at Lake Kel'Theril.
turnin 5248
goto 1452 56.10 44.40

step
only Alliance
note Take Remorseful Highborne from the Remorseful Highborne.
after 5248
optional
opens 53
accept 5252
goto 1452 56.10 44.40

step
only Alliance
note Deliver the crystal to Wynd Nightchaser at Starfall.
turnin 5252
goto 1452 52.00 30.40

step
only Alliance
note Take The Crystal of Zin-Malor from Wynd Nightchaser.
after 5252
optional
opens 53
accept 5253
goto 1452 52.00 30.40

step
only Alliance
note Take Moontouched Wildkin from Erelas Ambersky in Rut'theran Village.
optional
accept 978
goto 1438 55.40 92.00

step
only Alliance
note Pick up ten Moontouched Feathers from the ground across Winterspring.
collect 978
goto 1452 49.50 40.80

step
only Alliance
note Return the feathers to Erelas Ambersky at Rut'theran Village.
turnin 978
goto 1438 55.40 92.00

step
only Alliance
note Take Find Ranshalla from Erelas Ambersky.
after 978
accept 979
goto 1438 55.40 92.00

step
only Alliance
note Find Ranshalla by the stone arch at Owl Wing Thicket.
turnin 979
goto 1452 63.00 59.40

step
only Alliance
note Take Guardians of the Altar from Ranshalla.
after 979
optional
accept 4901
goto 1452 63.00 59.40

step
only Alliance
note Protect Ranshalla while she lights the five cave torches and the Altar of Elune.
quest 4901
goto 1452 63.00 59.40

step
only Alliance
note Report the altar to Erelas at Rut'theran.
turnin 4901
goto 1438 55.40 92.00

step
only Alliance
note Take Wildkin of Elune from Erelas Ambersky.
after 4901
optional
accept 4902
goto 1438 55.40 92.00

step
only Alliance
note Deliver Erelas's findings to Arch Druid Fandral Staghelm in Darnassus.
turnin 4902
goto 1457 34.80 9.00

step
only Alliance
note Deliver the Crystal of Zin-Malor to Arch Druid Fandral Staghelm in Darnassus.
turnin 5253
goto 1457 34.80 9.00

step
only Alliance
note Take Shroud of the Winter Wilds from Evie Whirlbrew in Everlook.
optional
opens 55
accept 92859
goto 1452 60.80 37.80

step
only Alliance
note Kill Chillwind chimaeras north of Everlook for five Chillwind Chimaera Furs.
collect 92859
goto 1452 60.40 21.80 Chillwind Chimaera Fur

step
only Alliance
note Kill Winterspring owls and screechers for five Winterspring Owl Feathers.
collect 92859
goto 1452 60.40 61.10 Winterspring Owl Feather

step
only Alliance
note Return the fur and feathers to Evie Whirlbrew.
turnin 92859
goto 1452 60.80 37.80

step
only Alliance
note Take Sister Pamela from Jessica Redpath in Everlook.
tip Keep it until the Eastern Plaguelands. Pamela is in Darrowshire.
accept 5601
unless 5149
goto 1452 61.30 39.00

step
only Alliance
note Take Rocket Gnomes from Wennzut Togglespring in western Winterspring.
optional
accept 92094
goto 1452 27.70 44.10

step
only Alliance
note Winterspring is done. Mount Hyjal is next.
tip Leave through Darkwhisper Gorge in the south. The tunnel at its end opens on Hyjal.
confirm
]],
})
