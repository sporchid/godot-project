extends CanvasLayer


func fade_out(color:= Color(0, 0, 0, 1), duration:= 1.5):
	visible = true
	$FadeRect.color = color
	$FadeRect.modulate.a = 0
	
	var fade_tween = get_tree().create_tween()
	fade_tween.tween_property($FadeRect, "modulate:a", 1.0, duration)
	await fade_tween.finished
	

func fade_in(duration := 1.0) -> void:
	var fade_tween = get_tree().create_tween()
	fade_tween.tween_property($FadeRect, "modulate:a", 0.0, duration)
	await fade_tween.finished
	
	visible = false


func transition_to_scene(target_scene: String, color := Color(0, 0, 0, 1), duration := 1.0) -> void:
	await fade_out(color, duration)
	
	get_tree().change_scene_to_file(target_scene)
	
	await get_tree().process_frame
	await get_tree().process_frame
	
	await fade_in(duration)

