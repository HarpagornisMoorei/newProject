extends Area3D



func _on_body_entered(body: Node3D) -> void:
	playerPosition.playerPosition.emit(position, true)
	SceneChange.ChangeScene.emit(2, "write")
	print("saved")

	pass # Replace with function body.
