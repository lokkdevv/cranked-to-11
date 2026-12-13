extends RigidBody2D



func _ready() -> void:
	pass



func _process(_delta: float) -> void:
	pass


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method("player_damage"):
		body.player_damage(1)
		
