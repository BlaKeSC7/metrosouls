# SETUP COMPLETO - Scripts Nuevos

## 🎯 **Scripts Creados desde Cero**
- `jugador.gd` - Script del jugador completamente nuevo
- `arma.gd` - Script del arma completamente nuevo

## 🔧 **Configuración Paso a Paso**

### **Paso 1: Configurar el Jugador**
1. **Abrir `jugador.tscn`**
2. **Seleccionar el nodo `Jugador` (CharacterBody2D)**
3. **En el Inspector, asignar el script `jugador.gd`**

### **Paso 2: Crear el Nodo Arma**
1. **Click derecho en el nodo `Jugador`**
2. **Agregar Hijo → Node2D**
3. **Renombrar a `Arma`**
4. **Asignar script `arma.gd`**

### **Paso 3: Crear el Sprite2D del Arma**
1. **Click derecho en el nodo `Arma`**
2. **Agregar Hijo → Sprite2D**
3. **Dejar nombre como `Sprite2D`**

### **Paso 4: Configurar Input**
En **Project Settings → Input Map**, configurar:
- `attack` - Tecla Space
- `dash` - Tecla Shift
- `ui_right`, `ui_left`, `ui_up`, `ui_down` - WASD o flechas

### **Paso 5: Estructura Final**
```
jugador.tscn
└── Jugador (CharacterBody2D) ← Con script jugador.gd
    ├── CollisionShape2D
    ├── AnimatedSprite2D ← Con SpriteFrames existentes
    ├── Camera2D
    └── Arma (Node2D) ← Con script arma.gd
        └── Sprite2D ← Para mostrar el arma
```

## 🎮 **Funcionalidades**

### **Movimiento del Personaje:**
- **WASD/Arrow Keys**: Mover el personaje
- **A/D (Izquierda/Derecha)**: El personaje mira hacia esa dirección
- **W/S (Arriba/Abajo)**: Movimiento vertical sin cambiar dirección

### **Animaciones del Personaje:**
- **Idle**: `idle_abajo` (sin flip)
- **Movimiento**: `caminar_derecha` con `flip_h` según dirección
- **A/D**: Cambia la dirección que mira el personaje
- **W/S**: No cambia la dirección, solo movimiento

### **Arma:**
- **Rota**: Para apuntar hacia donde está el cursor del mouse
- **Flip**: Según la dirección del personaje (A/D), no del cursor
- **Independiente**: El arma apunta al cursor, el personaje mira según A/D

### **Acciones:**
- **Space**: Atacar
- **Shift**: Dash
- **Teclas 1-9**: Cambiar arma

## ✅ **Comportamiento Esperado**

### **Ejemplo 1:**
- Presionas **D** → Personaje mira derecha, animación `caminar_derecha`
- Mueves el **mouse arriba** → Arma apunta arriba, personaje sigue mirando derecha

### **Ejemplo 2:**
- Presionas **A** → Personaje mira izquierda, animación `caminar_derecha` con `flip_h`
- Mueves el **mouse abajo** → Arma apunta abajo, personaje sigue mirando izquierda

### **Ejemplo 3:**
- Presionas **W** → Personaje se mueve arriba, mantiene la última dirección (A/D)
- Mueves el **mouse a la derecha** → Arma apunta derecha, personaje mantiene su dirección

## ✅ **Resultado Esperado**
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

¿Ahora funciona como esperabas?
