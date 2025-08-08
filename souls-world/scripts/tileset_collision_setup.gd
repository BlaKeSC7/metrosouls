extends Node

# Script para configurar colisiones automáticamente en el tileset
# Ejecuta este script una vez para configurar las colisiones

func setup_tileset_collisions():
	print("=== INICIANDO CONFIGURACIÓN DE COLISIONES ===")
	
	# Cargar el tileset
	var tileset_path = "res://assets/Cute_Fantasy_Free/Cute_Fantasy_Free/Tiles/grass.tres"
	print("Intentando cargar tileset desde: ", tileset_path)
	
	var tileset = load(tileset_path) as TileSet
	
	if not tileset:
		print("❌ Error: No se pudo cargar el tileset")
		return
	
	print("✅ Tileset cargado exitosamente")
	print("Número de fuentes en el tileset: ", tileset.get_source_count())
	
	# Verificar que tenemos physics layers
	if tileset.get_physics_layers_count() == 0:
		print("⚠️ No hay physics layers configurados. Agregando uno...")
		tileset.add_physics_layer()
	
	print("Physics layers disponibles: ", tileset.get_physics_layers_count())
	
	# Configurar colisiones para el primer atlas (Grass_Middle)
	var grass_source = tileset.get_source(1) as TileSetAtlasSource
	if grass_source:
		print("📁 Configurando colisiones para Grass_Middle...")
		print("Tiles disponibles en Grass_Middle: ", grass_source.get_tiles_count())
		
		var tile_data = grass_source.get_tile_data(Vector2i(0, 0), 0)
		if tile_data:
			print("✅ Tile data encontrado para Grass_Middle")
			
			# Limpiar colisiones existentes
			tile_data.clear_collision_polygons(0)
			print("🧹 Colisiones existentes limpiadas")
			
			# Crear colisión rectangular (ajusta el tamaño según tus tiles)
			var collision_points = PackedVector2Array([
				Vector2(-8, -8),  # Esquina superior izquierda
				Vector2(8, -8),   # Esquina superior derecha
				Vector2(8, 8),    # Esquina inferior derecha
				Vector2(-8, 8)    # Esquina inferior izquierda
			])
			
			# Agregar colisión
			tile_data.add_collision_polygon(collision_points)
			print("✅ Colisión agregada para Grass_Middle")
		else:
			print("❌ No se pudo obtener tile data para Grass_Middle")
	else:
		print("❌ No se encontró la fuente Grass_Middle")
	
	# Configurar colisiones para el segundo atlas (Cliff_Tile)
	var cliff_source = tileset.get_source(2) as TileSetAtlasSource
	if cliff_source:
		print("📁 Configurando colisiones para Cliff_Tile...")
		print("Tiles disponibles en Cliff_Tile: ", cliff_source.get_tiles_count())
		
		# Configurar colisiones para todos los tiles de acantilado
		var tiles_configurados = 0
		for x in range(3): # 3 columnas
			for y in range(6): # 6 filas
				var tile_data = cliff_source.get_tile_data(Vector2i(x, y), 0)
				if tile_data:
					# Limpiar colisiones existentes
					tile_data.clear_collision_polygons(0)
					
					# Crear colisión rectangular
					var collision_points = PackedVector2Array([
						Vector2(-8, -8),
						Vector2(8, -8),
						Vector2(8, 8),
						Vector2(-8, 8)
					])
					
					# Agregar colisión
					tile_data.add_collision_polygon(collision_points)
					tiles_configurados += 1
		
		print("✅ Colisiones agregadas para ", tiles_configurados, " tiles de Cliff_Tile")
	else:
		print("❌ No se encontró la fuente Cliff_Tile")
	
	# Guardar el tileset modificado
	print("💾 Guardando tileset...")
	var error = ResourceSaver.save(tileset, tileset_path)
	if error == OK:
		print("✅ Tileset guardado exitosamente con colisiones")
		print("🎮 Ahora puedes probar las colisiones en tu juego")
		print("💡 Recuerda configurar el Collision Layer del TileMap en 1")
	else:
		print("❌ Error al guardar el tileset: ", error)
		print("💡 Intenta cerrar el editor de tilesets si está abierto")

# Función para verificar la configuración actual
func check_current_collisions():
	print("=== VERIFICANDO COLISIONES ACTUALES ===")
	
	var tileset_path = "res://assets/Cute_Fantasy_Free/Cute_Fantasy_Free/Tiles/grass.tres"
	var tileset = load(tileset_path) as TileSet
	
	if not tileset:
		print("❌ Error: No se pudo cargar el tileset")
		return
	
	print("✅ Tileset cargado para verificación")
	print("Physics layers: ", tileset.get_physics_layers_count())
	print("Fuentes: ", tileset.get_source_count())
	
	# Verificar Grass_Middle
	var grass_source = tileset.get_source(1) as TileSetAtlasSource
	if grass_source:
		var tile_data = grass_source.get_tile_data(Vector2i(0, 0), 0)
		if tile_data:
			var collision_count = tile_data.get_collision_polygons_count(0)
			print("🌱 Grass_Middle - Colisiones: ", collision_count)
		else:
			print("❌ No se pudo obtener tile data para Grass_Middle")
	else:
		print("❌ No se encontró Grass_Middle")
	
	# Verificar Cliff_Tile
	var cliff_source = tileset.get_source(2) as TileSetAtlasSource
	if cliff_source:
		var tile_data = cliff_source.get_tile_data(Vector2i(0, 0), 0)
		if tile_data:
			var collision_count = tile_data.get_collision_polygons_count(0)
			print("🏔️ Cliff_Tile - Colisiones: ", collision_count)
		else:
			print("❌ No se pudo obtener tile data para Cliff_Tile")
	else:
		print("❌ No se encontró Cliff_Tile")

# Función para ejecutar desde el editor
func _ready():
	print("🚀 Script de configuración de colisiones cargado")
	print("Presiona 'C' para configurar colisiones automáticamente")
	print("Presiona 'V' para verificar colisiones actuales")
	print("Presiona 'R' para reiniciar el script")

# Función para ejecutar manualmente desde el editor
func _input(event):
	if event.is_action_pressed("ui_accept"): # Tecla Enter
		print("=== CONTROLES ===")
		print("Presiona 'C' para configurar colisiones automáticamente")
		print("Presiona 'V' para verificar colisiones actuales")
		print("Presiona 'R' para reiniciar el script")
	elif event.is_action_pressed("ui_left"): # Tecla C
		print("🔄 Ejecutando configuración automática...")
		setup_tileset_collisions()
	elif event.is_action_pressed("ui_right"): # Tecla V
		print("🔍 Verificando colisiones...")
		check_current_collisions()
	elif event.is_action_pressed("ui_up"): # Tecla R
		print("🔄 Reiniciando script...")
		get_tree().reload_current_scene()
