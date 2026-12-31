-- Original Horde Southern Barrens guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1413 The Barrens.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "southern-barrens-horde",
	title = "Southern Barrens (Horde)",
	minLevel = 18,
	maxLevel = 30,
	only = "Horde",
	next = "thousand-needles-horde",
	text = [[
# Original Trailstone route for a Horde traveler heading south of the Crossroads.
guide Southern Barrens (Horde)
level 18 30
fits 20
only Horde
next thousand-needles-horde

step
only Horde
note Follow the Gold Road south from the Crossroads.
goto 1413 49.30 50.30

step
only Horde
note Search the huts south of the bridge for Mankrik's wife.
quest 4921
goto 1413 49.30 50.30

step
only Horde
note Arrive at Camp Taurajo and make the inn your home with Innkeeper Byula.
tip Set your hearth here. Southern hunts loop back to this camp.
confirm
goto 1413 45.60 59.00

step
only Horde
note Speak with Jorn Skyseer in the middle of camp.
turnin 3261
goto 1413 44.80 59.10

step
only Horde
note Take Ishamuhale from Jorn Skyseer.
accept 882
goto 1413 44.80 59.10

step
only Horde
note Accept Tribes at War from Mangletooth in the cage.
accept 878
goto 1413 44.60 59.20

step
only Horde
note Accept Weapons of Choice from Tatternack Steelforge.
accept 893
keep 5093 1
keep 5092 1
keep 5094 1
goto 1413 45.10 57.80

step
only Horde
note Hunt a zhevra near the dead tree overlooking Ratchet and use the corpse to call Ishamuhale.
collect 882
goto 1413 59.70 30.20

step
only Horde
note Return Ishamuhale's fang to Jorn Skyseer.
turnin 882
goto 1413 44.80 59.10

step
only Horde
note Take Enraged Thunder Lizards from Jorn Skyseer.
after 882
accept 907
goto 1413 44.80 59.10

step
only Horde
note Collect thunder lizard blood from the southern herds.
collect 907
goto 1413 45.40 62.80

step
only Horde
note Return the lizard blood to Jorn Skyseer.
turnin 907
goto 1413 44.80 59.10

step
only Horde
note Take Cry of the Thunderhawk from Jorn Skyseer.
after 907
accept 913
goto 1413 44.80 59.10

step
only Horde
note Hunt a thunderhawk on the southern ridges.
collect 913
goto 1413 44.20 63.40

step
only Horde
note Return the thunderhawk wings to Jorn Skyseer.
turnin 913
goto 1413 44.80 59.10

step
only Horde
note Take Mahren Skyseer from Jorn Skyseer.
after 913
accept 874
goto 1413 44.80 59.10

step
only Horde
note Kill Bristleback water seekers, thornweavers, and geomancers northwest of Camp Taurajo.
kill 878
goto 1413 43.20 51.60

step
only Horde
note Return the Bristleback count to Mangletooth.
turnin 878
goto 1413 44.60 59.20

step
only Horde
note Take Blood Shards of Agamaggan from Mangletooth.
after 878
optional
accept 5052
keep 5075 1 quiet
goto 1413 44.60 59.20

step
only Horde
note Kill Bristlebacks until one drops a blood shard.
collect 5052
goto 1413 43.60 51.80

step
only Horde
note Bring Mangletooth a blood shard from the quilboar.
turnin 5052
goto 1413 44.60 59.20

step
only Horde
note Hunt Razormane camps for the backstabber, wand, and shield.
collect 893
goto 1413 43.80 80.40

step
only Horde
note Return the Razormane weapons to Tatternack Steelforge.
turnin 893
goto 1413 45.10 57.80

step
only Horde
note Take A New Ore Sample from Tatternack Steelforge.
opens 25
after 893
accept 1153
goto 1413 45.10 57.80

step
only Horde
note Take Gann's Reclamation from Gann Stonespire on the southern Gold Road.
accept 843
goto 1413 46.10 75.40

step
only Horde
note Kill Bael'dun excavators and foremen at the southern dig.
kill 843
goto 1413 47.40 85.20

step
only Horde
note Kill Prospector Khazgorm at the southern dig and loot his journal.
collect 843
goto 1413 47.40 85.20

step
only Horde
note Return Gann's Reclamation to Gann Stonespire.
turnin 843
goto 1413 46.10 75.40

step
only Horde
note Take Revenge of Gann from Gann Stonespire.
after 843
accept 846
goto 1413 46.10 75.40

step
only Horde
note Gather nitroglycerin, wood pulp, and sodium nitrate from the keep's dwarves.
collect 846
goto 1413 47.40 85.20

step
only Horde
note Return the blasting supplies to Gann Stonespire.
turnin 846
goto 1413 46.10 75.40

step
only Horde
note Take Revenge of Gann's flying-machine step from Gann Stonespire.
after 846
accept 849
goto 1413 46.10 75.40

step
only Horde
note Destroy the Bael Modan flying machine with Gann's explosives.
quest 849
goto 1413 47.40 85.20

step
only Horde
note Return the flying-machine work to Gann Stonespire.
turnin 849
goto 1413 46.10 75.40

step
only Horde
note Kill Gravelsnout diggers and surveyors in Thousand Needles for the ore sample.
tip Take the Great Lift down.
collect 1153
goto 1441 11.85 21.31
also 1441 60.27 57.73
also 1441 65.16 48.23

step
only Horde
note Return the ore sample to Tatternack Steelforge.
turnin 1153
goto 1413 45.10 57.80

step
only Horde
note Take Betrayal from Within from Mangletooth.
after 5052
accept 879
goto 1413 44.60 59.20

step
only Horde
note Collect Nak's, Kuz's, and Lok's skulls from the southern Bristleback leaders.
collect 879
goto 1413 45.10 80.10 Kuz's Skull
also 1413 43.80 83.30 Nak's Skull
also 1413 40.10 80.50 Lok's Skull
each

step
only Horde
note Return Betrayal from Within to Mangletooth.
turnin 879
goto 1413 44.60 59.20

step
only Horde
note Take the next part of Betrayal from Within from Mangletooth.
after 879
accept 906
goto 1413 44.60 59.20

step
only Horde
note Carry Lok's Skull to Thork at the Crossroads.
turnin 906
goto 1413 51.50 30.90

step
only Horde
note Take Dig Rat Stew from Grub on Thorn Hill.
accept 862
goto 1413 55.30 31.80

step
only Horde
note Kill dig rats and loot 8 of them for Grub.
collect 862
goto 1413 49.60 83.76

step
only Horde
note Return Dig Rat Stew to Grub.
turnin 862
goto 1413 55.30 31.80

step
only Horde
note Take The Tear of the Moons from Feegly the Exiled.
tip The quest leads into the dwarven keep at Bael Modan.
optional
opens 22
accept 857
goto 1413 48.90 86.30

step
only Horde
note Take the Tear of the Moons from General Twinbraid's strongbox in Bael Modan.
collect 857
goto 1413 49.13 84.25

step
only Horde
note Return The Tear of the Moons to Feegly.
turnin 857
goto 1413 48.90 86.30

step
only Horde
note Carry Jorn's introduction to Mahren Skyseer on the eastern coast.
turnin 874
goto 1413 65.80 43.80

step
only Horde
note Take Isha Awak from Mahren Skyseer.
after 874
accept 873
goto 1413 65.80 43.80

step
only Horde
note Hunt Isha Awak along the Tidus Stair coast. This is a later fight.
collect 873
goto 1413 64.14 50.87

step
only Horde
note Return Isha Awak's heart to Mahren Skyseer.
turnin 873
goto 1413 65.80 43.80

step
only Horde
note Take Mankrik's news back to the Crossroads when you next pass through.
turnin 4921
goto 1413 52.00 31.60

step
only Horde
note The southern Barrens are done for now.
tip Thousand Needles is next. Follow the road south from Camp Taurajo to the Great Lift. Brave Moonhorn waits at the top.
confirm
]],
})
