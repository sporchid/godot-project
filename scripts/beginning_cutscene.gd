extends Node2D




func _ready():
	$cutscene_camera.make_current()
	
	Transition.hide()
	
	await get_tree().create_timer(3.0).timeout
	
	cutscene()



func cutscene():
	$AnimationPlayer.play("church_01_fadein")
	
	$Watercolor01.show()
	$Watercolor02.show()
	$Watercolor03.show()
	$Watercolor04.show()
	
	await get_tree().create_timer(5.0).timeout
	
	$AnimationPlayer.play("camera_pan_down")
	await get_tree().create_timer(7.0).timeout
	
	$church_01.hide()
	$stairs_01.hide()
	$stairs_02.hide()
	$elly_01.hide()
	
	$mountains_01.show()
	$elly_02.show()
	
	await get_tree().create_timer(8.0).timeout
	
	$elly_02.hide()
	
	$stairs_03.show()
	$stairs_04.show()
	$stairs_05.show()
	$elly_03.show()
	
	$AnimationPlayer.play("go_upstairs")
	await get_tree().create_timer(3.0).timeout
	
	$stairs_03.hide()
	$stairs_04.hide()
	$stairs_05.hide()
	$elly_03.hide()
	
	$mountains_01.hide()
	$mountains_02.hide()
	
	$church_02.show()
	$elly_04.show()
	$stairs_01.show()
	$stairs_02.show()
	
	$AnimationPlayer.play("pan_out_02")
	await get_tree().create_timer(7.0).timeout
	
	$AnimationPlayer.play("fade_out_scene")
	await get_tree().create_timer(3.0).timeout
	
	SceneLoader.change_scene("res://scenes/setting_scenes/dream_church.tscn", "start_point", false)
	









