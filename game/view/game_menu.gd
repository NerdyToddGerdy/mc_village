class_name GameMenu
extends Control
## The main menu (slice-1-spec.md §2, Main menu): Play/Resume, Save game and Load game with
## 5 slots, Controls, and Start over. Overwriting, loading and starting over ask for confirmation
## here on the page. The game pauses while the menu is open.

## Mouse controls and Esc, which can't be rebound; shown alongside the rebindable keys.
const SAVES_NOTE := "Saves are kept on this computer."
const SAVES_NOTE_WEB := "Saves are kept in this browser only. Clearing site data or using a private window erases them."

const MORE_GAMES := "https://nerdygerdy.net/"

const FIXED_ROWS := {
	"Orders": [["Shift-drag", "With Mine: trees only"], ["Alt-drag", "With Mine: boulders only (Option on a Mac)"],
		["Esc", "Cancel the current order"], ["Controller A, X, B", "Left click, right click, Esc"]],
	"Residents": [["Click", "Select a resident, tree, boulder or building"], ["Shift-drag", "Select several residents"],
		["Right-click a tree, boulder or animal", "Its orders in a ring: click, 1–4, or drag and let go. Esc closes"],
		["Tap a tree (touchscreen)", "The same ring: tap an order, or outside to close"],
		["Right-click the ground", "Walk the selected residents there"], ["Shift + right-click", "Queue an order after their current one, skipping the ring"]],
	"Time and camera": [["Drag", "Pan the map (middle-drag too)"], ["Wheel", "Zoom (pinch too)"], ["Controller sticks", "Left stick pans, right stick moves the cursor, triggers zoom"]],
	"Game": [["Esc", "Open the menu"]],
}

var game   ## The Game node.
var hud: Hud
var view := "main"
var first := true          ## Before the first Play, the main button says Play.
var _confirm := {}         ## {text, yes, action, slot}
var _msg := ""
var _msg_err := false
var _slots: Array = []
var _auto = null            ## The autosave's label, or null (issue #295).

var page := WebPage.new()  ## Tests put a stand-in here.
var _full_shown := false   ## What the full screen button last said.
var compact := false        ## On a phone: the page fills the screen and scrolls, and its text wraps.
var _box := VBoxContainer.new()
var _dim := ColorRect.new()
var _panel := PanelContainer.new()
var _scroll := ScrollContainer.new()
var _cap: ImageTexture     ## The grass along the top of the main page's board.
var listening := ""       ## Action waiting for its new key on the Controls page.
var listening_pad := false  ## ... for its new controller button (issue #421).


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_STOP
	_dim.color = Color(Palette.SLATE_DEEP, 0.55)
	_dim.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(_dim)
	var grass := BlockTextures.image(BlockTextures.GRASS).duplicate() as Image
	grass.clear_mipmaps()
	grass.resize(BlockTextures.SIZE * 3, BlockTextures.SIZE * 3, Image.INTERPOLATE_NEAREST)
	_cap = ImageTexture.create_from_image(grass)
	add_child(_panel)
	_panel.draw.connect(_draw_cap)
	_box.add_theme_constant_override("separation", 10)
	_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_box.minimum_size_changed.connect(_layout, CONNECT_DEFERRED)
	_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	_scroll.follow_focus = true  # a controller or keyboard reaching a row below the fold scrolls to it
	_panel.add_child(_scroll)
	_scroll.add_child(_box)
	resized.connect(_layout, CONNECT_DEFERRED)
	visibility_changed.connect(_layout)
	visible = false


## The main page's board is a block of the world: grass on top, a course of earth under it.
func _draw_cap() -> void:
	if view != "main":
		return
	var w := _panel.size.x
	var grass := Palette.GRASS
	_panel.draw_rect(Rect2(0, 12, w, 5), Palette.DIRT)
	_panel.draw_texture_rect(_cap, Rect2(0, 0, w, 12), true, Color(grass.r * 2.0, grass.g * 2.0, grass.b * 2.0))


## Places the board. The main page stands aside so the village shows: on the left, or along the bottom
## of an upright phone. The other pages are centred, and fill a phone's screen. The camera moves too,
## so the founder isn't behind the board, and the HUD is put away where it would only be clutter.
func _layout() -> void:
	if not is_inside_tree():
		return
	var main := view == "main"
	var screen := size
	var upright := screen.y > screen.x
	var style: StyleBoxFlat = hud.box(Palette.SLATE, 0 if main else 8, 20, Palette.SLATE_DEEP)
	if main:
		style.content_margin_top = 30  # under the grass
		style.border_width_bottom = 8
		style.border_color = Palette.DIRT.darkened(0.25)
	_panel.add_theme_stylebox_override("panel", style)
	var margins := style.get_minimum_size()
	var need := _box.get_combined_minimum_size()
	var rect := Rect2()
	var shift := Vector2.ZERO  # where the middle of the world should be, from the screen's middle, as a part of the screen
	if compact and not main:
		rect = Rect2(Vector2.ZERO, screen)
	elif compact and upright:
		rect.size = Vector2(screen.x, floorf(minf(need.y + margins.y, screen.y * 0.76)))
		rect.position.y = screen.y - rect.size.y
		shift.y = -rect.size.y / screen.y / 2.0
	else:
		var gap := 0.0 if compact else 24.0
		var base := minf(400.0 if main else 460.0, screen.x * (0.55 if compact else 1.0))
		rect.size = Vector2(minf(maxf(base, need.x + margins.x), screen.x), minf(need.y + margins.y, screen.y - gap * 2))
		if compact:
			rect.size.y = screen.y
		rect.position = (screen - rect.size) / 2.0
		if main:
			rect.position.x = 0.0 if compact else minf(screen.x * 0.06, rect.position.x)
			shift.x = rect.end.x / screen.x / 2.0
	_panel.position = rect.position.round()
	_panel.size = rect.size.round()
	_panel.queue_redraw()
	game.frame_world(shift if visible and main else Vector2.ZERO)
	hud.set_clear(visible and (main or first or compact), self)
	_dim.color.a = (0.0 if first else 0.2) if main else 0.55


## The browser can leave full screen on its own (Esc, a swipe), so the button follows the page.
func _process(_delta: float) -> void:
	if visible and view == "main" and page.fullscreen_supported() and page.is_fullscreen() != _full_shown:
		_render()


## Lays the page out for a phone's screen or a bigger one.
func fit(phone: bool) -> void:
	var changed := phone != compact
	compact = phone
	_layout.call_deferred()
	if changed and visible:
		_render()


## Makes a page's rows fit a phone: text wraps, buttons are big enough to tap, and a drag that starts on one still scrolls.
func _fit_rows(n: Node) -> void:
	for ch in n.get_children():
		if ch is Button:
			ch.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			ch.custom_minimum_size = Vector2(maxf(ch.custom_minimum_size.x, 90), maxf(ch.custom_minimum_size.y, 44))
			ch.mouse_filter = Control.MOUSE_FILTER_PASS
		elif ch is Label:
			ch.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			ch.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		elif ch is Control:
			ch.mouse_filter = Control.MOUSE_FILTER_PASS
		_fit_rows(ch)


func show_view(v: String) -> void:
	view = v
	listening = ""
	_confirm = {}
	_msg = ""
	_scroll.scroll_vertical = 0
	if v == "save" or v == "load":
		_slots = game.read_slots()
	if v != "keys":  # read once here, not on each draw: it's a whole save
		_auto = game.read_autosave()
	visible = true
	_render()


func back() -> void:
	if listening != "":
		listening = ""
		_render()
	elif not _confirm.is_empty():
		_confirm = {}
		_render()
	elif view != "main":
		show_view("main")
	else:
		game.close_menu()


func _render() -> void:
	for ch in _box.get_children():
		_box.remove_child(ch)  # at once, so the board is never measured holding both pages
		ch.queue_free()
	match view:
		"main": _render_main()
		"keys": _render_keys()
		_: _render_slots()
	if compact:
		_fit_rows(_box)
	await get_tree().process_frame
	_layout()
	for ch in _box.get_children():
		if ch is Button and not ch.disabled and not ch.is_queued_for_deletion():
			ch.grab_focus()
			break
	await get_tree().process_frame
	if not _confirm.is_empty() and view == "main":  # below the rows, so maybe below the fold
		_scroll.ensure_control_visible(_box.get_child(_box.get_child_count() - 2))  # the question, above the note


func _title(text: String, sub: String) -> void:
	var t := hud.label(text, true, Palette.CHALK, 34)
	_box.add_child(t)
	if sub != "":
		_box.add_child(hud.label(sub, false, Palette.CHALK_DIM, Palette.BODY, true))


## The one button that matters: a plank block, with its darker side showing below it.
func _play_button(text: String, on_press: Callable) -> Button:
	var b := hud.button(text, on_press)
	b.custom_minimum_size = Vector2(0, 64)
	b.add_theme_font_override("font", hud.bold_font())
	b.add_theme_font_size_override("font_size", Palette.TITLE + 6)
	var face: Color = Palette.CHALK if Palette.mode == "high contrast" else Palette.PLANK
	for state in ["normal", "hover", "pressed", "hover_pressed"]:
		var s := hud.box(face.lightened(0.15) if state == "hover" else face, 0, 8)
		s.border_color = Palette.LOG
		s.border_width_bottom = 3 if state.ends_with("pressed") else 8
		b.add_theme_stylebox_override(state, s)
	var ring := hud.box(Color(0, 0, 0, 0), 0, 8, Palette.SLATE_DEEP)  # inside the plank, where nothing clips it
	ring.set_border_width_all(3)
	ring.set_expand_margin_all(-4)
	ring.expand_margin_bottom = -11  # clear of the block's side
	b.add_theme_stylebox_override("focus", ring)
	for c in ["font_color", "font_hover_color", "font_pressed_color", "font_hover_pressed_color", "font_focus_color"]:
		b.add_theme_color_override(c, Palette.SLATE_DEEP)
	return b


## Every other row: a quiet slab, with no outline until it's hovered or focused.
func _row_button(text: String, on_press: Callable) -> Button:
	var b := hud.button(text, on_press)
	b.custom_minimum_size = Vector2(0, 44)
	b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	b.add_theme_stylebox_override("normal", hud.box(Color(Palette.SLATE_DEEP, 0.7), 0, 8))
	b.add_theme_stylebox_override("hover", hud.box(Palette.SLATE_DEEP, 0, 8, Palette.CHALK_DIM))
	b.add_theme_stylebox_override("pressed", hud.box(Palette.SLATE_DEEP, 0, 8, Palette.CHALK))
	var ring := hud.box(Color(0, 0, 0, 0), 0, 8, Palette.CHALK)
	ring.set_border_width_all(2)
	b.add_theme_stylebox_override("focus", ring)
	return b


## Rows side by side share the width.
func _pair(buttons: Array) -> void:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 8)
	for b in buttons:
		row.add_child(b)
	_box.add_child(row)


func _render_main() -> void:
	var founded := Goals.current(game.sim) < 0
	var name := hud.label("Block Village", true, Palette.CHALK, 52)
	name.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	name.add_theme_color_override("font_shadow_color", Palette.DIRT)
	name.add_theme_constant_override("shadow_offset_x", 0)
	name.add_theme_constant_override("shadow_offset_y", 4)
	_box.add_child(name)
	var progress := hud.label(("Your village: %s." if founded else "The founding. %s.") % Goals.progress_text(game.sim), false, Palette.CHALK_DIM, Palette.BODY, true)
	progress.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_box.add_child(progress)
	_box.add_child(_play_button("Play" if first else "Resume", func(): game.close_menu()))
	_pair([_row_button("Save game", func(): show_view("save")), _row_button("Load game", func(): show_view("load"))])
	_pair([_row_button("Controls", func(): show_view("keys")),
		_row_button("Start over", func(): _ask("Start a new game? Anything you haven’t saved will be lost.", "Start over", "restart"))])
	var size_row := _row_button("Interface size: %d%%" % roundi(game.ui_scale * 100), func():
		game.set_ui_scale(game.next_ui_scale())
		show_view("main"))
	size_row.tooltip_text = "How big the panels and their text are drawn: 90, 100, 115 or 130%. Click for the next size."
	var settings := [size_row]
	if page.fullscreen_supported():  # beside the size, so the menu gets no taller
		_full_shown = page.is_fullscreen()
		var full := _row_button("Full screen: %s" % ("On" if _full_shown else "Off"), func(): page.set_fullscreen(not page.is_fullscreen()))
		full.tooltip_text = "Fill the whole screen. Click again to leave."
		settings.append(full)
	_pair(settings)
	var colours := _row_button("Colours: %s%s" % [game.colour_mode.capitalize(), "" if game.colour_mode == Palette.mode else "  (next launch)"], func():
		game.set_colour_mode(game.next_colour_mode())
		show_view("main"))
	colours.tooltip_text = "Standard, colour-blind safe (hues a red-green colour-blind player can tell apart) or high contrast. Click for the next; it shows the next time the game starts."
	_box.add_child(colours)
	if OS.has_feature("web"):
		_box.add_child(_row_button("More games at nerdygerdy.net", func(): OS.shell_open(MORE_GAMES)))  # opens a new tab, so the village stays
	else:  # a browser tab can't be quit from inside the game
		_box.add_child(_row_button("Quit", func(): _ask("Quit Block Village? Anything you haven’t saved will be lost.", "Quit", "quit")))
	_add_confirm()
	var auto = _auto
	var note := (SAVES_NOTE_WEB if OS.has_feature("web") else SAVES_NOTE) + " Esc or M opens this menu."
	if auto != null and not auto.has("error"):
		note += " The game saves itself now and then, on its own autosave (last: %s); Load game lists it." % _when(auto.saved_at)
	_box.add_child(hud.label(note, false, Palette.CHALK_DIM, Palette.CAPTION, true))


func _render_keys() -> void:
	var k: KeyBindings = game.keys
	_title("Controls", "Change any key. Esc and the mouse can't be changed.")
	var list := VBoxContainer.new()
	list.add_theme_constant_override("separation", 6)
	var groups: Array = []
	for a in KeyBindings.ACTIONS:
		if not groups.has(a[1]):
			groups.append(a[1])
	for g in groups:
		list.add_child(hud.label(g, true, Palette.CHALK, Palette.BODY))
		var grid := GridContainer.new()
		var pads := not compact  # a phone has no room, or use, for the controller columns
		grid.columns = 5 if pads else 3
		grid.add_theme_constant_override("h_separation", 12)
		for a in KeyBindings.ACTIONS:
			if a[1] != g:
				continue
			var waiting: bool = listening == a[0]
			var key_label := hud.label("Press a key…" if waiting and not listening_pad else k.text(a[0]), true, Palette.YELLOW if waiting or k.keys[a[0]].is_empty() else Palette.CHALK, Palette.BODY)
			key_label.custom_minimum_size = Vector2(110, 0)
			grid.add_child(key_label)
			if pads:
				var pad_label := hud.label("Press a button…" if waiting and listening_pad else k.pad_text(a[0]), true, Palette.YELLOW if waiting and listening_pad else Palette.CHALK_DIM, Palette.BODY)
				pad_label.custom_minimum_size = Vector2(90, 0)
				grid.add_child(pad_label)
			var name := hud.label(a[2], false, Palette.CHALK, Palette.BODY)
			name.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			grid.add_child(name)
			var change := hud.button("Cancel" if waiting and not listening_pad else "Change", func(): _listen(a[0]), "Secondary")
			change.custom_minimum_size = Vector2(80, 30)
			grid.add_child(change)
			if pads:
				var pad_change := hud.button("Cancel" if waiting and listening_pad else "Button", func(): _listen(a[0], true), "Secondary")
				pad_change.custom_minimum_size = Vector2(80, 30)
				grid.add_child(pad_change)
		for row in FIXED_ROWS.get(g, []):
			grid.add_child(hud.label(row[0], true, Palette.CHALK_DIM, Palette.BODY))
			if pads:
				grid.add_child(Control.new())
			grid.add_child(hud.label(row[1], false, Palette.CHALK_DIM, Palette.BODY))
			grid.add_child(Control.new())
			if pads:
				grid.add_child(Control.new())
		list.add_child(grid)
	var scroll := ScrollContainer.new()
	scroll.custom_minimum_size = Vector2(0, mini(460, int(get_viewport_rect().size.y) - 260))
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	scroll.add_child(list)
	list.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	if compact:  # the whole page scrolls instead
		scroll.remove_child(list)
		scroll.free()
		_box.add_child(list)
	else:
		_box.add_child(scroll)
	if listening != "":
		_box.add_child(hud.label(("Press the new button for “%s”. B cancels." if listening_pad else "Press the new key for “%s”. Esc cancels.") % KeyBindings.label_of(listening), false, Palette.YELLOW, Palette.BODY, true))
	_add_confirm()
	if _msg != "":
		_box.add_child(hud.label(_msg, false, Palette.CHALK_DIM, Palette.BODY, true))
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 8)
	row.add_child(_back_button())
	var reset := hud.button("Reset to defaults", _reset_keys, "Secondary")
	reset.add_theme_stylebox_override("normal", hud.box(Color(0, 0, 0, 0), 4, 10, Palette.CHALK_DIM))
	row.add_child(reset)
	_box.add_child(row)


func _listen(action: String, pad := false) -> void:
	listening = "" if listening == action and listening_pad == pad else action
	listening_pad = pad
	_confirm = {}
	_msg = ""
	_render()


## The next key pressed while waiting on the Controls page (Esc is handled as cancel by the game).
func key_pressed(e: InputEventKey) -> void:
	if e.keycode == KEY_ESCAPE:
		listening = ""
		_render()
		return
	if e.keycode in [KEY_SHIFT, KEY_CTRL, KEY_ALT, KEY_META]:
		return
	var k: KeyBindings = game.keys
	var action := listening
	var code := KeyBindings.event_code(e)
	listening = ""
	var other := k.used_by(code, action)
	if other != "":
		_confirm = {"text": "%s is already used for “%s”. Use it for “%s” instead? “%s” will be left without a key." % [KeyBindings.key_text(code), KeyBindings.label_of(other), KeyBindings.label_of(action), KeyBindings.label_of(other)],
			"yes": "Use %s" % KeyBindings.key_text(code), "action": "rebind", "slot": 0, "target": action, "code": code}
		_render()
		return
	_rebind(action, code)


## The next controller button pressed while waiting on the Controls page (B cancels; A and X are the clicks and can't be bound).
func pad_pressed(button: int) -> void:
	var action := listening
	listening = ""
	listening_pad = false
	if button == JOY_BUTTON_B:
		_render()
		return
	if KeyBindings.PAD_FIXED.has(button):
		_msg = "%s is a click and can't be changed." % KeyBindings.pad_button_text(button)
		_render()
		return
	game.keys.pad_assign(action, button)
	game.keys.save_file()
	_msg = "“%s” is now %s." % [KeyBindings.label_of(action), KeyBindings.pad_button_text(button)]
	_render()


func _rebind(action: String, code: int) -> void:
	game.keys.assign(action, code)
	game.keys.save_file()
	_msg = "“%s” is now %s." % [KeyBindings.label_of(action), KeyBindings.key_text(code)]
	_render()


func _reset_keys() -> void:
	game.keys.reset()
	game.keys.save_file()
	listening = ""
	_confirm = {}
	_msg = "Keys are back to their defaults."
	_render()


func _render_slots() -> void:
	var saving := view == "save"
	_title("Save game" if saving else "Load game", "Choose a slot. Saving over a slot replaces it." if saving else "Choose a save to continue from.")
	if not saving and _auto != null:  # the autosave (issue #295): loadable, never saved over by hand
		var arow := HBoxContainer.new()
		arow.add_theme_constant_override("separation", 12)
		arow.add_child(_slot_info("Autosave", _auto))
		var ab := hud.button("Load", func(): _ask("Load the autosave? Anything you haven’t saved will be lost.", "Load the autosave", "load_auto"))
		ab.disabled = _auto.has("error")
		ab.set_meta("label", "Autosave: Load")
		ab.custom_minimum_size = Vector2(110, 40)
		ab.theme_type_variation = "Primary"
		arow.add_child(ab)
		var apanel := PanelContainer.new()
		apanel.add_theme_stylebox_override("panel", hud.box(Color(Palette.SLATE_DEEP, 0.5), 6, 10, Palette.SLATE_DEEP))
		apanel.add_child(arow)
		_box.add_child(apanel)
	for i in _slots.size():
		var n := i + 1
		var meta = _slots[i]
		var row := HBoxContainer.new()
		row.add_theme_constant_override("separation", 12)
		var info := _slot_info("Slot %d" % n, meta)
		var unreadable: bool = meta != null and meta.has("error")
		row.add_child(info)
		var b: Button
		if saving:
			if meta == null:
				b = hud.button("Save here", func(): _save(n))
			else:
				b = hud.button("Save over", func(): _ask("Save over slot %d? The save that’s there now will be replaced." % n, "Save over slot %d" % n, "save", n))
		else:
			b = hud.button("Load", func(): _ask("Load slot %d? Anything you haven’t saved will be lost." % n, "Load slot %d" % n, "load", n))
			b.disabled = meta == null or unreadable
			b.set_meta("label", "Slot %d: Load" % n)
		b.custom_minimum_size = Vector2(110, 40)
		b.theme_type_variation = "Primary"
		row.add_child(b)
		var slot_panel := PanelContainer.new()
		slot_panel.add_theme_stylebox_override("panel", hud.box(Color(Palette.SLATE_DEEP, 0.5), 6, 10, Palette.SLATE_DEEP))
		slot_panel.add_child(row)
		_box.add_child(slot_panel)
	_add_confirm()
	if _msg != "":
		_box.add_child(hud.label(_msg, _msg_err, Palette.YELLOW if _msg_err else Palette.CHALK_DIM, Palette.BODY, true))
	_box.add_child(_back_button())


## A slot's left side: its name, and what's in it, or why it can't be read.
func _slot_info(title: String, meta) -> VBoxContainer:
	var info := VBoxContainer.new()
	info.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	info.add_theme_constant_override("separation", 0)
	info.add_child(hud.label(title, true))
	if meta == null:
		info.add_child(hud.label("Empty", false, Palette.CHALK_DIM, Palette.BODY))
	elif meta.has("error"):
		info.add_child(hud.label(meta.error, false, Palette.YELLOW, Palette.BODY, true))
	else:
		info.add_child(hud.label(meta.summary, false, Palette.CHALK, Palette.BODY))
		info.add_child(hud.label("%s. Saved %s" % [_played(meta.tick), _when(meta.saved_at)], false, Palette.CHALK_DIM, Palette.CAPTION))
	return info


func _back_button() -> Button:
	var b := hud.button("Back", func(): show_view("main"), "Secondary")
	b.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	return b


func _ask(text: String, yes: String, action: String, slot := 0) -> void:
	_confirm = {"text": text, "yes": yes, "action": action, "slot": slot}
	_render()


func _add_confirm() -> void:
	if _confirm.is_empty():
		return
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 10)
	v.add_child(hud.label(_confirm.text, false, Palette.CHALK, Palette.BODY, true))
	var h := HBoxContainer.new()
	var go := hud.button(_confirm.yes, _do_confirmed)
	go.add_theme_color_override("font_color", Palette.YELLOW)
	go.add_theme_stylebox_override("normal", hud.box(Color(0, 0, 0, 0), 4, 10, Palette.YELLOW))
	h.add_child(go)
	var cancel := hud.button("Cancel", func(): _confirm = {}; _render(), "Secondary")
	h.add_child(cancel)
	v.add_child(h)
	var p := PanelContainer.new()
	p.add_theme_stylebox_override("panel", hud.box(Color(0, 0, 0, 0), 6, 12, Palette.YELLOW))
	p.add_child(v)
	_box.add_child(p)


func _do_confirmed() -> void:
	var c := _confirm
	_confirm = {}
	match c.action:
		"restart": game.restart()
		"quit": game.quit_game()
		"rebind": _rebind(c.target, c.code)
		"save": _save(c.slot)
		"load_auto":
			var aerr: String = game.load_autosave()
			if aerr != "":
				_msg = aerr
				_msg_err = true
				_render()
		"load":
			var err: String = game.load_slot(c.slot)
			if err != "":
				_msg = err
				_msg_err = true
				_render()


func _save(n: int) -> void:
	var err: String = game.save_slot(n)
	_msg = err if err != "" else "Saved to slot %d." % n
	_msg_err = err != ""
	_slots = game.read_slots()
	_render()


static func _played(tick: int) -> String:
	var m := tick / Tuning.TPS / 60
	if m < 1:
		return "Under a minute played"
	return "1 minute played" if m == 1 else "%d minutes played" % m


static func _when(unix: int) -> String:
	var d := Time.get_datetime_dict_from_unix_time(unix + int(Time.get_time_zone_from_system().bias) * 60)
	var months := ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"]
	var hour: int = d.hour % 12
	return "%s %d, %d:%02d %s" % [months[d.month - 1], d.day, 12 if hour == 0 else hour, d.minute, "PM" if d.hour >= 12 else "AM"]
