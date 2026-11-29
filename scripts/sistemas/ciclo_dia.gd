extends Node

const DURACAO_DIA_S = 2 * 60 # segundos (tempo real)
const H_POR_SEG = 24.0 / DURACAO_DIA_S # horas no jogo / segundos (tempo real)

enum Turno { AMANHECER, DIA, ANOITECER, NOITE }

# hora de inicio do estado em decimal
var troca_turno: Dictionary [Turno, float] = {
	Turno.AMANHECER: 5.5,
	Turno.DIA: 8.5,
	Turno.ANOITECER: 16.5,
	Turno.NOITE: 18.5,
}

var turno_atual 
var hora = troca_turno[Turno.AMANHECER]
var data = 0 # inicia no dia 0

signal amanhecendo
signal amanheceu
signal anoitecendo
signal anoiteceu

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("carregado")
	amanhecendo.connect(amanhecer)
	amanheceu.connect(dia)
	anoitecendo.connect(anoitecer)
	anoiteceu.connect(noite)
	
	print(Engine.get_frames_per_second())
	print(Engine.time_scale)

# Saídas para teste
func amanhecer() -> void:
	print("amanhecer")	
	
func dia() -> void:
	print("dia")
	
func anoitecer() -> void:
	print("anoitecer")

func noite() -> void:
	print("noite")
	
	
# Called every frame. 'delta' is the elapsed time since the previous frame. delta = 0.016
func _process(delta: float) -> void:
	
	hora += H_POR_SEG * delta
	if hora >= 24.0:
		
		hora -= 24.0
		data += 1

	# Confere troca de turno e emite sinal
	elif hora >= troca_turno[Turno.NOITE]:
		if Turno.NOITE != turno_atual: 
			turno_atual = Turno.NOITE
			anoiteceu.emit()
		
	elif hora >= troca_turno[Turno.ANOITECER]:
		if Turno.ANOITECER != turno_atual:
			turno_atual = Turno.ANOITECER
			anoitecendo.emit()
		
	elif hora >= troca_turno[Turno.DIA]:
		if Turno.DIA != turno_atual: 
			turno_atual = Turno.DIA
			amanheceu.emit()
		
	elif hora >= troca_turno[Turno.AMANHECER]:
		if Turno.AMANHECER != turno_atual:
			turno_atual = Turno.AMANHECER
			amanhecendo.emit()
		
	pass
