extends Control

signal item_taken(item_name: String, slot_index: int)
signal ui_closed

@export var background_texture: Texture2D
@export var cofre_id: String = "cofre_1"  # ID único para cada cofre

var items_in_chest: Array = []
var item_icons: Dictionary = {
	"Oro": "res://assets/IconGodotNode/IconGodotNode/control/icon_coin.png",
	"Espada": "res://assets/IconGodotNode/IconGodotNode/control/icon_sword.png",
	"Llave": "res://assets/IconGodotNode/IconGodotNode/control/icon_key.png",
	"Gema": "res://assets/IconGodotNode/IconGodotNode/control/icon_gem.png",
	"Poción": "res://assets/IconGodotNode/IconGodotNode/control/icon_potion.png",
	"Botiquín": "res://assets/IconGodotNode/IconGodotNode/control/icon_heart.png",
	"Pistola": "res://assets/IconGodotNode/IconGodotNode/control/icon_bullet.png",
	"Escudo": "res://assets/IconGodotNode/IconGodotNode/control/icon_shield.png",
	"Trofeo": "res://assets/IconGodotNode/IconGodotNode/control/icon_trophy.png",
	"Bolsa de Dinero": "res://assets/IconGodotNode/IconGodotNode/control/icon_money_bag.png",
	"Corona": "res://assets/IconGodotNode/IconGodotNode/control/icon_star.png",
	"Mapa": "res://assets/IconGodotNode/IconGodotNode/control/icon_map.png"
}

# Contenido específico para cada cofre
var cofre_contents: Dictionary = {
	"cofre_1": ["Oro", "Espada", "Llave", "Gema", "Poción", "Botiquín", "Pistola", "Escudo", "Trofeo", "Bolsa de Dinero", "Corona", "Mapa"],
	"cofre_2": ["Oro", "Gema", "Poción", "Botiquín", "Escudo", "Trofeo"],
	"cofre_3": ["Espada", "Pistola", "Llave", "Mapa", "Corona", "Bolsa de Dinero"],
	"cofre_4": ["Oro", "Oro", "Oro", "Gema", "Gema", "Poción", "Poción", "Botiquín"],
	"cofre_5": ["Espada", "Espada", "Pistola", "Escudo", "Escudo", "Trofeo"]
}

var just_opened = false  # Para evitar que se cierre inmediatamente después de abrir

func _ready():
	print("=== UI_COFRE INICIALIZANDO ===")
	print("Cofre ID: ", cofre_id)
	
	# Configurar z_index para que esté por encima de todo
	z_index = 100
	
	# Hacer que reciba input
	mouse_filter = Control.MOUSE_FILTER_STOP
	process_mode = Node.PROCESS_MODE_ALWAYS  # Solo esto para que funcione pausado
	
	# OCULTAR LA UI AL INICIO
	visible = false
	print("UI oculta al inicio: ", visible)
	
	# Aplicar textura de fondo si existe
	if background_texture:
		var background = $Background
		if background:
			background.texture = background_texture
	
	# Conectar el botón de cerrar
	var btn_cerrar = $MainPanel/VBoxContainer/ButtonContainer/BotonCerrar
	if btn_cerrar:
		btn_cerrar.pressed.connect(cerrar_ui)
		# Hacer el botón más visible
		btn_cerrar.text = "CERRAR (ESC)"
		btn_cerrar.add_theme_font_size_override("font_size", 16)
		btn_cerrar.add_theme_color_override("font_color", Color.RED)
		print("Botón cerrar conectado correctamente")
	else:
		print("ERROR: No se encontró el botón de cerrar")
		print("Buscando botón en la escena...")
		# Buscar el botón en la escena
		var found_btn = find_child("BotonCerrar", true, false)
		if found_btn:
			btn_cerrar = found_btn
			btn_cerrar.pressed.connect(cerrar_ui)
			btn_cerrar.text = "CERRAR (ESC)"
			btn_cerrar.add_theme_font_size_override("font_size", 16)
			btn_cerrar.add_theme_color_override("font_color", Color.RED)
			print("Botón cerrar encontrado y conectado")
		else:
			print("ERROR: No se pudo encontrar el botón de cerrar")
	
	print("UI_Cofre inicializada correctamente")

func _process(delta):
	# Solo procesar input si la UI está visible
	if not visible:
		return
	
	# Evitar que se cierre inmediatamente después de abrir
	if just_opened:
		just_opened = false
		return
	
	# Verificar teclas para cerrar
	if Input.is_action_just_pressed("ui_cancel") or Input.is_key_pressed(KEY_ESCAPE):
		print("=== ESC PRESIONADO ===")
		cerrar_ui()
	elif Input.is_action_just_pressed("ui_accept") or Input.is_key_pressed(KEY_ENTER) or Input.is_key_pressed(KEY_SPACE):
		print("=== ENTER/SPACE PRESIONADO ===")
		cerrar_ui()

func _input(event):
	if not visible:
		return
	
	# Evitar que se cierre inmediatamente después de abrir
	if just_opened:
		just_opened = false
		return
	
	print("=== _INPUT LLAMADO ===")
	
	if event is InputEventKey and event.pressed:
		print("Tecla presionada: ", event.keycode)
		
		if event.keycode == KEY_ESCAPE:
			print("=== ESC EN _INPUT ===")
			cerrar_ui()
		elif event.keycode == KEY_ENTER or event.keycode == KEY_SPACE:
			print("=== ENTER/SPACE EN _INPUT ===")
			cerrar_ui()

func _gui_input(event):
	if not visible:
		return
	
	# Evitar que se cierre inmediatamente después de abrir
	if just_opened:
		just_opened = false
		return
	
	print("=== _GUI_INPUT LLAMADO ===")
	
	if event is InputEventKey and event.pressed:
		print("Tecla en _gui_input: ", event.keycode)
		
		if event.keycode == KEY_ESCAPE:
			print("=== ESC EN _GUI_INPUT ===")
			cerrar_ui()
	
	elif event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		print("Click en posición: ", event.position)
		
		# Verificar si el click fue en el botón de cerrar
		var btn_cerrar = $MainPanel/VBoxContainer/ButtonContainer/BotonCerrar
		if not btn_cerrar:
			btn_cerrar = find_child("BotonCerrar", true, false)
		
		if btn_cerrar:
			var btn_rect = btn_cerrar.get_global_rect()
			print("Rectángulo del botón: ", btn_rect)
			
			if btn_rect.has_point(event.global_position):
				print("=== CLICK EN BOTÓN CERRAR ===")
				cerrar_ui()

func mostrar_contenido():
	print("=== MOSTRANDO CONTENIDO DEL COFRE ===")
	print("UI visible antes: ", visible)
	print("UI z_index: ", z_index)
	
	visible = true
	get_tree().paused = true
	just_opened = true  # Marcar que se acaba de abrir
	
	print("UI visible después: ", visible)
	print("Juego pausado: ", get_tree().paused)
	
	# Datos de prueba
	items_in_chest = cofre_contents[cofre_id]
	
	print("Items configurados: ", items_in_chest.size())
	_load_items()
	print("Contenido mostrado correctamente")
	print("UI final visible: ", visible)
	
	# Verificar la visibilidad después de mostrar
	_check_ui_visibility()

func cerrar_ui():
	print("=== CERRANDO UI ===")
	visible = false
	get_tree().paused = false
	ui_closed.emit()  # Emitir señal de que se cerró
	print("UI cerrada y juego reanudado")

# Debug: función para detectar cambios en la visibilidad
func _notification(what):
	if what == NOTIFICATION_VISIBILITY_CHANGED:
		print("=== VISIBILIDAD CAMBIÓ ===")
		print("Nueva visibilidad: ", visible)
		print("Stack trace: ", get_stack())

# Debug: función para verificar la visibilidad de todos los elementos
func _check_ui_visibility():
	print("=== VERIFICANDO VISIBILIDAD DE UI ===")
	print("UI_Cofre visible: ", visible)
	
	var main_panel = $MainPanel
	if main_panel:
		print("MainPanel visible: ", main_panel.visible)
		print("MainPanel position: ", main_panel.position)
		print("MainPanel size: ", main_panel.size)
	else:
		print("ERROR: No se encontró MainPanel")
	
	var vbox = $MainPanel/VBoxContainer
	if vbox:
		print("VBoxContainer visible: ", vbox.visible)
	else:
		print("ERROR: No se encontró VBoxContainer")
	
	var grid = $MainPanel/VBoxContainer/GridContainer
	if grid:
		print("GridContainer visible: ", grid.visible)
		print("GridContainer children: ", grid.get_child_count())
		print("GridContainer position: ", grid.position)
		print("GridContainer size: ", grid.size)
		
		# Verificar cada slot
		for i in range(grid.get_child_count()):
			var child = grid.get_child(i)
			print("Child ", i, " (", child.name, ") visible: ", child.visible)
			print("Child ", i, " position: ", child.position)
			print("Child ", i, " size: ", child.size)
	else:
		print("ERROR: No se encontró GridContainer")

func _load_items():
	print("=== CARGANDO ITEMS ===")
	print("Cofre ID: ", cofre_id)
	
	# Obtener el contenido específico de este cofre
	if cofre_contents.has(cofre_id):
		items_in_chest = cofre_contents[cofre_id]
		print("Contenido del cofre ", cofre_id, ": ", items_in_chest)
	else:
		# Si no existe, usar el contenido por defecto
		items_in_chest = cofre_contents["cofre_1"]
		print("Usando contenido por defecto: ", items_in_chest)
	
	# Limpiar grid existente
	var grid = $MainPanel/VBoxContainer/GridContainer
	if not grid:
		print("ERROR: No se encontró GridContainer")
		grid = find_child("GridContainer", true, false)
		if not grid:
			print("ERROR: No se pudo encontrar GridContainer")
			return
	
	# Limpiar slots existentes
	for child in grid.get_children():
		child.queue_free()
	
	print("Grid limpiado, creando ", items_in_chest.size(), " slots")
	
	# Crear slots para cada item
	for i in range(items_in_chest.size()):
		var item_name = items_in_chest[i]
		var slot = create_slot(item_name, i)
		grid.add_child(slot)
		print("Slot ", i, " creado para: ", item_name)
	
	print("Items cargados correctamente")
	_check_ui_visibility()

func create_slot(item_name: String, slot_index: int) -> Control:
	print("=== CREANDO SLOT ===")
	print("Item: ", item_name, " en slot: ", slot_index)
	
	var slot = Control.new()
	slot.custom_minimum_size = Vector2(55, 55)
	slot.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	slot.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	slot.name = "Slot_" + str(slot_index)
	
	print("Slot creado: ", slot.name)
	
	# Fondo del slot (muy transparente)
	var background = ColorRect.new()
	background.color = Color(0.1, 0.1, 0.1, 0.3)  # Muy transparente
	background.size = Vector2(55, 55)
	background.name = "Background"
	slot.add_child(background)
	print("Background agregado al slot")
	
	# Borde del slot (muy sutil)
	var border = ColorRect.new()
	border.color = Color(0.3, 0.3, 0.3, 0.4)  # Muy sutil
	border.size = Vector2(55, 55)
	border.position = Vector2(0, 0)
	border.name = "Border"
	slot.add_child(border)
	print("Border agregado al slot")
	
	# Icono del item
	var icon = TextureRect.new()
	icon.size = Vector2(35, 35)
	icon.position = Vector2(10, 10)
	icon.expand_mode = TextureRect.EXPAND_FIT_WIDTH_PROPORTIONAL
	icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	icon.visible = true  # Asegurar que sea visible
	icon.name = "Icon"
	
	print("Icono creado - Tamaño: ", icon.size, ", Posición: ", icon.position, ", Visible: ", icon.visible)
	
	# Cargar textura del item
	if item_icons.has(item_name):
		var texture_path = item_icons[item_name]
		print("Cargando textura: ", texture_path)
		var texture = load(texture_path)
		if texture:
			icon.texture = texture
			icon.modulate = Color(1.0, 1.0, 1.0, 1.0)  # Color normal
			print("✅ Textura cargada correctamente para: ", item_name)
		else:
			print("❌ ERROR: No se pudo cargar la textura: ", texture_path)
			# Intentar cargar como fallback
			var fallback_texture = load("res://assets/IconGodotNode/IconGodotNode/control/icon_coin.png")
			if fallback_texture:
				icon.texture = fallback_texture
				icon.modulate = Color(1.0, 0.0, 0.0, 1.0)  # Rojo para indicar error
				print("⚠️ Usando textura de fallback (roja) para: ", item_name)
	else:
		print("❌ WARNING: No se encontró icono para: ", item_name)
		# Intentar cargar como fallback
		var fallback_texture = load("res://assets/IconGodotNode/IconGodotNode/control/icon_coin.png")
		if fallback_texture:
			icon.texture = fallback_texture
			icon.modulate = Color(1.0, 0.0, 0.0, 1.0)  # Rojo para indicar error
			print("⚠️ Usando textura de fallback (roja) para: ", item_name)
	
	slot.add_child(icon)
	print("Icon agregado al slot")
	print("Icono final - Tamaño: ", icon.size, ", Posición: ", icon.position, ", Visible: ", icon.visible, ", Textura: ", icon.texture != null)
	
	# Nombre del item (más pequeño y discreto)
	var item_label = Label.new()
	item_label.text = item_name
	item_label.size = Vector2(55, 55)
	item_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	item_label.vertical_alignment = VERTICAL_ALIGNMENT_BOTTOM
	item_label.add_theme_font_size_override("font_size", 7)
	item_label.add_theme_color_override("font_color", Color(0.9, 0.9, 0.9, 1.0))
	item_label.add_theme_constant_override("shadow_offset_x", 1)
	item_label.add_theme_constant_override("shadow_offset_y", 1)
	item_label.add_theme_color_override("font_shadow_color", Color.BLACK)
	item_label.name = "ItemLabel"
	slot.add_child(item_label)
	print("ItemLabel agregado al slot")
	
	# Cantidad (más discreta)
	var quantity_label = Label.new()
	quantity_label.text = str(randi_range(1, 5))
	quantity_label.position = Vector2(40, 2)
	quantity_label.add_theme_font_size_override("font_size", 7)
	quantity_label.add_theme_color_override("font_color", Color(1.0, 0.8, 0.0, 1.0))
	quantity_label.add_theme_constant_override("shadow_offset_x", 1)
	quantity_label.add_theme_constant_override("shadow_offset_y", 1)
	quantity_label.add_theme_color_override("font_shadow_color", Color.BLACK)
	quantity_label.name = "QuantityLabel"
	slot.add_child(quantity_label)
	print("QuantityLabel agregado al slot")
	
	# Conectar señales para hover
	slot.mouse_entered.connect(_on_slot_mouse_entered.bind(slot))
	slot.mouse_exited.connect(_on_slot_mouse_exited.bind(slot))
	slot.gui_input.connect(_on_slot_gui_input.bind(slot_index))
	print("Señales conectadas al slot")
	
	print("Slot completado: ", slot.name, " con ", slot.get_child_count(), " children")
	return slot

func _on_slot_mouse_entered(slot: Control):
	# Efecto hover muy sutil
	var background = slot.get_child(0)  # ColorRect de fondo
	if background:
		background.color = Color(0.2, 0.2, 0.2, 0.5)  # Un poco más visible al hover

func _on_slot_mouse_exited(slot: Control):
	# Restaurar color original
	var background = slot.get_child(0)  # ColorRect de fondo
	if background:
		background.color = Color(0.1, 0.1, 0.1, 0.3)  # Muy transparente

func _on_slot_gui_input(slot_index: int):
	# Manejar click en slot
	if Input.is_action_just_pressed("ui_accept"):
		var item_name = items_in_chest[slot_index]
		print("Item tomado: ", item_name, " del slot ", slot_index)
		item_taken.emit(item_name, slot_index)
		
		# Remover item del cofre
		items_in_chest.remove_at(slot_index)
		_load_items()  # Recargar la UI

func set_cofre_id(new_id: String):
	cofre_id = new_id
	print("Cofre ID cambiado a: ", cofre_id)
	# Recargar items si la UI está visible
	if visible:
		_load_items()
