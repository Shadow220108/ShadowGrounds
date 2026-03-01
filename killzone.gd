extends Area2D



func _on_body_entered(body: Node2D) -> void:
	print("Game Over!") 
	get_tree().reload_current_scene()
