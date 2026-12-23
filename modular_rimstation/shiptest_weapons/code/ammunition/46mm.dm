/obj/item/ammo_casing/shiptest/c46x30mm
	name = "4.6x30mm bullet casing"
	icon_state = "rifle-brass"
	projectile_type = /obj/projectile/bullet/shiptest/c46x30mm
	icon = 'modular_rimstation/shiptest_weapons/icons/46mm_casings.dmi'
	caliber = "Shiptest 4.6x30mm"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c46x30mm

/obj/projectile/bullet/shiptest/c46x30mm
	name = "4.6x30mm bullet"
	damage = 20
	armour_penetration = 10
	stamina = 0
	// Shiptest uses deciseconds per tile. Rimstation uses tiles per decisecond.
	speed = 1 / 0.3
	wound_bonus = -5
	embed_falloff_tile = -4

/obj/item/ammo_box/magazine/shiptest_stack/c46x30mm
	name = "handful of 4.6x30mm rounds"
	icon_state = "rifle-brass"
	ammo_type = /obj/item/ammo_casing/shiptest/c46x30mm
	icon = 'modular_rimstation/shiptest_weapons/icons/46mm_casings.dmi'
	max_ammo = 20
	custom_materials = list(/datum/material/iron = 20 * SMALL_MATERIAL_AMOUNT)

/obj/item/storage/box/shiptest_c46x30mm
	name = "box of 4.6x30mm ammo"
	desc = "A box of 4.6x30mm ammunition."
	icon_state = "46x30mmbox"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c46x30mm
	parent_type = /obj/item/storage/box/shiptest_c22lr
	icon = 'modular_rimstation/shiptest_weapons/icons/production_ammo_boxes.dmi'

/obj/item/ammo_casing/shiptest/c46x30mm/recycled
	name = "4.6x30mm recycled bullet casing"
	icon_state = "rifle-brass-surplus"
	projectile_type = /obj/projectile/bullet/shiptest/c46x30mm/recycled
	wear_modifier = 2

/obj/projectile/bullet/shiptest/c46x30mm/recycled
	name = "4.6x30mm recycled bullet"
	damage = 15
	armour_penetration = 10
	stamina = 0
	speed = 1 / 0.35

/obj/item/ammo_box/magazine/shiptest_stack/c46x30mm/recycled
	name = "handful of 4.6x30mm recycled rounds"
	icon_state = "rifle-brass-surplus"
	ammo_type = /obj/item/ammo_casing/shiptest/c46x30mm/recycled
	max_ammo = 15
	custom_materials = list(/datum/material/iron = 15 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/c46x30mm/ap
	name = "4.6x30mm AP bullet casing"
	icon_state = "rifle-brass-ap"
	projectile_type = /obj/projectile/bullet/shiptest/c46x30mm/ap

/obj/projectile/bullet/shiptest/c46x30mm/ap
	name = "4.6x30mm AP bullet"
	damage = 18
	armour_penetration = 40
	stamina = 0
	speed = 1 / 0.25

/obj/item/ammo_box/magazine/shiptest_stack/c46x30mm/ap
	name = "handful of 4.6x30mm AP rounds"
	icon_state = "rifle-brass-ap"
	ammo_type = /obj/item/ammo_casing/shiptest/c46x30mm/ap

/obj/item/storage/box/shiptest_c46x30mm/ap
	name = "box of 4.6x30mm AP ammo"
	desc = "A box of 4.6x30mm AP ammunition."
	icon_state = "46x30mmbox-ap"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c46x30mm/ap

/obj/item/ammo_casing/shiptest/c46x30mm/hp
	name = "4.6x30mm HP bullet casing"
	icon_state = "rifle-brass-hollow"
	projectile_type = /obj/projectile/bullet/shiptest/c46x30mm/hp

/obj/projectile/bullet/shiptest/c46x30mm/hp
	name = "4.6x30mm HP bullet"
	damage = 30
	armour_penetration = -10
	stamina = 0
	speed = 1 / 0.35

/obj/item/ammo_box/magazine/shiptest_stack/c46x30mm/hp
	name = "handful of 4.6x30mm HP rounds"
	icon_state = "rifle-brass-hollow"
	ammo_type = /obj/item/ammo_casing/shiptest/c46x30mm/hp

/obj/item/storage/box/shiptest_c46x30mm/hp
	name = "box of 4.6x30mm HP ammo"
	desc = "A box of 4.6x30mm HP ammunition."
	icon_state = "46x30mmbox-hp"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c46x30mm/hp

/obj/item/ammo_casing/shiptest/c46x30mm/rubber
	name = "4.6x30mm rubber bullet casing"
	icon_state = "rifle-brass-rubber"
	projectile_type = /obj/projectile/bullet/shiptest/c46x30mm/rubber

/obj/projectile/bullet/shiptest/c46x30mm/rubber
	name = "4.6x30mm rubber bullet"
	damage = 4
	armour_penetration = -10
	stamina = 20
	speed = 1 / 0.4

/obj/item/ammo_box/magazine/shiptest_stack/c46x30mm/rubber
	name = "handful of 4.6x30mm rubber rounds"
	icon_state = "rifle-brass-rubber"
	ammo_type = /obj/item/ammo_casing/shiptest/c46x30mm/rubber

/obj/item/storage/box/shiptest_c46x30mm/rubber
	name = "box of 4.6x30mm rubber ammo"
	desc = "A box of 4.6x30mm rubber ammunition."
	icon_state = "46x30mmbox-rubbershot"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c46x30mm/rubber

/obj/item/ammo_casing/shiptest/c46x30mm/update_icon_state()
	. = ..()
	icon_state = loaded_projectile ? initial(icon_state) : "rifle-brass-empty"
