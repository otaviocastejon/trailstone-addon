-- Original Alliance Westfall guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1436 Westfall, 1429 Elwynn Forest, 1433 Redridge Mountains, 1453 Stormwind City.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "westfall-alliance",
	title = "Westfall (Alliance)",
	minLevel = 10,
	maxLevel = 20,
	only = "Alliance",
	next = "redridge-alliance",
	text = [[
# Original Trailstone route for an Alliance traveler entering Westfall.
guide Westfall (Alliance)
level 10 20
fits 11
only Alliance
next redridge-alliance

step
only Alliance
note Follow the west road out of Elwynn and stop at the Furlbrow wagon.
goto 1436 60.00 19.40

step
only Alliance
note Take Westfall Stew from Verna Furlbrow.
accept 36
goto 1436 60.00 19.40

step
only Alliance
note Take Poor Old Blanchy from Verna Furlbrow.
accept 151
goto 1436 60.00 19.40

step
only Alliance
note Take The Forgotten Heirloom from Farmer Furlbrow.
accept 64
goto 1436 59.95 19.36

step
only Alliance
note If nobody in Elwynn sent you on, take Report to Gryan Stoutmantle here.
accept 109
goto 1436 59.95 19.36

step
only Alliance
note Deliver Verna's stew recipe to Salma Saldean.
turnin 36
goto 1436 56.40 30.60

step
only Alliance
note Take the second Westfall Stew from Salma Saldean.
after 36
accept 38
keep 730 3
keep 729 3 quiet
keep 731 3 quiet
goto 1436 56.40 30.60

step
only Alliance
note Take Goretusk Liver Pie from Salma Saldean.
accept 22
keep 723 8 quiet
goto 1436 56.40 30.60

step
only Alliance
note Take The Killing Fields from Farmer Saldean.
accept 9
goto 1436 56.00 31.20

step
only Alliance
note If you still need the Sentinel Hill introduction, take it from Farmer Saldean.
accept 109
goto 1436 56.00 31.20

step
only Alliance
note Recover Furlbrow's pocket watch from the pumpkin farmhouse west of the wagon.
tip Two Defias watch the wardrobe. Pull them apart if you can.
collect 64
goto 1436 49.30 19.30

step
only Alliance
note Gather oats for Blanchy around the northern farms.
collect 151
goto 1436 52.40 28.60

step
only Alliance
note Clear Harvest Watchers from Saldean's fields and the neighboring farms.
kill 9
goto 1436 54.20 30.80

step
only Alliance
note Hunt goretusks for Salma's pie.
collect 22
goto 1436 55.10 33.40
also 1436 56.22 42.48
also 1436 60.91 47.67
also 1436 52.11 20.52

step
only Alliance
note Return the pocket watch to Farmer Furlbrow.
turnin 64
goto 1436 59.95 19.36

step
only Alliance
note Return the oats to Verna Furlbrow.
turnin 151
goto 1436 60.00 19.40

step
only Alliance
note Report to Gryan Stoutmantle in the Sentinel Hill tower.
turnin 109
goto 1436 56.33 47.52

step
only Alliance
note Take Patrolling Westfall from Captain Danuvin.
accept 102
goto 1436 56.40 47.60

step
only Alliance
note Make Sentinel Hill your home with Innkeeper Heather.
tip Set your hearth here. Most Westfall loops return to this tower.
confirm
goto 1436 52.90 53.70

step
only Alliance
note Learn the Sentinel Hill flight path from Thor.
path
goto 1436 56.50 52.60

step
only Human
note Take Quartermaster Lewis's message for Thor.
accept 6181
goto 1436 57.00 47.20

step
only Human
note Deliver Lewis's message to Thor.
turnin 6181
goto 1436 56.50 52.60

step
only Human
note Take Continue to Stormwind from Thor.
after 6181
accept 6281
goto 1436 56.50 52.60

step
only Alliance
note Take The People's Militia from Gryan Stoutmantle.
accept 12
goto 1436 56.33 47.52

step
only Alliance
note Take Red Leather Bandanas from Scout Galiaan by the flight master.
accept 153
goto 1436 54.00 52.80

step
only Alliance
note Take Testing the Wells from Alba Fairmoon at Sentinel Hill.
accept 92742
goto 1436 52.48 52.97

step
only Alliance
note Take Murloc Gills from Alba Fairmoon.
accept 92744
goto 1436 52.48 52.97

step
only Alliance
note Hunt Defias trappers and smugglers around Jangolode and the northern farms.
kill 12
goto 1436 48.20 46.60 Defias Trapper, Defias Smuggler
also 1436 46.50 37.39 Defias Trapper, Defias Smuggler
also 1436 31.41 33.82 Defias Trapper

step
only Alliance
note Fill a sample at the Molsen Farm well.
collect 92742
goto 1436 46.08 38.14 Molsen Farm Water Sample

step
only Alliance
note Collect gnoll paws from the camps north of Jangolode Mine.
collect 102
goto 1436 43.00 14.00

step
only Alliance
note Fill a sample at the Jansen Stead well.
collect 92742
goto 1436 56.62 18.69 Jansen Stead Water Sample

step
only Alliance
note Return the first militia report to Gryan Stoutmantle.
turnin 12
goto 1436 56.33 47.52

step
only Alliance
note Take the Moonbrook militia assignment from Gryan Stoutmantle.
after 12
accept 13
goto 1436 56.33 47.52

step
only Alliance
note Return the gnoll paws to Captain Danuvin.
turnin 102
goto 1436 56.40 47.60

step
only Alliance
note Bring the water samples to Alba Fairmoon.
turnin 92742
goto 1436 52.48 52.97

step
only Alliance
note Hunt Defias looters and pillagers around Moonbrook and the Gold Coast farms.
kill 13
goto 1436 43.80 68.00

step
only Alliance
note Return the Moonbrook militia report to Gryan Stoutmantle.
turnin 13
goto 1436 56.33 47.52

step
only Alliance
note Take the southern militia assignment from Gryan Stoutmantle.
after 13
accept 14
goto 1436 56.33 47.52

step
only Alliance
note Hunt highwaymen and the named Defias on the southern roads.
kill 14
goto 1436 52.40 78.20 Defias Pathstalker, Defias Knuckleduster, Defias Highwayman
also 1436 37.23 75.33 Defias Pathstalker, Defias Knuckleduster, Defias Highwayman
also 1436 38.09 80.64 Defias Pathstalker, Defias Knuckleduster, Defias Highwayman

step
only Alliance
note Finish the red bandanas on the highwaymen and pathstalkers of the southern roads.
collect 153
goto 1436 52.10 75.30

step
only Alliance
note Turn in the last People's Militia report.
turnin 14
goto 1436 56.33 47.52

step
only Alliance
note Return the red bandanas to Scout Galiaan.
turnin 153
goto 1436 54.00 52.80

step
only Alliance
note Finish Salma's stew. Murloc eyes come from the western shore.
tip Vulture meat comes from the fleshrippers inland. Okra and snouts come from the farms.
collect 38
goto 1436 36.00 21.00 Stringy Vulture Meat, Murloc Eye
also 1436 40.94 30.05 Goretusk Snout, Stringy Vulture Meat, Okra
also 1436 34.31 34.79 Goretusk Snout, Stringy Vulture Meat, Okra, Murloc Eye
also 1436 40.79 39.81 Goretusk Snout, Stringy Vulture Meat, Okra

step
only Alliance
note Kill murlocs along the shore for 7 gills.
collect 92744
goto 1436 34.70 18.40

step
only Alliance
note Return Westfall Stew to Salma Saldean.
turnin 38
goto 1436 56.40 30.60

step
only Alliance
note Return Goretusk Liver Pie to Salma Saldean.
turnin 22
goto 1436 56.40 30.60

step
only Alliance
note Return The Killing Fields to Farmer Saldean.
turnin 9
goto 1436 56.00 31.20

step
only Alliance
note Bring the gills to Alba Fairmoon.
turnin 92744
goto 1436 52.48 52.97

step
only Alliance
note Take The Coast Isn't Clear from Captain Grayson.
accept 152
goto 1436 30.00 86.00

step
only Alliance
note Clear the murloc camps along the western shore.
kill 152
goto 1436 33.80 84.60 Murloc Tidehunter, Murloc Oracle
also 1436 44.47 8.75 Murloc Coastrunner
also 1436 27.11 72.74 Murloc Tidehunter, Murloc Oracle
also 1436 26.97 55.34 Murloc Oracle, Murloc Warrior
also 1436 24.99 48.88 Murloc Oracle, Murloc Warrior

step
only Alliance
note Return the coastal report to Captain Grayson.
turnin 152
goto 1436 30.00 86.00

step
only Alliance
note Take The Coastal Menace from Captain Grayson.
opens 15
accept 104
goto 1436 30.00 86.00

step
only Alliance
note Hunt Old Murk-Eye on the beach north of the lighthouse.
kill 104
goto 1436 29.27 75.95

step
only Alliance
note Return Old Murk-Eye's scale to Captain Grayson.
turnin 104
goto 1436 30.00 86.00

step
only Alliance
note Ask Gryan Stoutmantle about the Defias Brotherhood.
opens 14
accept 65
goto 1436 56.33 47.52

step
only Alliance
note Find Wiley the Black upstairs in the Lakeshire inn.
turnin 65
goto 1433 21.39 45.35

step
only Alliance
note Take Wiley's note for Gryan Stoutmantle.
opens 14
after 65
accept 132
goto 1433 21.39 45.35

step
only Alliance
note Carry Wiley's note back to Gryan Stoutmantle.
turnin 132
goto 1436 56.33 47.52

step
only Alliance
note Take Wiley's warning for Mathias Shaw.
opens 14
after 132
accept 135
goto 1436 56.33 47.52

step
only Alliance
note Fly from Sentinel Hill to Stormwind if Thor already knows you.
tip If the Stormwind flight is still locked, take the north road through Elwynn.
fly 1453 71.00 72.60
goto 1436 56.50 52.60

step
only Alliance
note Deliver Wiley's warning to Mathias Shaw in Stormwind.
turnin 135
goto 1453 78.31 70.74

step
only Alliance
note Take Shaw's report for Gryan Stoutmantle.
opens 14
after 135
accept 141
goto 1453 78.31 70.74

step
only Alliance
note Fly back to Sentinel Hill with Shaw's report.
fly 1436 56.50 52.60
goto 1453 71.00 72.60

step
only Alliance
note Return Shaw's report to Gryan Stoutmantle.
turnin 141
goto 1436 56.33 47.52

step
only Alliance
note Take the next Defias lead from Gryan Stoutmantle.
opens 14
after 141
accept 142
goto 1436 56.33 47.52

step
only Alliance
note Kill the Defias Messenger near Moonbrook and take his message.
tip He walks along the road. Look around if he is not there.
collect 142
goto 1436 45.10 69.30

step
only Alliance
note Bring the message to Gryan Stoutmantle.
turnin 142
goto 1436 56.33 47.52

step
only Alliance
note Take the escort from the Defias traitor.
opens 14
after 142
accept 155
goto 1436 55.60 47.40

step
only Alliance
note Escort the Defias traitor through Moonbrook.
tip Stay close. The escort fails if the traitor dies.
confirm
goto 1436 43.00 69.30

step
only Alliance
note Return the escort report to Gryan Stoutmantle.
turnin 155
goto 1436 56.33 47.52

step
only Alliance
note Take the Deadmines assignment from Gryan Stoutmantle.
group
opens 14
after 155
accept 166
goto 1436 56.33 47.52

step
only Alliance
note The Deadmines sit under Moonbrook. Bring a group for VanCleef.
tip Around level 18, The Deadmines is the nearby dungeon.
confirm
goto 1436 38.00 77.50

step
only Human
note Fly from Sentinel Hill to Stormwind for Lewis's note.
fly 1453 71.00 72.60
goto 1436 56.50 52.60

step
only Human
note Deliver Lewis's note to Osric Strang in Stormwind's Old Town.
turnin 6281
goto 1453 77.17 60.99

step
only Human
note Take Osric's crate to Dungar Longdrink.
after 6281
accept 6261
goto 1453 77.17 60.99

step
only Human
note Deliver the crate to Dungar Longdrink.
turnin 6261
goto 1453 70.95 72.51

step
only Human
note Take Return to Lewis from Dungar Longdrink.
after 6261
accept 6285
goto 1453 70.95 72.51

step
only Human
note Return Osric's crate to Quartermaster Lewis.
turnin 6285
goto 1436 57.00 47.20

step
only NightElf Dwarf Gnome Skyborne
note Westfall is done for now.
tip Redridge Mountains is the next Alliance map. Follow the east road through Elwynn to Lakeshire.
confirm

step
only Human
note Westfall is done for now.
tip From level 15 on, follow the east road through Elwynn to Lakeshire in the Redridge Mountains. Below 15, Loch Modan comes first: go to Stormwind and take the tram.
confirm
]],
})
