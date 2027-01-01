-- Original Mount Hyjal guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 2482 Mount Hyjal, 1452 Winterspring, 1450 Moonglade.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "hyjal",
	title = "Mount Hyjal",
	minLevel = 54,
	maxLevel = 60,
	next = "eastern-plaguelands",
	text = [[
# Original Trailstone route for Mount Hyjal.
guide Mount Hyjal
level 54 60
next eastern-plaguelands

step
note Ride south from Everlook into Darkwhisper Gorge. The tunnel to Mount Hyjal is at its southwest end.
tip Learn the Everlook flight path, repair, and empty your bags first. There is no repair in the foothills.
goto 1452 51.00 83.50

step
note Ride through the tunnel into the Tainted Foothills.
tip Most quests here start at level 54, and a few on the summit at 56 or 57.
goto 2482 87.00 74.00

step
only Alliance
note Speak with Quintus Wainworth, the cousin Officer Pureheart is looking for.
turnin 92842
goto 2482 79.80 70.70

step
only Alliance
note Take Venom Maws from Quintus Wainworth.
accept 96833
goto 2482 79.80 70.70

step
only Horde
note Speak with Thark Gorax, the cousin Officer Garush is looking for.
turnin 97319
goto 2482 79.90 70.70

step
only Horde
note Take Farsight Guided from Thark Gorax.
accept 96830
goto 2482 79.90 70.70

step
note Pick up a loose cog lying in the foothills.
accept 94479
goto 2482 75.30 77.40
also 2482 66.20 83.30

step
note Show the cog to Ketharas, the hermit in the southeast cave.
turnin 94479
goto 2482 73.30 81.90

step
only Alliance
note Give Ketharas the warning.
turnin 96833
goto 2482 73.30 81.90

step
note Tell Ketharas what Greta Mosshoof found in Felwood.
turnin 91952
goto 2482 73.30 81.90

step
note Take Seeds for a New Season from Ketharas.
accept 95568
goto 2482 73.30 81.90

step
note Take Hope for Hatchlings from Ketharas.
accept 95569
goto 2482 73.30 81.90

step
note Take Woods Workshop from Ketharas.
accept 96796
after 94479
goto 2482 73.30 81.90

step
note Pick up twelve owl eggs from the ground north of the cave.
collect 95569
goto 2482 74.40 77.90

step
note Take ten seeds from the untainted flowers near the tunnel road.
collect 95568
goto 2482 77.30 72.50
also 2482 82.10 70.20

step
note Return the seeds to Ketharas.
turnin 95568
goto 2482 73.30 81.90

step
note Return the eggs to Ketharas.
turnin 95569
goto 2482 73.30 81.90

step
note Take Violence Into Verdure from Ketharas.
accept 93747
after 95568
goto 2482 73.30 81.90

step
note Take The Bounty of Nature from Ketharas.
accept 93759
after 94479 95568 95569
goto 2482 73.30 81.90

step
note Hunt healthy stags for venison and dig up scarlet tubers.
collect 93759
goto 2482 75.40 76.20 Hyjal Venison Cut
also 2482 70.90 73.10 Scarlet Dart Tuber

step
note Plant the seeds by the wrecked ballista, catapult, and flying machine.
quest 93747
each
goto 2482 66.30 79.00
also 2482 62.80 82.80
also 2482 66.20 83.30

step
note Tell Ketharas the wrecks are planted.
turnin 93747
goto 2482 73.30 81.90

step
note Bring the stew's ingredients to Ketharas.
turnin 93759
goto 2482 73.30 81.90

step
note Take Rites of Respect from Ketharas.
accept 95611
after 93759
goto 2482 73.30 81.90

step
note Bury the remains at the small shrine west of the cave.
quest 95611
goto 2482 66.61 84.11

step
note Tell Ketharas the burial is done.
turnin 95611
goto 2482 73.30 81.90

step
note Take Ancient Allies from Ketharas.
accept 90487
after 93747 95611
goto 2482 73.30 81.90

step
note Meet Fraxinus, the wounded ancient at the outpost.
turnin 90487
goto 2482 53.30 84.30

step
note Learn Bluebell's flight path. She flies both factions to Everlook and to the summit.
path
goto 2482 55.00 82.80

step
note Take Rub Some Dirt In It from Hyacinth.
accept 91754
goto 2482 54.00 84.40

step
note Take Leaves to Ligatures from Hyacinth.
accept 91755
goto 2482 54.00 84.40

step
note Take Celastrus the Bitter from Thylaen. The ancient is elite.
group
accept 91923
goto 2482 54.80 84.60

step
note Dig clean soil from the east slope.
collect 91754
goto 2482 63.00 83.00

step
note Bring the spare part to Kaylaena Springwhisper's workshop.
turnin 96796
goto 2482 60.10 61.20

step
note Take Kindling, Kinda from Kaylaena.
accept 92594
goto 2482 60.10 61.20

step
note Take Premiere Parts from Kaylaena. Her order waits in Everlook, where you pass later.
accept 92008
goto 2482 60.10 61.20

step
note Cut down tainted shrubbery south of the workshop.
kill 92594
goto 2482 63.40 69.70

step
note Keep cutting until you have the leaves.
collect 91755
goto 2482 63.40 69.70

step
note Bring down Celastrus the Bitter and take its frond.
kill 91923
goto 2482 65.80 71.60

step
note Tell Kaylaena the brush is cleared.
turnin 92594
goto 2482 60.10 61.20

step
note Return the soil to Hyacinth.
turnin 91754
goto 2482 54.00 84.40

step
note Return the leaves to Hyacinth.
turnin 91755
goto 2482 54.00 84.40

step
note Return the broken frond to Thylaen.
turnin 91923
goto 2482 54.80 84.60

step
note Take Bark Bite from Hyacinth.
accept 91770
after 91754 91755
goto 2482 54.00 84.40

step
note Use the poultice on Fraxinus.
quest 91770
goto 2482 53.30 84.30

step
note Speak with Fraxinus once the wound is dressed.
turnin 91770
goto 2482 53.30 84.30

step
note Take Fine Feathered Friend from Fraxinus.
accept 95766
after 91770
goto 2482 53.30 84.30

step
note Take The Dying Ancients from Fraxinus. Sunderbark is elite.
group
opens 55
accept 92959
after 91770
goto 2482 53.30 84.30

step
note Defeat Sunderbark and plant the seed in his remains.
kill 92959
goto 2482 62.90 76.00
also 2482 57.60 79.20

step
note Tell Fraxinus that Sunderbark is at rest.
turnin 92959
goto 2482 53.30 84.30

step
note Find the Curious Crow on the southwest slope.
turnin 95766
goto 2482 48.30 85.70

step
note Take Notation, Notation, Notation from the crow.
accept 95317
goto 2482 48.30 85.70

step
note Take A Curious Question from the crow.
accept 95320
goto 2482 48.30 85.70

step
note Find Felflick, the demon held in the ash camp.
turnin 95320
goto 2482 49.27 77.13

step
note Take Taste of Ash from Felflick.
accept 95318
after 95320
goto 2482 49.27 77.13

step
note Thin out the Ashen Acolytes around the camp.
kill 95318
goto 2482 46.70 71.20

step
note Search the acolytes for their notes.
collect 95317
goto 2482 46.70 71.20

step
note Report to Felflick.
turnin 95318
goto 2482 49.27 77.13

step
note Take Crystalline Collection from Felflick.
accept 95319
after 95318
goto 2482 49.27 77.13

step
note Bring the notes to the crow.
turnin 95317
goto 2482 48.30 85.70

step
note Take A Prolific Source from the crow.
accept 95380
after 95317
goto 2482 48.30 85.70

step
note Take Prickly Pinecones from the crow.
accept 96262
after 95317
goto 2482 48.30 85.70

step
note Gather pinecones under the healthy trees south and west of the crow.
collect 96262
goto 2482 48.20 87.90
also 2482 41.31 86.57

step
note Break crystals around the slime pools. The pristine one stands alone on the east side.
collect 95319
goto 2482 44.70 81.90 Fel-Slime Crystal
also 2482 48.00 82.60 Pristine Fel-Slime Crystal

step
note Kill Noxious Slimes for their ooze.
collect 95380
goto 2482 46.20 80.80

step
note Bring the ooze to the crow.
turnin 95380
goto 2482 48.30 85.70

step
note Bring the pinecones to the crow.
turnin 96262
goto 2482 48.30 85.70

step
note Take The Experimental Method from the crow.
accept 95316
after 95380 96262
goto 2482 48.30 85.70

step
note Throw the pinecones at the Ashen Reign workstations inside the ash camp.
tip The arrow marks the camp, not each workstation.
quest 95316
goto 2482 46.70 71.20

step
note Bring the crystals to Felflick.
turnin 95319
goto 2482 49.27 77.13

step
note Take The Hydra's Head from Felflick.
accept 95378
after 95319
goto 2482 49.27 77.13

step
note Take A Revenge So Sweet from Felflick.
accept 95379
after 95319
goto 2482 49.27 77.13

step
note Kill Brashann Grimdark and take his soulstone.
kill 95379
goto 2482 47.40 69.80

step
note Kill the three warlocks who run the camp and take their bones.
collect 95378
each
goto 2482 44.80 69.90 Bones of Tyaeha Darkoath
also 2482 43.60 69.20 Bones of Dazka Shadowsleep
also 2482 41.20 73.90 Bones of Frezzlie Popwhiz

step
note Tell Felflick that Brashann is dead.
turnin 95379
goto 2482 49.27 77.13

step
note Show Felflick the bones.
turnin 95378
goto 2482 49.27 77.13

step
note Take A Fitting End from Felflick.
accept 96435
after 95378
goto 2482 49.27 77.13

step
note Throw the bones on the pile by the slime pools.
quest 96435
goto 2482 40.80 80.20

step
note Search the bone pile to finish A Fitting End.
turnin 96435
goto 2482 40.80 80.20

step
note Take Amalgamated Marrow from the bone pile. An elite slime rises.
group
accept 96255
after 96435
goto 2482 40.80 80.20

step
note Defeat the Awakened Fel Ash Slime.
kill 96255
goto 2482 40.70 80.20

step
note Take The Dying God from Velician west of the pools.
accept 96321
goto 2482 36.70 78.30

step
note Report the slime to Felflick.
turnin 96255
goto 2482 49.27 77.13

step
note Take A Revenge Now Bitter from Felflick.
accept 96322
after 96255 95379
goto 2482 49.27 77.13

step
note Speak with Felflick and hear what he has to say.
speak
quest 96322
goto 2482 49.27 77.13

step
note Tell the crow how it ended.
turnin 96322
goto 2482 48.30 85.70

step
note Tell the crow the workstations are gone.
turnin 95316
goto 2482 48.30 85.70

step
note Show the crow the glowing staff.
turnin 96321
goto 2482 48.30 85.70

step
note Take An Oldstone But An Old Friend from the Curious Crow.
accept 96131
after 96321
goto 2482 48.30 85.70

step
only Alliance
note Take The Western Post from the crow.
accept 91881
after 95316
goto 2482 48.30 85.70

step
only Horde
note Take The Western Post from the crow.
accept 94782
after 95316
goto 2482 48.30 85.70

step
note Bring the branch to Ketharas.
turnin 96131
goto 2482 73.30 81.90

step
note Take Aid from Moonglade from Ketharas.
accept 92612
after 96131
goto 2482 73.30 81.90

step
only Alliance
note Fly from Bluebell to Everlook.
fly 1452 62.30 36.60
goto 2482 55.00 82.80

step
only Horde
note Fly from Bluebell to Everlook.
fly 1452 60.50 36.30
goto 2482 55.00 82.80

step
note Ask Nami in Everlook for Kaylaena's order.
turnin 92008
goto 1452 61.30 36.90

step
only Alliance
note Fly from Everlook to Moonglade.
tip If the path is not known, the Timbermaw tunnel west of Winterspring leads to Moonglade on foot.
nopath
fly 1450 48.00 67.30
goto 1452 62.30 36.60

step
only Horde
note Fly from Everlook to Moonglade.
tip If the path is not known, the Timbermaw tunnel west of Winterspring leads to Moonglade on foot.
nopath
fly 1450 32.10 66.60
goto 1452 60.50 36.30

step
note Speak with Dendrite Starblaze in Nighthaven.
turnin 92612
goto 1450 56.20 30.60

step
note Take The Ancient, Orokai from Dendrite.
accept 96209
after 92612
goto 1450 56.20 30.60

step
note Find Orokai west of the lake.
turnin 96209
goto 1450 41.50 43.60

step
note Take Stolen Power from Orokai.
accept 95006
after 96209
goto 1450 41.50 43.60

step
note Stay close and watch what Orokai shows you.
quest 95006
goto 1450 41.07 43.29

step
note Tell Dendrite what you saw.
turnin 95006
goto 1450 56.20 30.60

step
note Take The Pact from Dendrite.
accept 93773
after 95006
goto 1450 56.20 30.60

step
only Alliance
note Fly back to Everlook.
fly 1452 62.30 36.60
goto 1450 48.00 67.30

step
only Horde
note Fly back to Everlook.
fly 1452 60.50 36.30
goto 1450 32.10 66.60

step
note Take Crate Expectations from Nami.
tip The crate is fragile, so go straight to the flight master.
accept 92009
after 92008
goto 1452 61.30 36.90

step
only Alliance
note Fly on to Bluebell in the Tainted Foothills.
fly 2482 55.00 82.80
goto 1452 62.30 36.60

step
only Horde
note Fly on to Bluebell in the Tainted Foothills.
fly 2482 55.00 82.80
goto 1452 60.50 36.30

step
note Bring Dendrite's answer to Ketharas.
turnin 93773
goto 2482 73.30 81.90

step
note Take Taking to New Heights from Ketharas.
accept 92171
after 93773
goto 2482 73.30 81.90

step
note Take The Capricious Corvid from Ketharas.
accept 96930
after 93773
goto 2482 73.30 81.90

step
note Bring the crate to Kaylaena.
quest 92009
goto 2482 60.10 61.20

step
note Speak with Kaylaena again.
turnin 92009
goto 2482 60.10 61.20

step
note Take Rubble Rummage from Kaylaena. The rubble is in the north.
accept 92011
after 92009
goto 2482 60.10 61.20

step
note Meet Skylord Omnuron at the Shrine of Aviana.
turnin 92171
goto 2482 54.30 64.00

step
note Take A Bit of the Sky from Omnuron.
accept 92500
after 92171
goto 2482 54.30 64.00

step
note Take Spear of the Skylord from Omnuron.
opens 55
accept 91883
goto 2482 54.30 64.00

step
note Take Highfeather Helper from Phoebe Highfeather.
opens 55
accept 92147
goto 2482 54.50 63.90

step
note Take Tarnished Treasures from Phoebe.
opens 55
accept 96252
goto 2482 54.50 63.90

step
note Kill Zarrat Wormwing for Omnuron's spear.
collect 91883
goto 2482 50.30 58.00

step
note Kill Wormwing harpies for their pinfeathers.
collect 92147
goto 2482 49.90 58.50

step
note Search the harpy nests for tarnished bangles.
collect 96252
goto 2482 48.60 57.10

step
note Take the Jewel of the Horizon from the nests.
tip Keep the jewel. Ketharas gets it later with two more finds.
collect 92500
goto 2482 47.70 59.40

step
note Touch the corrupted growth beside the nests to take Fetid Corruption.
opens 55
accept 96296
goto 2482 48.50 56.30

step
note Pull six corrupted knots from the trees nearby.
quest 96296
goto 2482 48.50 56.30

step
note Bring the knots to Phoebe.
turnin 96296
goto 2482 54.50 63.90

step
note Bring the pinfeathers to Phoebe.
turnin 92147
goto 2482 54.50 63.90

step
note Bring the bangles to Phoebe.
turnin 96252
goto 2482 54.50 63.90

step
note Return the spear to Omnuron.
turnin 91883
goto 2482 54.30 64.00

step
note Return to the Curious Crow.
turnin 96930
goto 2482 48.30 85.70

step
note Take Heading Up the Mountain from the crow.
accept 96931
after 96930
goto 2482 48.30 85.70

step
note Follow the road north past Felblood Scar to Elderwild, in the far west.
tip The Alliance and the Horde each hold one side of the village.
goto 2482 20.00 60.00

step
only Alliance
note Report to Sefira Everbright.
turnin 91881
goto 2482 15.70 54.70

step
only Alliance
note Take Blight No More from Sefira.
accept 92449
goto 2482 15.70 54.70

step
only Alliance
note Take Final Death from Sefira. It opens at level 57.
opens 57
accept 92591
goto 2482 15.70 54.70

step
only Alliance
note Take Ewe Wandered Off from Mirt.
accept 96674
goto 2482 15.90 52.70

step
only Alliance
note Take Feathers in Flight from Hnaz Blunderflame.
accept 95027
goto 2482 15.60 50.00

step
only Alliance
note Round up the escaped sheep west of the village.
quest 96674
goto 2482 11.70 52.30

step
only Alliance
note Bring the sheep home to Mirt.
turnin 96674
goto 2482 15.90 52.70

step
only Horde
note Report to Zet'gan.
turnin 94782
goto 2482 13.80 54.80

step
only Horde
note Take Blight No More from Zet'gan.
accept 95026
goto 2482 13.80 54.80

step
only Horde
note Take Final Death from Zet'gan. It opens at level 57.
opens 57
accept 92592
goto 2482 13.80 54.80

step
only Horde
note Take Feathers in Flight from Zet'gan.
accept 92609
goto 2482 13.80 54.80

step
only Horde
note Take Flags of Our Forebears from Kal'tinzan.
accept 91794
goto 2482 13.77 53.06

step
only Horde
note Tell Ortak Lomgok that Thark sent you.
turnin 96830
goto 2482 12.90 52.90

step
only Horde
note Take Herbs for the Bruised and Weary from Ortak.
accept 96616
goto 2482 12.90 52.90

step
note Take Eyes of the Watchers from Eluneth, south of the village.
accept 90865
goto 2482 18.80 62.00

step
note Take Anywhere But Here from the Veteran of the Third War.
accept 92100
goto 2482 20.40 59.30

step
note Destroy Eternal Sentries in the ruins east of the village.
collect 90865
goto 2482 23.90 53.80

step
only Alliance
note Clear Forgotten Soldiers and Fleshflay Raveners from the ruins.
kill 92449
goto 2482 23.90 54.50

step
only Horde
note Clear Forgotten Soldiers and Fleshflay Raveners from the ruins.
kill 95026
goto 2482 23.90 54.50

step
only Alliance
note Burn a bone pile with the torch, then kill the reanimator who answers.
collect 92591
goto 2482 24.30 54.70

step
only Horde
note Burn a bone pile with the torch, then kill the reanimator who answers.
collect 92592
goto 2482 24.30 54.70

step
only Alliance
note Take Disturbed Grave from the unmarked grave north of the ruins.
accept 90702
goto 2482 22.50 48.60

step
only Alliance
note Kill raveners until one drops the soldier's ring.
collect 90702
goto 2482 23.90 53.00

step
only Horde
note Pick silphium north and east of the ruins.
collect 96616
goto 2482 29.60 42.90
also 2482 34.74 50.06

step
note Bring the eyes to Eluneth.
turnin 90865
goto 2482 18.80 62.00

step
only Alliance
note Report to Sefira.
turnin 92449
goto 2482 15.70 54.70

step
only Alliance
note Give Sefira the reanimator's amulet.
turnin 92591
goto 2482 15.70 54.70

step
only Alliance
note Show Sefira the ring from the grave.
turnin 90702
goto 2482 15.70 54.70

step
only Alliance
note Take More Work? from Sefira.
accept 90750
goto 2482 15.70 54.70

step
only Alliance
note Tell the peasant his job is done.
speak
quest 90750
goto 2482 15.40 52.00

step
only Alliance
note Speak with Daythor Brellan.
turnin 90750
goto 2482 15.60 52.10

step
only Alliance
note Take More of the Same from Daythor.
accept 95218
after 90750
goto 2482 15.60 52.10

step
only Alliance
note Return to Sefira.
turnin 95218
goto 2482 15.70 54.70

step
only Alliance
note Take Belle's Ring from Sefira.
accept 94832
after 95218
goto 2482 15.70 54.70

step
only Alliance
note Show Daythor the ring.
turnin 94832
goto 2482 15.60 52.10

step
only Alliance
note Take Belle's Ring for Elwynn from Daythor.
after 94832
accept 96077
goto 2482 15.55 52.07

step
only Horde
note Report to Zet'gan.
turnin 95026
goto 2482 13.80 54.80

step
only Horde
note Give Zet'gan the reanimator's amulet.
turnin 92592
goto 2482 13.80 54.80

step
only Horde
note Bring the silphium to Ortak.
turnin 96616
goto 2482 12.90 52.90

step
only Horde
note Take A Rest Without Pain from Ortak Lomgok.
accept 96622
after 96616
goto 2482 12.90 52.90

step
only Horde
note Hand the poultice to Enho Runehoof and Maruke.
quest 96622
goto 2482 12.90 53.70 Enho
also 2482 11.90 48.60 Maruke

step
only Horde
note Tell Ortak both are resting.
turnin 96622
goto 2482 12.90 52.90

step
note Find the embroidered scabbard on the far west edge.
turnin 92100
goto 2482 8.70 46.50

step
note Take Battle Recall from the Embroidered Scabbard.
accept 96550
after 92100
goto 2482 8.70 46.50

step
note Use the Embroidered Scabbard, then speak with the veteran.
quest 96550
goto 2482 8.80 46.50

step
note Speak with the veteran again.
turnin 96550
goto 2482 8.80 46.50

step
only NightElf
note Take Lifted by Legacy from the veteran.
after 96550
accept 92101
goto 2482 8.80 46.48

step
only Orc Troll Tauren Horde Skyborne
note Take Lifted by Legacy from the veteran.
after 96550
accept 92101
goto 2482 8.80 46.48

step
only Human Dwarf Gnome Alliance Skyborne
note Take Wake Memories from the veteran.
after 96550
accept 93510
goto 2482 8.80 46.48

step
only Undead
note Take Wake Memories from the veteran.
after 96550
accept 93510
goto 2482 8.80 46.48

step
only Alliance
note Speak with Fenwick Togglespring, who hangs from a tree in the west.
turnin 92094
goto 2482 25.30 75.90

step
only Alliance
note Take Branch Out from Fenwick.
accept 92702
goto 2482 25.30 75.90

step
only Alliance
note Pick up a sturdy branch from the ground.
collect 92702
goto 2482 24.50 77.50

step
only Alliance
note Show Fenwick the branch.
turnin 92702
goto 2482 25.30 75.90

step
only Alliance
note Take Tree Free from Fenwick.
accept 92064
after 92702
goto 2482 25.30 75.90

step
only Alliance
note Break the branch that holds him.
kill 92064
goto 2482 25.30 76.30

step
only Alliance
note Speak with Fenwick on the ground.
turnin 92064
goto 2482 25.30 75.90

step
only Alliance
note Take Supply Drop from Fenwick.
accept 96559
after 92064
goto 2482 25.30 75.90

step
only Alliance
note Go to Fenwick's survival pack, just north of him.
turnin 96559
goto 2482 25.50 74.60

step
only Alliance
note Take Contents Under Pressure from the pack.
accept 93383
after 96559
goto 2482 25.50 74.60

step
only Alliance
note Step back and wait until the pack is safe to open.
quest 93383
goto 2482 25.67 74.11

step
only Alliance
note Open the survival pack.
turnin 93383
goto 2482 25.50 74.60

step
note Take Balance Through Strength from Brerufa outside Barkskin Burrow.
tip The burrow is hostile at first. Do not go inside until this quest is done.
accept 93952
goto 2482 20.60 71.70

step
note Defeat Deadwood Den Guardians east of the burrow.
kill 93952
goto 2482 35.00 70.90

step
note Return to Brerufa.
turnin 93952
goto 2482 20.60 71.70

step
note Take Of Friend and Fur from Brerufa.
accept 92111
after 93952
goto 2482 20.60 71.70

step
note Find Osi Mistpaw inside the burrow.
turnin 92111
goto 2482 21.10 80.20

step
note Take Sweetpaw Jam from Osi.
accept 93831
after 92111
goto 2482 21.10 80.20

step
note Pick bear berries in the woods east of the burrow.
collect 93831
goto 2482 29.40 77.90

step
note Return the berries to Osi.
turnin 93831
goto 2482 21.10 80.20

step
note Take Meet the Elders from Osi.
accept 91697
after 93831
goto 2482 21.10 80.20

step
note Speak with both elders deeper in the burrow.
speak
quest 91697
each
goto 2482 21.80 79.40 Pinespeaker
also 2482 21.80 79.00 Mistpaw

step
note Finish with Elder Mistpaw.
turnin 91697
goto 2482 21.80 79.00

step
note Take Deal Dread to Deadwood from Elder Mistpaw.
accept 93826
after 91697
goto 2482 21.80 79.00

step
note Take Shatter the Stonewatchers from Elder Mistpaw.
accept 93832
goto 2482 21.77 78.98

step
note Take Barkbound Blessings from Suma Mossmane.
accept 93825
after 91697
goto 2482 20.80 79.80

step
note Take Wicked Wisdom from Elder Pinespeaker.
accept 93833
goto 2482 21.80 79.40

step
note Take Deeproar Down from Elder Mistpaw.
accept 95107
goto 2482 21.80 79.00

step
note Take Mystic Mix from Elder Pinespeaker.
accept 95108
goto 2482 21.80 79.40

step
note Take Burrow Beetles from Dala Fairmaw.
accept 93834
goto 2482 21.10 78.50

step
note Squash burrow beetles around Dala.
collect 93834
goto 2482 20.30 78.40

step
note Bring the beetle bits to Dala.
turnin 93834
goto 2482 21.10 78.50

step
note Take Herbs of the Hollow from Fennar Mossmane.
accept 93828
goto 2482 20.16 77.99

step
note Collect ten Dried Hanging Herbs around the burrow.
tip The furbolgs hang them from the roots all through the den.
quest 93828
goto 2482 20.16 77.99

step
note Return the herbs to Fennar.
turnin 93828
goto 2482 20.16 77.99

step
note Take Windswept Wards from Thobon Sapclaw.
after 91697
accept 93827
goto 2482 20.52 78.81

step
note Gather moonveil moss in the woods to the east.
collect 93825
goto 2482 30.80 79.00

step
note Hunt Hyjal owls whose bodies are still whole.
collect 93833
goto 2482 33.30 77.80

step
note Defeat Deadwood totemics and fel-tenders in the valley.
kill 93826
goto 2482 35.50 71.40

step
only Alliance
note Take owl feathers from the owls and the nests south of them.
collect 95027
goto 2482 33.30 77.80
also 2482 32.90 81.10

step
only Horde
note Take owl feathers from the owls and the nests south of them.
collect 92609
goto 2482 33.30 77.80
also 2482 32.90 81.10

step
note Kill Wormwing harpies for sixteen Enchanted Harpy Amulets.
collect 93827
goto 2482 46.80 57.00
also 2482 51.80 58.60

step
note Take Barkskin Breakout from the Barkskin Matriarch in her cage in Deadwood Den.
accept 91698
goto 2482 31.50 58.60

step
note Kill two death mystics and break two cauldrons in the den.
kill 95108
goto 2482 28.00 59.10

step
note Defeat Chieftain Deeproar and keep his staff.
kill 95107
goto 2482 26.10 59.80

step
note Destroy six Eternal Sentries in the ruins northwest of the den.
kill 93832
goto 2482 23.90 53.80

step
note Kill Deadwood Wardens until one drops the key.
collect 91698
goto 2482 27.90 59.00

step
note Open the matriarch's cage.
turnin 91698
goto 2482 31.50 58.60

step
note Take Open Season from the matriarch. It starts an escort.
accept 91696
after 91698
goto 2482 31.50 58.60

step
note Walk the matriarch out of the den and keep her alive.
quest 91696
goto 2482 31.50 58.60

step
note Report to Brerufa.
turnin 91696
goto 2482 20.60 71.70

step
note Bring the moss to Suma.
turnin 93825
goto 2482 20.80 79.80

step
note Bring the owl bodies to Elder Pinespeaker.
turnin 93833
goto 2482 21.80 79.40

step
note Report the valley fight to Elder Pinespeaker.
turnin 93826
goto 2482 21.80 79.40

step
note Give Elder Pinespeaker the chieftain's staff.
turnin 95107
goto 2482 21.80 79.40

step
note Tell Elder Mistpaw the cauldrons are broken.
turnin 95108
goto 2482 21.80 79.00

step
note Tell Elder Mistpaw the sentries are broken.
turnin 93832
goto 2482 21.77 78.98

step
note Bring the amulets to Thobon.
turnin 93827
goto 2482 20.52 78.81

step
only Alliance
note Bring the feathers to Hnaz.
turnin 95027
goto 2482 15.60 50.00

step
only Horde
note Bring the feathers to Zet'gan.
tip Zet'gan's next hunt, Head Scratcher, is an elite beast back in the south. This route leaves it out.
turnin 92609
goto 2482 13.80 54.80

step
only Alliance
note Take To the Summit of Eternity from Sefira.
accept 91688
after 92449 92591
goto 2482 15.70 54.70

step
only Horde
note Take To the Summit of Eternity from Zet'gan.
accept 95248
after 92592 94782 95026
goto 2482 13.80 54.80

step
note Head east into the Cradle of Tranquility. Take Sacred Refreshment from Galvinquam Leafsyre.
accept 96979
goto 2482 32.90 54.40

step
note Take Kits and Cats from Shalla'kal.
accept 93615
goto 2482 31.30 50.30

step
note Find her three cubs. Whisperfur is south, Solstice east, and Brie northeast on the way to Dae'gun.
quest 93615
goto 2482 26.50 61.70 Whisperfur
also 2482 38.50 47.30 Solstice
also 2482 41.10 36.00 Brie

step
note Fill the gourd at the waterfall.
quest 96979
goto 2482 41.46 44.99

step
note Touch the Crow Effigy on the bridge over the Cradle.
tip The arrow marks the bridge. Look along it for the effigy.
quest 96931
goto 2482 42.10 52.10

step
note Meet Jereman beside the water.
turnin 96931
goto 2482 41.10 45.20

step
note Take The Balance of Life and Death from Jereman.
accept 96939
after 96931
goto 2482 41.10 45.20

step
note Take A Clever Creature from Jereman.
accept 96964
after 96931
goto 2482 41.10 45.20

step
note Take Violent Venison from Jereman.
accept 96978
after 96931
goto 2482 41.10 45.20

step
note Meet Kala'th, the stag god.
turnin 96978
goto 2482 28.70 43.00

step
note Take Prey and Predator from Kala'th.
accept 93617
after 96978
goto 2482 28.70 43.00

step
note Drive off the predatory stags to the east.
kill 93617
goto 2482 33.10 44.80

step
only Horde
note Search the old wardrobe in the burned Alliance camp.
turnin 97000
goto 2482 33.29 40.96

step
only Horde
note Take Sawyer's Legacy from the wardrobe.
after 97000
accept 97001
goto 2482 33.29 40.96

step
note Return to Kala'th.
turnin 93617
goto 2482 28.70 43.00

step
note Meet Marrosis, the vulture god.
turnin 96939
goto 2482 27.10 50.00

step
note Take Stolen Life from Marrosis. Ketharas gets the drop later.
accept 92317
after 96939
goto 2482 27.10 50.00

step
note Take Bone Sweet Bone from Marrosis.
accept 96957
after 96939
goto 2482 27.10 50.00

step
note Gather bones from the piles in the ruins.
collect 96957
goto 2482 24.40 52.30

step
note Kill Scourge in the same ruins until the drop appears.
collect 92317
goto 2482 23.90 53.00

step
note Bring the bones to Marrosis.
turnin 96957
goto 2482 27.10 50.00

step
note Return the full gourd to Galvinquam.
turnin 96979
goto 2482 32.90 54.40

step
note Take Trail Assist from Galvinquam Leafsyre.
opens 56
accept 96991
after 96979
goto 2482 32.90 54.40

step
note Tell Shalla'kal her cubs are safe.
turnin 93615
goto 2482 31.30 50.30

step
only Alliance
note Climb north to Dae'gun. Take Area Denial Skunks from Johun Dillas.
accept 92015
goto 2482 43.90 37.80

step
only Alliance
note Scare the skunks away without killing them.
quest 92015
goto 2482 41.70 36.30

step
only Alliance
note Return to Johun.
turnin 92015
goto 2482 43.90 37.80

step
only Alliance
note Take Fox Hole from Johun.
accept 92014
after 92015
goto 2482 43.90 37.80

step
only Alliance
note Hunt Rustleaf foxes north of his camp.
collect 92014
goto 2482 43.60 34.00

step
only Alliance
note Return the tails to Johun.
turnin 92014
goto 2482 43.90 37.80

step
only Alliance
note Take Resupply from Johun.
accept 96992
after 92014
goto 2482 43.90 37.80

step
only Alliance
note Search the burned houses in the Cradle for nails and brackets.
collect 96992
goto 2482 31.50 44.70

step
only Alliance
note Bring the supplies to Johun.
turnin 96992
goto 2482 43.90 37.80

step
only Alliance
note Take Avalanche of Corruption from Johun.
accept 92593
after 96992
goto 2482 43.90 37.80

step
note Take Siphoned Ephemeral Essence from Elaena Moonwhisper.
accept 92960
goto 2482 43.80 32.20

step
note Take Stemming the Demon Tide from Witherbeard.
accept 95793
goto 2482 43.70 31.90

step
note Take Blademaster's Bonfires from Yashiro. It opens at level 56.
opens 56
accept 96959
goto 2482 49.30 32.60

step
note Light the two bonfires inside Dae'gun.
tip The arrow marks the middle of the ruins, not each fire.
quest 96959
goto 2482 52.90 34.20

step
note Kill Felguard Sentinels while you look for the fires.
kill 95793
goto 2482 52.90 34.20

step
only Alliance
note Climb the ruined tower for a view of Dae'gun.
quest 92593
goto 2482 53.66 33.48

step
note Kill Defiling Hounds for their essence.
collect 92960
goto 2482 54.90 38.40

step
note Pick through the old Horde base for wire, metal, and excrement.
collect 92011
goto 2482 53.10 34.10 Frayed Wire
also 2482 49.20 35.40 Scrap Metal
also 2482 57.50 37.90 Scrap Metal
also 2482 59.80 44.00 Calcified Excrement

step
only Horde
note Take a Horde flag and three scraps of heraldry from the same base.
tip The Felguard Sentinels there carry the scraps.
collect 91794
goto 2482 53.06 33.82

step
note Meet Renalard, the fox god, south of the ruins.
turnin 96964
goto 2482 60.00 49.40

step
note Take Ashes of the Legion Ascent from Renalard.
accept 92335
after 96964
goto 2482 60.00 49.40

step
note Take To Outfox a Demon from Renalard.
accept 96971
after 96964
goto 2482 60.00 49.40

step
note Take abandoned supplies from the ruins.
collect 96971
goto 2482 53.10 33.90

step
note Take a pinch of ash from Azgalor's remains. Keep it for Ketharas.
collect 92335
goto 2482 49.30 34.40

step
note Tell Yashiro the fires burn.
turnin 96959
goto 2482 49.30 32.60

step
note Take Yashiro's Windwalk. He leads you through elite demons.
group
opens 56
accept 96983
after 96959
goto 2482 49.30 32.60

step
note Bring the essence to Elaena.
turnin 92960
goto 2482 43.80 32.20

step
note Report to Witherbeard.
turnin 95793
goto 2482 43.70 31.90

step
only Alliance
note Tell Johun what you saw.
tip His next job, Gathering Storm, sends you to the summit gate and back. This route leaves it out.
turnin 92593
goto 2482 43.90 37.80

step
only Alliance
note Take Gathering Storm from Johun.
after 92593
accept 96494
goto 2482 43.91 37.81

step
note Take Drawing Down the Malevolent from Elaena. Both demons are elite.
group
accept 96003
after 92960
goto 2482 43.80 32.20

step
note Use the eye on Mazzogore and Bethra'zel, then finish them.
kill 96003
goto 2482 49.40 39.00 Mazzogore
also 2482 58.10 32.40 Bethra'zel

step
note Fight through to Doomguard Xarkul with Yashiro.
kill 96983
goto 2482 60.40 32.30

step
note Speak with Yashiro after the fight.
turnin 96983
goto 2482 49.30 32.60

step
note Return the eye to Elaena.
turnin 96003
goto 2482 43.80 32.20

step
note Take As the Crow Flies from Elaena.
accept 96025
after 96003
goto 2482 43.80 32.20

step
note Meet Maerion Thaelemaches, a blind demon hunter above Dae'gun. Take Maerion's Misery.
opens 56
accept 97009
goto 2482 63.30 25.80

step
note Kill Defiling Hounds for their spikes.
collect 97009
goto 2482 54.90 38.40

step
note Bring the spikes to Maerion.
turnin 97009
goto 2482 63.30 25.80

step
note Take Blind Vengeance from Maerion.
opens 56
accept 97010
after 97009
goto 2482 63.30 25.80

step
note Climb the Horde mage tower and throw the runeshard.
quest 97010
goto 2482 53.32 33.44

step
note Return to Maerion.
turnin 97010
goto 2482 63.30 25.80

step
note Follow the road east to the Summit of Eternity and learn Fayran Elthas's flight path.
tip Sebelia keeps the inn at the druid camp. Toron Rockhoof and Aisarra repair.
goto 2482 68.60 44.10

step
only Alliance
note Bring word of Elderwild to Thisalee Crow.
turnin 91688
goto 2482 69.00 50.00

step
only Horde
note Bring word of Elderwild to Thisalee Crow.
turnin 95248
goto 2482 69.00 50.00

step
note Tell Thisalee that Elaena sent you.
turnin 96025
goto 2482 69.00 50.00

step
note Take Cult Closure from Thisalee.
opens 56
accept 93584
goto 2482 69.00 50.00

step
note Give Tiala Whitemane the book from Un'Goro.
turnin 92020
goto 2482 68.80 50.60

step
note Take A Thorn in the Paw from Tiala.
opens 57
accept 93407
goto 2482 68.80 50.60

step
note Take Twisted Tools from Toron Rockhoof.
opens 56
accept 92533
goto 2482 68.90 47.30

step
note Give Marn Euhorn the belongings.
turnin 96991
goto 2482 68.30 46.70

step
note Take Cleansing Winds from Marn.
opens 56
accept 92017
goto 2482 68.30 46.70

step
note Pick thorn seeds from the bushes on the way to the tree.
collect 93407
goto 2482 74.00 40.00

step
note Hunt squallclimbers in the east and chimaeras in the north.
collect 92017
goto 2482 76.70 44.00 Grand Hippogryph Feather
also 2482 74.40 33.00 Oily Chimaera Hair

step
note Kill Blackthorne cultists and adepts north of the tree.
kill 93584
goto 2482 72.90 30.80

step
note Keep killing until you hold their kris and their staff.
collect 92533
goto 2482 72.90 30.80 Kris
also 2482 72.70 29.70 Staff

step
only Alliance
note Look for the Blackthorne reinforcements at the entrance to the summit, east of the tree.
quest 96494
goto 2482 84.00 33.55

step
note Report to Thisalee.
turnin 93584
goto 2482 69.00 50.00

step
note Take Memory Mist from Thisalee.
accept 96303
after 93584
goto 2482 69.00 50.00

step
note Bring the thorn seeds to Tiala.
turnin 93407
goto 2482 68.80 50.60

step
note Take Summit Sentries from Tiala.
accept 93127
after 93407
goto 2482 68.80 50.60

step
note Take A Thorny Solution from Tiala.
opens 57
accept 93547
after 93407
goto 2482 68.80 50.60

step
note Plant thorns by the inn, the storage tower, and the trees in camp.
quest 93547
goto 2482 69.20 49.10

step
note Tell Tiala the thorns are in the ground.
turnin 93547
goto 2482 68.80 50.60

step
note Show Toron the tools.
turnin 92533
goto 2482 68.90 47.30

step
note Bring the feathers and hair to Marn.
turnin 92017
goto 2482 68.30 46.70

step
note Take Rootwork from Marn.
opens 56
accept 92016
after 92017
goto 2482 68.30 46.70

step
note Take Arch Absolution from Marn.
opens 56
accept 96302
after 92017
goto 2482 68.30 46.70

step
note Burn the incense at Archimonde's remains.
quest 96302
goto 2482 70.63 40.39

step
note Swim into the Well of Eternity and look at the roots.
quest 92016
goto 2482 74.13 36.27

step
note Wave the enchanted branch around the tree until five wisps are free.
tip The arrow marks the tree. The wisps are spread around it.
quest 96303
goto 2482 74.13 36.27

step
note Wake the three sentinel stones north, west, and south of the cultists.
tip The arrow marks the cultist camp, not each stone.
quest 93127
goto 2482 72.90 30.80

step
note Tell Tiala the stones are awake.
turnin 93127
goto 2482 68.80 50.60

step
note Take Blackthorne Blackout from Rhylin Stonethorn.
group
after 92533 93127
accept 93422
goto 2482 70.70 51.30

step
note Return to Thisalee.
turnin 96303
goto 2482 69.00 50.00

step
note Describe the roots to Marn.
turnin 92016
goto 2482 68.30 46.70

step
note Tell Marn the remains are warded.
turnin 96302
goto 2482 68.30 46.70

step
note Fly from the summit down to Bluebell.
fly 2482 55.00 82.80
goto 2482 68.60 44.10

step
note Give Ketharas the drop of stolen life.
turnin 92317
goto 2482 73.30 81.90

step
note Give Ketharas the ashes.
turnin 92335
goto 2482 73.30 81.90

step
note Give Ketharas the jewel.
turnin 92500
goto 2482 73.30 81.90

step
note Take The Staff of the Mountain from Ketharas.
accept 90647
after 92317 92335 92500
goto 2482 73.30 81.90

step
note Bring the rubble to Kaylaena.
turnin 92011
goto 2482 60.10 61.20

step
note Take Siegecraft from Kaylaena.
accept 92328
after 92011
goto 2482 60.10 61.20

step
note Turn both gears and connect both batteries on her glaive thrower.
quest 92328
goto 2482 60.10 61.20

step
note Tell Kaylaena it is ready.
turnin 92328
goto 2482 60.10 61.20

step
note Take Drum Up Trouble from Kaylaena. The chimaera is elite.
group
accept 92329
after 92328
goto 2482 60.10 61.20

step
note Make noise on the ridge south of the workshop and fight Ghansurok beside the thrower.
kill 92329
goto 2482 59.20 64.10

step
note Report to Kaylaena.
turnin 92329
goto 2482 60.10 61.20

step
note Bring the supplies to Renalard.
turnin 96971
goto 2482 60.00 49.40

step
only Alliance
note Tell Johun where the reinforcements gather.
turnin 96494
goto 2482 43.91 37.81

step
only Alliance
note Take A Shaw Deal from Johun.
after 96494
accept 96529
goto 2482 43.91 37.81

step
only Horde
note Fly from Bluebell back to the summit.
fly 2482 68.60 44.10
goto 2482 55.00 82.80

step
note Take Bait the Beast from Fayran Elthas.
group
opens 56
accept 93444
after 92329 92533 93407
goto 2482 68.60 44.10

step
note Bring the staff to Tiala.
turnin 90647
goto 2482 68.80 50.60

step
note Take Paying Back the Pact from Tiala.
accept 92169
after 90647
goto 2482 68.80 50.60

step
note Use the staff on ten Blackthorne members, then kill each one.
kill 92169
goto 2482 72.90 30.80

step
note Stop the elite courier and take her message.
collect 93422
goto 2482 77.60 32.20

step
note Kill a Nightsaber Guardian, then bait Ghansurok on the northern ridge.
kill 93444
goto 2482 74.60 32.60 Guardian
also 2482 68.50 22.90 Ghansurok

step
note Return the heart to Fayran.
turnin 93444
goto 2482 68.60 44.10

step
note Give Rhylin the courier's message.
turnin 93422
goto 2482 70.70 51.30

step
note Take Power Wash from Marn.
accept 96301
after 93444
goto 2482 68.30 46.70

step
note Report to Tiala.
turnin 92169
goto 2482 68.80 50.60

step
note Take Ve'han's Fall from Tiala. He is elite.
group
accept 92833
after 92169
goto 2482 68.80 50.60

step
note Wash the heart in the Well of Eternity.
quest 96301
goto 2482 74.18 39.03

step
note Strip Ve'han Talongrasp with the staff, then defeat him.
kill 92833
goto 2482 73.70 33.70

step
note Take Challenger of the Gods from the bookshelf.
optional
opens 57
accept 93521
after 92169
goto 2482 76.90 35.40

step
note Tell Marn what the water did.
turnin 96301
goto 2482 68.30 46.70

step
note Tell Tiala that Ve'han fell.
turnin 92833
goto 2482 68.80 50.60

step
note Give Tiala the research notes.
turnin 93521
goto 2482 68.80 50.60

step
note Take Work Well Done from Tiala.
accept 93848
after 92833
goto 2482 68.80 50.60

step
note Take Mending Communications from Sebelia.
opens 56
accept 93197
goto 2482 70.90 51.50

step
note Fly from the summit to Bluebell.
fly 2482 55.00 82.80
goto 2482 68.60 44.10

step
note Tell Ketharas how it ended.
turnin 93848
goto 2482 73.30 81.90

step
only Alliance
note Fly from Bluebell to Everlook.
fly 1452 62.30 36.60
goto 2482 55.00 82.80

step
only Horde
note Fly from Bluebell to Everlook.
fly 1452 60.50 36.30
goto 2482 55.00 82.80

step
note Hand the parcels to Innkeeper Vizzie.
turnin 93197
goto 1452 61.40 38.80

step
note Take Unfrozen Deliveries from Innkeeper Vizzie.
after 93197
opens 56
accept 93406
goto 1452 61.36 38.83

step
note Kill Ice Thistle Yetis east of Everlook for four pieces of missing mail.
collect 93406
goto 1452 67.50 41.80

step
note Return the mail to Innkeeper Vizzie.
turnin 93406
goto 1452 61.36 38.83

step
only Alliance
note Take The New Frontier from Courier Hammerfall in Ironforge.
tip Fly to Auberdine, take the boat to Menethil Harbor, and fly on to Ironforge.
unless 1015 1047
accept 1019
goto 1455 55.92 81.39

step
only Alliance
note Take Taking Back Silithus from Cenarion Emissary Jademoon in Ironforge.
accept 8275
unless 8280
goto 1455 58.50 47.30

step
only Alliance
note Bring Johun's report to Mathias Shaw in Stormwind.
turnin 96529
goto 1453 78.31 70.74

step
only Alliance
note Take Unsealing Blackthorne Pact from Mathias Shaw.
after 96529
accept 96676
goto 1453 78.31 70.74

step
only Alliance
note Bring the ring to Michelle Belle at the Lion's Pride Inn in Goldshire.
turnin 96077
goto 1429 43.39 65.55

step
only Horde
note Take Taking Back Silithus from Cenarion Emissary Blackhoof in Orgrimmar.
accept 8276
unless 8280
goto 1454 47.60 65.80

step
only Horde
note Take The New Frontier from Warcaller Gorlach in Orgrimmar.
unless 1000 1004
accept 1018
goto 1454 37.68 75.16

step
only Horde
note Bring the ledger to Abigail Sawyer in Undercity's War Quarter.
tip Take the zeppelin from Orgrimmar to Undercity.
turnin 97001
goto 1458 54.70 38.76

step
only Horde
note Take Notarized Claim from Abigail Sawyer.
after 97001
accept 97006
goto 1458 54.70 38.76

step
only Horde
note Show the ledger to Royal Overseer Bauhaus in the Trade Quarter.
turnin 97006
goto 1458 69.79 43.16

step
only Horde
note Take Wood Remains from Royal Overseer Bauhaus.
after 97006
accept 97007
goto 1458 69.79 43.16

step
only Horde
note Return the notarized ledger to Abigail Sawyer.
turnin 97007
goto 1458 54.70 38.76

step
only Human Dwarf Gnome Alliance Skyborne
note Find the weathered anchor in Lake Everstill in the Redridge Mountains.
quest 93510
goto 1433 30.44 56.98

step
only Human Dwarf Gnome Alliance Skyborne
note Finish Wake Memories at the anchor.
turnin 93510
goto 1433 30.44 56.98

step
only Undead
note Find the weathered anchor in Lake Everstill in the Redridge Mountains.
tip Fly to Flame Crest and ride south. Lakeshire's guards are hostile, so stay away from the town.
quest 93510
goto 1433 30.44 56.98

step
only Undead
note Finish Wake Memories at the anchor.
turnin 93510
goto 1433 30.44 56.98

step
only Human Dwarf Gnome Alliance Skyborne
note Take Praise from the veteran's ghost at the anchor.
after 93510
accept 93551
goto 1433 30.46 56.97

step
only Undead
note Take Praise from the veteran's ghost at the anchor.
after 93510
accept 93551
goto 1433 30.46 56.97

step
note Mount Hyjal is done. The Eastern Plaguelands are next.
tip Fly toward Light's Hope Chapel. The writs and rare crafting orders on Hyjal are extra work, and this route leaves them out.
confirm
]],
})
