-- Original Shen'dralas guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 2652 Shen'dralas, 1443 Desolace.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "shendralas",
	title = "Shen'dralas",
	minLevel = 36,
	maxLevel = 46,
	next = "swamp-alliance",
	nextHorde = "swamp-horde",
	text = [[
# Original Trailstone route for Shen'dralas.
guide Shen'dralas
level 36 46
fits 39
next swamp-alliance
nextHorde swamp-horde

step
only Alliance
note Go to Nijel's Point in Desolace. Shen'dralas lies past the Valley of Bones in the southeast.
tip Take the Menethil boat to Theramore, then fly. Repair at Nijel's Point first. No flight master or smith is known in Shen'dralas.
fly 1443 64.70 10.40
goto 1443 64.70 10.40

step
only Horde
note Fly to Shadowprey Village in Desolace. Shen'dralas lies past the Valley of Bones in the southeast.
tip Repair before you leave the coast. No flight master or smith is known in Shen'dralas.
fly 1443 21.60 74.00
goto 1443 21.60 74.00

step
note Give Warug the conqueror's helm from the Badlands.
tip Only characters who stand with the Magram have this quest.
turnin 92743
goto 1443 75.00 68.20

step
note Take Valley of Bones from Warug.
tip Killing the other clan raises your standing with the Magram.
accept 92841
after 92743
goto 1443 75.00 68.20

step
note Take Valley of Bones from Uthek the Wise.
tip Killing the other clan raises your standing with the Gelkis.
accept 93034
after 1373
goto 1443 36.20 79.30

step
note Meet Orgrul at the north entrance of the Valley of Bones.
turnin 92841
goto 2652 35.70 12.70

step
note Take Mountain of Bones from Orgrul.
accept 92844
after 92841
goto 2652 35.70 12.70

step
note Take Outcast Necromancers from Orgrul.
accept 92846
after 92841
goto 2652 35.70 12.70

step
note Meet Nerlokh at the south entrance of the Valley of Bones.
turnin 93034
goto 2652 20.90 22.70

step
note Take Ravaging Ravagers from Nerlokh.
accept 93035
after 93034
goto 2652 20.90 22.70

step
note Take Outing Outcasts from Nerlokh.
accept 93037
after 93034
goto 2652 20.90 22.70

step
note Kill Undead Ravagers in the valley.
kill 93035
goto 1443 63.90 87.20

step
note Kill Outcast Necromancers and loot one robe.
collect 93037
goto 1443 63.40 89.40

step
note Kill Outcast Necromancers in the valley.
kill 92846
goto 1443 63.40 89.40

step
note Gather bones from the valley floor. Each pile holds many.
collect 92844
goto 2652 31.40 26.60

step
note Use the Tattered Journal in your bags. It starts a quest.
drop 260347
accept 93644

step
note Report to Nerlokh.
turnin 93035
goto 2652 20.90 22.70

step
note Give Nerlokh the robe.
turnin 93037
goto 2652 20.90 22.70

step
note Take Facing the Truth from Nerlokh.
accept 93041
after 93035 93037
goto 2652 20.90 22.70

step
note Pick up an accursed skull in the valley. Uthek gets it on your next visit.
collect 93041
goto 2652 31.30 24.30

step
note Bring the bones to Orgrul.
turnin 92844
goto 2652 35.70 12.70

step
note Report the dead necromancers to Orgrul.
turnin 92846
goto 2652 35.70 12.70

step
note Take Corrupting Tears from Orgrul.
accept 92847
after 92844 92846
goto 2652 35.70 12.70

step
note Take Strange Pylons from the dead pylon southeast of the valley.
accept 92914
goto 2652 43.70 34.70
also 2652 73.60 23.10

step
note Strip bark from the petrified trees and imbue the tears.
collect 92847
goto 2652 42.20 28.50
also 2652 51.58 25.28
also 2652 48.21 38.43

step
note Bring the bark and tears to Orgrul.
turnin 92847
goto 2652 35.70 12.70

step
note Take Proof of Concept from Orgrul.
accept 92873
after 92847
goto 2652 35.70 12.70

step
note Perform the ritual and gather the cursed bones it leaves.
collect 92873
goto 1443 68.40 84.90

step
note Return the cursed bones to Orgrul.
turnin 92873
goto 2652 35.70 12.70

step
note Take No Mercy for the Weak from Orgrul.
accept 92893
after 92873
goto 2652 35.70 12.70

step
note Take Bone Raising from Orgrul.
accept 92894
after 92873
goto 2652 35.70 12.70

step
note Kill the Gelkis captives in the east of the valley.
kill 92893
goto 2652 46.80 29.70

step
note Use the staff on the bones struggling out of the ground.
quest 92894
goto 2652 46.10 30.30

step
note Report to Orgrul.
turnin 92893
goto 2652 35.70 12.70

step
note Tell Orgrul his army has grown.
turnin 92894
goto 2652 35.70 12.70

step
note Take Bristleback Retreat from Orgrul.
accept 93066
after 92893 92894
goto 2652 35.70 12.70

step
note Kill the quilboar at the camps in the northeast.
kill 93066
goto 2652 60.70 23.20 Skullcrusher
also 2652 69.10 23.10 Nomad
also 2652 69.30 36.90 Thornweaver

step
note Find the second pylon in the northeast, then the temple in the south.
quest 92914
each
goto 2652 43.70 34.70
also 2652 73.60 23.10
also 2652 47.38 77.31

step
note Report to Hagiak at the Magram Front.
turnin 93066
goto 2652 59.30 53.90

step
note Take Long-Term Solutions from Hagiak.
accept 93072
after 93066
goto 2652 59.30 53.90

step
note Take Threat of Starvation from Hagiak.
accept 93129
after 93066
goto 2652 59.30 53.90

step
note Tell Mordent Evenshade about the pylons. He camps in the west.
turnin 92914
goto 2652 35.20 46.60

step
note Return the journal to Mordent.
turnin 93644
goto 2652 35.20 46.60

step
note Take Fragments of the Pylons from Mordent.
accept 96010
after 92914
goto 2652 35.20 46.60

step
note Kill outcast scouts near Mordent, marauders in the southwest hideaway, and necromancers in the Valley of Bones.
tip The necromancers stand where you hunted them before, on the Desolace side of the valley. The arrow marks only the other two.
kill 93072
goto 2652 37.80 49.00 Scout
also 2652 33.10 75.20 Marauder

step
note Take the stolen supplies back from the hideaway.
collect 93129
goto 2652 30.30 73.20

step
note Report to Hagiak.
turnin 93072
goto 2652 59.30 53.90

step
note Return the supplies to Hagiak.
turnin 93129
goto 2652 59.30 53.90

step
note Take Return to Orgrul from Hagiak.
accept 93188
after 93072 93129
goto 2652 59.30 53.90

step
note Report to Orgrul on your way back to Desolace.
turnin 93188
goto 2652 35.70 12.70

step
note Take Khan Jehn from Orgrul.
accept 93196
after 93188
goto 2652 35.70 12.70

step
note Perform the ritual in the tent by the lake in Magram Village.
quest 93196
goto 1443 73.80 73.90

step
note Finish Khan Jehn at the ritual site.
turnin 93196
goto 1443 73.80 73.90

step
note Take a fragment from Magram Village and a shard from Gelkis Village.
tip Whichever clan you turned against will guard its piece.
collect 96010
goto 1443 68.00 78.70 Fragment
also 1443 36.10 85.60 Shard

step
note Show Uthek the skull and the robe.
turnin 93041
goto 1443 36.20 79.30

step
note Take A Cleansing Cry from Uthek.
accept 93044
after 93041
goto 1443 36.20 79.30

step
note Gather Tears of Theradras in the cave south of the village.
collect 93044
goto 1443 38.70 95.50

step
note Bring the tears to Uthek.
turnin 93044
goto 1443 36.20 79.30

step
note Take Test Your Theory from Uthek.
accept 93045
after 93044
goto 1443 36.20 79.30

step
note Use Uthek's staff on the accursed skull east of the village.
quest 93045
goto 1443 42.50 82.00

step
note Tell Nerlokh the curse can be broken.
turnin 93045
goto 2652 20.90 22.70

step
note Take Saving Our Own from Nerlokh.
accept 93058
after 93045
goto 2652 20.90 22.70

step
note Take Bone Burying from Nerlokh.
accept 93062
after 93045
goto 2652 20.90 22.70

step
note Free the Gelkis captives in the east of the valley.
quest 93058
goto 2652 46.80 29.70

step
note Lift the curse from the bones struggling out of the ground.
quest 93062
goto 2652 46.10 30.30

step
note Report to Nerlokh.
turnin 93058
goto 2652 20.90 22.70

step
note Tell Nerlokh the bones rest.
turnin 93062
goto 2652 20.90 22.70

step
note Take Checking Things Out from Nerlokh.
accept 93122
after 93058 93062
goto 2652 20.90 22.70

step
note Bring both pieces to Mordent.
turnin 96010
goto 2652 35.20 46.60

step
note Take Powering the Pylons from Mordent.
accept 96018
after 96010
goto 2652 35.20 46.60

step
note Take Going Home from Rokren, held in the hideaway in the southwest.
tip It starts an escort.
accept 93125
after 93058 93062
goto 2652 34.10 77.90

step
note Walk Rokren out to the middle of the zone and keep him alive.
quest 93125
goto 2652 48.61 47.62

step
note Look over the centaur camps in Shen'dralas.
tip The exact places are not confirmed. The arrow marks the outcast hideaway and the Magram Front.
quest 93122
goto 2652 34.10 77.90
also 2652 59.30 53.90

step
note Take the mana sieve from the temple, fill it at mana crystals, then charge both pylons.
tip The arrow marks the sieve and the pylons. Watch for crystals between them.
quest 96018
goto 2652 46.00 78.10
also 2652 43.70 34.70
also 2652 73.60 23.10

step
note Tell Mordent the pylons work.
turnin 96018
goto 2652 35.20 46.60

step
note Take A Brief History Lesson from Mordent.
accept 93016
after 96018
goto 2652 35.20 46.60

step
note Listen to Mordent's story.
speak
quest 93016
goto 2652 35.20 46.60

step
note Speak with Mordent again.
turnin 93016
goto 2652 35.20 46.60

step
note Take Meeting the Magister from Mordent.
accept 93394
after 93016
goto 2652 35.20 46.60

step
note Speak with Magister Kirandis inside the temple.
turnin 93394
goto 2652 47.40 76.50

step
note Take Forlorn Gardens from Mithera.
accept 93341
after 93394
goto 2652 53.30 76.00

step
note Take A Heart of Crystal from Historian Biraxas.
group
accept 99257
after 93394
goto 2652 46.00 78.20

step
note Take Phantasmal Problems from Vindael.
accept 93450
after 93394
goto 2652 42.00 79.00

step
note Look over the gardens in the southeast.
quest 93341
goto 2652 70.30 79.71

step
note Tell Mithera what you found.
turnin 93341
goto 2652 53.30 76.00

step
note Take What They've Done to My Peonies from Mithera.
accept 93362
after 93341
goto 2652 53.30 76.00

step
note Take Word of the Woods from Mithera.
accept 93594
after 93341
goto 2652 53.30 76.00

step
note Cut down the roses, tulips, and marigolds that walk.
kill 93362
goto 2652 66.30 75.30 Rose
also 2652 66.30 74.10 Tulip
also 2652 65.60 65.90 Marigold

step
note Speak with Woodwyrd in the gardens.
tip Woodwyrd's next quest leads into Maraudon. Find it on the Dungeons tab.
turnin 93594
goto 2652 69.70 71.80

step
note Tell Mithera the plants are culled.
turnin 93362
goto 2652 53.30 76.00

step
note Carry the unfinished sword into the spirit realm.
tip How this works is not confirmed. If the sword does not change, leave it for later and go on.
quest 93450
goto 2652 42.00 79.00

step
note Give Vindael the phantasmal blade.
turnin 93450
goto 2652 42.00 79.00

step
note Take Spectral Iron Ore from Vindael.
accept 93546
after 93450
goto 2652 42.00 79.00

step
note Mine spectral iron around the temple and in the middle of the zone.
collect 93546
goto 2652 53.70 75.20
also 2652 50.90 48.70

step
note Kill a Decrepit Pylon Protector and loot its heart.
collect 99257
goto 2652 44.10 34.70

step
note Bring the ore to Vindael.
turnin 93546
goto 2652 42.00 79.00

step
note Take Tempered Expectations from Vindael.
accept 96060
after 93546
goto 2652 42.00 79.00

step
note Bring the heart to Historian Biraxas.
turnin 99257
goto 2652 46.00 78.20

step
note Take Mana Mania from Biraxas.
group
accept 99258
after 99257
goto 2652 46.00 78.20

step
note Throw the heart into an unstable mana rift and defeat what comes out.
kill 99258
goto 2652 40.90 50.10
also 2652 44.86 56.31
also 2652 46.28 40.16

step
note Finish wildlife with the phantasmal blade.
quest 96060
goto 2652 50.30 55.20

step
note Use the Partially Digested Collar in your bags. It starts a quest.
drop 259461
accept 93568

step
note Show the collar to Liranne.
turnin 93568
goto 2652 47.50 65.60

step
note Tell Biraxas how it went.
turnin 99258
goto 2652 46.00 78.20

step
note Return the blade to Vindael.
turnin 96060
goto 2652 42.00 79.00

step
note Use the Corpsefeeder's Carapace in your bags. It starts a quest.
group
drop 259893
accept 93574

step
note Bring the carapace to Kog'thug the Brave.
turnin 93574
goto 2652 72.70 31.20

step
note Tell Nerlokh what the other centaurs are doing.
turnin 93122
goto 2652 20.90 22.70

step
note Tell Nerlokh that Rokren is free.
turnin 93125
goto 2652 20.90 22.70

step
note Take Khan Jehn from Nerlokh.
accept 93128
after 93122
goto 2652 20.90 22.70

step
note Kill Khan Jehn in Magram Village.
kill 93128
goto 1443 66.00 80.40

step
note Report to Uthek the Wise.
turnin 93128
goto 1443 36.20 79.30

step
only Alliance
note Shen'dralas is done. The Swamp of Sorrows is the next Alliance map.
tip Fly from Nijel's Point toward Theramore, then take the boat to Menethil Harbor.
confirm

step
only Horde
note Shen'dralas is done. The Swamp of Sorrows is the next Horde map.
tip Fly from Shadowprey Village to Orgrimmar, then take the zeppelin to Grom'gol.
confirm
]],
})
