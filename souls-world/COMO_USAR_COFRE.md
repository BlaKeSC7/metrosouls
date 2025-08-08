# 🎮 Sistema de Cofres - Guía de Uso

## ✅ Problemas Solucionados

### 1. **Icono de Interacción**
- **Antes**: No aparecía la E de interacción
- **Ahora**: Usa un icono de llave que aparece cuando te acercas al cofre
- **Ubicación**: `assets/IconGodotNode/IconGodotNode/node/icon_key.png`

### 2. **Estructura del Cofre**
- **Tipo**: `StaticBody2D` (antes era `Node2D`)
- **Colisión**: `CollisionShape2D` para física
- **Área de detección**: `Area2D` para detectar al jugador
- **Icono**: `Sprite2D` con textura de llave

## 🎯 Cómo Funciona

### **Detección del Jugador**
1. El `Area2D` detecta cuando el jugador entra en su rango
2. Muestra el icono de llave encima del cofre
3. Permite la interacción con la tecla E

### **Apertura del Cofre**
1. Presiona **E** cuando veas el icono
2. Se abre la UI estilo Minecraft
3. El juego se pausa automáticamente

### **Interacción con Items**
- **Doble clic**: Tomar item automáticamente
- **Click izquierdo**: Arrastrar y soltar entre slots
- **Click derecho**: Dividir stacks (futuro)

## 🖼️ Sistema de Iconos

### **Iconos Disponibles**
```
📁 assets/IconGodotNode/IconGodotNode/node/
├── icon_key.png     (Espada de Hierro)
├── icon_pot.png     (Poción de Vida)
├── icon_bag.png     (Escudo de Madera)
├── icon_map.png     (Pergamino Mágico)
└── icon_gem.png     (Oro)
```

### **Cómo Agregar Nuevos Items**
1. Agrega el nombre del item en `contiene_items` del cofre
2. Agrega el mapeo en `item_icons` en `ui_cofre.gd`:
```gdscript
var item_icons = {
    "Tu Nuevo Item": "ruta/al/icono.png",
    # ... otros items
}
```

## 🔧 Configuración

### **En la Escena del Cofre**
```gdscript
contiene_oro = 100
contiene_items = ["Espada de Hierro", "Poción de Vida", "Escudo de Madera"]
```

### **Input Map**
Asegúrate de tener configurada la acción "interactuar" en:
`Project Settings > Input Map > interactuar`

## 🐛 Debug

El script ahora incluye mensajes de debug:
- `=== INICIALIZANDO COFRE ===`
- `DEBUG: Player entró en el área`
- `DEBUG: interacción con Cofre del Tesoro`

## 📋 Checklist de Verificación

- [ ] El jugador se llama exactamente "Player"
- [ ] La acción "interactuar" está configurada en Input Map
- [ ] Los archivos de iconos existen en las rutas especificadas
- [ ] El cofre está en la escena principal del juego

## 🎨 Personalización

### **Cambiar el Icono de Interacción**
En `ejemplo_cofre.tscn`, cambia la textura del nodo `Icono`:
```gdscript
texture = ExtResource("ruta/al/nuevo/icono.png")
```

### **Modificar la UI**
- Tamaño del panel en `UI_Cofre/Panel`
- Colores en `ui_cofre.gd`
- Número de slots en `_load_chest_slots()`

## 🚀 Próximas Mejoras

- [ ] Sonidos de apertura/cierre
- [ ] Animaciones de los slots
- [ ] Sistema de inventario del jugador
- [ ] División de stacks con click derecho
- [ ] Tooltips al pasar el mouse
