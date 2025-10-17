extends CharacterBody2D
	
#@export var speed : 300
@export var move_speed : float = 200
@export var acceleration : float = 50
@export var braking : float = 50
@export var gravity : float = 500
@export var jump_force = 280

var move_input : float

@onready var sprite : AnimatedSprite2D = $AnimatedSprite2D
@onready var anim : AnimatedSprite2D = $AnimatedSprite2D

func  _physics_process(delta):
	
	if not is_on_floor():
		velocity.y += gravity * delta
	
	move_input = Input.get_axis("move_left", "move_right")
	
	if move_input != 0:
		velocity.x = lerp(velocity.x, move_input * move_speed, acceleration * delta)
	else:
		velocity.x = lerp(velocity.x, 0.0, braking * delta)
	
	if Input.is_action_pressed("jump") and is_on_floor():
		velocity.y = -jump_force
	
	move_and_slide()
	
func _process(delta):
	if velocity.x != 0:
		sprite.flip_h = velocity.x < 0.0
	_manage_animation()
func _manage_animation ():
	if not is_on_floor():
		anim.play("Jump")
	elif move_input != 0:
		anim.play("Run")
	else:
		anim.play("Idle")
		
	#if is_on_floor():
	#	if Input.get_axis("move_left", "move_right") < 0 : 
	#		_animated_sprite.play("Run")
	#	else: 
	#		_animated_sprite.play("Idle")
	






#@export var spawnPos = self.position

#@onready var parent = get_parent()
	#animation
#func _process(_delta):
#	if !is_on_floor():
#		if Input.is_action_pressed("jump"):
#			_animated_sprite.play("Jump")
#	
#	if is_on_floor():
#		if Input.is_action_pressed("move_right") or Input.is_action_pressed("move_left"):
#			_animated_sprite.play("Run")
#		else: 
#			_animated_sprite.play("Idle")
#	
#
#
#func _physics_process(_delta):
#	
#	if !is_on_floor():
#		velocity.y += gravity
#		if velocity.y > 1000:
#			velocity.y = 1000
#			
#	if Input.is_action_just_pressed("jump"):
#		if is_on_floor():
#			velocity.y = -jump_force
#			
#	var horizontal_direction = Input.get_axis("move_left", "move_right")
#	velocity.x = 300 * horizontal_direction
#	move_and_slide()
#	
#	if velocity.x < 0:
#		_animated_sprite.flip_h = true
#	elif velocity.x > 0:
#		_animated_sprite.flip_h = false
