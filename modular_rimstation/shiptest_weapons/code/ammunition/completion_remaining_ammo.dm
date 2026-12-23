/obj/item/ammo_casing/caseless/shiptest_static
	abstract_type = /obj/item/ammo_casing/caseless/shiptest_static

/obj/item/ammo_casing/caseless/shiptest_static/update_icon_state()
	. = ..()
	icon_state = initial(icon_state)

/obj/item/ammo_casing/shiptest/final/caseless_arrow_wood
	name = "wooden arrow"
	desc = "An arrow made of wood, typically fired from a bow."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_ammo_32_32.dmi'
	icon_state = "arrow"
	parent_type = /obj/item/ammo_casing/caseless/shiptest_static
	base_icon_state = "arrow"
	projectile_type = /obj/projectile/bullet/shiptest_platform_bullet_reusable_arrow_wood

/obj/item/ammo_casing/shiptest/final/caseless_laser
	name = "laser casing"
	desc = "You shouldn't be seeing this."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_ammo_32_32.dmi'
	icon_state = "pistol-brass"
	parent_type = /obj/item/ammo_casing/caseless/shiptest_static
	base_icon_state = "pistol-brass"
	projectile_type = /obj/projectile/beam/shiptest_platform_beam

/obj/item/ammo_casing/shiptest/final/caseless_shrapnel
	name = "directional shrapnel burst :D"
	desc = "I May Have Overreacted"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_ammo_32_32.dmi'
	icon_state = "pistol-brass"
	parent_type = /obj/item/ammo_casing/caseless/shiptest_static
	base_icon_state = "pistol-brass"
	projectile_type = /obj/projectile/bullet/shrapnel/shiptest_platform_bullet_shrapnel_claymore

/obj/item/ammo_casing/shiptest/final/caseless_shrapnel_shred
	name = "point blank directional shrapnel burst"
	desc = "Claymores are lethal to armored infantry at point blank range."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_ammo_32_32.dmi'
	icon_state = "pistol-brass"
	parent_type = /obj/item/ammo_casing/caseless/shiptest_static
	base_icon_state = "pistol-brass"
	projectile_type = /obj/projectile/bullet/shrapnel/shiptest_platform_bullet_shrapnel_claymore_pointbl

/obj/item/ammo_casing/shiptest/final/caseless_shrapnel_shred_plasma
	name = "point blank directional plasma burst"
	desc = "Claymores are lethal to armored infantry at point blank range."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_ammo_32_32.dmi'
	icon_state = "pistol-brass"
	parent_type = /obj/item/ammo_casing/caseless/shiptest_static
	base_icon_state = "pistol-brass"
	projectile_type = /obj/projectile/energy/shiptest_platform_energy_plasmabolt_shred

/obj/item/ammo_casing/shiptest/final/spent_big_brass
	name = "spent bullet casing"
	desc = "A bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_ammo_32_32.dmi'
	icon_state = "big-brass"
	parent_type = /obj/item/ammo_casing/spent
	base_icon_state = "big-brass"
	projectile_type = null

/obj/item/ammo_casing/shiptest/final/spent_big_steel
	name = "spent bullet casing"
	desc = "A bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_ammo_32_32.dmi'
	icon_state = "big-steel"
	parent_type = /obj/item/ammo_casing/spent
	base_icon_state = "big-steel"
	projectile_type = null

/obj/item/ammo_casing/shiptest/final/spent_magnum_brass
	name = "spent bullet casing"
	desc = "A bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_ammo_32_32.dmi'
	icon_state = "magnum-brass"
	parent_type = /obj/item/ammo_casing/spent
	base_icon_state = "magnum-brass"
	projectile_type = null

/obj/item/ammo_casing/shiptest/final/spent_magnum_steel
	name = "spent bullet casing"
	desc = "A bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_ammo_32_32.dmi'
	icon_state = "magnum-steel"
	parent_type = /obj/item/ammo_casing/spent
	base_icon_state = "magnum-steel"
	projectile_type = null

/obj/item/ammo_casing/shiptest/final/spent_mecha
	name = "bullet casing"
	desc = "A bullet casing designed to fired from exosuit mounted weapons."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_ammo_32_32.dmi'
	icon_state = "rifle-brass"
	parent_type = /obj/item/ammo_casing/spent
	base_icon_state = "rifle-brass"
	projectile_type = null

/obj/item/ammo_casing/shiptest/final/spent_mecha_carbine
	name = "FNX-99 5.56mm Incendiary bullet"
	desc = "A bullet casing designed to fired from exosuit mounted weapons."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_ammo_32_32.dmi'
	icon_state = "rifle-brass"
	parent_type = /obj/item/ammo_casing/spent
	base_icon_state = "rifle-brass"
	projectile_type = null

/obj/item/ammo_casing/shiptest/final/spent_mecha_scattergun
	name = "8ga scattergun shell"
	desc = "A bullet casing designed to fired from exosuit mounted weapons."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_ammo_32_32.dmi'
	icon_state = "buckshot"
	parent_type = /obj/item/ammo_casing/spent
	base_icon_state = "buckshot"
	projectile_type = null

/obj/item/ammo_casing/shiptest/final/spent_mecha_umg
	name = "UMG 7.5x50mm bullet"
	desc = "A bullet casing designed to fired from exosuit mounted weapons."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_ammo_32_32.dmi'
	icon_state = "rifle-brass"
	parent_type = /obj/item/ammo_casing/spent
	base_icon_state = "rifle-brass"
	projectile_type = null

/obj/item/ammo_casing/shiptest/final/spent_pistol_brass
	name = "spent bullet casing"
	desc = "A bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_ammo_32_32.dmi'
	icon_state = "pistol-brass"
	parent_type = /obj/item/ammo_casing/spent
	base_icon_state = "pistol-brass"
	projectile_type = null

/obj/item/ammo_casing/shiptest/final/spent_pistol_steel
	name = "spent bullet casing"
	desc = "A bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_ammo_32_32.dmi'
	icon_state = "pistol-steel"
	parent_type = /obj/item/ammo_casing/spent
	base_icon_state = "pistol-steel"
	projectile_type = null

/obj/item/ammo_casing/shiptest/final/spent_rifle_brass
	name = "spent bullet casing"
	desc = "A bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_ammo_32_32.dmi'
	icon_state = "rifle-brass"
	parent_type = /obj/item/ammo_casing/spent
	base_icon_state = "rifle-brass"
	projectile_type = null

/obj/item/ammo_casing/shiptest/final/spent_rifle_steel
	name = "spent bullet casing"
	desc = "A bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_ammo_32_32.dmi'
	icon_state = "rifle-steel"
	parent_type = /obj/item/ammo_casing/spent
	base_icon_state = "rifle-steel"
	projectile_type = null

/obj/item/ammo_casing/shiptest/final/spent_slug
	name = "spent bullet casing"
	desc = "A bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_ammo_32_32.dmi'
	icon_state = "slug"
	parent_type = /obj/item/ammo_casing/spent
	base_icon_state = "slug"
	projectile_type = null

/obj/item/ammo_casing/shiptest/final/spent_slug_beanbag
	name = "spent bullet casing"
	desc = "A bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_ammo_32_32.dmi'
	icon_state = "beanbag"
	parent_type = /obj/item/ammo_casing/spent
	base_icon_state = "beanbag"
	projectile_type = null

/obj/item/ammo_casing/shiptest/final/spent_slug_buck
	name = "spent bullet casing"
	desc = "A bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_ammo_32_32.dmi'
	icon_state = "buckshot"
	parent_type = /obj/item/ammo_casing/spent
	base_icon_state = "buckshot"
	projectile_type = null

/obj/item/ammo_casing/shiptest/final/spent_slug_rubber
	name = "spent bullet casing"
	desc = "A bullet casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_ammo_32_32.dmi'
	icon_state = "rubber"
	parent_type = /obj/item/ammo_casing/spent
	base_icon_state = "rubber"
	projectile_type = null

/obj/item/ammo_box/magazine/shiptest_stack/foam_darts
	name = "stack of foam darts"
	ammo_type = /obj/item/ammo_casing/foam_dart
	max_ammo = 15
	caliber = CALIBER_FOAM

/obj/item/ammo_box/magazine/shiptest_stack/foam_darts_riot
	name = "stack of riot"
	ammo_type = /obj/item/ammo_casing/foam_dart/riot
	max_ammo = 15
	caliber = CALIBER_FOAM

/obj/item/ammo_box/magazine/shiptest_stack/shotgun_dart
	name = "stack of dart"
	ammo_type = /obj/item/ammo_casing/shotgun/dart
	max_ammo = 8
	caliber = CALIBER_SHOTGUN

/obj/item/storage/box/shiptest_field_ammo/final_a12g_dart
	name = "box of 12ga dart"
	desc = "A box of 12-gauge dart shells, for injecting targets."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_boxes_32_32.dmi'
	icon_state = "12gbox-beanbag"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/shotgun_dart
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/final_a410_ammo_box
	name = "Ammo box (410x76mm buckshot)"
	desc = "A box of buckshot 410x76mm ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_boxes_32_32.dmi'
	icon_state = "410box_buckshot"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a410
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/final_a410_ammo_box_flechette
	name = "Ammo box (410x76mm flechette)"
	desc = "A box of flechette 410x76mm ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_boxes_32_32.dmi'
	icon_state = "410box_flechette"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a410/a410_flechette
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/final_a410_ammo_box_slug
	name = "Ammo box (410x76mm slug)"
	desc = "A box of slug 410x76mm ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_boxes_32_32.dmi'
	icon_state = "410box_slug"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a410/a410_slug
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/final_a556_box
	name = "ammo box (5.56x45mm)"
	desc = "A box of standard 5.56x45mm ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_boxes_32_32.dmi'
	icon_state = "a556_45box_big"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a556_45
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/final_a556_box_a856
	name = "ammo box (5.56x45mm EP)"
	desc = "A box of 5.56x45mm enhanced-performance ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_boxes_32_32.dmi'
	icon_state = "a556_45box_big-ep"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a556_45/a856
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/final_a556_box_m903
	name = "ammo box (5.56x45mm AP)"
	desc = "A box of 5.56x45mm armour-piercing ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_boxes_32_32.dmi'
	icon_state = "a556_45box_big-ap"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a556_45/m903
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/final_a556_box_surplus
	name = "surplus ammo box (5.56x45mm)"
	desc = "A box of standard 5.56x45mm ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_boxes_32_32.dmi'
	icon_state = "a556box_surplus"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/a556_45/surplus
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/final_c45
	name = "box of .45 ammo"
	desc = "A box of standard .45 ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_boxes_32_32.dmi'
	icon_state = "45box"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c45
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/final_c45_ap
	name = "box of AP .45 ammo"
	desc = "A box of .45 armor-piercing ammo, designed to penetrate through armor at the cost of total damage."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_boxes_32_32.dmi'
	icon_state = "45box-ap"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c45/ap
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/final_c45_surplus
	name = "box of surplus .45 ammo"
	desc = "A box of low-quality .45 ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_boxes_32_32.dmi'
	icon_state = "45box-surplus"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c45/surplus
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/final_foam_darts
	name = "box of foam darts"
	desc = "A box of ammunition. Not for consumption."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_boxes_32_32.dmi'
	icon_state = "foambox"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/foam_darts
	stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/final_foam_darts_riot
	name = "box of foam darts"
	desc = "A box of ammunition. Not for consumption."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_boxes_32_32.dmi'
	icon_state = "foambox_riot"
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/foam_darts_riot
	stack_count = 4

/obj/item/ammo_box/speedloader/shiptest/a762_stripper
	name = "stripper clip (7.62)"
	desc = "A 5-round stripper clip for makeshift bolt-action rifles. These rounds do good damage with good armor penetration."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_loaders_32_32.dmi'
	icon_state = "300m-5"
	base_icon_state = "300m"
	multiple_sprite_use_base = TRUE
	caliber = "Shiptest 7.62x40mm"
	ammo_type = /obj/item/ammo_casing/shiptest/a762_40
	max_ammo = 5

/obj/item/ammo_box/speedloader/shiptest/a762_stripper/empty
	name = "stripper clip (7.62)"
	desc = "A 5-round stripper clip for makeshift bolt-action rifles. These rounds do good damage with good armor penetration."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_loaders_32_32.dmi'
	icon_state = "300m-5"
	caliber = "Shiptest 7.62x40mm"
	ammo_type = /obj/item/ammo_casing/shiptest/a762_40
	max_ammo = 5
	start_empty = TRUE

/obj/item/ammo_box/speedloader/shiptest/amagpellet_claris
	name = "\improper Claris speed loader (ferromagnetic pellet)"
	desc = "A 22-round speed loader for quickly reloading the Claris rifle. Ferromagnetic pellets do okay damage with significant armor penetration."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_loaders_32_32.dmi'
	icon_state = "claris-sl-1"
	caliber = "Shiptest gauss pellet"
	ammo_type = /obj/item/ammo_casing/shiptest/gauss/pellet
	max_ammo = 22

/obj/item/ammo_box/speedloader/shiptest/amagpellet_claris/update_icon_state()
	. = ..()
	icon_state = "claris-sl-[!!length(stored_ammo)]"

/obj/item/ammo_box/speedloader/shiptest/amagpellet_claris/empty
	name = "\improper Claris speed loader (ferromagnetic pellet)"
	desc = "A 22-round speed loader for quickly reloading the Claris rifle. Ferromagnetic pellets do okay damage with significant armor penetration."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_remaining_loaders_32_32.dmi'
	icon_state = "claris-sl-1"
	caliber = "Shiptest gauss pellet"
	ammo_type = /obj/item/ammo_casing/shiptest/gauss/pellet
	max_ammo = 22
	start_empty = TRUE

/obj/item/ammo_box/magazine/internal/cylinder/shiptest/rev38_big
	parent_type = /obj/item/ammo_box/magazine/internal/cylinder/rev38
	max_ammo = 7
	name = "Montagne cylinder"
	caliber = "Shiptest .38"
	ammo_type = /obj/item/ammo_casing/shiptest/c38

/obj/item/ammo_box/magazine/internal/shot/shiptest_alof
	name = "alof tube internal magazine"
	ammo_type = /obj/item/ammo_casing/shiptest/a4570
	max_ammo = 3
	start_empty = FALSE
	caliber = "Shiptest .45-70"

/obj/item/ammo_box/magazine/internal/shot/shiptest_blasting_hammer
	name = "blasting hammer magazine"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/blank
	max_ammo = 2
	start_empty = TRUE
	caliber = "Shiptest 12ga"

/obj/item/ammo_box/magazine/internal/shot/shiptest_blasting_hammer_ramzislayer
	name = "blasting hammer magazine"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/blank
	max_ammo = 12
	start_empty = FALSE
	caliber = "Shiptest 12ga"

/obj/item/ammo_box/magazine/shiptest_field/m12g_bulldog/drum/bioterror
	name = "shotgun drum magazine (12g bioterror)"
	ammo_type = /obj/item/ammo_casing/shotgun/dart/bioterror/shiptest

/obj/item/ammo_casing/shotgun/dart/bioterror/shiptest
	caliber = "Shiptest 12ga"
