/obj/item/ammo_casing/shiptest/a556_42
	name = "5.56x42mm CLIP bullet casing"
	desc = "A 5.56x42mm CLIP bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/556x42_casings.dmi'
	icon_state = "rifle-brass"
	caliber = "5.56x42mm CLIP"
	projectile_type = /obj/projectile/bullet/shiptest/a556_42
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a556_42

/obj/item/ammo_casing/shiptest/a556_42/update_icon_state()
	. = ..()
	icon_state = loaded_projectile ? initial(icon_state) : "rifle-brass-empty"

/obj/item/ammo_casing/shiptest/a556_42/ap
	name = "5.56x42mm CLIP armor-piercing casing"
	icon_state = "rifle-brass-ap"
	projectile_type = /obj/projectile/bullet/shiptest/a556_42/ap

/obj/item/ammo_casing/shiptest/a556_42/hp
	name = "5.56x42mm CLIP hollow point casing"
	icon_state = "rifle-brass-hollow"
	projectile_type = /obj/projectile/bullet/shiptest/a556_42/hp

/obj/item/ammo_casing/shiptest/a556_42/rubber
	name = "5.56x42mm CLIP rubber casing"
	icon_state = "rifle-brass-rubber"
	projectile_type = /obj/projectile/bullet/shiptest/a556_42/rubber

/obj/item/ammo_box/magazine/shiptest_stack/a556_42
	name = "handful of 5.56x42mm CLIP rounds"
	icon = 'modular_rimstation/shiptest_weapons/icons/556x42_casings.dmi'
	icon_state = "rifle-brass"
	ammo_type = /obj/item/ammo_casing/shiptest/a556_42
	max_ammo = 15
	custom_materials = list(/datum/material/iron = 15 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_box/magazine/shiptest_stack/a556_42/ap
	name = "handful of 5.56x42mm CLIP AP rounds"
	icon_state = "rifle-brass-ap"
	ammo_type = /obj/item/ammo_casing/shiptest/a556_42/ap

/obj/item/ammo_box/magazine/shiptest_stack/a556_42/hp
	name = "handful of 5.56x42mm CLIP HP rounds"
	icon_state = "rifle-brass-hollow"
	ammo_type = /obj/item/ammo_casing/shiptest/a556_42/hp

/obj/item/ammo_box/magazine/shiptest_stack/a556_42/rubber
	name = "handful of 5.56x42mm CLIP rubber rounds"
	icon_state = "rifle-brass-rubber"
	ammo_type = /obj/item/ammo_casing/shiptest/a556_42/rubber

/obj/item/storage/box/shiptest_a556_42
	parent_type = /obj/item/storage/box/shiptest_c22lr
	name = "box of 5.56x42mm CLIP ammo"
	desc = "A box of standard 5.56x42mm CLIP ammunition."
	icon = 'modular_rimstation/shiptest_weapons/icons/556x42_boxes.dmi'
	icon_state = "a556_42box_big"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a556_42

/obj/item/storage/box/shiptest_a556_42/ap
	name = "box of 5.56x42mm CLIP AP ammo"
	desc = "A box of armor-piercing 5.56x42mm CLIP ammunition."
	icon_state = "a556_42box_big-ap"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a556_42/ap

/obj/item/storage/box/shiptest_a556_42/hp
	name = "box of 5.56x42mm CLIP HP ammo"
	desc = "A box of hollow point 5.56x42mm CLIP ammunition."
	icon_state = "a556_42box_big-hp"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a556_42/hp

/obj/projectile/bullet/shiptest/a556_42
	name = "5.56x42mm CLIP bullet"
	damage = 25
	armour_penetration = 20
	wound_bonus = -40
	// Shiptest uses deciseconds per tile. Rimstation uses tiles per decisecond.
	speed = 1 / 0.3

/obj/projectile/bullet/shiptest/a556_42/hp
	name = "5.56x42mm CLIP hollow point bullet"
	damage = 35
	armour_penetration = 10
	speed = 1 / 0.35

/obj/projectile/bullet/shiptest/a556_42/ap
	name = "5.56x42mm CLIP AP bullet"
	damage = 22
	armour_penetration = 40
	speed = 1 / 0.25

/obj/projectile/bullet/shiptest/a556_42/rubber
	name = "5.56x42mm CLIP rubber bullet"
	damage = 5
	stamina = 25
	armour_penetration = 0
	speed = 1 / 0.4
