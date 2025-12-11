extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.visible = false
	pass # Replace with function body.



func _on_play_button_pressed() -> void:
	self.visible = true
	pass # Replace with function body.


func _on_exit_pressed() -> void:
	self.visible= false
	pass # Replace with function body.
