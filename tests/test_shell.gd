extends BTTest

func test_shell_loads() -> void:
	var s := BTShell.new()
	ok(s is Control, "the shared screen compiles")
	eq(s.is_busy(), false)
	s.later(func() -> void: pass)
	ok(s.is_busy(), "a waiting pop-up counts as busy")
	s.free()
