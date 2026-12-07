extends SceneTree
## Mode rules (locks, timeouts, flags) and a save slot round-trip.
## Run: godot --headless --path . -s res://Tests/test_modes.gd

func _initialize() -> void:
	# Elysia: honest locks when drained or masked; running out never picks honest.
	var e := ElysiaMode.new()
	e.mask = 50.0
	e.energy = 10.0
	if not e.is_locked({"type": "honest"}):
		return fail("honest should lock at low energy")
	e.energy = 60.0
	e.mask = 90.0
	if not e.is_locked({"type": "honest"}):
		return fail("honest should lock at high mask")
	var honest := {"type": "honest"}
	var neutral := {"type": "neutral"}
	var perform := {"type": "perform"}
	if e.timeout_choice([honest, neutral, perform]) != perform:
		return fail("Elysia timeout should pick perform")
	if e.timeout_choice([honest, neutral]) != neutral:
		return fail("Elysia timeout without perform should pick neutral")

	# Ulyn: open locks while busy; a call that rings out is declined.
	var u := UlynMode.new()
	u.busy = 90.0
	if not u.is_locked({"type": "open"}) or u.is_locked({"type": "helpful"}):
		return fail("Ulyn locks wrong at busy 90")
	if u.timeout_choice([{"type": "open"}, neutral]) != neutral:
		return fail("Ulyn call should decline on timeout")

	# No visible choices: no crash.
	if not StoryMode.new().timeout_choice([]).is_empty():
		return fail("timeout with no choices should return {}")

	# Stories: every timed node has an answer for running out, and flags in real_text count.
	var graph := FlowGraph.new()
	graph.nodes = JSON.parse_string(FileAccess.get_file_as_string("res://Story/Elysia/flow_graph.json"))
	for problem in e.validate(graph):
		return fail(problem)
	graph.nodes = {"a": {"text": "hi", "real_text": "{a cat|SawCat}"}}
	if "SawCat" not in graph.flag_names():
		return fail("flag in real_text not found")

	# Save round-trip, and a save with no scene doesn't load.
	const SLOT := 99
	SaveGame.write(SLOT, {"scene": "res://x.tscn", "node": "n1", "meters": {"mask": 42}}, null)
	var back := SaveGame.read(SLOT)
	DirAccess.remove_absolute(SaveGame.json_path(SLOT))
	if back.get("node") != "n1" or back.get("meters", {}).get("mask") != 42.0:
		return fail("save round-trip lost data: %s" % back)
	SaveGame.load_slot(self, SLOT) # missing file: must just return

	print("PASS")
	quit(0)


func fail(reason: String) -> void:
	print("FAIL: ", reason)
	quit(1)
