extends CharacterBody3D
@export var agilidade = 4

@export_group("Player Move")
@onready var SPEED = agilidade + 2
@export var JUMP_VELOCITY = 4.5
@onready var raycast = $Camera/rc_visao

@export_group("Atributos")
@export var vida = 100
@export var forca = 15
var equipamento = 5



func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("pular") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var input_dir := Input.get_vector("andar_esquerda", "andar_direita", "andar_frente", "andar_atras")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
	move_and_slide()
	
	#colisao com raycast
	if raycast.is_colliding():
		if Input.is_action_just_pressed("bater"):
			var colisor = raycast.get_collider()
			if colisor.is_in_group("enemy"):
				if colisor.has_method("receber_dano"):
					var dano = forca + equipamento
					colisor.receber_dano(dano)
					print(forca)
					print(colisor.escudo)
					print(colisor.vida)
					if colisor.vida <= 0:
						print("morreu")
		elif Input.is_action_just_pressed("interagir"):
			var colisor = raycast.get_collider()
			if colisor.is_in_group("dado"):
				colisor.rolar_dado()
				forca = colisor.resultado + forca

@export_group("Camera")
@onready var camera = $Camera
@export var sensibilidade = .015
var max_range = deg_to_rad(30)
var min_range = deg_to_rad(-45)

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x * sensibilidade)
		camera.rotate_x(-event.relative.y * sensibilidade)
		camera.rotation.x = clamp(camera.rotation.x,min_range,max_range )
