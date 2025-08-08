extends Node2D

@onready var anim = $AnimationPlayer
var jugador_cerca = false
var abierto = false

func _ready():
	anim.play("cerrado")

func _process(delta):
	if jugador_cerca and not abierto and Input.is_action_just_pressed("interactuar"):
		abrir_cofre()

func abrir_cofre():
	abierto = true
	anim.play("abierto")
	# Aquí puedes añadir lógica para dar ítems al jugador
	print("¡Has abierto el cofre!")

func _on_Area2D_body_entered(body):
	if body.name == "Jugador":
		jugador_cerca = true

func _on_Area2D_body_exited(body):
	if body.name == "Jugador":
		jugador_cerca = false
