# Guía para Crear Colisiones en Tilesets - Godot 4

## 🎯 Resumen Rápido para tu Proyecto

Tu proyecto ya tiene:
- ✅ Un jugador con `CollisionShape2D` configurado
- ✅ Un tileset "Cute Fantasy Free" con tiles de hierba y acantilado
- ✅ Un TileMap configurado en la escena principal

**Lo que necesitas hacer:**
1. Configurar colisiones en tu tileset
2. Verificar que el TileMap tenga las capas de colisión correctas

---

## 🚀 Método Rápido (Recomendado)

### Paso 1: Usar el Configurador Automático
1. Abre la escena `tileset_setup.tscn` en Godot
2. Ejecuta la escena (F5)
3. Presiona la tecla **'C'** para configurar colisiones automáticamente
4. Presiona la tecla **'V'** para verificar que se configuraron correctamente
5. Cierra la escena y vuelve a tu juego principal

### Paso 2: Verificar el TileMap
1. Abre tu escena principal (`main.tscn`)
2. Selecciona el **TileMap**
3. En el **Inspector**, busca la sección **"Collision"**
4. Asegúrate de que **"Collision Layer"** esté en **1** (o el valor que prefieras)
5. Verifica que **"Collision Mask"** esté vacío o configurado correctamente

### Paso 3: Probar
1. Ejecuta tu juego principal
2. Mueve el jugador hacia los tiles de acantilado
3. El jugador debería detenerse al tocar los tiles con colisión

---

## 🔧 Método Manual (Editor Visual)

### Paso 1: Abrir el Editor de Tilesets
1. Selecciona tu **TileMap** en `main.tscn`
2. En el **Inspector**, haz clic en **"TileSet"** (donde dice "grass.tres")
3. Se abrirá el **Editor de Tilesets**

### Paso 2: Configurar Colisiones
1. Ve a la pestaña **"Physics"**
2. Selecciona los tiles que quieres configurar:
   - **Grass_Middle**: Para bloquear movimiento
   - **Cliff_Tile**: Para crear obstáculos y bordes
3. Haz clic en **"Add Collision Shape"**
4. Elige **"Rectangle"** para colisiones simples
5. Dibuja un rectángulo que cubra todo el tile

### Paso 3: Aplicar a Múltiples Tiles
1. Selecciona varios tiles (Ctrl+Click)
2. Configura la colisión una vez
3. Se aplicará a todos los tiles seleccionados

---

## ⚙️ Configuración de Capas de Colisión

### Para el Jugador
Tu jugador ya tiene un `CollisionShape2D`. Verifica que:
- **Collision Layer**: 1 (o el valor que prefieras)
- **Collision Mask**: 1 (para detectar colisiones con el TileMap)

### Para el TileMap
- **Collision Layer**: 1 (debe coincidir con el Collision Mask del jugador)
- **Collision Mask**: Vacío (no necesita detectar colisiones)

---

## 🧪 Verificación y Pruebas

### Verificar Configuración
1. Ejecuta `tileset_setup.tscn`
2. Presiona **'V'** para verificar colisiones
3. Deberías ver mensajes como:
   ```
   Grass_Middle - Colisiones: 1
   Cliff_Tile - Colisiones: 1
   ```

### Probar en el Juego
1. Ejecuta tu juego principal
2. Intenta mover el jugador hacia:
   - Tiles de acantilado (debería detenerse)
   - Tiles de hierba (debería poder moverse libremente)
   - Bordes del mapa (debería detenerse)

---

## 🐛 Solución de Problemas

### El Jugador No Se Detiene
1. **Verifica las capas de colisión:**
   - Jugador Collision Mask = 1
   - TileMap Collision Layer = 1

2. **Verifica que los tiles tengan colisiones:**
   - Ejecuta `tileset_setup.tscn`
   - Presiona **'V'** para verificar

3. **Verifica el tamaño de las colisiones:**
   - Si son muy pequeñas, el jugador puede pasar por encima
   - Si son muy grandes, pueden causar problemas

### Colisiones Muy Grandes o Pequeñas
- **Para colisiones automáticas:** Modifica el script `tileset_collision_setup.gd`
- **Para colisiones manuales:** Ajusta el tamaño en el editor de tilesets

### Error al Guardar el Tileset
- Asegúrate de que el archivo `grass.tres` no esté abierto en el editor
- Verifica que tengas permisos de escritura en la carpeta

---

## 📁 Archivos Importantes

- `grass.tres`: Tu tileset principal
- `scripts/tileset_collision_setup.gd`: Script para configuración automática
- `tileset_setup.tscn`: Escena para ejecutar el configurador
- `main.tscn`: Escena principal con el TileMap
- `jugador.tscn`: Escena del jugador con colisiones

---

## 💡 Consejos Adicionales

1. **Organiza tus colisiones:** Usa diferentes capas para diferentes tipos de tiles
2. **Optimiza el rendimiento:** No pongas colisiones en tiles que no las necesitan
3. **Prueba frecuentemente:** Verifica que las colisiones funcionen mientras las configuras
4. **Documenta:** Mantén un registro de qué tiles tienen qué tipo de colisiones

---

## 🎮 Próximos Pasos

Una vez que tengas las colisiones funcionando:
1. Agrega más tipos de tiles con diferentes colisiones
2. Implementa efectos especiales (agua, lava, etc.)
3. Optimiza el rendimiento si es necesario
4. Agrega sonidos de colisión si lo deseas
