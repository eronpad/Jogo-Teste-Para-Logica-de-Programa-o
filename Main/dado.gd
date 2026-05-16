extends StaticBody3D
var resultado = 0
var gerador = RandomNumberGenerator.new()

func rolar_dado():
	resultado =+ 10
	#resultado = (randi() % 6) + 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group("dado")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
