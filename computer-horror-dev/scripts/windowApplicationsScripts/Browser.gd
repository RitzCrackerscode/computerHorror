extends Panel


@onready var line_edit: LineEdit = $VBoxContainer/Panel/HBoxContainer/LineEdit


@onready var black: Panel = $VBoxContainer/Panel/HBoxContainer/LineEdit/Black
@onready var blue__loading_: Panel = $"VBoxContainer/Panel/HBoxContainer/LineEdit/Black/Blue (Loading)"
@onready var loadingtimer: Timer = $VBoxContainer/Panel/HBoxContainer/LineEdit/Loadingtimer
@onready var window: ComputerWindow = $"../.."
@onready var websiteviewport: Control = $VBoxContainer/Websiteviewport

@export var startpage: Website

const PrefixLink = 'http://'
const suffixLink = '.com'


func linkSubmittedSearchBar(subbmitedText):
	var link = subbmitedText
	line_edit.text = link
	line_edit.release_focus()
	print('link: ', link)
	var seconds= 2.0
	const frames = 300.0
	blue__loading_.size.x = 0
	blue__loading_.visible = true
	loadingtimer.wait_time = seconds/frames
	var targetsize
	for i in range(frames):
		targetsize = black.size
		blue__loading_.size.x = targetsize.x * i/frames
		await loadingtimer.timeout
		if line_edit.has_focus():
			break
	var linkLoaded = false
	if not line_edit.has_focus(): #successfully loaded
		linkLoaded = true
	loadingtimer.autostart = false
	blue__loading_.visible = false
	print('linkedloaded: ',linkLoaded)
	if linkLoaded:
		var target = null
		for i in websiteviewport.get_children():
			if PrefixLink + i.link + suffixLink == line_edit.text:
				target = i
		if target:
			for i in websiteviewport.get_children():
				i.visible = (i ==target) 
		
func redirect(domainName:String):
	linkSubmittedSearchBar(PrefixLink+domainName+suffixLink)		

func resetBrowser():
	line_edit.clear()
	for i in websiteviewport.get_children():
		i.visible = (i == startpage)
	
func openNewApplication(sentwindow):
	if sentwindow == window:
		resetBrowser()


func _ready() -> void:
	line_edit.text_submitted.connect(linkSubmittedSearchBar)
	blue__loading_.visible = false
	SignalBus.openNewApplication.connect(openNewApplication)
	SignalBus.websiteRedirect.connect(redirect)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#print(text_edit.get_word_at_pos(get_local_mouse_position()))
	pass
