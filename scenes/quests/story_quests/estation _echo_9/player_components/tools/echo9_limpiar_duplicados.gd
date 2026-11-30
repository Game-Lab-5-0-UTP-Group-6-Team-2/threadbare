# Borra las imágenes duplicadas que quedaron en las carpetas viejas (solo si la copia nueva es idéntica).
#
# Cómo usarla: cierra las escenas abiertas, abre este archivo en el editor de scripts de Godot >
# Archivo > Ejecutar (Ctrl+Shift+X). Después: Proyecto > Volver a cargar el proyecto actual y "git add -A".
@tool
extends EditorScript

const CORE := preload("res://scenes/quests/story_quests/estation _echo_9/player_components/tools/echo9_limpiar_duplicados_core.gd")


func _run() -> void:
	print("== Estación Echo 9: limpiando duplicados ==")
	var report: Dictionary = CORE.run()
	print("Archivos duplicados borrados: ", report["deleted"].size())
	for path: String in report["deleted"]:
		print("  borrado: ", path)
	for path: String in report["kept"]:
		print("  SE DEJÓ: ", path)
	print("Carpetas vacías eliminadas: ", report["removed_dirs"].size())
	for path: String in report["removed_dirs"]:
		print("  carpeta: ", path)
	if report["kept"].is_empty():
		print("Listo: no queda ningún duplicado.")
	EditorInterface.get_resource_filesystem().scan()
