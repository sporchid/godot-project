extends Node


var stats_data = {}
var can_boost := false


func _ready():
	load_data("res://json/stats.json")
	


func load_data(path: String):
	var file = FileAccess.open(path, FileAccess.READ)
	if file:
		var content = file.get_as_text()
		stats_data = JSON.parse_string(content)
		file.close()
		
	else:
		print("No file found!")











