extends Control


# Called when the node enters the scene tree for the first time.



@onready var button: Button = $Button

@export var window: PackedScene
@export var app_name: String = 'Test'
@export var windowOpenLocation:Vector2 = Vector2(100,100) 
@export var onlyOneWindow: bool = true
@onready var rich_text_label: RichTextLabel = $RichTextLabel

var windows: Array[ComputerWindow] = []
#const WINDOW = preload("uid://drdq0jwc8k3wa")

func openWindowOfApp():
	print('open window')
	if onlyOneWindow and len(windows) >= 1:
		windows[0].visible = true
		windows[0].modulate.a8 = 255
		
		if windows[0].windowClosed:
			SignalBus.openNewApplication.emit(windows[0])
		windows[0].windowClosed = false
	else:
		var r:ComputerWindow = window.instantiate()
		add_child(r)
		r.reparent(get_parent().find_child('Windows'))
		r.size = Vector2(600,600)
		r.parent = r.get_parent()
		r.bringWindowToFront()
		windows.append(r)
		r.global_position = windowOpenLocation
		r.size = get_minimum_size()
		
	


var timepassedSinceClick = 0
var clickedOnce = false
func buttonPressed():
	
	if clickedOnce:
		openWindowOfApp()
		clickedOnce = false
	else:
		clickedOnce = true

const timeToDoubleClickToOpen = .5
func _ready() -> void:
	rich_text_label.text = app_name
	button.pressed.connect(buttonPressed)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if clickedOnce:
		timepassedSinceClick += delta
		if timepassedSinceClick > timeToDoubleClickToOpen:
			clickedOnce = false
			timepassedSinceClick = 0
			
	pass
