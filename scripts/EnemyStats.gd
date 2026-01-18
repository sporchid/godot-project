extends Node


var enemies := {}

func _ready():
	load_data()

func load_data():
	var file = FileAccess.open("res://json/stats_enemy.json", FileAccess.READ)
	if file:
		enemies = JSON.parse_string(file.get_as_text())["enemies"]
		file.close()
		print("Enemy data loaded")

func get_enemy_data(enemy_id: String) -> Dictionary:
	return enemies.get(enemy_id, {})
