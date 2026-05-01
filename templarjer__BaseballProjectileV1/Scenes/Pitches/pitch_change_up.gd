extends CharacterBody2D
@export var speed:int
var glo_pos 
@export var speedCurve: Curve
var lightSwitch = false
var direction = Vector2(randf_range(-0.001,0.1),1)
func _ready() -> void:
	$Timer.start()

func _process(delta) -> void:
	var ball = $"." as CharacterBody2D
	var changedSpeed = speedCurve.sample(self.global_position.y)
	var randomColor:Color = Color(randf(),randf(),randf(),0.2)
	ball.position += direction * speed * changedSpeed * Global.speedModifier * delta
	glo_pos = ball.global_position
	ball.rotate(0.7)
	#Change Up's color scheme change
	if speedCurve.sample(self.global_position.y) < 0.5 and lightSwitch:
		$Sprite2D.modulate = randomColor
		$Timer.start()
		lightSwitch = false
	if speedCurve.sample(self.global_position.y) >= 0.5:
		$Sprite2D.modulate = Color(1,1,1,1)
	
	var ballTravel = ball.global_position.y
	if ballTravel > 800:
		ball.queue_free()
	
	


func _on_timer_timeout() -> void:
	lightSwitch = true
