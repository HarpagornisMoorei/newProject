extends Node

@onready var player = get_node("../Player")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _savefile(id):
	var file = FileAccess.open("user://saveSlot1.json", FileAccess.WRITE)
	var savedData= {}
	savedData["sceneID"]= id
	savedData["positionY"]=playerPosition.globalPosition.y
	savedData["positionX"]=playerPosition.globalPosition.x
	savedData["positionZ"]=playerPosition.globalPosition.z
	var json = JSON.stringify(savedData)
	file.store_string(json)
	file.close()
	print(player.position, "save")
	pass
 

func _on_portal_2_body_entered(body: CharacterBody3D) -> void:
	SceneChange.ChangeScene.connect(_savefile) #change scene	

	SceneChange.ChangeScene.emit(2) #change scene
	print("switch")
