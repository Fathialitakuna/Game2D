extends Area2D
signal hit()

@export var speed = 400.0 #@export agar bisa di sett dari sidebar
var screen_size

func _ready() -> void:
	screen_size = get_viewport_rect().size #tampilan screen saat ready
	hide() #sembunyikan char

func _process(delta: float) -> void: #delta untuk membaca code di dalamnya per sepersekian detik
	var velocity = Vector2.ZERO #velocity adalah kecepatan, vector adalah char kita. ini berarti kecepatan char
	if Input.is_action_pressed("jalan_kanan"):
		velocity.x += 1 #jika tombol "jalan kanan" alias button D ditekan maka posisi char bertambah 1x
	if Input.is_action_pressed("jalan_kiri"):
		velocity.x -= 1 #jika tombol "jalan kiri" alias button A ditekan maka posisi char berkurang 1x
	if Input.is_action_pressed("jalan_bawah"):
		velocity.y += 1 #jika tombol "jalan bawah" alias button S ditekan maka posisi char bertambah 1y
	if Input.is_action_pressed("jalan_atas"):
		velocity.y -= 1 #jika tombol "jalan atas" alias button W ditekan maka posisi char berkurangz 1y
	
	if velocity.length() > 0:
		velocity = velocity.normalized() * speed
		$AnimatedSprite2D.play() #velocity itu kecepatan, nah disini kan 0, tapi ketika diklik kanan, kiri, atas, bawah velocitynya nambah jadi lebih dari 0
	else:
		$AnimatedSprite2D.stop() #else, kalo gaada action klik tombol kanan, kiri, atas, bawah maka char stop (ga gerak kemana mana)
		
	position += velocity * delta
	position = position.clamp(Vector2.ZERO, screen_size)
	
	if velocity.x != 0:
		$AnimatedSprite2D.animation = "walk"
		#jika x tidak sama dengan 0 (tombol A "jalan kiri" atau D "jalan kanan" ditekan) berarti kita menjalankan animasi walk
		$AnimatedSprite2D.flip_h = velocity.x < 0
	elif velocity.y != 0: #kalau velocity.x bukan tidak sama dengan 0 (velocity.x itu 0) maka jalankan animasi up
		$AnimatedSprite2D.animation = "up"
		$AnimatedSprite2D.flip_v = velocity.y > 0 #velocity y lebih dari 0


func _on_body_entered(body: Node2D) -> void:
	hide() #jika char terkena musuh maka char di hide/ disembunyikan berarti mati atau menghilang
	hit.emit()
	$CollisionShape2D.set_deferred("disabled", true) #ini kode agar ketika musuh hit player kita ga cuma hilangin playernya tapi kita nonaktifkan colision atau hitboxnya
	#biar pas char kita kena musuh colision/hitbox kena lalu char player menghilang sementara dan HP dikurangi, setelah itu baru char player muncul lagi
	
