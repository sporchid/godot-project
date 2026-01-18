extends CharacterBody2D


@onready var hitbox := $hitbox
@onready var hitbox_shape := $hitbox/CollisionShape2D

@export var speed := 300.0
@export var gravity := 1000.0
@export var jump_force := 500.0
@export var max_jump_count := 2

@export var dodge_speed := 400.0
@export var dodge_time := 0.2

@export var attack_time := 0.25
@export var heal_time := 0.6

@onready var health_bar = $elly_ui/health_bar


enum PlayerState {
	IDLE,
	RUN,
	JUMP,
	FALL,
	DODGE,
	ATTACK,
	HEAL
}

var state : PlayerState = PlayerState.IDLE
var jump_count := 0
var dodge_timer := 0.0
var facing_right := true

var attack_timer := 0.0
var heal_timer := 0.0

@onready var sprite := $AnimatedSprite2D



func _ready():
	SceneLoader.player = self
	
	hitbox_shape.disabled = true
	
	Transition.hide()
	
	PlayerStats.hp_changed.connect(update_health_bar)
	update_health_bar(PlayerStats.current_hp, PlayerStats.get_stat("HP"))


func _physics_process(delta):
	apply_gravity(delta)
	handle_input(delta)
	handle_state(delta)
	update_animation()
	move_and_slide()
	


func apply_gravity(delta):
	if not is_on_floor():
		velocity.y += gravity * delta
	else:
		jump_count = 0


func update_health_bar(current_hp, max_hp):
	health_bar.max_value = max_hp
	health_bar.value = current_hp


func handle_input(delta):
	if state in [PlayerState.DODGE, PlayerState.ATTACK, PlayerState.HEAL]:
		return

	var direction := Input.get_axis("ui_left", "ui_right")
	velocity.x = direction * speed

	if direction != 0:
		facing_right = direction > 0

	if Input.is_action_just_pressed("jump") and jump_count < max_jump_count:
		jump()

	if Input.is_action_just_pressed("dodge"):
		start_dodge()
	
	if Input.is_action_just_pressed("attack"):
		start_attack()

	if Input.is_action_just_pressed("heal"):
		start_heal()


func jump():
	velocity.y = -jump_force
	jump_count += 1
	state = PlayerState.JUMP



func handle_state(delta):
	match state:
		PlayerState.DODGE:
			dodge_timer -= delta
			if dodge_timer <= 0:
				state = PlayerState.IDLE

		PlayerState.ATTACK:
			attack_timer -= delta
			if attack_timer <= 0:
				state = PlayerState.IDLE

		PlayerState.HEAL:
			heal_timer -= delta
			if heal_timer <= 0:
				state = PlayerState.IDLE

		_:
			if not is_on_floor():
				state = PlayerState.JUMP if velocity.y < 0 else PlayerState.FALL
			elif abs(velocity.x) > 0:
				state = PlayerState.RUN
			else:
				state = PlayerState.IDLE


func start_dodge():
	state = PlayerState.DODGE
	dodge_timer = dodge_time
	
	var bonus = PlayerStats.get_stat("wisdom") * 1.5
	velocity.x = (dodge_speed + bonus) * (1 if facing_right else -1)
	velocity.y = 0


func get_attack_damage() -> int:
	var base = PlayerStats.character["base_shovel_damage"]
	var strength = PlayerStats.get_stat("strength")
	return base + strength


func start_attack():
	state = PlayerState.ATTACK
	attack_timer = attack_time
	velocity = Vector2.ZERO
	enable_hitbox()


func enable_hitbox():
	hitbox_shape.disabled = false
	await get_tree().create_timer(attack_time * 0.5).timeout
	hitbox_shape.disabled = true


func start_heal():
	state = PlayerState.HEAL
	heal_timer = heal_time
	velocity = Vector2.ZERO
	
	perform_heal()


func perform_heal():
	var heal_amount = PlayerStats.get_stat("wisdom") * 2
	PlayerStats.heal(heal_amount)
	print("Elly restored ", heal_amount)
	


func update_animation():
	sprite.flip_h = facing_right

	match state:
		PlayerState.IDLE:
			sprite.play("idle_dream")
		PlayerState.RUN:
			sprite.play("run_dream")
		PlayerState.JUMP:
			sprite.play("jump_dream")
		PlayerState.FALL:
			sprite.play("fall_dream")
		PlayerState.DODGE:
			sprite.play("dodge_dream")
		PlayerState.ATTACK:
			sprite.play("attack_01_dream")
		PlayerState.HEAL:
			sprite.play("heal_dream")



func _on_hitbox_area_entered(area):
	if area.is_in_group("enemy_hurtbox"):
		var enemy = area.get_parent()
		if enemy.has_method("take_damage"):
			enemy.take_damage(get_attack_damage())



