# Arreglo: idioma en todas las escenas y carpetas duplicadas

Qué pasaba:
1. Solo el menú tenía el nodo `Echo9Skin`. Al pasar a la intro, el idioma se perdía y todo salía en español.
   Ahora las 5 escenas del juego (intro, puzzle, laberinto, combate y outro) lo tienen.
2. En las carpetas viejas solo quedaron imágenes (33 archivos), idénticas a las de las carpetas nuevas.
3. Se subieron a Git las copias de `reference/originales/` (36 archivos), que no son del juego.

Pasos:
1. Guarda tu trabajo en Git (`git add .` y `git commit`).
2. Extrae el zip en la raíz del proyecto (donde está `project.godot`) y acepta reemplazar.
3. Cierra todas las escenas abiertas.
4. Abre `player_components/tools/echo9_limpiar_duplicados.gd` > Archivo > Ejecutar. Solo borra copias idénticas.
5. Proyecto > Volver a cargar el proyecto actual.
6. En una terminal, dentro de la carpeta del repo, para dejar de subir las copias de referencia:
   git rm -r --cached "scenes/quests/story_quests/estation _echo_9/player_components/reference/originales"
7. `git add -A`, `git commit -m "Ordenar Echo 9, idioma en todas las escenas y quitar duplicados"` y `git push`.
