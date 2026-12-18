extends Button

var added_adventurer_name : String
var added_adventurer: Dictionary
var hire_price: int = 0
var wage: int

signal adventurer_hired(adventurer)

func setup(adventurer_for_hire, parent):
	added_adventurer_name = adventurer_for_hire
	$VBoxContainer/Name_label.text = added_adventurer_name
	added_adventurer= Data.available_adventurers[adventurer_for_hire] 
	hire_price = added_adventurer.get('cost')
	wage = added_adventurer.get('wage')
	$VBoxContainer/Cost_label.text = str(hire_price) + ' Gold'
	$VBoxContainer/Wage_label.text = str(wage) + ' Gold'
	for key in added_adventurer['stats']:
		$VBoxContainer/Stats_display.text = $VBoxContainer/Stats_display.text +' '+ Data.STATS_DATA[key] + ': ' + str(added_adventurer['stats'][key])
	connect("adventurer_hired", parent.update)



func _on_pressed() -> void:
	Data.available_adventurers.erase(added_adventurer_name)
	Data.change_party(Data.current_party, added_adventurer_name, added_adventurer, hire_price)
	adventurer_hired.emit()
	#now that we are using resources the player heros should be made here
