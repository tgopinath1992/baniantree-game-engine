extends BTTest

func test_numbers() -> void:
	eq(BTNumber.short(0), "0")
	eq(BTNumber.short(2.5), "2.5")
	eq(BTNumber.short(999), "999")
	eq(BTNumber.short(1250), "1.25K")
	eq(BTNumber.short(999999), "1M")
	eq(BTNumber.short(1e15), "1aa")
	eq(BTNumber.short(1e18), "1ab")
	eq(BTNumber.short(NAN), "0")
	eq(BTNumber.duration(3725), "1h 2m")

func test_economy() -> void:
	eq(BTEconomy.cost(10, 1.5, 2), 23.0)
	eq(BTEconomy.affordable(10, 1.0, 0, 35), 3)
	eq(BTEconomy.affordable(10, 1.0, 0, 9), 0)
	eq(BTEconomy.milestone_multiplier(25), 4.0)
	eq(BTEconomy.next_milestone(25), 50)

func test_wallet_is_atomic() -> void:
	var w := BTWallet.new()
	w.add("coins", 10)
	w.add("coins", -5)
	w.add("coins", NAN)
	eq(w.get_amount("coins"), 10.0)
	ok(not w.spend({"coins": 5, "gems": 1}), "must not part-spend")
	eq(w.get_amount("coins"), 10.0)
	ok(not w.spend({"coins": -5}), "negative costs are refused")
	ok(w.spend({"coins": 10}), "exact spend")
	w.from_dict({"coins": -3, "gems": 2})
	eq(w.get_amount("coins"), 0.0)

func test_levels() -> void:
	var w := BTWallet.new()
	var l := BTLevels.new([{"id": "a", "base_cost": 10, "growth": 2.0, "max_level": 2}])
	w.add("coins", 30)
	ok(l.buy("a", w), "first")
	ok(l.buy("a", w), "second")
	ok(l.is_maxed("a"), "maxed")
	w.add("coins", 1000)
	ok(not l.buy("a", w), "cannot pass max")
	ok(not l.buy("missing", w), "unknown id")
	l.from_dict({"a": 99, "gone": 3})
	eq(l.level("a"), 2)
	ok(not l.levels.has("gone"), "removed items are dropped")

func test_crafting() -> void:
	var inv := BTInventory.new()
	inv.stack_limit = 5
	eq(inv.add("ore", 9), 5)
	var c := BTCrafting.new([{"id": "bit", "items": {"ore": 4}}])
	ok(c.craft("bit", inv), "craft")
	eq(inv.count("ore"), 1)
	ok(not c.craft("bit", inv), "only once")

func test_goals() -> void:
	var s := BTStats.new()
	var a := BTAchievements.new([{"id": "x", "stat": "taps", "goal": 3}])
	var m := BTMissions.new([{"id": "m1", "stat": "taps", "goal": 2}, {"id": "m2", "stat": "taps", "goal": 2, "relative": true}])
	s.add("taps", 3)
	eq(a.check(s), ["x"])
	eq(a.check(s), [])
	eq(m.claim(s).get("id"), "m1")
	ok(not m.is_ready(s), "relative mission starts from now")
	s.add("taps", 2)
	eq(m.claim(s).get("id"), "m2")
	ok(m.claim(s).is_empty(), "none left")

func test_offline() -> void:
	eq(BTOffline.elapsed(100, 160, 3600), 60.0)
	eq(BTOffline.elapsed(200, 100, 3600), 0.0, "clock moved back")
	eq(BTOffline.elapsed(1, 1e9, 3600), 3600.0)
	eq(BTOffline.elapsed(0, 1e9, 3600), 0.0, "no earlier save")

func test_save_recovers() -> void:
	var s := BTSave.new("user://bt_test.json", 1)
	s.erase()
	eq(s.read(), {})
	ok(s.write({"n": 1.0}), "write 1")
	ok(s.write({"n": 2.0}), "write 2")
	eq(s.read().get("n"), 2.0)
	var f := FileAccess.open(s.path, FileAccess.WRITE)
	f.store_string("{broken")
	f.close()
	eq(s.read().get("n"), 1.0, "falls back to backup")
	var newer := BTSave.new("user://bt_test.json", 2)
	newer.migrations[1] = func(d: Dictionary) -> Dictionary:
		d["n"] = d["n"] * 10
		return d
	eq(newer.read().get("n"), 10.0, "migrates")
	s.erase()

func test_defaults_are_private() -> void:
	var st := BTSettings.new()
	st.persist = false
	var an := BTAnalytics.new(st)
	an.sink = func(_n: String, _d: Dictionary) -> void: pass
	ok(not an.event("x"), "analytics off by default")
	st.set_value("analytics", true)
	ok(an.event("x"), "sends after opt in")
	ok(not BTMonetization.new().is_reward_available("any"), "no ads by default")
