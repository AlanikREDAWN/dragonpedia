#extends CharacterBody2D
#
#
#const SPEED = 300.0
#const JUMP_VELOCITY = -400.0
#
#
#func _physics_process(delta: float) -> void:
	## Add the gravity.
	#if not is_on_floor():
		#velocity += get_gravity() * delta
#
	## Handle jump.
	#if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		#velocity.y = JUMP_VELOCITY
#
	## Get the input direction and handle the movement/deceleration.
	## As good practice, you should replace UI actions with custom gameplay actions.
	#var direction := Input.get_axis("ui_left", "ui_right")
	#if direction:
		#velocity.x = direction * SPEED
	#else:
		#velocity.x = move_toward(velocity.x, 0, SPEED)
#
	#move_and_slide()

extends CharacterBody2D

const SPEED = 200.0
const JUMP_VELOCITY = -400.0
var speed_x = 200
var speed_y = 100
var target_position = null
var move_threshold = 1
var jumpspeed : float = 128
var gravity : float = 9.81
var vertical_velocity : float = 0

func player_movement(delta):
	#if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		#target_position = get_global_mouse_position()
	
	#if target_position != null:
		#var direction = (target_position - global_position).normalized()
		#var distance = global_position.distance_to(target_position)
		#
		#print(direction)
		#
		#if distance < move_threshold:
			#target_position = null
			#$AnimatedSprite2D.play("player_idle_front")
			#velocity.x = 0
			#velocity.y = 0
		#else:
			#velocity.x = direction.x * speed_x
			#velocity.y = direction.y * speed_y
			#
			#if abs(direction.x) > abs(direction.y):
				#if direction.x > 0:
					#$AnimatedSprite2D.flip_h = true
					#$AnimatedSprite2D.play("player_walk_half_up")
				#else:
					#$AnimatedSprite2D.flip_h = false
					#$AnimatedSprite2D.play("player_walk_half_down")
			#else:
				#if direction.y > 0:
					#$AnimatedSprite2D.flip_h = false
					#$AnimatedSprite2D.play("player_walk_half_up")
				#else:
					#$AnimatedSprite2D.flip_h = true
					#$AnimatedSprite2D.play("player_idle_half_down")
			#
	
	#else:
	if Input.is_action_pressed("right"):
		#$AnimatedSprite2D.flip_h = true
		#$AnimatedSprite2D.play("player_walk_half_up")
		#velocity.x = speed_x
		#velocity.y = -speed_y
		$AnimatedSprite2D.flip_h = true
		$AnimatedSprite2D.play("player_walk_side")
		velocity.x = speed_x
	elif Input.is_action_just_released("right"):
		$AnimatedSprite2D.flip_h = true
		$AnimatedSprite2D.play("player_idle_side")
		velocity.x = 0
		velocity.y = 0
	elif Input.is_action_pressed("left"):
		$AnimatedSprite2D.flip_h = false
		$AnimatedSprite2D.play("player_walk_side")
		velocity.x = -speed_x
	elif Input.is_action_just_released("left"):
		$AnimatedSprite2D.flip_h = false
		$AnimatedSprite2D.play("player_idle_side")
		velocity.x = 0
		velocity.y = 0
	
	if not is_on_floor():
		#if Global.gravity_flipped == false:
		velocity += get_gravity() * delta
	if Input.is_action_just_pressed("jump") and is_on_floor():
		#if Global.gravity_flipped == false:
		velocity.y = JUMP_VELOCITY
		#if Input.is_action_just_pressed("ui_up"):
			#vertical_velocity = -jumpspeed
		#else:
			#vertical_velocity += gravity * delta
		#$AnimatedSprite2D.flip_h = false
		$AnimatedSprite2D.play("player_idle_front")
		#velocity.x = -speed_x
		#velocity.y = speed_y
	#elif Input.is_action_just_released("ui_up"):
		##$AnimatedSprite2D.flip_h = false
		#$AnimatedSprite2D.play("player_idle_half_up")
		#velocity.x = 0
		#velocity.y = 0
	#elif Input.is_action_pressed("ui_down"):
		#$AnimatedSprite2D.flip_h = true
		#$AnimatedSprite2D.play("player_walk_half_down")
		#velocity.x = speed_x
		#velocity.y = speed_y
	#elif Input.is_action_just_released("ui_down"):
		#$AnimatedSprite2D.flip_h = true
		#$AnimatedSprite2D.play("player_idle_half_down")
		#velocity.x = 0
		#velocity.y = 0
	#else:
		#$AnimatedSprite2D.flip_h = false
		#$AnimatedSprite2D.play("player_idle_back")
		
		
	move_and_slide()
	#move_and_collide(vertical_velocity)
	
func _physics_process(delta: float) -> void:
	player_movement(delta)
	
	
func _ready() -> void:
	$HandAnchor/ice/ice/iceCollision/CollisionShape2D.disabled = true

var element = null

func _process(delta: float) -> void:
	if element == null:
		if Input.is_action_pressed("fire"):
			$HandAnchor/fire.visible = true
			element = "fire"

		if Input.is_action_pressed("ice"):
			$HandAnchor/ice.visible = true
			$HandAnchor/ice/ice/iceCollision/CollisionShape2D.disabled = false
			element = "ice"

			
	if Input.is_action_just_released("fire"):
		$HandAnchor/fire.visible = false
		element = null
	if Input.is_action_just_released("ice"):
		$HandAnchor/ice.visible = false
		$HandAnchor/ice/ice/iceCollision/CollisionShape2D.disabled = true
		element = null
