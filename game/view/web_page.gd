class_name WebPage
extends RefCounted
## What the game asks of the browser page around it. Outside a browser everything here does nothing.


## Whether the browser can show the game full screen. Some, such as Safari on an iPhone, can't.
func fullscreen_supported() -> bool:
	return OS.has_feature("web") and JavaScriptBridge.eval("!!(document.fullscreenEnabled || document.webkitFullscreenEnabled)", true) == true


## Read from the page, so leaving through the browser's own controls counts too.
func is_fullscreen() -> bool:
	return OS.has_feature("web") and JavaScriptBridge.eval("!!(document.fullscreenElement || document.webkitFullscreenElement)", true) == true


## Browsers only allow this while handling a click or a tap, so call it from a button.
func set_fullscreen(on: bool) -> void:
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN if on else DisplayServer.WINDOW_MODE_WINDOWED)


## Takes down the "Starting the village" message (export_presets.cfg's head_include).
func started() -> void:
	if OS.has_feature("web"):
		JavaScriptBridge.eval("window.blockVillageStarted && window.blockVillageStarted()", true)
