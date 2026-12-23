/obj/item/ammo_casing/shiptest/c299
	name = ".299 Eoehoma caseless bullet casing"
	desc = "A .299 Eoehoma caseless bullet casing."
	caliber = ".299 caseless"
	projectile_type = /obj/projectile/bullet/shiptest_support_bullet_c299
	parent_type = /obj/item/ammo_casing/caseless

/obj/item/ammo_box/magazine/shiptest/e40
	parent_type = /obj/item/ammo_box/magazine/shiptest_counter
	name = "E-40 magazine (.299 Eoehoma caseless)"
	icon = 'modular_rimstation/shiptest_weapons/icons/support_feed_32_32.dmi'
	icon_state = "e40_mag-1"
	base_icon_state = "e40_mag"
	ammo_type = /obj/item/ammo_casing/shiptest/c299
	caliber = ".299 caseless"
	max_ammo = 30

/obj/item/ammo_box/magazine/shiptest/e40/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_stack/c299
	name = ".299 Eoehoma caseless ammo stack"
	ammo_type = /obj/item/ammo_casing/shiptest/c299
	caliber = ".299 caseless"
	max_ammo = 15

/obj/item/storage/box/shiptest_field_ammo/c299
	name = "box of .299 Eoehoma caseless ammo"
	desc = "A box of .299 Eoehoma caseless cartridges for the E-40 hybrid assault rifle."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_feed_32_32.dmi'
	icon_state = "299box"
	stack_count = 4
	stack_type = /obj/item/ammo_box/magazine/shiptest_stack/c299

/obj/item/gun/energy/shiptest/support/e40_laser_head
	name = "E-40 laser assembly"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/support/laser/assault)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/standard
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/standard)
	pin = null
	gun_flags = NOT_A_REAL_GUN
	shiptest_charge_display = FALSE

/obj/item/gun/ballistic/automatic/shiptest_smg/e40
	name = "\improper E-40 Hybrid Rifle"
	desc = "A Hybrid Assault Rifle, best known for being having a dual ballistic/laser system along with an advanced ammo counter. Once an icon for bounty hunters, age has broken most down, so these end up in collector's hands or as shoddy Frontiersmen laser SMG conversions when in their inheritted stockpiles. But if one were to find one in working condition, it would be just as formidable as back then. Chambered in .299 Eoehoma caseless, and uses energy for lasers."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_48_32.dmi'
	icon_state = "e40"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "e40"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/support_worn_32_32.dmi'
	worn_icon_state = "e40"
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest/e40
	fire_delay = 0.1 SECONDS
	starts_automatic = TRUE
	slot_flags = ITEM_SLOT_BACK | ITEM_SLOT_SUITSTORE
	weapon_weight = WEAPON_MEDIUM
	recoil = 3
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/e40_bal.ogg'

/obj/item/gun/ballistic/rocketlauncher/shiptest_panzerfaust
	shiptest_controls = TRUE
	name = "Panzerfaust XII"
	desc = "The standard recoiless rifle of the Solarian Confederation. Barely varies from previous models."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_48_32.dmi'
	icon_state = "panzerfaust"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "panzerfaust"
	worn_icon = 'modular_rimstation/shiptest_weapons/icons/support_worn_32_32.dmi'
	worn_icon_state = "panzerfaust"
	pin = /obj/item/firing_pin
	cartridge_wording = "shell"

/obj/item/gun/medbeam/shiptest
	shiptest_controls = TRUE
	name = "Medical Beamgun"
	desc = "Don't cross the streams!"
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_32_32.dmi'
	icon_state = "chronogun"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "chronogun"
	worn_icon_state = "gun"

/obj/item/gun/chem/shiptest
	shiptest_controls = TRUE
	name = "reagent gun"
	desc = "A Makosso-Warra syringe gun, modified to automatically synthesise chemical darts, and instead hold reagents."
	icon = 'modular_rimstation/shiptest_weapons/icons/support_weapons_32_32.dmi'
	icon_state = "chemgun"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/support_left_32_32.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/support_right_32_32.dmi'
	inhand_icon_state = "chemgun"
	worn_icon_state = "gun"
