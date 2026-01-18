extends Control



func _ready():
	Transition.hide()


func _on_press_to_continue_pressed():
	SceneLoader.change_scene("res://scenes/ui_scenes/main_menu.tscn", "Marker2D", false)
	hide()
