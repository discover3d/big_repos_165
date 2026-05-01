extends CharacterBody2D
@export var speed:int
@export var DefaultMvmtInitPos:int
@export var Movement_delay:int
@export var Chart: Curve
var curve = 0.0
var randomCurve = false
var rdMvmtInit:int
var hungPitch: int #random amount, bound to bolean
var MvmtAmt = 0.1 + hungPitch

func _ready() -> void:
	self.rotation += randi_range(10,10)
	if randi_range(1,3) != 2:
		randomCurve = true
		
	if randomCurve:
		hungPitch =1
		rdMvmtInit = 0
	else:
		hungPitch = -1
	
func _process(delta) -> void:
	var ball = $"." as CharacterBody2D
	var ballTravel = ball.global_position.y
	var ballMovement = ballTravel * hungPitch
	var ballRandomness: float = randf_range(-0.05, 0.05)
	ball.rotate(0.7)
	var spdVelocity = Vector2(Chart.sample(ballMovement)* Global.speedModifier*250+ ballRandomness, speed* Global.speedModifier)
	$".".position += spdVelocity * delta
	
	#Ball Destroy
	if ballTravel > 800:
		ball.queue_free()
