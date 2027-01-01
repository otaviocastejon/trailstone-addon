-- Original Human Northshire guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Map 1429 is Elwynn Forest.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "northshire-human",
	title = "Northshire Abbey (Human)",
	minLevel = 1,
	maxLevel = 6,
	only = "Human",
	next = "elwynn-human",
	text = [[
# Original Trailstone route for a new Human in Northshire.
guide Northshire Abbey (Human)
level 1 6
only Human
next elwynn-human

step
only Human
note Speak with Deputy Willem at the abbey gate.
tip He is the first person most new Humans meet.
accept 783
goto 1429 48.17 42.94

step
only Human
note Walk into the abbey and report to Marshal McBride.
turnin 783
goto 1429 48.92 41.61

step
only Human
note Accept Kobold Camp Cleanup from Marshal McBride.
after 783
accept 7
goto 1429 48.92 41.61

step
only Human
note Speak with Deputy Willem about Eagan Peltskinner.
after 783
accept 5261
unless 33
goto 1429 48.17 42.94

step
only Human
note Speak with Deputy Willem about the Defias thieves.
opens 2
after 783
accept 18
goto 1429 48.17 42.94

step
only Human
note Find Eagan Peltskinner beside the abbey.
turnin 5261
goto 1429 48.94 40.16

step
only Human
note Take Wolves Across the Border from Eagan Peltskinner.
accept 33
goto 1429 48.94 40.16

step
only Human
note Use the Nibbled-On Book in your bags. It starts a quest.
drop 247834
accept 91741

step
only Human
note Take the nibbled book to Brother Paxton in the abbey library.
turnin 91741
goto 1429 49.50 40.40

step
only Human
note Take Book Inventory from Brother Paxton.
after 91741
accept 92124
goto 1429 49.61 40.41

step
only Human
note Speak with Daniel if Paxton offers Book Inventory.
turnin 92124
goto 1429 49.50 40.70

step
only Human
note Take Rascally Rodents.
after 92124
optional
accept 91743
goto 1429 49.50 40.70

step
only Human
note Hunt wolves in the fields around Northshire for Eagan's meat.
collect 33
goto 1429 46.80 39.20

step
only Human
note Kill Kobold Vermin north of the abbey.
kill 7
goto 1429 47.60 35.80

step
only Human
note Loot stolen books from the Northshire kobolds.
collect 91743
goto 1429 47.60 35.80

step
only Human
note Collect red burlap bandanas from the Defias across the eastern river.
collect 18
goto 1429 48.70 47.00

step
only Human
note Return the wolf meat to Eagan.
turnin 33
goto 1429 48.94 40.16

step
only Human
note Return the Defias bandanas to Willem.
turnin 18
goto 1429 48.17 42.94

step
only Human
note Speak with Willem about Milly Osworth after Eagan's hunt.
after 18
opens 2
accept 3903
unless 3904
goto 1429 48.17 42.94

step
only Human
note Find Milly by her wagon near the stable.
turnin 3903
goto 1429 50.70 39.40

step
only Human
note Take Milly's Harvest from Milly Osworth.
after 18
opens 2
accept 3904
goto 1429 50.70 39.40

step
only Human
note Recover Milly's Harvest from the abandoned grape containers in the southeastern vineyards.
collect 3904
goto 1429 53.90 48.80

step
only Human
note Return the grapes to Milly Osworth.
turnin 3904
goto 1429 50.70 39.40

step
only Human
note Take the grape manifest from Milly Osworth.
opens 2
after 3904
accept 3905
goto 1429 50.70 39.40

step
only Human
note Deliver the grape manifest to Brother Neals upstairs in the abbey.
turnin 3905
goto 1429 49.50 41.60

step
only Human
note Take Bounty on Garrick Padfoot from Deputy Willem.
opens 2
after 18
accept 6
goto 1429 48.17 42.94

step
only Human
note Kill Garrick Padfoot by the shack east of the vineyards.
kill 6
goto 1429 57.50 48.20

step
only Human
note Return Garrick's head to Deputy Willem.
turnin 6
goto 1429 48.17 42.94

step
only Human
note Return the stolen books to Brother Paxton.
turnin 91743
goto 1429 49.50 40.40

step
only Human
note Take Mining Consultant from Brother Paxton.
after 91743
accept 91745
goto 1429 49.61 40.41

step
only Human
note Return Kobold Camp Cleanup to Marshal McBride.
turnin 7
goto 1429 48.92 41.61

step
only Human Warrior
note Take McBride's Simple Letter to Llane Beshere.
after 7
accept 3100
goto 1429 48.92 41.61

step
only Human Warrior
note Speak with Llane Beshere in the abbey.
turnin 3100
goto 1429 50.24 42.29

step
only Human Paladin
note Take McBride's Consecrated Letter to Brother Sammuel.
after 7
accept 3101
goto 1429 48.92 41.61

step
only Human Paladin
note Speak with Brother Sammuel in the abbey.
turnin 3101
goto 1429 50.43 42.12

step
only Human Rogue
note Take McBride's Encrypted Letter to Jorik Kerridan.
after 7
accept 3102
goto 1429 48.92 41.61

step
only Human Rogue
note Speak with Jorik Kerridan behind the abbey.
turnin 3102
goto 1429 50.31 39.92

step
only Human Priest
note Take McBride's Hallowed Letter to Priestess Anetta.
after 7
accept 3103
goto 1429 48.92 41.61

step
only Human Priest
note Speak with Priestess Anetta in the abbey.
turnin 3103
goto 1429 49.81 39.49

step
only Human Mage
note Take McBride's Glyphic Letter to Khelden Bremen.
after 7
accept 3104
goto 1429 48.92 41.61

step
only Human Mage
note Speak with Khelden Bremen in the abbey.
turnin 3104
goto 1429 49.66 39.40

step
only Human Hunter
note Take McBride's A Scribbled Letter to Tordrin Sternblade.
after 7
accept 92479
goto 1429 48.92 41.61

step
only Human Hunter
note Speak with Tordrin Sternblade behind the abbey.
turnin 92479
goto 1429 51.21 40.80

step
only Human Warlock
note Take McBride's Tainted Letter to Drusilla La Salle.
after 7
accept 3105
goto 1429 48.92 41.61

step
only Human Warlock
note Speak with Drusilla La Salle beside the abbey.
turnin 3105
goto 1429 49.87 42.65

step
only Human Warlock
note Take The Stolen Tome from Drusilla La Salle. It leads to your first demon.
accept 1598
goto 1429 49.87 42.65

step
only Human Warlock
note Take Powers of the Void from the stolen books in the Defias camp to the east.
collect 1598
goto 1429 56.71 43.96

step
only Human Warlock
note Return the tome to Drusilla La Salle.
turnin 1598
goto 1429 49.87 42.65

step
only Human
note Take Investigate Echo Ridge Mine from Marshal McBride.
after 7
accept 15
goto 1429 48.92 41.61

step
only Human
note Kill Kobold Workers near Echo Ridge Mine.
kill 15
goto 1429 49.30 34.70

step
only Human
note Return the worker hunt to McBride.
turnin 15
goto 1429 48.92 41.61

step
only Human
note Take Skirmish at Echo Ridge from Marshal McBride.
after 15
accept 21
goto 1429 48.92 41.61

step
only Human
note Ask Kelsey Fargo about the missing books at Echo Ridge.
turnin 91745
goto 1429 47.20 32.20

step
only Human
note Take the Echo Ridge book hunt if Kelsey offers it.
after 91745
optional
accept 91752
goto 1429 47.20 32.20

step
only Human
note Kill Kobold Laborers inside Echo Ridge Mine.
kill 21
via 1429 47.67 31.85 Echo Ridge Mine
goto 1429 49.00 28.30

step
only Human
note Defeat Shinyfinder Narf at the back of Echo Ridge.
collect 91752
via 1429 47.67 31.85 Echo Ridge Mine
goto 1429 49.20 28.00

step
only Human
note Bring the library books to Marshal McBride.
turnin 91752
goto 1429 48.92 41.61

step
only Human
note Take Follow That Kobold! from Marshal McBride.
after 91752
accept 91758
goto 1429 48.92 41.61

step
only Human
note Return the laborer count to McBride.
turnin 21
goto 1429 48.92 41.61

step
only Human
note Take Report to Goldshire from Marshal McBride.
after 21
accept 54
goto 1429 48.92 41.61

step
only Human
note Take The Adventurer from Marshal McBride.
after 21
opens 4
unless 95998
accept 96627
goto 1429 48.92 41.61

step
only Human
note Ask Tordrin Sternblade behind the abbey about the book thief.
turnin 91758
goto 1429 51.20 40.80

step
only Human
note Take Shhh! We're Hunting Kobolds from Tordrin Sternblade.
after 91758
accept 91772
goto 1429 51.21 40.80

step
only Human
note Take Rest and Relaxation from Falkhaan Isenstrider on the south road.
accept 2158
goto 1429 45.56 47.74

step
only Human
note Northshire is done. Follow the south road toward Goldshire.
tip Elwynn Forest is next. The south road from the abbey gate ends in Goldshire. Keep the tracking kit if Tordrin gave you one.
confirm
]],
})
