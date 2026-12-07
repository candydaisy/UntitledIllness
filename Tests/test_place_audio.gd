extends SceneTree
## Every sfx/amb named in the stories exists, every place's music exists, and
## changing the background starts the place's ambience and music.
## Run: godot --headless --path . -s res://Tests/test_place_audio.gd

func _initialize() -> void:
	for place in StoryAudio.PLACE_MUSIC:
		if not StoryAudio.AMB.has(StoryAudio.PLACE_MUSIC[place]):
			return fail("PLACE_MUSIC %s -> unknown music %s" % [place, StoryAudio.PLACE_MUSIC[place]])

	for route in ["Kay", "Elysia", "Ulyn"]:
		var nodes : Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://Story/%s/flow_graph.json" % route))
		for id in nodes:
			var e : Dictionary = nodes[id]
			if e.has("sfx") and e["sfx"] != "stop" and not StoryAudio.SFX.has(e["sfx"]):
				return fail("%s/%s: unknown sfx %s" % [route, id, e["sfx"]])
			if e.has("amb") and e["amb"] != "stop" and not StoryAudio.AMB.has(e["amb"]):
				return fail("%s/%s: unknown amb %s" % [route, id, e["amb"]])

	var host := Node.new()
	root.add_child(host)
	var amb := AudioStreamPlayer.new()
	host.add_child(amb)
	var audio := StoryAudio.new(host, AudioStreamPlayer.new(), amb, AudioStreamPlayer.new())
	audio.apply_place("Cafeteria")
	await create_timer(StoryAudio.FADE_TIME * 2.5).timeout
	if audio.place_player.stream != StoryAudio.PLACE["Cafeteria"] or not audio.place_player.playing:
		return fail("Cafeteria ambience not playing")
	if audio.current_amb() != StoryAudio.PLACE_MUSIC["Cafeteria"]:
		return fail("Cafeteria music not playing, got '%s'" % audio.current_amb())
	audio.apply_place("Bathroom1") # no ambience, no music
	await create_timer(StoryAudio.FADE_TIME * 2.5).timeout
	if audio.place_player.playing or amb.playing:
		return fail("Bathroom1 should be silent")
	print("PASS")
	quit(0)


func fail(reason: String) -> void:
	print("FAIL: ", reason)
	quit(1)
