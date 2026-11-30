# Revisa que TODAS las líneas de diálogo de Estación Echo 9 tengan traducción (español e inglés).
#
# Cómo usarla: abre este archivo en el editor de scripts de Godot > Archivo > Ejecutar (Ctrl+Shift+X).
# Te muestra, por cada escena (intro, puzzle, laberinto, combate, outro...), cuántas líneas hay y cuántas
# faltan, y escribe lista para copiar y pegar la entrada que falta en i18n/echo9_i18n.gd.
@tool
extends EditorScript

const I18N := preload("res://scenes/quests/story_quests/estation _echo_9/player_components/i18n/echo9_i18n.gd")
const ROOT := "res://scenes/quests/story_quests/estation _echo_9"
const SKIP_PREFIXES := ["#", "~", "do ", "=>", "if ", "elif", "else", "set ", "match", "when", "using"]


func _run() -> void:
	print("== Estación Echo 9: revisión de textos ==")
	var missing_es: Array[String] = []
	var missing_en: Array[String] = []
	var total := 0
	var covered := 0
	var files: Array[String] = []
	_collect(ROOT, files)
	files.sort()
	for path in files:
		var lines := _texts_in(path)
		var missing_here := 0
		for text in lines:
			total += 1
			if I18N.ES_TO_EN.has(text) or I18N.EN_TO_ES.has(text):
				covered += 1
				continue
			missing_here += 1
			if _looks_spanish(text):
				missing_es.append(text)
			else:
				missing_en.append(text)
		print("  %-70s %2d líneas | sin traducir: %d" % [path.trim_prefix(ROOT + "/"), lines.size(), missing_here])
	print("Total: %d líneas | con traducción: %d | faltan: %d" % [total, covered, total - covered])
	if not missing_es.is_empty():
		print("\nCopia esto dentro de ES_TO_EN (están en español, falta el inglés):")
		for text in missing_es:
			print('\t"%s": "",' % text.replace('"', '\\"'))
	if not missing_en.is_empty():
		print("\nCopia esto dentro de EN_TO_ES (están en inglés, falta el español):")
		for text in missing_en:
			print('\t"%s": "",' % text.replace('"', '\\"'))
	if total == covered:
		print("Todo traducido.")


func _collect(dir_path: String, out: Array[String]) -> void:
	var dir := DirAccess.open(dir_path)
	if dir == null:
		return
	for sub in dir.get_directories():
		_collect(dir_path + "/" + sub, out)
	for file in dir.get_files():
		if file.ends_with(".dialogue"):
			out.append(dir_path + "/" + file)


func _texts_in(path: String) -> Array[String]:
	var result: Array[String] = []
	var character_rx := RegEx.create_from_string("^(\\{\\{\\w+\\}\\}|[A-Za-zÁÉÍÓÚáéíóúñ_]+): (.*)$")
	var trailing_rx := RegEx.create_from_string("(\\s*\\[(?:if|#|ID:)[^\\]]*\\])+\\s*$")
	for raw in FileAccess.get_file_as_string(path).split("\n"):
		var line := raw.strip_edges()
		if line.is_empty():
			continue
		var skip := false
		for prefix in SKIP_PREFIXES:
			if line.begins_with(prefix):
				skip = true
				break
		if skip:
			continue
		if line.begins_with("- "):
			line = line.trim_prefix("- ")
			if line.contains(" => "):
				line = line.split(" => ")[0]
		line = trailing_rx.sub(line, "")
		var found := character_rx.search(line)
		if found != null:
			line = found.get_string(2)
		if not line.is_empty():
			result.append(line.strip_edges())
	return result


func _looks_spanish(text: String) -> bool:
	for letter in "áéíóúñ¿¡":
		if text.contains(letter):
			return true
	var padded := " " + text.to_lower() + " "
	for word in [" el ", " la ", " los ", " las ", " de ", " que ", " una ", " un ", " es ", " está ", " no ", " con ", " para ", " su ", " del "]:
		if padded.contains(word):
			return true
	return false
