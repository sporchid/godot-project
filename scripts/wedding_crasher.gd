extends CharacterBody2D


@export var enemy_id := "wedding_crasher_knight"

var stats := {}
var current_hp := 0

var damage := 0
var exp_reward := 0

func _ready():
	initialize_enemy()

func initialize_enemy():
	var data = EnemyStats.get_enemy_data(enemy_id)

	stats = data["stats"].duplicate(true)
	current_hp = stats["HP"]

	damage = data.get("damage", 0)
	exp_reward = data.get("exp_reward", 0)


func take_damage(amount: int):
	var reduced = max(amount - stats.get("resistance", 0), 1)
	current_hp -= reduced

	if current_hp <= 0:
		die()


func attack_player():
	var final_damage = max(damage + stats["strength"], 1)
	PlayerStats.take_damage(final_damage)


func die():
	if exp_reward > 0:
		PlayerStats.add_exp(exp_reward)

	queue_free()


