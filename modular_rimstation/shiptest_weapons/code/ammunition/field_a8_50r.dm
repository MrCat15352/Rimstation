/obj/item/ammo_casing/shiptest/a8_50r
	name = "8x50mmR bullet casing"
	desc = "A 8x50mmR bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "rifle-brass"
	caliber = "Shiptest 8x50mmR"
	projectile_type = /obj/projectile/bullet/shiptest/a8_50r
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a8_50r

/obj/projectile/bullet/shiptest/a8_50r
	name = "8x50mmR bullet"
	damage = 37
	armour_penetration = 30
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	stamina = 0
	// Shiptest uses deciseconds per tile. Rimstation uses tiles per decisecond.
	speed = 1 / 0.3

/obj/item/ammo_box/magazine/shiptest_stack/a8_50r
	name = "handful of 8x50mmR rounds"
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "rifle-brass"
	ammo_type = /obj/item/ammo_casing/shiptest/a8_50r
	max_ammo = 10
	custom_materials = list(/datum/material/iron = 10 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/a8_50r/hp
	name = "8x50mmR hollow point bullet casing"
	desc = "A 8x50mmR hollow point bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "rifle-brass-hollow"
	caliber = "Shiptest 8x50mmR"
	projectile_type = /obj/projectile/bullet/shiptest/a8_50r/hp
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a8_50r/hp

/obj/projectile/bullet/shiptest/a8_50r/hp
	name = "8x50mmR hollow point bullet"
	damage = 50
	armour_penetration = 10
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.35

/obj/item/ammo_box/magazine/shiptest_stack/a8_50r/hp
	name = "handful of 8x50mmR hollow point rounds"
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "rifle-brass-hollow"
	ammo_type = /obj/item/ammo_casing/shiptest/a8_50r/hp
	max_ammo = 10
	custom_materials = list(/datum/material/iron = 10 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/a8_50r/match
	name = "8x50mmR match bullet casing"
	desc = "A 8x50mmR hollow point bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "rifle-brass-ap"
	caliber = "Shiptest 8x50mmR"
	projectile_type = /obj/projectile/bullet/shiptest/a8_50r/match
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a8_50r/match

/obj/projectile/bullet/shiptest/a8_50r/match
	name = "8x50mmR match bullet"
	damage = 40
	armour_penetration = 27
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 4
	ricochet_chance = 80
	ricochet_auto_aim_angle = 40
	ricochet_incidence_leeway = 50
	ricochet_decay_damage = 1
	speed = 1 / 0.25

/obj/item/ammo_box/magazine/shiptest_stack/a8_50r/match
	name = "handful of 8x50mmR match rounds"
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "rifle-brass-ap"
	ammo_type = /obj/item/ammo_casing/shiptest/a8_50r/match
	max_ammo = 10
	custom_materials = list(/datum/material/iron = 10 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/a8_50r/trac
	name = "8x50mmR tracker casing"
	desc = "A 8x50mmR tracker casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "rifle-brass-trac"
	caliber = "Shiptest 8x50mmR"
	projectile_type = /obj/projectile/bullet/shiptest/a8_50r/trac
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a8_50r/trac

/obj/projectile/bullet/shiptest/a8_50r/trac
	name = "8x50mmR bullet"
	damage = 10
	armour_penetration = 0
	wound_bonus = -10
	embed_falloff_tile = 0
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	shrapnel_type = /obj/item/shrapnel/bullet/shiptest_tracker/a8_50r
	embed_type = /datum/embedding/bullet/shiptest_tracker
	speed = 1 / 0.3

/obj/item/ammo_box/magazine/shiptest_stack/a8_50r/trac
	name = "handful of 8x50mmR tracker casing"
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "rifle-brass-trac"
	ammo_type = /obj/item/ammo_casing/shiptest/a8_50r/trac
	max_ammo = 10
	custom_materials = list(/datum/material/iron = 10 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/a8_50r/update_icon_state()
	. = ..()
	icon_state = loaded_projectile ? initial(icon_state) : "rifle-brass-empty"

/obj/item/storage/box/shiptest_field_ammo/a8_50r
	name = "box of 8x50mm ammo"
	desc = "A box of standard 8x50mm ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_ammo_boxes.dmi'
	icon_state = "8x50mmbox"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a8_50r
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a8_50r/hp
	name = "box of HP 8x50mm ammo"
	desc = "A box of hollow point 8x50mm ammo, designed to cause massive damage at the cost of armor penetration."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_ammo_boxes.dmi'
	icon_state = "8x50mmbox-hp"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a8_50r/hp
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a8_50r/match
	name = "box of 8x50mm match ammo"
	desc = "A box of standard 8x50mm ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_ammo_boxes.dmi'
	icon_state = "8x50mmbox-match"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a8_50r/match
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a8_50r/trac
	name = "box of 8x50mm trac ammo"
	desc = "A box of 8x50mm trackers."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_ammo_boxes.dmi'
	icon_state = "8x50mmbox-trac"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a8_50r/trac
	stack_count = 3
