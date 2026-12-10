extends Node2D

@onready var SpawnMarker = $SpawnMarker
var scene = preload("res://Scenes/marker.tscn")

var meters = 0

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if($Marker == null):
		var mark = scene.instantiate()
		mark.name = "Marker"
		add_child(mark)
		mark.position = SpawnMarker.global_position
		meters += 1
		mark.get_node("Label").text = str(meters) + "0m"
