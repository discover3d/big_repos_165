extends CharacterBody2D
@export var speed:int
var glo_pos 
var direction = Vector2(randf_range(-0.03,0.15),1)


func _process(delta) -> void:
	var ball = $"." as CharacterBody2D

	var ballTravel = ball.global_position.y
	ball.position += direction * speed * Global.speedModifier * delta
	glo_pos = ball.global_position
	ball.rotate(0.7)
	if ballTravel > 800:
		ball.queue_free()
	
	
