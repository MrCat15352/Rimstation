/obj/item/ammo_casing/shiptest/c9mm
	name = "9mm bullet casing"
	desc = "A 9mm bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/22lr_casings.dmi'
	icon_state = "pistol-brass"
	caliber = "shiptest9mm"
	projectile_type = /obj/projectile/bullet/shiptest/c9mm
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c9mm

/obj/item/ammo_casing/shiptest/c9mm/update_icon_state()
	. = ..()
	icon_state = loaded_projectile ? initial(icon_state) : "pistol-brass-empty"

/obj/item/ammo_casing/shiptest/c9mm/surplus
	name = "9mm surplus bullet casing"
	icon_state = "pistol-brass-surplus"
	projectile_type = /obj/projectile/bullet/shiptest/c9mm/surplus
	wear_modifier = 2

/obj/item/ammo_casing/shiptest/c9mm/ap
	name = "9mm armor-piercing bullet casing"
	icon_state = "pistol-brass-ap"
	projectile_type = /obj/projectile/bullet/shiptest/c9mm/ap

/obj/item/ammo_casing/shiptest/c9mm/hp
	name = "9mm hollow point bullet casing"
	icon_state = "pistol-brass-hollow"
	projectile_type = /obj/projectile/bullet/shiptest/c9mm/hp

/obj/item/ammo_casing/shiptest/c9mm/rubber
	name = "9mm rubber bullet casing"
	icon_state = "pistol-brass-rubber"
	projectile_type = /obj/projectile/bullet/shiptest/c9mm/rubber

/obj/item/ammo_box/magazine/shiptest_stack/c9mm
	name = "handful of 9mm bullet casings"
	ammo_type = /obj/item/ammo_casing/shiptest/c9mm
	max_ammo = 15
	custom_materials = list(/datum/material/iron = 15 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_box/magazine/shiptest_stack/c9mm/surplus
	name = "handful of surplus 9mm bullet casings"
	icon_state = "pistol-brass-surplus"
	ammo_type = /obj/item/ammo_casing/shiptest/c9mm/surplus

/obj/item/ammo_box/magazine/shiptest_stack/c9mm/ap
	name = "handful of AP 9mm bullet casings"
	icon_state = "pistol-brass-ap"
	ammo_type = /obj/item/ammo_casing/shiptest/c9mm/ap

/obj/item/ammo_box/magazine/shiptest_stack/c9mm/hp
	name = "handful of HP 9mm bullet casings"
	icon_state = "pistol-brass-hollow"
	ammo_type = /obj/item/ammo_casing/shiptest/c9mm/hp

/obj/item/ammo_box/magazine/shiptest_stack/c9mm/rubber
	name = "handful of rubber 9mm bullet casings"
	icon_state = "pistol-brass-rubber"
	ammo_type = /obj/item/ammo_casing/shiptest/c9mm/rubber

/obj/item/storage/box/shiptest_c9mm
	parent_type = /obj/item/storage/box/shiptest_c22lr
	name = "box of 9mm ammo"
	desc = "A box of standard 9mm ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/9mm_boxes.dmi'
	icon_state = "9mmbox"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c9mm

/obj/item/storage/box/shiptest_c9mm/surplus
	name = "box of surplus 9mm ammo"
	desc = "A box of low-quality 9mm ammo."
	icon_state = "9mmbox-surplus"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c9mm/surplus

/obj/item/storage/box/shiptest_c9mm/ap
	name = "box of AP 9mm ammo"
	desc = "A box of 9mm armor-piercing ammo."
	icon_state = "9mmbox-ap"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c9mm/ap

/obj/item/storage/box/shiptest_c9mm/hp
	name = "box of HP 9mm ammo"
	desc = "A box of 9mm hollow point ammo."
	icon_state = "9mmbox-hp"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c9mm/hp

/obj/item/storage/box/shiptest_c9mm/rubber
	name = "box of rubber 9mm ammo"
	desc = "A box of 9mm rubbershot ammo."
	icon_state = "9mmbox-rubbershot"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c9mm/rubber
