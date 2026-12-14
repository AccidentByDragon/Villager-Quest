extends Panel

var icon = Texture2D
var stats = {

}
var wage: int

func setup(new_adventurer):
	icon = Data.current_party[new_adventurer]['icon']
	stats = Data.current_party[new_adventurer]['stats']
	wage = Data.current_party[new_adventurer]['wage']
	$VBoxContainer/Adventurer_Image.texture = icon
	$VBoxContainer/Attack_stat.text = 'Attack: ' + str(stats[Enums.Stats.ATTACK])
	$VBoxContainer/Defense_stat.text = 'Defense: ' + str(stats[Enums.Stats.DEFENSE])
	$VBoxContainer/HP_stat.text = 'Hitpoints: ' +str(stats[Enums.Stats.HITPOINTS])
	$VBoxContainer/Magic_stat.text = 'Magic: ' +str(stats[Enums.Stats.MAGIC])
	$VBoxContainer/Speed_stat.text = 'Speed: ' +str(stats[Enums.Stats.SPEED])
	$VBoxContainer/Wage_label.text = 'Wage: ' +str(wage) + ' Gold'
