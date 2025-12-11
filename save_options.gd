extends Node
signal save(Options)
var file
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	save.connect(_save)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _save():
	file = FileAccess.open("user://options.json", FileAccess.WRITE)
	print("made")
	pass
