/obj/item/ammo_casing/shiptest/a65clip
	name = "6.5mm CLIP bullet casing"
	desc = "A 6.5mm CLIP bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "big-brass"
	caliber = "Shiptest 6.5mm CLIP"
	projectile_type = /obj/projectile/bullet/shiptest/a65clip
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a65clip

/obj/projectile/bullet/shiptest/a65clip
	name = "6.5mm CLIP bullet"
	damage = 40
	armour_penetration = 50
	stamina = 10
	wound_bonus = -10
	embed_falloff_tile = -2
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	// Shiptest uses deciseconds per tile. Rimstation uses tiles per decisecond.
	speed = 1 / 0.2

/obj/item/ammo_box/magazine/shiptest_stack/a65clip
	name = "handful of 6.5mm CLIP rounds"
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "big-brass"
	ammo_type = /obj/item/ammo_casing/shiptest/a65clip
	max_ammo = 5
	custom_materials = list(/datum/material/iron = 5 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/a65clip/trac
	name = "6.5mm CLIP tracker"
	desc = "A 6.5mm CLIP tracker."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "big-brass-trac"
	caliber = "Shiptest 6.5mm CLIP"
	projectile_type = /obj/projectile/bullet/shiptest/a65clip/trac
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a65clip/trac

/obj/projectile/bullet/shiptest/a65clip/trac
	name = "6.5mm CLIP bullet"
	damage = 10
	armour_penetration = 0
	stamina = 10
	wound_bonus = -10
	embed_falloff_tile = 0
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	shrapnel_type = /obj/item/shrapnel/bullet/shiptest_tracker/a65clip
	embed_type = /datum/embedding/bullet/shiptest_tracker
	speed = 1 / 0.2

/obj/item/ammo_box/magazine/shiptest_stack/a65clip/trac
	name = "handful of 6.5mm CLIP tracker"
	icon = 'modular_rimstation/shiptest_weapons/icons/field_casings.dmi'
	icon_state = "big-brass-trac"
	ammo_type = /obj/item/ammo_casing/shiptest/a65clip/trac
	max_ammo = 5
	custom_materials = list(/datum/material/iron = 5 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/a65clip/update_icon_state()
	. = ..()
	icon_state = loaded_projectile ? initial(icon_state) : "big-brass-empty"

/obj/item/storage/box/shiptest_field_ammo/a65clip
	name = "box of 6.5mm CLIP ammo"
	desc = "A box of standard 6.5mm CLIP ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_ammo_boxes.dmi'
	icon_state = "65box"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a65clip
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/a65clip/trac
	name = "box of 6.5mm CLIP tracker ammo"
	desc = "A box of standard 6.5mm CLIP tracker ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/field_ammo_boxes.dmi'
	icon_state = "65box"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a65clip/trac
	stack_count = 2
