extends Node2D



func _ready() -> void:
	$Node2D.rotation = -86



func _process(_delta: float) -> void:
	pass


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method("this_is_a_bullet"):
		been_hit()

func been_hit():
	
	$Node2D.rotation = 0
	$AnimatedSprite2D.play("11")
