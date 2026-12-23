/obj/item/ammo_casing/shiptest
	abstract_type = /obj/item/ammo_casing/shiptest
	/// A loose round can be combined into the corresponding ammunition stack.
	var/stack_type
	var/wear_modifier = 1

// Shiptest depicts a live round without Rimstation's "-live" suffix.
/obj/item/ammo_casing/shiptest/update_icon_state()
	. = ..()
	if(loaded_projectile && !icon_exists(icon, icon_state))
		icon_state = initial(icon_state)

/obj/item/ammo_casing/shiptest_c22lr
	parent_type = /obj/item/ammo_casing/shiptest
	name = ".22 LR bullet casing"
	icon = 'modular_rimstation/shiptest_weapons/icons/22lr_casings.dmi'
	icon_state = "pistol-brass"
	caliber = "22lr"
	projectile_type = /obj/projectile/bullet/shiptest/c22lr
	stack_type = /obj/item/ammo_box/magazine/shiptest_c22lr_stack

/obj/item/ammo_casing/shiptest_c22lr/update_icon_state()
	. = ..()
	icon_state = loaded_projectile ? initial(icon_state) : "pistol-brass-empty"

/obj/item/ammo_casing/shiptest_c22lr/surplus
	name = ".22 LR surplus bullet casing"
	icon_state = "pistol-brass-surplus"
	projectile_type = /obj/projectile/bullet/shiptest/c22lr/surplus
	wear_modifier = 2

/obj/item/ammo_casing/shiptest_c22lr/hp
	name = ".22 LR HP bullet casing"
	desc = "A .22 LR bullet HP casing."
	icon_state = "pistol-brass-hollow"
	projectile_type = /obj/projectile/bullet/shiptest/c22lr/hp

/obj/item/ammo_casing/shiptest_c22lr/ap
	name = ".22 LR AP bullet casing"
	desc = "A .22 LR bullet casing."
	icon_state = "pistol-brass-ap"
	projectile_type = /obj/projectile/bullet/shiptest/c22lr/ap

/obj/item/ammo_casing/shiptest_c22lr/rubber
	name = ".22 LR rubber bullet casing"
	desc = "A .22 LR rubber bullet casing."
	icon_state = "pistol-brass-rubber"
	projectile_type = /obj/projectile/bullet/shiptest/c22lr/rubber
