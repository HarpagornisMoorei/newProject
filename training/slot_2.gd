extends Button
var filePosition
var fileScene
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	slotSignal.slotID = 2
	var dir = DirAccess.make_dir_absolute("user://Slot2") #Create slot2
	if FileAccess.file_exists("user://Slot2/savePosition.json") == false:
		filePosition = FileAccess.open("user://Slot2/savePosition.json", FileAccess.WRITE)
	pass
	if FileAccess.file_exists("user://Slot2/saveScene.json") == false:
		fileScene = FileAccess.open("user://Slot2/saveScene.json", FileAccess.WRITE)
	fileScene = FileAccess.open("user://Slot2/saveScene.json", FileAccess.READ)
	
		
	

	var filePosition = FileAccess.open("user://Slot2/savePosition.json", FileAccess.READ) #C:\Users\obrad\AppData\Roaming\Godot\app_userdata\training
	var json = fileScene.get_as_text()
	var jsonP = filePosition.get_as_text()
	var savedData = JSON.parse_string(json)
	var savedDataP = JSON.parse_string(jsonP)
	var SceneID = savedData["sceneID"]
	playerPosition.globalPosition.y = savedDataP["positionY"] #initialize position
	playerPosition.globalPosition.x = savedDataP["positionX"]
	playerPosition.globalPosition.z = savedDataP["positionZ"]
	SceneChange.ChangeScene.emit(SceneID) #change scene
	fileScene.close()
	filePosition.close()
	print(SceneID)
	pass
	
