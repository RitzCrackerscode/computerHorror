class_name Website
extends Control

@onready var rich_text_label: RichTextLabel = $VScrollBar/MarginContainer/RichTextLabel
@export var link: String = 'http'
@export var secretRedirectDomainName: String = ''
enum Secrets {Redirect}
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#rich_text_label.word
	
	putRandomSecret(Secrets.Redirect)
	pass # Replace with function body.





func getAllDescendants(node:Node):
	var children = node.get_children()
	var left = children
	var descendants = []
	var failsafe= 0
	while len(left) > 0:
		var l = []
		for i in left:
			descendants.append(i)
			l += i.get_children()
			left.remove_at(left.find(i))
		left += l
		failsafe += 1
		if failsafe > 100:
			break
	return descendants
		
		

func putRandomSecret(secret:Secrets):
	if secret == Secrets.Redirect:
		var descendants = self.getAllDescendants(self)
		print(descendants)
		var l = []
		for i in descendants:
			if i is websiteinteractableText:
				l.append(i)
		if len(l)== 0: 
			return null
		#print(l)
		#print(l is Array[websiteinteractableText])
		var chosen: websiteinteractableText = l.pick_random()
		chosen.randomizeSecretClickSpot('redirect')
				
func foundSecret(meta):
	if meta=='redirect':
		SignalBus.websiteRedirect.emit(secretRedirectDomainName)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	
	
	pass
