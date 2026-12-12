/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/himehabu
	name = "PC-81 \"Himehabu\""
	desc = "An astonishingly compact machine pistol firing ultra-light projectiles, designed to be as small and concealable as possible while remaining a credible threat at very close range. Armor penetration is practically non-existent. Chambered in .22."
	icon = 'modular_rimstation/shiptest_weapons/icons/himehabu.dmi'
	icon_state = "himehabu"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/scarborough_left.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/scarborough_right.dmi'
	inhand_icon_state = "sa_generic"
	w_class = WEIGHT_CLASS_TINY
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_c22lr/himehabu
	grip_slowdown = 0
	wielded_spread = 0
	can_suppress = TRUE
	suppressor_x_offset = 0
	suppressor_y_offset = 0
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/himehabu.ogg'
	suppressed_sound = 'modular_rimstation/shiptest_weapons/sound/shot_suppressed.ogg'
	load_sound = 'modular_rimstation/shiptest_weapons/sound/mag_insert_alt.ogg'
	load_empty_sound = 'modular_rimstation/shiptest_weapons/sound/mag_insert_alt.ogg'
	eject_sound = 'modular_rimstation/shiptest_weapons/sound/mag_release_alt.ogg'
	eject_empty_sound = 'modular_rimstation/shiptest_weapons/sound/mag_release_alt.ogg'
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/rack_small.ogg'
	lock_back_sound = 'modular_rimstation/shiptest_weapons/sound/lock_small.ogg'
	bolt_drop_sound = 'modular_rimstation/shiptest_weapons/sound/drop_small.ogg'

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/himehabu/no_mag
	spawnwithmagazine = FALSE

/obj/item/storage/toolbox/guncase/shiptest_disposable
	name = "pistol case"
	desc = "A large box designed for holding pistols and magazines safely."
	icon = 'modular_rimstation/shiptest_weapons/icons/guncase.dmi'
	icon_state = "guncase"
	storage_type = /datum/storage/toolbox/guncase/shiptest_pistol

/obj/item/storage/toolbox/guncase/shiptest_disposable/PopulateContents()
	new /obj/item/gun/ballistic/automatic/pistol/shiptest_disposable(src)
	new /obj/item/gun/ballistic/automatic/pistol/shiptest_disposable(src)

/obj/item/storage/toolbox/guncase/shiptest_himehabu
	name = "gun case"
	desc = "A large box designed for holding firearms and magazines safely."
	icon = 'modular_rimstation/shiptest_weapons/icons/guncase.dmi'
	icon_state = "guncase"
	storage_type = /datum/storage/toolbox/guncase/shiptest

/obj/item/storage/toolbox/guncase/shiptest_himehabu/PopulateContents()
	new /obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/himehabu/no_mag(src)
	for(var/magazine_number in 1 to 2)
		new /obj/item/ammo_box/magazine/shiptest_c22lr/himehabu/empty(src)

/datum/storage/toolbox/guncase/shiptest
	max_slots = 10
	max_total_storage = 10 * WEIGHT_CLASS_BULKY

/datum/storage/toolbox/guncase/shiptest/New(atom/parent, max_slots, max_specific_storage, max_total_storage, rustle_sound, remove_rustle_sound)
	. = ..()
	set_holdable(list(/obj/item/gun, /obj/item/ammo_box, /obj/item/stock_parts/power_store/cell))

/datum/storage/toolbox/guncase/shiptest_pistol
	parent_type = /datum/storage/toolbox/guncase/shiptest
	max_slots = 8
	max_specific_storage = WEIGHT_CLASS_NORMAL
	max_total_storage = 8 * WEIGHT_CLASS_NORMAL
