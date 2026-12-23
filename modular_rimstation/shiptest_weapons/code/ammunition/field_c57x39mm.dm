/obj/item/ammo_casing/shiptest/c57x39mm
	name = "5.7x39mm bullet casing"
	desc = "A 5.7x39mm bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "rifle-steel"
	caliber = "Shiptest 5.7x39mm"
	projectile_type = /obj/projectile/bullet/shiptest/c57x39mm
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c57x39mm

/obj/projectile/bullet/shiptest/c57x39mm
	name = "5.7x39mm bullet"
	damage = 20
	armour_penetration = 10
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	stamina = 0
	// Shiptest uses deciseconds per tile. Rimstation uses tiles per decisecond.
	speed = 1 / 0.3

/obj/item/ammo_box/magazine/shiptest_stack/c57x39mm
	name = "handful of 5.7x39mm rounds"
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "rifle-steel"
	ammo_type = /obj/item/ammo_casing/shiptest/c57x39mm
	max_ammo = 20
	custom_materials = list(/datum/material/iron = 20 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/c57x39mm/ap
	name = "5.7x39mm armor piercing bullet casing"
	desc = "A 5.7x39mm armour-piercing bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "rifle-steel-ap"
	caliber = "Shiptest 5.7x39mm"
	projectile_type = /obj/projectile/bullet/shiptest/c57x39mm/ap
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c57x39mm/ap

/obj/projectile/bullet/shiptest/c57x39mm/ap
	name = "5.7x39mm armor piercing bullet"
	damage = 19
	armour_penetration = 30
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.25

/obj/item/ammo_box/magazine/shiptest_stack/c57x39mm/ap
	name = "handful of 5.7x39mm armor piercing rounds"
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "rifle-steel-ap"
	ammo_type = /obj/item/ammo_casing/shiptest/c57x39mm/ap
	max_ammo = 20
	custom_materials = list(/datum/material/iron = 20 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/c57x39mm/hp
	name = "5.7x39mm hollow point bullet casing"
	desc = "A 5.7x39mm armour-piercing bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "rifle-steel-hollow"
	caliber = "Shiptest 5.7x39mm"
	projectile_type = /obj/projectile/bullet/shiptest/c57x39mm/hp
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c57x39mm/hp

/obj/projectile/bullet/shiptest/c57x39mm/hp
	name = "5.7x39mm hollow point bullet"
	damage = 30
	armour_penetration = -10
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.35

/obj/item/ammo_box/magazine/shiptest_stack/c57x39mm/hp
	name = "handful of 5.7x39mm hollow point rounds"
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "rifle-steel-hollow"
	ammo_type = /obj/item/ammo_casing/shiptest/c57x39mm/hp
	max_ammo = 20
	custom_materials = list(/datum/material/iron = 20 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/c57x39mm/rubber
	name = "5.7x39mm rubber bullet casing"
	desc = "A 5.7x39mm rubber bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "rifle-steel-rubber"
	caliber = "Shiptest 5.7x39mm"
	projectile_type = /obj/projectile/bullet/shiptest/c57x39mm/rubber
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c57x39mm/rubber

/obj/projectile/bullet/shiptest/c57x39mm/rubber
	name = "5.7x39mm rubber bullet"
	damage = 5
	armour_penetration = 10
	stamina = 20
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.4

/obj/item/ammo_box/magazine/shiptest_stack/c57x39mm/rubber
	name = "handful of 5.7x39mm rubber rounds"
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "rifle-steel-rubber"
	ammo_type = /obj/item/ammo_casing/shiptest/c57x39mm/rubber
	max_ammo = 20
	custom_materials = list(/datum/material/iron = 20 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/c57x39mm/update_icon_state()
	. = ..()
	icon_state = loaded_projectile ? initial(icon_state) : "rifle-steel-empty"

/obj/item/storage/box/shiptest_field_ammo/c57x39
	name = "box of 5.7x39mm ammo"
	desc = "A box of standard 5.7x39mm ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_ammo_boxes.dmi'
	icon_state = "57x39mmbox"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c57x39mm
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/c57x39/ap
	name = "box of 5.7x39mm AP ammo"
	desc = "A box of standard 5.7x39mm AP ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_ammo_boxes.dmi'
	icon_state = "57x39mmbox-ap"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c57x39mm/ap
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/c57x39/hp
	name = "box of 5.7x39mm HP ammo"
	desc = "A box of standard 5.7x39mm HP ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_ammo_boxes.dmi'
	icon_state = "57x39mmbox-hp"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c57x39mm/hp
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/c57x39/rubber
	name = "box of 5.7x39mm rubber ammo"
	desc = "A box of standard 5.7x39mm rubber ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_ammo_boxes.dmi'
	icon_state = "57x39mmbox-rubbershot"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c57x39mm/rubber
	stack_count = 4
