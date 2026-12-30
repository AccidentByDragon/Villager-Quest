# Devlog
## 08/12
began initial setup of project and creating grid based movement driven via mouse,
 encountered a common issue in Godot with translating mouse position to tilemap, 
as Godot calculates both differently, 
continued attempting to solve issue but decided to take a break towards the evening

## 09/12
### Mouse Control Bug
after doing research I found a solution to the mouse control issue 
by getting the mouse global position and converting it to a local position 
before using it with tilemap:

`var mouse_pos = tile_map.to_local(get_global_mouse_position())` 
`var tile_pos = tile_map.local_to_map(mouse_pos)` `generate_path(currenty_selected_unit, tile_pos)`

so far this has solved the issues I have had with mouse controlled movement on the tilemap 
and handles most values just fine.
### Mechanics
Continued writing basic setup enums and data, as well as creation of menus;
 most of the main menu scenes are done, 
but I need to begin working on the functions that will create the contents of the shops
## 10/12
### Connect Shop Menus to settlement Enums
Began process of connecting settlement shops to UI, 
but have stumbled upon an issue on how to sort out the settlement information,
not a hard issue to solve just a necessary one;
the main part of the issue is how do I determine what a settlement is without prewriting it in the inspector;
I have put a temporary solution in that via a string determines what type a settlement is or defaults to a valid one
if empty or invalid, which for current setup is fine but a proper solution is needed if I am serious 
about making random generation.
Otherwise this is done for item purchasing.
### Create Inventory System
begun work on this, currently largely works but has no representation in game currently,
 need to sort out control nodes to show the inventory to the player ingame,
 perhaps worth making a UI for the game in general while doing this.
## 11/12
### Player UI
Began creation of player UI, scenes largely done, need connecting to Data etc,
connected most shop features and player UI to Data they need, 
now must decide how handle combat etc.
### Connect Shop Menus to settlement Enums
finished may need some adjustments like being able to see Gold in the Recruitment tab
also perhaps replace the assets to look nicer, but for now its fine
## 14/12
### Adventurer Generation
Inorder to start making the battle scene I want to first make an adventurer generation system,
for the battle system I need to know what to represent and how.

have set up a system that is fine for now, though I will likely return to it to fine tune it later
### Battle Scene
Began creation of initial battle scene, represented as a UI element I may change my mind later on how to do the system
### Main Scene
experimented a bit with placing the game inside a viewport in the main scene, 
while it is doable I want to look up more info
on how viewports work before I commit to that, 
for now the main scene is a basic node thats the parent of the overworld
later I can change this and expermiment more.

## 15/12
added some mockup data to serve as enemies and began scetching on an idea for the battlesystem,
but I am hesitant to say its what I want, will think on it overnight; feeling a bit out of it today anyway.
### Battle Scene
Beginning work on battle system, but struggling to focus right now.
Mostly focused on the UI so far will attempt to do a theoretical version of the battle system
have started a theoretical version of the battle system using a switch(match in gdscript) inside a while loop,
however I am unsure how to link it to the player UI,
could it be as simple as having a bool that allows the players button presses to work?,
alternatively I could make a simultaneous system where the player and cpu pick their moves 
and the calculating phase then handles what happens,
 this would make a for a more interesting system but would likely need more work, 
perhaps best done as a seperate branch after making a simpler turnbased mode, 
that would give me a calculating system to work with,
## 16/12
### Battle Scene
Continued work on battlesystem, managed to set up a semI functional initiative tracker, 
but after the hassle of setting it up, 
I think I need to reconsider how I handle the data of units in the battle scene, 
currently they are divided into two separate arrays 
which is fine for figuring out who win and loses, 
but makes getting the data difficult, 
maybe I should replace them with dictionaries to better access stats,
however I would need to work out how to resolve duplicate entries;
I have seen people mention giving nodes IDs could be worth 
investigating in case that offers a practical solution

## 17/12
### Battle Scene
I have been experimenting with two approaches to the battle initiative system 
based on a eureka moment I had during the evening, 
in both cases I create a local storage of the stats for the units in battle
as that is all the battlescene actually needs to know about, 
these two approaches both interact with this data to organise the initiative 
the first is the following:
V1:
	`var initiative_count = [1,2,3,4,5,6,7,8,9,10]`
	`var turn_order = []`
	`print(units_in_battle)`
	`for entry in initiative_count:`
		`for unit in battle_units_data.keys():`
			`if battle_units_data[unit]['stats'].get(Enums.Stats.SPEED) == entry:`
				`turn_order.append(unit)`
	`print(turn_order)`
	`print(battle_units_data)`
this is shorter than the other but involves hard programming the initiative count
which I feel may present issues later on aswell as need me to iterate through 
every value in the initiative, the other:
V2:
	`var turn_order = {}`
	`for entry in battle_units_data.keys():`
		`turn_order.set(entry, battle_units_data[entry]['stats'].get(Enums.Stats.SPEED))`
	`var initiative_count = turn_order.values()`
	`initiative_count.sort_custom(func(a,b): return a > b)`
	`print(turn_order)`
	`for I in initiative_count:`
		`var active_unit = turn_order.find_key(i)`
		`turn_order.erase(active_unit)`
		`print(active_unit+ ' is active')`
		`#func activate(active_unit)`
	`print(initiative_count)`
involves using the turn order as a dictionary containing only the active units keys
and their speed stats and then creates and array of these values
before sorting the array and using it to tell the battle scene what unit is active at what time,
I could further refine this by making it a dictionary where the keys are the 
corresponding speed values which would allow me to activate multiple units per step.
Have added a round counter for handling buffs and debuffs.
## 18/12
### Battle Scene
Began working on a targeting system for the battlescene, 
in the process of which a thought occured to me, 
would making resources to represent the units in battle be worth doing, 
it could offer a practical way of storing the relevant data for the battlescene
and potentially make it easier to interact with.

I have now created resources to handle the data for the stats and its already 
made things easier to work with; 
however I am now struck by a odd bug the Battlescene refuses to be hidden when told to;
consulting with others via the Godot Forums and discord to find a solution.

## 20/12
solved the error with the node refusing to hide with help from godot discord,
 it was due to the speed/order at which function were being called 
essentially the function to hide was being called before the show part, 
while this should never happen in the finished game 
I will still attempt to make a workaround/solution

## 21/12
### Battle Scene
Battle scene as is with multiple while loops is a bit faulty and crashes on testing, 
so I need to go back to the drawing board and work out a solution to that.
With the created resources I can track if a unit has made a move and have an end turn button
for the player which proceeds to the next phase.
struggling to focus on programming today, will try and brainstorm the battlesystem this evening
### Party
changed the data for party slightly to hold a resource which gives me an easier way to access these things;
will likely connect this to the player in the overworld to make for clearer handling of resources,
may extend this to cover enemies aswell for simplicities sake,
it will also make it easier to make mobile AI parties on the map 
and allow the player to weaken them on the overworld.

## 22/12
### Battle Scene
began major rewrite of current system following epiphany I had during the evening,
the previous system I was working with, is ineffiecient and needlessly complicated.
so I replaced the following:
`for hero in player_units:`
	`has_acted = true # set this to false when testing!`
		`current_active_unit = hero`
		`if hero.units_resource.action_set == false:`
		`match current_menu:`
			`Player_Choice.MAIN:`
				`pass`
			`Player_Choice.ATTACK:`
				`pass`
			`Player_Choice.DEFEND:`
				`pass`
			`Player_Choice.SKILL:`
				`pass`
			`Player_Choice.INVENTORY:`
				`pass`
			`Player_Choice.ESCAPE:`
				`has_acted = true`
				`battle_over.emit()`
with a more simple and efficient solution, that skips the unnecessary loops
the current iteration:
			`Enums.BattleState.PLAYER_CHOICE:`
			`if player_choice_enabled == false:`
				`enable_player_choice()`
				`player_choice_enabled = true`
by enabling and disabling the players ability to press buttons I can tie the battle actions 
to the player clicking buttons which is far more stable than the while loop 
and far simpler to work with, 
ofc right now the system is very simplistic and I will likely find some bugs to fix
### Battle UI
in the process of creating the new iteration of the battle system I used Godots Line node 
to create a simple targeting indicator for the battle UI, 
while there is room for improvement it is currently functional.

## 23/12
### Battle UI
Made all the action buttons, other than "Escape" or "End turn" toggle aswell, 
as I felt that would make the UI clearer to users. 
I excluded "Escape" and "End turn" as they are both one and done currently.
### Battle Enemy Behaiviour
Made a placeholder 'AI' for the enemy that randomly targets player units and attacks them, 
though the enemies are too weak to damage the player units,
but for now that is fine and allows me to test things.
## Game Design: Skill and Defend
while I could begin working on a  proper AI for the battle system, 
I feel that it would be better suited waiting for completing the 'Defend' and 'Skill' actions 
so I don't need to rewrite it later.
which means I now need to decide what the buttons do, 
for 'Skill' I have a fairly clear idea of what I want it to do: 
i.e when the player presses skill with a Unit selected or their unit with skill selected 
they should be presented with the skills their character can activate. 
but I am less sure what I want Defend to do.

## 28/12
### Game Design: Skill and Defend
still stuck here, but its the winter holidays so I will contemplate this while taking it easy, 
also need to work out how the skill menu will work.
### Theoretical UI redo
I am debating how I could redo the combat UI, 
as it stands the current UI does what it needs to do but is a bit clunky.
An idea is to have it inside the Unit UI buttons however 
that would likely require completely redoing the code, 
or I could have the battle UI be a Bar along the bottom of the screen,
the BG will be completely covered during the battles, 
but doing this will reshuffle the UI for units in battle 
as the spacing currently is enforced by the menu.

## 29/12
Still in holiday mode so taking it easy, decided on how to redo the battle UI 
and have done these changes, 
fiddled with the anchor points for the unit UI inorder to not have them too close together 
with the new UI change.

## 30/12
started work on a skill menu, but having a slow day; need to decide when to populate the menu
