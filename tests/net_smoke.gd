extends Node
## Client smoke test. Needs a headless server already running on localhost.


func _ready() -> void:
	_check(Network.build_url("127.0.0.1") == "ws://127.0.0.1:8080", "local url")
	_check(Network.build_url("game.example.com") == "wss://game.example.com", "remote url")
	Network.player_connected.connect(_on_player_connected)
	get_tree().create_timer(10.0).timeout.connect(_check.bind(false, "timeout"))
	var error = Network.join_game("", "red")
	_check(error == null, "join")


func _on_player_connected(id: int, info: Dictionary) -> void:
	if id != multiplayer.get_unique_id():
		return
	_check(info["nick"] == "Player_%d" % id, "fallback nick")
	await get_tree().create_timer(2.0).timeout
	_check(multiplayer.get_peers().has(1), "server still connected")
	print("PASS net_smoke")
	get_tree().quit(0)


func _check(ok: bool, what: String) -> void:
	if not ok:
		printerr("FAIL " + what)
		get_tree().quit(1)
