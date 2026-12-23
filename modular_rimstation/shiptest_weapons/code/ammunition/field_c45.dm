/obj/item/ammo_casing/shiptest/c45
	name = ".45 bullet casing"
	desc = "A .45 bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "pistol-steel"
	caliber = "Shiptest .45"
	projectile_type = /obj/projectile/bullet/shiptest/c45
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c45

/obj/projectile/bullet/shiptest/c45
	name = ".45 bullet"
	damage = 25
	armour_penetration = -20
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	stamina = 0
	// Shiptest uses deciseconds per tile. Rimstation uses tiles per decisecond.
	speed = 1 / 0.4

/obj/item/ammo_box/magazine/shiptest_stack/c45
	name = "handful of .45 rounds"
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "pistol-steel"
	ammo_type = /obj/item/ammo_casing/shiptest/c45
	max_ammo = 7
	custom_materials = list(/datum/material/iron = 7 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/c45/ap
	name = ".45 armor-piercing bullet casing"
	desc = "A .45 armor-piercing bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "pistol-steel-ap"
	caliber = "Shiptest .45"
	projectile_type = /obj/projectile/bullet/shiptest/c45/ap
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c45/ap

/obj/projectile/bullet/shiptest/c45/ap
	name = ".45 armor-piercing bullet"
	damage = 22
	armour_penetration = 10
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.35

/obj/item/ammo_box/magazine/shiptest_stack/c45/ap
	name = "handful of .45 armor-piercing rounds"
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "pistol-steel-ap"
	ammo_type = /obj/item/ammo_casing/shiptest/c45/ap
	max_ammo = 7
	custom_materials = list(/datum/material/iron = 7 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/c45/hp
	name = ".45 hollow point bullet casing"
	desc = "A .45 hollow point bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "pistol-steel-hollow"
	caliber = "Shiptest .45"
	projectile_type = /obj/projectile/bullet/shiptest/c45/hp
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c45/hp

/obj/projectile/bullet/shiptest/c45/hp
	name = ".45 hollow point bullet"
	damage = 37
	armour_penetration = -30
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.45

/obj/item/ammo_box/magazine/shiptest_stack/c45/hp
	name = "handful of .45 hollow point rounds"
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "pistol-steel-hollow"
	ammo_type = /obj/item/ammo_casing/shiptest/c45/hp
	max_ammo = 7
	custom_materials = list(/datum/material/iron = 7 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/c45/rubber
	name = ".45 rubber bullet casing"
	desc = "A .45 rubber bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "pistol-steel-rubber"
	caliber = "Shiptest .45"
	projectile_type = /obj/projectile/bullet/shiptest/c45/rubber
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c45/rubber

/obj/projectile/bullet/shiptest/c45/rubber
	name = ".45 rubber bullet"
	damage = 7
	armour_penetration = -30
	stamina = 37
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.5

/obj/item/ammo_box/magazine/shiptest_stack/c45/rubber
	name = "handful of .45 rubber rounds"
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "pistol-steel-rubber"
	ammo_type = /obj/item/ammo_casing/shiptest/c45/rubber
	max_ammo = 7
	custom_materials = list(/datum/material/iron = 7 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/c45/surplus
	name = ".45 surplus bullet casing"
	desc = "A .45 surplus bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "pistol-steel-surplus"
	caliber = "Shiptest .45"
	projectile_type = /obj/projectile/bullet/shiptest/c45/surplus
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c45/surplus
	wear_modifier = 2

/obj/projectile/bullet/shiptest/c45/surplus
	name = ".45 surplus bullet"
	damage = 25
	armour_penetration = -20
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.45

/obj/item/ammo_box/magazine/shiptest_stack/c45/surplus
	name = "handful of .45 surplus rounds"
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "pistol-steel-surplus"
	ammo_type = /obj/item/ammo_casing/shiptest/c45/surplus
	max_ammo = 7
	custom_materials = list(/datum/material/iron = 7 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/c45/update_icon_state()
	. = ..()
	icon_state = loaded_projectile ? initial(icon_state) : "pistol-steel-empty"

/obj/item/storage/box/shiptest_field_ammo/c45_hp
	name = "box of HP .45 ammo"
	desc = "A box of .45 hollow point ammo, designed to cause massive tissue damage at the cost of armor penetration."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_ammo_boxes.dmi'
	icon_state = "45box-hp"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c45/hp
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/c45_rubber
	name = "box of rubbershot .45 ammo"
	desc = "A box of .45 rubbershot ammo, designed to disable targets without causing serious damage."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_ammo_boxes.dmi'
	icon_state = "45box-rubbershot"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c45/rubber
	stack_count = 4
