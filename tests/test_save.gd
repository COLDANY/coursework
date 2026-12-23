extends SceneTree

const Main = preload("res://scripts/main.gd")
var failures := 0

func check(ok: bool, scenario: String) -> void:
	print("PASS " if ok else "FAIL ", scenario)
	if not ok:
		failures += 1

func _init() -> void:
	var dir := DirAccess.create_temp("tower_record")
	if dir == null:
		quit(1)
		return
	var path := dir.get_current_dir().path_join("save.cfg")
	check(SaveData.load_best(path) == 0, "first launch")
	var result := SaveData.save_best(100, path)
	check(result == SaveData.Result.SAVED and Main._score_text(100, result) == "Счёт: 100  (новый рекорд!)", "first record")
	check(SaveData.save_best(120, path) == SaveData.Result.SAVED and SaveData.load_best(path) == 120, "replace and reload")
	for score: int in [100, 120]:
		result = SaveData.save_best(score, path)
		check(result == SaveData.Result.UNCHANGED and SaveData.load_best(path) == 120 and Main._score_text(score, result) == "Счёт: %d" % score, "unchanged %d" % score)
	# Каталог вместо временного файла блокирует запись даже с правами администратора.
	dir.make_dir("save.cfg.tmp")
	result = SaveData.save_best(150, path)
	check(result == SaveData.Result.ERROR and SaveData.load_best(path) == 120 and Main._score_text(150, result) == "Счёт: 150  (не удалось сохранить рекорд)", "write failure")
	dir.remove("save.cfg.tmp")
	var cfg := ConfigFile.new()
	cfg.set_value("game", "best_score", "invalid")
	cfg.save(path)
	result = SaveData.save_best(200, path)
	check(result == SaveData.Result.ERROR and SaveData.load_best(path) == -1 and cfg.load(path) == OK and cfg.get_value("game", "best_score") == "invalid", "invalid data preserved")
	quit(1 if failures else 0)
