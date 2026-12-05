extends Node
## Autoload penyimpan nilai terakhir, skor terbaik, dan predikat per section game.

const SAVE_PATH := "user://it_support_progress.cfg"

var _results: Dictionary = {}


func _ready() -> void:
	_load_results()


func _load_results() -> void:
	var cfg := ConfigFile.new()
	if cfg.load(SAVE_PATH) != OK:
		return
	for section_id in cfg.get_sections():
		_results[section_id] = {
			"completed": bool(cfg.get_value(section_id, "completed", false)),
			"last_score": int(cfg.get_value(section_id, "last_score", 0)),
			"best_score": int(cfg.get_value(section_id, "best_score", 0)),
			"predicate": String(cfg.get_value(section_id, "predicate", "")),
		}


func record_result(section_id: String, raw_score: int) -> Dictionary:
	var score := clampi(raw_score, 0, 100)
	var prev: Dictionary = _results.get(section_id, {})
	var prev_best := int(prev.get("best_score", 0))
	var best := maxi(prev_best, score)
	var predicate := get_predicate(score)

	var entry := {
		"completed": true,
		"last_score": score,
		"best_score": best,
		"predicate": predicate,
	}
	_results[section_id] = entry

	var cfg := ConfigFile.new()
	cfg.load(SAVE_PATH)
	cfg.set_value(section_id, "completed", true)
	cfg.set_value(section_id, "last_score", score)
	cfg.set_value(section_id, "best_score", best)
	cfg.set_value(section_id, "predicate", predicate)
	cfg.save(SAVE_PATH)
	return entry


func get_result(section_id: String) -> Dictionary:
	return _results.get(section_id, {
		"completed": false,
		"last_score": 0,
		"best_score": 0,
		"predicate": "",
	})


func get_predicate(score: int) -> String:
	if score >= 85:
		return "Sangat Baik"
	if score >= 70:
		return "Baik"
	if score >= 55:
		return "Cukup"
	return "Perlu Latihan Lagi"
