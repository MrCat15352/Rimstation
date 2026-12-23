/obj/item/gun/ballistic/shotgun/automatic/combat/shiptest
	shiptest_controls = TRUE
	name = "combat shotgun"
	desc = "A semi-automatic shotgun with tactical furniture and six-shell capacity underneath."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_handheld_32_32.dmi'
	icon_state = "cshotgun"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/completion_left_64_64.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/completion_right_64_64.dmi'
	inhand_icon_state = "shotgun_combat"
	inhand_x_dimension = 64
	inhand_y_dimension = 64
	parent_type = /obj/item/gun/ballistic/shotgun/automatic/combat
	accepted_magazine_type = /obj/item/ammo_box/magazine/internal/shot/shiptest_com
	spawn_magazine_type = /obj/item/ammo_box/magazine/internal/shot/shiptest_com
	w_class = WEIGHT_CLASS_BULKY
	force = 10
	throwforce = 5
	fire_delay = 5
	pb_knockback = 2
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/completion_shot.ogg'
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/completion_rack.ogg'
	load_sound = 'modular_rimstation/shiptest_weapons/sound/insert_shell.ogg'
	projectile_damage_multiplier = 1

/obj/item/gun/ballistic/shotgun/automatic/combat/compact/shiptest
	shiptest_controls = TRUE
	name = "compact combat shotgun"
	desc = "A compact version of the semi-automatic combat shotgun. For close encounters."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_handheld_32_32.dmi'
	icon_state = "cshotgunc"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/completion_left_64_64.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/completion_right_64_64.dmi'
	inhand_icon_state = "shotgun_combat"
	inhand_x_dimension = 64
	inhand_y_dimension = 64
	// Compact Rimstation uses a different bolt animation and laser atlas.
	parent_type = /obj/item/gun/ballistic/shotgun/automatic/combat
	worn_icon = null
	worn_icon_state = "cshotgunc"
	accepted_magazine_type = /obj/item/ammo_box/magazine/internal/shot/shiptest_com_compact
	spawn_magazine_type = /obj/item/ammo_box/magazine/internal/shot/shiptest_com_compact
	weapon_weight = WEAPON_MEDIUM
	w_class = WEIGHT_CLASS_NORMAL
	force = 10
	throwforce = 5
	fire_delay = 5
	pb_knockback = 2
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/completion_shot.ogg'
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/completion_rack.ogg'
	load_sound = 'modular_rimstation/shiptest_weapons/sound/insert_shell.ogg'
	projectile_damage_multiplier = 1

/obj/item/gun/ballistic/shotgun/shiptest_pump/negotiator/cycler
	name = "cycler shotgun"
	desc = "An advanced shotgun with two separate magazine tubes, allowing you to quickly toggle between ammo types."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_handheld_48_32.dmi'
	icon_state = "cycler"
	parent_type = /obj/item/gun/ballistic/shotgun/shiptest_pump/negotiator
	w_class = WEIGHT_CLASS_BULKY
	force = 10
	throwforce = 5
	fire_delay = 0.7 SECONDS
	pb_knockback = 2
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/completion_shot.ogg'
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/completion_rack.ogg'
	load_sound = 'modular_rimstation/shiptest_weapons/sound/insert_shell.ogg'

/obj/item/gun/ballistic/shotgun/doublebarrel/presawn/shiptest
	shiptest_controls = TRUE
	name = "double-barreled shotgun"
	desc = "A break action shotgun cut down to the size of a sidearm. While the recoil is even harsher, it offers a lot of power in a very small package. Chambered in 12g."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_handheld_48_32.dmi'
	icon_state = "dshotgun"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/completion_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/completion_right_32_32.dmi'
	inhand_icon_state = "dshotgun_sawn"
	worn_icon = null
	worn_icon_state = "dshotgun_sawn"
	parent_type = /obj/item/gun/ballistic/shotgun/doublebarrel/presawn
	accepted_magazine_type = /obj/item/ammo_box/magazine/internal/shot/shiptest_dual_lethal
	spawn_magazine_type = /obj/item/ammo_box/magazine/internal/shot/shiptest_dual_lethal
	weapon_weight = WEAPON_MEDIUM
	w_class = WEIGHT_CLASS_NORMAL
	force = 10
	throwforce = 5
	fire_delay = 0.7 SECONDS
	burst_size = 2
	burst_delay = 0.05 SECONDS
	pb_knockback = 3
	can_be_sawn_off = TRUE
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/completion_shot.ogg'
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/dbshotgun_break.ogg'
	load_sound = 'modular_rimstation/shiptest_weapons/sound/insert_shell.ogg'

/obj/item/gun/ballistic/shotgun/doublebarrel/shiptest_trabuco
	shiptest_controls = TRUE
	name = "six-barreled \"TRABUCO\" shotgun"
	desc = "Dear fucking god, what the fuck even is this!? The recoil caused by the sheer act of firing this thing would probably kill you, if the gun itself doesn't explode in your face first! Theres a green flag with a blue circle and a yellow diamond around it. Some text in the circle says: \"ORDEM E PROGRESSO.\""
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_handheld_48_32.dmi'
	icon_state = "shotgun_brazil"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/completion_left_64_64.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/completion_right_64_64.dmi'
	inhand_icon_state = "shotgun_qb"
	inhand_x_dimension = 64
	inhand_y_dimension = 64
	parent_type = /obj/item/gun/ballistic/shotgun/doublebarrel
	accepted_magazine_type = /obj/item/ammo_box/magazine/internal/shot/shiptest_sex
	spawn_magazine_type = /obj/item/ammo_box/magazine/internal/shot/shiptest_sex
	weapon_weight = WEAPON_LIGHT
	w_class = WEIGHT_CLASS_BULKY
	force = 15
	throwforce = 5
	fire_delay = 0.7 SECONDS
	burst_size = 6
	burst_delay = 0.04 SECONDS
	pb_knockback = 12
	can_be_sawn_off = FALSE
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/quadfire.ogg'
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/quadrack.ogg'
	load_sound = 'modular_rimstation/shiptest_weapons/sound/quadinsert.ogg'
	recoil = 30
	base_icon_state = "shotgun_brazil"
	worn_icon_state = "dshotgun"

/obj/item/gun/ballistic/shotgun/doublebarrel/shiptest_trabuco/force_of_nature
	name = "Force of Nature"
	desc = "So you have chosen death."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_handheld_48_32.dmi'
	icon_state = "shotgun_e"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/completion_left_64_64.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/completion_right_64_64.dmi'
	inhand_icon_state = "shotgun_qb"
	inhand_x_dimension = 64
	inhand_y_dimension = 64
	parent_type = /obj/item/gun/ballistic/shotgun/doublebarrel/shiptest_trabuco
	accepted_magazine_type = /obj/item/ammo_box/magazine/internal/shot/shiptest_hundred
	spawn_magazine_type = /obj/item/ammo_box/magazine/internal/shot/shiptest_hundred
	weapon_weight = WEAPON_LIGHT
	w_class = WEIGHT_CLASS_BULKY
	force = 15
	throwforce = 5
	fire_delay = 0.01 SECONDS
	burst_size = 100
	burst_delay = 0.04 SECONDS
	pb_knockback = 40
	can_be_sawn_off = FALSE
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/quadfire.ogg'
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/quadrack.ogg'
	load_sound = 'modular_rimstation/shiptest_weapons/sound/quadinsert.ogg'
	recoil = 200
	base_icon_state = "shotgun_e"

/obj/item/gun/ballistic/shotgun/shiptest_underbarrel
	name = "underbarrel ballistic gun"
	desc = "You shouldnt be seeing this."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_handheld_32_32.dmi'
	icon_state = "flatgun"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/completion_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/completion_right_32_32.dmi'
	inhand_icon_state = "shotgun"
	parent_type = /obj/item/gun/ballistic/shotgun
	accepted_magazine_type = /obj/item/ammo_box/magazine/internal/shot/shiptest_underbarrel
	spawn_magazine_type = /obj/item/ammo_box/magazine/internal/shot/shiptest_underbarrel
	w_class = WEIGHT_CLASS_BULKY
	force = 10
	throwforce = 5
	fire_delay = 0.7 SECONDS
	pb_knockback = 2
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/completion_shot.ogg'
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/completion_rack.ogg'
	load_sound = 'modular_rimstation/shiptest_weapons/sound/insert_shell.ogg'
	pinless = TRUE
	abstract_type = /obj/item/gun/ballistic/shotgun/shiptest_underbarrel

/obj/item/gun/ballistic/shotgun/doublebarrel/shiptest_empty
	shiptest_controls = TRUE
	parent_type = /obj/item/gun/ballistic/shotgun/doublebarrel
	spawn_magazine_type = /obj/item/ammo_box/magazine/internal/shot/shiptest_empty

/obj/item/gun/ballistic/shotgun/doublebarrel/presawn/shiptest/shiptest_empty
	parent_type = /obj/item/gun/ballistic/shotgun/doublebarrel/presawn/shiptest
	spawn_magazine_type = /obj/item/ammo_box/magazine/internal/shot/shiptest_dual_lethal/empty

/obj/item/gun/energy/shiptest/particle_debug
	name = "particle acceleration rifle"
	desc = "A basic energy-based gun."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_handheld_32_32.dmi'
	icon_state = "esniper"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "esniper"
	parent_type = /obj/item/gun/energy/shiptest/support/particle_rifle
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/support_infinite
	can_charge = FALSE
	worn_icon_state = "esniper"

/obj/item/gun/energy/shiptest/nanotrasen_standard
	name = "nanotrasen-sharplite gun"
	desc = "A gun that you only use to shoot bad people."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_handheld_48_32.dmi'
	icon_state = "patriot"
	parent_type = /obj/item/gun/energy/shiptest/support/service_egun

/obj/item/gun/energy/shiptest/sharplite_base
	name = "sharplite laser gun"
	desc = "The newest from sharplite! The 'adminhelp if you see this!' Wow! A bit of a disapointment you feel, though."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_handheld_48_32.dmi'
	icon_state = "laser"
	parent_type = /obj/item/gun/energy/shiptest/support/service_egun
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/sharplite
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/sharplite)

/obj/item/gun/energy/shiptest/captain_brazil
	name = "SL X-00 Laser Gun"
	desc = "This is the SL X-00, an antique laser gun, out of production for decades and well beyond anyone's capacity to recreate. It seems all the high quality materials it was once made of are now scratched up and torn. The nuclear power cell has been removed, and the gun will no longer automatically recharge."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_handheld_48_32.dmi'
	icon_state = "capgun_brazil"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_right_32_32.dmi'
	inhand_icon_state = "caplaser"
	parent_type = /obj/item/gun/energy/shiptest/x00
	selfcharge = FALSE

/obj/item/gun/energy/shiptest/hos_brazil
	name = "modified antique laser gun"
	desc = "It's somehow modified to have more firemodes."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_handheld_48_32.dmi'
	icon_state = "capgun_brazil_hos"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_right_32_32.dmi'
	inhand_icon_state = "hoslaserkill0"
	parent_type = /obj/item/gun/energy/shiptest/multiphase

/obj/item/gun/energy/shiptest/hos_brazil/true
	name = "modified antique laser gun"
	desc = "This genuine antique laser gun, modified with an experimental suite of alternative firing modes based on the X-01 MultiPhase Energy Gun, is now truly one of the finest weapons in the frontier."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_handheld_48_32.dmi'
	icon_state = "capgun_hos"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_right_32_32.dmi'
	inhand_icon_state = "hoslaserkill0"
	parent_type = /obj/item/gun/energy/shiptest/hos_brazil
	selfcharge = TRUE

/obj/item/gun/energy/shiptest/yari_brazil
	name = "modified antique laser gun"
	desc = "It's somehow modified to have more firemodes."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_handheld_48_32.dmi'
	icon_state = "capgun_brazil_hos"
	parent_type = /obj/item/gun/energy/shiptest/yari

/obj/item/gun/energy/shiptest/yari_brazil/true
	name = "modified antique laser gun"
	desc = "This genuine antique laser gun, modified with an experimental suite of alternative firing modes based on the X-01 MultiPhase Energy Gun, is now truly one of the finest weapons in the frontier."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_handheld_48_32.dmi'
	icon_state = "capgun_hos"
	parent_type = /obj/item/gun/energy/shiptest/yari_brazil
	selfcharge = TRUE
