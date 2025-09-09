extends RigidBody2D

func _ready():
	var mob_types = Array($AnimatedSprite2D.sprite_frames.get_animation_names()) #ini adalah array, sprite_frames berfungsi untuk mengambil data animasi lalu tangkap nama animasi
	$AnimatedSprite2D.animation = mob_types.pick_random() #kode yang bakal ngambil musuh random dari musuh walk, fly, swim itu bakal dimunculin secara random pake kode ini
	$AnimatedSprite2D.play() #play animasi



func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
