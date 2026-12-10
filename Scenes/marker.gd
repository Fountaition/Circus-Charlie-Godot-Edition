extends Area2D

func _ready() -> void:
	area_entered.connect(_on_area_entered)

func _process(delta: float) -> void:
	global_position.x -= 100 * delta

func _on_area_entered(area):
	if (area.is_in_group("DeleteArea") && area.name == "DeleteArea"):
		queue_free()