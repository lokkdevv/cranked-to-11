extends StaticBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Global.hiden_blue_fire_patforms == true:
		$CollisionShape2D.disabled = true
	else:
		$CollisionShape2D.disabled = false
