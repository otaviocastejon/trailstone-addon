-- Original Alliance Feralas guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1444 Feralas, 1441 Thousand Needles, 1457 Darnassus, 1425 The Hinterlands, 1453 Stormwind, 1434 Stranglethorn Vale.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "feralas-alliance",
	title = "Feralas (Alliance)",
	minLevel = 40,
	maxLevel = 50,
	only = "Alliance",
	next = "searing-alliance",
	text = [[
# Original Trailstone route for Alliance entering Feralas.
guide Feralas (Alliance)
level 40 50
fits 42
only Alliance
next searing-alliance

step
only Alliance
note Fly to Feathermoon Stronghold. The flight master stands on the east side of the isle.
tip Bind at Innkeeper Shyria. Dulciea Frostmoon repairs near the inn.
fly 1444 30.30 43.30
goto 1444 30.30 43.30

step
only Alliance
note Take The Mark of Quality from Pratt McGrubben.
accept 2821
goto 1444 30.60 42.70

step
only Alliance
note Take The Ruins of Solarsal from Shandris Feathermoon.
accept 2866
goto 1444 30.30 46.20

step
only Alliance
note Take In Search of Knowledge from Troyas Moonbreeze in the keep.
opens 42
accept 2939
goto 1444 31.80 45.50

step
only Alliance
note Take The Missing Courier from Latronicus Moonspear.
accept 4124
goto 1444 30.40 46.00

step
only Alliance
note Report to Ginro Hearthkindle in the keep.
turnin 4124
goto 1444 31.80 45.20

step
only Alliance
note Take The Missing Courier from Ginro Hearthkindle.
after 4124
accept 4125
goto 1444 31.80 45.20

step
only Alliance
note Inspect the Solarsal gazebo on the Forgotten Coast.
quest 2866
goto 1444 26.30 52.30

step
only Alliance
note Open the Solarsal Gazebo.
turnin 2866
goto 1444 26.30 52.30

step
only Alliance
note Take Return to Feathermoon Stronghold from the Solarsal Gazebo.
after 2866
accept 2867
goto 1444 26.30 52.30

step
only Alliance
note Return the gazebo report to Shandris Feathermoon.
turnin 2867
goto 1444 30.30 46.20

step
only Alliance
note Take Against the Hatecrest from Shandris Feathermoon.
after 2867
accept 3130
goto 1444 30.40 46.20

step
only Alliance
note Report to Latronicus Moonspear.
turnin 3130
goto 1444 30.40 46.20

step
only Alliance
note Take Against the Hatecrest from Latronicus Moonspear.
after 3130
accept 2869
goto 1444 30.40 46.20

step
only Alliance
note Kill Hatecrest naga in the southern camp for ten naga scales.
kill 2869
goto 1444 28.50 70.50

step
only Alliance
note Return the scales to Latronicus Moonspear.
turnin 2869
goto 1444 30.40 46.20

step
only Alliance
note Take Against Lord Shalzaru from Latronicus Moonspear.
after 2869
accept 2870
goto 1444 30.40 46.20

step
only Alliance
note Kill Lord Shalzaru in the southern naga camp and loot the relic.
kill 2870
goto 1444 28.50 70.50

step
only Alliance
note Return Shalzaru's relic to Latronicus Moonspear.
turnin 2870
goto 1444 30.40 46.20

step
only Alliance
note Take Delivering the Relic from Latronicus Moonspear.
after 2870
accept 2871
goto 1444 30.40 46.20

step
only Alliance
note Hand the relic to Vestia.
turnin 2871
goto 1444 30.10 45.10

step
only Alliance
note Carry Troyas's request to Daryn Lightwind in Rut'theran Village.
turnin 2939
goto 1438 55.40 92.20

step
only Alliance
note Take Feralas: A History from the book beside Daryn Lightwind.
opens 42
after 2939
accept 2940
goto 1438 55.40 92.20

step
only Alliance
note Ask Daryn Lightwind if you may borrow the book.
turnin 2940
goto 1438 55.30 91.40

step
only Alliance
note Take The Borrower from Daryn Lightwind.
opens 42
after 2940
accept 2941
goto 1438 55.30 91.40

step
only Alliance
note Carry Daryn's short note to Curgle Cranklehop in Gadgetzan.
turnin 2941
goto 1446 52.20 26.80

step
only Alliance
note Take The Super Snapper FX from Curgle Cranklehop.
opens 42
after 2941
accept 2944
goto 1446 52.20 26.80

step
only Alliance
note Photograph Gammerita on the Hinterlands coast with the Super Snapper FX.
quest 2944
goto 1425 80.40 58.20

step
only Alliance
note Collect Gammerita's snapshot from the camera.
collect 2944
goto 1425 80.40 58.20

step
only Alliance
note Return the Gammerita snapshot to Daryn Lightwind.
turnin 2944
goto 1438 55.40 92.20

step
only Alliance
note Take Return to Troyas from Daryn Lightwind.
opens 42
after 2944
accept 2943
goto 1438 55.40 92.20

step
only Alliance
note Carry Daryn's book back to Troyas Moonbreeze.
turnin 2943
goto 1444 31.80 45.50

step
only Alliance
note Take The Stave of Equinex from Troyas Moonbreeze.
opens 42
after 2943
accept 2879
goto 1444 31.80 45.50

step
only Alliance
note Collect the essences from the flames of Imbel, Lahassa, Byltan, and Samha in Ravenwind.
collect 2879
goto 1444 39.92 9.44
also 1444 40.54 12.66
also 1444 37.75 12.18
also 1444 38.50 15.79

step
only Alliance
note Stand by the Equinex Monolith, energize Troyas's stave, and open the monolith.
quest 2879
goto 1444 38.90 13.20

step
only Alliance
note Open the Equinex Monolith.
turnin 2879
goto 1444 38.90 13.20

step
only Alliance
note Take The Morrow Stone from the Equinex Monolith.
opens 42
after 2879
accept 2942
goto 1444 38.90 13.20

step
only Alliance
note Carry the Sparkling Stone back to Troyas.
turnin 2942
goto 1444 31.80 45.50

step
only Alliance
note Search the southern coast for Raschal's wrecked row boat.
quest 4125
goto 1444 45.50 64.90

step
only Alliance
note Open the wrecked row boat.
turnin 4125
goto 1444 45.50 64.90

step
only Alliance
note Take Boat Wreckage from the wrecked row boat.
after 4125
accept 4127
goto 1444 45.50 64.90

step
only Alliance
note Show the discarded knife to Ginro Hearthkindle.
turnin 4127
goto 1444 31.80 45.20

step
only Alliance
note Take The Knife Revealed from Ginro Hearthkindle.
after 4127
accept 4129
goto 1444 31.80 45.20

step
only Alliance
note Bring the knife to Quintis Jonespyre.
turnin 4129
goto 1444 32.50 43.80

step
only Alliance
note Take Psychometric Reading from Quintis Jonespyre.
after 4129
accept 4130
goto 1444 32.50 43.80

step
only Alliance
note Report Quintis's visions to Ginro Hearthkindle.
turnin 4130
goto 1444 31.80 45.20

step
only Alliance
note Take The Woodpaw Gnolls from Ginro Hearthkindle.
after 4130
accept 4131
goto 1444 31.80 45.20

step
only Alliance
note Search the Woodpaw camps and inspect the large leather backpacks on a tree.
quest 4131
goto 1444 73.30 56.30

step
only Alliance
note Open the large leather backpacks on the tree.
turnin 4131
goto 1444 73.30 56.30

step
only Alliance
note Take The Writhing Deep from the Woodpaw backpacks.
after 4131
accept 4135
goto 1444 73.30 56.30

step
only Alliance
note Take Thalanaar Delivery from the parcel in the same backpacks.
after 4131
accept 4281
goto 1444 73.30 56.30

step
only Alliance
note Follow the backpack note south into the Writhing Deep and find the Zukk'ash Pod.
quest 4135
goto 1444 72.10 63.70

step
only Alliance
note Attack the Zukk'ash Pod until Raschal appears.
turnin 4135
goto 1444 72.10 63.70

step
only Alliance
note Take Freed from the Hive from the Zukk'ash Pod after Raschal appears.
after 4135
accept 4265
goto 1444 72.10 63.70

step
only Alliance
note Wait for Raschal to finish speaking.
tip He then stealths out of the hive, so there is no escort.
quest 4265
goto 1444 72.10 63.70

step
only Alliance
note Report Raschal's rescue to Ginro Hearthkindle.
turnin 4265
goto 1444 31.80 45.20

step
only Alliance
note Take A Hero's Welcome from Ginro Hearthkindle.
after 4265
accept 4266
goto 1444 31.80 45.20

step
only Alliance
note Speak with Shandris Feathermoon.
turnin 4266
goto 1444 30.20 46.00

step
only Alliance
note Take Rise of the Silithid from Shandris Feathermoon.
after 4266
accept 4267
goto 1444 30.20 46.00

step
only Alliance
note Deliver Raschal's Report to Gracina Spiritmight in Darnassus.
turnin 4267
goto 1457 42.00 85.80

step
only Alliance
note Deliver the Thalanaar package to Falfindel Waywarder at Thalanaar.
turnin 4281
goto 1444 89.60 46.60

step
only Alliance
note Kill Feral Scar yetis in the central vale for ten thick hides.
collect 2821
goto 1444 55.90 56.50

step
only Alliance
note Return the hides to Pratt.
turnin 2821
goto 1444 30.60 42.70

step
only Alliance
note Take The High Wilderness from Angelas Moonbreeze.
accept 2982
goto 1444 31.80 45.60

step
only Alliance
note Hunt Gordunni warlocks, shamans, and brutes in the High Wilderness.
kill 2982
goto 1444 60.60 57.60 Gordunni Warlock, Gordunni Brute
also 1444 59.11 71.23 Gordunni Warlock, Gordunni Shaman

step
only Alliance
note Return the High Wilderness hunt to Angelas Moonbreeze.
turnin 2982
goto 1444 31.80 45.60

step
only Alliance
note Take Freedom for All Creatures from Kindal Moonweaver.
accept 2969
goto 1444 65.80 45.60

step
only Alliance
note Free the captured sprite darters from the Grimtotem pen with Kindal's key.
tip You have six minutes, and Kindal and at least six darters must live.
quest 2969
goto 1444 65.80 48.00

step
only Alliance
note Return the rescue to Kindal Moonweaver.
turnin 2969
goto 1444 65.80 45.60

step
only Alliance
note Take Doling Justice from Kindal Moonweaver.
after 2969
accept 2970
goto 1444 65.80 45.60

step
only Alliance
note Kill twelve Grimtotem Naturalists, ten Raiders, and six Shamans.
kill 2970
goto 1444 65.80 48.00

step
only Alliance
note Return the Grimtotem hunt to Jer'kai Moonweaver.
turnin 2970
goto 1444 65.80 45.60

step
only Alliance
note Take the next Doling Justice from Jer'kai Moonweaver.
after 2970
accept 2972
goto 1444 65.80 45.60

step
only Alliance
note Take Jer'kai's signet ring to Tyrande Whisperwind in Darnassus.
turnin 2972
goto 1457 39.00 81.20

step
only Alliance
note Take An Orphan Looking For a Home from Kindal Moonweaver.
after 2972
optional
accept 3841
goto 1444 65.80 45.60

step
only Alliance
note Deliver the egg to Quentin at the Shimmering Flats.
turnin 3841
goto 1441 78.40 74.80

step
only Alliance
note Take A Short Incubation from Quentin.
after 3841
optional
accept 3842
keep 3825 2
goto 1441 78.40 74.80

step
only Alliance
note Bring Quentin two Elixirs of Lesser Fortitude.
collect 3842
goto 1441 78.40 74.80

step
only Alliance
note Return the elixirs to Quentin.
turnin 3842
goto 1441 78.40 74.80

step
only Alliance
note Take The Newest Member of the Family from Quentin.
after 3842
optional
accept 3843
goto 1441 78.40 74.80

step
only Alliance
note Carry Quentin's fragile egg to Agnar Beastamer at Aerie Peak promptly.
turnin 3843
goto 1425 14.00 43.60

step
only Alliance
note Take Food for Baby from Agnar Beastamer.
after 3843
optional
accept 4297
goto 1425 14.00 43.60

step
only Alliance
note Kill Silvermane stalkers in the central hills for five flanks.
collect 4297
goto 1425 68.60 52.80

step
only Alliance
note Return the flanks to Agnar Beastamer.
turnin 4297
goto 1425 14.00 43.60

step
only Alliance
note Take Becoming a Parent from Agnar Beastamer.
after 4297
optional
accept 4298
goto 1425 14.00 43.60

step
only Alliance
note Stay with Agnar until the darter hatches, then speak with him.
turnin 4298
goto 1425 14.00 43.60

step
only Alliance
note Take The Giant Guardian from Rockbiter.
opens 44
accept 2844
goto 1444 42.40 22.00

step
only Alliance
note Speak with Shay Leafrunner in the northern ruins.
turnin 2844
goto 1444 38.20 10.20

step
only Alliance
note Take Wandering Shay from Shay Leafrunner.
opens 44
after 2844
accept 2845
goto 1444 38.20 10.20

step
only Alliance
note Take Shay's Bell from her chest.
collect 2845
goto 1444 38.20 10.20

step
only Alliance
note Lead Shay back to Rockbiter's camp.
tip Ring her bell if she wanders off.
quest 2845
goto 1444 38.20 10.20

step
only Alliance
note Return Shay Leafrunner to Rockbiter at the northern camp.
turnin 2845
goto 1444 42.40 22.00

step
only Alliance
note Take Jonespyre's Request from Innkeeper Shyria.
optional
opens 47
after 3781
accept 3788
unless 3791
goto 1444 31.00 43.50

step
only Alliance
note Speak with Quintis Jonespyre.
turnin 3788
goto 1444 32.40 43.80

step
only Alliance
note Take The Mystery of Morrowgrain from Quintis Jonespyre.
optional
opens 47
after 3781
accept 3791
goto 1444 32.40 43.80

step
only Alliance
note Use Quintis's Evergreen Pouch and collect ten Morrowgrain.
collect 3791
goto 1444 54.80 46.40

step
only Alliance
note Return the morrowgrain to Quintis Jonespyre.
turnin 3791
goto 1444 32.40 43.80

step
only Alliance
note Kill Ironfur bears and Groddoc apes in Feralas for three livers of each.
collect 1452
goto 1444 57.10 60.10

step
only Alliance
note Return the ingredients to Rhapsody Shindigger at his Hinterlands brew camp.
turnin 1452
goto 1425 26.80 48.40

step
only Alliance
note Take Rhapsody's Tale from Rhapsody Shindigger.
optional
accept 1469
goto 1425 26.80 48.40

step
only Alliance
note Deliver Rhapsody's tablet fragment to Brohann Caskbelly in Stormwind.
turnin 1469
goto 1453 69.45 40.40

step
only Alliance
note Take Zapped Giants from Zorbin Fandazzle at the Forgotten Coast docks.
opens 45
accept 7003
goto 1444 44.80 43.40

step
only Alliance
note Take Fuel for the Zapping from Zorbin as well.
opens 45
accept 7721
goto 1444 44.80 43.40

step
only Alliance
note Zap giants with Zorbin's Ultra-Shrinker and loot fifteen Miniaturization Residues.
collect 7003
goto 1444 38.50 22.10

step
only Alliance
note Kill water elementals along the Forgotten Coast for ten Water Elemental Cores.
collect 7721
goto 1444 41.20 39.40

step
only Alliance
note Return the zapped giant work to Zorbin.
turnin 7003
goto 1444 44.80 43.40

step
only Alliance
note Return the cores to Zorbin.
turnin 7721
goto 1444 44.80 43.40

step
only Alliance
note Take WANTED: Ohk'zi from the wanted poster at Feathermoon.
accept 92858
goto 1444 31.10 43.90

step
only Alliance
note Bring a group into the Gordunni cave northwest of the outpost, kill Ohk'zi, and loot his staff.
tip Follow the torch path from 74.70, 35.60.
group
collect 92858
goto 1444 74.70 26.40

step
only Alliance
note Return the Staff of Ohk'zi to Latronicus Moonspear.
turnin 92858
goto 1444 30.40 46.20

step
only Alliance
note Use the OOX-22/FE Distress Beacon in your bags to start Find OOX-22/FE!
drop 8705
accept 2766

step
only Alliance
note Take the beacon to Homing Robot OOX-22/FE in the cave near Feral Scar Vale.
turnin 2766
goto 1444 53.40 55.60

step
only Alliance
note Take Rescue OOX-22/FE from the homing robot.
after 2766
optional
accept 2767
goto 1444 53.40 55.60

step
only Alliance
note Escort OOX-22/FE to the Forgotten Coast dock.
quest 2767
goto 1444 44.80 43.40

step
only Alliance
note Report the rescue to Oglethorpe Obnoticus in Booty Bay.
turnin 2767
goto 1434 28.40 76.40

step
only Alliance
note Search half-buried bottles on the Wild Shore and Jaguero Isle for a Carefully Folded Note, then use it.
opens 45
accept 594
goto 1434 35.00 72.00

step
only Alliance
note Find Princess Poobah on Jaguero Isle.
turnin 594
goto 1434 38.40 80.60

step
only Alliance
note Take the next Message in a Bottle from Princess Poobah.
group
after 594
optional
opens 45
accept 630
goto 1434 38.40 80.60

step
only Alliance
note Kill King Mukla on Jaguero Isle with a group and loot the shackle key.
collect 630
goto 1434 40.90 81.40

step
only Alliance
note Return the shackle key to Princess Poobah.
turnin 630
goto 1434 38.40 80.60

step
only Alliance
note Feralas is done. Searing Gorge is the next Alliance map.
tip Fly north from Booty Bay. Go to Thorium Point if the path is known, or ride south from Loch Modan. Dire Maul sits in the north of Feralas if you want a group run.
confirm
]],
})
