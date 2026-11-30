# Ordena la carpeta de Estación Echo 9 (una sola vez):
#   0_menu, 1_intro, 2_sequence_puzzle, 3_containment_passages, 4_combat, 5_outro y player_components,
#   con quest.tres y el tileset en la raíz. El material del juego queda dentro de player_components.
#
# ANTES: guarda tu trabajo en Git (git add . ; git commit) y cierra todas las escenas abiertas.
# Cómo usarla: abre este archivo en el editor de scripts de Godot > Archivo > Ejecutar (Ctrl+Shift+X).
# DESPUÉS: Proyecto > Volver a cargar el proyecto actual.
@tool
extends EditorScript

const CORE := preload("res://scenes/quests/story_quests/estation _echo_9/player_components/tools/echo9_reorganizar_core.gd")


func _run() -> void:
	print("== Estación Echo 9: ordenando carpetas ==")
	var report: Dictionary = CORE.run()
	for line: String in report["moved"]:
		print("  movido: ", line)
	for name: String in report["skipped"]:
		print("  (no existe, se omite): ", name)
	print("Archivos con rutas corregidas: ", report["rewritten"].size())
	for path: String in report["rewritten"]:
		print("  ", path)
	for path: String in report["leftovers"]:
		print("  AÚN APUNTA A LA RUTA VIEJA: ", path)
	for message: String in report["errors"]:
		print("  ERROR: ", message)
	if report["errors"].is_empty() and report["leftovers"].is_empty():
		print("Listo. Ahora: Proyecto > Volver a cargar el proyecto actual.")
	EditorInterface.get_resource_filesystem().scan()
