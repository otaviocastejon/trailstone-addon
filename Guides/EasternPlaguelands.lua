-- Original Eastern Plaguelands guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1423 Eastern Plaguelands, 1422 Western Plaguelands, 1453 Stormwind, 1454 Orgrimmar, 1458 Undercity.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "eastern-plaguelands",
	title = "Eastern Plaguelands",
	minLevel = 53,
	maxLevel = 60,
	next = "blasted",
	text = [[
# Original Trailstone route for the Eastern Plaguelands.
guide Eastern Plaguelands
level 53 60
fits 54
next blasted

step
note Travel to Light's Hope Chapel and learn its flight path.
tip Bind at the chapel inn. Light's Hope is the shared hub. Craftsman Wilhelm repairs at Friendly standing with the Argent Dawn.
goto 1423 71.80 48.50

step
note Take Argent Dawn Commission from Duke Nicholas Zverenhoff at Light's Hope Chapel.
accept 5503
goto 1423 71.60 50.10

step
note Speak with Duke Nicholas Zverenhoff again to receive the commission trinket.
turnin 5503
goto 1423 71.60 50.10

step
note Give Gregor's book to Duke Nicholas Zverenhoff.
turnin 6030
goto 1423 71.63 50.09

step
note Take River Ends from the Fallen Skyborne on the Thondroril bank.
optional
accept 7790
goto 1422 70.09 44.12

step
note Follow the Thondroril north to the remains west of Terrorweb Tunnel.
quest 7790
goto 1423 4.00 33.10

step
note Report the river find to the Argent Wayfinder.
turnin 7790
goto 1423 4.00 33.10

step
note Take Rapid Escape from the Argent Wayfinder.
after 7790
optional
accept 8152
goto 1423 4.00 33.10

step
note Deliver the waterlogged clues to the Argent Medic at Light's Hope.
turnin 8152
goto 1423 70.90 48.20

step
note Take Argent Arbiter from the Argent Medic.
after 8152
optional
accept 97986
goto 1423 70.90 48.20

step
note Speak with the Argent Medic at the field camp northwest of Blackwood Lake.
turnin 97986
goto 1423 40.60 35.40

step
note Take Bleeding Edge from the Argent Medic.
after 97986
optional
accept 98109
goto 1423 40.60 35.40

step
note Speak with Adon northwest of Northdale, near the road to Quel'Thalas.
turnin 98109
goto 1423 50.90 11.50

step
only Alliance
note Take Stormwind's High Order from Adon.
after 98109
optional
accept 97987
goto 1423 50.90 11.50

step
only Alliance
note Report Adon's account to Saera Wirraway in Stormwind Park.
turnin 97987
goto 1453 78.61 48.10

step
only Horde
note Take Orgrimmar's Windshapers from Adon.
after 98109
optional
accept 97988
goto 1423 50.90 11.50

step
only Horde
note Report Adon's account to Corswyn Aseril in Orgrimmar's Valley of Wisdom.
turnin 97988
goto 1454 38.10 39.00

step
note Take Little Pamela from Marlene Redpath in the Western Plaguelands.
tip You do not need it if you already hold Sister Pamela from Jessica Redpath.
accept 5142
unless 5149
goto 1422 49.20 78.60

step
note Speak with Pamela Redpath in Darrowshire.
turnin 5142
turnin 5601
goto 1423 31.10 78.00

step
note Take Pamela's Doll from Pamela Redpath.
accept 5149
goto 1423 31.10 78.00

step
note Collect Pamela's Doll's Head, Left Side, and Right Side in the Darrowshire houses and assemble the doll.
collect 5149
goto 1423 36.40 90.80

step
note Return the assembled doll to Pamela Redpath.
turnin 5149
goto 1423 31.10 78.00

step
note Take Auntie Marlene from Pamela Redpath.
after 5149
accept 5152
goto 1423 31.10 78.00

step
note Take Uncle Carlin from Pamela Redpath.
after 5149
accept 5241
unless 5211
goto 1423 31.10 78.00

step
note Carry Pamela's request back to Auntie Marlene south of Andorhal.
turnin 5152
goto 1422 49.20 78.60

step
note Take A Strange Historian from Auntie Marlene.
after 5152
accept 5153
goto 1422 49.20 78.60

step
note Recover Joseph's Wedding Ring beneath his monument outside Marlene's house.
collect 5153
goto 1422 49.60 76.80

step
note Take Joseph's wedding ring to Chromie in Andorhal.
turnin 5153
goto 1422 39.50 66.80

step
note Take The Annals of Darrowshire from Chromie.
after 5153
accept 5154
goto 1422 39.50 66.80

step
note Recover the Annals of Darrowshire from Andorhal's city hall.
collect 5154
goto 1422 43.42 68.78

step
note Return the Annals of Darrowshire to Chromie.
turnin 5154
goto 1422 39.50 66.80

step
note Take Brother Carlin from Chromie.
after 5154
accept 5210
goto 1422 39.50 66.80

step
note Take Chromie's Extended Annals to Carlin Redpath at Light's Hope.
turnin 5210
goto 1423 71.70 50.10

step
note Take Heroes of Darrowshire from Carlin Redpath.
after 5210
accept 5168
goto 1423 71.70 50.10

step
note Take Villains of Darrowshire from Carlin Redpath.
after 5210
accept 5181
goto 1423 71.70 50.10

step
note Recover Davil's Libram from Hearthglen's town hall.
collect 5168
goto 1422 42.50 19.00 Davil's Libram

step
note Recover Redpath's Shield near the Gahrron's Withering barn.
collect 5168
goto 1422 63.79 57.19 Redpath's Shield

step
note Recover the Skull of Horgus from the lake northwest of Corin's Crossing.
collect 5181
goto 1423 44.42 41.06 Skull of Horgus

step
note Recover the Shattered Sword of Marduk from the gorge west of Corin's Crossing.
collect 5181
goto 1423 46.86 55.43 Shattered Sword of Marduk

step
note Return the libram, the shield, the skull, and the sword to Carlin Redpath.
turnin 5168
turnin 5181
goto 1423 71.70 50.10

step
note Take Marauders of Darrowshire from Carlin Redpath.
after 5168 5181
accept 5206
goto 1423 71.70 50.10

step
note Use Carlin's Mystic Crystal on Scourge Champions and collect five Resonating Skulls.
collect 5206
goto 1423 77.20 49.80

step
note Return the Resonating Skulls to Carlin Redpath.
turnin 5206
goto 1423 71.70 50.10

step
note Take Return to Chromie from Carlin Redpath.
after 5206
accept 5941
goto 1423 71.70 50.10

step
note Deliver Pamela's message to Carlin Redpath.
turnin 5241
goto 1423 71.70 50.10

step
note Take Defenders of Darrowshire from Carlin Redpath.
accept 5211
goto 1423 71.70 50.10

step
note Free fifteen Darrowshire spirits from the Plaguelands Scourge.
kill 5211
goto 1423 52.52 61.77

step
note Return the spirit hunt to Carlin Redpath.
turnin 5211
goto 1423 71.70 50.10

step
note Take the Bundle of Relics to Chromie in Andorhal.
turnin 5941
goto 1422 39.50 66.80

step
note Take The Battle of Darrowshire from Chromie. Bring a group.
group
opens 55
after 5941
accept 5721
goto 1422 39.50 66.80

step
note Place the Relic Bundle in Darrowshire's square and defeat Redpath the Corrupted.
tip Keep Davil and Captain Redpath alive, then speak with Joseph's spirit in the square.
quest 5721
goto 1423 31.10 77.98

step
note Report the battle to Pamela Redpath.
turnin 5721
goto 1423 31.10 78.00

step
note Take Hidden Treasures from Pamela Redpath.
after 5721
optional
accept 5942
goto 1423 31.10 78.00

step
note Open Joseph's Chest with Pamela's key.
turnin 5942
goto 1423 30.90 77.80

step
note Take Demon Dogs, Blood Tinged Skies, and Carrion Grubbage from Tirion Fordring west of the river.
accept 5542
accept 5543
accept 5544
goto 1423 5.20 35.60

step
note Hunt Plaguehound Runts near Tirion's camp, then Plaguehounds and Frenzied Plaguehounds farther north.
kill 5542
goto 1423 38.04 59.29 Plaguehound Runt
also 1423 48.06 49.08 Plaguehound
also 1423 45.00 35.00 Frenzied Plaguehound

step
note Kill thirty Plaguebats in the southern fields.
kill 5543
goto 1423 36.15 58.39

step
note Kill carrion grubs and devourers for fifteen Slabs of Carrion Worm Meat.
collect 5544
goto 1423 40.20 48.60
also 1423 48.07 46.89
also 1423 59.46 51.16

step
note Report all three hunts to Tirion Fordring.
turnin 5542
turnin 5543
turnin 5544
goto 1423 5.20 35.60

step
note Take Redemption from Tirion Fordring.
after 5542 5543 5544
accept 5742
goto 1423 5.20 35.60

step
note Sit and listen to Tirion's tale.
quest 5742
goto 1423 5.20 35.60

step
note Speak with Tirion again.
turnin 5742
goto 1423 5.20 35.60

step
note Take Of Forgotten Memories from Tirion Fordring.
after 5742
accept 5781
goto 1423 5.20 35.60

step
note Disturb the false grave behind the Undercroft, then kill Mercutio Filthgorger for Taelan's Hammer.
collect 5781
goto 1423 23.82 74.47

step
note Return Taelan's Hammer to Tirion Fordring.
turnin 5781
goto 1423 5.20 35.60

step
note Take Of Lost Honor from Tirion Fordring.
after 5781
accept 5845
goto 1423 5.20 35.60

step
note Recover the Symbol of Lost Honor from the bottom of the Northdale lake.
collect 5845
goto 1423 62.60 26.80

step
note Return the symbol to Tirion Fordring.
turnin 5845
goto 1423 5.20 35.60

step
note Take Of Love and Family from Tirion Fordring.
after 5845
accept 5846
goto 1423 5.20 35.60

step
note Speak with Artist Renfray in the house by the Caer Darrow dock in the Western Plaguelands.
turnin 5846
goto 1422 65.75 75.20
tip The painting recovery continues inside Stratholme. Use the Dungeons tab when you have a group.

step
note Take Zaeldarr the Outcast from Caretaker Alen at Light's Hope Chapel.
accept 6021
goto 1423 69.90 53.70

step
note Enter the Undercroft west of Light's Hope and kill Zaeldarr.
kill 6021
goto 1423 23.37 71.86

step
note Loot Zaeldarr's head.
collect 6021
goto 1423 23.37 71.86

step
note Take Hameya's Plea from the Torn Scroll on the Undercroft floor.
opens 54
accept 6024
goto 1423 22.90 72.96

step
note Return Zaeldarr's head to Caretaker Alen.
turnin 6021
goto 1423 69.90 53.70

step
note Kill Infiltrator Hameya in Zul'Mashar and loot his key.
collect 6024
goto 1423 62.24 10.63

step
note Use Hameya's key on the Mound of Dirt behind the Undercroft.
turnin 6024
goto 1423 23.58 73.79

step
note Take That's Asking A Lot from Smokey LaRue at Light's Hope Chapel.
tip He wants two Thorium Bars, a Golden Rod, eight Hi-Explosive Bombs, and eight Unstable Triggers.
opens 54
accept 6026
keep 12359 2 quiet
keep 11128 1 quiet
keep 10562 8 quiet
keep 10560 8 quiet
goto 1423 70.90 48.40

step
note Bring Smokey's demolition supplies back to Light's Hope.
turnin 6026
goto 1423 70.90 48.40

step
note Take When Smokey Sings, I Get Violent from Smokey LaRue.
after 6026
optional
opens 54
accept 6041
goto 1423 70.90 48.40

step
note Plant Smokey's compound in eight marked ziggurats and slaughterhouses in Plaguewood. Bring a group.
group
quest 6041
goto 1423 22.70 29.20

step
note Tell Smokey LaRue that the eight buildings are gone.
turnin 6041
goto 1423 70.90 48.40

step
only Priest
note Take A Warning from Eris Havenfire in Terrordale.
optional
opens 60
accept 7621
goto 1423 17.20 12.80

step
only Priest
note Speak with Eris Havenfire again to finish A Warning.
turnin 7621
goto 1423 17.20 12.80
tip The Balance of Light and Shadow continues from Eris. Leave that priest trial until you are ready to solo it.

step
note Take The Restless Souls from Caretaker Alen at Light's Hope Chapel.
opens 55
accept 5281
goto 1423 69.93 53.72

step
note Take Augustus' Receipt Book from Augustus the Touched in Terrordale.
accept 6164
goto 1423 11.40 26.40

step
note Recover Augustus' Receipt Book from the Terrordale inn upstairs.
collect 6164
goto 1423 14.00 24.20

step
note Return the receipt book to Augustus the Touched.
turnin 6164
goto 1423 11.40 26.40

step
note Find Egan in Terrordale.
turnin 5281
goto 1423 11.36 26.60

step
only Horde
note Report to Nathanos Blightcaller at the Marris Stead.
turnin 5961
goto 1423 22.23 63.51

step
only Horde
note Take To Kill With Purpose, Un-Life's Little Annoyances, and The Ranger Lord's Behest from Nathanos Blightcaller at the Marris Stead.
opens 54
accept 6022
accept 6042
accept 6133
goto 1423 22.23 63.51

step
only Horde
note Kill Scourge at Corin's Crossing, loot seven Living Rot within ten minutes, then grind them with Nathanos's mortar.
collect 6022
goto 1423 55.00 64.00

step
only Horde
note Return the coagulated rot to Nathanos.
turnin 6022
goto 1423 22.23 63.51

step
only Horde
note Kill twenty Noxious Plaguebats and ten Monstrous Plaguebats.
kill 6042
goto 1423 40.20 48.60 Noxious Plaguebat
also 1423 28.35 33.66 Monstrous Plaguebat
also 1423 17.85 29.70 Monstrous Plaguebat
also 1423 15.54 17.01 Monstrous Plaguebat

step
only Horde
note Return the bat hunt to Nathanos.
turnin 6042
goto 1423 22.23 63.51

step
only Horde
note Recover the Quel'Thalas Registry from the Quel'Lithien lodge.
collect 6133
goto 1423 44.42 18.19

step
only Horde
note Kill the Quel'Lithien rangers, pathstriders, and woodsmen.
kill 6133
goto 1423 44.42 18.19

step
only Horde
note Return the registry and the lodge hunt to Nathanos.
turnin 6133
goto 1423 22.23 63.51

step
only Horde
note Take Duskwing, Oh How I Hate Thee... and The Corpulent One from Nathanos Blightcaller.
optional
opens 56
after 6022 6042 6133
accept 6135
accept 6136
goto 1423 22.23 63.51

step
only Horde
note Kill Duskwing north of the Marris Stead and loot a patch of his fur. Bring a group.
group
collect 6135
goto 1423 27.15 57.45

step
only Horde
note Kill Borelgore in the northern wastes west of Northdale. Bring a group.
group
kill 6136
goto 1423 49.82 22.69

step
only Horde
note Return Duskwing's fur to Nathanos and tell him Borelgore is dead.
turnin 6135
turnin 6136
goto 1423 22.23 63.51

step
only Horde
note Take The Call to Command from Nathanos Blightcaller.
after 6135 6136
optional
opens 56
accept 6144
goto 1423 22.23 63.51

step
only Horde
note Report Nathanos's assignment to Varimathras in Undercity.
turnin 6144
goto 1458 56.20 92.00

step
only Alliance
note Take The First and the Last from Highlord Bolvar Fordragon in Stormwind.
optional
opens 56
accept 6182
goto 1453 80.21 38.35

step
only Alliance
note Report Bolvar's request to Mathias Shaw.
turnin 6182
goto 1453 78.31 70.74

step
only Alliance
note Take Honor the Dead from Mathias Shaw.
opens 56
after 6182
accept 6183
goto 1453 78.31 70.74

step
only Alliance
note Speak with Mathias Shaw again to accept his task.
turnin 6183
goto 1453 78.31 70.74

step
only Alliance
note Take Flint Shadowmore from Mathias Shaw.
opens 56
after 6183
accept 6184
goto 1453 78.31 70.74

step
only Alliance
note Report to Flint Shadowmore at Chillwind Camp.
turnin 6184
goto 1422 43.60 84.50

step
only Alliance
note Take The Eastern Plagues from Flint Shadowmore.
opens 56
after 6184
accept 6185
goto 1422 43.60 84.50

step
only Alliance
note Recover the SI:7 insignias from the remains around Marris Stead.
collect 6185
goto 1423 22.83 63.75

step
only Alliance
note Return the insignias to Flint Shadowmore.
turnin 6185
goto 1422 43.60 84.50

step
only Alliance
note Take The Blightcaller Cometh from Flint Shadowmore.
opens 56
after 6185
accept 6186
goto 1422 43.60 84.50

step
only Alliance
note Deliver Flint's report to Highlord Bolvar Fordragon.
tip His next quest, Order Must Be Restored, needs a raid.
turnin 6186
goto 1453 80.21 38.35

step
only Horde
note Take Grain of Memory from Abigail Sawyer in Undercity's War Quarter.
opens 54
accept 97000
goto 1458 54.70 38.76

step
note The Eastern Plaguelands are done. Blasted Lands is the next map.
tip Fly to Nethergarde Keep if the path is known, or fly to Stormwind or Undercity and ride south through the swamp. Stratholme, Scholomance, and the remaining dungeon chains wait on the Dungeons tab.
confirm
]],
})
