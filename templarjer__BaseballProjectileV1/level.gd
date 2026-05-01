extends Node2D
@export var Pitch : Array[PackedScene] = []
@export var CamZoomScale:int
var hitMarker: PackedScene = preload("res://Scenes/hit_marker.tscn")
var randomPitch: int = 0
var selectedPitch
var currentPos
var ballPosition:Vector2
var ballinStrikeZone: bool = false
var CameraMoveDir
var GameCam
var GameCameHitCamDesiredPos
var CameraStartZoom
var DefaultCamPos = Vector2(704,386)
var DefaultPitchSpawnPos: Vector2

func _ready() -> void:
	CameraStartZoom = false
	DefaultPitchSpawnPos = $Default_Pitch_Spawn_Position.global_position
	
func _process(delta) -> void:
	var hitMarked = hitMarker.instantiate()
	var DesiredZoomScale = Vector2(CamZoomScale,CamZoomScale)
	
	if Input.is_action_just_pressed("Pitch") and $PitchedBaseball.get_child_count()==0 and CameraStartZoom==false :
		$SFX_Pitched.play()
		remove_all_children()
		randomPitch = randi() % Pitch.size()
		selectedPitch = Pitch[randomPitch].instantiate()
		selectedPitch.position = DefaultPitchSpawnPos
		$PitchedBaseball.add_child(selectedPitch)
	
	if Input.is_action_just_pressed("Bat") and ballinStrikeZone:
		$SFX_Batted.play()
		$Camera2D/ZoomTimer.start()
		var selectedPitchinParent = $PitchedBaseball.get_child(0)
		CameraMoveDir = (Vector2(selectedPitchinParent.global_position-$Camera2D.global_position)).normalized()
		if selectedPitchinParent:
			$hitMarkers.add_child(hitMarked)
			hitMarked.position = selectedPitchinParent.global_position
			GameCameHitCamDesiredPos = selectedPitchinParent.global_position
			CameraStartZoom = true
	
	
	if CameraStartZoom:
		var StartZoomScale = $Camera2D.zoom as Vector2
		var StartCamPos: Vector2 = $Camera2D.position
		$Camera2D.zoom = StartZoomScale.lerp(DesiredZoomScale, 5 * delta)
		$Camera2D.position = StartCamPos.lerp(GameCameHitCamDesiredPos, 5 * delta)
		
	if CameraStartZoom == false:
		$Camera2D.position = $Camera2D.position.lerp(DefaultCamPos, 15*delta)
		var DefaultZoom: Vector2 = Vector2(0.9,0.9)
		$Camera2D.zoom = $Camera2D.zoom.lerp(DefaultZoom, 15*delta)
		

func _on_area_2d_body_entered(_body: Node2D) -> void:
	ballinStrikeZone = true


func _on_hit_zone_body_exited(_body: Node2D) -> void:
	ballinStrikeZone = false
	
func remove_all_children():
	$SFX_Catched.play()
	for child in $hitMarkers.get_children():
		child.queue_free()

func _on_zoom_timer_timeout() -> void:
	CameraStartZoom = false
