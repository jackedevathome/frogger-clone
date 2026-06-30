extends CharacterBody2D

const TILE_SIZE = 32

func _ready() -> void:
	position = Vector2(16*25, 16*35)

func _physics_process(delta: float) -> void:
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	if Input.is_action_just_pressed("move_down") or Input.is_action_just_pressed("move_up") \
	 or Input.is_action_just_pressed("move_left") or Input.is_action_just_pressed("move_right"):
		position += direction * TILE_SIZE
