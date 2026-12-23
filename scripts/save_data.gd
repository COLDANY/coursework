class_name SaveData

enum Result { UNCHANGED, SAVED, ERROR }

const PATH := "user://save.cfg"

# Ноль означает первый запуск, -1 — ошибку чтения.
static func load_best(path: String = PATH) -> int:
	if not FileAccess.file_exists(path):
		return 0
	var cfg := ConfigFile.new()
	if cfg.load(path) != OK:
		return -1
	var best: Variant = cfg.get_value("game", "best_score", -1)
	return best if best is int and best >= 0 else -1

static func save_best(score: int, path: String = PATH) -> Result:
	var best := load_best(path)
	if best < 0:
		return Result.ERROR
	if score <= best:
		return Result.UNCHANGED

	# Заменяем прежний файл только после проверки записанного значения.
	var cfg := ConfigFile.new()
	cfg.set_value("game", "best_score", score)
	var temp := path + ".tmp"
	if cfg.save(temp) != OK:
		return Result.ERROR
	if load_best(temp) != score or DirAccess.rename_absolute(temp, path) != OK:
		DirAccess.remove_absolute(temp)
		return Result.ERROR
	return Result.SAVED
