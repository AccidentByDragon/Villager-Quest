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
