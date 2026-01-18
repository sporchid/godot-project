extends Control


@onready var character_portrait = $portrait #the Texture Rect in the scene
@onready var dialogue_textbox = $textbox #the Texture Rect in the scene
@onready var dialogue = $text #the Rich Text Label in the scene


var dialogue_data = {} #the new dialogue dictionary transported here

var dialogue_index = [] #list of dialogue lines
var current_index = 0 #current dialogue line being played

var is_typing = false #is the typewriter effect in play?
var typing_speed = 0.05 #the speed of the typewriter effect

var is_active = false #is the dialogue active?
var skip = false #dialogue skipped?


func _ready():
	Transition.hide()
	
	load_dialogue_data("res://json/dialogue.json")
	
	#start_dialogue("a_whimsical_dream_01")
	
	#start the dialogue in different scenes


#loads the new dialogue dictionary
func load_dialogue_data(path: String):
	var file = FileAccess.open(path, FileAccess.READ)
	if file:
		var content = file.get_as_text()
		dialogue_data = JSON.parse_string(content)
		file.close()
	else:
		print("The dialogue dictionary did not load.")


#starts the dialogue. 
func start_dialogue(dialogue_key: String):
	current_index = 0 #dialogue index starts at 0
	dialogue_index = dialogue_data[dialogue_key] #dialogue key indicates the list of dialogue activated
	is_active = true #dialogue is active
	show_next_line() 


#go to the next line in the dialogue list
func show_next_line():
	if is_typing:
		skip_typewriter_effect()
		return
	
	#the dialogue index will progress here
	if current_index < dialogue_index.size(): #if the dialogue list/index has text...
		var line = dialogue_index[current_index] 
		match_portrait_and_textbox(line["portrait"], line["textbox"]) #texture rects being updated
		typewriter_text(line["text"]) #rich text label being updated
		current_index += 1
	else:
		current_index = 0
		dialogue_index = []
		is_active = false
		
		dialogue_textbox.hide()
		dialogue.hide()
		character_portrait.hide()
		
		print("Dialogue ended")



func match_portrait_and_textbox(ui_portrait: String, ui_textbox: String):
	character_portrait.texture = load(ui_portrait) #the texture rect is being matched to the proper file
	dialogue_textbox.texture = load(ui_textbox) #the texture rect is being matched to the proper file


func skip_typewriter_effect():
	if is_typing:
		skip = true #time to skip the dialogue animation


#the text will progress like a typewriter
func typewriter_text(text_to_display: String):
	if is_typing:
		return
	
	is_typing = true #starting to type
	dialogue.text = "" #starts with no letters
	skip = false #the dialogue isn't skipped by default
	
	for i in range(text_to_display.length()):
		if skip:
			dialogue.text = text_to_display
			break
		
		dialogue.text += text_to_display[i]
		
		await get_tree().create_timer(typing_speed).timeout
	
	await get_tree().process_frame #wait a moment
	is_typing = false


#press button to progress dialogue
func _input(event):
	if event.is_action_pressed("ui_accept"):
		if is_typing:
			skip_typewriter_effect()
		else:
			show_next_line()

