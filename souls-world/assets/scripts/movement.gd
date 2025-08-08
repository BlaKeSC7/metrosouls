extends CharacterBody2D

@onready var sprite := $AnimatedSprite2D
@export var velocidad := 100

func _physics_process(delta):
	var direccion = Vector2.ZERO

	if Input.is_action_pressed("ui_right"):
		direccion.x += 1
	if Input.is_action_pressed("ui_left"):
		direccion.x -= 1
	if Input.is_action_pressed("ui_down"):
		direccion.y += 1
	if Input.is_action_pressed("ui_up"):
		direccion.y -= 1

	direccion = direccion.normalized()
	velocity = direccion * velocidad
	move_and_slide()

	# Mostrar animación según dirección
	if direccion != Vector2.ZERO:
		if direccion.y > 0:
			sprite.play("caminar_abajo")
			sprite.flip_h = false
		elif direccion.y < 0:
			sprite.play("caminar_arriba")
			sprite.flip_h = false
		elif direccion.x > 0:
			sprite.play("caminar_derecha")
			sprite.flip_h = false
		elif direccion.x < 0:
			sprite.play("caminar_derecha")
			sprite.flip_h = true  # Voltear horizontal para simular izquierda
	else:
		sprite.stop()
