extends Area3D


func _on_body_entered(body: Node3D) -> void: 
	playerPosition.playerPosition.emit(Vector3(2,0,-5.233), false) #dont save
	SceneChange.ChangeScene.emit(2, "change") #change position
	print("switch")

	pass # Replace with function body.
