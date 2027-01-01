-- Original Tauren starter guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Map 1412 is Mulgore.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "camp-narache-tauren",
	title = "Camp Narache (Tauren)",
	minLevel = 1,
	maxLevel = 6,
	only = "Tauren",
	next = "mulgore-tauren",
	text = [[
# Original Trailstone route for a new Tauren in Camp Narache.
guide Camp Narache (Tauren)
level 1 6
only Tauren
next mulgore-tauren

step
only Tauren
note Speak with Grull Hawkwind in Camp Narache.
accept 747
goto 1412 44.47 77.50

step
only Tauren
note Accept A Humble Task from Chief Hawkwind in the big tent.
accept 752
unless 753
goto 1412 44.18 76.07

step
only Tauren
note Hunt Plainstriders around the mesa for meat and feathers.
collect 747
goto 1412 46.80 80.40

step
only Tauren
note Find Greatmother Hawkwind at the well southeast of camp.
turnin 752
goto 1412 50.03 81.16

step
only Tauren
note Accept the second Humble Task from Greatmother Hawkwind.
accept 753
goto 1412 50.03 81.16

step
only Tauren
note Take the Water Pitcher from the well behind Greatmother.
collect 753
goto 1412 50.22 81.37

step
only Tauren
note Return The Hunt Begins to Grull Hawkwind.
turnin 747
goto 1412 44.47 77.50

step
only Tauren
note Bring the Water Pitcher to Chief Hawkwind.
turnin 753
goto 1412 44.18 76.07

step
only Tauren Warrior
note Take Grull's Simple Note to Harutt Thunderhorn.
after 747
accept 3091
goto 1412 44.47 77.50

step
only Tauren Warrior
note Speak with Harutt Thunderhorn in Camp Narache.
turnin 3091
goto 1412 44.01 76.14

step
only Tauren Hunter
note Take Grull's Etched Note to Lanka Farshot.
after 747
accept 3092
goto 1412 44.47 77.50

step
only Tauren Hunter
note Speak with Lanka Farshot in Camp Narache.
turnin 3092
goto 1412 44.00 76.40

step
only Tauren Shaman
note Take Grull's Rune-Inscribed Note to Meela Dawnstrider.
after 747
accept 3093
goto 1412 44.47 77.50

step
only Tauren Shaman
note Speak with Meela Dawnstrider in Camp Narache.
turnin 3093
goto 1412 45.01 75.95

step
only Tauren Druid
note Take Grull's Verdant Note to Gart Mistrunner.
after 747
accept 3094
goto 1412 44.47 77.50

step
only Tauren Druid
note Speak with Gart Mistrunner in Camp Narache.
turnin 3094
goto 1412 44.60 76.50

step
only Tauren
note Accept The Hunt Continues from Grull Hawkwind.
after 747
accept 750
goto 1412 44.47 77.50

step
only Tauren
note Accept Rites of the Earthmother from Chief Hawkwind.
after 753
accept 755
goto 1412 44.18 76.07

step
only Tauren
note Hunt Mountain Cougars in the southern hills for pelts.
collect 750
goto 1412 45.20 88.40

step
only Tauren
note Speak with Seer Graytongue in the hills south of camp.
turnin 755
goto 1412 42.51 90.12

step
only Tauren
note Accept Rite of Strength from Seer Graytongue.
after 755
accept 757
goto 1412 42.51 90.12

step
only Tauren
note Accept Grace of An'she and Mu'sha from Seer Graytongue.
tip The incense burns out in ten minutes. Stay out of the water.
after 755
accept 95805
goto 1412 42.51 90.12

step
only Tauren
note Carry the smoldering incense southeast to the Ritual Fire.
turnin 95805
goto 1412 56.60 88.70

step
only Tauren
note Return The Hunt Continues to Grull Hawkwind.
turnin 750
goto 1412 44.47 77.50

step
only Tauren
note Accept The Battleboars from Grull Hawkwind.
after 750
accept 780
goto 1412 44.47 77.50

step
only Tauren
note Accept Break Sharptusk from Brave Windfeather.
opens 3
accept 3376
goto 1412 44.26 77.22

step
only Tauren Shaman
note Take Call of Earth from Seer Ravenfeather. It leads to your earth totem.
opens 4
accept 1519
goto 1412 44.35 76.77

step
only Tauren
note Collect Bristleback Belts in Brambleblade Ravine.
collect 757
goto 1412 54.80 81.60

step
only Tauren
note Hunt Battleboars in the ravine for snouts and flanks.
collect 780
goto 1412 52.30 79.60

step
only Tauren
note Kill Chief Sharptusk Thornmantle in the large hut and take his head.
collect 3376
goto 1412 61.00 78.00

step
only Tauren
note Loot the Dirt-stained Map in the quilboar camp if you find it.
accept 781
goto 1412 59.80 82.20

step
only Tauren Shaman
note Kill Bristleback Shamans in the ravine and loot ritual salve.
collect 1519
goto 1412 58.80 76.70

step
only Tauren
note Return Rite of Strength to Chief Hawkwind.
turnin 757
goto 1412 44.18 76.07

step
only Tauren
note Return The Battleboars to Grull Hawkwind.
turnin 780
goto 1412 44.47 77.50

step
only Tauren
note Return Break Sharptusk to Brave Windfeather.
turnin 3376
goto 1412 44.26 77.22

step
only Tauren
note Hand the attack plans to Chief Hawkwind if you looted the map.
turnin 781
goto 1412 44.18 76.07

step
only Tauren Shaman
note Bring the salve to Seer Ravenfeather.
turnin 1519
goto 1412 44.35 76.77

step
only Tauren Shaman
note Take the earth sapta from Seer Ravenfeather.
after 1519
accept 1520
goto 1412 44.35 76.77

step
only Tauren Shaman
note Drink the sapta here, then speak with the Minor Manifestation of Earth.
tip You only see it while the sapta lasts.
turnin 1520
goto 1412 51.99 80.40

step
only Tauren Shaman
note Take the last part of Call of Earth from the manifestation.
after 1520
accept 1521
goto 1412 51.99 80.40

step
only Tauren Shaman
note Return to Seer Ravenfeather for your earth totem.
turnin 1521
goto 1412 44.35 76.77

step
only Tauren
note Accept the next Rites of the Earthmother from Chief Hawkwind.
after 757
accept 763
unless 767
goto 1412 44.18 76.07

step
only Tauren
note Take The Adventurer from Chief Hawkwind.
after 757
opens 4
unless 96605
accept 96659
goto 1412 43.89 76.66

step
only Tauren
note Accept A Task Unfinished from Antur Fallow on the road north.
accept 1656
goto 1412 39.20 81.20

step
only Tauren
note Camp Narache is done. Follow the north road toward Bloodhoof Village.
tip Mulgore is next. The road north ends in Bloodhoof Village.
confirm
]],
})
