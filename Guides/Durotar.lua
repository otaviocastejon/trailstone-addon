-- Original Orc and Troll Durotar guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1411 Durotar, 1454 Orgrimmar, 1413 The Barrens.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "durotar-orc",
	title = "Durotar (Orc and Troll)",
	minLevel = 5,
	maxLevel = 12,
	only = "Orc Troll",
	next = "barrens-horde",
	text = [[
# Original Trailstone route for an Orc or Troll leaving the Valley of Trials.
guide Durotar (Orc and Troll)
level 5 12
only Orc Troll
next barrens-horde

step
only Orc Troll
note If Ukor's Burden is still waiting, pick it up before leaving the Valley road.
accept 2161
goto 1411 52.00 68.20

step
only Orc Troll
note Speak with Master Gadrin in Sen'jin Village.
accept 823
goto 1411 55.95 74.72

step
only Orc Troll
note Accept Minshina's Skull from Master Gadrin.
accept 808
goto 1411 55.95 74.72

step
only Orc Troll
note Accept Zalazane from Master Gadrin.
accept 826
goto 1411 55.95 74.72

step
only Orc Troll
note Accept Practical Prey from Vel'rin Fang.
accept 817
goto 1411 55.80 74.00

step
only Orc Troll
note Accept Legging It from Vel'rin Fang.
accept 96821
goto 1411 55.80 74.00

step
only Orc Troll
note Accept A Solvent Spirit from Master Vornal.
accept 818
goto 1411 55.80 74.40

step
only Orc Troll
note Accept Thwarting Kolkar Aggression from Lar Prowltusk west of Sen'jin.
accept 786
goto 1411 54.20 73.20

step
only Orc Troll
note Cross to the Echo Isles and gather tiger furs, makrura eyes, and crawler mucus.
collect 817
goto 1411 67.20 86.40

step
only Orc Troll
note Collect Intact Makrura Eyes and Crawler Mucus along the coast.
collect 818
goto 1411 60.40 82.10

step
only Orc Troll
note Take Minshina's Skull from the circle on the largest Echo Isle.
collect 808
goto 1411 67.40 87.80

step
only Orc Troll
note Kill Hexed Trolls, Voodoo Trolls, and Zalazane on the Echo Isles.
kill 826
goto 1411 67.40 87.10

step
only Orc Troll
note Hunt Ridgeshade creepers and lurkers near Sen'jin.
kill 96821
goto 1411 52.23 67.00

step
only Orc Troll
note Enter Kolkar Crag and destroy the three attack plans.
tip Check every plan objective before leaving the crag.
collect 786
confirm
goto 1411 49.20 81.20

step
only Orc Troll
note Return the tiger furs to Vel'rin Fang.
turnin 817
goto 1411 55.80 74.00

step
only Orc Troll
note Return the solvent reagents to Master Vornal.
turnin 818
goto 1411 55.80 74.40

step
only Orc Troll
note Return Minshina's Skull to Master Gadrin.
turnin 808
goto 1411 55.95 74.72

step
only Orc Troll
note Return Zalazane's head to Master Gadrin.
turnin 826
goto 1411 55.95 74.72

step
only Orc Troll
note Return to Lar Prowltusk after the Kolkar plans are destroyed.
turnin 786
goto 1411 54.20 73.20

step
only Orc Troll
note Deliver Ukor's Burden to Innkeeper Grosk in Razor Hill.
turnin 2161
goto 1411 51.51 41.64

step
only Orc Troll
note Report to Orgnil Soulscar in Razor Hill.
turnin 823
goto 1411 52.20 43.20

step
only Orc Troll
note Report the Ridgeshade hunt to Gar'Thok.
turnin 96821
goto 1411 51.95 43.50

step
only Orc Troll
note Accept Vanquish the Betrayers from Gar'Thok.
accept 784
goto 1411 51.95 43.50

step
only Orc Troll
note Accept Carry Your Weight from Furl Scornbrow in the watchtower.
accept 791
goto 1411 49.80 40.40

step
only Orc Troll
note Accept Break a Few Eggs from Cook Torka.
opens 6
accept 815
goto 1411 51.10 42.40

step
only Orc Troll
note Accept This Fruit Could Bite Back from Cook Torka.
accept 96825
goto 1411 51.20 42.40

step
only Orc Troll
note Accept Dark Storms from Orgnil Soulscar.
after 823
accept 806
goto 1411 52.20 43.20

step
only Orc Troll
note Accept Encroachment from Gar'Thok.
opens 6
accept 837
goto 1411 51.95 43.50

step
only Orc Troll
note Clear Kul Tiras sailors and marines at Tiragarde Keep, then kill Lieutenant Benedict.
kill 784
goto 1411 59.70 58.20

step
only Orc Troll
note Gather Canvas Scraps from the keep and nearby camps.
collect 791
goto 1411 58.40 56.80

step
only Orc Troll
note Accept From The Wreckage from Gar'Thok after the keep assault.
turnin 784
goto 1411 51.95 43.50

step
only Orc Troll
note Accept the wreckage recovery.
after 784
accept 825
goto 1411 51.95 43.50

step
only Orc Troll
note Swim through the wreckage east of Tiragarde and recover Gnomish Tools.
collect 825
goto 1411 62.40 56.10

step
only Orc Troll
note Return the tools and canvas scraps in Razor Hill.
turnin 825
goto 1411 51.95 43.50

step
only Orc Troll
note Turn Carry Your Weight in to Furl Scornbrow.
turnin 791
goto 1411 49.80 40.40

step
only Orc Troll
note Collect Taillasher Eggs on the Echo Isles if you still need them.
collect 815
goto 1411 68.10 83.50
also 1411 68.38 71.88

step
only Orc Troll
note Gather Prickly Pear Fruit around Durotar.
collect 96825
goto 1411 52.80 48.60

step
only Orc Troll
note Return Cook Torka's eggs and fruit.
turnin 815
goto 1411 51.10 42.40

step
only Orc Troll
note Hand the prickly pears to Cook Torka.
turnin 96825
goto 1411 51.20 42.40

step
only Orc Troll
note Hunt Razormane quilboar west of Razor Hill.
kill 837
goto 1411 44.20 39.80 Razormane Battleguard, Razormane Dustrunner
also 1411 47.40 49.40 Razormane Scout, Razormane Quilboar

step
only Orc Troll
note Return Encroachment to Gar'Thok.
turnin 837
goto 1411 51.95 43.50

step
only Orc Troll
note Find Fizzle Darkstorm in Thunder Ridge and take his claw.
collect 806
goto 1411 42.10 26.10

step
only Orc Troll
note Return Fizzle's Claw to Orgnil.
turnin 806
goto 1411 52.20 43.20

step
only Orc Troll
note Accept Margoz from Orgnil.
after 806
accept 828
goto 1411 52.20 43.20

step
only Orc Troll
note Speak with Margoz at his camp northeast of Orgrimmar.
turnin 828
goto 1411 56.40 20.00

step
only Orc Troll
note Accept Skull Rock from Margoz.
after 828
accept 827
goto 1411 56.40 20.00

step
only Orc Troll
note Collect Searing Collars from the cultists in Skull Rock.
collect 827
goto 1411 54.90 9.60

step
only Orc Troll
note Return the collars to Margoz.
turnin 827
goto 1411 56.40 20.00

step
only Orc Troll
note Accept Neeru Fireblade from Margoz.
after 827
accept 829
goto 1411 56.40 20.00

step
only Orc Troll
note Speak with Neeru Fireblade in the Cleft of Shadow.
turnin 829
goto 1454 49.60 50.40

step
only Orc Troll
note Accept Winds in the Desert from Rezlak near Orgrimmar.
opens 7
accept 834
goto 1411 46.40 23.00

step
only Orc Troll
note Recover supply sacks in Razorwind Canyon.
collect 834
goto 1411 49.60 22.40
also 1411 48.14 32.03

step
only Orc Troll
note Return the supplies to Rezlak.
turnin 834
goto 1411 46.40 23.00

step
only Orc Troll
note Accept Securing the Lines from Rezlak.
opens 7
after 834
accept 835
goto 1411 46.40 23.00

step
only Orc Troll
note Kill Dustwind harpies in Drygulch Ravine.
kill 835
goto 1411 53.40 24.80

step
only Orc Troll
note Return to Rezlak after the harpy hunt.
turnin 835
goto 1411 46.40 23.00

step
only Orc Troll
note Accept Lost But Not Forgotten from Misha Tor'kren.
opens 8
accept 816
goto 1411 43.00 30.20

step
only Orc Troll
note Search Southfury crocolisks for Kron's Amulet.
collect 816
goto 1411 38.40 28.60
also 1411 34.14 46.04
also 1411 34.83 54.32

step
only Orc Troll
note Return the amulet to Misha.
turnin 816
goto 1411 43.00 30.20

step
only Orc Troll
note Speak with Takrin Pathseeker in Razor Hill.
opens 10
accept 840
goto 1411 50.80 43.60

step
only Orc Troll
note Take the west road into the Barrens and deliver the letter to Kargal Battlescar.
turnin 840
goto 1413 62.20 19.40

step
only Orc Troll
note Accept Crossroads Conscription from Kargal.
opens 10
after 840
accept 842
goto 1413 62.20 19.40

step
only Orc Troll
note Follow the road south to the Crossroads and report to Sergra Darkthorn.
turnin 842
goto 1413 52.20 31.00

step
only Orc Troll
note Durotar is done for now.
tip The Barrens are next. Take the road west from Razor Hill past Far Watch Post to the Crossroads.
confirm
]],
})
