extends StaticBody3D
@export_group("Atributos")
@export var vida = 100
@export var dureza = 10
@onready var escudo = vida + dureza
func receber_dano(dano_recebido: int):
	
	var dano_real = dano_recebido - dureza
	
	if escudo > 0:
		if dano_real >= escudo:
			dano_real -= escudo
	elif (dano_real <= 0):
		print("muito duro mano")
	else:
		escudo = dano_real
		dano_real = 0
	
	if  dano_real > 0:
		vida -= dano_real
		
	if vida <= 0:
		queue_free()
		


		
func _ready() -> void:
	add_to_group("enemy")
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
