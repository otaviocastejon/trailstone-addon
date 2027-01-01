-- Original Orc and Troll starter guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Map 1411 is Durotar.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "valley-of-trials-orc",
	title = "Valley of Trials (Orc and Troll)",
	minLevel = 1,
	maxLevel = 6,
	only = "Orc Troll",
	next = "durotar-orc",
	text = [[
# Original Trailstone route for a new Orc or Troll in the Valley of Trials.
guide Valley of Trials (Orc and Troll)
level 1 6
only Orc Troll
next durotar-orc

step
only Orc Troll
note Speak with Kaltunk at the Valley entrance.
accept 4641
unless 788
goto 1411 43.29 68.53

step
only Orc Troll
note Enter the Den and report to Gornek.
turnin 4641
goto 1411 42.06 68.33

step
only Orc Troll
note Accept Cutting Teeth from Gornek.
accept 788
goto 1411 42.06 68.33

step
only Orc Troll
note Accept Wayward Weapons from Gornek as well.
accept 97279
goto 1411 42.06 68.33

step
only Orc Troll
note Hunt Mottled Boars north of the Den.
tip Pick up the abandoned training weapons while you hunt.
kill 788
goto 1411 43.80 65.40

step
only Orc Troll
note Gather six Abandoned Training Weapons around the Valley.
collect 97279
goto 1411 44.10 66.20

step
only Orc Troll
note Return the boar hunt to Gornek.
turnin 788
goto 1411 42.06 68.33

step
only Orc Troll
note Take the training weapons to Kzan Thornslash in the Den.
turnin 97279
goto 1411 40.50 68.00

step
only Orc Warrior
note Take Gornek's Simple Parchment to Frang.
after 788
accept 2383
goto 1411 42.06 68.33

step
only Orc Warrior
note Speak with Frang outside the Den.
turnin 2383
goto 1411 42.89 69.44

step
only Orc Hunter
note Take Gornek's Etched Parchment to Jen'shan.
after 788
accept 3087
goto 1411 42.06 68.33

step
only Orc Hunter
note Speak with Jen'shan outside the Den.
turnin 3087
goto 1411 42.84 69.20

step
only Orc Rogue
note Take Gornek's Encrypted Parchment to Rwag.
after 788
accept 3088
goto 1411 42.06 68.33

step
only Orc Rogue
note Speak with Rwag inside the Den.
turnin 3088
goto 1411 41.27 68.00

step
only Orc Shaman
note Take Gornek's Rune-Inscribed Parchment to Shikrik.
after 788
accept 3089
goto 1411 42.06 68.33

step
only Orc Shaman
note Speak with Shikrik outside the Den.
turnin 3089
goto 1411 42.39 69.00

step
only Orc Warlock
note Take Gornek's Tainted Parchment to Nartok.
after 788
accept 3090
goto 1411 42.06 68.33

step
only Orc Warlock
note Speak with Nartok inside the Den.
turnin 3090
goto 1411 40.65 68.52

step
only Troll Warrior
note Take Gornek's Simple Tablet to Frang.
after 788
accept 3065
goto 1411 42.06 68.33

step
only Troll Warrior
note Speak with Frang outside the Den.
turnin 3065
goto 1411 42.89 69.44

step
only Troll Hunter
note Take Gornek's Etched Tablet to Jen'shan.
after 788
accept 3082
goto 1411 42.06 68.33

step
only Troll Hunter
note Speak with Jen'shan outside the Den.
turnin 3082
goto 1411 42.84 69.20

step
only Troll Rogue
note Take Gornek's Encrypted Tablet to Rwag.
after 788
accept 3083
goto 1411 42.06 68.33

step
only Troll Rogue
note Speak with Rwag inside the Den.
turnin 3083
goto 1411 41.27 68.00

step
only Troll Shaman
note Take Gornek's Rune-Inscribed Tablet to Shikrik.
after 788
accept 3084
goto 1411 42.06 68.33

step
only Troll Shaman
note Speak with Shikrik outside the Den.
turnin 3084
goto 1411 42.39 69.00

step
only Troll Priest
note Take Gornek's Hallowed Tablet to Ken'jai.
after 788
accept 3085
goto 1411 42.06 68.33

step
only Troll Priest
note Speak with Ken'jai outside the Den.
turnin 3085
goto 1411 42.36 68.81

step
only Troll Mage
note Take Gornek's Glyphic Tablet to Mai'ah.
after 788
accept 3086
goto 1411 42.06 68.33

step
only Troll Mage
note Speak with Mai'ah outside the Den.
turnin 3086
goto 1411 42.53 68.97

step
only Orc Mage
note Take Gornek's Glyphic Parchment to Mai'ah.
after 788
accept 98576
goto 1411 42.06 68.33

step
only Orc Mage
note Speak with Mai'ah outside the Den.
turnin 98576
goto 1411 42.53 68.97

step
only Troll Warlock
note Take Gornek's Tainted Tablet to Nartok.
after 788
accept 98575
goto 1411 42.06 68.33

step
only Troll Warlock
note Speak with Nartok inside the Den.
turnin 98575
goto 1411 40.65 68.52

step
only Orc Troll
note Accept Sting of the Scorpid from Gornek.
after 788
accept 789
goto 1411 42.06 68.33

step
only Orc Troll
note Accept Galgar's Cactus Apple Surprise beside the Den.
after 788
accept 4402
goto 1411 42.60 67.20

step
only Orc Troll
note Collect Scorpid Worker tails northwest of the Valley.
collect 789
goto 1411 40.50 64.20

step
only Orc Troll
note Pick Cactus Apples from the Valley cacti.
collect 4402
goto 1411 43.50 63.80

step
only Orc Troll
note Return the scorpid tails to Gornek.
turnin 789
goto 1411 42.06 68.33

step
only Orc Troll
note Bring the cactus apples to Galgar.
turnin 4402
goto 1411 42.60 67.20

step
only Orc Troll
note Find the wounded hunter Hana'zua west of the Valley.
accept 790
goto 1411 40.60 62.60

step
only Orc Troll
note Kill Sarkoth on the plateau south of Hana'zua and take his claw.
collect 790
goto 1411 40.60 66.80

step
only Orc Troll
note Return Sarkoth's claw to Hana'zua.
turnin 790
goto 1411 40.60 62.60

step
only Orc Troll
note Take Hana'zua's report back to Gornek.
after 790
accept 804
goto 1411 40.60 62.60

step
only Orc Troll
note Deliver Hana'zua's report to Gornek.
turnin 804
goto 1411 42.06 68.33

step
only Orc Troll
note Speak with Foreman Thazz'ril on the east side of the Valley.
opens 3
accept 5441
goto 1411 44.60 68.60

step
only Orc Troll
note Wake the sleeping Lazy Peons with the Foreman's Blackjack.
tip Click Confirm after the peons are back at work.
collect 5441
confirm
goto 1411 46.10 68.80
also 1411 43.90 57.78

step
only Orc Troll
note Return the blackjack to Foreman Thazz'ril.
turnin 5441
goto 1411 44.60 68.60

step
only Orc Troll
note Accept Thazz'ril's Pick from the foreman.
opens 3
after 5441
accept 6394
goto 1411 44.60 68.60

step
only Orc Troll
note Recover Thazz'ril's Pick from the cave north of the Valley.
collect 6394
via 1411 45.34 56.36 Burning Blade cave
goto 1411 43.70 53.70

step
only Orc Troll
note Return the pick to Foreman Thazz'ril.
turnin 6394
goto 1411 44.60 68.60

step
only Orc Troll Warlock
note Speak with Ruzan about the Vile Familiars.
accept 1485
goto 1411 42.60 69.00

step
only Orc Troll Warlock
note Collect Vile Familiar heads near the Burning Blade cave.
collect 1485
goto 1411 44.80 56.40

step
only Orc Troll Warlock
note Return the familiar heads to Ruzan.
turnin 1485
goto 1411 42.60 69.00

step
only Orc Troll Warlock
note Take Ruzan's report to Zureetha Fargaze.
accept 1499
goto 1411 42.60 69.00

step
only Orc Troll Warlock
note Speak with Zureetha outside the Den.
turnin 1499
goto 1411 42.80 69.00

step
only Orc Troll Warrior
note Accept Vile Familiars from Zureetha Fargaze.
opens 2
accept 792
goto 1411 42.80 69.00

step
only Orc Troll Hunter
note Accept Vile Familiars from Zureetha Fargaze.
opens 2
accept 792
goto 1411 42.80 69.00

step
only Orc Troll Rogue
note Accept Vile Familiars from Zureetha Fargaze.
opens 2
accept 792
goto 1411 42.80 69.00

step
only Orc Troll Shaman
note Accept Vile Familiars from Zureetha Fargaze.
opens 2
accept 792
goto 1411 42.80 69.00

step
only Orc Troll Warrior
note Kill Vile Familiars at the Burning Blade cave northeast of the Valley.
kill 792
goto 1411 44.80 56.40

step
only Orc Troll Hunter
note Kill Vile Familiars at the Burning Blade cave northeast of the Valley.
kill 792
goto 1411 44.80 56.40

step
only Orc Troll Rogue
note Kill Vile Familiars at the Burning Blade cave northeast of the Valley.
kill 792
goto 1411 44.80 56.40

step
only Orc Troll Shaman
note Kill Vile Familiars at the Burning Blade cave northeast of the Valley.
kill 792
goto 1411 44.80 56.40

step
only Orc Troll Warrior
note Return to Zureetha after the familiar hunt.
turnin 792
goto 1411 42.80 69.00

step
only Orc Troll Hunter
note Return to Zureetha after the familiar hunt.
turnin 792
goto 1411 42.80 69.00

step
only Orc Troll Rogue
note Return to Zureetha after the familiar hunt.
turnin 792
goto 1411 42.80 69.00

step
only Orc Troll Shaman
note Return to Zureetha after the familiar hunt.
turnin 792
goto 1411 42.80 69.00

step
only Troll Priest
note Accept Vile Familiars from Zureetha Fargaze.
opens 2
accept 792
goto 1411 42.80 69.00

step
only Orc Troll Mage
note Accept Vile Familiars from Zureetha Fargaze.
opens 2
accept 792
goto 1411 42.80 69.00

step
only Troll Priest
note Kill Vile Familiars at the Burning Blade cave northeast of the Valley.
kill 792
goto 1411 44.80 56.40

step
only Orc Troll Mage
note Kill Vile Familiars at the Burning Blade cave northeast of the Valley.
kill 792
goto 1411 44.80 56.40

step
only Troll Priest
note Return to Zureetha after the familiar hunt.
turnin 792
goto 1411 42.80 69.00

step
only Orc Troll Mage
note Return to Zureetha after the familiar hunt.
turnin 792
goto 1411 42.80 69.00

step
only Orc Troll
note Accept Burning Blade Medallion from Zureetha.
accept 794
goto 1411 42.80 69.00

step
only Orc Troll Shaman
note Take Call of Earth from Canaga Earthcaller. It leads to your earth totem.
opens 4
accept 1516
goto 1411 42.40 69.17

step
only Orc Troll
note Recover the Burning Blade Medallion from deep inside the coven cave.
collect 794
via 1411 45.34 56.36 Burning Blade cave
goto 1411 42.70 52.90

step
only Orc Troll Shaman
note Kill Felstalkers in the coven cave and loot their hooves.
via 1411 45.34 56.36 Burning Blade cave
collect 1516
goto 1411 43.80 53.80

step
only Orc Troll
note Bring the medallion back to Zureetha.
turnin 794
goto 1411 42.80 69.00

step
only Orc Troll Shaman
note Bring the hooves to Canaga Earthcaller.
turnin 1516
goto 1411 42.40 69.17

step
only Orc Troll Shaman
note Take the earth sapta from Canaga Earthcaller.
after 1516
accept 1517
goto 1411 42.40 69.17

step
only Orc Troll Shaman
note Drink the sapta here, then speak with the Minor Manifestation of Earth.
tip You only see it while the sapta lasts.
turnin 1517
goto 1411 44.03 76.20

step
only Orc Troll Shaman
note Take the last part of Call of Earth from the manifestation.
after 1517
accept 1518
goto 1411 44.03 76.20

step
only Orc Troll Shaman
note Return to Canaga Earthcaller for your earth totem.
turnin 1518
goto 1411 42.40 69.17

step
only Orc Troll
note Accept Report to Sen'jin Village from Zureetha.
after 794
accept 805
goto 1411 42.80 69.00

step
only Orc Troll
note Read the lost journal beside Zureetha and take The Adventurer.
after 794
opens 4
unless 96604
accept 96652
goto 1411 42.79 69.13

step
only Orc Troll
note Pick up Ukor's Burden before leaving the Valley.
accept 2161
goto 1411 52.00 68.20

step
only Orc Troll
note Leave the Valley to the east, then take the right fork to Sen'jin Village.
turnin 805
goto 1411 55.95 74.72
]],
})
