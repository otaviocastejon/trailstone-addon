-- Original Alliance Duskwood guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1431 Duskwood, 1433 Redridge Mountains, 1453 Stormwind City, 1437 Wetlands, 1424 Hillsbrad Foothills.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "duskwood-alliance",
	title = "Duskwood (Alliance)",
	minLevel = 18,
	maxLevel = 30,
	only = "Alliance",
	next = "wetlands-alliance",
	text = [[
# Original Trailstone route for an Alliance traveler entering Duskwood.
guide Duskwood (Alliance)
level 18 30
fits 20
only Alliance
next wetlands-alliance

step
only Alliance
note Take the south road from Redridge or Elwynn and walk into Darkshire.
tip Darkshire is the hub. Repair, sell, and set your hearth before the forest work.
goto 1431 73.80 44.40

step
only Alliance
note Make Darkshire your home with Innkeeper Trelayne.
confirm
goto 1431 73.90 44.40

step
only Alliance
note Learn the Darkshire flight path from Felicia Maline.
path
goto 1431 77.50 44.30

step
only Alliance
note If Magistrate Solomon sent you, deliver Messenger to Darkshire to Lord Ello Ebonlocke.
turnin 145
goto 1431 71.90 46.40

step
only Alliance
note Take Lord Ebonlocke's reply back to Magistrate Solomon in Lakeshire.
after 145
accept 146
goto 1431 71.90 46.40

step
only Alliance
note Return the Darkshire reply to Magistrate Solomon.
turnin 146
goto 1433 24.90 44.50

step
only Alliance
note Accept Raven Hill from Elaine Carevin.
accept 163
unless 5
goto 1431 75.30 48.70

step
only Alliance
note Find Watcher Dodds on the west road and take Eight-Legged Menaces.
accept 245
goto 1431 45.10 67.00

step
only Alliance
note Kill pygmy spiders in the northern woods.
kill 245
goto 1431 37.15 21.27
also 1431 10.75 55.39
also 1431 9.36 42.83

step
only Alliance
note Report the spiders to Watcher Dodds.
turnin 245
goto 1431 45.10 67.00

step
only Alliance
note Find Jitters at Raven Hill and tell him what haunts the town.
turnin 163
goto 1431 18.40 56.40

step
only Alliance
note Take Jitters' request from Jitters.
accept 5
goto 1431 18.40 56.40

step
only Alliance
note Take Jitters' request to Chef Grual in Darkshire.
turnin 5
goto 1431 73.80 43.50

step
only Alliance
note Take Dusky Crab Cakes from Chef Grual.
after 5
accept 93
keep 2251 6
goto 1431 73.80 43.50

step
only Alliance
note Accept Deliveries to Sven from Elaine Carevin.
accept 164
unless 95
goto 1431 75.30 48.70

step
only Alliance
note Deliver Elaine's supplies to Sven Yorgen at the western camp.
turnin 164
goto 1431 7.80 34.10

step
only Alliance
note Take Wolves at Our Heels from Lars beside Sven's camp.
opens 19
accept 226
goto 1431 7.70 33.20

step
only Alliance
note Hunt the starving and rabid wolves west of Darkshire.
kill 226
goto 1431 21.52 30.46 Rabid Dire Wolf, Starving Dire Wolf
also 1431 13.16 30.51 Rabid Dire Wolf, Starving Dire Wolf
also 1431 37.63 25.71 Rabid Dire Wolf, Starving Dire Wolf
also 1431 25.38 25.99 Rabid Dire Wolf, Starving Dire Wolf

step
only Alliance
note Return the wolf hunt to Lars.
turnin 226
goto 1431 7.70 33.20

step
only Alliance
note Gather gooey spider legs for the crab cakes.
collect 93
goto 1431 32.40 36.80

step
only Alliance
note Return the spider legs to Chef Grual.
turnin 93
goto 1431 73.80 43.50

step
only Alliance
note Take Return to Jitters from Chef Grual.
after 93
accept 240
goto 1431 73.80 43.50

step
only Alliance
note Accept The Night Watch from Commander Althea Ebonlocke.
accept 56
goto 1431 73.50 46.80

step
only Alliance
note Hunt skeletons in Tranquil Gardens Cemetery for the first Night Watch count.
tip Pull from the cemetery edge. The packs stand close together.
kill 56
goto 1431 80.10 70.00

step
only Alliance
note Return the first Night Watch count to Commander Althea.
turnin 56
goto 1431 73.50 46.80

step
only Alliance
note Accept The Hermit from Elaine Carevin.
accept 165
unless 148
goto 1431 75.30 48.70

step
only Alliance
note Accept Seasoned Wolf Kabobs from Chef Grual.
accept 90
keep 1015 10
goto 1431 73.80 43.50

step
only Alliance
note Take The Valor Family from Sirra Von'Indi.
accept 96139
goto 1431 72.60 47.60

step
only Alliance
note Hunt lean wolves for Chef Grual's kabobs.
tip Buy Stormwind Seasoning Herbs from a trade goods vendor before you cook.
collect 90
goto 1431 67.20 28.05

step
only Alliance
note Return the wolf flanks to Chef Grual.
turnin 90
goto 1431 73.80 43.50

step
only Alliance
note Carry the crab cakes back to Jitters.
turnin 240
goto 1431 18.40 56.40

step
only Alliance
note Look for the memory of the family in Raven Hill.
collect 96139
goto 1431 21.10 55.60

step
only Alliance
note Check on Abercrombie in the shack north of Raven Hill Cemetery.
turnin 165
goto 1431 28.10 31.50

step
only Alliance
note Take Supplies from Darkshire from Abercrombie.
opens 20
accept 148
goto 1431 28.10 31.50

step
only Alliance
note Take Abercrombie's supply request to Madame Eva.
turnin 148
goto 1431 75.80 45.30

step
only Alliance
note Take Ghost Hair Thread from Madame Eva.
opens 20
after 148
accept 149
goto 1431 75.80 45.30

step
only Alliance
note Bring the spectral comb to Blind Mary south of Darkshire.
turnin 149
goto 1431 82.00 59.10

step
only Alliance
note Take Return the Comb from Blind Mary.
opens 20
after 149
accept 154
goto 1431 82.00 59.10

step
only Alliance
note Return the combed thread to Madame Eva.
turnin 154
goto 1431 75.80 45.30

step
only Alliance
note Take Deliver the Thread from Madame Eva.
opens 20
after 154
accept 157
goto 1431 75.80 45.30

step
only Alliance
note Carry the ghost hair thread to Abercrombie.
turnin 157
goto 1431 28.10 31.50

step
only Alliance
note Take Zombie Juice from Abercrombie.
opens 20
after 157
accept 158
goto 1431 28.10 31.50

step
only Alliance
note Ask Tavernkeep Smitts for the zombie juice.
turnin 158
goto 1431 73.80 44.50

step
only Alliance
note Take Gather Rot Blossoms from Tavernkeep Smitts.
opens 20
after 158
accept 156
goto 1431 73.80 44.50

step
only Alliance
note Bring Sirra what you found in Raven Hill.
turnin 96139
goto 1431 72.60 47.60

step
only Alliance
note Gather rot blossoms in the southern orchard and graveyard.
collect 156
goto 1431 79.67 61.87

step
only Alliance
note Return the blossoms to Tavernkeep Smitts.
turnin 156
goto 1431 73.80 44.50

step
only Alliance
note Take Juice Delivery from Tavernkeep Smitts.
opens 20
after 156
accept 159
goto 1431 73.80 44.50

step
only Alliance
note Deliver the zombie juice to Abercrombie.
turnin 159
goto 1431 28.10 31.50

step
only Alliance
note Fly from Darkshire to Menethil Harbor.
tip If Menethil is locked, fly Ironforge first and pick up the harbor path there.
nopath
fly 1437 9.60 59.60
goto 1431 77.50 44.30

step
only Alliance
note Duskwood is done for now.
tip The Wetlands are the next Alliance map. Take the tram from Stormwind to Ironforge, then the road north through Loch Modan.
confirm
]],
})
