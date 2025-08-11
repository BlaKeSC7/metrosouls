# Sistema de Jugador y Armas

## 🎯 **Scripts Principales**
- `jugador.gd` - Script del jugador
- `arma.gd` - Script del arma

## 🔧 **Configuración**

### **Estructura de Nodos:**
```
Jugador (CharacterBody2D) ← Con script jugador.gd
└── Arma (Node2D) ← Con script arma.gd
    └── Sprite2D ← Para mostrar el arma
```

### **Input Map:**
- `attack` - Tecla Space
- `dash` - Tecla Shift
- `ui_right`, `ui_left`, `ui_up`, `ui_down` - WASD o flechas

## 🎮 **Controles**

### **Movimiento:**
- **WASD/Arrow Keys**: Mover el personaje
- **A/D**: Cambia la dirección que mira el personaje (derecha/izquierda)
- **W/S**: Solo movimiento, no cambia dirección

### **Acciones:**
- **Space**: Atacar
- **Shift**: Dash
- **Teclas 1-9**: Cambiar arma
- **Mouse**: El arma apunta hacia donde está el cursor

## ✅ **Comportamiento**

### **Personaje:**
- Solo mira derecha/izquierda según A/D
- Usa `idle_abajo` para idle
- Usa `caminar_derecha` con `flip_h` para movimiento

### **Arma:**
- Rota para apuntar hacia el cursor del mouse
- Se voltea según la dirección del personaje (A/D)
- Cambia de arma con teclas 1-9

## 🎯 **Resultado Esperado**
Al ejecutar deberías ver en la consola:
```
🎮 Jugador inicializado
🎬 Animaciones disponibles: [idle_abajo, caminar_derecha, ...]
✅ Animación inicial: idle_abajo
✅ Nodo de arma encontrado
🗡️ Arma inicializada
✅ Nodo Sprite2D encontrado
✅ Configuración básica aplicada
🔍 Cargando arma: espada_basica
   Ruta: res://assets/fantasy-weapon-icons-free/Individual/No_Outline/weapon_000.png
✅ Arma cargada exitosamente
   Tamaño: (16, 16)
```
