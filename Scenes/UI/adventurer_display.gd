extends Panel

var icon = Texture2D
var stats = {

}


func setup(new_adventurer):
	icon = Data.current_party[new_adventurer]['icon']
	stats = Data.current_party[new_adventurer]['stats']
	$VBoxContainer/Adventurer_Image.texture = icon
	$VBoxContainer/Attack_stat.text = str(stats[Enums.Stats.ATTACK])
	$VBoxContainer/Defense_stat.text = str(stats[Enums.Stats.DEFENSE])
	$VBoxContainer/HP_stat.text = str(stats[Enums.Stats.HITPOINTS])
	$VBoxContainer/Magic_stat.text = str(stats[Enums.Stats.MAGIC])
	$VBoxContainer/Speed_stat.text = str(stats[Enums.Stats.SPEED])
