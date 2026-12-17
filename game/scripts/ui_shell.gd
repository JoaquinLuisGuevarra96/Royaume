extends CanvasLayer

var _main: Node
var _ts: Node
var lbl_money: Label
var lbl_pop: Label
var lbl_happy: Label
var lbl_date: Label
var lbl_speed: Label

func _ready() -> void:
	_main = get_parent()
	var top_bar := HBoxContainer.new()
	top_bar.anchor_right = 1.0
	top_bar.offset_bottom = 32
	add_child(top_bar)

	lbl_money = _make_label("Money: 0")
	lbl_pop = _make_label("Pop: 0")
	lbl_happy = _make_label("Happy: 0")
	lbl_date = _make_label("Day 1, 08:00")
	lbl_speed = _make_label("Speed: 1x")
	for l in [lbl_money, lbl_pop, lbl_happy, lbl_date, lbl_speed]:
		top_bar.add_child(l)

func _make_label(text: String) -> Label:
	var l := Label.new()
	l.text = text
	l.custom_minimum_size = Vector2(120, 0)
	return l

func _process(_delta: float) -> void:
	if _main == null:
		_main = get_parent()
		if _main == null:
			return
	if _ts == null or not is_instance_valid(_ts):
		_ts = _main.get_node_or_null("TimeSystem")
	if _ts != null:
		lbl_date.text = "Day %d, %02d:%02d" % [_ts.day, int(_ts.hour), int((_ts.hour - int(_ts.hour)) * 60)]
		lbl_speed.text = "Speed: %dx%s" % [int(_ts.speed), " (paused)" if _ts.paused else ""]
	lbl_money.text = "Money: %d" % _main.money
	lbl_pop.text = "Pop: %d" % _main.population
	lbl_happy.text = "Happy: %d" % int(_main.happiness)
