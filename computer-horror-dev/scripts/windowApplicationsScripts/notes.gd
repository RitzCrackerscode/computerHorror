extends VScrollBar
@onready var text_edit: TextEdit = $TextEdit
@onready var window: ComputerWindow = $"../../.."

var mouseOnWindow = false
func mouseEnteredWindow():
	#if not mouseOnWindow:
	mouseOnWindow = true
	print('entered',self)
	#print(get_tree().get_nodes_in_group('ComputerWindow'))
	
func mouseExitedWindow():
	#if mouseOnWindow:
	mouseOnWindow = false
	print('exited',self)
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#for i in [self]:
		#i.mouse_entered.connect(mouseEnteredWindow)
		#i.mouse_exited.connect(mouseExitedWindow)
	SignalBus.openNewApplication.connect(openNewApplication)
	pass # Replace with function body.



func resetNotes():
	text_edit.text = ''

func openNewApplication(sentwindow):
	if sentwindow == window:
		resetNotes()
	




func _input(event: InputEvent) -> void:
	if event.is_action_pressed('click'):
		if not window.windowFront or not window.mouseOnWindow:
			text_edit.release_focus()
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#print(window.windowFront)
	if not window.windowFront :
		text_edit.release_focus()
		pass
	pass
