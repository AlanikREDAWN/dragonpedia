extends CharacterBody2D

var speed_x = 200
var speed_y = 100
var target_position = null
var move_threshold = 1

func player_movement(delta):
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		target_position = get_global_mouse_position()
	
	if target_position != null:
		var direction = (target_position - global_position).normalized()
		var distance = global_position.distance_to(target_position)
		
		print(direction)
		
		if distance < move_threshold:
			target_position = null
			$AnimatedSprite2D.play("player_idle_front")
			velocity.x = 0
			velocity.y = 0
		else:
			velocity.x = direction.x * speed_x
			velocity.y = direction.y * speed_y
			
			if abs(direction.x) > abs(direction.y):
				if direction.x > 0:
					$AnimatedSprite2D.flip_h = true
					$AnimatedSprite2D.play("player_walk_half_up")
				else:
					$AnimatedSprite2D.flip_h = false
					$AnimatedSprite2D.play("player_walk_half_down")
			else:
				if direction.y > 0:
					$AnimatedSprite2D.flip_h = false
					$AnimatedSprite2D.play("player_walk_half_up")
				else:
					$AnimatedSprite2D.flip_h = true
					$AnimatedSprite2D.play("player_idle_half_down")
			
	
	else:
		if Input.is_action_pressed("ui_right"):
			$AnimatedSprite2D.flip_h = true
			$AnimatedSprite2D.play("player_walk_half_up")
			velocity.x = speed_x
			velocity.y = -speed_y
		elif Input.is_action_just_released("ui_right"):
			$AnimatedSprite2D.flip_h = true
			$AnimatedSprite2D.play("player_idle_half_up")
			velocity.x = 0
			velocity.y = 0
		elif Input.is_action_pressed("ui_left"):
			$AnimatedSprite2D.flip_h = false
			$AnimatedSprite2D.play("player_walk_half_down")
			velocity.x = -speed_x
			velocity.y = speed_y
		elif Input.is_action_just_released("ui_left"):
			$AnimatedSprite2D.flip_h = false
			$AnimatedSprite2D.play("player_idle_half_down")
			velocity.x = 0
			velocity.y = 0
		elif Input.is_action_pressed("ui_up"):
			$AnimatedSprite2D.flip_h = false
			$AnimatedSprite2D.play("player_walk_half_up")
			velocity.x = -speed_x
			velocity.y = -speed_y
		elif Input.is_action_just_released("ui_up"):
			$AnimatedSprite2D.flip_h = false
			$AnimatedSprite2D.play("player_idle_half_up")
			velocity.x = 0
			velocity.y = 0
		elif Input.is_action_pressed("ui_down"):
			$AnimatedSprite2D.flip_h = true
			$AnimatedSprite2D.play("player_walk_half_down")
			velocity.x = speed_x
			velocity.y = speed_y
		elif Input.is_action_just_released("ui_down"):
			$AnimatedSprite2D.flip_h = true
			$AnimatedSprite2D.play("player_idle_half_down")
			velocity.x = 0
			velocity.y = 0
	#else:
		#$AnimatedSprite2D.flip_h = false
		#$AnimatedSprite2D.play("player_idle_back")
		
		
	move_and_slide()
	
func _physics_process(delta: float) -> void:
	player_movement(delta)
	
	
func _ready() -> void:
	pass



func _process(delta: float) -> void:
	pass
