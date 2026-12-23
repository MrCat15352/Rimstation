/obj/item/ammo_casing/shiptest/c46x30mm/bof
	name = "4.6x30mm Bane of Fauna"
	desc = "A 4.6x30mm fauna hunting bullets"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_special_loads_32_32.dmi'
	icon_state = "rifle-brass"
	projectile_type = /obj/projectile/bullet/shiptest_bof
	parent_type = /obj/item/ammo_casing/shiptest/c46x30mm
	base_icon_state = "rifle-brass"

/obj/item/ammo_casing/shiptest/c46x30mm/tesla
	name = "4.6x30mm tesla flux casing"
	desc = "A 4.6x30mm rubber bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_special_loads_32_32.dmi'
	icon_state = "rifle-brass"
	projectile_type = /obj/projectile/energy/tesla/shiptest_explosive
	parent_type = /obj/item/ammo_casing/shiptest/c46x30mm
	base_icon_state = "rifle-brass"

/obj/item/ammo_casing/arrow/shiptest_despawning
	name = "arrow"
	desc = "An arrow made of... something. It's hella sharp."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_special_loads_32_32.dmi'
	icon_state = "arrow"
	projectile_type = /obj/projectile/bullet/arrow
	parent_type = /obj/item/ammo_casing/arrow
	base_icon_state = "arrow"

/obj/item/ammo_casing/shiptest/shrapnel_plasma
	name = "directional plasma burst"
	desc = "I May Have Overreacted"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_special_loads_32_32.dmi'
	icon_state = "pistol-brass"
	projectile_type = /obj/projectile/energy/shiptest_plasmabolt
	parent_type = /obj/item/ammo_casing/caseless/shiptest_static
	base_icon_state = "pistol-brass"

/obj/item/ammo_box/magazine/shiptest_stack/c46x30mm_bof
	name = "4.6×30 mm bof ammunition stack"
	ammo_type = /obj/item/ammo_casing/shiptest/c46x30mm/bof
	max_ammo = 20
	caliber = "Shiptest 4.6x30mm"

/obj/item/ammo_box/magazine/shiptest_stack/c46x30mm_tesla
	name = "4.6×30 mm tesla ammunition stack"
	ammo_type = /obj/item/ammo_casing/shiptest/c46x30mm/tesla
	max_ammo = 20
	caliber = "Shiptest 4.6x30mm"

/obj/item/storage/box/shiptest_field_ammo/c46x30mm_tesla
	name = "box of 4.6×30 mm Tesla rounds"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c46x30mm_tesla
	stack_count = 4

/obj/item/ammo_casing/energy/shiptest/final/csweet
	projectile_type = /obj/projectile/bullet/shiptest_cy_sweet
	e_cost = 70
	delay = 5
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "sweet"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/completion_745711278b_shot.ogg'

/obj/item/ammo_casing/energy/shiptest/final/accelerator_nanotrasen
	projectile_type = /obj/projectile/beam/laser/accelerator/shiptest_nanotrasen
	e_cost = 5000
	delay = 1 SECONDS
	pellets = 1
	variance = 0
	harmful = TRUE
	select_name = "kill"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/lasercannonfire.ogg'

/obj/item/ammo_casing/energy/shiptest/final/laser_shotgun
	projectile_type = /obj/projectile/beam/shiptest_scatter
	e_cost = 1000
	delay = 5
	pellets = 3
	variance = 25
	harmful = TRUE
	select_name = "kill"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/sharplite-fire.ogg'

/obj/item/ammo_casing/energy/shiptest/final/dragnet
	projectile_type = /obj/projectile/energy/shiptest_dragnet
	e_cost = 1000
	delay = 5
	pellets = 6
	variance = 40
	harmful = FALSE
	select_name = "net"
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/sharplite-fire.ogg'

/obj/item/ammo_box/shiptest_shuffler
	name = "ammo shuffler"
	desc = "Default ammo shuffler"

/obj/item/ammo_box/shiptest_shuffler/a12g
	name = "buckshot shuffler"
	desc = "Buckshot magazine with shuffle function. Don't forget your release of liability."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_shuffler_32_32.dmi'
	icon_state = "buckshot_shuffler-0"
	caliber = "Shiptest 12ga"
	max_ammo = 8
	start_empty = TRUE
	multiple_sprites = AMMO_BOX_PER_BULLET
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/buckshot
	base_icon_state = "buckshot_shuffler"
	multiple_sprite_use_base = TRUE

/obj/item/ammo_box/magazine/internal/shiptest_rus357
	parent_type = /obj/item/ammo_box/magazine/internal/cylinder/rus357
	start_empty = TRUE

/obj/machinery/deployable_turret/spotlight/shiptest
	name = "spotlight"
	desc = "While the trigger is held down, this spotlight will dazzle those in range."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_spotlight_32_32.dmi'
	icon_state = "searchlight_off"
	can_buckle = TRUE
	anchored = TRUE
	projectile_type = null
	view_range = 3
	number_of_shots = 1
	cooldown_duration = 0.3 SECONDS
	overheatsound = null
	firesound = null
	light_system = OVERLAY_LIGHT_DIRECTIONAL
	light_color = "#fcffd9"
	light_power = 0
	light_range = 5

/obj/item/shiptest_turret_kit/spotlight
	name = "searchlight kit"
	turret_type = /obj/machinery/deployable_turret/spotlight/shiptest
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_spotlight_32_32.dmi'
	icon_state = "searchlight_off"
