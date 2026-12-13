class_name websiteinteractableText
extends RichTextLabel

var hovering

# Called when the node enters the scene tree for the first time.
func _ready() -> void:



	meta_clicked.connect(clickedMeta)
	
func checker(meta):
	if hovering:
		if meta== 'normal':
			mouse_default_cursor_shape = Control.CURSOR_IBEAM
			
		#elif meta =='link':
			#mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	else:
		mouse_default_cursor_shape= Control.CURSOR_ARROW
		
		
func randomizeSecretClickSpot(meta:String):
	# get the random word
	var selectedCharacterIndx = randi_range(1,len(text)-1)
	var leftsidetag = '[url='+meta+']'
	print(leftsidetag)
	const rightsidetag = '[/url]'
	#selectedCharacterIndx = len(text)-1
	#selectedCharacterIndx = 1
	print(selectedCharacterIndx,' ',len(text))
	# get left side indx, if its a space or \n
	var leftsidecharacterindx = 0
	for i in range(1,selectedCharacterIndx):
		if selectedCharacterIndx - i < 0:
			break
		if text[selectedCharacterIndx-i] in [' ', '\n']:
			leftsidecharacterindx = selectedCharacterIndx-i+1
			break
		
	# get right side indx, if its a space or \n
	var rightsidecharacterindx = 0
	for i in range(selectedCharacterIndx,len(text)):
		if i > len(text) - 1:
			break
		if text[i] in [' ','\n']:
			rightsidecharacterindx = i
			break
			
	if selectedCharacterIndx == len(text) -1:
		self.append_text(rightsidetag)
	else:
		text= text.insert(rightsidecharacterindx,rightsidetag)

		
	text = text.insert(leftsidecharacterindx,leftsidetag)
	
	print('ran ',leftsidecharacterindx,',',rightsidecharacterindx)


func clickedMeta(meta):
	secretClicked(meta)

func secretClicked(meta:String):
	var p = get_parent()
	while not p is Website:
		p = p.get_parent()
	var web:Website = p
	web.foundSecret(meta)

	
func _process(delta: float) -> void:
	pass
		
