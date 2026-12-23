/obj/item/ammo_box/magazine/shiptest_p16/shiptest_ctf
	item_flags = DROPDEL

/obj/item/ammo_box/magazine/shiptest_field/skm_762_40/shiptest_ctf
	item_flags = DROPDEL

/obj/item/ammo_box/magazine/shiptest_c10mm/cm23/shiptest_ctf
	item_flags = DROPDEL

/obj/item/ammo_box/magazine/shiptest_c9mm/mauler/shiptest_ctf
	item_flags = DROPDEL

/obj/projectile/bullet/shiptest/game/p50/penetrator/railgun
	name = "Iron-tungsten rod"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_special_projectiles_32_32.dmi'
	icon_state = "sabot"
	projectile_piercing = NONE
	projectile_phasing = NONE
	ricochet_chance = 0
	// Shiptest uses deciseconds per tile. Rimstation uses tiles per decisecond.
	speed = 1 / 0.1

/obj/item/ammo_casing/energy/shiptest_chrono
	projectile_type = /obj/projectile/energy/chrono_beam/shiptest
	select_name = "eradication"
	e_cost = 0
	delay = 5 SECONDS
