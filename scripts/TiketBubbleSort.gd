extends Control
## Controller untuk Tiket #02: Urutkan Sinyal WiFi (Bubble Sort).
## Tahap 1: Materi Singkat (Urut Naik, Bandingkan 2 Bar Bersebelahan, Kapan Tukar & Berhenti).
## Tahap 2: Mini-Game 5 Misi Berurutan:
##   Misi 1: Urut Naik (Ascending) Bar Sinyal WiFi
##   Misi 2: Urut Turun (Descending) Kartu Bandwidth Lab
##   Misi 3: Tebak Hasil 1 Putaran (Pass)
##   Misi 4: Hitung Jumlah Tukar Posisi (Swap)
##   Misi 5: Tentukan Kapan Bubble Sort Berhenti

const MAIN_MENU_SCENE := "res://scenes/MainMenu.tscn"
const M1_DATA: Array[int] = [45, 20, 85, 60, 30]
const M2_DATA: Array[int] = [30, 75, 50, 90]
const MAX_BAR_HEIGHT := 280.0

const MISSION_TITLES := [
	"Misi 1: Urut Naik",
	"Misi 2: Urut Turun",
	"Misi 3: Tebak Putaran",
	"Misi 4: Hitung Tukar",
	"Misi 5: Kapan Berhenti?",
]

const PASS_CASES := [
	{
		"title": "Soal 1 / 2: Hasil 1 Putaran Penuh (Urut Naik)",
		"prompt": "Data awal:  [ 50,  20,  80,  40 ]\n\nSetelah dijalankan 1 Putaran penuh (bandingkan dari kiri ke kanan, kecil -> besar),\nbagaimana susunan angkanya sekarang?",
		"options": [
			"[ 20,  50,  40,  80 ]",
			"[ 20,  40,  50,  80 ]",
			"[ 50,  20,  40,  80 ]",
			"[ 20,  80,  50,  40 ]",
		],
		"answer": "[ 20,  50,  40,  80 ]",
		"explain": "50 & 20 ditukar -> [20, 50, 80, 40], lalu 50 & 80 tetap, lalu 80 & 40 ditukar -> [20, 50, 40, 80].",
	},
	{
		"title": "Soal 2 / 2: Elemen Terbesar Setelah Putaran ke-1",
		"prompt": "Data awal:  [ 70,  30,  90,  10,  60 ]\n\nJika diurutkan dari kecil ke besar, angka berapa yang PASTI naik ke Slot 5 (paling kanan)\nsetelah Putaran ke-1 selesai?",
		"options": ["60", "70", "90", "10"],
		"answer": "90",
		"explain": "Pada urut naik, angka terbesar (90) selalu terdorong ke posisi paling kanan setelah 1 putaran.",
	},
]

const SWAP_COUNT_CASES := [
	{
		"title": "Soal 1 / 2: Hitung Berapa Kali Tukar Posisi",
		"prompt": "Data awal:  [ 40,  15,  30,  60 ]\n\nDalam 1 Putaran penuh (urut dari kecil ke besar, kiri -> kanan),\nberapa kali terjadi 'Tukar Posisi'?",
		"options": ["1 kali", "2 kali", "3 kali", "4 kali"],
		"answer": "2 kali",
		"explain": "(40 & 15) ditukar = 1 kali -> (40 & 30) ditukar = 2 kali -> (40 & 60) tetap. Total 2 kali tukar.",
	},
	{
		"title": "Soal 2 / 2: Data yang Sudah Urut",
		"prompt": "Data awal:  [ 25,  40,  55,  70 ]\n\nDalam 1 Putaran penuh (urut dari kecil ke besar, kiri -> kanan),\nberapa kali terjadi 'Tukar Posisi'?",
		"options": ["0 kali", "1 kali", "2 kali", "3 kali"],
		"answer": "0 kali",
		"explain": "Semua pasangan sudah urut (25<=40, 40<=55, 55<=70), sehingga tidak ada pertukaran sama sekali (0 kali).",
	},
]

const STOP_CASES := [
	{
		"title": "Kasus 1 / 3: Masih Ada Pertukaran",
		"prompt": "Data saat ini:  [ 15,  30,  25,  60,  80 ]\n\nDalam 1 Putaran penuh barusan, masih ada 1 kali tukar posisi (angka 30 dan 25 ditukar).\nApa yang harus dilakukan Bubble Sort selanjutnya?",
		"options": ["Lanjut Putaran Berikutnya", "Berhenti (Sudah Urut)"],
		"answer": "Lanjut Putaran Berikutnya",
		"explain": "Karena masih ada pertukaran dalam 1 putaran, Bubble Sort wajib lanjut ke putaran berikutnya untuk mengecek ulang.",
	},
	{
		"title": "Kasus 2 / 3: Tidak Ada Pertukaran",
		"prompt": "Data saat ini:  [ 10,  25,  40,  55,  90 ]\n\nDalam 1 Putaran penuh dari Slot 1 sampai Slot 5, TIDAK ADA pertukaran sama sekali (0 kali tukar).\nApa yang harus dilakukan Bubble Sort selanjutnya?",
		"options": ["Lanjut Putaran Berikutnya", "Berhenti (Sudah Urut)"],
		"answer": "Berhenti (Sudah Urut)",
		"explain": "Jika dalam 1 putaran penuh tidak ada pertukaran sama sekali, artinya semua data sudah urut dan proses berhenti.",
	},
	{
		"title": "Kasus 3 / 3: Cek Kondisi Akhir",
		"prompt": "Data saat ini:  [ 20,  35,  50,  45,  75 ]\n\nDalam 1 Putaran penuh barusan, posisi 50 dan 45 masih harus ditukar.\nApa keputusan yang tepat untuk Bubble Sort?",
		"options": ["Lanjut Putaran Berikutnya", "Berhenti (Sudah Urut)"],
		"answer": "Lanjut Putaran Berikutnya",
		"explain": "Masih ada pasangan yang ditukar (50 & 45), jadi belum boleh berhenti dan harus lanjut putaran berikutnya.",
	},
]

const COLOR_BG_MAIN := Color("#0B1120")
const COLOR_BG_SURFACE := Color("#111827")
const COLOR_BG_CARD := Color("#1E293B")
const COLOR_BG_CARD_DARK := Color("#0F172A")
const COLOR_BORDER_DEFAULT := Color("#334155")
const COLOR_ACCENT_BLUE := Color("#38BDF8")
const COLOR_ACCENT_GREEN := Color("#34D399")
const COLOR_ACCENT_AMBER := Color("#FBBF24")
const COLOR_ACCENT_RED := Color("#F87171")
const COLOR_TEXT_PRIMARY := Color("#F8FAFC")
const COLOR_TEXT_SECONDARY := Color("#CBD5E1")
const COLOR_TEXT_MUTED := Color("#94A3B8")

@onready var background_rect: ColorRect = $Background
@onready var top_bar: PanelContainer = $MainMargin/RootVBox/TopBar
@onready var stage_badge: PanelContainer = $MainMargin/RootVBox/TopBar/TopBarMargin/TopBarHBox/HeaderVBox/StageBadge
@onready var stage_badge_label: Label = $MainMargin/RootVBox/TopBar/TopBarMargin/TopBarHBox/HeaderVBox/StageBadge/StageBadgeLabel
@onready var back_button: Button = $MainMargin/RootVBox/TopBar/TopBarMargin/TopBarHBox/BackButton

# Tahap 1: SOP
@onready var sop_stage: PanelContainer = $MainMargin/RootVBox/SopStage
@onready var sop_card_1: PanelContainer = $MainMargin/RootVBox/SopStage/SopMargin/SopVBox/SopCardsRow/SopCard1
@onready var sop_card_2: PanelContainer = $MainMargin/RootVBox/SopStage/SopMargin/SopVBox/SopCardsRow/SopCard2
@onready var sop_card_3: PanelContainer = $MainMargin/RootVBox/SopStage/SopMargin/SopVBox/SopCardsRow/SopCard3
@onready var start_ticket_btn: Button = $MainMargin/RootVBox/SopStage/SopMargin/SopVBox/SopFooter/StartTicketBtn

# Tahap 2: Mini-Game 5 Misi
@onready var game_stage: VBoxContainer = $MainMargin/RootVBox/GameStage
@onready var mission_1_tab_btn: Button = $MainMargin/RootVBox/GameStage/MissionTabs/Mission1TabBtn
@onready var mission_2_tab_btn: Button = $MainMargin/RootVBox/GameStage/MissionTabs/Mission2TabBtn
@onready var mission_3_tab_btn: Button = $MainMargin/RootVBox/GameStage/MissionTabs/Mission3TabBtn
@onready var mission_4_tab_btn: Button = $MainMargin/RootVBox/GameStage/MissionTabs/Mission4TabBtn
@onready var mission_5_tab_btn: Button = $MainMargin/RootVBox/GameStage/MissionTabs/Mission5TabBtn
@onready var mission_progress_label: Label = $MainMargin/RootVBox/GameStage/MissionTabs/MissionProgressLabel

@onready var mission_1_panel: PanelContainer = $MainMargin/RootVBox/GameStage/Mission1Panel
@onready var round_label: Label = $MainMargin/RootVBox/GameStage/Mission1Panel/GameMargin/GameVBox/StatusHeader/RoundLabel
@onready var pass_label: Label = $MainMargin/RootVBox/GameStage/Mission1Panel/GameMargin/GameVBox/StatusHeader/PassLabel
@onready var score_label: Label = $MainMargin/RootVBox/GameStage/Mission1Panel/GameMargin/GameVBox/StatusHeader/ScoreLabel
@onready var bars_panel: PanelContainer = $MainMargin/RootVBox/GameStage/Mission1Panel/GameMargin/GameVBox/BarsPanel
@onready var bars_stage: Control = $MainMargin/RootVBox/GameStage/Mission1Panel/GameMargin/GameVBox/BarsPanel/BarsMargin/BarsStage
@onready var feedback_panel: PanelContainer = $MainMargin/RootVBox/GameStage/Mission1Panel/GameMargin/GameVBox/FeedbackPanel
@onready var feedback_label: Label = $MainMargin/RootVBox/GameStage/Mission1Panel/GameMargin/GameVBox/FeedbackPanel/FeedbackMargin/FeedbackLabel
@onready var keep_btn: Button = $MainMargin/RootVBox/GameStage/Mission1Panel/GameMargin/GameVBox/ControlsRow/KeepBtn
@onready var swap_btn: Button = $MainMargin/RootVBox/GameStage/Mission1Panel/GameMargin/GameVBox/ControlsRow/SwapBtn
@onready var next_round_btn: Button = $MainMargin/RootVBox/GameStage/Mission1Panel/GameMargin/GameVBox/ControlsRow/NextRoundBtn
@onready var undo_btn: Button = $MainMargin/RootVBox/GameStage/Mission1Panel/GameMargin/GameVBox/ControlsRow/UndoBtn
@onready var restart_round_btn: Button = $MainMargin/RootVBox/GameStage/Mission1Panel/GameMargin/GameVBox/ControlsRow/RestartRoundBtn
@onready var finish_back_btn: Button = $MainMargin/RootVBox/GameStage/Mission1Panel/GameMargin/GameVBox/ControlsRow/FinishBackBtn

var _mission_done: Array[bool] = [false, false, false, false, false]
var _mission_scores: Array[int] = [0, 0, 0, 0, 0]
var _mission_notes: Array[String] = ["", "", "", "", ""]
var _active_mission_idx := 0
var _mission_tab_buttons: Array[Button] = []
var _mission_panels: Array[PanelContainer] = []

# State Misi 1 (Urut Naik)
var _bar_nodes: Array[PanelContainer] = []
var _values: Array[int] = []
var _pass_number := 1
var _compare_index := 0
var _sorted_tail := 0
var _swapped_in_pass := false
var _m1_correct := 0
var _m1_total := 0
var _m1_history: Array[Dictionary] = []
var _is_animating := false
var _round_finished := false

# UI & State Misi 2 (Urut Turun / Descending)
var _m2_panel: PanelContainer
var _m2_pass_label: Label
var _m2_card_panels: Array[PanelContainer] = []
var _m2_value_labels: Array[Label] = []
var _m2_slot_labels: Array[Label] = []
var _m2_feedback_panel: PanelContainer
var _m2_feedback_label: Label
var _m2_undo_btn: Button
var _m2_reset_btn: Button
var _m2_keep_btn: Button
var _m2_swap_btn: Button
var _m2_next_btn: Button
var _m2_values: Array[int] = []
var _m2_pass_num := 1
var _m2_compare_idx := 0
var _m2_sorted_tail := 0
var _m2_swapped_in_pass := false
var _m2_correct := 0
var _m2_total := 0
var _m2_history: Array[Dictionary] = []
var _m2_finished := false

# UI & State Misi 3, 4, 5 (Quiz Berbasis Kasus)
var _quiz_state: Dictionary = {}

# UI Evaluasi Akhir Section 2
var _eval_panel: PanelContainer
var _eval_score_label: Label
var _eval_pred_label: Label
var _eval_best_label: Label
var _eval_desc_label: Label
var _eval_items_vbox: VBoxContainer


func _ready() -> void:
	randomize()
	background_rect.color = COLOR_BG_MAIN
	_collect_bar_nodes()
	_mission_tab_buttons = [
		mission_1_tab_btn,
		mission_2_tab_btn,
		mission_3_tab_btn,
		mission_4_tab_btn,
		mission_5_tab_btn,
	]
	_build_mission_2_ui()
	var m3_panel := _build_quiz_mission(2, "Misi 3", PASS_CASES, "Selesai & Lanjut Misi 4 ->", false)
	var m4_panel := _build_quiz_mission(3, "Misi 4", SWAP_COUNT_CASES, "Selesai & Lanjut Misi 5 ->", false)
	var m5_panel := _build_quiz_mission(4, "Misi 5", STOP_CASES, "Selesai & Lihat Nilai", true)
	_build_eval_ui()
	_mission_panels = [mission_1_panel, _m2_panel, m3_panel, m4_panel, m5_panel]

	_apply_styles()
	_connect_signals()
	_show_sop_stage()
	_reset_mission_2()
	_reset_quiz_case(2, 0)
	_reset_quiz_case(3, 0)
	_reset_quiz_case(4, 0)


func _collect_bar_nodes() -> void:
	_bar_nodes = [
		$MainMargin/RootVBox/GameStage/Mission1Panel/GameMargin/GameVBox/BarsPanel/BarsMargin/BarsStage/RouterBar0,
		$MainMargin/RootVBox/GameStage/Mission1Panel/GameMargin/GameVBox/BarsPanel/BarsMargin/BarsStage/RouterBar1,
		$MainMargin/RootVBox/GameStage/Mission1Panel/GameMargin/GameVBox/BarsPanel/BarsMargin/BarsStage/RouterBar2,
		$MainMargin/RootVBox/GameStage/Mission1Panel/GameMargin/GameVBox/BarsPanel/BarsMargin/BarsStage/RouterBar3,
		$MainMargin/RootVBox/GameStage/Mission1Panel/GameMargin/GameVBox/BarsPanel/BarsMargin/BarsStage/RouterBar4,
	]


func _apply_styles() -> void:
	top_bar.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_SURFACE, COLOR_BORDER_DEFAULT, 14, 1))
	sop_stage.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_SURFACE, COLOR_BORDER_DEFAULT, 16, 1))
	mission_1_panel.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_SURFACE, COLOR_BORDER_DEFAULT, 16, 1))
	bars_panel.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_CARD_DARK, COLOR_BORDER_DEFAULT, 14, 1))

	var badge_style := _make_panel_style(Color("#0D2D26"), COLOR_ACCENT_GREEN, 999, 1)
	badge_style.content_margin_left = 12
	badge_style.content_margin_right = 12
	badge_style.content_margin_top = 4
	badge_style.content_margin_bottom = 4
	stage_badge.add_theme_stylebox_override("panel", badge_style)
	stage_badge_label.add_theme_color_override("font_color", COLOR_ACCENT_GREEN)

	sop_card_1.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_CARD, COLOR_ACCENT_GREEN, 14, 2))
	sop_card_2.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_CARD, COLOR_ACCENT_BLUE, 14, 2))
	sop_card_3.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_CARD, COLOR_ACCENT_AMBER, 14, 2))

	_style_secondary_button(back_button, COLOR_ACCENT_BLUE)
	_style_primary_button(start_ticket_btn, COLOR_ACCENT_GREEN)
	_style_secondary_button(keep_btn, COLOR_ACCENT_BLUE)
	_style_primary_button(swap_btn, COLOR_ACCENT_AMBER)
	_style_primary_button(next_round_btn, COLOR_ACCENT_GREEN)
	_style_secondary_button(undo_btn, COLOR_ACCENT_BLUE)
	_style_secondary_button(restart_round_btn, COLOR_ACCENT_AMBER)
	_style_primary_button(finish_back_btn, COLOR_ACCENT_GREEN)


func _connect_signals() -> void:
	back_button.pressed.connect(_on_back_to_menu)
	finish_back_btn.pressed.connect(_on_back_to_menu)
	start_ticket_btn.pressed.connect(_on_start_ticket)
	for i in range(_mission_tab_buttons.size()):
		_mission_tab_buttons[i].pressed.connect(_switch_to_mission.bind(i))
	keep_btn.pressed.connect(_on_keep_pressed)
	swap_btn.pressed.connect(_on_swap_pressed)
	next_round_btn.pressed.connect(_submit_mission_1)
	undo_btn.pressed.connect(_undo_mission_1)
	restart_round_btn.pressed.connect(_on_restart_round_pressed)
	bars_stage.resized.connect(_layout_bars)


func _show_sop_stage() -> void:
	sop_stage.visible = true
	game_stage.visible = false
	_eval_panel.visible = false
	stage_badge_label.text = "TAHAP 1 / 2  •  MATERI SINGKAT"


func _on_start_ticket() -> void:
	sop_stage.visible = false
	game_stage.visible = true
	_eval_panel.visible = false
	stage_badge_label.text = "TAHAP 2 / 2  •  LATIHAN BUBBLE SORT"
	_start_round()
	_switch_to_mission(0)


# ==============================================================================
# NAVIGASI MISI 1 - 5
# ==============================================================================
func _switch_to_mission(idx: int) -> void:
	if idx < 0 or idx >= _mission_panels.size():
		return
	if idx > 0 and not _mission_done[idx - 1]:
		return
	_active_mission_idx = idx
	for i in range(_mission_panels.size()):
		_mission_panels[i].visible = (i == idx)
	_update_mission_tabs()
	if idx == 0:
		call_deferred("_layout_bars")


func _update_mission_tabs() -> void:
	var completed := 0
	for i in range(_mission_tab_buttons.size()):
		var btn := _mission_tab_buttons[i]
		var unlocked := (i == 0) or _mission_done[i - 1]
		var active := (i == _active_mission_idx)
		_style_tab_button(btn, active, COLOR_ACCENT_GREEN)
		btn.disabled = not unlocked
		btn.text = MISSION_TITLES[i] if unlocked else ("[Terkunci] Misi %d" % (i + 1))
		btn.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND if unlocked else Control.CURSOR_FORBIDDEN
		if _mission_done[i]:
			completed += 1

	mission_progress_label.text = "Progres: %d / %d Misi" % [completed, _mission_done.size()]


# ==============================================================================
# MISI 1: URUT NAIK (ASCENDING) BAR SINYAL WIFI
# ==============================================================================
func _start_round() -> void:
	_pass_number = 1
	_compare_index = 0
	_sorted_tail = 0
	_swapped_in_pass = false
	_m1_correct = 0
	_m1_total = 0
	_m1_history.clear()
	_is_animating = false
	_round_finished = _mission_done[0]

	_values.assign(M1_DATA)

	# Reset urutan node agar sesuai index awal
	_bar_nodes = [
		$MainMargin/RootVBox/GameStage/Mission1Panel/GameMargin/GameVBox/BarsPanel/BarsMargin/BarsStage/RouterBar0,
		$MainMargin/RootVBox/GameStage/Mission1Panel/GameMargin/GameVBox/BarsPanel/BarsMargin/BarsStage/RouterBar1,
		$MainMargin/RootVBox/GameStage/Mission1Panel/GameMargin/GameVBox/BarsPanel/BarsMargin/BarsStage/RouterBar2,
		$MainMargin/RootVBox/GameStage/Mission1Panel/GameMargin/GameVBox/BarsPanel/BarsMargin/BarsStage/RouterBar3,
		$MainMargin/RootVBox/GameStage/Mission1Panel/GameMargin/GameVBox/BarsPanel/BarsMargin/BarsStage/RouterBar4,
	]

	next_round_btn.visible = _mission_done[0]
	next_round_btn.text = "Lanjut ke Misi 2 ->" if _mission_done[0] else "Simpan & Lanjut Misi 2 ->"
	finish_back_btn.visible = false
	keep_btn.visible = not _mission_done[0]
	swap_btn.visible = not _mission_done[0]

	_set_feedback(
		"Bandingkan 2 bar yang disorot kuning! Pilih 'Tukar Posisi' atau 'Biarkan Tetap'. Gunakan Undo jika salah klik.",
		COLOR_BORDER_DEFAULT,
		COLOR_TEXT_SECONDARY
	)
	_update_bars_visuals()
	call_deferred("_layout_bars")
	_update_header_labels()


func _layout_bars() -> void:
	if bars_stage.size.x <= 0.0:
		return
	var count := _bar_nodes.size()
	var card_w := 220.0
	var gap := 36.0
	var total_w := count * card_w + (count - 1) * gap
	var start_x := maxf(16.0, (bars_stage.size.x - total_w) * 0.5)
	var card_h := maxf(320.0, bars_stage.size.y - 24.0)

	for i in range(count):
		var bar := _bar_nodes[i]
		bar.size = Vector2(card_w, card_h)
		bar.position = Vector2(start_x + i * (card_w + gap), 12.0)


func _slot_x(index: int) -> float:
	var count := _bar_nodes.size()
	var card_w := 220.0
	var gap := 36.0
	var total_w := count * card_w + (count - 1) * gap
	var start_x := maxf(16.0, (bars_stage.size.x - total_w) * 0.5)
	return start_x + index * (card_w + gap)


func _update_bars_visuals() -> void:
	var sorted_start := _values.size() - _sorted_tail
	for i in range(_bar_nodes.size()):
		var bar := _bar_nodes[i]
		var val := _values[i]
		var is_compared := (not _round_finished) and (i == _compare_index or i == _compare_index + 1)
		var is_sorted := _round_finished or (i >= sorted_start)

		var border_col := COLOR_BORDER_DEFAULT
		var fill_col := Color("#3B82F6")
		if is_compared:
			border_col = COLOR_ACCENT_AMBER
			fill_col = COLOR_ACCENT_AMBER
		elif is_sorted:
			border_col = COLOR_ACCENT_GREEN
			fill_col = COLOR_ACCENT_GREEN

		bar.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_CARD, border_col, 12, 2 if is_compared else 1))

		var value_lbl: Label = bar.get_node("BarMargin/BarVBox/ValueLabel")
		var router_lbl: Label = bar.get_node("BarMargin/BarVBox/RouterLabel")
		var bar_fill: ColorRect = bar.get_node("BarMargin/BarVBox/BarTrack/BarFill")

		value_lbl.text = "%d%%" % val
		value_lbl.add_theme_color_override("font_color", border_col if is_compared or is_sorted else COLOR_TEXT_PRIMARY)
		router_lbl.text = "Slot %d" % (i + 1)
		bar_fill.color = fill_col
		bar_fill.custom_minimum_size = Vector2(84, clampf((val / 100.0) * MAX_BAR_HEIGHT, 24.0, MAX_BAR_HEIGHT))


func _update_header_labels() -> void:
	round_label.text = "Misi 1: Urut Naik (Kecil -> Besar)"
	if _round_finished:
		pass_label.text = "Putaran ke-%d  •  Selesai!" % _pass_number
	else:
		pass_label.text = "Putaran ke-%d  •  Bandingkan Slot %d (Kiri) & Slot %d (Kanan)" % [_pass_number, _compare_index + 1, _compare_index + 2]
	score_label.text = "Langkah: %d" % _m1_total
	keep_btn.disabled = _is_animating or _round_finished or _mission_done[0]
	swap_btn.disabled = _is_animating or _round_finished or _mission_done[0]
	undo_btn.disabled = _is_animating or _mission_done[0] or _m1_history.is_empty()
	restart_round_btn.disabled = _is_animating or _mission_done[0]


func _push_m1_history() -> void:
	_m1_history.append({
		"values": _values.duplicate(),
		"pass_number": _pass_number,
		"compare_index": _compare_index,
		"sorted_tail": _sorted_tail,
		"swapped_in_pass": _swapped_in_pass,
		"correct": _m1_correct,
		"total": _m1_total,
	})


func _undo_mission_1() -> void:
	if _is_animating or _mission_done[0] or _m1_history.is_empty():
		return
	var prev: Dictionary = _m1_history.pop_back()
	_values.assign(prev["values"])
	_pass_number = int(prev["pass_number"])
	_compare_index = int(prev["compare_index"])
	_sorted_tail = int(prev["sorted_tail"])
	_swapped_in_pass = bool(prev["swapped_in_pass"])
	_m1_correct = int(prev["correct"])
	_m1_total = int(prev["total"])
	_round_finished = false

	_bar_nodes = [
		$MainMargin/RootVBox/GameStage/Mission1Panel/GameMargin/GameVBox/BarsPanel/BarsMargin/BarsStage/RouterBar0,
		$MainMargin/RootVBox/GameStage/Mission1Panel/GameMargin/GameVBox/BarsPanel/BarsMargin/BarsStage/RouterBar1,
		$MainMargin/RootVBox/GameStage/Mission1Panel/GameMargin/GameVBox/BarsPanel/BarsMargin/BarsStage/RouterBar2,
		$MainMargin/RootVBox/GameStage/Mission1Panel/GameMargin/GameVBox/BarsPanel/BarsMargin/BarsStage/RouterBar3,
		$MainMargin/RootVBox/GameStage/Mission1Panel/GameMargin/GameVBox/BarsPanel/BarsMargin/BarsStage/RouterBar4,
	]
	keep_btn.visible = true
	swap_btn.visible = true
	next_round_btn.visible = false
	_set_feedback(
		"Langkah terakhir dibatalkan (Undo).",
		COLOR_BORDER_DEFAULT,
		COLOR_TEXT_SECONDARY
	)
	_update_bars_visuals()
	_layout_bars()
	_update_header_labels()


func _on_swap_pressed() -> void:
	if _is_animating or _round_finished or _mission_done[0]:
		return
	_push_m1_history()
	var left_val := _values[_compare_index]
	var right_val := _values[_compare_index + 1]
	_m1_total += 1
	if left_val > right_val:
		_m1_correct += 1
	_swapped_in_pass = true
	_set_feedback(
		"Bar %d%% dan %d%% ditukar posisinya. Lanjut membandingkan pasangan berikutnya." % [left_val, right_val],
		COLOR_ACCENT_BLUE,
		COLOR_TEXT_PRIMARY
	)
	_animate_swap(_compare_index, _compare_index + 1)


func _on_keep_pressed() -> void:
	if _is_animating or _round_finished or _mission_done[0]:
		return
	_push_m1_history()
	var left_val := _values[_compare_index]
	var right_val := _values[_compare_index + 1]
	_m1_total += 1
	if left_val <= right_val:
		_m1_correct += 1
	_set_feedback(
		"Posisi %d%% dan %d%% dibiarkan tetap. Lanjut membandingkan pasangan berikutnya." % [left_val, right_val],
		COLOR_ACCENT_BLUE,
		COLOR_TEXT_PRIMARY
	)
	_advance_comparison()


func _animate_swap(idx_a: int, idx_b: int) -> void:
	_is_animating = true
	_update_header_labels()

	var node_a := _bar_nodes[idx_a]
	var node_b := _bar_nodes[idx_b]
	var target_x_a := _slot_x(idx_b)
	var target_x_b := _slot_x(idx_a)

	var tween := create_tween().set_parallel(true).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(node_a, "position:x", target_x_a, 0.35)
	tween.tween_property(node_b, "position:x", target_x_b, 0.35)
	await tween.finished

	var tmp_val := _values[idx_a]
	_values[idx_a] = _values[idx_b]
	_values[idx_b] = tmp_val

	_bar_nodes[idx_a] = node_b
	_bar_nodes[idx_b] = node_a

	_is_animating = false
	_advance_comparison()


func _advance_comparison() -> void:
	var limit := _values.size() - 1 - _sorted_tail
	_compare_index += 1

	if _compare_index >= limit:
		_sorted_tail += 1
		if not _swapped_in_pass or _sorted_tail >= _values.size() - 1:
			_finish_round()
			return
		_pass_number += 1
		_compare_index = 0
		_swapped_in_pass = false

	_update_bars_visuals()
	_update_header_labels()


func _finish_round() -> void:
	_round_finished = true
	keep_btn.visible = false
	swap_btn.visible = false
	next_round_btn.visible = true
	next_round_btn.text = "Lanjut ke Misi 2 ->" if _mission_done[0] else "Simpan & Lanjut Misi 2 ->"
	_update_bars_visuals()
	_update_header_labels()
	_set_feedback(
		"Semua putaran Misi 1 selesai! Kamu masih bisa tekan 'Undo' bila ada langkah yang ingin diubah, atau klik 'Simpan & Lanjut Misi 2 ->'.",
		COLOR_ACCENT_BLUE,
		COLOR_TEXT_PRIMARY
	)


func _submit_mission_1() -> void:
	if _mission_done[0]:
		_switch_to_mission(1)
		return
	var sorted_ok := _is_sorted(_values, true)
	var raw_score := roundi(20.0 * float(_m1_correct) / float(maxi(1, _m1_total)))
	if not sorted_ok:
		raw_score = mini(raw_score, 12)
	_mission_scores[0] = clampi(raw_score, 0, 20)
	if sorted_ok and _m1_correct == _m1_total:
		_mission_notes[0] = "Tepat! Seluruh %d keputusan perbandingan urut naik dilakukan tanpa kesalahan." % _m1_total
	elif sorted_ok:
		_mission_notes[0] = "Hasil akhir urut naik (%s), dengan %d dari %d keputusan perbandingan tepat." % [str(_values), _m1_correct, _m1_total]
	else:
		_mission_notes[0] = "Hasil akhir %s belum terurut menaik. Pada urut naik, tukar hanya jika bar kiri lebih besar dari kanan." % str(_values)

	_mission_done[0] = true
	_update_mission_tabs()
	_update_header_labels()
	_switch_to_mission(1)


func _is_sorted(arr: Array[int], ascending: bool) -> bool:
	for i in range(arr.size() - 1):
		if ascending and arr[i] > arr[i + 1]:
			return false
		if not ascending and arr[i] < arr[i + 1]:
			return false
	return true


func _on_restart_round_pressed() -> void:
	if _mission_done[0]:
		return
	_start_round()


# ==============================================================================
# HELPER BANGUN SHELL MISI 2 - 5
# ==============================================================================
func _create_mission_shell(header_left: String, header_right_text: String = "") -> Dictionary:
	var panel := PanelContainer.new()
	panel.visible = false
	panel.size_flags_vertical = Control.SIZE_EXPAND_FILL
	panel.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_SURFACE, COLOR_BORDER_DEFAULT, 16, 1))
	game_stage.add_child(panel)

	var margin := MarginContainer.new()
	margin.add_theme_constant_override("margin_left", 28)
	margin.add_theme_constant_override("margin_top", 24)
	margin.add_theme_constant_override("margin_right", 28)
	margin.add_theme_constant_override("margin_bottom", 24)
	panel.add_child(margin)

	var vbox := VBoxContainer.new()
	vbox.add_theme_constant_override("separation", 18)
	margin.add_child(vbox)

	var header := HBoxContainer.new()
	header.add_theme_constant_override("separation", 14)
	vbox.add_child(header)

	var title_lbl := Label.new()
	title_lbl.text = header_left
	title_lbl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	title_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	title_lbl.add_theme_font_size_override("font_size", 22)
	title_lbl.add_theme_color_override("font_color", COLOR_ACCENT_GREEN)
	header.add_child(title_lbl)

	var right_lbl := Label.new()
	right_lbl.text = header_right_text
	right_lbl.add_theme_font_size_override("font_size", 19)
	right_lbl.add_theme_color_override("font_color", COLOR_TEXT_PRIMARY)
	header.add_child(right_lbl)

	return {"panel": panel, "vbox": vbox, "title": title_lbl, "right": right_lbl}


func _create_feedback_box(parent_vbox: VBoxContainer) -> Dictionary:
	var f_panel := PanelContainer.new()
	parent_vbox.add_child(f_panel)

	var f_margin := MarginContainer.new()
	f_margin.add_theme_constant_override("margin_left", 20)
	f_margin.add_theme_constant_override("margin_top", 14)
	f_margin.add_theme_constant_override("margin_right", 20)
	f_margin.add_theme_constant_override("margin_bottom", 14)
	f_panel.add_child(f_margin)

	var f_label := Label.new()
	f_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	f_label.add_theme_font_size_override("font_size", 17)
	f_margin.add_child(f_label)

	return {"panel": f_panel, "label": f_label}


func _set_box_feedback(panel: PanelContainer, label: Label, text: String, border_color: Color, text_color: Color) -> void:
	panel.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_CARD_DARK, border_color, 10, 1))
	label.text = text
	label.add_theme_color_override("font_color", text_color)


# ==============================================================================
# MISI 2: URUT TURUN (DESCENDING) KARTU BANDWIDTH LAB
# ==============================================================================
func _build_mission_2_ui() -> void:
	var shell := _create_mission_shell("Misi 2: Urut Turun (Besar -> Kecil)", "Putaran ke-1")
	_m2_panel = shell["panel"]
	_m2_pass_label = shell["right"]
	var vbox: VBoxContainer = shell["vbox"]

	var cards_panel := PanelContainer.new()
	cards_panel.size_flags_vertical = Control.SIZE_EXPAND_FILL
	cards_panel.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_CARD_DARK, COLOR_BORDER_DEFAULT, 14, 1))
	vbox.add_child(cards_panel)

	var cards_margin := MarginContainer.new()
	cards_margin.add_theme_constant_override("margin_left", 24)
	cards_margin.add_theme_constant_override("margin_top", 24)
	cards_margin.add_theme_constant_override("margin_right", 24)
	cards_margin.add_theme_constant_override("margin_bottom", 24)
	cards_panel.add_child(cards_margin)

	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 20)
	cards_margin.add_child(row)

	_m2_card_panels.clear()
	_m2_value_labels.clear()
	_m2_slot_labels.clear()
	for i in range(4):
		var card := PanelContainer.new()
		card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		row.add_child(card)

		var c_margin := MarginContainer.new()
		c_margin.add_theme_constant_override("margin_left", 16)
		c_margin.add_theme_constant_override("margin_top", 18)
		c_margin.add_theme_constant_override("margin_right", 16)
		c_margin.add_theme_constant_override("margin_bottom", 18)
		card.add_child(c_margin)

		var c_vbox := VBoxContainer.new()
		c_vbox.alignment = BoxContainer.ALIGNMENT_CENTER
		c_vbox.add_theme_constant_override("separation", 12)
		c_margin.add_child(c_vbox)

		var slot_lbl := Label.new()
		slot_lbl.text = "Slot %d" % (i + 1)
		slot_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		slot_lbl.add_theme_font_size_override("font_size", 18)
		slot_lbl.add_theme_color_override("font_color", COLOR_TEXT_MUTED)
		c_vbox.add_child(slot_lbl)

		var val_lbl := Label.new()
		val_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		val_lbl.add_theme_font_size_override("font_size", 38)
		c_vbox.add_child(val_lbl)

		_m2_card_panels.append(card)
		_m2_value_labels.append(val_lbl)
		_m2_slot_labels.append(slot_lbl)

	var fb := _create_feedback_box(vbox)
	_m2_feedback_panel = fb["panel"]
	_m2_feedback_label = fb["label"]

	var controls := HBoxContainer.new()
	controls.alignment = BoxContainer.ALIGNMENT_CENTER
	controls.add_theme_constant_override("separation", 16)
	vbox.add_child(controls)

	_m2_undo_btn = Button.new()
	_m2_undo_btn.text = "Undo"
	_m2_undo_btn.custom_minimum_size = Vector2(0, 52)
	_m2_undo_btn.disabled = true
	_m2_undo_btn.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	_m2_undo_btn.add_theme_font_size_override("font_size", 18)
	_style_secondary_button(_m2_undo_btn, COLOR_ACCENT_BLUE)
	_m2_undo_btn.pressed.connect(_undo_mission_2)
	controls.add_child(_m2_undo_btn)

	_m2_reset_btn = Button.new()
	_m2_reset_btn.text = "Ulangi Misi 2"
	_m2_reset_btn.custom_minimum_size = Vector2(0, 52)
	_m2_reset_btn.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	_m2_reset_btn.add_theme_font_size_override("font_size", 18)
	_style_secondary_button(_m2_reset_btn, COLOR_ACCENT_AMBER)
	_m2_reset_btn.pressed.connect(_on_m2_reset_pressed)
	controls.add_child(_m2_reset_btn)

	_m2_keep_btn = Button.new()
	_m2_keep_btn.text = "Biarkan Tetap"
	_m2_keep_btn.custom_minimum_size = Vector2(0, 52)
	_m2_keep_btn.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	_m2_keep_btn.add_theme_font_size_override("font_size", 18)
	_style_secondary_button(_m2_keep_btn, COLOR_ACCENT_BLUE)
	_m2_keep_btn.pressed.connect(_on_m2_keep_pressed)
	controls.add_child(_m2_keep_btn)

	_m2_swap_btn = Button.new()
	_m2_swap_btn.text = "Tukar Posisi"
	_m2_swap_btn.custom_minimum_size = Vector2(0, 52)
	_m2_swap_btn.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	_m2_swap_btn.add_theme_font_size_override("font_size", 18)
	_style_primary_button(_m2_swap_btn, COLOR_ACCENT_AMBER)
	_m2_swap_btn.pressed.connect(_on_m2_swap_pressed)
	controls.add_child(_m2_swap_btn)

	_m2_next_btn = Button.new()
	_m2_next_btn.text = "Simpan & Lanjut Misi 3 ->"
	_m2_next_btn.custom_minimum_size = Vector2(0, 52)
	_m2_next_btn.visible = false
	_m2_next_btn.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	_m2_next_btn.add_theme_font_size_override("font_size", 18)
	_style_primary_button(_m2_next_btn, COLOR_ACCENT_GREEN)
	_m2_next_btn.pressed.connect(_submit_mission_2)
	controls.add_child(_m2_next_btn)


func _reset_mission_2() -> void:
	_m2_values.assign(M2_DATA)
	_m2_pass_num = 1
	_m2_compare_idx = 0
	_m2_sorted_tail = 0
	_m2_swapped_in_pass = false
	_m2_correct = 0
	_m2_total = 0
	_m2_history.clear()
	_m2_finished = _mission_done[1]
	_m2_keep_btn.visible = not _mission_done[1]
	_m2_swap_btn.visible = not _mission_done[1]
	_m2_next_btn.visible = _mission_done[1]
	_m2_next_btn.text = "Lanjut ke Misi 3 ->" if _mission_done[1] else "Simpan & Lanjut Misi 3 ->"
	_set_box_feedback(
		_m2_feedback_panel,
		_m2_feedback_label,
		"Urutkan dari BESAR ke KECIL: pilih 'Tukar Posisi' jika kartu kiri lebih kecil dari kanan, atau 'Biarkan Tetap' jika sudah urut. Gunakan Undo bila salah klik.",
		COLOR_BORDER_DEFAULT,
		COLOR_TEXT_SECONDARY
	)
	_render_mission_2()


func _on_m2_reset_pressed() -> void:
	if _mission_done[1]:
		return
	_reset_mission_2()


func _push_m2_history() -> void:
	_m2_history.append({
		"values": _m2_values.duplicate(),
		"pass_num": _m2_pass_num,
		"compare_idx": _m2_compare_idx,
		"sorted_tail": _m2_sorted_tail,
		"swapped_in_pass": _m2_swapped_in_pass,
		"correct": _m2_correct,
		"total": _m2_total,
	})


func _undo_mission_2() -> void:
	if _mission_done[1] or _m2_history.is_empty():
		return
	var prev: Dictionary = _m2_history.pop_back()
	_m2_values.assign(prev["values"])
	_m2_pass_num = int(prev["pass_num"])
	_m2_compare_idx = int(prev["compare_idx"])
	_m2_sorted_tail = int(prev["sorted_tail"])
	_m2_swapped_in_pass = bool(prev["swapped_in_pass"])
	_m2_correct = int(prev["correct"])
	_m2_total = int(prev["total"])
	_m2_finished = false
	_m2_keep_btn.visible = true
	_m2_swap_btn.visible = true
	_m2_next_btn.visible = false
	_set_box_feedback(
		_m2_feedback_panel,
		_m2_feedback_label,
		"Langkah terakhir dibatalkan (Undo).",
		COLOR_BORDER_DEFAULT,
		COLOR_TEXT_SECONDARY
	)
	_render_mission_2()


func _on_m2_swap_pressed() -> void:
	if _m2_finished or _mission_done[1]:
		return
	_push_m2_history()
	var left_val := _m2_values[_m2_compare_idx]
	var right_val := _m2_values[_m2_compare_idx + 1]
	_m2_total += 1
	if left_val < right_val:
		_m2_correct += 1
	_m2_values[_m2_compare_idx] = right_val
	_m2_values[_m2_compare_idx + 1] = left_val
	_m2_swapped_in_pass = true
	_set_box_feedback(
		_m2_feedback_panel,
		_m2_feedback_label,
		"%d Mbps dan %d Mbps ditukar posisinya. Lanjut ke pasangan berikutnya." % [left_val, right_val],
		COLOR_ACCENT_BLUE,
		COLOR_TEXT_PRIMARY
	)
	_advance_mission_2()


func _on_m2_keep_pressed() -> void:
	if _m2_finished or _mission_done[1]:
		return
	_push_m2_history()
	var left_val := _m2_values[_m2_compare_idx]
	var right_val := _m2_values[_m2_compare_idx + 1]
	_m2_total += 1
	if left_val >= right_val:
		_m2_correct += 1
	_set_box_feedback(
		_m2_feedback_panel,
		_m2_feedback_label,
		"%d Mbps dan %d Mbps dibiarkan tetap. Lanjut ke pasangan berikutnya." % [left_val, right_val],
		COLOR_ACCENT_BLUE,
		COLOR_TEXT_PRIMARY
	)
	_advance_mission_2()


func _advance_mission_2() -> void:
	var limit := _m2_values.size() - 1 - _m2_sorted_tail
	_m2_compare_idx += 1
	if _m2_compare_idx >= limit:
		_m2_sorted_tail += 1
		if not _m2_swapped_in_pass or _m2_sorted_tail >= _m2_values.size() - 1:
			_m2_finished = true
			_m2_keep_btn.visible = false
			_m2_swap_btn.visible = false
			_m2_next_btn.visible = true
			_m2_next_btn.text = "Lanjut ke Misi 3 ->" if _mission_done[1] else "Simpan & Lanjut Misi 3 ->"
			_set_box_feedback(
				_m2_feedback_panel,
				_m2_feedback_label,
				"Semua putaran Misi 2 selesai! Kamu masih bisa tekan 'Undo' bila ingin mengubah langkah, atau klik 'Simpan & Lanjut Misi 3 ->'.",
				COLOR_ACCENT_BLUE,
				COLOR_TEXT_PRIMARY
			)
			_render_mission_2()
			return
		_m2_pass_num += 1
		_m2_compare_idx = 0
		_m2_swapped_in_pass = false
	_render_mission_2()


func _submit_mission_2() -> void:
	if _mission_done[1]:
		_switch_to_mission(2)
		return
	var sorted_ok := _is_sorted(_m2_values, false)
	var raw_score := roundi(20.0 * float(_m2_correct) / float(maxi(1, _m2_total)))
	if not sorted_ok:
		raw_score = mini(raw_score, 12)
	_mission_scores[1] = clampi(raw_score, 0, 20)
	if sorted_ok and _m2_correct == _m2_total:
		_mission_notes[1] = "Tepat! Seluruh %d keputusan urut turun (besar ke kecil) dilakukan tanpa kesalahan." % _m2_total
	elif sorted_ok:
		_mission_notes[1] = "Hasil akhir urut turun (%s), dengan %d dari %d keputusan perbandingan tepat." % [str(_m2_values), _m2_correct, _m2_total]
	else:
		_mission_notes[1] = "Hasil akhir %s belum terurut turun (besar -> kecil). Pada urut turun, tukar jika kartu kiri lebih kecil dari kanan." % str(_m2_values)

	_mission_done[1] = true
	_update_mission_tabs()
	_render_mission_2()
	_switch_to_mission(2)


func _render_mission_2() -> void:
	if _m2_finished:
		_m2_pass_label.text = "Putaran ke-%d  •  Selesai!" % _m2_pass_num
	else:
		_m2_pass_label.text = "Putaran ke-%d  •  Bandingkan Slot %d (Kiri) & Slot %d (Kanan)" % [_m2_pass_num, _m2_compare_idx + 1, _m2_compare_idx + 2]

	_m2_undo_btn.disabled = _mission_done[1] or _m2_history.is_empty()
	_m2_reset_btn.disabled = _mission_done[1]

	var sorted_start := _m2_values.size() - _m2_sorted_tail
	for i in range(_m2_card_panels.size()):
		var is_compared := (not _m2_finished) and (i == _m2_compare_idx or i == _m2_compare_idx + 1)
		var is_sorted := _m2_finished or (i >= sorted_start)
		var col := COLOR_BORDER_DEFAULT
		if is_compared:
			col = COLOR_ACCENT_AMBER
		elif is_sorted:
			col = COLOR_ACCENT_GREEN
		_m2_card_panels[i].add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_CARD, col, 12, 2 if is_compared else 1))
		_m2_value_labels[i].text = "%d Mbps" % _m2_values[i]
		_m2_value_labels[i].add_theme_color_override("font_color", col if (is_compared or is_sorted) else COLOR_TEXT_PRIMARY)
		_m2_slot_labels[i].text = "Slot %d (Kiri)" % (i + 1) if (is_compared and i == _m2_compare_idx) else ("Slot %d (Kanan)" % (i + 1) if is_compared else ("Slot %d" % (i + 1)))


# ==============================================================================
# MISI 3, 4, 5: QUIZ INTERAKTIF (EVALUASI SENYAP)
# ==============================================================================
func _build_quiz_mission(mission_idx: int, mission_prefix: String, cases: Array, next_label: String, is_last_mission: bool) -> PanelContainer:
	var shell := _create_mission_shell(mission_prefix)
	var panel: PanelContainer = shell["panel"]
	var title_lbl: Label = shell["title"]
	var right_lbl: Label = shell["right"]
	var vbox: VBoxContainer = shell["vbox"]

	var prompt_panel := PanelContainer.new()
	prompt_panel.size_flags_vertical = Control.SIZE_EXPAND_FILL
	prompt_panel.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_CARD_DARK, COLOR_ACCENT_BLUE, 12, 1))
	vbox.add_child(prompt_panel)

	var p_margin := MarginContainer.new()
	p_margin.add_theme_constant_override("margin_left", 32)
	p_margin.add_theme_constant_override("margin_top", 28)
	p_margin.add_theme_constant_override("margin_right", 32)
	p_margin.add_theme_constant_override("margin_bottom", 28)
	prompt_panel.add_child(p_margin)

	var prompt_lbl := Label.new()
	prompt_lbl.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	prompt_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	prompt_lbl.add_theme_constant_override("line_spacing", 10)
	prompt_lbl.add_theme_font_size_override("font_size", 22)
	prompt_lbl.add_theme_color_override("font_color", COLOR_TEXT_PRIMARY)
	p_margin.add_child(prompt_lbl)

	var options_row := HBoxContainer.new()
	options_row.add_theme_constant_override("separation", 16)
	vbox.add_child(options_row)

	var option_count: int = cases[0]["options"].size()
	var opt_buttons: Array[Button] = []
	for i in range(option_count):
		var btn := Button.new()
		btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		btn.custom_minimum_size = Vector2(0, 66)
		btn.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		btn.add_theme_font_size_override("font_size", 20)
		btn.pressed.connect(_on_quiz_option_pressed.bind(mission_idx, i))
		options_row.add_child(btn)
		opt_buttons.append(btn)

	var fb := _create_feedback_box(vbox)
	var fb_panel: PanelContainer = fb["panel"]
	var fb_label: Label = fb["label"]

	var footer_row := HBoxContainer.new()
	footer_row.alignment = BoxContainer.ALIGNMENT_END
	footer_row.add_theme_constant_override("separation", 14)
	vbox.add_child(footer_row)

	var next_btn := Button.new()
	next_btn.text = next_label
	next_btn.custom_minimum_size = Vector2(0, 52)
	next_btn.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	next_btn.add_theme_font_size_override("font_size", 18)
	_style_primary_button(next_btn, COLOR_ACCENT_GREEN)
	next_btn.pressed.connect(_on_quiz_submit_or_next.bind(mission_idx))
	footer_row.add_child(next_btn)

	var picked_arr: Array[String] = []
	var scores_arr: Array[int] = []
	var notes_arr: Array[String] = []
	for _k in range(cases.size()):
		picked_arr.append("")
		scores_arr.append(0)
		notes_arr.append("")

	_quiz_state[mission_idx] = {
		"prefix": mission_prefix,
		"cases": cases,
		"case_idx": 0,
		"picked": picked_arr,
		"case_correct": scores_arr,
		"case_notes": notes_arr,
		"next_label": next_label,
		"is_last": is_last_mission,
		"title_lbl": title_lbl,
		"right_lbl": right_lbl,
		"prompt_lbl": prompt_lbl,
		"opt_buttons": opt_buttons,
		"fb_panel": fb_panel,
		"fb_label": fb_label,
		"next_btn": next_btn,
	}
	return panel


func _reset_quiz_case(mission_idx: int, case_idx: int) -> void:
	var st: Dictionary = _quiz_state[mission_idx]
	var cases: Array = st["cases"]
	if case_idx == 0 and not _mission_done[mission_idx]:
		var picked_arr: Array = st["picked"]
		var corr_arr: Array = st["case_correct"]
		var notes_arr: Array = st["case_notes"]
		for k in range(cases.size()):
			picked_arr[k] = ""
			corr_arr[k] = 0
			notes_arr[k] = ""

	var data: Dictionary = cases[case_idx]
	st["case_idx"] = case_idx
	st["title_lbl"].text = "%s — %s" % [st["prefix"], data["title"]]
	st["right_lbl"].text = "Soal %d / %d" % [case_idx + 1, cases.size()]
	st["prompt_lbl"].text = data["prompt"]
	_set_box_feedback(
		st["fb_panel"],
		st["fb_label"],
		"Pilih jawaban yang paling tepat, lalu klik tombol lanjut di bawah.",
		COLOR_BORDER_DEFAULT,
		COLOR_TEXT_SECONDARY
	)
	_render_quiz_options(mission_idx)


func _on_quiz_option_pressed(mission_idx: int, opt_idx: int) -> void:
	if _mission_done[mission_idx]:
		return
	var st: Dictionary = _quiz_state[mission_idx]
	var case_idx: int = st["case_idx"]
	var data: Dictionary = st["cases"][case_idx]
	st["picked"][case_idx] = String(data["options"][opt_idx])
	_render_quiz_options(mission_idx)


func _on_quiz_submit_or_next(mission_idx: int) -> void:
	var st: Dictionary = _quiz_state[mission_idx]
	if _mission_done[mission_idx]:
		if bool(st["is_last"]):
			_show_evaluation_screen()
		else:
			_switch_to_mission(mission_idx + 1)
		return

	var cases: Array = st["cases"]
	var case_idx: int = st["case_idx"]
	var picked: String = st["picked"][case_idx]
	if picked == "":
		_set_box_feedback(
			st["fb_panel"],
			st["fb_label"],
			"Pilih salah satu jawaban terlebih dahulu sebelum lanjut.",
			COLOR_ACCENT_AMBER,
			COLOR_ACCENT_AMBER
		)
		return

	var data: Dictionary = cases[case_idx]
	var answer: String = data["answer"]
	var is_ok := (picked == answer)
	st["case_correct"][case_idx] = 1 if is_ok else 0
	if is_ok:
		st["case_notes"][case_idx] = "Soal %d tepat (%s)" % [case_idx + 1, answer]
	else:
		st["case_notes"][case_idx] = "Soal %d seharusnya '%s' (%s)" % [case_idx + 1, answer, data["explain"]]

	if case_idx < cases.size() - 1:
		_reset_quiz_case(mission_idx, case_idx + 1)
	else:
		var correct_total := 0
		for c in st["case_correct"]:
			correct_total += int(c)
		_mission_scores[mission_idx] = roundi(20.0 * float(correct_total) / float(cases.size()))
		if correct_total == cases.size():
			_mission_notes[mission_idx] = "Tepat! Seluruh %d soal pada %s dijawab dengan benar." % [cases.size(), MISSION_TITLES[mission_idx]]
		else:
			_mission_notes[mission_idx] = "; ".join(st["case_notes"]) + "."
		_mission_done[mission_idx] = true
		_update_mission_tabs()
		_render_quiz_options(mission_idx)
		if bool(st["is_last"]):
			_show_evaluation_screen()
		else:
			_switch_to_mission(mission_idx + 1)


func _render_quiz_options(mission_idx: int) -> void:
	var st: Dictionary = _quiz_state[mission_idx]
	var cases: Array = st["cases"]
	var case_idx: int = st["case_idx"]
	var data: Dictionary = cases[case_idx]
	var options: Array = data["options"]
	var picked: String = st["picked"][case_idx]
	var is_done: bool = _mission_done[mission_idx]
	var opt_buttons: Array = st["opt_buttons"]
	for i in range(opt_buttons.size()):
		var btn: Button = opt_buttons[i]
		var text_val: String = options[i]
		btn.text = text_val
		btn.disabled = is_done
		if text_val == picked:
			_style_tab_button(btn, true, COLOR_ACCENT_BLUE, is_done)
		else:
			_style_secondary_button(btn, COLOR_ACCENT_BLUE)

	var next_btn: Button = st["next_btn"]
	if is_done:
		next_btn.text = "Lihat Hasil Evaluasi" if bool(st["is_last"]) else ("Lanjut ke Misi %d ->" % (mission_idx + 2))
	elif case_idx < cases.size() - 1:
		next_btn.text = "Simpan & Lanjut Soal %d ->" % (case_idx + 2)
	else:
		next_btn.text = String(st["next_label"])


# ==============================================================================
# LAYAR EVALUASI AKHIR SECTION 2 (NILAI + DESKRIPSI + PEMBAHASAN)
# ==============================================================================
func _build_eval_ui() -> void:
	_eval_panel = PanelContainer.new()
	_eval_panel.visible = false
	_eval_panel.size_flags_vertical = Control.SIZE_EXPAND_FILL
	_eval_panel.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_SURFACE, COLOR_BORDER_DEFAULT, 16, 1))
	$MainMargin/RootVBox.add_child(_eval_panel)

	var margin := MarginContainer.new()
	margin.add_theme_constant_override("margin_left", 28)
	margin.add_theme_constant_override("margin_top", 22)
	margin.add_theme_constant_override("margin_right", 28)
	margin.add_theme_constant_override("margin_bottom", 22)
	_eval_panel.add_child(margin)

	var vbox := VBoxContainer.new()
	vbox.add_theme_constant_override("separation", 16)
	margin.add_child(vbox)

	var summary_card := PanelContainer.new()
	summary_card.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_CARD, COLOR_ACCENT_GREEN, 14, 2))
	vbox.add_child(summary_card)

	var s_margin := MarginContainer.new()
	s_margin.add_theme_constant_override("margin_left", 24)
	s_margin.add_theme_constant_override("margin_top", 18)
	s_margin.add_theme_constant_override("margin_right", 24)
	s_margin.add_theme_constant_override("margin_bottom", 18)
	summary_card.add_child(s_margin)

	var s_hbox := HBoxContainer.new()
	s_hbox.add_theme_constant_override("separation", 24)
	s_margin.add_child(s_hbox)

	var score_box := VBoxContainer.new()
	score_box.custom_minimum_size = Vector2(220, 0)
	score_box.add_theme_constant_override("separation", 6)
	s_hbox.add_child(score_box)

	var score_caption := Label.new()
	score_caption.text = "NILAI AKHIR BUBBLE SORT"
	score_caption.add_theme_font_size_override("font_size", 15)
	score_caption.add_theme_color_override("font_color", COLOR_TEXT_MUTED)
	score_box.add_child(score_caption)

	_eval_score_label = Label.new()
	_eval_score_label.text = "0 / 100"
	_eval_score_label.add_theme_font_size_override("font_size", 48)
	_eval_score_label.add_theme_color_override("font_color", COLOR_ACCENT_GREEN)
	score_box.add_child(_eval_score_label)

	_eval_pred_label = Label.new()
	_eval_pred_label.text = "Predikat: -"
	_eval_pred_label.add_theme_font_size_override("font_size", 20)
	_eval_pred_label.add_theme_color_override("font_color", COLOR_ACCENT_BLUE)
	score_box.add_child(_eval_pred_label)

	var desc_box := VBoxContainer.new()
	desc_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	desc_box.add_theme_constant_override("separation", 10)
	s_hbox.add_child(desc_box)

	_eval_best_label = Label.new()
	_eval_best_label.text = "Skor Terbaik: 0 / 100"
	_eval_best_label.add_theme_font_size_override("font_size", 17)
	_eval_best_label.add_theme_color_override("font_color", COLOR_ACCENT_AMBER)
	desc_box.add_child(_eval_best_label)

	_eval_desc_label = Label.new()
	_eval_desc_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_eval_desc_label.add_theme_constant_override("line_spacing", 6)
	_eval_desc_label.add_theme_font_size_override("font_size", 19)
	_eval_desc_label.add_theme_color_override("font_color", COLOR_TEXT_PRIMARY)
	desc_box.add_child(_eval_desc_label)

	var list_title := Label.new()
	list_title.text = "RINCIAN EVALUASI & PEMBAHASAN PER MISI"
	list_title.add_theme_font_size_override("font_size", 16)
	list_title.add_theme_color_override("font_color", COLOR_TEXT_MUTED)
	vbox.add_child(list_title)

	var scroll := ScrollContainer.new()
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	vbox.add_child(scroll)

	_eval_items_vbox = VBoxContainer.new()
	_eval_items_vbox.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_eval_items_vbox.add_theme_constant_override("separation", 12)
	scroll.add_child(_eval_items_vbox)

	var btn_row := HBoxContainer.new()
	btn_row.alignment = BoxContainer.ALIGNMENT_END
	btn_row.add_theme_constant_override("separation", 16)
	vbox.add_child(btn_row)

	var retry_btn := Button.new()
	retry_btn.text = "Ulangi Tiket #02"
	retry_btn.custom_minimum_size = Vector2(0, 52)
	retry_btn.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	retry_btn.add_theme_font_size_override("font_size", 18)
	_style_secondary_button(retry_btn, COLOR_ACCENT_AMBER)
	retry_btn.pressed.connect(_restart_whole_ticket)
	btn_row.add_child(retry_btn)

	var home_btn := Button.new()
	home_btn.text = "Kembali ke Meja Kerja"
	home_btn.custom_minimum_size = Vector2(0, 52)
	home_btn.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	home_btn.add_theme_font_size_override("font_size", 18)
	_style_primary_button(home_btn, COLOR_ACCENT_GREEN)
	home_btn.pressed.connect(_on_back_to_menu)
	btn_row.add_child(home_btn)


func _show_evaluation_screen() -> void:
	var total := 0
	for s in _mission_scores:
		total += s
	var saved: Dictionary = ProgressManager.record_result("bubble_sort", total)
	var pred: String = String(saved["predicate"])

	game_stage.visible = false
	_eval_panel.visible = true
	stage_badge_label.text = "EVALUASI AKHIR  •  TIKET #02 BUBBLE SORT"

	_eval_score_label.text = "%d / 100" % total
	_eval_pred_label.text = "Predikat: %s" % pred
	_eval_best_label.text = "Skor Terbaik Tersimpan: %d / 100" % int(saved["best_score"])
	_eval_desc_label.text = _build_eval_description(total)

	for child in _eval_items_vbox.get_children():
		child.queue_free()

	for i in range(5):
		var item_panel := PanelContainer.new()
		var sc := _mission_scores[i]
		var col := COLOR_ACCENT_GREEN if sc == 20 else (COLOR_ACCENT_AMBER if sc >= 10 else COLOR_ACCENT_RED)
		item_panel.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_CARD_DARK, col, 10, 1))
		_eval_items_vbox.add_child(item_panel)

		var i_margin := MarginContainer.new()
		i_margin.add_theme_constant_override("margin_left", 16)
		i_margin.add_theme_constant_override("margin_top", 12)
		i_margin.add_theme_constant_override("margin_right", 16)
		i_margin.add_theme_constant_override("margin_bottom", 12)
		item_panel.add_child(i_margin)

		var i_vbox := VBoxContainer.new()
		i_vbox.add_theme_constant_override("separation", 4)
		i_margin.add_child(i_vbox)

		var top_line := HBoxContainer.new()
		i_vbox.add_child(top_line)

		var m_lbl := Label.new()
		m_lbl.text = MISSION_TITLES[i]
		m_lbl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		m_lbl.add_theme_font_size_override("font_size", 18)
		m_lbl.add_theme_color_override("font_color", COLOR_TEXT_PRIMARY)
		top_line.add_child(m_lbl)

		var s_lbl := Label.new()
		s_lbl.text = "Skor: %d / 20" % sc
		s_lbl.add_theme_font_size_override("font_size", 18)
		s_lbl.add_theme_color_override("font_color", col)
		top_line.add_child(s_lbl)

		var n_lbl := Label.new()
		n_lbl.text = _mission_notes[i]
		n_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		n_lbl.add_theme_font_size_override("font_size", 16)
		n_lbl.add_theme_color_override("font_color", COLOR_TEXT_SECONDARY)
		i_vbox.add_child(n_lbl)


func _build_eval_description(total: int) -> String:
	var weak: Array[String] = []
	for i in range(5):
		if _mission_scores[i] < 20:
			weak.append(MISSION_TITLES[i])
	if total >= 85 and weak.is_empty():
		return "Luar biasa! Kamu sudah memahami seluruh konsep Bubble Sort: urut naik, urut turun, hasil 1 putaran, jumlah pertukaran, hingga syarat berhenti."
	if total >= 70:
		return "Bagus! Kamu sudah menguasai alur utama Bubble Sort. Tinjau kembali pembahasan pada %s untuk hasil maksimal." % ", ".join(weak)
	if total >= 55:
		return "Cukup baik! Kamu memahami sebagian langkah Bubble Sort, namun masih perlu berlatih lagi pada: %s." % ", ".join(weak)
	return "Kamu masih perlu latihan lagi pada materi Bubble Sort (terutama %s). Baca kembali Materi Singkat lalu ulangi Tiket #02." % ", ".join(weak)


func _restart_whole_ticket() -> void:
	_mission_done = [false, false, false, false, false]
	_mission_scores = [0, 0, 0, 0, 0]
	_mission_notes = ["", "", "", "", ""]
	_start_round()
	_reset_mission_2()
	_reset_quiz_case(2, 0)
	_reset_quiz_case(3, 0)
	_reset_quiz_case(4, 0)
	_eval_panel.visible = false
	game_stage.visible = true
	stage_badge_label.text = "TAHAP 2 / 2  •  LATIHAN BUBBLE SORT"
	_switch_to_mission(0)


func _on_back_to_menu() -> void:
	get_tree().change_scene_to_file(MAIN_MENU_SCENE)


func _set_feedback(text: String, border_color: Color, text_color: Color) -> void:
	feedback_panel.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_CARD_DARK, border_color, 10, 1))
	feedback_label.text = text
	feedback_label.add_theme_color_override("font_color", text_color)


func _make_panel_style(bg_color: Color, border_color: Color, radius: int, border_width: int) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = bg_color
	style.border_color = border_color
	style.set_border_width_all(border_width)
	style.set_corner_radius_all(radius)
	return style


func _style_primary_button(button: Button, accent: Color) -> void:
	var normal := _make_panel_style(accent, accent, 10, 0)
	normal.content_margin_top = 12
	normal.content_margin_bottom = 12
	normal.content_margin_left = 20
	normal.content_margin_right = 20

	var hover := _make_panel_style(accent.lightened(0.14), accent.lightened(0.2), 10, 0)
	hover.content_margin_top = 12
	hover.content_margin_bottom = 12
	hover.content_margin_left = 20
	hover.content_margin_right = 20

	button.add_theme_stylebox_override("normal", normal)
	button.add_theme_stylebox_override("hover", hover)
	button.add_theme_stylebox_override("pressed", hover)
	button.add_theme_stylebox_override("focus", hover)
	button.add_theme_color_override("font_color", Color("#0B1120"))
	button.add_theme_color_override("font_hover_color", Color("#0B1120"))
	button.add_theme_color_override("font_pressed_color", Color("#0B1120"))


func _style_secondary_button(button: Button, accent: Color) -> void:
	var normal := _make_panel_style(COLOR_BG_CARD, COLOR_BORDER_DEFAULT, 10, 1)
	normal.content_margin_top = 12
	normal.content_margin_bottom = 12
	normal.content_margin_left = 18
	normal.content_margin_right = 18

	var hover := _make_panel_style(Color("#253349"), accent, 10, 1)
	hover.content_margin_top = 12
	hover.content_margin_bottom = 12
	hover.content_margin_left = 18
	hover.content_margin_right = 18

	var disabled := _make_panel_style(COLOR_BG_CARD_DARK, COLOR_BORDER_DEFAULT, 10, 1)
	disabled.content_margin_top = 12
	disabled.content_margin_bottom = 12
	disabled.content_margin_left = 18
	disabled.content_margin_right = 18

	button.add_theme_stylebox_override("normal", normal)
	button.add_theme_stylebox_override("hover", hover)
	button.add_theme_stylebox_override("pressed", hover)
	button.add_theme_stylebox_override("focus", hover)
	button.add_theme_stylebox_override("disabled", disabled)
	button.add_theme_color_override("font_color", COLOR_TEXT_PRIMARY)
	button.add_theme_color_override("font_hover_color", accent)
	button.add_theme_color_override("font_disabled_color", COLOR_TEXT_MUTED)


func _style_tab_button(button: Button, active: bool, accent: Color, highlight_disabled: bool = false) -> void:
	var bg := Color("#162840") if active else COLOR_BG_CARD
	var border := accent if active else COLOR_BORDER_DEFAULT
	var style := _make_panel_style(bg, border, 10, 2 if active else 1)
	style.content_margin_top = 12
	style.content_margin_bottom = 12
	style.content_margin_left = 20
	style.content_margin_right = 20

	var disabled_style := style if highlight_disabled else _make_panel_style(COLOR_BG_CARD_DARK, COLOR_BORDER_DEFAULT, 10, 1)
	disabled_style.content_margin_top = 12
	disabled_style.content_margin_bottom = 12
	disabled_style.content_margin_left = 20
	disabled_style.content_margin_right = 20

	button.add_theme_stylebox_override("normal", style)
	button.add_theme_stylebox_override("hover", style)
	button.add_theme_stylebox_override("pressed", style)
	button.add_theme_stylebox_override("focus", style)
	button.add_theme_stylebox_override("disabled", disabled_style)
	button.add_theme_color_override("font_color", accent if active else COLOR_TEXT_SECONDARY)
	button.add_theme_color_override("font_disabled_color", accent if highlight_disabled else COLOR_TEXT_MUTED)
