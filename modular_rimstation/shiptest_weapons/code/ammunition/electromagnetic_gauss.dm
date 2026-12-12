/obj/item/ammo_casing/shiptest/gauss/pellet
	name = "ferromagnetic pellet"
	desc = "A small metal pellet."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_casings_32_32.dmi'
	icon_state = "gauss-pellet"
	caliber = "Shiptest gauss pellet"
	projectile_type = /obj/projectile/bullet/shiptest/powered/gauss
	energy_cost = 100
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/gauss/pellet

/obj/item/ammo_box/magazine/shiptest_stack/gauss/pellet
	name = "stack of ferromagnetic pellets"
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_casings_32_32.dmi'
	icon_state = "gauss-pellet"
	ammo_type = /obj/item/ammo_casing/shiptest/gauss/pellet
	max_ammo = 22
	custom_materials = list(/datum/material/iron = 22 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/gauss/pellet/hc
	name = "high conductivity pellet"
	desc = "A small crystal-metal pellet."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_casings_32_32.dmi'
	icon_state = "hc-pellet"
	caliber = "Shiptest gauss pellet"
	projectile_type = /obj/projectile/bullet/shiptest/powered/gauss/hc
	energy_cost = 200
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/gauss/pellet/hc

/obj/item/ammo_box/magazine/shiptest_stack/gauss/pellet/hc
	name = "stack of high conductivity pellets"
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_casings_32_32.dmi'
	icon_state = "hc-pellet"
	ammo_type = /obj/item/ammo_casing/shiptest/gauss/pellet/hc
	max_ammo = 22
	custom_materials = list(/datum/material/iron = 22 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/gauss/lance
	name = "ferromagnetic lance"
	desc = "A sharp metal rod."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_casings_32_32.dmi'
	icon_state = "gauss-lance"
	caliber = "Shiptest gauss lance"
	projectile_type = /obj/projectile/bullet/shiptest/powered/gauss/lance
	energy_cost = 155
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/gauss/lance

/obj/item/ammo_box/magazine/shiptest_stack/gauss/lance
	name = "stack of ferromagnetic lances"
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_casings_32_32.dmi'
	icon_state = "gauss-lance"
	ammo_type = /obj/item/ammo_casing/shiptest/gauss/lance
	max_ammo = 16
	custom_materials = list(/datum/material/iron = 16 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/gauss/lance/hc
	name = "high conductivity lance"
	desc = "A sharp crystal-metal lance."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_casings_32_32.dmi'
	icon_state = "hc-lance"
	caliber = "Shiptest gauss lance"
	projectile_type = /obj/projectile/bullet/shiptest/powered/gauss/lance/hc
	energy_cost = 233
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/gauss/lance/hc

/obj/item/ammo_box/magazine/shiptest_stack/gauss/lance/hc
	name = "stack of high conductivity lances"
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_casings_32_32.dmi'
	icon_state = "hc-lance"
	ammo_type = /obj/item/ammo_casing/shiptest/gauss/lance/hc
	max_ammo = 16
	custom_materials = list(/datum/material/iron = 16 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/gauss/slug
	name = "ferromagnetic slug"
	desc = "A large metal slug."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_casings_32_32.dmi'
	icon_state = "gauss-slug"
	caliber = "Shiptest gauss slug"
	projectile_type = /obj/projectile/bullet/shiptest/powered/gauss/slug
	energy_cost = 700
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/gauss/slug

/obj/item/ammo_box/magazine/shiptest_stack/gauss/slug
	name = "stack of ferromagnetic slugs"
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_casings_32_32.dmi'
	icon_state = "gauss-slug"
	ammo_type = /obj/item/ammo_casing/shiptest/gauss/slug
	max_ammo = 10
	custom_materials = list(/datum/material/iron = 10 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/gauss/slug/hc
	name = "high conductivity slug"
	desc = "A large crystal-metal slug."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_casings_32_32.dmi'
	icon_state = "hc-slug"
	caliber = "Shiptest gauss slug"
	projectile_type = /obj/projectile/bullet/shiptest/powered/gauss/slug/hc
	energy_cost = 1400
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/gauss/slug/hc

/obj/item/ammo_box/magazine/shiptest_stack/gauss/slug/hc
	name = "stack of high conductivity slugs"
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_casings_32_32.dmi'
	icon_state = "hc-slug"
	ammo_type = /obj/item/ammo_casing/shiptest/gauss/slug/hc
	max_ammo = 10
	custom_materials = list(/datum/material/iron = 10 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_casing/shiptest/gauss/rod
	name = "ferromagnetic rod"
	desc = "A heavy and incredibly dense alloy rod."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_casings_32_32.dmi'
	icon_state = "gauss-rod"
	caliber = "Shiptest gauss rod"
	projectile_type = /obj/projectile/bullet/shiptest/powered/gauss/rod
	energy_cost = 1500
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/gauss/rod

/obj/item/ammo_box/magazine/shiptest_stack/gauss/rod
	name = "stack of ferromagnetic rods"
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_casings_32_32.dmi'
	icon_state = "gauss-rod"
	ammo_type = /obj/item/ammo_casing/shiptest/gauss/rod
	max_ammo = 5
	custom_materials = list(/datum/material/iron = 5 * SMALL_MATERIAL_AMOUNT)

/obj/item/storage/box/shiptest_field_ammo/ferropellet
	name = "box of ferromagnetic pellets"
	desc = "A box of ferromagnetic pellets for gauss firearms."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_boxes_32_32.dmi'
	icon_state = "ferropelletsbox"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/gauss/pellet
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/ferropellet/hc
	name = "box of high conductivity pellets"
	desc = "A box of high conductivity pellets for gauss firearms."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_boxes_32_32.dmi'
	icon_state = "ferropelletsbox-hc"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/gauss/pellet/hc
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/ferroslug
	name = "box of ferromagnetic slugs"
	desc = "A box of standard ferromagnetic slugs for gauss firearms."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_boxes_32_32.dmi'
	icon_state = "ferroslugsbox"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/gauss/slug
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/ferroslug/hc
	name = "box of high conductivity slugs"
	desc = "A box of high conductivity slugs for gauss firearms."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_boxes_32_32.dmi'
	icon_state = "ferroslugsbox-hc"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/gauss/slug/hc
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/ferrolance
	name = "box of ferromagnetic lances"
	desc = "A box of standard ferromagnetic lances for gauss firearms."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_boxes_32_32.dmi'
	icon_state = "ferrolancesbox"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/gauss/lance
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/ferrolance/hc
	name = "box of high conductivity lances"
	desc = "A box of high conductivity lances for gauss firearms."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_boxes_32_32.dmi'
	icon_state = "ferrolancesbox-hc"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/gauss/lance/hc
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/ferrorods
	name = "box of ferromagnetic rods"
	desc = "A box of ferromagnetic rods for gauss firearms."
	icon = 'modular_rimstation/shiptest_weapons/icons/electromagnetic_boxes_32_32.dmi'
	icon_state = "ferrorodsbox"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/gauss/rod
	stack_count = 4
