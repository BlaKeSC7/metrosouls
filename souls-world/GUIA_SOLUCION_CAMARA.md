# Guía de Solución de Problemas - Cámara y Jugador

## Problema: "No se encontró el jugador"

### ✅ Soluciones Implementadas

#### 1. **Jugador Agregado al Grupo "player"**
El jugador ahora está en el grupo "player" para facilitar su detección.

#### 2. **Script de Cámara Mejorado**
El script `simple_camera.gd` ahora tiene múltiples métodos de búsqueda:
- Busca en grupo "player"
- Busca por nombre "Jugador"
- Busca cualquier CharacterBody2D
- Busca en la escena actual

#### 3. **Script Alternativo Disponible**
`camera_simple_mejorada.gd` - Versión más robusta con:
- Espera un frame antes de buscar
- Métodos alternativos de búsqueda
- Reintento automático si no encuentra el jugador

### 🔧 Configuración Recomendada

#### Opción 1: Usar el Script Mejorado
1. En la cámara del jugador, cambiar el script a `camera_simple_mejorada.gd`
2. En el inspector, configurar `jugador_path` si es necesario

#### Opción 2: Configurar Path Manual
1. En la cámara, agregar la variable `jugador_path`
2. Configurar el path al jugador (ej: "../Jugador")

#### Opción 3: Verificar Estructura de Escena
Asegurar que la estructura sea:
```
main.tscn
├── jugador (Node2D)
│   └── Jugador (CharacterBody2D) [grupo: "player"]
│       └── Camera2D
```

### 🐛 Debugging

#### Verificar en Consola:
```
✅ Cámara conectada al jugador: Jugador
📏 Deadzone: 120x68
⚡ Velocidad: 6
```

#### Si sigue el error:
1. Verificar que el jugador esté en la escena
2. Verificar que tenga el grupo "player"
3. Verificar que sea un CharacterBody2D
4. Usar el script `camera_simple_mejorada.gd`

### 📝 Notas Importantes

- El error puede aparecer temporalmente durante la carga
- El script mejorado reintenta la búsqueda automáticamente
- La cámara debe ser hija del jugador para seguimiento automático
- Si la cámara es independiente, usar `jugador_path` en el inspector
