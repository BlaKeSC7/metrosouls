extends Node2D

@export var enemigo_scene: PackedScene
@export var max_enemigos := 5
@export var tiempo_respawn := 10.0

@onready var timer_respawn = $TimerRespawn

var enemigos_activos = []
var posiciones_spawn = []
var enemigos_muertos = 0

func _ready():
	# Configurar timer de respawn
	if timer_respawn:
		timer_respawn.wait_time = tiempo_respawn
		timer_respawn.timeout.connect(_on_timer_respawn_timeout)
	
	# Definir posiciones de spawn (puedes ajustar estas coordenadas)
	posiciones_spawn = [
		Vector2(200, 200),
		Vector2(400, 150),
		Vector2(300, 350),
		Vector2(500, 300),
		Vector2(150, 400),
		Vector2(450, 450),
		Vector2(250, 100),
		Vector2(350, 500)
	]
	
	# Generar enemigos iniciales
	generar_enemigos_iniciales()

func generar_enemigos_iniciales():
	for i in range(min(max_enemigos, posiciones_spawn.size())):
		generar_enemigo_en_posicion(posiciones_spawn[i])

func generar_enemigo_en_posicion(posicion: Vector2):
	if not enemigo_scene:
		print("ERROR: No se ha asignado la escena del enemigo")
		return
	
	if enemigos_activos.size() >= max_enemigos:
		print("Máximo número de enemigos alcanzado")
		return
	
	# Crear instancia del enemigo
	var enemigo = enemigo_scene.instantiate()
	enemigo.global_position = posicion
	
	# Agregar a la escena
	get_parent().add_child(enemigo)
	enemigos_activos.append(enemigo)
	
	# Conectar señal de muerte si existe
	if enemigo.has_signal("enemigo_muerto"):
		enemigo.enemigo_muerto.connect(_on_enemigo_muerto.bind(enemigo))
	
	print("Enemigo generado en posición: ", posicion)

func _on_enemigo_muerto(enemigo):
	enemigos_activos.erase(enemigo)
	enemigos_muertos += 1
	
	print("Enemigo eliminado. Total muertos: ", enemigos_muertos)
	
	# Iniciar timer para respawn
	if timer_respawn and not timer_respawn.is_stopped():
		timer_respawn.start()

func _on_timer_respawn_timeout():
	# Generar un nuevo enemigo en una posición aleatoria
	if enemigos_activos.size() < max_enemigos and posiciones_spawn.size() > 0:
		var posicion_aleatoria = posiciones_spawn[randi() % posiciones_spawn.size()]
		generar_enemigo_en_posicion(posicion_aleatoria)
		print("Nuevo enemigo respawneado en: ", posicion_aleatoria)

func limpiar_enemigos():
	# Eliminar todos los enemigos activos
	for enemigo in enemigos_activos:
		if is_instance_valid(enemigo):
			enemigo.queue_free()
	
	enemigos_activos.clear()
	print("Todos los enemigos eliminados")

func obtener_estadisticas():
	return {
		"enemigos_activos": enemigos_activos.size(),
		"enemigos_muertos": enemigos_muertos,
		"max_enemigos": max_enemigos,
		"tiempo_respawn": tiempo_respawn
	}

# Función para agregar posiciones de spawn dinámicamente
func agregar_posicion_spawn(posicion: Vector2):
	posiciones_spawn.append(posicion)
	print("Nueva posición de spawn agregada: ", posicion)

# Función para remover posiciones de spawn
func remover_posicion_spawn(posicion: Vector2):
	if posiciones_spawn.has(posicion):
		posiciones_spawn.erase(posicion)
		print("Posición de spawn removida: ", posicion)
