extends CheckButton
var file
var on_off
#load from file
func _ready() -> void:
	var file = FileAccess.open("user://options.json", FileAccess.READ)
	var json = file.get_as_text()
	var saved = JSON.parse_string(json)
	
	on_off = saved["Vsync"] 
	
	if on_off == true:
		print(on_off,"state")
		set_pressed_no_signal(true)
		DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_ENABLED)
	if on_off == false:
		print(on_off,"state")
		set_pressed_no_signal(false)
		DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)
	pass 
	file.close()



func _on_toggled(toggled_on: bool) -> void:
	if toggled_on == true: #enable vsync
		DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_ENABLED)
		print(DisplayServer.window_get_vsync_mode())
	if toggled_on == false:
		DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)
		print(DisplayServer.window_get_vsync_mode())
		
	#save to file
	self.visible = true
	file = FileAccess.open("user://options.json", FileAccess.WRITE)
	var saved = {}
	saved["Vsync"] =toggled_on
	var json = JSON.stringify(saved)
	file.store_string(json)
	file.close()

	pass # Replace with function body.
