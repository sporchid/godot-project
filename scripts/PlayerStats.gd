extends Node


var data := {}
var character := {}

var level := 1
var exp := 0

var base_stats := {}
var current_stats := {}
var max_stats := {}

var current_hp := 0

signal hp_changed(current_hp, max_hp)


func _ready():
	load_data()
	initialize_character()


func load_data():
	var file = FileAccess.open("res://json/stats.json", FileAccess.READ)
	if file:
		data = JSON.parse_string(file.get_as_text())
		file.close()


func initialize_character():
	character = data["player_character"]

	level = character["level"]
	exp = character["exp"]

	base_stats = character["default_stats"].duplicate(true)
	max_stats = character["max_stats"].duplicate(true)
	current_stats = base_stats.duplicate(true)

	current_hp = current_stats["HP"]




func get_stat(stat_name: String) -> int:
	return current_stats.get(stat_name, 0)


func modify_stat(stat_name: String, amount: int):
	current_stats[stat_name] = clamp(
		current_stats.get(stat_name, 0) + amount,
		0,
		max_stats.get(stat_name, 999999)
	)


func take_damage(amount: int):
	current_hp = max(current_hp - amount, 0)
	emit_signal("hp_changed", current_hp, current_stats["HP"])
	if current_hp == 0:
		die()


func heal(amount: int):
	current_hp = min(current_hp + amount, current_stats["HP"])
	emit_signal("hp_changed", current_hp, current_stats["HP"])


func die():
	print("Player died")


func add_exp(amount: int):
	exp += amount
	check_level_up()


func check_level_up():
	var exp_table = data["level_up_features"]["exp_needed"]

	while level < character["max_level"]:
		var needed = exp_table[str(level)]
		if exp >= needed:
			exp -= needed
			level_up()
		else:
			break


func level_up():
	level += 1

	var boost = data["level_up_features"]["stat_boost"]
	for stat in boost:
		modify_stat(stat, boost[stat])

	current_hp = current_stats["HP"]
	print("Level up! Now level", level)




