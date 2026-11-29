extends Node

enum Turno { AMANHECER, DIA, ANOITECER, NOITE }

var turno_atual = Turno.AMANHECER
var hora = 0
var data = 0
signal amanhecendo
signal amanheceu
signal anoitecendo
signal anoiteceu

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	amanheceu.connect(amanhecer)
	amanheceu.connect(dia)
	anoitecendo.connect(anoitecer)
	anoiteceu.connect(noite)

func amanhecer() -> void:
	print("amanhecer")	
func dia() -> void:
	print("dia")
func anoitecer() -> void:
	print("anoitecer")
func noite() -> void:
	print("noite")
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	hora += delta * 1000
	if hora == 24.0:
		hora = 0.0
		data += 1
		
	elif hora >= 18.3:
		turno_atual = Turno.NOITE
		anoiteceu.emit()
		
	elif hora >= 14.3:
		turno_atual = Turno.ANOITECER
		anoitecendo.emit()
		
	elif hora >= 8.3: 
		turno_atual = Turno.DIA
		amanheceu.emit()
		
	elif hora >= 5.0 && hora:
		turno_atual = Turno.AMANHECER
		amanhecendo.emit()
		
	
	# Verificação de turno (saídas teste)
	
	
	
	pass
