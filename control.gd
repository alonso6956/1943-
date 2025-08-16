extends Node

@onready var historia_label: Label = $Label
@onready var opciones_container: VBoxContainer = $VBoxContainer

var historia = {}
var escena_actual = "inicio"

func _ready():
	cargar_historia()
	mostrar_escena(escena_actual)
	
func cargar_historia():
	var file = FileAccess.open("res://Data/historia.json", FileAccess.READ)
	var contenido = file.get_as_text()
	historia = JSON.parse_string(contenido)
	if historia == null:
		push_error("Error al cargar historia.json")
		
func mostrar_escena(nombre_escena: String):
	escena_actual = nombre_escena
	var datos = historia[nombre_escena]
	historia_label.text = datos["texto"]
	
	for child in opciones_container.get_children():
		child.queue_free()
		
	for id_opcion in datos["opciones"].keys(): # 'id_opcion' será "examinar", "tocar", etc.
		var datos_opcion = datos["opciones"][id_opcion] # Esto es el diccionario {"texto": "...", "siguiente_escena": "..."}
		var boton = Button.new()
		boton.text = datos_opcion["texto"] # Accede al texto real de la opción
		opciones_container.add_child(boton)
		boton.pressed.connect(func():
			mostrar_escena(datos_opcion["siguiente_escena"]) # Accede a la siguiente escena
		)
