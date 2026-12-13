extends Control
class_name ComputerWindow
@onready var tabDragging: Panel = $VBoxContainer/Bar/HBoxContainer/TabDraggingPanel
@onready var full: Panel = $VBoxContainer/Full
@onready var bar: Panel = $VBoxContainer/Bar
@onready var v_box_container: VBoxContainer = $VBoxContainer
#yes
var userInputEnabled = false
# Called when the node enters the scene tree for the first time.

var parent:Control

var windowClosed = false


var lastSavedSize = size
var lastSavedPosition = self.global_position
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
	


func mouseInNode(node:Control):
	var nodeMinX = node.global_position.x
	var nodeMaxX = node.global_position.x + node.size.x
	
	var nodeMinY = node.global_position.y
	var nodeMaxY = node.global_position.y + node.size.y
	
	var mousePosition = get_global_mouse_position()
	
	if (nodeMinX <= mousePosition.x and mousePosition.x <=nodeMaxX) and (nodeMinY <= mousePosition.y and mousePosition.y <= nodeMaxY):
		return true
	return false

	

func onscreen(bol):
	userInputEnabled = bol

func getAllNodes(root:Node):
	var nodes = []
	for c in root.get_children():
		nodes.append(c)
		nodes += getAllNodes(c)
	return nodes
@onready var asdkmasdkjaskjdakjshdkljasd: Panel = $VBoxContainer/Full
func _ready() -> void:
	SignalBus.onScreen.connect(onscreen)
	mouseLastPosition = get_global_mouse_position()
	if not self in get_tree().get_nodes_in_group('ComputerWindow'):
		add_to_group('ComputerWindow')
	print(get_tree().get_nodes_in_group('ComputerWindow'))
	print( self in get_tree().get_nodes_in_group('ComputerWindow'))
	parent = get_parent()
	for i in [self]:
		i.mouse_entered.connect(mouseEnteredWindow)
		i.mouse_exited.connect(mouseExitedWindow)
	bringWindowToFront()
	asdkmasdkjaskjdakjshdkljasd.add_theme_color_override('bg_color', Color.from_rgba8(randi_range(0,255),randi_range(0,255),randi_range(0,255),255))
	z_as_relative = true
	#pass # Replace with function body.


var mouseHeld = false



func get_lowest_Z_index_fromList(l:Array):
	var lowestZ = 10000
	var lowest = null
	for i in l:
		if i.z_index < lowestZ:
			lowestZ = i.z_index
			lowest = i
	return lowest


const min_z_index = 5
var windowFront = false
func bringWindowToFront():

	
	var sortedlist = []
	var templist = get_tree().get_nodes_in_group('ComputerWindow')
	#print('templist getting ',templist)
	for i in len(templist):
		var lowestZ = get_lowest_Z_index_fromList(templist)
		sortedlist.append(lowestZ)
		templist.remove_at(templist.find(lowestZ))
		#print(templist)
	#print(sortedlist)
	sortedlist.remove_at(sortedlist.find(self))
	sortedlist.append(self)
	var c = 0
	#print(sortedlist)
	for i:Control in sortedlist:
		i.windowFront=false
		i.z_index = min_z_index + c * 20
		c+= 1
		print(i.z_index,i)
	sortedlist[len(sortedlist)-1].windowFront = true
	parent.move_child(self,c - 1)
		
	 
		
	
var clickedInsideWindow

func _input(event: InputEvent) -> void:
	if event.is_action_pressed('click'):
		mouseHeld = true
		var windowinfrontisInResizingWindowRange = false
		var isInResizingWindowRange = false
		var windowthatisinfrontrn:ComputerWindow = null
		var computerwindowsgroup = get_tree().get_nodes_in_group('ComputerWindow')
		for i:ComputerWindow in computerwindowsgroup:
			if i.windowFront:
				windowthatisinfrontrn = i
				
		for location in windowthatisinfrontrn.deltamouseposBordersDistance:
					#print(location)
					if windowthatisinfrontrn.deltamouseposBordersDistance[location] < closeness:
						if location in ['T','B']:
							var d = (mouseLastPosition.x - global_position.x)
							if not (0 < d and d < size.x):
								continue
						if location in ['L','R']:
							var d = (mouseLastPosition.y - global_position.y)
							if not (0 < d and d < size.y):
								continue
							
						windowinfrontisInResizingWindowRange = true
						break
		var nearresizinglocation = null
		for location in deltamouseposBordersDistance:
			#print(location)
			if deltamouseposBordersDistance[location] < closeness:
				if location in ['T','B']:
					var d = (mouseLastPosition.x - global_position.x)
					if not (0 < d and d < size.x):
						continue
				if location in ['L','R']:
					var d = (mouseLastPosition.y - global_position.y)
					if not (0 < d and d < size.y):
						continue
					
				isInResizingWindowRange = true
				nearresizinglocation = location
		var mouseIsOnAwindow = false
		for i:ComputerWindow in computerwindowsgroup:
			if i.mouseOnWindow:
				mouseIsOnAwindow = true
				break
			
		if (((not windowFront and mouseOnWindow) and not windowinfrontisInResizingWindowRange) or isInResizingWindowRange) and windowthatisinfrontrn.size != get_parent().size and not windowthatisinfrontrn.mouseOnWindow and (mouseIsOnAwindow or isInResizingWindowRange):
			
			clickedInsideWindow = true
			bringWindowToFront()
			print('windowfront',windowFront,self)
			
			isWindowReSizing = isInResizingWindowRange
			if isWindowReSizing:
				WindowReSizingLocation = nearresizinglocation
			#return
		if mouseInNode(tabDragging):
				isDraggingWindow = true
		else:
				isDraggingWindow = false
				clickedInsideWindow = false
		
		
	elif event.is_action_released('click') and mouseHeld and windowFront:
		mouseHeld = false
		isDraggingWindow = false
		isWindowReSizing = false
		WindowReSizingLocation = null
		clickedInsideWindow = false





# Called every frame. 'delta' is the elapsed time since the previous frame.

var mouseLastPosition = Vector2.ZERO
var isDraggingWindow = false
var isWindowReSizing = false
var WindowReSizingLocation = null

const closeness = 5
var stateMouseHeld = false


var deltamouseposBorders 
var deltamouseposBordersDistance
func _physics_process(delta: float) -> void:
	
	#if not windowFront:
		#return
	var mousePosition = get_global_mouse_position()
	var deltapos = (mousePosition - mouseLastPosition)
	
	
		
	#print((mouseLastPosition - global_position + Vector2(0,size.y)).length())
	#print(mousePosition,global_position)
	
	
	deltamouseposBorders = {'BL': (mouseLastPosition - global_position - Vector2(0,size.y)), 
								'BR':(mouseLastPosition - global_position - Vector2(size.x,size.y)),
								'TR': (mouseLastPosition - global_position - Vector2(size.x,0)),
								'TL':  (mouseLastPosition - global_position - Vector2(0,0)),
								'R':(mouseLastPosition - global_position - Vector2(size.x,0)).x,
								'L':(mouseLastPosition - global_position - Vector2(0,size.y)).x,
								'B':((mouseLastPosition - global_position - Vector2(0,size.y)).y),
								'T':((mouseLastPosition - global_position - Vector2(0,0)).y)}
	deltamouseposBordersDistance = {}
	
	for i in deltamouseposBorders:
		var dist = deltamouseposBorders[i]
		if dist is Vector2:
			deltamouseposBordersDistance[i] = dist.length()
		else:
			deltamouseposBordersDistance[i] = abs(dist)
		
	for i in ['cos','']:
		if mouseHeld and (WindowReSizingLocation == null or not isWindowReSizing) and not isDraggingWindow and stateMouseHeld != mouseHeld:
			if WindowReSizingLocation == null:
				for location in deltamouseposBordersDistance:
					#print(location)
					if deltamouseposBordersDistance[location] < closeness:
						if location in ['L','R']:
							var d = (mouseLastPosition.y - global_position.y)
							if not(0 < d and d < size.y):
								continue
						if location in ['T','B']:
							var d = (mouseLastPosition.x - global_position.x)
							if 0 < d and d < size.x:
								continue
						if not i == 'cos':
							isWindowReSizing = true
							WindowReSizingLocation = location
						break
			#else:
				#if WindowReSizingLocation in ['TR','T']:
					#if mouseLastPosition.y - global_position.y < 0:
						#print('rain')
						#isWindowReSizing = true
					
		#elif isWindowReSizing:
			#if not deltamouseposBordersDistance[WindowReSizingLocation] < closeness + (deltapos/delta).length():
				#isWindowReSizing = false
					#
		#if (global_position + size/2 - mouseLastPosition).length() > size.length()/2 + 10:
			#if i == 'cos':
				#isWindowReSizing = false
			#else:
				#
				#WindowReSizingLocation = null
			
	
	if mouseHeld and mouseInNode(tabDragging) and not isWindowReSizing and WindowReSizingLocation == null and clickedInsideWindow:
		isDraggingWindow = true	
		
		
		
		
	if isWindowReSizing and windowFront:
		
		
		
		
		
		
		var posChange = Vector2.ZERO
		var beforesize = size
		var deltasize = Vector2.ZERO
		if WindowReSizingLocation == 'BL':
		
			deltasize = Vector2(-deltapos.x,deltapos.y)
			
			posChange = Vector2(deltapos.x,0)
			#set_global_position(global_position + Vector2(deltapos.x,0))
		
		elif WindowReSizingLocation == 'BR':
			deltasize=  deltapos
		elif WindowReSizingLocation == 'R':
			var d = (mouseLastPosition.y - global_position.y)
			if 0 < d and d < size.y:
				deltasize = Vector2(deltapos.x,0)
		elif WindowReSizingLocation == 'L':
			var d = (mouseLastPosition.y - global_position.y)
			if 0 < d and d < size.y:
				deltasize =Vector2(-deltapos.x,0)
				posChange = Vector2(deltapos.x,0)
			#set_global_position(global_position + Vector2(deltapos.x,0))
		elif WindowReSizingLocation == 'B':
			var d = (mouseLastPosition.x - global_position.x)
			if 0 < d and d < size.x:
				deltasize= Vector2(0,deltapos.y)
			
			
			
		elif WindowReSizingLocation == 'T':
			var d = (mouseLastPosition.x - global_position.x)
			if 0 < d and d < size.x:
				deltasize = Vector2(0,-deltapos.y)
				posChange = Vector2(0,deltapos.y)
			#set_global_position(global_position + Vector2(0,deltapos.y))
		elif WindowReSizingLocation == 'TL':
			deltasize = Vector2(-deltapos.x,-deltapos.y)
			posChange = Vector2(deltapos.x,deltapos.y)
			#set_global_position(global_position + Vector2(deltapos.x,deltapos.y))
		elif WindowReSizingLocation == 'TR':
			deltasize = Vector2(deltapos.x,-deltapos.y)
			posChange = Vector2(0,deltapos.y)
			#set_global_position(global_position + Vector2(deltapos.x*0,deltapos.y))
			
			
				
		if WindowReSizingLocation in ['TR','T']:
			if not mouseLastPosition.y - global_position.y < 0:
				deltasize.y = 0
				posChange.y = 0
			if not mouseLastPosition.x - global_position.x - size.x > 0:
				deltasize.x = 0
				
		elif WindowReSizingLocation in ['R','BR']:
			if not mouseLastPosition.y - global_position.y - size.y > 0:
				deltasize.y = 0
			if not mouseLastPosition.x - global_position.x - size.x > 0:
				deltasize.x = 0
		elif WindowReSizingLocation in ['B','BL']:
			if not mouseLastPosition.y - global_position.y - size.y > 0:
				print('not changing ySize')
				deltasize.y = 0
			else:
				print('changing ySize')
				
			if not mouseLastPosition.x - global_position.x  < 0:
				deltasize.x = 0
				print('not changing xSize')
				posChange.x = 0
			else:
				print('changing xSize')
		elif WindowReSizingLocation in ['L','TL']:
			if not mouseLastPosition.y - global_position.y < 0:
				deltasize.y = 0
				posChange.y = 0
			if not mouseLastPosition.x - global_position.x  < 0:
				deltasize.x = 0
				posChange.x = 0
					
		set_size(size+deltasize)
		var enddeltasize = (size -beforesize)
		
			
		if posChange != Vector2.ZERO:
			
		
			if (enddeltasize-deltapos).length() > 0 and enddeltasize.length() > 0:
				if enddeltasize.x - deltapos.x < 0 :
					posChange.x = -enddeltasize.x
				
				if enddeltasize.y - deltapos.y < 0 :
					posChange.y = -enddeltasize.y
					
				
				set_global_position(global_position+posChange)
			
		
			
		
			
			
		
	if isDraggingWindow and windowFront:
		
		set_global_position(global_position + deltapos)
		
		
		
	
	
	
	
	
	
	
	mouseLastPosition = get_global_mouse_position()
	stateMouseHeld = mouseHeld
	
	
	
	
	



func _on_minimize_window_button_button_up() -> void:
	var tween = create_tween()
	var s = size
	var p = global_position
	tween.set_parallel()
	tween.tween_property(self,'size',Vector2(0,0),.2)
	tween.tween_property(self,'global_position',global_position+Vector2(size.x/2,size.y/2),.2)
	await tween.finished
	visible = false
	size = s
	global_position = p
	pass # Replace with function body.


func _on_auto_resize_window_button_button_up() -> void: 

	bringWindowToFront()
	isDraggingWindow = false
	mouseHeld = false
	var ParentSize = parent.size
	var parentPosition = parent.global_position
	if size != get_parent().size:
		lastSavedSize = size
		lastSavedPosition = global_position
		var tween = create_tween()
		tween.set_parallel()
		tween.tween_property(self,'size',ParentSize,.1)
		tween.tween_property(self,'global_position',parentPosition,.1)
		
		
		
	else:
		var tween = create_tween()
		tween.set_parallel()
		tween.tween_property(self,'size',lastSavedSize,.1)
		tween.tween_property(self,'global_position',lastSavedPosition,.1)
		
	


func _on_close_window_button_button_up() -> void:
	var tween = create_tween()
	tween.tween_property(self,'modulate',Color.from_rgba8(self.modulate.r8,modulate.g8,modulate.b8,0),.1)
	await tween.finished
	visible = false
	windowClosed = true
	#queue_free()
