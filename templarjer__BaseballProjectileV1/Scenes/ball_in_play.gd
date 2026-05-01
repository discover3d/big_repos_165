extends RigidBody2D
var StrongBallZoomEnabled = false
var strong_ball_preferred_zoomscale = Vector2(0.18, 0.18)
var follow_position = Vector2.ZERO
var flying_ball

var cam
var ball

func _ready() -> void:
	ball = $Sprite2D
	cam = $ballCam as Camera2D
	flying_ball =$"."
	var grandparent = get_parent().get_parent() 
	if grandparent:  # Ensure the parent exists
		grandparent.connect("StrongBallDetected", self._on_strong_ball_detected)

func _process(delta: float) -> void:
	cam.rotation = 0
	if StrongBallZoomEnabled:
		var DefaultZoom = cam.zoom as Vector2
		cam.zoom = DefaultZoom.lerp(strong_ball_preferred_zoomscale, 0.5*delta)
		if cam.zoom == strong_ball_preferred_zoomscale:
			StrongBallZoomEnabled = false
			

		
		

func _on_strong_ball_detected():
	print("Connected")
	StrongBallZoomEnabled = true
