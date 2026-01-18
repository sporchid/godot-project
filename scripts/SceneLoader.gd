extends Node


var current_scene: Node = null
var current_scene_path: String = ""
var player: Node = null
var ui: Node = null
var transition: CanvasLayer = null

func _ready():
	transition = get_node("/root/Transition")

func change_scene(new_scene_path: String, spawn_point_name: String, transfer_player: bool = true) -> void:
	if not transition:
		push_error("Transition node not found!")
		return
	
	await transition.fade_out()
	
	var root = get_node("/root/SceneLoader")
	
	var scene_res = load(new_scene_path)
	if not scene_res:
		push_error("Error loading scene: %s" % new_scene_path)
		return
	
	var new_scene = scene_res.instantiate()
	
	if current_scene and is_instance_valid(current_scene):
		current_scene.queue_free()
	
	root.add_child(new_scene)
	current_scene = new_scene
	current_scene_path = new_scene_path
	
	if transfer_player and player and is_instance_valid(player):
		if player.get_parent():
			player.get_parent().remove_child(player)
		current_scene.add_child(player)
	
	#if ui and is_instance_valid(ui):
		#if ui.get_parent():
			#ui.get_parent().remove_child(ui)
		#current_scene.add_child(ui)
	
	await get_tree().process_frame
	await get_tree().process_frame
	
	_set_player_spawn(spawn_point_name)
	
	await transition.fade_in()
	


func _set_player_spawn(spawn_point_name: String) -> void:
	if not player or not is_instance_valid(player):
		push_error("Player node not found or invalid.")
		return

	var spawn_point = current_scene.get_node_or_null(spawn_point_name)
	if spawn_point:
		player.global_position = spawn_point.global_position
		print("Player spawned at:", spawn_point.global_position)
	else:
		push_warning("Spawn point not found: %s" % spawn_point_name)



func play_player_animation(anim_name: String) -> void:
	if player and is_instance_valid(player):
		var animated_sprite = player.get_node_or_null("AnimatedSprite2D")
		if animated_sprite:
			animated_sprite.play(anim_name)
			print("Playing animation:", anim_name)
		else:
			push_warning("AnimatedSprite2D not found on player.")
	else:
		push_warning("Player node not found or invalid.")

