# Herramienta de Estación Echo 9: copia los sprites originales a TU carpeta y hace que el juego los use desde ahí.
#
# Cómo usarla:
#   1) Haz "git lfs pull" para tener las imágenes reales.
#   2) Abre este archivo en el editor de scripts de Godot.
#   3) Menú Archivo > Ejecutar (Ctrl+Shift+X).
#   4) Lee el resultado en el panel Salida y reinicia el proyecto (Proyecto > Volver a cargar el proyecto actual).
# Es seguro ejecutarla más de una vez: lo que ya está copiado no se vuelve a tocar.
@tool
extends EditorScript

const CORE := preload("res://scenes/quests/story_quests/estation _echo_9/player_components/tools/echo9_copiar_core.gd")


func _run() -> void:
	print("== Estación Echo 9: copiando originales ==")
	var report: Dictionary = CORE.run()
	print("Copiados: ", report["copied"].size(), " | Ya estaban: ", report["existing"].size())
	for path: String in report["pointers"]:
		print("  SIN DESCARGAR (Git LFS): ", path)
	for path: String in report["missing"]:
		print("  NO ENCONTRADO: ", path)
	if not report["pointers"].is_empty():
		print("Haz 'git lfs pull' y vuelve a ejecutar esta herramienta.")
	if report["skin_ready"]:
		print("Listo: el cuadro de diálogo y los coleccionables ahora usan las copias de tu carpeta.")
	else:
		print("Todavía NO se conectó tu juego a las copias (faltan archivos). No se cambió ningún recurso.")
	EditorInterface.get_resource_filesystem().scan()
	print("Reinicia el proyecto para que Godot importe las imágenes nuevas.")
