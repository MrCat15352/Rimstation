/obj/item/ammo_casing/shiptest/a762_40
	name = "7.62x40mm CLIP bullet casing"
	desc = "A 7.62x40mm CLIP bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "rifle-brass"
	caliber = "Shiptest 7.62x40mm"
	projectile_type = /obj/projectile/bullet/shiptest/a762_40
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a762_40

/obj/projectile/bullet/shiptest/a762_40
	name = "7.62x40mm CLIP bullet"
	damage = 30
	armour_penetration = 20
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	stamina = 0
	// Shiptest uses deciseconds per tile. Rimstation uses tiles per decisecond.
	speed = 1 / 0.3

/obj/item/ammo_box/magazine/shiptest_stack/a762_40
	name = "handful of 7.62x40mm CLIP rounds"
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "rifle-brass"
	ammo_type = /obj/item/ammo_casing/shiptest/a762_40
	max_ammo = 15
	custom_materials = list(/datum/material/iron = 15 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/a762_40/ap
	name = "7.62x40mm CLIP AP bullet casing"
	desc = "A 7.62x40mm CLIP AP bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "rifle-brass-ap"
	caliber = "Shiptest 7.62x40mm"
	projectile_type = /obj/projectile/bullet/shiptest/a762_40/ap
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a762_40/ap

/obj/projectile/bullet/shiptest/a762_40/ap
	name = "7.62x40mm CLIP armor piercing bullet"
	damage = 27
	armour_penetration = 40
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.25

/obj/item/ammo_box/magazine/shiptest_stack/a762_40/ap
	name = "handful of 7.62x40mm CLIP AP rounds"
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "rifle-brass-ap"
	ammo_type = /obj/item/ammo_casing/shiptest/a762_40/ap
	max_ammo = 15
	custom_materials = list(/datum/material/iron = 15 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/a762_40/hp
	name = "7.62x40mm CLIP HP bullet casing"
	desc = "A 7.62x40mm CLIP HP bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "rifle-brass-hollow"
	caliber = "Shiptest 7.62x40mm"
	projectile_type = /obj/projectile/bullet/shiptest/a762_40/hp
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a762_40/hp

/obj/projectile/bullet/shiptest/a762_40/hp
	name = "7.62x40mm CLIP hollow point bullet"
	damage = 40
	armour_penetration = 10
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.35

/obj/item/ammo_box/magazine/shiptest_stack/a762_40/hp
	name = "handful of 7.62x40mm CLIP HP rounds"
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "rifle-brass-hollow"
	ammo_type = /obj/item/ammo_casing/shiptest/a762_40/hp
	max_ammo = 15
	custom_materials = list(/datum/material/iron = 15 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/a762_40/rubber
	name = "7.62x40mm CLIP rubber bullet casing"
	desc = "A 7.62x40mm CLIP rubber bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "rifle-brass-rubber"
	caliber = "Shiptest 7.62x40mm"
	projectile_type = /obj/projectile/bullet/shiptest/a762_40/rubber
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a762_40/rubber

/obj/projectile/bullet/shiptest/a762_40/rubber
	name = "7.62x40mm CLIP rubber bullet"
	damage = 15
	armour_penetration = 10
	stamina = 40
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.4

/obj/item/ammo_box/magazine/shiptest_stack/a762_40/rubber
	name = "handful of 7.62x40mm CLIP rubber rounds"
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "rifle-brass-rubber"
	ammo_type = /obj/item/ammo_casing/shiptest/a762_40/rubber
	max_ammo = 15
	custom_materials = list(/datum/material/iron = 15 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/a762_40/update_icon_state()
	. = ..()
	icon_state = loaded_projectile ? initial(icon_state) : "rifle-brass-empty"

/obj/item/storage/box/shiptest_field_ammo/a762_40
	name = "box of 7.62x40mm CLIP ammo"
	desc = "A box of standard 7.62x40mm CLIP ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_ammo_boxes.dmi'
	icon_state = "a762_40box_big"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a762_40
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a762_40/ap
	name = "box of 7.62x40mm CLIP Armour Piercing ammo"
	desc = "A box of standard 7.62x40mm CLIP Armour Piercing ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_ammo_boxes.dmi'
	icon_state = "a762_40box_big-ap"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a762_40/ap
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a762_40/ap/inteq
	name = "box of 7.62x40mm CLIP Armour Piercing ammo"
	desc = "A box of standard 7.62x40mm CLIP Armour Piercing ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_ammo_boxes.dmi'
	icon_state = "a762_40box_big-ap_inteq"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a762_40/ap
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a762_40/hp
	name = "box of 7.62x40mm CLIP Hollow Point ammo"
	desc = "A box of standard 7.62x40mm CLIP Hollow Point ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_ammo_boxes.dmi'
	icon_state = "a762_40box_big-hp"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a762_40/hp
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a762_40/hp/inteq
	name = "box of 7.62x40mm CLIP Hollow Point ammo"
	desc = "A box of standard 7.62x40mm CLIP Hollow Point ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_ammo_boxes.dmi'
	icon_state = "a762_40box_big-hp_inteq"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a762_40/hp
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a762_40/inteq
	name = "box of 7.62x40mm CLIP ammo"
	desc = "A box of standard 7.62x40mm CLIP ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_ammo_boxes.dmi'
	icon_state = "a762_40box_big_inteq"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a762_40
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a762_40/rubber
	name = "box of 7.62x40mm CLIP rubber ammo"
	desc = "A box of standard 7.62x40mm CLIP rubber ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_ammo_boxes.dmi'
	icon_state = "a762_40box_big-rubbershot"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a762_40/rubber
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a762_40/rubber/inteq
	name = "box of 7.62x40mm CLIP rubber ammo"
	desc = "A box of standard 7.62x40mm CLIP rubber ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_ammo_boxes.dmi'
	icon_state = "a762_40box_big-rubbershot_inteq"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a762_40/rubber
	stack_count = 4
