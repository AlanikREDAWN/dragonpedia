extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$player/Camera2D/Label.text = "Dragons Identified: %s/%s" %[EventHandler.dragonsIdentified, EventHandler.totalDragons]
