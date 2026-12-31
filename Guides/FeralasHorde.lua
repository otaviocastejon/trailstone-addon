-- Original Horde Feralas guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1444 Feralas, 1441 Thousand Needles, 1454 Orgrimmar, 1434 Stranglethorn Vale.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "feralas-horde",
	title = "Feralas (Horde)",
	minLevel = 40,
	maxLevel = 50,
	only = "Horde",
	next = "searing-horde",
	text = [[
# Original Trailstone route for Horde entering Feralas.
guide Feralas (Horde)
level 40 50
fits 42
only Horde
next searing-horde

step
only Horde
note Take A Threat in Feralas from Belgrom Rockmaul in Orgrimmar.
optional
accept 2981
unless 2975
goto 1454 75.00 34.20

step
only Horde
note Fly to Camp Mojache. The flight master stands on the north side of camp.
tip Bind at Innkeeper Greul. Cawind Trueaim repairs in the camp.
fly 1444 75.40 44.30
goto 1444 74.80 45.10

step
only Horde
note Take The Mark of Quality from Jangdor Swiftstrider.
accept 2822
goto 1444 74.40 43.00

step
only Horde
note Take War on the Woodpaw from Hadoken Swiftstrider.
accept 2862
goto 1444 75.00 42.50

step
only Horde
note Take A New Cloak's Sheen from Krueg Skullsplitter.
accept 2973
goto 1444 76.00 42.70

step
only Horde
note Take Vengeance on the Northspring from Talo Thornhoof.
opens 45
accept 3063
goto 1444 76.10 43.80

step
only Horde
note Report to Rok Orhan in Camp Mojache.
turnin 2981
goto 1444 75.80 43.58

step
only Horde
note Take The Ogres of Feralas from Rok Orhan.
accept 2975
goto 1444 75.80 43.58

step
only Horde
note Take A Strange Request from Witch Doctor Uzer'i.
accept 3121
goto 1444 74.40 43.40

step
only Horde
note Take Gordunni Cobalt from Orwin Gizzmick.
accept 2987
goto 1444 75.70 44.30

step
only Horde
note Use Orwin's shovel on the blue glows in the Gordunni Outpost.
collect 2987
goto 1444 76.50 33.10

step
only Horde
note Return the Gordunni cobalt to Orwin Gizzmick.
turnin 2987
goto 1444 75.70 44.30

step
only Horde
note Kill Woodpaw gnolls in the hills southwest of Mojache for ten manes.
kill 2862
goto 1444 72.40 56.80

step
only Horde
note Return the manes to Hadoken Swiftstrider.
turnin 2862
goto 1444 75.00 42.50

step
only Horde
note Take Alpha Strike from Hadoken Swiftstrider.
after 2862
accept 2863
goto 1444 75.00 42.50

step
only Horde
note Kill five Woodpaw Alphas deeper in the camp.
tip You have one hour to kill them and return to Hadoken.
kill 2863
goto 1444 72.10 55.20

step
only Horde
note Return to Hadoken Swiftstrider and report the alphas dead.
turnin 2863
goto 1444 75.00 42.50

step
only Horde
note Take Woodpaw Investigation from Hadoken Swiftstrider.
after 2863
accept 2902
goto 1444 75.00 42.50

step
only Horde
note Find the Woodpaw battle map on a crate in the southern gnoll camp.
quest 2902
goto 1444 71.70 55.90

step
only Horde
note Recover the Woodpaw battle plans from the crate.
collect 2902
goto 1444 71.70 55.90

step
only Horde
note Open the Woodpaw battle map on the crate.
turnin 2902
goto 1444 71.63 55.92

step
only Horde
note Take The Battle Plans from the Woodpaw battle map.
after 2902
accept 2903
goto 1444 71.70 55.90

step
only Horde
note Return the Woodpaw Battle Plans to Hadoken.
turnin 2903
goto 1444 75.00 42.50

step
only Horde
note Take Zukk'ash Infestation from Hadoken Swiftstrider.
after 2903
accept 7730
goto 1444 75.00 42.50

step
only Horde
note Kill Zukk'ash insects in the Writhing Deep for twenty carapaces.
collect 7730
goto 1444 74.00 61.00

step
only Horde
note Return the carapaces to Hadoken Swiftstrider.
turnin 7730
goto 1444 75.00 42.50

step
only Horde
note Take Stinglasher from Hadoken Swiftstrider.
after 2903
accept 7731
goto 1444 75.00 42.50

step
only Horde
note Kill Stinglasher in the Writhing Deep and loot the gland.
collect 7731
goto 1444 76.00 61.90

step
only Horde
note Return Stinglasher's gland to Hadoken Swiftstrider.
turnin 7731
goto 1444 75.00 42.50

step
only Horde
note Take Zukk'ash Report from Hadoken Swiftstrider.
after 7730 7731
accept 7732
goto 1444 75.00 42.50

step
only Horde
note Kill Gordunni ogres, ogre-magi, and brutes at the outpost north of Mojache.
tip Look for the Gordunni Scroll on the ground here: it starts a quest.
kill 2975
goto 1444 76.80 32.60

step
only Horde
note Return the ogre hunt to Rok Orhan.
turnin 2975
goto 1444 75.80 43.58

step
only Horde
note Take the second part of The Ogres of Feralas from Rok Orhan.
after 2975
accept 2980
goto 1444 75.80 43.58

step
only Horde
note Kill Gordunni shamans, warlocks, and maulers in the western ruins.
kill 2980
goto 1444 59.80 61.70 Gordunni Mauler, Gordunni Shaman, Gordunni Warlock
also 1444 61.10 56.51 Gordunni Mauler, Gordunni Warlock
also 1444 59.11 71.23 Gordunni Shaman, Gordunni Warlock

step
only Horde
note Return the second ogre hunt to Rok Orhan.
turnin 2980
goto 1444 75.80 43.58

step
only Horde
note Use the Gordunni Scroll from the outpost north of Mojache to start The Gordunni Scroll.
tip No scroll here? It can also lie farther east, near 81, 34.
accept 2978
goto 1444 75.10 29.70

step
only Horde
note Deliver the Gordunni Scroll to Rok Orhan.
turnin 2978
goto 1444 75.80 43.58

step
only Horde
note Take Dark Ceremony from Rok Orhan.
after 2978
optional
accept 2979
goto 1444 75.80 43.58

step
only Horde
note Kill Gordunni mage-lords in the western ruins until one drops the orb.
collect 2979
goto 1444 59.50 68.40

step
only Horde
note Return the orb to Rok Orhan.
turnin 2979
goto 1444 75.80 43.58

step
only Horde
note Take The Gordunni Orb from Rok Orhan.
after 2979
optional
accept 3002
goto 1444 75.80 43.58

step
only Horde
note Kill Northspring harpies, roguefeathers, windcallers, and slayers in the northwest highlands.
kill 3063
goto 1444 39.60 14.10

step
only Horde
note Return the harpy hunt to Talo Thornhoof.
turnin 3063
goto 1444 76.10 43.80

step
only Horde
note Take Dark Heart from Talo Thornhoof.
group
opens 45
accept 3062
goto 1444 76.10 43.80

step
only Horde
note Kill Edana Hatetalon in the northern harpy camp and loot the dark heart.
collect 3062
goto 1444 40.60 8.60

step
only Horde
note Return the heart to Talo.
turnin 3062
goto 1444 76.10 43.80

step
only Horde
note Take The Strength of Corruption from Talo Thornhoof.
optional
opens 47
accept 4120
goto 1444 76.10 43.80

step
only Horde
note Kill sprite darters west of Camp Mojache for ten iridescent wings.
collect 2973
goto 1444 66.60 47.00

step
only Horde
note Return the wings to Krueg Skullsplitter.
turnin 2973
goto 1444 76.00 42.70

step
only Horde
note Take A Grim Discovery from Krueg Skullsplitter.
after 2973
accept 2974
goto 1444 76.00 42.70

step
only Horde
note Kill Grimtotem tauren in the compound west of Mojache for twenty horns.
collect 2974
goto 1444 68.00 39.20

step
only Horde
note Return the horns to Krueg Skullsplitter.
turnin 2974
goto 1444 76.00 42.70

step
only Horde
note Take the next A Grim Discovery from Krueg Skullsplitter.
after 2974
accept 2976
goto 1444 76.00 42.70

step
only Horde
note Kill Feral Scar yetis for ten thick hides.
collect 2822
goto 1444 55.90 56.50

step
only Horde
note Return the hides to Jangdor.
turnin 2822
goto 1444 74.40 43.00

step
only Horde
note Deliver Hadoken's Zukk'ash Report to Zilzibin Drumlore in Orgrimmar.
turnin 7732
goto 1454 56.40 46.40

step
only Horde
note Carry Rok's supplied Gordunni Orb to Uthel'nay in Orgrimmar's Darkbriar Lodge.
turnin 3002
goto 1454 39.00 86.00

step
only Horde
note Deliver Krueg's crate of Grimtotem horns to Belgrom Rockmaul in Orgrimmar.
turnin 2976
goto 1454 75.00 34.20

step
only Horde
note Carry Uzer'i's shrunken head to Neeru Fireblade in Orgrimmar's Cleft of Shadow.
turnin 3121
goto 1454 49.60 50.40

step
only Horde
note Take Return to Witch Doctor Uzer'i from Neeru Fireblade.
after 3121
accept 3122
goto 1454 49.60 50.40

step
only Horde
note Return Neeru's herb pouch to Witch Doctor Uzer'i.
turnin 3122
goto 1444 74.40 43.40

step
only Horde
note Take Testing the Vessel from Uzer'i.
after 3122
accept 3123
goto 1444 74.40 43.40

step
only Horde
note Take Natural Materials from Witch Doctor Uzer'i.
after 3122
optional
accept 3128
goto 1444 74.40 43.40

step
only Horde
note Kill Hinterlands owlbeasts and use the Wildkin Muisek Vessel until you have ten captures.
collect 3123
goto 1425 46.00 54.00

step
only Horde
note Return the wildkin muisek to Uzer'i.
turnin 3123
goto 1444 74.40 43.40

step
only Horde
note Take Hippogryph Muisek from Uzer'i.
after 3123
accept 3124
goto 1444 74.40 43.40

step
only Horde
note Kill Frayfeather hippogryphs in the southern High Wilderness and capture ten muisek.
collect 3124
goto 1444 56.30 63.50

step
only Horde
note Return the hippogryph muisek to Uzer'i.
turnin 3124
goto 1444 74.40 43.40

step
only Horde
note Take Faerie Dragon Muisek from Uzer'i.
after 3124
accept 3125
goto 1444 74.40 43.40

step
only Horde
note Capture eight faerie dragon muisek from sprite darters west of Camp Mojache.
collect 3125
goto 1444 66.60 47.00

step
only Horde
note Return the faerie dragon muisek to Uzer'i.
turnin 3125
goto 1444 74.40 43.40

step
only Horde
note Take Treant Muisek from Uzer'i.
after 3125
accept 3126
goto 1444 74.40 43.40

step
only Horde
note Capture three treant muisek from wandering forest walkers.
collect 3126
goto 1444 73.48 54.55
also 1444 73.90 38.84

step
only Horde
note Return the treant muisek to Uzer'i.
turnin 3126
goto 1444 74.40 43.40

step
only Horde
note Take Mountain Giant Muisek from Uzer'i.
after 3126
accept 3127
goto 1444 74.40 43.40

step
only Horde
note Capture seven mountain giant muisek to the northwest.
collect 3127
goto 1444 40.30 24.60

step
only Horde
note Collect the remaining natural materials while you hunt: logs, minerals, sinew, and fragments.
collect 3128
goto 1444 55.30 61.10 Resilient Sinew, Metallic Fragments
also 1444 57.40 73.34 Resilient Sinew, Metallic Fragments
also 1444 54.02 47.22
also 1444 73.48 54.55
also 1444 73.90 38.84
also 1444 44.01 23.00 Encrusted Minerals, Metallic Fragments

step
only Horde
note Return the giant muisek to Uzer'i.
turnin 3127
goto 1444 74.40 43.40

step
only Horde
note Return the natural materials to Uzer'i.
turnin 3128
goto 1444 74.40 43.40

step
only Horde
note Take Weapons of Spirit from Witch Doctor Uzer'i.
after 3127 3128
accept 3129
goto 1444 74.40 43.40

step
only Horde
note Speak with Uzer'i to finish Weapons of Spirit.
turnin 3129
goto 1444 74.40 43.40

step
only Horde
note Take Zapped Giants from Zorbin Fandazzle at the Forgotten Coast docks.
opens 45
accept 7003
goto 1444 44.80 43.40

step
only Horde
note Take Fuel for the Zapping from Zorbin as well.
opens 45
accept 7721
goto 1444 44.80 43.40

step
only Horde
note Zap giants with Zorbin's Ultra-Shrinker and loot fifteen Miniaturization Residues.
collect 7003
goto 1444 38.50 22.10

step
only Horde
note Kill water elementals along the Forgotten Coast for ten Water Elemental Cores.
collect 7721
goto 1444 41.20 39.40

step
only Horde
note Return the zapped giant work to Zorbin.
turnin 7003
goto 1444 44.80 43.40

step
only Horde
note Return the cores to Zorbin.
turnin 7721
goto 1444 44.80 43.40

step
only Horde
note Take Lost for Words from Blaise Montgomery in Camp Mojache.
optional
accept 92878
goto 1444 74.80 44.00

step
only Horde
note Bring a group to the hut above the Grimtotem compound and kill Namida Grimtotem.
group
collect 92878
goto 1444 66.80 38.70

step
only Horde
note Return Namida's Hoof to Blaise Montgomery.
turnin 92878
goto 1444 74.80 44.00

step
only Horde
note Use the OOX-22/FE Distress Beacon in your bags to start Find OOX-22/FE!
drop 8705
accept 2766

step
only Horde
note Take the beacon to Homing Robot OOX-22/FE in the cave near Feral Scar Vale.
turnin 2766
goto 1444 53.40 55.60

step
only Horde
note Take Rescue OOX-22/FE from the homing robot.
after 2766
optional
accept 2767
goto 1444 53.40 55.60

step
only Horde
note Escort OOX-22/FE to the Forgotten Coast dock.
quest 2767
goto 1444 44.80 43.40

step
only Horde
note Report the rescue to Oglethorpe Obnoticus in Booty Bay.
turnin 2767
goto 1434 28.40 76.40

step
only Horde
note Search half-buried bottles on the Wild Shore and Jaguero Isle for a Carefully Folded Note, then use it.
opens 45
accept 594
goto 1434 35.00 72.00

step
only Horde
note Find Princess Poobah on Jaguero Isle.
turnin 594
goto 1434 38.40 80.60

step
only Horde
note Take the next Message in a Bottle from Princess Poobah.
group
after 594
optional
opens 45
accept 630
goto 1434 38.40 80.60

step
only Horde
note Kill King Mukla on Jaguero Isle with a group and loot the shackle key.
collect 630
goto 1434 40.90 81.40

step
only Horde
note Return the shackle key to Princess Poobah.
turnin 630
goto 1434 38.40 80.60

step
only Horde
note Keep The Strength of Corruption in the log until Felwood.
tip Hunt twelve Angerclaw Grizzlies and twelve Felpaw Ravagers in northern Felwood, then return to Talo.

step
only Horde
note Feralas is done. Searing Gorge is the next Horde map.
tip Fly north from Booty Bay. Go to Thorium Point if the path is known, or ride west from Kargath. Dire Maul sits in the north of Feralas if you want a group run.
confirm
]],
})
