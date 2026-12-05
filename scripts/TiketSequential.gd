extends Control
## Controller untuk Tiket #01: Tukar PC & Urutkan Langkah (Sequential).
## Terdiri dari 2 tahap:
## 1. Materi Singkat (2 halaman kartu materi Next/Prev + tombol Kerjakan Tiket).
## 2. Mini-Game 5 Misi Berurutan (Misi 1: Tukar PC, Misi 2: Urutkan 5 Langkah,
##    Misi 3: Simbol Flowchart, Misi 4: Cari Error Urutan, Misi 5: Hitung Alur).

const MAIN_MENU_SCENE := "res://scenes/MainMenu.tscn"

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

const SOP_PAGES := [
	{
		"tag": "HALAMAN 1 / 2  •  KONSEP DASAR",
		"title": "Algoritma Sequential (Berurutan)",
		"summary": "Semua langkah dikerjakan berurutan dari atas ke bawah, satu per satu, tanpa ada yang dilewati.",
		"cards": [
			{
				"heading": "1. Jalan Satu Per Satu",
				"body": "Setiap langkah dijalankan tepat 1 kali secara urut dari awal sampai akhir.",
				"accent": Color("#38BDF8"),
			},
			{
				"heading": "2. Saling Bergantung",
				"body": "Langkah berikutnya baru bisa berjalan dengan benar kalau langkah sebelumnya sudah selesai dilakukan.",
				"accent": Color("#34D399"),
			},
			{
				"heading": "3. Urutan Tidak Boleh Terbalik",
				"body": "Kalau urutannya salah atau tertukar, hasilnya bisa gagal atau data saling tertimpa (Logical Error).",
				"accent": Color("#FBBF24"),
			},
		],
	},
	{
		"tag": "HALAMAN 2 / 2  •  SIMBOL FLOWCHART DASAR",
		"title": "Simbol Flowchart Dasar",
		"summary": "Flowchart adalah diagram alur untuk menggambarkan urutan langkah kerja agar mudah dibaca dan tidak salah proses.",
		"cards": [
			{
				"heading": "Oval / Kapsul (Mulai & Selesai)",
				"body": "Dipakai untuk menandai titik awal (Mulai) dan titik akhir (Selesai) dari suatu alur kerja.",
				"accent": Color("#38BDF8"),
			},
			{
				"heading": "Jajar Genjang (Input & Output)",
				"body": "Dipakai saat memasukkan data (Input) atau menampilkan hasil (Output), misalnya memilih file tugas.",
				"accent": Color("#34D399"),
			},
			{
				"heading": "Persegi Panjang (Proses)",
				"body": "Dipakai untuk menggambarkan tindakan atau pekerjaan, misalnya memindahkan PC atau meng-upload file.",
				"accent": Color("#FBBF24"),
			},
		],
	},
]

const CORRECT_ORDER := [
	"Mulai",
	"Buka Browser & Login",
	"Pilih File Tugas",
	"Klik Upload & Tunggu 100%",
	"Selesai",
]

const SHUFFLED_STEPS := [
	"Klik Upload & Tunggu 100%",
	"Mulai",
	"Selesai",
	"Pilih File Tugas",
	"Buka Browser & Login",
]

const MISSION_TITLES := [
	"Misi 1: Tukar PC",
	"Misi 2: Urutkan",
	"Misi 3: Flowchart",
	"Misi 4: Cari Error",
	"Misi 5: Hitung Alur",
]

const FLOWCHART_SYMBOLS := [
	"Oval (Mulai/Selesai)",
	"Jajar Genjang (Input/Output)",
	"Persegi Panjang (Proses)",
]

const FLOWCHART_ITEMS := [
	{"step": "1. Mulai", "answer": 0},
	{"step": "2. Masukkan NIS Siswa", "answer": 1},
	{"step": "3. Cetak Kartu ke Printer", "answer": 2},
	{"step": "4. Tampilkan Status: Berhasil", "answer": 1},
	{"step": "5. Selesai", "answer": 0},
]

const DEBUG_CASES := [
	{
		"title": "Kasus 1 / 2: Pasang Printer Lab",
		"hint": "Klik 2 langkah yang posisinya tertukar untuk menukarnya, lalu tekan 'Periksa Urutan'.",
		"buggy": [
			"Mulai",
			"Cetak Dokumen Tes",
			"Install Driver Printer",
			"Sambungkan Kabel & Nyalakan Printer",
			"Selesai",
		],
		"correct": [
			"Mulai",
			"Sambungkan Kabel & Nyalakan Printer",
			"Install Driver Printer",
			"Cetak Dokumen Tes",
			"Selesai",
		],
	},
	{
		"title": "Kasus 2 / 2: Backup Data PC Guru",
		"hint": "Klik 2 langkah yang posisinya tertukar untuk menukarnya, lalu tekan 'Periksa Urutan'.",
		"buggy": [
			"Mulai",
			"Salin Folder Dokumen Penting",
			"Colok Flashdisk Cadangan",
			"Cek File Hasil Salinan",
			"Selesai",
		],
		"correct": [
			"Mulai",
			"Colok Flashdisk Cadangan",
			"Salin Folder Dokumen Penting",
			"Cek File Hasil Salinan",
			"Selesai",
		],
	},
]

const TRACE_CASES := [
	{
		"title": "Soal 1 / 2: Hitung Stok Kabel LAN",
		"lines": [
			"1.  stok = 10",
			"2.  stok = stok + 15",
			"3.  stok = stok - 4",
			"4.  stok = stok + 3",
			"5.  Tampilkan nilai akhir stok",
		],
		"options": ["21", "24", "25", "28"],
		"answer": "24",
		"explain": "10 -> +15 = 25 -> -4 = 21 -> +3 = 24.",
	},
	{
		"title": "Soal 2 / 2: Hitung Kuota PC Lab",
		"lines": [
			"1.  kuota = 20",
			"2.  kuota = kuota - 6",
			"3.  kuota = kuota + 2",
			"4.  kuota = kuota - 6",
			"5.  Tampilkan nilai akhir kuota",
		],
		"options": ["8", "10", "12", "14"],
		"answer": "10",
		"explain": "20 -> -6 = 14 -> +2 = 16 -> -6 = 10.",
	},
]

# Top bar
@onready var background_rect: ColorRect = $Background
@onready var top_bar: PanelContainer = $MainMargin/RootVBox/TopBar
@onready var back_button: Button = $MainMargin/RootVBox/TopBar/TopBarMargin/TopBarHBox/BackButton
@onready var stage_badge_panel: PanelContainer = $MainMargin/RootVBox/TopBar/TopBarMargin/TopBarHBox/HeaderVBox/StageBadge
@onready var stage_badge_label: Label = $MainMargin/RootVBox/TopBar/TopBarMargin/TopBarHBox/HeaderVBox/StageBadge/StageBadgeLabel

# Stage 1: SOP
@onready var sop_stage: Control = $MainMargin/RootVBox/SopStage
@onready var sop_card_panel: PanelContainer = $MainMargin/RootVBox/SopStage/SopCardPanel
@onready var sop_page_tag: Label = $MainMargin/RootVBox/SopStage/SopCardPanel/SopMargin/SopVBox/SopPageTag
@onready var sop_title: Label = $MainMargin/RootVBox/SopStage/SopCardPanel/SopMargin/SopVBox/SopTitle
@onready var sop_summary: Label = $MainMargin/RootVBox/SopStage/SopCardPanel/SopMargin/SopVBox/SopSummary
@onready var sop_prev_button: Button = $MainMargin/RootVBox/SopStage/SopCardPanel/SopMargin/SopVBox/SopFooter/PrevButton
@onready var sop_page_indicator: Label = $MainMargin/RootVBox/SopStage/SopCardPanel/SopMargin/SopVBox/SopFooter/PageIndicator
@onready var sop_next_button: Button = $MainMargin/RootVBox/SopStage/SopCardPanel/SopMargin/SopVBox/SopFooter/NextButton
@onready var start_ticket_button: Button = $MainMargin/RootVBox/SopStage/SopCardPanel/SopMargin/SopVBox/SopFooter/StartTicketButton

# Stage 2: Mini-Game container
@onready var game_stage: Control = $MainMargin/RootVBox/GameStage
@onready var mission_a_tab_btn: Button = $MainMargin/RootVBox/GameStage/MissionTabs/MissionATabBtn
@onready var mission_b_tab_btn: Button = $MainMargin/RootVBox/GameStage/MissionTabs/MissionBTabBtn
@onready var mission_c_tab_btn: Button = $MainMargin/RootVBox/GameStage/MissionTabs/MissionCTabBtn
@onready var mission_d_tab_btn: Button = $MainMargin/RootVBox/GameStage/MissionTabs/MissionDTabBtn
@onready var mission_e_tab_btn: Button = $MainMargin/RootVBox/GameStage/MissionTabs/MissionETabBtn
@onready var mission_progress_label: Label = $MainMargin/RootVBox/GameStage/MissionTabs/MissionProgressLabel

# Misi A: Swap 3 Variabel
@onready var mission_a_panel: PanelContainer = $MainMargin/RootVBox/GameStage/MissionAPanel
@onready var slot_a_panel: PanelContainer = $MainMargin/RootVBox/GameStage/MissionAPanel/MissionAMargin/MissionAVBox/SlotsRow/SlotACard
@onready var slot_b_panel: PanelContainer = $MainMargin/RootVBox/GameStage/MissionAPanel/MissionAMargin/MissionAVBox/SlotsRow/SlotBCard
@onready var slot_c_panel: PanelContainer = $MainMargin/RootVBox/GameStage/MissionAPanel/MissionAMargin/MissionAVBox/SlotsRow/SlotCCard
@onready var slot_a_value: Label = $MainMargin/RootVBox/GameStage/MissionAPanel/MissionAMargin/MissionAVBox/SlotsRow/SlotACard/SlotAMargin/SlotAVBox/SlotAValue
@onready var slot_b_value: Label = $MainMargin/RootVBox/GameStage/MissionAPanel/MissionAMargin/MissionAVBox/SlotsRow/SlotBCard/SlotBMargin/SlotBVBox/SlotBValue
@onready var slot_c_value: Label = $MainMargin/RootVBox/GameStage/MissionAPanel/MissionAMargin/MissionAVBox/SlotsRow/SlotCCard/SlotCMargin/SlotCVBox/SlotCValue
@onready var mission_a_log_panel: PanelContainer = $MainMargin/RootVBox/GameStage/MissionAPanel/MissionAMargin/MissionAVBox/MiddleRow/LogPanel
@onready var mission_a_log_label: Label = $MainMargin/RootVBox/GameStage/MissionAPanel/MissionAMargin/MissionAVBox/MiddleRow/LogPanel/LogMargin/LogVBox/LogLabel
@onready var mission_a_feedback_panel: PanelContainer = $MainMargin/RootVBox/GameStage/MissionAPanel/MissionAMargin/MissionAVBox/FeedbackBar
@onready var mission_a_feedback_label: Label = $MainMargin/RootVBox/GameStage/MissionAPanel/MissionAMargin/MissionAVBox/FeedbackBar/FeedbackMargin/FeedbackHBox/FeedbackLabel
@onready var mission_a_undo_btn: Button = $MainMargin/RootVBox/GameStage/MissionAPanel/MissionAMargin/MissionAVBox/FeedbackBar/FeedbackMargin/FeedbackHBox/UndoMissionABtn
@onready var mission_a_reset_btn: Button = $MainMargin/RootVBox/GameStage/MissionAPanel/MissionAMargin/MissionAVBox/FeedbackBar/FeedbackMargin/FeedbackHBox/ResetMissionABtn
@onready var mission_a_next_btn: Button = $MainMargin/RootVBox/GameStage/MissionAPanel/MissionAMargin/MissionAVBox/FeedbackBar/FeedbackMargin/FeedbackHBox/NextMissionBtn

@onready var btn_a_to_b: Button = $MainMargin/RootVBox/GameStage/MissionAPanel/MissionAMargin/MissionAVBox/MiddleRow/ControlsPanel/ControlsMargin/ControlsVBox/ButtonsGrid/BtnAToB
@onready var btn_a_to_c: Button = $MainMargin/RootVBox/GameStage/MissionAPanel/MissionAMargin/MissionAVBox/MiddleRow/ControlsPanel/ControlsMargin/ControlsVBox/ButtonsGrid/BtnAToC
@onready var btn_b_to_a: Button = $MainMargin/RootVBox/GameStage/MissionAPanel/MissionAMargin/MissionAVBox/MiddleRow/ControlsPanel/ControlsMargin/ControlsVBox/ButtonsGrid/BtnBToA
@onready var btn_b_to_c: Button = $MainMargin/RootVBox/GameStage/MissionAPanel/MissionAMargin/MissionAVBox/MiddleRow/ControlsPanel/ControlsMargin/ControlsVBox/ButtonsGrid/BtnBToC
@onready var btn_c_to_a: Button = $MainMargin/RootVBox/GameStage/MissionAPanel/MissionAMargin/MissionAVBox/MiddleRow/ControlsPanel/ControlsMargin/ControlsVBox/ButtonsGrid/BtnCToA
@onready var btn_c_to_b: Button = $MainMargin/RootVBox/GameStage/MissionAPanel/MissionAMargin/MissionAVBox/MiddleRow/ControlsPanel/ControlsMargin/ControlsVBox/ButtonsGrid/BtnCToB
@onready var controls_panel: PanelContainer = $MainMargin/RootVBox/GameStage/MissionAPanel/MissionAMargin/MissionAVBox/MiddleRow/ControlsPanel

# Misi B: Sensitivitas Urutan
@onready var mission_b_panel: PanelContainer = $MainMargin/RootVBox/GameStage/MissionBPanel
@onready var bank_panel: PanelContainer = $MainMargin/RootVBox/GameStage/MissionBPanel/MissionBMargin/MissionBVBox/ColumnsRow/BankPanel
@onready var sequence_panel: PanelContainer = $MainMargin/RootVBox/GameStage/MissionBPanel/MissionBMargin/MissionBVBox/ColumnsRow/SequencePanel
@onready var mission_b_feedback_panel: PanelContainer = $MainMargin/RootVBox/GameStage/MissionBPanel/MissionBMargin/MissionBVBox/MissionBFooter
@onready var mission_b_feedback_label: Label = $MainMargin/RootVBox/GameStage/MissionBPanel/MissionBMargin/MissionBVBox/MissionBFooter/FooterMargin/FooterHBox/MissionBFeedback
@onready var mission_b_undo_btn: Button = $MainMargin/RootVBox/GameStage/MissionBPanel/MissionBMargin/MissionBVBox/MissionBFooter/FooterMargin/FooterHBox/UndoMissionBBtn
@onready var mission_b_reset_btn: Button = $MainMargin/RootVBox/GameStage/MissionBPanel/MissionBMargin/MissionBVBox/MissionBFooter/FooterMargin/FooterHBox/ResetMissionBBtn
@onready var mission_b_check_btn: Button = $MainMargin/RootVBox/GameStage/MissionBPanel/MissionBMargin/MissionBVBox/MissionBFooter/FooterMargin/FooterHBox/CheckMissionBBtn
@onready var mission_b_back_btn: Button = $MainMargin/RootVBox/GameStage/MissionBPanel/MissionBMargin/MissionBVBox/MissionBFooter/FooterMargin/FooterHBox/FinishBackBtn

var _sop_page_index := 0
var _sop_info_cards: Array[PanelContainer] = []
var _mission_done: Array[bool] = [false, false, false, false, false]
var _mission_scores: Array[int] = [0, 0, 0, 0, 0]
var _mission_notes: Array[String] = ["", "", "", "", ""]
var _active_mission_idx := 0
var _mission_tab_buttons: Array[Button] = []
var _mission_panels: Array[PanelContainer] = []

# State Misi 1
var _slots := {
	"A": "PC Spek Tinggi",
	"B": "PC Spek Rendah",
	"C": "",
}
var _move_logs: Array[String] = []
var _m1_history: Array[Dictionary] = []
var _m1_overwritten := false
var _mission_a_locked := false

# State Misi 2
var _bank_buttons: Array[Button] = []
var _slot_buttons: Array[Button] = []
var _placed_steps: Array[String] = ["", "", "", "", ""]
var _m2_history: Array[Array] = []

# UI & State Misi 3 (Flowchart)
var _m3_panel: PanelContainer
var _m3_choice_groups: Array = []
var _m3_selected: Array[int] = [-1, -1, -1, -1, -1]
var _m3_feedback_panel: PanelContainer
var _m3_feedback_label: Label
var _m3_check_btn: Button

# UI & State Misi 4 (Cari Error)
var _m4_panel: PanelContainer
var _m4_title_label: Label
var _m4_step_buttons: Array[Button] = []
var _m4_feedback_panel: PanelContainer
var _m4_feedback_label: Label
var _m4_undo_btn: Button
var _m4_check_btn: Button
var _m4_case_idx := 0
var _m4_steps: Array[String] = []
var _m4_history: Array[Array] = []
var _m4_selected_idx := -1
var _m4_case_scores: Array[int] = [0, 0]
var _m4_case_notes: Array[String] = ["", ""]

# UI & State Misi 5 (Hitung Alur)
var _m5_panel: PanelContainer
var _m5_title_label: Label
var _m5_code_label: Label
var _m5_option_buttons: Array[Button] = []
var _m5_feedback_panel: PanelContainer
var _m5_feedback_label: Label
var _m5_next_btn: Button
var _m5_case_idx := 0
var _m5_picked: Array[String] = ["", ""]
var _m5_case_scores: Array[int] = [0, 0]
var _m5_case_notes: Array[String] = ["", ""]

# UI Layar Evaluasi Akhir Section
var _eval_panel: PanelContainer
var _eval_score_label: Label
var _eval_pred_label: Label
var _eval_best_label: Label
var _eval_desc_label: Label
var _eval_items_vbox: VBoxContainer


func _ready() -> void:
	background_rect.color = COLOR_BG_MAIN
	_collect_dynamic_groups()
	_build_mission_3_ui()
	_build_mission_4_ui()
	_build_mission_5_ui()
	_build_eval_ui()
	_mission_panels = [mission_a_panel, mission_b_panel, _m3_panel, _m4_panel, _m5_panel]
	_apply_styles()
	_connect_signals()
	_show_sop_stage()
	_render_sop_page()
	_reset_mission_a()
	_reset_mission_b()
	_reset_mission_3()
	_reset_mission_4(0)
	_reset_mission_5(0)


func _collect_dynamic_groups() -> void:
	_mission_tab_buttons = [
		mission_a_tab_btn,
		mission_b_tab_btn,
		mission_c_tab_btn,
		mission_d_tab_btn,
		mission_e_tab_btn,
	]
	_sop_info_cards = [
		$MainMargin/RootVBox/SopStage/SopCardPanel/SopMargin/SopVBox/SopCardsRow/InfoCard1,
		$MainMargin/RootVBox/SopStage/SopCardPanel/SopMargin/SopVBox/SopCardsRow/InfoCard2,
		$MainMargin/RootVBox/SopStage/SopCardPanel/SopMargin/SopVBox/SopCardsRow/InfoCard3,
	]
	_bank_buttons = [
		$MainMargin/RootVBox/GameStage/MissionBPanel/MissionBMargin/MissionBVBox/ColumnsRow/BankPanel/BankMargin/BankVBox/BankList/BankBtn1,
		$MainMargin/RootVBox/GameStage/MissionBPanel/MissionBMargin/MissionBVBox/ColumnsRow/BankPanel/BankMargin/BankVBox/BankList/BankBtn2,
		$MainMargin/RootVBox/GameStage/MissionBPanel/MissionBMargin/MissionBVBox/ColumnsRow/BankPanel/BankMargin/BankVBox/BankList/BankBtn3,
		$MainMargin/RootVBox/GameStage/MissionBPanel/MissionBMargin/MissionBVBox/ColumnsRow/BankPanel/BankMargin/BankVBox/BankList/BankBtn4,
		$MainMargin/RootVBox/GameStage/MissionBPanel/MissionBMargin/MissionBVBox/ColumnsRow/BankPanel/BankMargin/BankVBox/BankList/BankBtn5,
	]
	_slot_buttons = [
		$MainMargin/RootVBox/GameStage/MissionBPanel/MissionBMargin/MissionBVBox/ColumnsRow/SequencePanel/SeqMargin/SeqVBox/SlotList/SeqSlotBtn1,
		$MainMargin/RootVBox/GameStage/MissionBPanel/MissionBMargin/MissionBVBox/ColumnsRow/SequencePanel/SeqMargin/SeqVBox/SlotList/SeqSlotBtn2,
		$MainMargin/RootVBox/GameStage/MissionBPanel/MissionBMargin/MissionBVBox/ColumnsRow/SequencePanel/SeqMargin/SeqVBox/SlotList/SeqSlotBtn3,
		$MainMargin/RootVBox/GameStage/MissionBPanel/MissionBMargin/MissionBVBox/ColumnsRow/SequencePanel/SeqMargin/SeqVBox/SlotList/SeqSlotBtn4,
		$MainMargin/RootVBox/GameStage/MissionBPanel/MissionBMargin/MissionBVBox/ColumnsRow/SequencePanel/SeqMargin/SeqVBox/SlotList/SeqSlotBtn5,
	]


func _apply_styles() -> void:
	top_bar.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_SURFACE, COLOR_BORDER_DEFAULT, 14, 1))
	sop_card_panel.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_SURFACE, COLOR_BORDER_DEFAULT, 16, 1))
	mission_a_panel.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_SURFACE, COLOR_BORDER_DEFAULT, 16, 1))
	mission_b_panel.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_SURFACE, COLOR_BORDER_DEFAULT, 16, 1))

	controls_panel.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_CARD_DARK, COLOR_BORDER_DEFAULT, 12, 1))
	mission_a_log_panel.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_CARD_DARK, COLOR_BORDER_DEFAULT, 12, 1))
	bank_panel.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_CARD_DARK, COLOR_BORDER_DEFAULT, 12, 1))
	sequence_panel.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_CARD_DARK, COLOR_BORDER_DEFAULT, 12, 1))

	var badge_style := _make_panel_style(Color("#0F2942"), COLOR_ACCENT_BLUE, 999, 1)
	badge_style.content_margin_left = 12
	badge_style.content_margin_right = 12
	badge_style.content_margin_top = 4
	badge_style.content_margin_bottom = 4
	stage_badge_panel.add_theme_stylebox_override("panel", badge_style)
	stage_badge_label.add_theme_color_override("font_color", COLOR_ACCENT_BLUE)

	_style_secondary_button(back_button, COLOR_ACCENT_BLUE)
	_style_secondary_button(sop_prev_button, COLOR_ACCENT_BLUE)
	_style_secondary_button(sop_next_button, COLOR_ACCENT_BLUE)
	_style_primary_button(start_ticket_button, COLOR_ACCENT_BLUE)

	_style_secondary_button(mission_a_undo_btn, COLOR_ACCENT_BLUE)
	_style_secondary_button(mission_a_reset_btn, COLOR_ACCENT_AMBER)
	_style_primary_button(mission_a_next_btn, COLOR_ACCENT_GREEN)
	_style_secondary_button(mission_b_undo_btn, COLOR_ACCENT_BLUE)
	_style_secondary_button(mission_b_reset_btn, COLOR_ACCENT_AMBER)
	_style_primary_button(mission_b_check_btn, COLOR_ACCENT_GREEN)
	_style_primary_button(mission_b_back_btn, COLOR_ACCENT_GREEN)

	for move_btn in [btn_a_to_b, btn_a_to_c, btn_b_to_a, btn_b_to_c, btn_c_to_a, btn_c_to_b]:
		_style_secondary_button(move_btn, COLOR_ACCENT_BLUE)


func _connect_signals() -> void:
	back_button.pressed.connect(_on_back_to_menu)
	mission_b_back_btn.pressed.connect(_switch_to_mission.bind(2))

	sop_prev_button.pressed.connect(_on_sop_prev)
	sop_next_button.pressed.connect(_on_sop_next)
	start_ticket_button.pressed.connect(_on_start_ticket)

	for i in range(_mission_tab_buttons.size()):
		_mission_tab_buttons[i].pressed.connect(_switch_to_mission.bind(i))

	btn_a_to_b.pressed.connect(_move_pc.bind("A", "B"))
	btn_a_to_c.pressed.connect(_move_pc.bind("A", "C"))
	btn_b_to_a.pressed.connect(_move_pc.bind("B", "A"))
	btn_b_to_c.pressed.connect(_move_pc.bind("B", "C"))
	btn_c_to_a.pressed.connect(_move_pc.bind("C", "A"))
	btn_c_to_b.pressed.connect(_move_pc.bind("C", "B"))
	mission_a_undo_btn.pressed.connect(_undo_mission_a)
	mission_a_reset_btn.pressed.connect(_reset_mission_a)
	mission_a_next_btn.pressed.connect(_submit_mission_1)

	for i in range(_bank_buttons.size()):
		_bank_buttons[i].pressed.connect(_on_bank_step_pressed.bind(i))
	for i in range(_slot_buttons.size()):
		_slot_buttons[i].pressed.connect(_on_seq_slot_pressed.bind(i))

	mission_b_undo_btn.pressed.connect(_undo_mission_b)
	mission_b_reset_btn.pressed.connect(_reset_mission_b)
	mission_b_check_btn.pressed.connect(_check_mission_b)


# ==============================================================================
# TAHAP 1: LAYAR SOP SINGKAT
# ==============================================================================
func _show_sop_stage() -> void:
	sop_stage.visible = true
	game_stage.visible = false
	_eval_panel.visible = false
	stage_badge_label.text = "TAHAP 1 / 2  •  MATERI SINGKAT"


func _render_sop_page() -> void:
	var page: Dictionary = SOP_PAGES[_sop_page_index]
	sop_page_tag.text = page["tag"]
	sop_title.text = page["title"]
	sop_summary.text = page["summary"]
	sop_page_indicator.text = "Halaman %d dari %d" % [_sop_page_index + 1, SOP_PAGES.size()]

	sop_prev_button.disabled = (_sop_page_index == 0)
	sop_next_button.disabled = (_sop_page_index >= SOP_PAGES.size() - 1)

	var cards: Array = page["cards"]
	for i in range(_sop_info_cards.size()):
		var card := _sop_info_cards[i]
		var info: Dictionary = cards[i]
		var accent: Color = info["accent"]
		card.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_CARD, accent, 14, 2))
		var heading_lbl: Label = card.get_node("CardMargin/CardVBox/Heading")
		var body_lbl: Label = card.get_node("CardMargin/CardVBox/Body")
		heading_lbl.text = info["heading"]
		heading_lbl.add_theme_color_override("font_color", accent)
		body_lbl.text = info["body"]
		body_lbl.add_theme_color_override("font_color", COLOR_TEXT_SECONDARY)


func _on_sop_prev() -> void:
	if _sop_page_index > 0:
		_sop_page_index -= 1
		_render_sop_page()


func _on_sop_next() -> void:
	if _sop_page_index < SOP_PAGES.size() - 1:
		_sop_page_index += 1
		_render_sop_page()


func _on_start_ticket() -> void:
	sop_stage.visible = false
	game_stage.visible = true
	_eval_panel.visible = false
	stage_badge_label.text = "TAHAP 2 / 2  •  LATIHAN SEQUENTIAL"
	_switch_to_mission(0)


# ==============================================================================
# TAHAP 2: NAVIGASI MISI 1 - 5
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


func _update_mission_tabs() -> void:
	var completed := 0
	for i in range(_mission_tab_buttons.size()):
		var btn := _mission_tab_buttons[i]
		var unlocked := (i == 0) or _mission_done[i - 1]
		var active := (i == _active_mission_idx)
		_style_tab_button(btn, active, COLOR_ACCENT_BLUE)
		btn.disabled = not unlocked
		btn.text = MISSION_TITLES[i] if unlocked else ("[Terkunci] Misi %d" % (i + 1))
		btn.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND if unlocked else Control.CURSOR_FORBIDDEN
		if _mission_done[i]:
			completed += 1

	mission_progress_label.text = "Progres: %d / %d Misi" % [completed, _mission_done.size()]


# ==============================================================================
# MISI A: LOGIKA SWAP 3 VARIABEL (SLOT A, B, C)
# ==============================================================================
func _reset_mission_a() -> void:
	_slots = {
		"A": "PC Spek Tinggi",
		"B": "PC Spek Rendah",
		"C": "",
	}
	_move_logs.clear()
	_m1_history.clear()
	_m1_overwritten = false
	_mission_a_locked = _mission_done[0]
	mission_a_next_btn.visible = true
	mission_a_next_btn.text = "Lanjut ke Misi 2 ->" if _mission_done[0] else "Simpan & Lanjut Misi 2 ->"
	_set_mission_a_feedback(
		"Tugasmu: Buat Slot A berisi PC Spek Rendah dan Slot B berisi PC Spek Tinggi. Pakai Slot C (Meja Cadangan) lalu klik 'Simpan & Lanjut Misi 2 ->'.",
		COLOR_BORDER_DEFAULT,
		COLOR_TEXT_SECONDARY
	)
	_render_mission_a()


func _move_pc(from_slot: String, to_slot: String) -> void:
	if _mission_a_locked or _mission_done[0]:
		return

	var source_pc: String = _slots[from_slot]
	if source_pc == "":
		_set_mission_a_feedback(
			"Slot %s masih kosong! Pilih slot yang ada PC-nya untuk dipindahkan." % from_slot,
			COLOR_ACCENT_AMBER,
			COLOR_ACCENT_AMBER
		)
		return

	_m1_history.append({
		"slots": _slots.duplicate(),
		"logs": _move_logs.duplicate(),
		"overwritten": _m1_overwritten,
	})

	if _slots[to_slot] != "":
		_m1_overwritten = true

	_slots[to_slot] = source_pc
	_slots[from_slot] = ""
	_move_logs.append("%d. Pindah %s (%s) -> %s" % [_move_logs.size() + 1, from_slot, source_pc, to_slot])

	_set_mission_a_feedback(
		"%s dipindahkan dari Slot %s ke Slot %s. Gunakan Undo jika salah klik, atau klik 'Simpan & Lanjut Misi 2 ->' bila selesai." % [source_pc, from_slot, to_slot],
		COLOR_ACCENT_BLUE,
		COLOR_TEXT_PRIMARY
	)
	_render_mission_a()


func _undo_mission_a() -> void:
	if _mission_done[0] or _m1_history.is_empty():
		return
	var prev: Dictionary = _m1_history.pop_back()
	_slots = prev["slots"].duplicate()
	_move_logs.assign(prev["logs"])
	_m1_overwritten = bool(prev["overwritten"])
	_set_mission_a_feedback(
		"Langkah terakhir dibatalkan (Undo).",
		COLOR_BORDER_DEFAULT,
		COLOR_TEXT_SECONDARY
	)
	_render_mission_a()


func _submit_mission_1() -> void:
	if _mission_done[0]:
		_switch_to_mission(1)
		return
	if _move_logs.is_empty():
		_set_mission_a_feedback(
			"Lakukan pemindahan PC terlebih dahulu sebelum lanjut ke Misi 2.",
			COLOR_ACCENT_AMBER,
			COLOR_ACCENT_AMBER
		)
		return

	var ok: bool = (_slots["A"] == "PC Spek Rendah" and _slots["B"] == "PC Spek Tinggi" and _slots["C"] == "" and not _m1_overwritten)
	_mission_scores[0] = 20 if ok else 0
	if ok:
		_mission_notes[0] = "Tepat! Kamu menukar Slot A dan Slot B lewat Meja Cadangan (Slot C) tanpa menimpa data."
	elif _m1_overwritten:
		_mission_notes[0] = "Ada PC yang dipindahkan ke slot yang masih terisi sehingga data tertimpa. Pindahkan dulu ke Slot C yang kosong."
	else:
		_mission_notes[0] = "Posisi akhir PC belum sesuai target (Slot A = PC Spek Rendah, Slot B = PC Spek Tinggi, Slot C = Kosong)."

	_mission_done[0] = true
	_mission_a_locked = true
	_update_mission_tabs()
	_render_mission_a()
	_switch_to_mission(1)


func _render_mission_a() -> void:
	_render_slot_card(slot_a_panel, slot_a_value, _slots["A"], "Target: PC Spek Rendah")
	_render_slot_card(slot_b_panel, slot_b_value, _slots["B"], "Target: PC Spek Tinggi")
	_render_slot_card(slot_c_panel, slot_c_value, _slots["C"], "Meja Cadangan (Kosong)")

	if _move_logs.is_empty():
		mission_a_log_label.text = "Belum ada langkah.\nTips: Pindahkan dulu salah satu PC ke Slot C yang masih kosong."
	else:
		mission_a_log_label.text = "\n".join(_move_logs)

	for move_btn in [btn_a_to_b, btn_a_to_c, btn_b_to_a, btn_b_to_c, btn_c_to_a, btn_c_to_b]:
		move_btn.disabled = _mission_a_locked or _mission_done[0]

	mission_a_undo_btn.disabled = _mission_done[0] or _m1_history.is_empty()
	mission_a_reset_btn.disabled = _mission_done[0]
	mission_a_next_btn.text = "Lanjut ke Misi 2 ->" if _mission_done[0] else "Simpan & Lanjut Misi 2 ->"


func _render_slot_card(panel: PanelContainer, value_label: Label, pc_name: String, empty_hint: String) -> void:
	if pc_name == "":
		panel.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_CARD_DARK, COLOR_BORDER_DEFAULT, 12, 2))
		value_label.text = "[ KOSONG ]\n%s" % empty_hint
		value_label.add_theme_color_override("font_color", COLOR_TEXT_MUTED)
	elif pc_name == "PC Spek Tinggi":
		panel.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_CARD, COLOR_ACCENT_BLUE, 12, 2))
		value_label.text = pc_name
		value_label.add_theme_color_override("font_color", COLOR_ACCENT_BLUE)
	else:
		panel.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_CARD, COLOR_ACCENT_AMBER, 12, 2))
		value_label.text = pc_name
		value_label.add_theme_color_override("font_color", COLOR_ACCENT_AMBER)


func _set_mission_a_feedback(text: String, border_color: Color, text_color: Color) -> void:
	mission_a_feedback_panel.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_CARD_DARK, border_color, 10, 1))
	mission_a_feedback_label.text = text
	mission_a_feedback_label.add_theme_color_override("font_color", text_color)


# ==============================================================================
# MISI B: SENSITIVITAS URUTAN (5 BLOK LANGKAH UPLOAD TUGAS)
# ==============================================================================
func _reset_mission_b() -> void:
	_placed_steps = ["", "", "", "", ""]
	_m2_history.clear()
	mission_b_back_btn.visible = false
	_set_mission_b_feedback(
		"Klik langkah di sebelah kiri untuk mengisinya ke urutan 1–5. Gunakan Undo jika salah klik, lalu tekan 'Simpan & Lanjut Misi 3 ->'.",
		COLOR_BORDER_DEFAULT,
		COLOR_TEXT_SECONDARY
	)
	_render_mission_b()


func _on_bank_step_pressed(bank_index: int) -> void:
	if _mission_done[1]:
		return
	var step_text: String = SHUFFLED_STEPS[bank_index]
	if step_text in _placed_steps:
		return

	var empty_idx := _placed_steps.find("")
	if empty_idx == -1:
		return

	_m2_history.append(_placed_steps.duplicate())
	_placed_steps[empty_idx] = step_text
	_render_mission_b()


func _on_seq_slot_pressed(slot_index: int) -> void:
	if _mission_done[1]:
		return
	if _placed_steps[slot_index] == "":
		return
	_m2_history.append(_placed_steps.duplicate())
	_placed_steps[slot_index] = ""
	_render_mission_b()


func _undo_mission_b() -> void:
	if _mission_done[1] or _m2_history.is_empty():
		return
	var prev: Array = _m2_history.pop_back()
	_placed_steps.assign(prev)
	_render_mission_b()


func _check_mission_b() -> void:
	if _mission_done[1]:
		_switch_to_mission(2)
		return
	if "" in _placed_steps:
		_set_mission_b_feedback(
			"Masih ada kotak yang kosong! Isi semua 5 urutan dulu sebelum lanjut.",
			COLOR_ACCENT_AMBER,
			COLOR_ACCENT_AMBER
		)
		return

	var matches := 0
	for i in range(CORRECT_ORDER.size()):
		if _placed_steps[i] == CORRECT_ORDER[i]:
			matches += 1

	_mission_scores[1] = matches * 4
	if matches == CORRECT_ORDER.size():
		_mission_notes[1] = "Tepat! Semua 5 langkah Upload Tugas ke Drive Sekolah tersusun berurutan dengan benar."
	else:
		_mission_notes[1] = "%d dari 5 langkah tepat. Urutan yang benar: %s." % [matches, " -> ".join(CORRECT_ORDER)]

	_mission_done[1] = true
	_update_mission_tabs()
	_render_mission_b()
	_switch_to_mission(2)


func _render_mission_b() -> void:
	for i in range(_bank_buttons.size()):
		var btn := _bank_buttons[i]
		var step_text: String = SHUFFLED_STEPS[i]
		var is_used := step_text in _placed_steps
		btn.text = step_text
		btn.disabled = is_used or _mission_done[1]
		_style_secondary_button(btn, COLOR_ACCENT_BLUE if not is_used else COLOR_BORDER_DEFAULT)

	for i in range(_slot_buttons.size()):
		var sbtn := _slot_buttons[i]
		var placed := _placed_steps[i]
		if placed == "":
			sbtn.text = "%d. [ Kosong — klik langkah di kiri ]" % (i + 1)
			_style_secondary_button(sbtn, COLOR_BORDER_DEFAULT)
		else:
			sbtn.text = "%d. %s" % [i + 1, placed]
			_style_secondary_button(sbtn, COLOR_ACCENT_BLUE)

	mission_b_undo_btn.disabled = _mission_done[1] or _m2_history.is_empty()
	mission_b_reset_btn.disabled = _mission_done[1]
	mission_b_check_btn.text = "Lanjut ke Misi 3 ->" if _mission_done[1] else "Simpan & Lanjut Misi 3 ->"


func _set_mission_b_feedback(text: String, border_color: Color, text_color: Color) -> void:
	mission_b_feedback_panel.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_CARD_DARK, border_color, 10, 1))
	mission_b_feedback_label.text = text
	mission_b_feedback_label.add_theme_color_override("font_color", text_color)


# ==============================================================================
# HELPER BANGUN PANEL MISI 3 - 5
# ==============================================================================
func _create_mission_shell(title_text: String) -> Dictionary:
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

	var title_lbl := Label.new()
	title_lbl.text = title_text
	title_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	title_lbl.add_theme_font_size_override("font_size", 22)
	title_lbl.add_theme_color_override("font_color", COLOR_TEXT_PRIMARY)
	vbox.add_child(title_lbl)

	return {"panel": panel, "vbox": vbox, "title": title_lbl}


func _create_feedback_footer(parent_vbox: VBoxContainer) -> Dictionary:
	var f_panel := PanelContainer.new()
	parent_vbox.add_child(f_panel)

	var f_margin := MarginContainer.new()
	f_margin.add_theme_constant_override("margin_left", 20)
	f_margin.add_theme_constant_override("margin_top", 14)
	f_margin.add_theme_constant_override("margin_right", 20)
	f_margin.add_theme_constant_override("margin_bottom", 14)
	f_panel.add_child(f_margin)

	var f_hbox := HBoxContainer.new()
	f_hbox.add_theme_constant_override("separation", 14)
	f_margin.add_child(f_hbox)

	var f_label := Label.new()
	f_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	f_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	f_label.add_theme_font_size_override("font_size", 17)
	f_hbox.add_child(f_label)

	return {"panel": f_panel, "hbox": f_hbox, "label": f_label}


func _set_box_feedback(panel: PanelContainer, label: Label, text: String, border_color: Color, text_color: Color) -> void:
	panel.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_CARD_DARK, border_color, 10, 1))
	label.text = text
	label.add_theme_color_override("font_color", text_color)


# ==============================================================================
# MISI 3: COCOKKAN SIMBOL FLOWCHART (CETAK KARTU UJIAN)
# ==============================================================================
func _build_mission_3_ui() -> void:
	var shell := _create_mission_shell("Misi 3: Pilih simbol Flowchart yang tepat untuk setiap langkah 'Cetak Kartu Ujian'")
	_m3_panel = shell["panel"]
	var vbox: VBoxContainer = shell["vbox"]

	var list_panel := PanelContainer.new()
	list_panel.size_flags_vertical = Control.SIZE_EXPAND_FILL
	list_panel.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_CARD_DARK, COLOR_BORDER_DEFAULT, 12, 1))
	vbox.add_child(list_panel)

	var list_margin := MarginContainer.new()
	list_margin.add_theme_constant_override("margin_left", 24)
	list_margin.add_theme_constant_override("margin_top", 20)
	list_margin.add_theme_constant_override("margin_right", 24)
	list_margin.add_theme_constant_override("margin_bottom", 20)
	list_panel.add_child(list_margin)

	var rows_vbox := VBoxContainer.new()
	rows_vbox.add_theme_constant_override("separation", 14)
	list_margin.add_child(rows_vbox)

	_m3_choice_groups.clear()
	for i in range(FLOWCHART_ITEMS.size()):
		var row := HBoxContainer.new()
		row.size_flags_vertical = Control.SIZE_EXPAND_FILL
		row.add_theme_constant_override("separation", 14)
		rows_vbox.add_child(row)

		var step_lbl := Label.new()
		step_lbl.text = FLOWCHART_ITEMS[i]["step"]
		step_lbl.custom_minimum_size = Vector2(360, 0)
		step_lbl.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		step_lbl.add_theme_font_size_override("font_size", 18)
		step_lbl.add_theme_color_override("font_color", COLOR_TEXT_PRIMARY)
		row.add_child(step_lbl)

		var btn_group: Array[Button] = []
		for sym_idx in range(FLOWCHART_SYMBOLS.size()):
			var btn := Button.new()
			btn.text = FLOWCHART_SYMBOLS[sym_idx]
			btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			btn.custom_minimum_size = Vector2(0, 54)
			btn.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
			btn.add_theme_font_size_override("font_size", 16)
			btn.pressed.connect(_on_m3_symbol_selected.bind(i, sym_idx))
			row.add_child(btn)
			btn_group.append(btn)
		_m3_choice_groups.append(btn_group)

	var footer := _create_feedback_footer(vbox)
	_m3_feedback_panel = footer["panel"]
	_m3_feedback_label = footer["label"]
	var f_hbox: HBoxContainer = footer["hbox"]

	var reset_btn := Button.new()
	reset_btn.text = "Reset Pilihan"
	reset_btn.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	reset_btn.add_theme_font_size_override("font_size", 17)
	_style_secondary_button(reset_btn, COLOR_ACCENT_AMBER)
	reset_btn.pressed.connect(_reset_mission_3)
	f_hbox.add_child(reset_btn)

	_m3_check_btn = Button.new()
	_m3_check_btn.text = "Simpan & Lanjut Misi 4 ->"
	_m3_check_btn.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	_m3_check_btn.add_theme_font_size_override("font_size", 17)
	_style_primary_button(_m3_check_btn, COLOR_ACCENT_GREEN)
	_m3_check_btn.pressed.connect(_check_mission_3)
	f_hbox.add_child(_m3_check_btn)


func _reset_mission_3() -> void:
	_m3_selected = [-1, -1, -1, -1, -1]
	_set_box_feedback(
		_m3_feedback_panel,
		_m3_feedback_label,
		"Pilih satu simbol Flowchart untuk setiap langkah di atas, lalu tekan 'Simpan & Lanjut Misi 4 ->'.",
		COLOR_BORDER_DEFAULT,
		COLOR_TEXT_SECONDARY
	)
	_render_mission_3()


func _on_m3_symbol_selected(row_idx: int, sym_idx: int) -> void:
	if _mission_done[2]:
		return
	_m3_selected[row_idx] = sym_idx
	_render_mission_3()


func _check_mission_3() -> void:
	if _mission_done[2]:
		_switch_to_mission(3)
		return
	if -1 in _m3_selected:
		_set_box_feedback(
			_m3_feedback_panel,
			_m3_feedback_label,
			"Masih ada langkah yang belum dipilih simbolnya! Lengkapi semua 5 baris dulu.",
			COLOR_ACCENT_AMBER,
			COLOR_ACCENT_AMBER
		)
		return

	var matches := 0
	var wrong_parts: Array[String] = []
	for i in range(FLOWCHART_ITEMS.size()):
		var expected: int = FLOWCHART_ITEMS[i]["answer"]
		if _m3_selected[i] == expected:
			matches += 1
		else:
			wrong_parts.append("Baris %d seharusnya %s" % [i + 1, FLOWCHART_SYMBOLS[expected]])

	_mission_scores[2] = matches * 4
	if wrong_parts.is_empty():
		_mission_notes[2] = "Tepat! Semua 5 simbol Flowchart (Oval, Jajar Genjang, Persegi Panjang) sudah sesuai."
	else:
		_mission_notes[2] = "%d dari 5 simbol tepat. Perbaikan: %s." % [matches, "; ".join(wrong_parts)]

	_mission_done[2] = true
	_update_mission_tabs()
	_render_mission_3()
	_switch_to_mission(3)


func _render_mission_3() -> void:
	for i in range(_m3_choice_groups.size()):
		var group: Array = _m3_choice_groups[i]
		for sym_idx in range(group.size()):
			var btn: Button = group[sym_idx]
			var is_picked := (_m3_selected[i] == sym_idx)
			btn.disabled = _mission_done[2]
			if is_picked:
				_style_tab_button(btn, true, COLOR_ACCENT_BLUE, _mission_done[2])
			else:
				_style_secondary_button(btn, COLOR_ACCENT_BLUE)
	_m3_check_btn.text = "Lanjut ke Misi 4 ->" if _mission_done[2] else "Simpan & Lanjut Misi 4 ->"


# ==============================================================================
# MISI 4: CARI & PERBAIKI LOGICAL ERROR (2 KASUS)
# ==============================================================================
func _build_mission_4_ui() -> void:
	var shell := _create_mission_shell("Misi 4: Deteksi & Perbaiki Urutan yang Salah")
	_m4_panel = shell["panel"]
	_m4_title_label = shell["title"]
	var vbox: VBoxContainer = shell["vbox"]

	var list_panel := PanelContainer.new()
	list_panel.size_flags_vertical = Control.SIZE_EXPAND_FILL
	list_panel.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_CARD_DARK, COLOR_BORDER_DEFAULT, 12, 1))
	vbox.add_child(list_panel)

	var list_margin := MarginContainer.new()
	list_margin.add_theme_constant_override("margin_left", 24)
	list_margin.add_theme_constant_override("margin_top", 20)
	list_margin.add_theme_constant_override("margin_right", 24)
	list_margin.add_theme_constant_override("margin_bottom", 20)
	list_panel.add_child(list_margin)

	var steps_vbox := VBoxContainer.new()
	steps_vbox.add_theme_constant_override("separation", 14)
	list_margin.add_child(steps_vbox)

	_m4_step_buttons.clear()
	for i in range(5):
		var btn := Button.new()
		btn.size_flags_vertical = Control.SIZE_EXPAND_FILL
		btn.custom_minimum_size = Vector2(0, 58)
		btn.alignment = HORIZONTAL_ALIGNMENT_LEFT
		btn.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		btn.add_theme_font_size_override("font_size", 18)
		btn.pressed.connect(_on_m4_step_pressed.bind(i))
		steps_vbox.add_child(btn)
		_m4_step_buttons.append(btn)

	var footer := _create_feedback_footer(vbox)
	_m4_feedback_panel = footer["panel"]
	_m4_feedback_label = footer["label"]
	var f_hbox: HBoxContainer = footer["hbox"]

	_m4_undo_btn = Button.new()
	_m4_undo_btn.text = "Undo"
	_m4_undo_btn.disabled = true
	_m4_undo_btn.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	_m4_undo_btn.add_theme_font_size_override("font_size", 17)
	_style_secondary_button(_m4_undo_btn, COLOR_ACCENT_BLUE)
	_m4_undo_btn.pressed.connect(_undo_mission_4)
	f_hbox.add_child(_m4_undo_btn)

	var reset_btn := Button.new()
	reset_btn.text = "Reset Kasus"
	reset_btn.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	reset_btn.add_theme_font_size_override("font_size", 17)
	_style_secondary_button(reset_btn, COLOR_ACCENT_AMBER)
	reset_btn.pressed.connect(_on_m4_reset_pressed)
	f_hbox.add_child(reset_btn)

	_m4_check_btn = Button.new()
	_m4_check_btn.text = "Simpan & Lanjut Kasus 2 ->"
	_m4_check_btn.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	_m4_check_btn.add_theme_font_size_override("font_size", 17)
	_style_primary_button(_m4_check_btn, COLOR_ACCENT_GREEN)
	_m4_check_btn.pressed.connect(_check_mission_4)
	f_hbox.add_child(_m4_check_btn)


func _reset_mission_4(case_idx: int) -> void:
	_m4_case_idx = case_idx
	_m4_selected_idx = -1
	_m4_history.clear()
	var data: Dictionary = DEBUG_CASES[case_idx]
	_m4_steps.assign(data["buggy"])
	_m4_title_label.text = "Misi 4 — %s" % data["title"]
	_set_box_feedback(
		_m4_feedback_panel,
		_m4_feedback_label,
		"Klik 2 langkah untuk menukar posisinya, gunakan Undo jika perlu, lalu tekan tombol Simpan & Lanjut.",
		COLOR_BORDER_DEFAULT,
		COLOR_TEXT_SECONDARY
	)
	_render_mission_4()


func _on_m4_reset_pressed() -> void:
	if _mission_done[3]:
		return
	_reset_mission_4(_m4_case_idx)


func _undo_mission_4() -> void:
	if _mission_done[3] or _m4_history.is_empty():
		return
	var prev: Array = _m4_history.pop_back()
	_m4_steps.assign(prev)
	_m4_selected_idx = -1
	_render_mission_4()


func _on_m4_step_pressed(idx: int) -> void:
	if _mission_done[3]:
		return
	if _m4_selected_idx == -1:
		_m4_selected_idx = idx
		_set_box_feedback(
			_m4_feedback_panel,
			_m4_feedback_label,
			"Langkah %d dipilih. Sekarang klik langkah lain untuk menukar posisinya." % (idx + 1),
			COLOR_ACCENT_AMBER,
			COLOR_ACCENT_AMBER
		)
	elif _m4_selected_idx == idx:
		_m4_selected_idx = -1
		_set_box_feedback(
			_m4_feedback_panel,
			_m4_feedback_label,
			"Pilihan dibatalkan. Klik 2 langkah untuk menukar posisinya.",
			COLOR_BORDER_DEFAULT,
			COLOR_TEXT_SECONDARY
		)
	else:
		_m4_history.append(_m4_steps.duplicate())
		var tmp := _m4_steps[_m4_selected_idx]
		_m4_steps[_m4_selected_idx] = _m4_steps[idx]
		_m4_steps[idx] = tmp
		_set_box_feedback(
			_m4_feedback_panel,
			_m4_feedback_label,
			"Posisi langkah %d dan %d ditukar. Gunakan Undo jika keliru, atau klik Simpan & Lanjut." % [_m4_selected_idx + 1, idx + 1],
			COLOR_ACCENT_BLUE,
			COLOR_TEXT_PRIMARY
		)
		_m4_selected_idx = -1
	_render_mission_4()


func _check_mission_4() -> void:
	if _mission_done[3]:
		_switch_to_mission(4)
		return
	var expected: Array = DEBUG_CASES[_m4_case_idx]["correct"]
	var is_ok := true
	for i in range(expected.size()):
		if _m4_steps[i] != expected[i]:
			is_ok = false
			break

	_m4_case_scores[_m4_case_idx] = 10 if is_ok else 0
	if _m4_case_idx == 0:
		_m4_case_notes[0] = "Kasus 1 tepat" if is_ok else "Kasus 1 (Pasang Printer): sambungkan kabel dan install driver dulu sebelum tes cetak"
		_reset_mission_4(1)
	else:
		_m4_case_notes[1] = "Kasus 2 tepat" if is_ok else "Kasus 2 (Backup Data): colok flashdisk dulu sebelum menyalin dokumen"
		_mission_scores[3] = _m4_case_scores[0] + _m4_case_scores[1]
		if _mission_scores[3] == 20:
			_mission_notes[3] = "Tepat! Kedua kasus urutan error (Pasang Printer & Backup Data) diperbaiki dengan benar."
		else:
			_mission_notes[3] = "%s; %s." % [_m4_case_notes[0], _m4_case_notes[1]]
		_mission_done[3] = true
		_update_mission_tabs()
		_render_mission_4()
		_switch_to_mission(4)


func _render_mission_4() -> void:
	for i in range(_m4_step_buttons.size()):
		var btn := _m4_step_buttons[i]
		btn.text = "%d.  %s" % [i + 1, _m4_steps[i]]
		btn.disabled = _mission_done[3]
		if i == _m4_selected_idx:
			_style_tab_button(btn, true, COLOR_ACCENT_AMBER)
		else:
			_style_secondary_button(btn, COLOR_ACCENT_BLUE)

	_m4_undo_btn.disabled = _mission_done[3] or _m4_history.is_empty()
	if _mission_done[3]:
		_m4_check_btn.text = "Lanjut ke Misi 5 ->"
	elif _m4_case_idx == 0:
		_m4_check_btn.text = "Simpan & Lanjut Kasus 2 ->"
	else:
		_m4_check_btn.text = "Simpan & Lanjut Misi 5 ->"


# ==============================================================================
# MISI 5: HITUNG ALUR SEQUENTIAL (EKSEKUSI TUNGGAL BARIS 1 - 5)
# ==============================================================================
func _build_mission_5_ui() -> void:
	var shell := _create_mission_shell("Misi 5: Ikuti Alur Perintah dari Atas ke Bawah")
	_m5_panel = shell["panel"]
	_m5_title_label = shell["title"]
	var vbox: VBoxContainer = shell["vbox"]

	var code_panel := PanelContainer.new()
	code_panel.size_flags_vertical = Control.SIZE_EXPAND_FILL
	code_panel.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_CARD_DARK, COLOR_ACCENT_BLUE, 12, 1))
	vbox.add_child(code_panel)

	var code_margin := MarginContainer.new()
	code_margin.add_theme_constant_override("margin_left", 32)
	code_margin.add_theme_constant_override("margin_top", 24)
	code_margin.add_theme_constant_override("margin_right", 32)
	code_margin.add_theme_constant_override("margin_bottom", 24)
	code_panel.add_child(code_margin)

	_m5_code_label = Label.new()
	_m5_code_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_m5_code_label.add_theme_constant_override("line_spacing", 12)
	_m5_code_label.add_theme_font_size_override("font_size", 24)
	_m5_code_label.add_theme_color_override("font_color", COLOR_TEXT_PRIMARY)
	code_margin.add_child(_m5_code_label)

	var options_row := HBoxContainer.new()
	options_row.add_theme_constant_override("separation", 18)
	vbox.add_child(options_row)

	_m5_option_buttons.clear()
	for i in range(4):
		var btn := Button.new()
		btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		btn.custom_minimum_size = Vector2(0, 68)
		btn.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		btn.add_theme_font_size_override("font_size", 22)
		btn.pressed.connect(_on_m5_option_pressed.bind(i))
		options_row.add_child(btn)
		_m5_option_buttons.append(btn)

	var footer := _create_feedback_footer(vbox)
	_m5_feedback_panel = footer["panel"]
	_m5_feedback_label = footer["label"]
	var f_hbox: HBoxContainer = footer["hbox"]

	_m5_next_btn = Button.new()
	_m5_next_btn.text = "Simpan & Lanjut Soal 2 ->"
	_m5_next_btn.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	_m5_next_btn.add_theme_font_size_override("font_size", 17)
	_style_primary_button(_m5_next_btn, COLOR_ACCENT_GREEN)
	_m5_next_btn.pressed.connect(_on_m5_next_pressed)
	f_hbox.add_child(_m5_next_btn)


func _reset_mission_5(case_idx: int) -> void:
	_m5_case_idx = case_idx
	if case_idx == 0 and not _mission_done[4]:
		_m5_picked = ["", ""]
		_m5_case_scores = [0, 0]
		_m5_case_notes = ["", ""]
	var data: Dictionary = TRACE_CASES[case_idx]
	_m5_title_label.text = "Misi 5 — %s" % data["title"]
	_m5_code_label.text = "\n".join(data["lines"])
	_set_box_feedback(
		_m5_feedback_panel,
		_m5_feedback_label,
		"Baca baris 1 sampai 5 dari atas ke bawah, pilih jawabanmu, lalu klik tombol lanjut.",
		COLOR_BORDER_DEFAULT,
		COLOR_TEXT_SECONDARY
	)
	_render_mission_5()


func _on_m5_option_pressed(opt_idx: int) -> void:
	if _mission_done[4]:
		return
	var data: Dictionary = TRACE_CASES[_m5_case_idx]
	_m5_picked[_m5_case_idx] = String(data["options"][opt_idx])
	_render_mission_5()


func _on_m5_next_pressed() -> void:
	if _mission_done[4]:
		_show_evaluation_screen()
		return
	var picked := _m5_picked[_m5_case_idx]
	if picked == "":
		_set_box_feedback(
			_m5_feedback_panel,
			_m5_feedback_label,
			"Pilih salah satu jawaban terlebih dahulu sebelum lanjut.",
			COLOR_ACCENT_AMBER,
			COLOR_ACCENT_AMBER
		)
		return

	var data: Dictionary = TRACE_CASES[_m5_case_idx]
	var answer: String = data["answer"]
	var is_ok := (picked == answer)
	_m5_case_scores[_m5_case_idx] = 10 if is_ok else 0
	if is_ok:
		_m5_case_notes[_m5_case_idx] = "Soal %d tepat (%s)" % [_m5_case_idx + 1, answer]
	else:
		_m5_case_notes[_m5_case_idx] = "Soal %d seharusnya %s (%s)" % [_m5_case_idx + 1, answer, data["explain"]]

	if _m5_case_idx == 0:
		_reset_mission_5(1)
	else:
		_mission_scores[4] = _m5_case_scores[0] + _m5_case_scores[1]
		if _mission_scores[4] == 20:
			_mission_notes[4] = "Tepat! Kedua soal hitungan alur berurutan dijawab benar (%s; %s)." % [_m5_case_notes[0], _m5_case_notes[1]]
		else:
			_mission_notes[4] = "%s; %s." % [_m5_case_notes[0], _m5_case_notes[1]]
		_mission_done[4] = true
		_update_mission_tabs()
		_render_mission_5()
		_show_evaluation_screen()


func _render_mission_5() -> void:
	var options: Array = TRACE_CASES[_m5_case_idx]["options"]
	var picked: String = _m5_picked[_m5_case_idx]
	for i in range(_m5_option_buttons.size()):
		var btn := _m5_option_buttons[i]
		var opt_text: String = options[i]
		btn.text = opt_text
		btn.disabled = _mission_done[4]
		if opt_text == picked:
			_style_tab_button(btn, true, COLOR_ACCENT_BLUE, _mission_done[4])
		else:
			_style_secondary_button(btn, COLOR_ACCENT_BLUE)

	if _mission_done[4]:
		_m5_next_btn.text = "Lihat Hasil Evaluasi"
	elif _m5_case_idx == 0:
		_m5_next_btn.text = "Simpan & Lanjut Soal 2 ->"
	else:
		_m5_next_btn.text = "Selesai & Lihat Nilai"


# ==============================================================================
# LAYAR EVALUASI AKHIR SECTION 1 (NILAI + DESKRIPSI + PEMBAHASAN)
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
	summary_card.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_CARD, COLOR_ACCENT_BLUE, 14, 2))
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
	score_caption.text = "NILAI AKHIR SEQUENTIAL"
	score_caption.add_theme_font_size_override("font_size", 15)
	score_caption.add_theme_color_override("font_color", COLOR_TEXT_MUTED)
	score_box.add_child(score_caption)

	_eval_score_label = Label.new()
	_eval_score_label.text = "0 / 100"
	_eval_score_label.add_theme_font_size_override("font_size", 48)
	_eval_score_label.add_theme_color_override("font_color", COLOR_ACCENT_BLUE)
	score_box.add_child(_eval_score_label)

	_eval_pred_label = Label.new()
	_eval_pred_label.text = "Predikat: -"
	_eval_pred_label.add_theme_font_size_override("font_size", 20)
	_eval_pred_label.add_theme_color_override("font_color", COLOR_ACCENT_GREEN)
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
	retry_btn.text = "Ulangi Tiket #01"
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
	var saved: Dictionary = ProgressManager.record_result("sequential", total)
	var pred: String = String(saved["predicate"])

	game_stage.visible = false
	_eval_panel.visible = true
	stage_badge_label.text = "EVALUASI AKHIR  •  TIKET #01 SEQUENTIAL"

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
		return "Luar biasa! Kamu sudah menguasai seluruh konsep Algoritma Sequential: pertukaran variabel tanpa menimpa data, urutan langkah, simbol Flowchart, perbaikan error, hingga hitungan alur."
	if total >= 70:
		return "Bagus! Pemahamanmu tentang urutan algoritma sudah kuat. Periksa kembali catatan pada %s agar nilaimu makin sempurna." % ", ".join(weak)
	if total >= 55:
		return "Cukup baik! Kamu sudah memahami sebagian dasar Sequential, namun masih perlu latihan lagi pada bagian: %s." % ", ".join(weak)
	return "Kamu masih perlu latihan lagi pada materi Sequential (terutama %s). Coba baca lagi Materi Singkat lalu ulangi Tiket #01." % ", ".join(weak)


func _restart_whole_ticket() -> void:
	_mission_done = [false, false, false, false, false]
	_mission_scores = [0, 0, 0, 0, 0]
	_mission_notes = ["", "", "", "", ""]
	_reset_mission_a()
	_reset_mission_b()
	_reset_mission_3()
	_reset_mission_4(0)
	_reset_mission_5(0)
	_eval_panel.visible = false
	game_stage.visible = true
	stage_badge_label.text = "TAHAP 2 / 2  •  LATIHAN SEQUENTIAL"
	_switch_to_mission(0)


func _on_back_to_menu() -> void:
	get_tree().change_scene_to_file(MAIN_MENU_SCENE)


# ==============================================================================
# HELPER STYLING
# ==============================================================================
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
