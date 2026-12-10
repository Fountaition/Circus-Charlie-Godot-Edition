extends CharacterBody2D


@export var speed = 400.0
@export var jump_velocity = -500.0

@onready var anim_charlie = $Charlie
@onready var anim_lion = $Lion


#Pega a gravidade padrão do projeto
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")


func get_input():
	var input_direction = Input.get_axis("Move_Left", "Move_Right")
	velocity.x = input_direction * speed

	#Pulo caso esteja no chão
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = jump_velocity

func _physics_process(delta):
	#Adiciona gravidade caso não esteja no chão
	if(not is_on_floor()):
		velocity.y += gravity * delta #Delta transforma os frames em segundos, para não haver diferença em FPS diferente

	get_input()
	move_and_slide()

func _process(delta):
	animation()

func animation():
	if (velocity.x > 0):
		anim_charlie.flip_h = false
		anim_lion.flip_h = false
		anim_charlie.play("Run")
		anim_lion.play("Run")
	elif(velocity.x < 0):
		anim_charlie.flip_h = true
		anim_lion.flip_h = true
		anim_lion.play("Run")
		anim_charlie.play("Run")
	else:
		anim_charlie.play("Idle")
		anim_lion.play("Idle")

	if (!is_on_floor()):
		anim_lion.play("Jump")
		
