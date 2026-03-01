extends Area2D




func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		complete_level()
func complete_level():
	get_tree().root.find_child("VictoryScreen", true, false).show()
	 # Replace with function body.
