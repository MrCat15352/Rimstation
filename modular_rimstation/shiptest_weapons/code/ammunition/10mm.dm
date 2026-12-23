/obj/item/ammo_casing/shiptest/c10mm
	name = "10mm bullet casing"
	icon_state = "pistol-brass"
	projectile_type = /obj/projectile/bullet/shiptest/c10mm
	icon = 'modular_rimstation/shiptest_weapons/icons/22lr_casings.dmi'
	caliber = "Shiptest 10mm"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c10mm

/obj/projectile/bullet/shiptest/c10mm
	name = "10mm bullet"
	damage = 25
	armour_penetration = -20
	stamina = 0
	// Shiptest uses deciseconds per tile. Rimstation uses tiles per decisecond.
	speed = 1 / 0.4

/obj/item/ammo_box/magazine/shiptest_stack/c10mm
	name = "handful of 10mm rounds"
	icon_state = "pistol-brass"
	ammo_type = /obj/item/ammo_casing/shiptest/c10mm
	icon = 'modular_rimstation/shiptest_weapons/icons/22lr_casings.dmi'
	max_ammo = 15
	custom_materials = list(/datum/material/iron = 15 * SMALL_MATERIAL_AMOUNT)

/obj/item/storage/box/shiptest_c10mm
	name = "box of 10mm ammo"
	desc = "A box of 10mm ammunition."
	icon_state = "10mmbox"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c10mm
	parent_type = /obj/item/storage/box/shiptest_c22lr
	icon = 'modular_rimstation/shiptest_weapons/icons/production_ammo_boxes.dmi'

/obj/item/ammo_casing/shiptest/c10mm/surplus
	name = "10mm surplus bullet casing"
	icon_state = "pistol-brass-surplus"
	projectile_type = /obj/projectile/bullet/shiptest/c10mm/surplus
	wear_modifier = 2

/obj/projectile/bullet/shiptest/c10mm/surplus
	name = "10mm surplus bullet"
	damage = 25
	armour_penetration = -20
	stamina = 0
	speed = 1 / 0.45

/obj/item/ammo_box/magazine/shiptest_stack/c10mm/surplus
	name = "handful of 10mm surplus rounds"
	icon_state = "pistol-brass-surplus"
	ammo_type = /obj/item/ammo_casing/shiptest/c10mm/surplus

/obj/item/storage/box/shiptest_c10mm/surplus
	name = "box of 10mm surplus ammo"
	desc = "A box of 10mm surplus ammunition."
	icon_state = "10mmbox-surplus"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c10mm/surplus

/obj/item/ammo_casing/shiptest/c10mm/ap
	name = "10mm AP bullet casing"
	icon_state = "pistol-brass-ap"
	projectile_type = /obj/projectile/bullet/shiptest/c10mm/ap

/obj/projectile/bullet/shiptest/c10mm/ap
	name = "10mm AP bullet"
	damage = 23
	armour_penetration = 10
	stamina = 0
	speed = 1 / 0.35

/obj/item/ammo_box/magazine/shiptest_stack/c10mm/ap
	name = "handful of 10mm AP rounds"
	icon_state = "pistol-brass-ap"
	ammo_type = /obj/item/ammo_casing/shiptest/c10mm/ap

/obj/item/storage/box/shiptest_c10mm/ap
	name = "box of 10mm AP ammo"
	desc = "A box of 10mm AP ammunition."
	icon_state = "10mmbox-ap"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c10mm/ap

/obj/item/ammo_casing/shiptest/c10mm/hp
	name = "10mm HP bullet casing"
	icon_state = "pistol-brass-hollow"
	projectile_type = /obj/projectile/bullet/shiptest/c10mm/hp

/obj/projectile/bullet/shiptest/c10mm/hp
	name = "10mm HP bullet"
	damage = 35
	armour_penetration = -30
	stamina = 0
	speed = 1 / 0.45

/obj/item/ammo_box/magazine/shiptest_stack/c10mm/hp
	name = "handful of 10mm HP rounds"
	icon_state = "pistol-brass-hollow"
	ammo_type = /obj/item/ammo_casing/shiptest/c10mm/hp

/obj/item/storage/box/shiptest_c10mm/hp
	name = "box of 10mm HP ammo"
	desc = "A box of 10mm HP ammunition."
	icon_state = "10mmbox-hp"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c10mm/hp

/obj/item/ammo_casing/shiptest/c10mm/rubber
	name = "10mm rubber bullet casing"
	icon_state = "pistol-brass-rubber"
	projectile_type = /obj/projectile/bullet/shiptest/c10mm/rubber

/obj/projectile/bullet/shiptest/c10mm/rubber
	name = "10mm rubber bullet"
	damage = 7
	armour_penetration = -30
	stamina = 35
	speed = 1 / 0.5

/obj/item/ammo_box/magazine/shiptest_stack/c10mm/rubber
	name = "handful of 10mm rubber rounds"
	icon_state = "pistol-brass-rubber"
	ammo_type = /obj/item/ammo_casing/shiptest/c10mm/rubber

/obj/item/storage/box/shiptest_c10mm/rubber
	name = "box of 10mm rubber ammo"
	desc = "A box of 10mm rubber ammunition."
	icon_state = "10mmbox-rubbershot"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c10mm/rubber

/obj/item/ammo_casing/shiptest/c10mm/update_icon_state()
	. = ..()
	icon_state = loaded_projectile ? initial(icon_state) : "pistol-brass-empty"
