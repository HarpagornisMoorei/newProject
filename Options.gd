extends Control
var file
func _ready():
	if FileAccess.file_exists("user://options.json") == false:
		file = FileAccess.open("user://options.json", FileAccess.WRITE)
	
func _on_settings_button_pressed() -> void:
	self.visible = true

	pass # Replace with function body.


func _on_exit_pressed() -> void:
	self.visible = false
	pass # Replace with function body.
