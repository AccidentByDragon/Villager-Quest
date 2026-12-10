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
Began process of connecting settlement shops to UI, but have stumbled upon an issue on how to sort out the settlement information, not a hard issue to solve just a necessary one
