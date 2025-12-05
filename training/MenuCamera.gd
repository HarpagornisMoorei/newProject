extends Camera3D

@onready var tween = get_tree().create_tween().set_loops()
# Called when the node enters the scene tree for the first time.

func _ready():
	SignalProcessor.message.connect(killTween)
	rotate_camera()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func rotate_camera():
	tween.tween_property(self, "rotation",Vector3(0,1,0),10).as_relative()
	await get_tree().create_timer(1).timeout
	
func killTween(_varSignal):
	tween.kill()
	pass
	
