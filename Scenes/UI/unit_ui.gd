extends Button

@export var units_resource: UnitResource
var unit_position
var enemy_unit: bool
var current_hp: int
var max_hp: int
var current_exp: int
var exp_to_level: int

signal selected(target)


func setup(character: String, battle_position: String, is_enemy: bool, parent: Control, resource: UnitResource):
	units_resource = resource
	if units_resource == null:
		units_resource = UnitResource.new()
		units_resource.setup(is_enemy, character)
	unit_position = battle_position
	enemy_unit = is_enemy
	update_values()
	connect('selected', parent.unit_targeted)

func update_values():
	$VBoxContainer/Healthbar.max_value = units_resource.max_hitpoints
	$VBoxContainer/Healthbar.value = units_resource.hitpoints
	if enemy_unit == false:
		$VBoxContainer/ExpBar.value = units_resource.exp_points
	else:
		$VBoxContainer/ExpBar.hide()

func check_hp():
	if units_resource.hitpoints <= 0:
		units_resource.defeated = true
		return false
	else: return true

func attacked(attack_power:int):
	units_resource.calculate_damage(attack_power)
	update_values()

func _on_toggled(toggled_on: bool) -> void:
	selected.emit(self, unit_position, toggled_on)
