extends CharacterBody2D
@onready var animacao = $AnimatedSprite2D
@onready var areainteracao = $AreaInteracao

const SPEED = 100.0
const VIDA_MAX = 10
const SANIDADE_MAX = 10
const SACIEDADE_MAX = 10

var interagiveis = []
var alvo = null

var virado: String = "d"
var anim: String
var vida: int = VIDA_MAX
var sanidade: int = SANIDADE_MAX
@export var saciedade: int = SACIEDADE_MAX

func _physics_process(_delta: float) -> void: #roda todo frame
	#================MOVIMENTO===================
	#Pega input e define vetor direcao
	var direcao = Input.get_vector("andar_esquerda","andar_direita", "andar_cima", "andar_baixo")
	#se apertou pra andar
	if direcao:
		velocity = direcao * SPEED
		#verifica pra onde o caba ta virado
		if abs(direcao.x) > abs(direcao.y):
			virado = "r" if (direcao.x > 0) else "l"	
		else:
			virado = "d" if (direcao.y > 0) else "u"
		#define a animação virada pra direção certa
		anim = virado+"_"+"andar"
	else:
		velocity = Vector2.ZERO
		anim = virado+"_"+"idle"
	
	#=====================VIDA========================
	
	#====================SANIDADE=====================
	
	
	animacao.play(anim)
	#faz mover de acordo com velocity e cuida da colisao
	move_and_slide()
#========================ALVO DA INTERAÇAO=========================
func atualizar_alvo():
	if interagiveis.is_empty():
		alvo = null
	else:
		for interagivel in interagiveis:
			var d = position.distance_to(interagivel.global_position)
			var prox = 100000000000
			if d < prox:
				prox = d
				alvo = interagivel

#===================+INTERAÇAo=======================
func _on_area_interacao_area_entered(area: Area2D) -> void:
	if area is Interagivel:
		interagiveis.append(area)
		atualizar_alvo()
		print(area.name)

func _on_area_interacao_area_exited(area: Area2D) -> void:
	interagiveis.erase(area)
	atualizar_alvo()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("interagir") && is_instance_valid(alvo):
		alvo.interagir()
		atualizar_alvo()
