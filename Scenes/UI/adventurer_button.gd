extends Button

var added_adventurer_name : String
var added_adventurer: Dictionary
var hire_price: int = 0

signal adventurer_hired(adventurer)

func setup(adventurer_for_hire, parent):
	added_adventurer_name = adventurer_for_hire
	added_adventurer= Data.available_adventurers[adventurer_for_hire] 
	connect("adventurer_hired", parent.update)



func _on_pressed() -> void:
	Data.available_adventurers.erase(added_adventurer_name)
	Data.change_party(Data.current_party, added_adventurer_name, added_adventurer, hire_price)
	adventurer_hired.emit()
