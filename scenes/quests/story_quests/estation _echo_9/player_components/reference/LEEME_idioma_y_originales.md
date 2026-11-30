# Estación Echo 9 — guía rápida

Todo está dentro de la carpeta de tu juego. Solo se toca 1 archivo fuera de ella (ver "Ordenar").

## Orden de pasos (primera vez)

1. **Guarda tu trabajo en Git** (`git add .` y `git commit`). Así puedes volver atrás si algo sale mal.
2. Extrae el zip en la raíz del proyecto (donde está `project.godot`) y acepta mezclar carpetas.
   Ojo: reemplaza `i18n/echo9_i18n.gd`. Ya trae tus nombres del equipo; si lo editaste después, copia tus cambios de nuevo.
3. Cierra todas las escenas abiertas en Godot.
4. Abre `tools/echo9_reorganizar.gd` → menú **Archivo → Ejecutar** (Ctrl+Shift+X). Lee el resultado en **Salida**.
5. **Proyecto → Volver a cargar el proyecto actual.**
6. Prueba el juego: Gran Libro → Estación Echo 9.
7. Sube a Git: `git add -A`, `git commit`, `git push`. Git detecta los archivos movidos como renombrados.

## Cómo queda la carpeta

```
estation _echo_9/
├── quest.tres
├── estation _echo_9_tileset.tres
├── .gitignore
├── 0_menu/                  idioma + créditos
├── 1_intro/
├── 2_sequence_puzzle/
├── 3_containment_passages/
├── 4_combat/
├── 5_outro/
└── player_components/       el material del juego
    ├── (sprites del personaje)
    ├── skin/  i18n/  tools/  ui/  collectibles/  characters/  reference/  Tiles/
    └── sin_usar/1_stealth/  (escena de la plantilla que ninguna otra escena usa)
```

Nota: el orden del juego es intro → puzzle → laberinto → combate → outro. La escena `1_stealth` no estaba en esa cadena, por eso quedó en `sin_usar`.

## Ordenar: qué toca fuera de tu carpeta

Solo `scenes/tileset.tres`, y únicamente 2 rutas: ese archivo ya apuntaba a imágenes de tu carpeta `Tiles/`
(y solo lo usan tus escenas). Al mover `Tiles/`, esas 2 rutas se actualizan. Nada más.

## Textos en español e inglés

- Están en `player_components/i18n/echo9_i18n.gd` (diálogos, nombres, créditos).
- Ya están traducidas las 37 líneas de la intro, el puzzle, el laberinto, el combate y el outro.
- Si escribes o cambias un diálogo: abre `tools/echo9_revisar_textos.gd` → **Archivo → Ejecutar**.
  Te dice qué líneas faltan por traducir y te las deja listas para copiar y pegar en el archivo de textos.
- El título y la descripción del Gran Libro y los menús de pausa son compartidos y no cambian de idioma.

## Sprites originales y reemplazos

- `tools/echo9_copiar_originales.gd` → copia los originales a tu carpeta (no descarga nada; si ya están copiados, los salta).
  Necesitas haber hecho `git lfs pull` antes.
- Copias que el juego USA (se suben a Git): `player_components/ui/originales/` y `player_components/collectibles/`.
- Copias solo para Gemini (NO se suben, las ignora el `.gitignore`): `player_components/reference/originales/`.

| Qué reemplazar | Dónde (mismo nombre y medida) |
|---|---|
| Monstruo de ojos | `player_components/characters/guard_circle/` (idle 11, walk 6, alerted 6; 192x192) |
| Mecánico | `player_components/characters/guard_long/` (igual) |
| Tejedora | `player_components/characters/checkpoint/` (idle 6, appear 9; 192x192) |
| Lanzador del combate | `4_combat/estation _echo_9_combat_components/` (idle 8, walk 6, attack 4, defeated 4) |
| Fondo y botón del cuadro de diálogo | `player_components/ui/originales/tiny-swords/UI/` |
| Coleccionables en el mapa | `player_components/collectibles/world_memory.png`, `world_imagination.png`, `world_spirit.png` |

Si ya habías subido `reference/originales/` a Git: `git rm -r --cached "scenes/quests/story_quests/estation _echo_9/player_components/reference/originales"`.
