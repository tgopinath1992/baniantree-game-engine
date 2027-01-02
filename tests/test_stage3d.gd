extends BTTest

class Taker extends BTStage3D:
	var taps := 0
	var took := false
	func _tap(_at: Vector2) -> void: taps += 1
	func _grab(_at: Vector2) -> bool: return took

func test_fingers() -> void:
	var s := Taker.new()
	s.size = Vector2(600, 600)
	s.press(Vector2(300, 300))
	s.release(Vector2(300, 300))
	eq(s.taps, 1, "a short touch")
	var yaw := s.yaw
	s.press(Vector2(300, 300))
	s.move(Vector2(330, 300))
	s.move(Vector2(430, 300))
	s.release(Vector2(430, 300))
	eq(s.taps, 1, "dragging is not a touch")
	ok(absf(s.yaw - yaw) > 0.2, "dragging turns the view")
	ok(s.has_turned, "the note goes away")
	yaw = s.yaw
	s.took = true
	s.press(Vector2(300, 300))
	s.move(Vector2(430, 300))
	s.release(Vector2(430, 300))
	eq(s.yaw, yaw, "a taken thing moves, the view stays")
	s.turn(0.0, 99.0)
	eq(s.pitch, s.pitch_max, "never upside down")
	s.cam.free()
	s.view.free()
	s.sun.free()
	s.over.free()
	s._pic.free()
	s._dome.free()
	s.free()
