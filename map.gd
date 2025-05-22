extends Node2D
class_name gamemanager

@onready var inputManager = $InputManager


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if EventHandler.dragon0109 == true:
		$dragon0109.queue_free()
	if EventHandler.dragon0113 == true:
		$dragon0113.queue_free()
	if EventHandler.dragon0015 == true:
		$dragon0015.queue_free()
	if EventHandler.dragon0032 == true:
		$dragon0032.queue_free()
	if EventHandler.dragon0115 == true:
		$dragon0115.queue_free()
	if EventHandler.dragon0114 == true:
		$dragon0114.queue_free()
	if EventHandler.dragon0104 == true:
		$dragon0104.queue_free()
	$player/Camera2D/CanvasLayer/identify_dragon0109/Panel/identify_button.grab_focus()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$player/Camera2D/Label.text = "Dragons Identified: %s/%s" %[EventHandler.dragonsIdentified, EventHandler.totalDragons]
