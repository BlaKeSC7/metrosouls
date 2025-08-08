# 🎨 Guía de Personalización - UI del Cofre

## 🔧 **Cómo Personalizar la UI del Cofre**

### **1. Cambiar el Fondo**

#### **Opción A: Desde el Editor**
1. Abre la escena `ui_cofre.tscn`
2. Selecciona el nodo `UI_Cofre`
3. En el inspector, busca `Background Texture`
4. Arrastra cualquier textura que quieras usar

#### **Opción B: Desde el Script**
En `ui_cofre.gd`, agrega esta línea en `_ready()`:
```gdscript
background_texture = load("ruta/a/tu/textura.png")
```

### **2. Cambiar Colores de los Slots**

En `ui_cofre.gd`, método `create_slot()`:

```gdscript
# Fondo del slot
background.color = Color(0.3, 0.3, 0.3, 0.9)  # Cambia estos valores

# Borde del slot
border.color = Color(1.0, 1.0, 1.0, 0.5)  # Cambia estos valores

# Color del texto
label.add_theme_color_override("font_color", Color.WHITE)  # Cambia el color

# Color de las cantidades
quantity_label.add_theme_color_override("font_color", Color.YELLOW)  # Cambia el color
```

### **3. Cambiar Tamaños**

```gdscript
# Tamaño del slot
slot.custom_minimum_size = Vector2(45, 45)  # Cambia estos valores

# Tamaño del icono
icon_sprite.size = Vector2(30, 30)  # Cambia estos valores

# Tamaño del texto
label.add_theme_font_size_override("font_size", 6)  # Cambia este número
```

### **4. Agregar Nuevos Items con Iconos**

En `ui_cofre.gd`, agrega al diccionario `item_icons`:

```gdscript
var item_icons = {
    "Tu Nuevo Item": "res://assets/IconGodotNode/IconGodotNode/node/icon_sword.png",
    "Otro Item": "res://ruta/al/icono.png",
    # ... otros items
}
```

### **5. Cambiar el Título**

En `ui_cofre.tscn`:
1. Selecciona el nodo `Title`
2. Cambia el texto en el inspector
3. Ajusta el tamaño de fuente si quieres

### **6. Cambiar el Botón de Cerrar**

En `ui_cofre.tscn`:
1. Selecciona el nodo `BotonCerrar`
2. Cambia el texto, icono o estilo
3. Ajusta el tamaño de fuente

### **7. Cambiar el Layout del Grid**

```gdscript
# Número de columnas
grid.columns = 9  # Cambia este número

# Espaciado entre slots
grid.add_theme_constant_override("h_separation", 5)  # Espacio horizontal
grid.add_theme_constant_override("v_separation", 5)  # Espacio vertical
```

### **8. Agregar Efectos Visuales**

#### **Hover Effects**
```gdscript
func _on_slot_mouse_entered(slot: Control, border: ColorRect):
    border.modulate = Color.WHITE  # Cambia el color del hover
    # Agregar más efectos aquí
```

#### **Animaciones**
```gdscript
# Agregar en create_slot()
var tween = create_tween()
tween.tween_property(slot, "scale", Vector2(1.1, 1.1), 0.1)
```

### **9. Cambiar el Panel Principal**

En `ui_cofre.tscn`:
1. Selecciona `MainPanel`
2. Cambia el tamaño en el inspector
3. Ajusta los offsets para centrarlo

### **10. Agregar Sonidos**

```gdscript
# En _ready()
var audio_player = AudioStreamPlayer.new()
add_child(audio_player)

# En _on_btn_cerrar_pressed()
audio_player.stream = load("ruta/al/sonido.wav")
audio_player.play()
```

## 🎯 **Ejemplos de Personalización**

### **Tema Oscuro Elegante**
```gdscript
background.color = Color(0.1, 0.1, 0.1, 0.95)
border.color = Color(0.8, 0.6, 0.2, 0.8)  # Dorado
```

### **Tema Claro**
```gdscript
background.color = Color(0.9, 0.9, 0.9, 0.9)
border.color = Color(0.2, 0.2, 0.2, 0.8)
label.add_theme_color_override("font_color", Color.BLACK)
```

### **Tema Fantasía**
```gdscript
background.color = Color(0.2, 0.1, 0.3, 0.9)  # Púrpura
border.color = Color(1.0, 0.8, 0.0, 0.8)  # Dorado
```

## 🔧 **Solución de Problemas**

### **Botón de Cerrar no Funciona**
- Presiona **ESC** como alternativa
- Verifica que el botón esté conectado en la consola
- Revisa que no haya errores en el script

### **Items no se Ven**
- Verifica que los iconos existan en las rutas
- Revisa que los nombres coincidan exactamente
- Asegúrate de que el grid tenga el tamaño correcto

### **UI no se Muestra**
- Verifica que `visible = true` en `mostrar_contenido()`
- Revisa que el z_index sea alto (100+)
- Asegúrate de que no esté detrás de otros elementos

## 🎨 **Consejos de Diseño**

1. **Contraste**: Asegúrate de que el texto sea legible
2. **Consistencia**: Mantén un tema coherente
3. **Espaciado**: No sobrecargues la UI
4. **Feedback**: Agrega efectos visuales para las interacciones
5. **Accesibilidad**: Usa colores que funcionen para daltónicos

¡Con esta guía puedes personalizar completamente la UI del cofre!
