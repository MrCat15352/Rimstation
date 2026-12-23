/obj/item/ammo_casing/shiptest/a308
	name = ".308 bullet casing"
	desc = "A .308 bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "rifle-brass"
	caliber = "Shiptest .308"
	projectile_type = /obj/projectile/bullet/shiptest/a308
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a308

/obj/projectile/bullet/shiptest/a308
	name = ".308"
	damage = 30
	armour_penetration = 40
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	stamina = 0
	// Shiptest uses deciseconds per tile. Rimstation uses tiles per decisecond.
	speed = 1 / 0.3

/obj/item/ammo_box/magazine/shiptest_stack/a308
	name = "handful of .308 rounds"
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "rifle-brass"
	ammo_type = /obj/item/ammo_casing/shiptest/a308
	max_ammo = 10
	custom_materials = list(/datum/material/iron = 10 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/a308/ap
	name = ".308 AP bullet casing"
	desc = "A .308 AP bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "rifle-brass-ap"
	caliber = "Shiptest .308"
	projectile_type = /obj/projectile/bullet/shiptest/a308/ap
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a308/ap

/obj/projectile/bullet/shiptest/a308/ap
	name = ".308 armor piercing bullet"
	damage = 28
	armour_penetration = 60
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.25

/obj/item/ammo_box/magazine/shiptest_stack/a308/ap
	name = "handful of .308 AP rounds"
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "rifle-brass-ap"
	ammo_type = /obj/item/ammo_casing/shiptest/a308/ap
	max_ammo = 10
	custom_materials = list(/datum/material/iron = 10 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/a308/hp
	name = ".308 HP bullet casing"
	desc = "A .308 HP bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "rifle-brass-hollow"
	caliber = "Shiptest .308"
	projectile_type = /obj/projectile/bullet/shiptest/a308/hp
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a308/hp

/obj/projectile/bullet/shiptest/a308/hp
	name = ".308 hollow point bullet"
	damage = 60
	armour_penetration = -10
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.35

/obj/item/ammo_box/magazine/shiptest_stack/a308/hp
	name = "handful of .308 HP rounds"
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "rifle-brass-hollow"
	ammo_type = /obj/item/ammo_casing/shiptest/a308/hp
	max_ammo = 10
	custom_materials = list(/datum/material/iron = 10 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/a308/rubber
	name = ".308 rubber bullet casing"
	desc = "A .308 rubber bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "rifle-brass-rubber"
	caliber = "Shiptest .308"
	projectile_type = /obj/projectile/bullet/shiptest/a308/rubber
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a308/rubber

/obj/projectile/bullet/shiptest/a308/rubber
	name = ".308 rubber bullet"
	damage = 5
	armour_penetration = -10
	stamina = 38
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.5

/obj/item/ammo_box/magazine/shiptest_stack/a308/rubber
	name = "handful of .308 rubber rounds"
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "rifle-brass-rubber"
	ammo_type = /obj/item/ammo_casing/shiptest/a308/rubber
	max_ammo = 10
	custom_materials = list(/datum/material/iron = 10 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/a308/surplus
	name = ".308 surplus bullet casing"
	desc = "A .308 surplus bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "rifle-brass-surplus"
	caliber = "Shiptest .308"
	projectile_type = /obj/projectile/bullet/shiptest/a308/surplus
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a308/surplus
	wear_modifier = 2

/obj/projectile/bullet/shiptest/a308/surplus
	name = ".308 surplus bullet"
	damage = 28
	armour_penetration = 25
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.3

/obj/item/ammo_box/magazine/shiptest_stack/a308/surplus
	name = "handful of .308 surplus rounds"
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "rifle-brass-surplus"
	ammo_type = /obj/item/ammo_casing/shiptest/a308/surplus
	max_ammo = 10
	custom_materials = list(/datum/material/iron = 10 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/a308/update_icon_state()
	. = ..()
	icon_state = loaded_projectile ? initial(icon_state) : "rifle-brass-empty"

/obj/item/storage/box/shiptest_field_ammo/a308
	name = "box of .308 ammo"
	desc = "A box of standard .308 ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_ammo_boxes.dmi'
	icon_state = "a308box-HP"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a308
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a308/ap
	name = "box of .308 AP ammo"
	desc = "A box of standard .308 AP ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_ammo_boxes.dmi'
	icon_state = "a308box-ap"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a308/ap
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a308/hp
	name = "box of .308 HP ammo"
	desc = "A box of standard .308 HP ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_ammo_boxes.dmi'
	icon_state = "a308box-hp"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a308/hp
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a308/hunterspride
	name = "box of .308 ammo"
	desc = "A box of standard .308 ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_ammo_boxes.dmi'
	icon_state = "a308box"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a308
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a308/inteq
	name = "box of .308 ammo"
	desc = "A box of standard .308 ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_ammo_boxes.dmi'
	icon_state = "a308box"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a308
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a308/rubber
	name = "box of rubber .308 ammo"
	desc = "A box of standard .308 ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_ammo_boxes.dmi'
	icon_state = "a308box-rubbershot"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a308
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a308/surplus
	name = "Коробка бракованных патронов .308"
	desc = "Не очень качественные патроны калибра .308, хуже заводских но все еще годны."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_ammo_boxes.dmi'
	icon_state = "a308box"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a308
	stack_count = 4
