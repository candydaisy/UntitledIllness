class_name StoryAudio
extends RefCounted
## Sound effects, music and ambience shared by every character's story.
## Add new sounds to SFX / AMB and use their names in a flow graph.
## Changing "background" also picks the place's ambience (PLACE) and its
## music (PLACE_MUSIC); a node's own "amb" key overrides that music.
## Voice lines are files, found by path: see voice_path().

const SFX_VOLUME_DB := -10.0
const VOICE_VOLUME_DB := 0.0
const AMB_VOLUME_DB := -18.0
const PLACE_VOLUME_DB := -8.0
const SILENT_DB     := -80.0
const FADE_TIME     := 0.6

const SFX := {
	"Alarm": preload("res://Assets/audio/sfx/alarm.ogg"),
	"Bednoises": preload("res://Assets/audio/sfx/bednoicecs.ogg"),
	"Shower": preload("res://Assets/audio/sfx/shower.ogg"),
	"Walkingstep": preload("res://Assets/audio/sfx/waliking.ogg"),
	"Softpat": preload("res://Assets/audio/sfx/pat.ogg"),
	"Sigh": preload("res://Assets/audio/sfx/sigh.ogg"),
	"Waterspraying": preload("res://Assets/audio/sfx/plantwatering.ogg"),
	"Pageturning": preload("res://Assets/audio/sfx/pageturn.ogg"),
	"Writing": preload("res://Assets/audio/sfx/writing.ogg"),
	"Notification": preload("res://Assets/audio/sfx/notification.ogg"),
	"Scrolls": preload("res://Assets/audio/sfx/scroll.ogg"),
	"Bodyfallonbed": preload("res://Assets/audio/sfx/jumpingonbed.ogg"),
	"Inhale": preload("res://Assets/audio/sfx/inhale.ogg"),
	"Doorknock": preload("res://Assets/audio/sfx/doorknock.ogg"),
	"Dooropen": preload("res://Assets/audio/sfx/dooropen.ogg"),
	"Doorclose": preload("res://Assets/audio/sfx/doorclose.ogg"),
	"Schoolbell": preload("res://Assets/audio/sfx/schoolbell.ogg"),
	"Phonering": preload("res://Assets/audio/sfx/phonering.ogg"),
	"Chairsqueak": preload("res://Assets/audio/sfx/chairsqueak.ogg"),
	"Chairdrag": preload("res://Assets/audio/sfx/chairdrag.ogg"),
	"Bagdrop": preload("res://Assets/audio/sfx/bagdrop.ogg"),
	"Busarrive": preload("res://Assets/audio/sfx/busarrive.ogg"),
	"Fridgeopen": preload("res://Assets/audio/sfx/fridgeopen.ogg"),
	"Eggsizzle": preload("res://Assets/audio/sfx/eggsizzle.ogg"),
	"Platedown": preload("res://Assets/audio/sfx/platedown.ogg"),
	"Cupdown": preload("res://Assets/audio/sfx/cupdown.ogg"),
	"Windgust": preload("res://Assets/audio/sfx/windgust.ogg"),
}

## Music loops. 103 bpm = calm, 117 = everyday, 136 = upbeat, 4 = the minor one.
const AMB := {
	"Bedroom": preload("res://Assets/audio/amb/1.wav"),
	"Music2": preload("res://Assets/audio/amb/2.wav"),
	"Music3": preload("res://Assets/audio/amb/3.wav"),
	"Music4": preload("res://Assets/audio/amb/4.wav"),
	"Music5": preload("res://Assets/audio/amb/5.wav"),
	"Music6": preload("res://Assets/audio/amb/6.wav"),
	"Music8": preload("res://Assets/audio/amb/8.wav"),
	"Music9": preload("res://Assets/audio/amb/9.wav"),
	"Music10": preload("res://Assets/audio/amb/10.wav"),
	"Music11": preload("res://Assets/audio/amb/11.wav"),
	"Music12": preload("res://Assets/audio/amb/12.wav"),
	"Music14": preload("res://Assets/audio/amb/14.wav"),
	"Music15": preload("res://Assets/audio/amb/15.wav"),
}

## Music started when the background changes to a place. Places not listed
## (bedrooms, bathrooms, BlackScreen) start silent; their nodes tag "amb" themselves.
const PLACE_MUSIC := {
	"Gate": "Music3", "School hallway": "Music3",
	"Class": "Music9", "Library": "Music9", "Council room": "Music9",
	"Guidance room": "Music4",
	"Cafeteria": "Music10",
	"Garden": "Music14", "Art room": "Music14",
	"Sports field": "Music15",
	"Kay's frontyard": "Music11",
	"Museum": "Music5", "Bus": "Music5", "Canal park": "Music5",
	"Road": "Music12", "Pun's room": "Music12",
	"Noodlesstore": "Music12", "Krapaostore": "Music12", "Kaopadstore": "Music12",
	"Kay's kitchen": "Music6", "Elysia's kitchen": "Music6",
	"Ulyn's kitchen": "Music6", "Tan's kitchen": "Music6",
	"Kay's kitchen night": "Music8", "Ulyn's kitchen night": "Music8",
	"Street night": "Music2", "Bus stop": "Music2", "7-Eleven night": "Music2",
	"Elysia's room night": "Music2", "Tan's couch night": "Music2", "Tan's balcony": "Music2",
}

## Background sound of a place, looped under the music (made with ElevenLabs).
const PLACE := {
	"Gate": preload("res://Assets/audio/amb/place/schoolchatter.ogg"),
	"School hallway": preload("res://Assets/audio/amb/place/schoolchatter.ogg"),
	"Class": preload("res://Assets/audio/amb/place/classquiet.ogg"),
	"Council room": preload("res://Assets/audio/amb/place/classquiet.ogg"),
	"Guidance room": preload("res://Assets/audio/amb/place/classquiet.ogg"),
	"Art room": preload("res://Assets/audio/amb/place/classquiet.ogg"),
	"Cafeteria": preload("res://Assets/audio/amb/place/cafeteria.ogg"),
	"Library": preload("res://Assets/audio/amb/place/library.ogg"),
	"Garden": preload("res://Assets/audio/amb/place/garden.ogg"),
	"Kay's frontyard": preload("res://Assets/audio/amb/place/garden.ogg"),
	"Canal park": preload("res://Assets/audio/amb/place/garden.ogg"),
	"Sports field": preload("res://Assets/audio/amb/place/sportsfield.ogg"),
	"Museum": preload("res://Assets/audio/amb/place/museum.ogg"),
	"Kay's kitchen": preload("res://Assets/audio/amb/place/kitchen.ogg"),
	"Kay's kitchen night": preload("res://Assets/audio/amb/place/kitchen.ogg"),
	"Elysia's kitchen": preload("res://Assets/audio/amb/place/kitchen.ogg"),
	"Ulyn's kitchen": preload("res://Assets/audio/amb/place/kitchen.ogg"),
	"Ulyn's kitchen night": preload("res://Assets/audio/amb/place/kitchen.ogg"),
	"Tan's kitchen": preload("res://Assets/audio/amb/place/kitchen.ogg"),
	"Elysia's room night": preload("res://Assets/audio/amb/place/housenight.ogg"),
	"Tan's couch night": preload("res://Assets/audio/amb/place/housenight.ogg"),
	"Tan's balcony": preload("res://Assets/audio/amb/place/housenight.ogg"),
	"Road": preload("res://Assets/audio/amb/place/roadday.ogg"),
	"Street night": preload("res://Assets/audio/amb/place/streetnight.ogg"),
	"Bus stop": preload("res://Assets/audio/amb/place/streetnight.ogg"),
	"7-Eleven night": preload("res://Assets/audio/amb/place/convstore.ogg"),
	"Noodlesstore": preload("res://Assets/audio/amb/place/streetfood.ogg"),
	"Krapaostore": preload("res://Assets/audio/amb/place/streetfood.ogg"),
	"Kaopadstore": preload("res://Assets/audio/amb/place/streetfood.ogg"),
	"Bus": preload("res://Assets/audio/amb/place/bus.ogg"),
}

## Voice lines (made with the TTFUI voice tool):
## Assets/audio/voice/<Route>/<node id>.mp3, plus <node id>_th.mp3 for Thai.
## A node's "voice" key names a file directly: "kay_wake_3" -> voice/kay_wake_3.mp3
const VOICE_DIR := "res://Assets/audio/voice/"

var host : Node # creates the tweens
var sfx_player : AudioStreamPlayer
var amb_player : AudioStreamPlayer
var voice_player : AudioStreamPlayer
var place_player : AudioStreamPlayer

var _fades := {} # AudioStreamPlayer -> Tween


func _init(host_node: Node, sfx: AudioStreamPlayer, amb: AudioStreamPlayer, voice: AudioStreamPlayer) -> void:
	host = host_node
	sfx_player = sfx
	amb_player = amb
	voice_player = voice
	place_player = AudioStreamPlayer.new()
	place_player.bus = &"Ambience"
	host_node.add_child(place_player)


func has_sfx(sfx_name: String) -> bool:
	return sfx_name == "stop" or SFX.has(sfx_name)

func has_amb(amb_name: String) -> bool:
	return amb_name == "stop" or AMB.has(amb_name)

func has_voice(voice_name: String) -> bool:
	return ResourceLoader.exists(VOICE_DIR + voice_name + ".mp3")


## The voice file for a line in a language (it may not exist).
static func voice_path(entry: Dictionary, route: String, node_id: String, locale: String) -> String:
	var base : String = entry["voice"] if entry.has("voice") else route + "/" + node_id
	return VOICE_DIR + base + ("_th" if locale.begins_with("th") else "") + ".mp3"


## Applies a node's "sfx" key: a sound name, or "stop" to fade it out.
func apply_sfx(entry: Dictionary) -> void:
	if not entry.has("sfx"):
		return
	var sfx_name : String = entry["sfx"]
	if sfx_name == "stop":
		_fade_out_and_stop(sfx_player)
		return
	if not SFX.has(sfx_name):
		push_warning("Unknown sfx: " + sfx_name)
		return
	_kill_fade(sfx_player)
	sfx_player.stream    = SFX[sfx_name]
	sfx_player.volume_db = SFX_VOLUME_DB
	sfx_player.play()


## Applies a node's "voice" key. A voice line belongs to its node, so the
## previous one is cut off whenever the dialog moves to another line.
## Most lines have no voice file; those stay silent without a warning.
func apply_voice(entry: Dictionary, route: String, node_id: String) -> void:
	voice_player.stop()
	var path := voice_path(entry, route, node_id, TranslationServer.get_locale())
	if not ResourceLoader.exists(path):
		return
	voice_player.stream    = load(path)
	voice_player.volume_db = VOICE_VOLUME_DB
	voice_player.play()


## Applies a node's "amb" key: crossfades to a new loop, or "stop".
func apply_amb(entry: Dictionary) -> void:
	if not entry.has("amb"):
		return
	var amb_name : String = entry["amb"]
	if amb_name == "stop":
		_fade_out_and_stop(amb_player)
		return
	if not AMB.has(amb_name):
		push_warning("Unknown amb: " + amb_name)
		return
	_crossfade(amb_player, AMB[amb_name], AMB_VOLUME_DB)


## Call when the background changes: crossfades to the place's ambience and
## music, or fades them out for places that have none.
func apply_place(bg_name: String) -> void:
	if PLACE.has(bg_name):
		var stream : AudioStream = PLACE[bg_name]
		stream.set("loop", true) # the .ogg imports don't loop by default
		_crossfade(place_player, stream, PLACE_VOLUME_DB)
	else:
		_fade_out_and_stop(place_player)
	apply_amb({"amb": PLACE_MUSIC.get(bg_name, "stop")})


## Name of the looping sound that's playing, or "" (for saving).
func current_amb() -> String:
	if not amb_player.playing:
		return ""
	var amb_name = AMB.find_key(amb_player.stream)
	return amb_name if amb_name != null else ""


func _crossfade(player: AudioStreamPlayer, stream: AudioStream, volume_db: float) -> void:
	if player.stream == stream and player.playing:
		return
	var t := _new_fade(player)
	if player.playing:
		t.tween_property(player, "volume_db", SILENT_DB, FADE_TIME)
	t.tween_callback(_start_loop.bind(player, stream))
	t.tween_property(player, "volume_db", volume_db, FADE_TIME)

func _start_loop(player: AudioStreamPlayer, stream: AudioStream) -> void:
	player.stream    = stream
	player.volume_db = SILENT_DB
	player.play()

func _fade_out_and_stop(player: AudioStreamPlayer) -> void:
	if not player.playing:
		return
	var t := _new_fade(player)
	t.tween_property(player, "volume_db", SILENT_DB, FADE_TIME)
	t.tween_callback(player.stop)

func _new_fade(player: AudioStreamPlayer) -> Tween:
	_kill_fade(player)
	var t := host.create_tween()
	_fades[player] = t
	return t

## Cancels a running fade so it can't stop a sound that started after it.
func _kill_fade(player: AudioStreamPlayer) -> void:
	var t : Tween = _fades.get(player)
	if t and t.is_valid():
		t.kill()
