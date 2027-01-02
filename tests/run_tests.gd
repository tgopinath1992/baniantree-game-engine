extends SceneTree
func _initialize() -> void:
	BTTest.run_suites(self, ["res://tests/test_core.gd", "res://tests/test_shell.gd"])
