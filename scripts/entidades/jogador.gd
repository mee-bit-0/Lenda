extends CharacterBody2D
@onready var animacao = $AnimatedSprite2D

const SPEED = 100.0
const VIDA_MAX = 10
const SANIDADE_MAX = 10
const SACIEDADE_MAX = 10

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
