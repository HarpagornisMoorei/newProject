extends MeshInstance3D

var axis = Vector3(0, 1, 0) # Or Vector3.RIGHT
var rot = 30
var t = 1;
var velocity = Vector3.ZERO
@onready var callable = Callable(self, "calle")
@onready var tween = get_tree().create_tween()
func _ready():
	$"../DialogueManager".dialogue.connect(printDialog)
# Called when the node enters the scene tree for the first time.
func calle(delta):


	translate_object_local(+transform.basis.y)

func printDialog(text):
	print(rot)
func _physics_process(delta): 
	t+= delta * 0.4
	callable.call(delta)
	
