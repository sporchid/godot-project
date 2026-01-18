extends Control




func _ready():
	Transition.hide()


#start a new game
func _on_new_game_pressed():
	SceneLoader.change_scene("res://scenes/ui_scenes/beginning_cutscene.tscn", "Marker2D", false)
