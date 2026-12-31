-- Original rogue class quests. Quest IDs, NPC roles, and coordinates are public Forever facts.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "class-rogue-start",
	text = [[
guide Class quest: your first contract
level 10 60
class
only Rogue

step
only Human Skyborne Alliance Rogue
note Take Seek out SI: 7 from Keryn Sylvius in Goldshire.
unless 2206
accept 2205
goto 1429 43.87 65.94

step
only Human Skyborne Alliance Rogue
note Bring the package to Mathias Shaw in Old Town in Stormwind City.
turnin 2205
goto 1453 78.31 70.74

step
only Human Skyborne Alliance Rogue
note Take Snatch and Grab from Mathias Shaw.
after 2205
accept 2206
goto 1453 78.31 70.74

step
only Human Skyborne Alliance Rogue
note Pick the pocket of the Defias dockmaster in southern Elwynn Forest for the schedule.
tip Stay in stealth and come from behind. Defeating him works too.
collect 2206
goto 1429 48.06 86.96

step
only Human Skyborne Alliance Rogue
note Bring Mathias Shaw the schedule.
turnin 2206
goto 1453 78.31 70.74

step
only Dwarf Gnome Rogue
note Take Road to Salvation from Hogral Bakkan in Kharanos.
unless 2238
accept 2218
goto 1426 47.56 52.61

step
only Dwarf Gnome Rogue
note Find Hulfdan Blackbeard in Ironforge.
turnin 2218
goto 1455 51.96 14.84

step
only Dwarf Gnome Rogue
note Take Simple Subterfugin' from Hulfdan Blackbeard.
after 2218
accept 2238
goto 1455 51.96 14.84

step
only Dwarf Gnome Rogue
note Find Onin MacHammar near Gnomeregan in Dun Morogh.
turnin 2238
goto 1426 25.16 44.45

step
only Dwarf Gnome Rogue
note Take Onin's Report.
after 2238
accept 2239
goto 1426 25.16 44.45

step
only Dwarf Gnome Rogue
note Bring the report to Hulfdan Blackbeard in Ironforge.
turnin 2239
goto 1455 51.96 14.84

step
only NightElf Rogue
note Take The Apple Falls from Jannok Breezesong in Dolanaar.
unless 2242
accept 2241
goto 1438 56.38 60.14

step
only NightElf Rogue
note Bring the rose to Syurna in Darnassus.
turnin 2241
goto 1457 36.99 21.91

step
only NightElf Rogue
note Take Destiny Calls from Syurna.
after 2241
accept 2242
goto 1457 36.99 21.91

step
only NightElf Rogue
note Pick the pocket of Sethir the Ancient in northwestern Teldrassil for the journal.
tip He is level 12 and has friends in the trees. Stay in stealth.
collect 2242
goto 1438 37.11 22.83

step
only NightElf Rogue
note Bring Syurna the journal.
turnin 2242
goto 1457 36.99 21.91

step
only Orc Troll Rogue
note Report to Therzok in the Cleft of Shadow.
turnin 1859
goto 1454 42.73 53.55

step
only Orc Troll Rogue
note Take The Shattered Hand from Therzok in the Cleft of Shadow in Orgrimmar.
accept 1963
goto 1454 42.73 53.55

step
only Orc Troll Rogue
note Defeat Tazan on the coast south of Ratchet, and take his satchel.
tip Pick his pocket first: the next part wants his key.
collect 1963
goto 1413 63.11 44.29

step
only Orc Troll Rogue
note Bring Therzok the satchel.
turnin 1963
goto 1454 42.73 53.55

step
only Orc Troll Rogue
note Take the second part from Therzok.
after 1963
accept 1858
goto 1454 42.73 53.55

step
only Orc Troll Rogue
note Steal Tazan's key if you do not have it yet, and open the satchel with it.
collect 1858
goto 1413 63.11 44.29

step
only Orc Troll Rogue
note Bring Therzok the logbook.
turnin 1858
goto 1454 42.73 53.55

step
only Undead Rogue
note Report to Mennet Carkad in the Rogues' Quarter.
turnin 1885
goto 1458 83.51 69.11

step
only Undead Rogue
note Take the first part from Mennet Carkad in the Rogues' Quarter of Undercity.
accept 1886
goto 1458 83.51 69.11

step
only Undead Rogue
note Defeat Astor Hadren on the road in Silverpine Forest, and take his letter.
tip He walks between the north of the forest and The Sepulcher. He looks friendly until you speak with him.
collect 1886
goto 1421 49.71 32.22

step
only Undead Rogue
note Bring Mennet Carkad the letter.
turnin 1886
goto 1458 83.51 69.11

step
only Undead Rogue
note Take the second part from Mennet Carkad.
after 1886
accept 1898
goto 1458 83.51 69.11

step
only Undead Rogue
note Speak with Andron Gant in the Apothecarium.
turnin 1898
goto 1458 54.81 76.33

step
only Undead Rogue
note Take the third part from Andron Gant.
after 1898
accept 1899
goto 1458 54.81 76.33

step
only Undead Rogue
note Take the ledger from the bookshelf beside him.
collect 1899
goto 1458 55.40 76.96

step
only Undead Rogue
note Bring Mennet Carkad the ledger.
turnin 1899
goto 1458 83.51 69.11

step
only Undead Rogue
note Take the last part from Mennet Carkad.
after 1899
accept 1978
goto 1458 83.51 69.11

step
only Undead Rogue
note Bring the ledger to Varimathras in the Royal Quarter.
turnin 1978
goto 1458 56.25 92.20
]],
})

ns:RegisterGuide({
	id = "class-rogue-poisons",
	text = [[
guide Class quest: poisons
level 20 60
class
only Rogue

step
only Horde Rogue
note Take The Shattered Salute from Shenthul in the Cleft of Shadow in Orgrimmar.
accept 2460
goto 1454 43.05 53.74

step
only Horde Rogue
note Target Shenthul and type /salute.
tip Watch what he does first, then answer him.
collect 2460
goto 1454 43.05 53.74

step
only Horde Rogue
note Speak with Shenthul again.
turnin 2460
goto 1454 43.05 53.74

step
only Horde Rogue
note Take Deep Cover from Shenthul.
after 2460
accept 2458
goto 1454 43.05 53.74

step
only Horde Rogue
note Find Taskmaster Fizzule by the Venture Co. tower in far northern The Barrens.
tip He attacks until he knows you. When the tower is in sight, fire the flare gun twice, then walk up and salute him.
turnin 2458
goto 1413 55.44 5.56

step
only Horde Rogue
note Take the mission from Taskmaster Fizzule. The foreman in the tower is elite.
after 2458
accept 2478
goto 1413 55.44 5.56

step
only Horde Rogue
note Take the tower key from Foreman Silixiz, clear the tower, and take the head and the mixture at the top.
tip The key can be picked from his pocket. A friend makes the elite at the top much easier.
collect 2478
goto 1413 54.75 5.59

step
only Horde Rogue
note Return to Shenthul in Orgrimmar and learn to use poisons.
turnin 2478
goto 1454 43.05 53.74

step
only Horde Rogue
note You carry a poison now. Take Hinott's Assistance from Shenthul.
after 2478
accept 2479
goto 1454 43.05 53.74

step
only Horde Rogue
note Bring the sample to Serge Hinott in Tarren Mill.
turnin 2479
goto 1424 61.63 19.19

step
only Horde Rogue
note Take the cure from Serge Hinott.
after 2479
accept 2480
goto 1424 61.63 19.19

step
only Horde Rogue
note Wait beside Serge Hinott until the cure is ready.
collect 2480
goto 1424 61.63 19.19

step
only Horde Rogue
note Take the cure.
turnin 2480
goto 1424 61.63 19.19

step
only Alliance Rogue
note Take Mathias and the Defias from Mathias Shaw in Stormwind City.
accept 2360
goto 1453 78.31 70.74

step
only Alliance Rogue
note Find Agent Kearnen near the tower in southeastern Westfall.
turnin 2360
goto 1436 68.49 70.08

step
only Alliance Rogue
note Take Klaven's Tower from Agent Kearnen.
after 2360
accept 2359
goto 1436 68.49 70.08

step
only Alliance Rogue
note Pick a drone's pocket for the tower key, and open the chest at the top of the tower.
tip The drones walk outside, around the tower. Inside, stay in stealth: Klaven is too strong to fight.
collect 2359
goto 1436 70.41 73.93

step
only Alliance Rogue
note Bring the journal to Mathias Shaw and learn to use poisons.
turnin 2359
goto 1453 78.31 70.74

step
only Alliance Rogue
note You carry a poison now. Take The Touch of Zanzil from Mathias Shaw.
after 2359
accept 2607
goto 1453 78.31 70.74

step
only Alliance Rogue
note See Doc Mixilpixil in the cellar.
turnin 2607
goto 1453 80.06 69.90

step
only Alliance Rogue
note Take the examination from Doc Mixilpixil.
after 2607
accept 2608
goto 1453 80.06 69.90

step
only Alliance Rogue
note Type /lay beside Doc Mixilpixil and wait.
collect 2608
goto 1453 80.06 69.90

step
only Alliance Rogue
note Speak with Doc Mixilpixil again.
turnin 2608
goto 1453 80.06 69.90

step
only Alliance Rogue
note Take the shopping list for the cure from Doc Mixilpixil.
after 2608
accept 2609
goto 1453 80.06 69.90

step
only Alliance Rogue
note Buy a wildflower bundle here, a leaded vial and a bronze tube from the trade vendors, and find the chartreuse thread.
tip The spool of thread lies in the city at 50.6, 60.1. Engineering suppliers sell the bronze tube, and the auction house may have it too.
collect 2609
goto 1453 69.24 71.84

step
only Alliance Rogue
note Bring everything to Doc Mixilpixil for the cure.
turnin 2609
goto 1453 80.06 69.90
]],
})
