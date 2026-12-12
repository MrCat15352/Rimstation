/obj/item/ammo_box/magazine/shiptest_disposable
	name = "part of a disposable gun"
	desc = "You ripped out part of the gun, somehow, rendering it unusable. I hope you're happy."
	icon = 'modular_rimstation/shiptest_weapons/icons/disposable_magazine.dmi'
	icon_state = "himehabu_mag-10"
	ammo_type = /obj/item/ammo_casing/shiptest_c22lr
	// Shiptest's disposable feed refuses loose cartridges even if extracted.
	caliber = ".22lr"
	max_ammo = 10
	w_class = WEIGHT_CLASS_TINY

/obj/item/gun/ballistic/automatic/pistol/shiptest_disposable
	parent_type = /obj/item/gun/ballistic/automatic/pistol/shiptest
	name = "disposable gun"
	desc = "An exceedingly flimsy plastic gun that is extremely cheap to produce. You get what you pay for."
	icon = 'modular_rimstation/shiptest_weapons/icons/disposable.dmi'
	icon_state = "disposable"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/disposable_left.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/disposable_right.dmi'
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_disposable
	custom_materials = list(/datum/material/plastic = 2000)
	w_class = WEIGHT_CLASS_NORMAL
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/himehabu.ogg'
	spread = 7
	recoil = 3
	tac_reloads = FALSE
	mag_display = FALSE
	show_bolt_icon = FALSE
	can_suppress = FALSE

/obj/item/gun/ballistic/automatic/pistol/shiptest_disposable/give_gun_safeties()
	return

/obj/item/gun/ballistic/automatic/pistol/shiptest_disposable/insert_magazine(mob/user, obj/item/ammo_box/magazine/AM, display_message = TRUE)
	if(display_message)
		to_chat(user, span_warning("There's no magazine to replace!"))
	return FALSE

/obj/item/gun/ballistic/automatic/pistol/shiptest_disposable/eject_magazine(mob/user, display_message = TRUE, obj/item/ammo_box/magazine/tac_load = null)
	if(display_message)
		to_chat(user, span_warning("There's no magazine to eject!"))
	return FALSE

/datum/design/shiptest_disposable_gun
	name = "Disposable Gun"
	build_type = AUTOLATHE
	materials = list(/datum/material/plastic = 4000)
	build_path = /obj/item/gun/ballistic/automatic/pistol/shiptest_disposable
	category = list(
		RND_CATEGORY_HACKED,
		RND_CATEGORY_WEAPONS + RND_SUBCATEGORY_WEAPONS_RANGED,
	)
	departmental_flags = DEPARTMENT_BITFLAG_SECURITY
