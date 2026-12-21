# Development Log
## 08/12
began initial setup of project and creating grid based movement driven via mouse,
encountered a common issue in Godot with translating mouse position to tilemap,
as Godot calculates both differently, continued attempting to solve issue but decided to take a break towards the evening

## 09/12
### Mouse Control Bug
after doing research I found a solution to the mouse control issue by getting the mouse global position and converting it to a local position before using it with tilemap:

`var mouse_pos = tile_map.to_local(get_global_mouse_position())`
`var tile_pos = tile_map.local_to_map(mouse_pos)`
`generate_path(currenty_selected_unit, tile_pos)`

so far this has solved the issues i have had with mouse controlled movement on the tilemap and handles most values just fine.

### Mechanics
Continued writing basic setup enums and data, as well as creation of menus;
most of the main menu scenes are done, but i need to begin working on the functions that will create the contents of the shops

## 10/12
### Connect Shop Menus to settlement Enums
Began process of connecting settlement shops to UI, but have stumbled upon an issue on how to sort out the settlement information, not a hard issue to solve just a necessary one; the main part of the issue is how do i determine what a settlement is without prewriting it in the inspector; i have put a temporary solution in that via a string determines what type a settlement is or defaults to a valid one if empty or invalid, which for current setup is fine but a proper solution is needed if i am serious about making random generation.
Otherwise this is done for item purchasing.
### Create Inventory System
begun work on this, currently largely works but has no representation in game currently, need to sort out control nodes to show the inventory to the player ingame, perhaps worth making a UI for the game in general while doing this.


## 11/12
### Player UI
Began creation of player UI, scenes largely done, need connecting to Data etc,
connected most shop features and player UI to Data they need, now must decide how handle combat etc.
### Connect Shop Menus to settlement Enums
finished may need some adjustments like being able to see Gold in the Recruitment tab
also perhaps replace the assets to look nicer, but for now its fine

## 14/12
### Adventurer Generation
Inorder to start making the battle scene I want to first make an adventurer generation system,
for the battle system i need to know what to represent and how.
have set up a system that is fine for now, though i will likely return to it to fine tune it later
### Battle Scene
Began creation of initial battle scene, represented as a UI element i may change my mind later on how to do the system
### Main Scene
experimented a bit with placing the game inside a viewport in the main scene, while it is doable i want to look up more info
on how viewports work before i commit to that, for now the main scene is a basic node thats the parent of the overworld
later i can change this and expermiment more.

## 15/12
### Battle scene and system
added some mockup data to serve as enemies and began scetching on an idea for the battlesystem,
but i am hesitant to say its what i want, will think on it overnight; feeling a bit out of it today anyway.
Beginning work on battle system, but struggling to focus right now.
Mostly focused on the UI so far will attempt to do a theoretical version of the battle system
have started a theoretical version of the battle system using a switch(match in gdscript) inside a while loop, 
however i am unsure how to link it to the player UI, could it be as simple as having a bool that allows the players button presses to work?,
alternatively i could make a simultaneous system where the player and cpu pick their moves and the calculating phase then handles what happens, 
this would make a for a more interesting system but would likely need more work, 
perhaps best done as a seperate branch after making a simpler turnbased mode, that would give me a calculating system to work with,

## 16/12
Continued work on battlesystem, managed to set up a semi functional initiative tracker, 
but after the hassle of setting it up I think I need to reconsider how I handle the data of units in the battle scene,
 currently they are divided into two separate arrays which is fine for figuring out who win and loses, 
but makes getting the data difficult, maybe I should replace them with dictionaries to better access stats, 
however I would need to work out how to resolve duplicate entries;
I have seen people mention giving nodes IDs could be worth investigating in case that offers a practical solution

## 17/12
### Battle Scene
I have been experimenting with two approaches to the battle initiative system based on a eureka moment i had during the evening, in both cases i create a local storage of the stats for the units in battle as that is all the battlescene actually needs to know about, these two approaches both interact with this data to organise the initiative the first is the following:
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
this is shorter than the other but involves hard programming the initiative count which i feel may present issues later on aswell as need me to iterate through every value in the initiative, the other:
V2:
	`var turn_order = {}`
	`for entry in battle_units_data.keys():`
		`turn_order.set(entry, battle_units_data[entry]['stats'].get(Enums.Stats.SPEED))`
	`var initiative_count = turn_order.values()`
	`initiative_count.sort_custom(func(a,b): return a > b)`
	`print(turn_order)`
	`for i in initiative_count:`
		`var active_unit = turn_order.find_key(i)`
		`turn_order.erase(active_unit)`
		`print(active_unit+ ' is active')`
		`#func activate(active_unit)`
	`print(initiative_count)`
involves using the turn order as a dictionary containing only the active units keys and their speed stats and then creates and array of these values before sorting the array and using it to tell the battle scene what unit is active at what time, i could further refine this by making it a dictionary where the keys are the corresponding speed values which would allow me to activate multiple units per step.
Have added a round counter for handling buffs and debuffs.

## 18/12
### Battle Scene
Began working on a targeting system for the battlescene,
in the process of which a thought occured to me,
would making resources to represent the units in battle be worth doing?, 
it could offer a practical way of storing the relevant data for the battlescene
and potentially make it easier to interact with.

I have now created resources to handle the data for the stats,
its already made things easier to work with; 
however i am now struck by a odd bug the Battlescene refuses to be hidden when told to;
consulting with others via the Godot Forums and discord to find a solution.

## 21/12
### Battle Scene
Battle scene as is with multiple while loops is a bit faulty and crashes on testing, so i need to go back to the drawing board and work out a solution to that.
With the created resources i can track if a unit has made a move and have an end turn button for the player which proceeds to the next phase.
struggling to focus on programming today, will try and brainstorm the battlesystem this evening
### Party
changed the data for party slightly to hold a resource which gives me an easier way to access these things;
will likely connect this to the player in the overworld to make for clearer handling of resources. 
may extend this to cover enemies aswell, will also make it easier to make mobile AI parties on the map and allow the player to weaken them on the overworld.
