extends Node
## Autoload pengelola musik latar klasik (instrumen biola) di seluruh scene game.

const BGM_PATH := "res://audio/classical_violin_bgm.wav"
const BGM_VOLUME_DB := -6.0

var _player: AudioStreamPlayer
var _music_enabled := true


func _ready() -> void:
	_player = AudioStreamPlayer.new()
	_player.volume_db = BGM_VOLUME_DB
	_player.bus = "Master"
	_player.finished.connect(_on_audio_finished)
	add_child(_player)

	var stream := _load_bgm_stream()
	if stream == null:
		push_warning("MusicManager: Gagal memuat file musik '%s'." % BGM_PATH)
		return

	if stream is AudioStreamWAV:
		var wav := stream as AudioStreamWAV
		wav.loop_mode = AudioStreamWAV.LOOP_FORWARD
		wav.loop_begin = 0
		if wav.loop_end <= 0 and wav.mix_rate > 0:
			wav.loop_end = int(wav.get_length() * wav.mix_rate)

	_player.stream = stream
	if _music_enabled:
		_player.play()


func _load_bgm_stream() -> AudioStream:
	if ResourceLoader.exists(BGM_PATH):
		var res := load(BGM_PATH)
		if res is AudioStream:
			return res
	if FileAccess.file_exists(BGM_PATH):
		return AudioStreamWAV.load_from_file(BGM_PATH)
	return null


func _on_audio_finished() -> void:
	if _music_enabled and _player.stream != null and not _player.playing:
		_player.play()


func is_music_enabled() -> bool:
	return _music_enabled


func toggle_music() -> bool:
	_music_enabled = not _music_enabled
	if _music_enabled:
		if _player.stream != null and not _player.playing:
			_player.play()
	else:
		_player.stop()
	return _music_enabled
