extends Node

enum Turno { AMANHECER, DIA, ANOITECER, NOITE }

var turno_atual = Turno.AMANHECER
var hora = 0
var data = 0

var troca_turno: Dictionary [ Turno, float] = {
	Turno.AMANHECER: 5.3,
	Turno.DIA: 8.3,
	Turno.ANOITECER: 16.3,
	Turno.NOITE: 18.3,
}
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

# Saídas para teste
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
		
	elif hora >= troca_turno[Turno.NOITE] && Turno.NOITE != turno_atual:
		turno_atual = Turno.NOITE
		anoiteceu.emit()
		
	elif hora >= troca_turno[Turno.ANOITECER] && Turno.ANOITECER != turno_atual:
		turno_atual = Turno.ANOITECER
		anoitecendo.emit()
		
	elif hora >= troca_turno[Turno.DIA] && Turno.DIA != turno_atual: 
		turno_atual = Turno.DIA
		amanheceu.emit()
		
	elif hora >= troca_turno[Turno.AMANHECER] && Turno.AMANHECER != turno_atual:
		turno_atual = Turno.AMANHECER
		amanhecendo.emit()
		
	pass
