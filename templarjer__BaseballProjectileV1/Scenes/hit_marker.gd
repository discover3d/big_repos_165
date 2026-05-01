extends Node2D
func _ready() -> void:
	$GPUParticles2D.emitting = true

func _process(_delta: float) -> void:
	if $GPUParticles2D.emitting == false:
		$".".queue_free()
