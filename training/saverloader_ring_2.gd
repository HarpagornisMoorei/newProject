extends Node




func _ready() -> void:
	
	pass # Replace with function body.

func _savefile(id):
	
	
	pass
func _on_ring_2_to_ring_1_body_entered(body: CharacterBody3D) -> void:
	SceneChange.ChangeScene.connect(_savefile) #change scene	
	SceneChange.ChangeScene.emit(1) #change scene
	print("switch")
