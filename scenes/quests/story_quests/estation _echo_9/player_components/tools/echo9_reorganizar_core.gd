# Ordena la carpeta de Estación Echo 9 y corrige todas las rutas que apuntan a lo que se movió.
extends RefCounted

const BASE := "res://scenes/quests/story_quests/estation _echo_9"
## Único archivo fuera de tu carpeta que apunta a ella (solo lo usan tus escenas): se actualiza igual.
const OUTSIDE_FILES: Array = ["res://scenes/tileset.tres"]
const TEXT_EXTENSIONS: Array = ["tscn", "tres", "gd", "dialogue", "import", "md", "txt", "cfg", "gdshader"]
## [carpeta actual, carpeta nueva]. "tools" va al final porque contiene esta misma herramienta.
const MOVES: Array = [
	["0_intro", "1_intro"],
	["3_sequence_puzzle", "2_sequence_puzzle"],
	["2_containment_passages", "3_containment_passages"],
	["5_combat", "4_combat"],
	["4_outro", "5_outro"],
	["1_stealth", "player_components/sin_usar/1_stealth"],
	["Tiles", "player_components/Tiles"],
	["skin", "player_components/skin"],
	["i18n", "player_components/i18n"],
	["collectibles", "player_components/collectibles"],
	["characters", "player_components/characters"],
	["reference", "player_components/reference"],
	["ui", "player_components/ui"],
	["tools", "player_components/tools"],
]


static func _abs(path: String) -> String:
	return ProjectSettings.globalize_path(path)


static func _exists_dir(path: String) -> bool:
	return DirAccess.dir_exists_absolute(_abs(path))


## Devuelve: moved, skipped, rewritten, leftovers, errors (lista de textos).
static func run() -> Dictionary:
	var report := {"moved": [], "skipped": [], "rewritten": [], "leftovers": [], "errors": []}
	if _exists_dir(BASE + "/1_intro"):
		report["errors"].append("La carpeta ya está ordenada (existe 1_intro). No se hizo nada.")
		return report
	var plan: Array = []
	for pair: Array in MOVES:
		if _exists_dir(BASE + "/" + pair[0]):
			if _exists_dir(BASE + "/" + pair[1]):
				report["errors"].append("Ya existe el destino: " + pair[1] + ". No se hizo nada.")
				return report
			plan.append(pair)
		else:
			report["skipped"].append(pair[0])
	# Fase A: cada carpeta pasa a un nombre temporal (así no chocan 4_outro y 5_combat).
	var state: Array = []   # [temporal, original, final, pasó_a_final]
	for i in plan.size():
		var pair: Array = plan[i]
		var tmp: String = BASE + "/__echo9_mv_" + str(i)
		var err := DirAccess.rename_absolute(_abs(BASE + "/" + pair[0]), _abs(tmp))
		if err != OK:
			report["errors"].append("No se pudo mover '" + pair[0] + "' (error " + str(err) + "). Se deshizo todo. Cierra las escenas abiertas y reintenta.")
			_rollback(state)
			return report
		state.append([tmp, BASE + "/" + pair[0], BASE + "/" + pair[1], false])
	# Fase B: de temporal a su lugar final.
	for entry: Array in state:
		DirAccess.make_dir_recursive_absolute(_abs(String(entry[2]).get_base_dir()))
		var err := DirAccess.rename_absolute(_abs(entry[0]), _abs(entry[2]))
		if err != OK:
			report["errors"].append("No se pudo colocar '" + String(entry[2]).trim_prefix(BASE + "/") + "' (error " + str(err) + "). Se deshizo todo.")
			_rollback(state)
			return report
		entry[3] = true
		report["moved"].append(String(entry[1]).trim_prefix(BASE + "/") + "  ->  " + String(entry[2]).trim_prefix(BASE + "/"))
	# Corregir rutas dentro de los archivos de texto.
	var files: Array[String] = []
	_collect_text_files(BASE, files)
	for outside: String in OUTSIDE_FILES:
		if FileAccess.file_exists(outside):
			files.append(outside)
	for path in files:
		var original := FileAccess.get_file_as_string(path)
		var updated := original
		for pair: Array in plan:
			updated = updated.replace(BASE + "/" + pair[0] + "/", BASE + "/" + pair[1] + "/")
		if updated != original:
			var out := FileAccess.open(path, FileAccess.WRITE)
			out.store_string(updated)
			out.close()
			report["rewritten"].append(path.trim_prefix("res://"))
	# Comprobar que no quedó ninguna ruta vieja.
	for path in files:
		var content := FileAccess.get_file_as_string(path)
		for pair: Array in plan:
			if content.contains(BASE + "/" + pair[0] + "/"):
				report["leftovers"].append(path.trim_prefix("res://") + "  (" + pair[0] + ")")
	return report


static func _rollback(state: Array) -> void:
	for entry: Array in state:
		if entry[3] and _exists_dir(entry[2]):
			DirAccess.rename_absolute(_abs(entry[2]), _abs(entry[1]))
		elif _exists_dir(entry[0]):
			DirAccess.rename_absolute(_abs(entry[0]), _abs(entry[1]))


static func _collect_text_files(dir_path: String, out: Array[String]) -> void:
	var dir := DirAccess.open(dir_path)
	if dir == null:
		return
	for sub in dir.get_directories():
		_collect_text_files(dir_path + "/" + sub, out)
	for file in dir.get_files():
		if TEXT_EXTENSIONS.has(file.get_extension().to_lower()):
			out.append(dir_path + "/" + file)
