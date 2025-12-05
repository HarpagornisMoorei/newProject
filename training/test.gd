extends Node
var array = [1, 2, 3]

func printa(array):
	
	array.resize(2)

	print(array)
func _ready():
	printa(array)
	
