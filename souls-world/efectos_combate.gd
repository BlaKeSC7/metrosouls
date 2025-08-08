extends Node2D

@onready var pantalla_danio = $PantallaDanio
@onready var particulas_ataque = $ParticulasAtaque
@onready var particulas_dash = $ParticulasDash
@onready var particulas_muerte = $ParticulasMuerte

var jugador = null

func _ready():
	# Buscar el jugador
	jugador = get_tree().get_first_node_in_group("jugador")
	if not jugador:
		jugador = get_tree().get_first_node_in_group("Player")
	
	# Configurar pantalla de daño
	if pantalla_danio:
		pantalla_danio.modulate = Color(1, 0, 0, 0)  # Rojo transparente
		pantalla_danio.visible = false
	
	# Configurar partículas
	configurar_particulas()

func configurar_particulas():
	# Configurar partículas de ataque
	if particulas_ataque:
		particulas_ataque.emitting = false
		particulas_ataque.amount = 20
		particulas_ataque.lifetime = 0.5
		particulas_ataque.initial_velocity_min = 50
		particulas_ataque.initial_velocity_max = 100
	
	# Configurar partículas de dash
	if particulas_dash:
		particulas_dash.emitting = false
		particulas_dash.amount = 30
		particulas_dash.lifetime = 0.3
		particulas_dash.initial_velocity_min = 30
		particulas_dash.initial_velocity_max = 60
	
	# Configurar partículas de muerte
	if particulas_muerte:
		particulas_muerte.emitting = false
		particulas_muerte.amount = 50
		particulas_muerte.lifetime = 1.0
		particulas_muerte.initial_velocity_min = 100
		particulas_muerte.initial_velocity_max = 200

func efecto_danio_jugador():
	if not pantalla_danio:
		return
	
	# Mostrar pantalla de daño
	pantalla_danio.visible = true
	pantalla_danio.modulate = Color(1, 0, 0, 0.3)  # Rojo semi-transparente
	
	# Animación de fade out
	var tween = create_tween()
	tween.tween_property(pantalla_danio, "modulate", Color(1, 0, 0, 0), 0.5)
	
	await tween.finished
	pantalla_danio.visible = false

func efecto_ataque(posicion: Vector2, direccion: Vector2):
	if not particulas_ataque:
		return
	
	# Posicionar partículas en la dirección del ataque
	particulas_ataque.global_position = posicion
	particulas_ataque.direction = direccion
	
	# Emitir partículas
	particulas_ataque.emitting = true
	
	# Detener después de un tiempo
	await get_tree().create_timer(0.5).timeout
	particulas_ataque.emitting = false

func efecto_dash(posicion: Vector2, direccion: Vector2):
	if not particulas_dash:
		return
	
	# Posicionar partículas detrás del jugador
	particulas_dash.global_position = posicion - direccion * 20
	particulas_dash.direction = -direccion  # Partículas en dirección opuesta
	
	# Emitir partículas
	particulas_dash.emitting = true
	
	# Detener después de un tiempo
	await get_tree().create_timer(0.3).timeout
	particulas_dash.emitting = false

func efecto_muerte_enemigo(posicion: Vector2):
	if not particulas_muerte:
		return
	
	# Posicionar partículas en la posición del enemigo
	particulas_muerte.global_position = posicion
	
	# Emitir partículas
	particulas_muerte.emitting = true
	
	# Detener después de un tiempo
	await get_tree().create_timer(1.0).timeout
	particulas_muerte.emitting = false

func efecto_critico(posicion: Vector2):
	# Crear un efecto de texto flotante
	var label_critico = Label.new()
	label_critico.text = "¡CRÍTICO!"
	label_critico.add_theme_font_size_override("font_size", 20)
	label_critico.add_theme_color_override("font_color", Color.YELLOW)
	label_critico.global_position = posicion
	
	add_child(label_critico)
	
	# Animación de movimiento hacia arriba
	var tween = create_tween()
	tween.parallel().tween_property(label_critico, "global_position:y", posicion.y - 50, 1.0)
	tween.parallel().tween_property(label_critico, "modulate:a", 0, 1.0)
	
	await tween.finished
	label_critico.queue_free()

func efecto_esquiva(posicion: Vector2):
	# Crear un efecto de "ESQUIVA"
	var label_esquiva = Label.new()
	label_esquiva.text = "ESQUIVA"
	label_esquiva.add_theme_font_size_override("font_size", 16)
	label_esquiva.add_theme_color_override("font_color", Color.CYAN)
	label_esquiva.global_position = posicion
	
	add_child(label_esquiva)
	
	# Animación de movimiento hacia arriba
	var tween = create_tween()
	tween.parallel().tween_property(label_esquiva, "global_position:y", posicion.y - 30, 0.8)
	tween.parallel().tween_property(label_esquiva, "modulate:a", 0, 0.8)
	
	await tween.finished
	label_esquiva.queue_free()

func efecto_parpadeo(nodo: Node2D, duracion: float = 0.5):
	# Efecto de parpadeo para indicar invulnerabilidad
	var tween = create_tween()
	var color_original = nodo.modulate
	
	for i in range(int(duracion * 10)):  # 10 parpadeos por segundo
		tween.tween_property(nodo, "modulate", Color(1, 1, 1, 0.3), 0.05)
		tween.tween_property(nodo, "modulate", color_original, 0.05)
	
	await tween.finished

func efecto_impacto(posicion: Vector2):
	# Crear un efecto de impacto visual
	var sprite_impacto = Sprite2D.new()
	# Aquí podrías cargar una textura de impacto
	# sprite_impacto.texture = preload("res://assets/impacto.png")
	sprite_impacto.global_position = posicion
	sprite_impacto.scale = Vector2(0.5, 0.5)
	
	add_child(sprite_impacto)
	
	# Animación de escala y fade
	var tween = create_tween()
	tween.parallel().tween_property(sprite_impacto, "scale", Vector2(1.5, 1.5), 0.3)
	tween.parallel().tween_property(sprite_impacto, "modulate:a", 0, 0.3)
	
	await tween.finished
	sprite_impacto.queue_free()

# Función para conectar señales del jugador
func conectar_jugador():
	if not jugador:
		return
	
	# Conectar señales si existen
	if jugador.has_signal("danio_recibido"):
		jugador.danio_recibido.connect(efecto_danio_jugador)
	
	if jugador.has_signal("ataque_realizado"):
		jugador.ataque_realizado.connect(efecto_ataque)
	
	if jugador.has_signal("dash_realizado"):
		jugador.dash_realizado.connect(efecto_dash)
