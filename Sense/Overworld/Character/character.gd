extends CharacterBody2D

@onready var ray_cast : RayCast2D = $RayCast2D
@export var menu : Array[Node]

var SPEED : float = 120.0

var moving : bool = true

func _process(delta: float) -> void:
	_check_started()
	collid_action()

func _physics_process(delta: float) -> void:
	if !moving:
		return
	
	process_move(delta)

func process_move(delta: float) -> void:
	var direction = Input.get_vector("left","right","up","down")
	if direction:
		velocity = direction * SPEED
		ray_cast.target_position = direction * 25
	elif direction.is_zero_approx():
		velocity = Vector2.ZERO
	else:
		velocity = Vector2.ZERO
	
	if Input.is_action_pressed("shift"):
		SPEED = 250.0
	else:
		SPEED = 120.0
	
	
	move_and_slide()

func _check_started():
	for child : Node in menu:
		if child.has_method("_get_started"):
			var _started_value = child.call("_get_started")
			if _started_value:
				moving = false
				print("moving false")

func collid_action():
	var collider = ray_cast.get_collider()
	if collider is OverworldObject:
		collider.call("_on_player_action")
