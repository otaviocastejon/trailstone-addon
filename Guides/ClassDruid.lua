-- Original druid class quests. Quest IDs, NPC roles, and coordinates are public Forever facts.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "class-druid-bear",
	text = [[
guide Class quest: the bear form
level 10 60
class
only Druid

step
only NightElf Druid
note Report to Mathrengyl Bearwalker in the Cenarion Enclave.
turnin 5923
turnin 5924
turnin 5925
goto 1457 35.37 8.40

step
only NightElf Druid
note Take Moonglade from Mathrengyl Bearwalker in Darnassus.
accept 5921
goto 1457 35.37 8.40

step
only NightElf Druid
note Cast your new teleport to Moonglade, then find Dendrite Starblaze in Nighthaven.
turnin 5921
goto 1450 56.21 30.64

step
only NightElf Druid
note Take Great Bear Spirit from Dendrite Starblaze.
after 5921
accept 5929
goto 1450 56.21 30.64

step
only NightElf Druid
note Talk to the Great Bear Spirit in the northwest, and hear it out to the end.
collect 5929
goto 1450 39.11 27.50

step
only NightElf Druid
note Tell Dendrite Starblaze what the bear taught you.
turnin 5929
goto 1450 56.21 30.64

step
only NightElf Druid
note Take Back to Darnassus from Dendrite Starblaze.
after 5929
accept 5931
goto 1450 56.21 30.64

step
only NightElf Druid
note Return to Mathrengyl Bearwalker in Darnassus.
tip Silva Fil'naveth, southwest of Nighthaven, flies druids to Teldrassil.
turnin 5931
goto 1457 35.37 8.40

step
only NightElf Druid
note Take Body and Heart from Mathrengyl Bearwalker.
after 5931
accept 6001
goto 1457 35.37 8.40

step
only NightElf Druid
note Use the moondust at the Moonkin Stone east of Auberdine, and defeat Lunaclaw.
tip Lunaclaw is level 13 and the cave has moonkin in it. Clear the way first and start with full mana.
kill 6001
goto 1439 43.50 45.97

step
only NightElf Druid
note Return to Mathrengyl Bearwalker and learn the bear form.
turnin 6001
goto 1457 35.37 8.40

step
only Tauren Druid
note Report to Turak Runetotem on Elder Rise.
turnin 5926
turnin 5927
turnin 5928
goto 1456 76.48 27.22

step
only Tauren Druid
note Take Moonglade from Turak Runetotem on Elder Rise in Thunder Bluff.
accept 5922
goto 1456 76.48 27.22

step
only Tauren Druid
note Cast your new teleport to Moonglade, then find Dendrite Starblaze in Nighthaven.
turnin 5922
goto 1450 56.21 30.64

step
only Tauren Druid
note Take Great Bear Spirit from Dendrite Starblaze.
after 5922
accept 5930
goto 1450 56.21 30.64

step
only Tauren Druid
note Talk to the Great Bear Spirit in the northwest, and hear it out to the end.
collect 5930
goto 1450 39.11 27.50

step
only Tauren Druid
note Tell Dendrite Starblaze what the bear taught you.
turnin 5930
goto 1450 56.21 30.64

step
only Tauren Druid
note Take Back to Thunder Bluff from Dendrite Starblaze.
after 5930
accept 5932
goto 1450 56.21 30.64

step
only Tauren Druid
note Return to Turak Runetotem in Thunder Bluff.
tip Bunthen Plainswind, southwest of Nighthaven, flies druids to Thunder Bluff.
turnin 5932
goto 1456 76.48 27.22

step
only Tauren Druid
note Take Body and Heart from Turak Runetotem.
after 5932
accept 6002
goto 1456 76.48 27.22

step
only Tauren Druid
note Use the lunar dust at the Moonkin Stone west of Camp Taurajo, and defeat Lunaclaw.
tip Lunaclaw is level 13. Rest to full health and mana before you use the dust.
kill 6002
goto 1413 42.00 60.87

step
only Tauren Druid
note Return to Turak Runetotem and learn the bear form.
turnin 6002
goto 1456 76.48 27.22

step
only Skyborne Druid
note Take The Great Ursera Spirit from Lotheluum Starbreeze in Valanaar.
accept 94006
goto 2521 63.99 75.08

step
only Skyborne Druid
note Find Urs'endris near the falls northeast of Valanaar.
turnin 94006
goto 2521 69.81 61.71

step
only Skyborne Druid
note Take Strength and Mercy from Urs'endris.
after 94006
accept 94638
goto 2521 69.81 61.71

step
only Skyborne Druid
note Find and defeat Ur'endra in the Shen'dar Highlands.
tip Ur'endra is seen in several places. Look around if this one is empty.
kill 94638
goto 2521 53.16 64.86

step
only Skyborne Druid
note Return to Urs'endris.
turnin 94638
goto 2521 69.81 61.71

step
only Alliance Skyborne Druid
note If you carry Child of Nature, see Sheldras Moontree in Stormwind City.
turnin 94912
goto 1453 35.84 67.38

step
only Horde Skyborne Druid
note If you carry Child of Nature, see Turak Runetotem in Thunder Bluff.
turnin 94911
goto 1456 76.48 27.22
]],
})

ns:RegisterGuide({
	id = "class-druid-poison",
	text = [[
guide Class quest: a cure for poison
level 14 60
class
only Druid

step
only NightElf Druid
note Take Lessons Anew from Mathrengyl Bearwalker in Darnassus.
accept 6121
goto 1457 35.37 8.40

step
only NightElf Druid
note Teleport to Moonglade and see Dendrite Starblaze in Nighthaven.
turnin 6121
goto 1450 56.21 30.64

step
only NightElf Druid
note Take The Principal Source from Dendrite Starblaze.
after 6121
accept 6122
goto 1450 56.21 30.64

step
only NightElf Druid
note Fill the sampler at the cave mouth by the Cliffspring falls in Darkshore.
collect 6122
goto 1439 54.92 33.31

step
only NightElf Druid
note Bring the water to Alanndarian Nightsong in Auberdine.
turnin 6122
goto 1439 37.69 40.66

step
only NightElf Druid
note Take Gathering the Cure from Alanndarian Nightsong.
after 6122
accept 6123
keep 2449 5 quiet
goto 1439 37.69 40.66

step
only NightElf Druid
note Pick 12 lunar fungus in the caves east of Auberdine, and bring 5 earthroot.
tip Not an herbalist? Earthroot is often for sale at the auction house.
collect 6123
goto 1439 43.44 48.82

step
only NightElf Druid
note Hand Alanndarian Nightsong the herbs.
turnin 6123
goto 1439 37.69 40.66

step
only NightElf Druid
note Take Curing the Sick from Alanndarian Nightsong.
after 6123
accept 6124
goto 1439 37.69 40.66

step
only NightElf Druid
note Use the salve on 10 Sickly Deer along the coast and in the woods.
collect 6124
goto 1439 45.02 44.31

step
only NightElf Druid
note Teleport to Moonglade and tell Dendrite Starblaze the deer are well.
turnin 6124
goto 1450 56.21 30.64

step
only NightElf Druid
note Take Power over Poison from Dendrite Starblaze.
after 6124
accept 6125
goto 1450 56.21 30.64

step
only NightElf Druid
note Return to Mathrengyl Bearwalker in Darnassus.
tip Silva Fil'naveth, southwest of Nighthaven, flies druids to Teldrassil.
turnin 6125
goto 1457 35.37 8.40

step
only Tauren Druid
note Take Lessons Anew from Turak Runetotem in Thunder Bluff.
accept 6126
goto 1456 76.48 27.22

step
only Tauren Druid
note Teleport to Moonglade and see Dendrite Starblaze in Nighthaven.
turnin 6126
goto 1450 56.21 30.64

step
only Tauren Druid
note Take The Principal Source from Dendrite Starblaze.
after 6126
accept 6127
goto 1450 56.21 30.64

step
only Tauren Druid
note Fill the sampler at the pool on top of Dreadmist Peak, north of The Crossroads.
collect 6127
goto 1413 48.40 18.89

step
only Tauren Druid
note Bring the water to Tonga Runetotem at The Crossroads.
turnin 6127
goto 1413 52.26 31.93

step
only Tauren Druid
note Take Gathering the Cure from Tonga Runetotem.
after 6127
accept 6128
keep 2449 5 quiet
goto 1413 52.26 31.93

step
only Tauren Druid
note Take 5 horns from the kodo south of The Crossroads, and bring 5 earthroot.
tip Not an herbalist? Earthroot is often for sale at the auction house.
collect 6128
goto 1413 54.06 41.46

step
only Tauren Druid
note Hand Tonga Runetotem the horns and the herbs.
turnin 6128
goto 1413 52.26 31.93

step
only Tauren Druid
note Take Curing the Sick from Tonga Runetotem.
after 6128
accept 6129
goto 1413 52.26 31.93

step
only Tauren Druid
note Use the salve on 10 Sickly Gazelles north of the road.
collect 6129
goto 1413 54.41 21.93

step
only Tauren Druid
note Teleport to Moonglade and tell Dendrite Starblaze the gazelles are well.
turnin 6129
goto 1450 56.21 30.64

step
only Tauren Druid
note Take Power over Poison from Dendrite Starblaze.
after 6129
accept 6130
goto 1450 56.21 30.64

step
only Tauren Druid
note Return to Turak Runetotem in Thunder Bluff.
tip Bunthen Plainswind, southwest of Nighthaven, flies druids to Thunder Bluff.
turnin 6130
goto 1456 76.48 27.22
]],
})

ns:RegisterGuide({
	id = "class-druid-aquatic",
	text = [[
guide Class quest: the aquatic form
level 16 60
class
only Druid

step
only NightElf Druid
note Take A Lesson to Learn from Mathrengyl Bearwalker in Darnassus.
accept 26
goto 1457 35.37 8.40

step
only Tauren Druid
note Take A Lesson to Learn from Turak Runetotem in Thunder Bluff.
accept 27
goto 1456 76.48 27.22

step
only NightElf Druid
note Teleport to Moonglade and see Dendrite Starblaze.
turnin 26
goto 1450 56.21 30.64

step
only Tauren Druid
note Teleport to Moonglade and see Dendrite Starblaze.
turnin 27
goto 1450 56.21 30.64

step
only NightElf Druid
note Take Trial of the Lake from Dendrite Starblaze.
after 26
accept 29
goto 1450 56.21 30.64

step
only Tauren Druid
note Take Trial of the Lake from Dendrite Starblaze.
after 27
accept 28
goto 1450 56.21 30.64

step
only NightElf Druid
note Find a bauble container on the bottom of the lake.
tip There are several on the lake bed. Come up for air in time.
collect 29
carry 15877
goto 1450 52.10 53.40

step
only Tauren Druid
note Find a bauble container on the bottom of the lake.
tip There are several on the lake bed. Come up for air in time.
collect 28
carry 15877
goto 1450 52.10 53.40

step
only NightElf Druid
note Use the bauble inside the Shrine of Remulos, west of the lake.
tip The bauble does not last long. Swim straight to the west shore.
collect 29
goto 1450 36.00 41.42

step
only Tauren Druid
note Use the bauble inside the Shrine of Remulos, west of the lake.
tip The bauble does not last long. Swim straight to the west shore.
collect 28
goto 1450 36.00 41.42

step
only NightElf Druid
note Speak with Tajarri at the shrine.
turnin 29
goto 1450 36.52 40.10

step
only Tauren Druid
note Speak with Tajarri at the shrine.
turnin 28
goto 1450 36.52 40.10

step
only NightElf Druid
note Take Trial of the Sea Lion from Tajarri.
after 29
accept 272
goto 1450 36.52 40.10

step
only Tauren Druid
note Take Trial of the Sea Lion from Tajarri.
after 28
accept 30
goto 1450 36.52 40.10

step
only NightElf Druid
note Dive to the strange lockbox off the north coast of Darkshore.
tip It holds one half of the pendant. Come up for air in time.
collect 272
carry 15883
goto 1439 48.87 11.32

step
only NightElf Druid
note Dive to the strange lockbox off the west coast of Westfall.
tip It holds the other half. The boat from Auberdine is the way over to the Eastern Kingdoms.
collect 272
carry 15882
goto 1436 17.94 33.18

step
only Tauren Druid
note Dive to the strange lockbox under the water at the northern edge of The Barrens.
tip It holds one half of the pendant. Come up for air in time.
collect 30
carry 15883
goto 1413 56.67 8.32

step
only Tauren Druid
note Dive to the strange lockbox off the coast of Silverpine Forest.
tip It holds the other half. The zeppelin from Orgrimmar is the way over to Undercity.
collect 30
carry 15882
goto 1421 29.56 29.20

step
only NightElf Druid
note Teleport to Moonglade and join the two halves inside the Shrine of Remulos.
collect 272
goto 1450 36.00 41.42

step
only Tauren Druid
note Teleport to Moonglade and join the two halves inside the Shrine of Remulos.
collect 30
goto 1450 36.00 41.42

step
only NightElf Druid
note Show Dendrite Starblaze the pendant.
turnin 272
goto 1450 56.21 30.64

step
only Tauren Druid
note Show Dendrite Starblaze the pendant.
turnin 30
goto 1450 56.21 30.64

step
only NightElf Druid
note Take Aquatic Form from Dendrite Starblaze.
after 272
accept 5061
goto 1450 56.21 30.64

step
only Tauren Druid
note Take Aquatic Form from Dendrite Starblaze.
after 30
accept 31
goto 1450 56.21 30.64

step
only NightElf Druid
note Return to Mathrengyl Bearwalker in Darnassus and learn the aquatic form.
turnin 5061
goto 1457 35.37 8.40

step
only Tauren Druid
note Return to Turak Runetotem in Thunder Bluff and learn the aquatic form.
turnin 31
goto 1456 76.48 27.22
]],
})

ns:RegisterGuide({
	id = "class-druid-cat",
	text = [[
guide Class quest: the Great Cat Spirit
level 20 60
class
only Druid

step
only Alliance Druid
note Take The Great Cat Spirit from Mathrengyl Bearwalker in Darnassus.
accept 98393
goto 1457 35.37 8.40

step
only Horde Druid
note Take The Great Cat Spirit from Turak Runetotem in Thunder Bluff.
accept 98340
goto 1456 76.48 27.22

step
only Alliance Druid
note See Dendrite Starblaze in Nighthaven.
turnin 98393
goto 1450 56.21 30.64

step
only Horde Druid
note See Dendrite Starblaze in Nighthaven.
turnin 98340
goto 1450 56.21 30.64

step
only NightElf Druid
note Dendrite Starblaze sends you on to the spirit. Take it.
accept 98394
goto 1450 56.21 30.64

step
only Tauren Druid
note Dendrite Starblaze sends you on to the spirit. Take it.
accept 98405
goto 1450 56.21 30.64

step
only Skyborne Druid
note Dendrite Starblaze sends you on to the spirit. Take it.
accept 98341
goto 1450 56.21 30.64

step
only NightElf Druid
note Find the Great Cat Spirit in the south of Moonglade.
turnin 98394
goto 1450 58.39 73.52

step
only Tauren Druid
note Find the Great Cat Spirit in the south of Moonglade.
turnin 98405
goto 1450 58.39 73.52

step
only Skyborne Druid
note Find the Avatar of Saeyleenan in the south of Moonglade.
turnin 98341
goto 1450 43.92 73.44

step
only NightElf Druid
note Take the search for the relics from the Great Cat Spirit.
after 98394
accept 98396
goto 1450 58.39 73.52

step
only Tauren Druid
note Take the search for the relics from the Great Cat Spirit.
after 98405
accept 98342
goto 1450 58.39 73.52

step
only Skyborne Druid
note Take the search for the relics from the Avatar of Saeyleenan.
after 98341
accept 98404
goto 1450 43.92 73.44

step
only NightElf Druid
note Find the relics of the fang, the claw, and the silent shadow in the Stormrage Barrow Den.
tip All three lie close together inside the den, in the southeast of Moonglade.
collect 98396
goto 1450 74.00 66.10

step
only Tauren Druid
note Find the relics of the fang, the claw, and the silent shadow in the Stormrage Barrow Den.
tip All three lie close together inside the den, in the southeast of Moonglade.
collect 98342
goto 1450 74.00 66.10

step
only Skyborne Druid
note Find the relics of the fang, the claw, and the silent shadow in the Stormrage Barrow Den.
tip All three lie close together inside the den, in the southeast of Moonglade.
collect 98404
goto 1450 74.00 66.10

step
only NightElf Druid
note Bring the relics to the Great Cat Spirit.
turnin 98396
goto 1450 58.39 73.52

step
only Tauren Druid
note Bring the relics to the Great Cat Spirit.
turnin 98342
goto 1450 58.39 73.52

step
only Skyborne Druid
note Bring the relics to the Avatar of Saeyleenan.
turnin 98404
goto 1450 43.92 73.44

step
only NightElf Druid
note Take the spirit's blessing back with you.
after 98396
accept 98731
goto 1450 58.39 73.52

step
only Tauren Druid
note Take the spirit's blessing back with you.
after 98342
accept 98739
goto 1450 58.39 73.52

step
only Skyborne Druid
note Take the spirit's blessing back with you.
after 98404
accept 98738
goto 1450 43.92 73.44

step
only NightElf Druid
note Return to Dendrite Starblaze in Nighthaven.
turnin 98731
goto 1450 56.21 30.64

step
only Tauren Druid
note Return to Dendrite Starblaze in Nighthaven.
turnin 98739
goto 1450 56.21 30.64

step
only Skyborne Druid
note Return to Dendrite Starblaze in Nighthaven.
turnin 98738
goto 1450 56.21 30.64

step
only Alliance Druid
note Take To Darnassus from Dendrite Starblaze.
accept 98397
goto 1450 56.21 30.64

step
only Horde Druid
note Take To Thunder Bluff from Dendrite Starblaze.
accept 98362
goto 1450 56.21 30.64

step
only Alliance Druid
note Finish with Mathrengyl Bearwalker in Darnassus.
turnin 98397
goto 1457 35.37 8.40

step
only Horde Druid
note Finish with Turak Runetotem in Thunder Bluff.
turnin 98362
goto 1456 76.48 27.22
]],
})
