# Borra las imágenes que quedaron DUPLICADAS en las carpetas viejas tras ordenar el juego.
# Solo borra un archivo si en su carpeta nueva existe una copia EXACTA (se compara el contenido).
# Si una copia vieja es distinta o no tiene gemela, NO se toca y se avisa.
extends RefCounted

const BASE := "res://scenes/quests/story_quests/estation _echo_9"
## [carpeta vieja, carpeta nueva]
const PAIRS: Array = [
	["0_intro", "1_intro"],
	["1_stealth", "player_components/sin_usar/1_stealth"],
	["2_containment_passages", "3_containment_passages"],
	["3_sequence_puzzle", "2_sequence_puzzle"],
	["5_combat", "4_combat"],
	["Tiles", "player_components/Tiles"],
	["characters", "player_components/characters"],
	["reference", "player_components/reference"],
]


static func _abs(path: String) -> String:
	return ProjectSettings.globalize_path(path)


## Devuelve: deleted (archivos borrados), kept (los que NO se tocaron y por qué), removed_dirs.
static func run() -> Dictionary:
	var report := {"deleted": [], "kept": [], "removed_dirs": []}
	for pair: Array in PAIRS:
		var old_dir: String = BASE + "/" + pair[0]
		if not DirAccess.dir_exists_absolute(_abs(old_dir)):
			continue
		_clean(old_dir, BASE + "/" + pair[1], report)
		_remove_orphan_imports(old_dir)
		_remove_empty_dirs(old_dir, report)
	return report


static func _clean(old_dir: String, new_dir: String, report: Dictionary) -> void:
	var dir := DirAccess.open(old_dir)
	if dir == null:
		return
	for sub in dir.get_directories():
		_clean(old_dir + "/" + sub, new_dir + "/" + sub, report)
	for file in dir.get_files():
		if file.ends_with(".import"):
			continue
		var old_path: String = old_dir + "/" + file
		var twin: String = new_dir + "/" + file
		if not FileAccess.file_exists(twin):
			report["kept"].append(old_path.trim_prefix(BASE + "/") + "  (no tiene copia en la carpeta nueva)")
		elif FileAccess.get_md5(old_path) != FileAccess.get_md5(twin):
			report["kept"].append(old_path.trim_prefix(BASE + "/") + "  (es DISTINTO a la copia nueva)")
		else:
			DirAccess.remove_absolute(_abs(old_path))
			report["deleted"].append(old_path.trim_prefix(BASE + "/"))


## Un .import sin su imagen ya no sirve.
static func _remove_orphan_imports(dir_path: String) -> void:
	var dir := DirAccess.open(dir_path)
	if dir == null:
		return
	for sub in dir.get_directories():
		_remove_orphan_imports(dir_path + "/" + sub)
	for file in dir.get_files():
		if file.ends_with(".import") and not FileAccess.file_exists(dir_path + "/" + file.trim_suffix(".import")):
			DirAccess.remove_absolute(_abs(dir_path + "/" + file))


static func _remove_empty_dirs(dir_path: String, report: Dictionary) -> void:
	var dir := DirAccess.open(dir_path)
	if dir == null:
		return
	for sub in dir.get_directories():
		_remove_empty_dirs(dir_path + "/" + sub, report)
	var left := DirAccess.open(dir_path)
	if left.get_files().is_empty() and left.get_directories().is_empty():
		DirAccess.remove_absolute(_abs(dir_path))
		report["removed_dirs"].append(dir_path.trim_prefix(BASE + "/"))
