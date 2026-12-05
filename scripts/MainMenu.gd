extends Control
## Main Menu controller untuk "IT Support Sekolah: Misi Magang Hari Pertama".
## Mengatur tema UI 'Meja Kerja IT Support Sekolah' (dark-blue/slate),
## interaksi 2 kartu tiket pekerjaan, dan modal Buku Saku SOP.

const COLOR_BG_MAIN := Color("#0B1120")
const COLOR_BG_HEADER := Color("#111827")
const COLOR_BG_CARD := Color("#1E293B")
const COLOR_BG_CARD_HOVER := Color("#253349")
const COLOR_BORDER_DEFAULT := Color("#334155")
const COLOR_BORDER_ACTIVE := Color("#38BDF8")
const COLOR_TEXT_PRIMARY := Color("#F8FAFC")
const COLOR_TEXT_SECONDARY := Color("#CBD5E1")
const COLOR_TEXT_MUTED := Color("#94A3B8")

const TICKETS := [
	{
		"id": "ticket_01",
		"section_id": "sequential",
		"badge": "PRIORITAS: TINGGI  •  SEQUENTIAL",
		"title": "Tiket #01: Tukar PC & Urutkan Langkah (Sequential)",
		"desc": "Susun langkah kerja secara berurutan dari awal sampai akhir. Kalau urutannya terbalik, hasilnya bisa salah!",
		"points": "Daftar Misi (5 Misi Berurutan):\n• Misi 1: Tukar posisi 2 PC tanpa tertimpa\n• Misi 2: Urutkan 5 langkah Upload Tugas\n• Misi 3: Cocokkan simbol Flowchart dasar\n• Misi 4: Cari & perbaiki urutan yang salah\n• Misi 5: Hitung alur perintah baris demi baris",
		"accent": Color("#38BDF8"),
		"scene": "res://scenes/TiketSequential.tscn",
		"button_text": "Kerjakan Tiket #01",
	},
	{
		"id": "ticket_02",
		"section_id": "bubble_sort",
		"badge": "PRIORITAS: SEDANG  •  BUBBLE SORT",
		"title": "Tiket #02: Urutkan Sinyal WiFi (Bubble Sort)",
		"desc": "Urutkan sinyal WiFi dari paling lemah ke paling kuat dengan membandingkan dua bar yang bersebelahan.",
		"points": "Daftar Misi (5 Misi Berurutan):\n• Misi 1: Urut naik bar sinyal WiFi (Kecil -> Besar)\n• Misi 2: Urut turun kartu bandwidth (Besar -> Kecil)\n• Misi 3: Tebak hasil 1 putaran penuh\n• Misi 4: Hitung berapa kali tukar posisi\n• Misi 5: Tentukan kapan proses harus berhenti",
		"accent": Color("#34D399"),
		"scene": "res://scenes/TiketBubbleSort.tscn",
		"button_text": "Kerjakan Tiket #02",
	},
]

@onready var background_rect: ColorRect = $Background
@onready var top_bar: PanelContainer = $MainMargin/RootVBox/TopBar
@onready var title_label: Label = $MainMargin/RootVBox/TopBar/TopBarMargin/TopBarHBox/TitleVBox/GameTitle
@onready var subtitle_label: Label = $MainMargin/RootVBox/TopBar/TopBarMargin/TopBarHBox/TitleVBox/GameSubtitle
@onready var status_pill: PanelContainer = $MainMargin/RootVBox/TopBar/TopBarMargin/TopBarHBox/TitleVBox/StatusRow/StatusPill
@onready var status_pill_label: Label = $MainMargin/RootVBox/TopBar/TopBarMargin/TopBarHBox/TitleVBox/StatusRow/StatusPill/StatusPillLabel
@onready var music_toggle_button: Button = $MainMargin/RootVBox/TopBar/TopBarMargin/TopBarHBox/ActionButtons/MusicToggleButton
@onready var sop_button: Button = $MainMargin/RootVBox/TopBar/TopBarMargin/TopBarHBox/ActionButtons/SopButton
@onready var quit_button: Button = $MainMargin/RootVBox/TopBar/TopBarMargin/TopBarHBox/ActionButtons/QuitButton
@onready var footer_bar: PanelContainer = $MainMargin/RootVBox/FooterBar
@onready var footer_status_label: Label = $MainMargin/RootVBox/FooterBar/FooterMargin/FooterHBox/FooterStatus

@onready var sop_modal_overlay: ColorRect = $SopModalOverlay
@onready var sop_modal_panel: PanelContainer = $SopModalOverlay/CenterContainer/SopModalPanel
@onready var sop_close_button: Button = $SopModalOverlay/CenterContainer/SopModalPanel/ModalMargin/ModalVBox/ModalHeader/CloseSopButton

@onready var info_modal_overlay: ColorRect = $InfoModalOverlay
@onready var info_modal_panel: PanelContainer = $InfoModalOverlay/CenterContainer/InfoModalPanel
@onready var info_modal_title: Label = $InfoModalOverlay/CenterContainer/InfoModalPanel/InfoMargin/InfoVBox/InfoTitle
@onready var info_modal_body: Label = $InfoModalOverlay/CenterContainer/InfoModalPanel/InfoMargin/InfoVBox/InfoBody
@onready var info_close_button: Button = $InfoModalOverlay/CenterContainer/InfoModalPanel/InfoMargin/InfoVBox/CloseInfoButton

var _card_nodes: Array[PanelContainer] = []


func _ready() -> void:
	background_rect.color = COLOR_BG_MAIN
	_collect_card_nodes()
	_apply_base_styles()
	_populate_tickets()
	_connect_signals()
	_sync_music_button()
	sop_modal_overlay.visible = false
	info_modal_overlay.visible = false


func _collect_card_nodes() -> void:
	_card_nodes = [
		$MainMargin/RootVBox/TicketsSection/TicketsRow/TicketCard1,
		$MainMargin/RootVBox/TicketsSection/TicketsRow/TicketCard2,
	]


func _apply_base_styles() -> void:
	top_bar.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_HEADER, COLOR_BORDER_DEFAULT, 14, 1))
	footer_bar.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_HEADER, COLOR_BORDER_DEFAULT, 10, 1))
	status_pill.add_theme_stylebox_override("panel", _make_panel_style(Color("#0F2942"), Color("#0284C7"), 999, 1))
	status_pill_label.add_theme_color_override("font_color", Color("#7DD3FC"))

	title_label.add_theme_color_override("font_color", COLOR_TEXT_PRIMARY)
	subtitle_label.add_theme_color_override("font_color", COLOR_TEXT_SECONDARY)
	footer_status_label.add_theme_color_override("font_color", COLOR_TEXT_MUTED)

	_style_secondary_button(music_toggle_button, Color("#34D399"))
	_style_secondary_button(sop_button, Color("#38BDF8"))
	_style_secondary_button(quit_button, Color("#F87171"))
	_style_secondary_button(sop_close_button, Color("#38BDF8"))
	_style_secondary_button(info_close_button, Color("#38BDF8"))

	sop_modal_panel.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_HEADER, COLOR_BORDER_ACTIVE, 16, 2))
	info_modal_panel.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_HEADER, COLOR_BORDER_ACTIVE, 16, 2))

	for summary_card in [
		$MainMargin/RootVBox/SummaryRow/SummaryCard1,
		$MainMargin/RootVBox/SummaryRow/SummaryCard2,
		$MainMargin/RootVBox/SummaryRow/SummaryCard3,
	]:
		summary_card.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_CARD, COLOR_BORDER_DEFAULT, 12, 1))


func _populate_tickets() -> void:
	for i in range(mini(_card_nodes.size(), TICKETS.size())):
		var card: PanelContainer = _card_nodes[i]
		var data: Dictionary = TICKETS[i]
		var accent: Color = data["accent"]

		card.add_theme_stylebox_override("panel", _make_panel_style(COLOR_BG_CARD, COLOR_BORDER_DEFAULT, 14, 2))

		var badge_panel: PanelContainer = card.get_node("CardMargin/CardVBox/BadgePanel")
		var badge_label: Label = card.get_node("CardMargin/CardVBox/BadgePanel/BadgeLabel")
		var card_title: Label = card.get_node("CardMargin/CardVBox/CardTitle")
		var card_desc: Label = card.get_node("CardMargin/CardVBox/CardDesc")
		var points_panel: PanelContainer = card.get_node("CardMargin/CardVBox/PointsPanel")
		var points_label: Label = card.get_node("CardMargin/CardVBox/PointsPanel/PointsLabel")
		var card_vbox: VBoxContainer = card.get_node("CardMargin/CardVBox")
		var start_button: Button = card_vbox.get_node("StartButton")

		var badge_bg := Color(accent.r, accent.g, accent.b, 0.14)
		var badge_style := _make_panel_style(badge_bg, accent, 8, 1)
		badge_style.set_content_margin_all(6)
		badge_style.content_margin_left = 10
		badge_style.content_margin_right = 10
		badge_panel.add_theme_stylebox_override("panel", badge_style)
		badge_label.text = data["badge"]
		badge_label.add_theme_color_override("font_color", accent)

		card_title.text = data["title"]
		card_title.add_theme_color_override("font_color", COLOR_TEXT_PRIMARY)

		card_desc.text = data["desc"]
		card_desc.add_theme_color_override("font_color", COLOR_TEXT_SECONDARY)

		var points_style := _make_panel_style(Color("#0F172A"), Color("#1E293B"), 10, 1)
		points_style.set_content_margin_all(20)
		points_style.content_margin_left = 22
		points_style.content_margin_right = 22
		points_panel.add_theme_stylebox_override("panel", points_style)
		points_label.text = data["points"]
		points_label.add_theme_color_override("font_color", COLOR_TEXT_SECONDARY)

		var score_lbl := Label.new()
		var res: Dictionary = ProgressManager.get_result(data["section_id"])
		if bool(res.get("completed", false)):
			score_lbl.text = "Nilai Terakhir: %d/100 (%s)  •  Terbaik: %d/100" % [
				int(res.get("last_score", 0)),
				String(res.get("predicate", "")),
				int(res.get("best_score", 0)),
			]
			score_lbl.add_theme_color_override("font_color", accent)
		else:
			score_lbl.text = "Nilai: Belum dikerjakan"
			score_lbl.add_theme_color_override("font_color", COLOR_TEXT_MUTED)
		score_lbl.add_theme_font_size_override("font_size", 15)
		card_vbox.add_child(score_lbl)
		card_vbox.move_child(score_lbl, start_button.get_index())

		start_button.text = data["button_text"]
		_style_primary_button(start_button, accent)

		card.mouse_entered.connect(_on_card_hover.bind(card, accent, true))
		card.mouse_exited.connect(_on_card_hover.bind(card, accent, false))
		start_button.pressed.connect(_on_ticket_selected.bind(data))


func _connect_signals() -> void:
	music_toggle_button.pressed.connect(_on_music_toggle_pressed)
	sop_button.pressed.connect(_on_sop_pressed)
	sop_close_button.pressed.connect(_on_sop_closed)
	info_close_button.pressed.connect(_on_info_closed)
	quit_button.pressed.connect(_on_quit_pressed)


func _on_card_hover(card: PanelContainer, accent: Color, hovered: bool) -> void:
	var bg := COLOR_BG_CARD_HOVER if hovered else COLOR_BG_CARD
	var border := accent if hovered else COLOR_BORDER_DEFAULT
	card.add_theme_stylebox_override("panel", _make_panel_style(bg, border, 14, 2))


func _on_ticket_selected(data: Dictionary) -> void:
	var scene_path: String = data["scene"]
	footer_status_label.text = "Memuat %s..." % data["title"]

	if ResourceLoader.exists(scene_path):
		var err := get_tree().change_scene_to_file(scene_path)
		if err != OK:
			_show_info_modal(
				"Gagal Membuka Tiket",
				"Scene '%s' ditemukan tetapi gagal dimuat (kode error: %d)." % [scene_path, err]
			)
	else:
		_show_info_modal(
			data["title"],
			"Briefing Tiket siap!\n\nScene gameplay (%s) belum dibuat di proyek ini. Setelah scene tiket tersebut tersedia, tombol ini akan langsung membuka level terkait." % scene_path
		)


func _on_music_toggle_pressed() -> void:
	MusicManager.toggle_music()
	_sync_music_button()


func _sync_music_button() -> void:
	var enabled := MusicManager.is_music_enabled()
	music_toggle_button.text = "Musik: ON" if enabled else "Musik: OFF"


func _on_sop_pressed() -> void:
	sop_modal_overlay.visible = true
	footer_status_label.text = "Membuka Buku Saku SOP Materi IT Support Sekolah."


func _on_sop_closed() -> void:
	sop_modal_overlay.visible = false
	footer_status_label.text = "Siap bertugas! Pilih salah satu tiket pekerjaan di meja kerja."


func _show_info_modal(title_text: String, body_text: String) -> void:
	info_modal_title.text = title_text
	info_modal_body.text = body_text
	info_modal_overlay.visible = true


func _on_info_closed() -> void:
	info_modal_overlay.visible = false
	footer_status_label.text = "Siap bertugas! Pilih salah satu tiket pekerjaan di meja kerja."


func _on_quit_pressed() -> void:
	get_tree().quit()


func _make_panel_style(bg_color: Color, border_color: Color, radius: int, border_width: int) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = bg_color
	style.border_color = border_color
	style.set_border_width_all(border_width)
	style.set_corner_radius_all(radius)
	return style


func _style_primary_button(button: Button, accent: Color) -> void:
	var normal := _make_panel_style(accent, accent, 10, 0)
	normal.content_margin_top = 14
	normal.content_margin_bottom = 14
	normal.content_margin_left = 20
	normal.content_margin_right = 20

	var hover := _make_panel_style(accent.lightened(0.14), accent.lightened(0.2), 10, 0)
	hover.content_margin_top = 14
	hover.content_margin_bottom = 14
	hover.content_margin_left = 20
	hover.content_margin_right = 20

	var pressed := _make_panel_style(accent.darkened(0.15), accent, 10, 0)
	pressed.content_margin_top = 14
	pressed.content_margin_bottom = 14
	pressed.content_margin_left = 20
	pressed.content_margin_right = 20

	button.add_theme_stylebox_override("normal", normal)
	button.add_theme_stylebox_override("hover", hover)
	button.add_theme_stylebox_override("pressed", pressed)
	button.add_theme_stylebox_override("focus", hover)
	button.add_theme_color_override("font_color", Color("#0B1120"))
	button.add_theme_color_override("font_hover_color", Color("#0B1120"))
	button.add_theme_color_override("font_pressed_color", Color("#0B1120"))


func _style_secondary_button(button: Button, accent: Color) -> void:
	var normal := _make_panel_style(Color("#1E293B"), Color("#334155"), 10, 1)
	normal.content_margin_top = 12
	normal.content_margin_bottom = 12
	normal.content_margin_left = 20
	normal.content_margin_right = 20

	var hover := _make_panel_style(Color("#253349"), accent, 10, 1)
	hover.content_margin_top = 12
	hover.content_margin_bottom = 12
	hover.content_margin_left = 20
	hover.content_margin_right = 20

	button.add_theme_stylebox_override("normal", normal)
	button.add_theme_stylebox_override("hover", hover)
	button.add_theme_stylebox_override("pressed", hover)
	button.add_theme_stylebox_override("focus", hover)
	button.add_theme_color_override("font_color", COLOR_TEXT_PRIMARY)
	button.add_theme_color_override("font_hover_color", accent)
