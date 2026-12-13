extends StaticBody3D


# Called when the node enters the scene tree for the first time.
@onready var computerinterface_2d: Control = $computerinterface2d
@onready var camera_3d: Camera3D = $Camera3D
@export var playerCharacter:PlayerCharacter

@onready var computerinterface_viewport: SubViewport= $SubViewport
var on_pc = false
var transitionbounce = false
func _ready() -> void:
	computerinterface_2d.visible = true
	computerinterface_2d.reparent(computerinterface_viewport)
	



func doTransitionIn():
	playerCharacter.enableControllerInputs = false
	transitionbounce = true
	var camerapos = camera_3d.global_position
	var camerarotation = camera_3d.global_rotation
	var cameraFOV = camera_3d.fov
	
	
	
	var currentcam = get_viewport().get_camera_3d()
	camera_3d.global_position = currentcam.global_position
	camera_3d.global_rotation = currentcam.global_rotation
	camera_3d.fov = currentcam.fov
	camera_3d.current = true
	var tween = create_tween()
	
	tween.set_parallel()
	tween.tween_property(camera_3d,'global_position',camerapos,.4)
	tween.tween_property(camera_3d,'global_rotation',camerarotation,.4)
	tween.tween_property(camera_3d,'fov',cameraFOV,.4)
	await tween.finished
	computerinterface_2d.reparent(self)
	
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	transitionbounce = false
	
	
func doTransitionOut():
	transitionbounce = true
	var camerapos = camera_3d.global_position
	var camerarotation = camera_3d.global_rotation
	var cameraPOV = camera_3d.fov
	var targetpos = playerCharacter.camera.global_position
	var targetrotation = playerCharacter.camera.global_rotation
	var targetFOV = playerCharacter.camera.fov
	
	
	#camera_3d.global_position = get_viewport().get_camera_3d().global_position
	
	var tween = create_tween()
	computerinterface_2d.reparent(computerinterface_viewport)
	camera_3d.current = true
	
	
	
	tween.set_parallel()
	tween.tween_property(camera_3d,'global_position',targetpos,.4)
	tween.tween_property(camera_3d,'global_rotation',targetrotation,.4)
	tween.tween_property(camera_3d,'fov',targetFOV,.4)
	await tween.finished
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	playerCharacter.setCurrentCamera()
	camera_3d.global_position = camerapos
	camera_3d.global_rotation = camerarotation
	camera_3d.fov = cameraPOV
	playerCharacter.enableControllerInputs = true
	transitionbounce = false	
	




func _input(event: InputEvent) -> void:
	if event.is_action_pressed("click") and transitionbounce == false:
		doTransitionIn()
		on_pc = true
	if on_pc and event.is_action_pressed('escape') and transitionbounce == false:
		doTransitionOut()
		on_pc = false
		
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
