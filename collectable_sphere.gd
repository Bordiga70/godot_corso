extends Area3D

signal collected

func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _on_body_entered(body) -> void:
	if body.name == 'Player':
		collected.emit()
		queue_free()
