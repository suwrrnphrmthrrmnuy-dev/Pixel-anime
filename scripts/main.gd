extends Control

const BG := Color("#111329")
const PANEL := Color("#24234d")
const GOLD := Color("#ffd45e")
const CYAN := Color("#69e7ff")
const WHITE := Color("#f7f4ff")

var team_power := 1240
var coins := 250
var selected_tab := "ทีม"

func _ready() -> void:
	get_viewport().size_changed.connect(queue_redraw)
	build_screen()

func build_screen() -> void:
	for child in get_children():
		child.queue_free()
	var root := VBoxContainer.new()
	root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	root.add_theme_constant_override("separation", 12)
	add_child(root)

	var header := HBoxContainer.new()
	root.add_child(header)
	var title := Label.new()
	title.text = "✦ PIXEL ANIME"
	title.add_theme_font_size_override("font_size",  thirty())
	title.add_theme_color_override("font_color", GOLD)
	header.add_child(title)
	var spacer := Control.new()
	spacer.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	header.add_child(spacer)
	var power := Label.new()
	power.text = "⚡ พลังทีม  %s" % _format_number(team_power)
	power.add_theme_font_size_override("font_size", 24)
	power.add_theme_color_override("font_color", CYAN)
	header.add_child(power)

	var body := HBoxContainer.new()
	body.size_flags_vertical = Control.SIZE_EXPAND_FILL
	root.add_child(body)

	var nav := VBoxContainer.new()
	nav.custom_minimum_size.x = 180
	body.add_child(nav)
	for tab in ["ทีม", "ต่อสู้", "อันดับ", "คลังตัวละคร"]:
		var b := Button.new()
		b.text = tab
		b.custom_minimum_size.y = 68
		b.add_theme_font_size_override("font_size", 22)
		b.pressed.connect(_on_tab.bind(tab))
		nav.add_child(b)

	var content := PanelContainer.new()
	content.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	body.add_child(content)
	var inner := VBoxContainer.new()
	inner.add_theme_constant_override("separation", 16)
	content.add_child(inner)

	var heading := Label.new()
	heading.text = _tab_heading()
	heading.add_theme_font_size_override("font_size", 30)
	heading.add_theme_color_override("font_color", GOLD)
	inner.add_child(heading)

	var description := Label.new()
	description.text = "จัดทีมฮีโร่ 4 คน แล้วพัฒนาพลังเพื่อไต่อันดับผู้เล่น"
	description.add_theme_font_size_override("font_size", 20)
	inner.add_child(description)

	var cards := HBoxContainer.new()
	cards.size_flags_vertical = Control.SIZE_EXPAND_FILL
	inner.add_child(cards)
	_add_hero_card(cards, "อัศวินแสง", "สายป้องกัน", "HP 520", "✧")
	_add_hero_card(cards, "นักดาบเพลิง", "สายโจมตี", "ATK 340", "火")
	_add_hero_card(cards, "จอมเวทคราม", "สายเวท", "MAG 410", "水")
	_add_hero_card(cards, "ผู้พิทักษ์ป่า", "สายสนับสนุน", "SUP 290", "葉")

	var footer := HBoxContainer.new()
	inner.add_child(footer)
	var coins_label := Label.new()
	coins_label.text = "เหรียญ: %s" % _format_number(coins)
	coins_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	footer.add_child(coins_label)
	var action := Button.new()
	action.text = "ฝึกทีม +100 พลัง"
	action.custom_minimum_size = Vector2(240, 58)
	action.pressed.connect(_train_team)
	footer.add_child(action)

func _add_hero_card(parent: HBoxContainer, hero_name: String, role: String, stat: String, symbol: String) -> void:
	var card := PanelContainer.new()
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	card.add_theme_stylebox_override("panel", _panel_style())
	parent.add_child(card)
	var box := VBoxContainer.new()
	box.alignment = BoxContainer.ALIGNMENT_CENTER
	box.add_theme_constant_override("separation", 10)
	card.add_child(box)
	var portrait := Label.new()
	portrait.text = symbol
	portrait.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	portrait.add_theme_font_size_override("font_size", 58)
	portrait.add_theme_color_override("font_color", CYAN)
	box.add_child(portrait)
	var name := Label.new()
	name.text = hero_name
	name.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	name.add_theme_font_size_override("font_size", 21)
	name.add_theme_color_override("font_color", WHITE)
	box.add_child(name)
	var role_label := Label.new()
	role_label.text = role + "\n" + stat
	role_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	role_label.add_theme_font_size_override("font_size", 16)
	box.add_child(role_label)

func _panel_style() -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = PANEL
	style.border_color = GOLD
	style.set_border_width_all(3)
	style.set_corner_radius_all(8)
	style.content_margin_left = 10
	style.content_margin_right = 10
	style.content_margin_top = 10
	style.content_margin_bottom = 10
	return style

func _on_tab(tab: String) -> void:
	selected_tab = tab
	build_screen()

func _tab_heading() -> String:
	match selected_tab:
		"ต่อสู้": return "สนามฝึกต่อสู้"
		"อันดับ": return "อันดับพลังทีม (ตัวอย่าง)"
		"คลังตัวละคร": return "คลังตัวละคร"
		_: return "ทีมของฉัน"

func _train_team() -> void:
	team_power += 100
	coins = max(0, coins - 50)
	build_screen()

func _format_number(value: int) -> String:
	return "%s" % value

func thirty() -> int:
	return 30
