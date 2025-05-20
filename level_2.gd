extends gamemanagerlevel
#class_name gamemanagerlevel
#@export var
#@onready var inputManager = $InputManager

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	if inputManager.GetActionPressed("restart"):
		get_tree().reload_current_scene()
