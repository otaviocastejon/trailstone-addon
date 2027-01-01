-- Original Undead starter guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Map 1420 is Tirisfal Glades.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "deathknell-undead",
	title = "Deathknell (Undead)",
	minLevel = 1,
	maxLevel = 6,
	only = "Undead",
	next = "tirisfal-undead",
	text = [[
# Original Trailstone route for a new Undead in Deathknell.
guide Deathknell (Undead)
level 1 6
only Undead
next tirisfal-undead

step
only Undead
note Speak with Undertaker Mordo in the crypt.
accept 363
unless 364
goto 1420 30.20 71.70

step
only Undead
note Leave the crypt and report to Shadow Priest Sarvis in the chapel.
turnin 363
goto 1420 30.80 66.20

step
only Undead
note Accept The Mindless Ones from Sarvis.
accept 364
goto 1420 30.80 66.20

step
only Undead
note Kill Mindless Zombies and Wretched Zombies in northern Deathknell.
kill 364
goto 1420 32.40 62.80

step
only Undead
note Return to Sarvis after the zombie hunt.
turnin 364
goto 1420 30.80 66.20

step
only Undead Warrior
note Take Sarvis's Simple Scroll to Dannal Stern.
after 364
accept 3095
goto 1420 30.80 66.20

step
only Undead Warrior
note Speak with Dannal Stern in Deathknell.
turnin 3095
goto 1420 32.50 65.50

step
only Undead Rogue
note Take Sarvis's Encrypted Scroll to David Trias.
after 364
accept 3096
goto 1420 30.80 66.20

step
only Undead Rogue
note Speak with David Trias in the inn.
turnin 3096
goto 1420 32.50 65.70

step
only Undead Priest
note Take Sarvis's Hallowed Scroll to Dark Cleric Duesten.
after 364
accept 3097
goto 1420 30.80 66.20

step
only Undead Priest
note Speak with Dark Cleric Duesten in the church.
turnin 3097
goto 1420 31.10 66.00

step
only Undead Mage
note Take Sarvis's Glyphic Scroll to Isabella.
after 364
accept 3098
goto 1420 30.80 66.20

step
only Undead Mage
note Speak with Isabella in the church.
turnin 3098
goto 1420 30.90 66.10

step
only Undead Warlock
note Take Sarvis's Tainted Scroll to Maximillion.
after 364
accept 3099
goto 1420 30.80 66.20

step
only Undead Warlock
note Speak with Maximillion in Deathknell.
turnin 3099
goto 1420 30.90 66.30

step
only Undead Paladin
note Take Sarvis's Consecrated Scroll to Aramis Hammerhand.
after 364
accept 98601
goto 1420 30.80 66.20

step
only Undead Paladin
note Speak with Aramis Hammerhand in the church.
turnin 98601
goto 1420 31.00 66.20

step
only Undead Paladin
note Accept Rediscovering the Light from Aramis.
opens 2
after 364
accept 90902
goto 1420 31.10 66.40

step
only Undead Paladin
note Heal five Injured Deathguard with Holy Light.
tip Click Confirm after the heals if the step does not advance.
collect 90902
confirm
goto 1420 28.80 65.40

step
only Undead Paladin
note Return to Aramis after the healing trial.
turnin 90902
goto 1420 31.10 66.40

step
only Undead
note Accept Rattling the Rattlecages from Sarvis.
after 364
accept 3901
goto 1420 30.80 66.20

step
only Undead Warlock
note Accept Piercing the Veil from Venya Marthand.
accept 1470
goto 1420 31.00 66.40

step
only Undead
note Kill Rattlecage Skeletons around Deathknell.
kill 3901
goto 1420 33.20 61.40

step
only Undead Warlock
note Collect Rattlecage Skulls near the abandoned smithy.
collect 1470
goto 1420 32.80 63.20

step
only Undead
note Return the skeleton hunt to Sarvis.
turnin 3901
goto 1420 30.80 66.20

step
only Undead Warlock
note Return the skulls to Venya Marthand.
turnin 1470
goto 1420 31.00 66.40

step
only Undead
note Accept The Damned from Novice Elreth.
opens 2
accept 376
goto 1420 30.90 66.00

step
only Undead
note Collect Scavenger Paws and Duskbat Wings south of Deathknell.
collect 376
goto 1420 33.60 68.40

step
only Undead
note Return the animal parts to Novice Elreth.
turnin 376
goto 1420 30.90 66.00

step
only Undead
note Accept Scavenging Deathknell from Deathguard Saltain.
opens 2
after 376
accept 3902
goto 1420 31.60 65.60

step
only Undead
note Search Deathknell crates for Scavenged Goods.
collect 3902
goto 1420 32.20 64.80

step
only Undead
note Return the scavenged goods to Saltain.
turnin 3902
goto 1420 31.60 65.60

step
only Undead
note Accept Marla's Last Wish from Novice Elreth.
opens 3
after 376
accept 6395
goto 1420 30.90 66.00

step
only Undead
note Kill Samuel Fipps at the ruined camp northeast of Deathknell.
kill 6395
goto 1420 36.70 61.60

step
only Undead
note Bury Samuel's Remains at Marla's Grave beside the church.
tip Click Confirm after using the remains on the grave.
collect 6395
confirm
goto 1420 31.20 65.10

step
only Undead
note Return to Novice Elreth.
turnin 6395
goto 1420 30.90 66.00

step
only Undead
note Accept Night Web's Hollow from Executor Arren.
opens 2
after 376
accept 380
goto 1420 32.20 66.00

step
only Undead
note Clear the spiders in the mine northwest of Deathknell.
kill 380
goto 1420 27.10 58.80

step
only Undead
note Return to Executor Arren.
turnin 380
goto 1420 32.20 66.00

step
only Undead
note Free 6 Webbed Victims in Night Web's Hollow.
held
kill 98389
goto 1420 23.27 60.14

step
only Undead
note Tell Aramis Hammerhand the victims are free.
held
turnin 98389
goto 1420 31.10 66.41

step
only Undead
note Accept The Scarlet Crusade from Arren.
opens 2
after 380
accept 381
goto 1420 32.20 66.00

step
only Undead
note Collect Scarlet Armbands from the camp southeast of Deathknell.
collect 381
goto 1420 36.40 68.80

step
only Undead
note Return the armbands to Arren.
turnin 381
goto 1420 32.20 66.00

step
only Undead
note Accept The Red Messenger from Arren.
opens 2
after 381
accept 382
goto 1420 32.20 66.00

step
only Undead
note Kill Meven Korgal at the Scarlet camp and take his documents.
collect 382
goto 1420 36.50 68.50

step
only Undead
note Return the documents to Arren.
turnin 382
goto 1420 32.20 66.00

step
only Undead
note Accept Vital Intelligence from Arren.
opens 2
after 382
accept 383
goto 1420 32.20 66.00

step
only Undead
note Take The Adventurer from Executor Arren.
after 382
opens 4
unless 96607
accept 96656
goto 1420 32.15 66.01

step
only Undead
note Accept A Rogue's Deal from Calvin Montague on the road to Brill.
accept 8
goto 1420 38.20 56.80

step
only Undead
note Follow the road north, then east to Brill, and report to Executor Zygand.
turnin 383
goto 1420 60.60 51.80
]],
})
