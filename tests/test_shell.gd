extends BTTest

func test_shell_loads() -> void:
	var s := BTShell.new()
	ok(s is Control, "the shared screen compiles")
	eq(s.is_busy(), false)
	s.later(func() -> void: pass)
	ok(s.is_busy(), "a waiting pop-up counts as busy")
	s.free()

func test_goals() -> void:
	var v := {"a": 5.0, "b": 2.0}
	var g := BTGoals.new([{"stat": "a", "step": 10, "growth": 2.0}, {"stat": "b", "step": 1, "top": 3}], func(id: String) -> float: return v[id])
	near(g.target(), 10.0, 0.01)
	ok(not g.is_done(), "not yet")
	v.a = 15.0
	ok(g.is_done(), "counts from where the goal began")
	g.next()
	eq(g.def().stat, "b")
	v.b = 3.0
	ok(g.is_done(), "done")
	g.next()
	near(g.target(), 20.0, 0.01, "the next round asks for more")
	g.next()
	eq(g.def().stat, "a", "a goal that cannot be reached any more is skipped")
	var h := BTGoals.new(g.defs, g.read)
	h.from_dict(JSON.parse_string(JSON.stringify(g.to_dict())))
	eq(h.number, g.number)
	h.from_dict({"number": -4})
	eq(h.number, 0)
	ok(not BTGoals.new().is_done(), "no goals is fine")

func test_surprise() -> void:
	var a := BTLively.new()
	a.size = Vector2(700, 600)
	a.gift_art = PlaceholderTexture2D.new()
	ok(not a.touch(Vector2(1, 1)), "nothing to catch yet")
	a.bring_gift()
	a._gift.t = 6.0
	ok(not a.touch(Vector2(-900, 0)), "missed")
	ok(a.touch(a.gift_place()), "caught")
	ok(not a.gift_open(), "gone")
	a.free()
