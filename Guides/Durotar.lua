-- Original Orc and Troll Durotar guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1411 Durotar, 1454 Orgrimmar, 1413 The Barrens.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "durotar-orc",
	title = "Durotar (Orc and Troll)",
	minLevel = 5,
	maxLevel = 12,
	only = "Orc Troll",
	next = "silverpine-horde",
	text = [[
# Original Trailstone route for an Orc or Troll leaving the Valley of Trials.
guide Durotar (Orc and Troll)
level 5 12
only Orc Troll
next silverpine-horde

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
note Accept A Solvent Spirit from Master Vornal.
accept 818
goto 1411 55.80 74.40

step
only Orc Troll
note Take Forgotten Loa Idols from Master Vornal.
accept 97225
goto 1411 55.94 74.39

step
only Orc Troll
note Take Bloodtalon Matriarch from Xar'Ti.
accept 97223
goto 1411 55.28 75.49

step
only Orc Troll
note Accept Thwarting Kolkar Aggression from Lar Prowltusk west of Sen'jin.
accept 786
goto 1411 54.20 73.20

step
only Orc Troll
note Collect Intact Makrura Eyes and Crawler Mucus along the coast.
collect 818
goto 1411 60.40 82.10

step
only Orc Troll
note Pick up 8 Forgotten Loa Idols on the Echo Isles.
collect 97225
goto 1411 65.60 84.70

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
note Kill the Bloodtalon Matriarch on the northern isle and take her eggs.
collect 97223
goto 1411 68.80 71.80

step
only Orc Troll
note Enter Kolkar Crag and destroy the three attack plans.
tip Check every plan objective before leaving the crag.
collect 786
confirm
goto 1411 49.20 81.20

step
only Orc Troll
note Take Lost in the Shadows from Pal'juh in Kolkar Crag.
tip The walk starts at once. Rest first.
accept 99123
goto 1411 46.30 78.64

step
only Orc Troll
note Lead Pal'juh out of Kolkar Crag.
tip Stay close to Pal'juh.
quest 99123
goto 1411 51.41 79.29

step
only Orc Troll
note Tell Master Vornal that Pal'juh is safe.
turnin 99123
goto 1411 55.94 74.39

step
only Orc Troll
note Bring the eggs to Xar'Ti.
turnin 97223
goto 1411 55.28 75.49

step
only Orc Troll
note Hand the idols to Master Gadrin.
turnin 97225
goto 1411 55.95 74.72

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
note Accept Vanquish the Betrayers from Gar'Thok.
accept 784
goto 1411 51.95 43.50

step
only Orc Troll
note Take For Honor from Turroc in Razor Hill.
accept 96822
goto 1411 53.95 42.59

step
only Orc Troll
note Accept Carry Your Weight from Furl Scornbrow in the watchtower.
accept 791
goto 1411 49.80 40.40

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
note Pick up the Raider's Bow, Battleaxe, and Shield outside Tiragarde Keep.
collect 96822
goto 1411 59.39 56.41 Raider's Bow
also 1411 57.37 56.43 Raider's Battleaxe
also 1411 56.54 53.00 Raider's Shield
each

step
only Orc Troll
note Accept From The Wreckage from Gar'Thok after the keep assault.
turnin 784
goto 1411 51.95 43.50

step
only Orc Troll
note Return the raider's weapons to Turroc.
turnin 96822
goto 1411 53.95 42.59

step
only Orc Troll
note Turn Carry Your Weight in to Furl Scornbrow.
turnin 791
goto 1411 49.80 40.40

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
note Use the Dull Storm Orb in your bags to start A Simmering Storm.
drop 277661
opens 7
accept 97281

step
only Orc Troll
note Return to Rezlak after the harpy hunt.
turnin 835
goto 1411 46.40 23.00

step
only Orc Troll
note Show the storm orb to Rezlak.
turnin 97281
goto 1411 46.37 22.94

step
only Orc Troll
note Take Stormy Potential from Rezlak.
after 97281
opens 6
accept 97282
goto 1411 46.37 22.94

step
only Orc Troll
note Accept Lost But Not Forgotten from Misha Tor'kren.
opens 8
accept 816
goto 1411 43.00 30.20

step
only Orc Troll
note Kill Thunder Lizards and Lightning Hides for 5 charged organs.
collect 97282
goto 1411 39.20 26.60

step
only Orc Troll
note Search Southfury crocolisks for Kron's Amulet.
collect 816
goto 1411 35.70 25.30
also 1411 34.14 46.04
also 1411 34.83 54.32

step
only Orc Troll
note Return the amulet to Misha.
turnin 816
goto 1411 43.00 30.20

step
only Orc Troll
note Bring the charged organs to Rezlak.
turnin 97282
goto 1411 46.37 22.94

step
only Orc Troll
note Speak with Takrin Pathseeker in Razor Hill.
opens 10
accept 840
goto 1411 50.80 43.60

step
only Orc Troll
note Durotar is done for now.
tip Silverpine Forest is next. Take the zeppelin from the tower outside Orgrimmar to Undercity, then the road southwest to the Sepulcher. Keep Conscript of the Horde: it is handed in on the way to the Barrens later.
confirm
]],
})
