extends Node
var file
signal ChangeScene(id)
func _ready():
	ChangeScene.connect(_change)
	
func _change(id): #load scene
	
	if id == 1:
		get_tree().change_scene_to_file("res://node_3d.tscn")
	if id == 2:
		get_tree().change_scene_to_file("res://ring2.tscn") #expand if needed
	if id == 3:
		get_tree().change_scene_to_file("res://menu.tscn")
	
	if id != 3:
		if slotSignal.slotID == 1:  #change save directory
			file = FileAccess.open("user://saveSlot1Scene.json", FileAccess.WRITE) #save
		elif slotSignal.slotID == 2:
			file = FileAccess.open("user://Slot2/saveScene.json", FileAccess.WRITE) #save
		var savedData= {}
		savedData["sceneID"]= id
		var json = JSON.stringify(savedData)
		file.store_string(json)
		file.close()  
	
