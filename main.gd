extends Node

@export var mob_scene = preload("res://mob.tscn")
var score



func game_over() -> void:
	$HUD.show_game_over() #show properti game over dari HUD karena functionnya ada di hud
	$ScoreTimer.stop()
	$DeathSound.play()
	$Music.stop()

func new_game(): #mulai game baru atau match baru
	score = 0 #score dimulai dari 0
	$Player.get_node("CollisionShape2D").set_deferred("disabled", false)
	$StartTimer.start() #panggil delay untuk fitur start game
	$Player.position = $StartPosition.position
	$Player.show()
	$HUD.update_score(score) #tambah properti update score
	$HUD.show_message("Get Ready") #show text "Get Ready"
	get_tree().call_group("mobs", "queue_free") #untuk menghapus dan meriset mobs di game baru
	$Music.play()


func _on_start_timer_timeout() -> void:
	$MobTimer.start()
	$ScoreTimer.start()


func _on_score_timer_timeout() -> void:
	score += 1
	$HUD.update_score(score)


func _on_mob_timer_timeout() -> void:
	# buat sebuah instance baru dari Mob scene.
	var mob = mob_scene.instantiate()

	# Choose a random location on Path2D.
	var mob_spawn_location = $MobPath/MobSpawnLocation
	mob_spawn_location.progress_ratio = randf()

	#jadi mob ini adalah lokasi spawn locationnya, kode ini buat sett mobnya
	mob.position = mob_spawn_location.position 

	#direction ini untuk mennetukan mobnya ini dari mana mau kemana (mau ke arah mana)
	var direction = mob_spawn_location.rotation + PI / 2 

	#arah mob random
	direction += randf_range(-PI / 4, PI / 4)
	mob.rotation = direction

	# velocity atau kecepatan untuk mob, kecepatannya random
	var velocity = Vector2(randf_range(150.0, 250.0), 0.0)
	mob.linear_velocity = velocity.rotated(direction)

	# Spawn/add mob di scn main
	add_child(mob)
