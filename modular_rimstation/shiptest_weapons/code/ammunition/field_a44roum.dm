/obj/item/ammo_casing/shiptest/a44roum
	name = ".44 roumain bullet casing"
	desc = "A .44 roumain bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "pistol-steel"
	caliber = "Shiptest .44 Roumain"
	projectile_type = /obj/projectile/bullet/shiptest/a44roum
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a44roum

/obj/projectile/bullet/shiptest/a44roum
	name = ".44 roumain bullet"
	damage = 35
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	stamina = 0
	// Shiptest uses deciseconds per tile. Rimstation uses tiles per decisecond.
	speed = 1 / 0.4

/obj/item/ammo_box/magazine/shiptest_stack/a44roum
	name = "handful of .44 roumain rounds"
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "pistol-steel"
	ammo_type = /obj/item/ammo_casing/shiptest/a44roum
	max_ammo = 12
	custom_materials = list(/datum/material/iron = 12 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/a44roum/hp
	name = ".44 roumain hollow point bullet casing"
	desc = "A .44 roumain holow point bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "pistol-steel-hollow"
	caliber = "Shiptest .44 Roumain"
	projectile_type = /obj/projectile/bullet/shiptest/a44roum/hp
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a44roum/hp

/obj/projectile/bullet/shiptest/a44roum/hp
	name = ".44 roumain hollow point bullet"
	damage = 50
	armour_penetration = -10
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 0
	ricochet_decay_damage = 0.5
	speed = 1 / 0.45

/obj/item/ammo_box/magazine/shiptest_stack/a44roum/hp
	name = "handful of .44 roumain hollow point rounds"
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "pistol-steel-hollow"
	ammo_type = /obj/item/ammo_casing/shiptest/a44roum/hp
	max_ammo = 12
	custom_materials = list(/datum/material/iron = 12 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/a44roum/rubber
	name = ".44 roumain rubber bullet casing"
	desc = "A .44 roumain rubber bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "pistol-steel-rubber"
	caliber = "Shiptest .44 Roumain"
	projectile_type = /obj/projectile/bullet/shiptest/a44roum/rubber
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a44roum/rubber

/obj/projectile/bullet/shiptest/a44roum/rubber
	name = ".44 roumain rubber bullet"
	damage = 10
	armour_penetration = -10
	stamina = 40
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	speed = 1 / 0.5

/obj/item/ammo_box/magazine/shiptest_stack/a44roum/rubber
	name = "handful of .44 roumain rubber rounds"
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "pistol-steel-rubber"
	ammo_type = /obj/item/ammo_casing/shiptest/a44roum/rubber
	max_ammo = 12
	custom_materials = list(/datum/material/iron = 12 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/a44roum/update_icon_state()
	. = ..()
	icon_state = loaded_projectile ? initial(icon_state) : "pistol-steel-empty"

/obj/item/storage/box/shiptest_field_ammo/a44roum
	name = "box of .44 roumain ammo"
	desc = "A box of standard .44 roumain ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_ammo_boxes.dmi'
	icon_state = "a44roum"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a44roum
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a44roum_hp
	name = "box of HP .44 roumain ammo"
	desc = "A box of .44 roumain hollowpoint ammo, designed to disable targets without causing serious damage."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_ammo_boxes.dmi'
	icon_state = "a44roum-hp"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a44roum/hp
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a44roum_rubber
	name = "box of rubber .44 roumain ammo"
	desc = "A box of .44 roumain rubbershot ammo, designed to disable targets without causing serious damage."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_ammo_boxes.dmi'
	icon_state = "a44roum-rubber"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a44roum/rubber
	stack_count = 4
