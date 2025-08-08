extends Node

# Script de prueba para verificar la cámara
func _ready():
	print("🎮 Script de prueba de cámara cargado")
	print("Presiona 'I' para mostrar información de la cámara")
	print("Presiona 'D' para activar/desactivar debug")
	print("Presiona 'T' para probar deadzone")

func _input(event):
	if event.is_action_pressed("ui_accept"): # Tecla Enter
		print("=== CONTROLES DE PRUEBA ===")
		print("Presiona 'I' para mostrar información de la cámara")
		print("Presiona 'D' para activar/desactivar debug")
		print("Presiona 'T' para probar deadzone")
	elif event.is_action_pressed("ui_left"): # Tecla I
		test_camera_info()
	elif event.is_action_pressed("ui_right"): # Tecla D
		toggle_camera_debug()
	elif event.is_action_pressed("ui_up"): # Tecla T
		test_deadzone()

func test_camera_info():
	print("🔍 Buscando cámara...")
	var camera = find_camera()
	if camera:
		if camera.has_method("show_info"):
			camera.show_info()
		else:
			print("❌ La cámara no tiene el método show_info")
	else:
		print("❌ No se encontró la cámara")

func toggle_camera_debug():
	print("🔍 Buscando cámara...")
	var camera = find_camera()
	if camera:
		if camera.has_method("toggle_debug"):
			camera.toggle_debug()
		else:
			print("❌ La cámara no tiene el método toggle_debug")
	else:
		print("❌ No se encontró la cámara")

func test_deadzone():
	print("🔍 Buscando cámara y jugador...")
	var camera = find_camera()
	var player = find_player()
	
	if camera and player:
		var distance = player.global_position - camera.global_position
		print("📊 Distancia entre cámara y jugador: ", distance)
		print("📏 Deadzone configurada: ", camera.deadzone_size)
		print("📊 ¿Fuera de deadzone X?: ", abs(distance.x) > camera.deadzone_size.x / 2)
		print("📊 ¿Fuera de deadzone Y?: ", abs(distance.y) > camera.deadzone_size.y / 2)
	else:
		print("❌ No se encontró la cámara o el jugador")

func find_camera():
	# Buscar la cámara en la escena
	var cameras = get_tree().get_nodes_in_group("camera")
	if cameras.size() > 0:
		return cameras[0]
	
	# Buscar por tipo
	for node in get_tree().get_nodes_in_group(""):
		if node is Camera2D:
			return node
	
	return null

func find_player():
	# Buscar el jugador en la escena
	var players = get_tree().get_nodes_in_group("player")
	if players.size() > 0:
		return players[0]
	
	# Buscar por nombre
	var player = get_tree().get_first_node_in_group("player")
	if player:
		return player
	
	# Buscar por tipo CharacterBody2D
	for node in get_tree().get_nodes_in_group(""):
		if node is CharacterBody2D:
			return node
	
	return null
