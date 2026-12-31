-- Original priest class quests. Quest IDs, NPC roles, and coordinates are public Forever facts.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "class-priest-first",
	text = [[
guide Class quest: a prayer of your people
level 10 60
class
only Priest

step
only Human Priest
note See High Priestess Laurena in the Cathedral of Light.
turnin 94774
turnin 94775
turnin 94776
turnin 94777
turnin 94779
goto 1453 49.53 44.60

step
only Human Priest
note Take Divine Grace from High Priestess Laurena in Stormwind City.
unless 94774 94775 94776 94777 94778 94779
accept 94773
goto 1453 49.53 44.60

step
only Human Priest
note High Priestess Laurena teaches you the prayer.
turnin 94773
turnin 94778
goto 1453 49.53 44.60

step
only Dwarf Priest
note See High Priestess Laurena in the Cathedral of Light.
turnin 5635
turnin 5636
turnin 5637
turnin 5638
turnin 5639
turnin 5640
goto 1453 49.53 44.60

step
only Dwarf Priest
note Take Desperate Prayer from High Priestess Laurena in Stormwind City.
unless 5635 5636 5637 5638 5639 5640
accept 5634
goto 1453 49.53 44.60

step
only Dwarf Priest
note High Priestess Laurena teaches you the prayer.
turnin 5634
goto 1453 49.53 44.60

step
only Gnome Priest
note See High Priestess Mims in the Mystic Ward.
turnin 94821
turnin 94822
turnin 94823
turnin 94824
turnin 94826
goto 1455 24.59 10.00

step
only Gnome Priest
note Take Confounding Flash from High Priestess Mims in Ironforge.
unless 94821 94822 94823 94824 94826
accept 94817
goto 1455 24.59 10.00

step
only Gnome Priest
note High Priestess Mims teaches you the prayer.
turnin 94817
goto 1455 24.59 10.00

step
only NightElf Priest
note See Priestess Alathea in the Temple of the Moon.
turnin 5628
turnin 5629
turnin 5630
turnin 5631
turnin 5632
turnin 5633
goto 1457 39.52 81.20

step
only NightElf Priest
note Take Stars of Elune from Priestess Alathea in Darnassus.
accept 5627
goto 1457 39.52 81.20

step
only NightElf Priest
note Priestess Alathea teaches you the prayer.
turnin 5627
goto 1457 39.52 81.20

step
only Troll Priest
note See Ur'kyo in the Valley of Spirits.
turnin 5654
turnin 5655
turnin 5656
turnin 5657
goto 1454 35.59 87.82

step
only Troll Priest
note Take Hex of Weakness from Ur'kyo in Orgrimmar.
unless 5654 5655 5656 5657
accept 5652
goto 1454 35.59 87.82

step
only Troll Priest
note Ur'kyo teaches you the hex.
turnin 5652
goto 1454 35.59 87.82

step
only Undead Priest
note See Aelthalyste in the War Quarter.
turnin 5660
turnin 5661
turnin 5662
turnin 5663
goto 1458 49.00 18.31

step
only Undead Priest
note Take Touch of Weakness from Aelthalyste in Undercity.
unless 5660 5661 5662 5663
accept 5658
goto 1458 49.00 18.31

step
only Undead Priest
note Aelthalyste teaches you the spell.
turnin 5658
goto 1458 49.00 18.31
]],
})

ns:RegisterGuide({
	id = "class-priest-second",
	text = [[
guide Class quest: a second gift
level 20 60
class
only Priest

step
only Human Priest
note See High Priestess Laurena in the Cathedral of Light.
turnin 5677
turnin 5678
goto 1453 49.53 44.60

step
only Human Priest
note Take Arcane Feedback from High Priestess Laurena in Stormwind City.
unless 5677 5678
accept 5676
goto 1453 49.53 44.60

step
only Human Priest
note High Priestess Laurena teaches you the spell.
turnin 5676
goto 1453 49.53 44.60

step
only Dwarf Priest
note See High Priest Rohan in the Mystic Ward.
turnin 5645
turnin 5647
goto 1455 24.73 8.16

step
only Dwarf Priest
note Take Chastise from High Priest Rohan in Ironforge.
unless 5645 5647
accept 5641
goto 1455 24.73 8.16

step
only Dwarf Priest
note High Priest Rohan teaches you the spell.
turnin 5641
goto 1455 24.73 8.16

step
only Gnome Priest
note See High Priestess Mims in the Mystic Ward.
turnin 94819
turnin 94820
goto 1455 24.59 10.00

step
only Gnome Priest
note Take Contingency Plan from High Priestess Mims in Ironforge.
unless 94819 94820
accept 94818
goto 1455 24.59 10.00

step
only Gnome Priest
note High Priestess Mims teaches you the spell.
turnin 94818
goto 1455 24.59 10.00

step
only NightElf Priest
note See Priestess Alathea in the Temple of the Moon.
turnin 5673
turnin 5674
turnin 5675
goto 1457 39.52 81.20

step
only NightElf Priest
note Take Elune's Grace from Priestess Alathea in Darnassus.
unless 5673 5674 5675
accept 5672
goto 1457 39.52 81.20

step
only NightElf Priest
note Priestess Alathea teaches you the spell.
turnin 5672
goto 1457 39.52 81.20

step
only Troll Priest
note See Ur'kyo in the Valley of Spirits.
turnin 5642
turnin 5643
goto 1454 35.59 87.82

step
only Troll Priest
note Take Shadowguard from Ur'kyo in Orgrimmar.
unless 5642 5643
accept 5680
goto 1454 35.59 87.82

step
only Troll Priest
note Ur'kyo teaches you the spell.
turnin 5680
goto 1454 35.59 87.82

step
only Undead Priest
note See Aelthalyste in the War Quarter.
turnin 5644
turnin 5646
goto 1458 49.00 18.31

step
only Undead Priest
note Take Dark Sacrifice from Aelthalyste in Undercity.
unless 5644 5646
accept 5679
goto 1458 49.00 18.31

step
only Undead Priest
note Aelthalyste teaches you the spell.
turnin 5679
goto 1458 49.00 18.31
]],
})
