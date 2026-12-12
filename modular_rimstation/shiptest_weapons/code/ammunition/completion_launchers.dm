/obj/projectile/bullet/rocket/shiptest
	name = "\improper HEDP rocket"
	desc = "USE A WEEL GUN"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_rocket_projectiles_32_32.dmi'
	icon_state = "84mm-hedp"
	armour_penetration = 100
	damage = 80
	dismemberment = 30
	anti_armour_damage = 120
	random_crits_enabled = FALSE
	ricochets_max = 0

/obj/projectile/bullet/rocket/shiptest/he
	name = "\improper HE missile"
	desc = "Boom."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_rocket_projectiles_32_32.dmi'
	icon_state = "missile"
	armour_penetration = 100
	damage = 30
	dismemberment = 30
	anti_armour_damage = 0
	light_range = 4

/obj/projectile/bullet/rocket/shiptest/he/light
	name = "\improper Light HE missile"
	desc = "Boom."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_rocket_projectiles_32_32.dmi'
	icon_state = "missile-light"
	armour_penetration = 100
	damage = 20
	dismemberment = 0
	anti_armour_damage = 0
	light_range = 4

/obj/item/ammo_casing/rocket/shiptest
	name = "\improper PM-9HE"
	desc = "An 84mm High Explosive rocket. Fire at people and pray."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_rocket_casings_32_32.dmi'
	icon_state = "srm-8"
	base_icon_state = "srm-8"
	caliber = CALIBER_84MM
	projectile_type = /obj/projectile/bullet/rocket/shiptest/he

/obj/item/ammo_box/rocket/shiptest_pm9_he
	name = "rocket bundle (PM-9HE)"
	ammo_type = /obj/item/ammo_casing/rocket/shiptest

/obj/item/ammo_casing/rocket/shiptest/light
	name = "\improper  PM-9LE"
	desc = "An 84mm Light Explosive rocket. For when you don't want to cause *too* much collateral damage."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_rocket_casings_32_32.dmi'
	icon_state = "srm-8-light"
	base_icon_state = "srm-8-light"
	caliber = CALIBER_84MM
	projectile_type = /obj/projectile/bullet/rocket/shiptest/he/light

/obj/item/ammo_box/rocket/shiptest_pm9_le
	name = "rocket bundle (PM-9LE)"
	ammo_type = /obj/item/ammo_casing/rocket/shiptest/light

/obj/item/ammo_casing/rocket/shiptest/a70mm
	name = "\improper M-KO-9HE"
	desc = "A 70mm High Explosive rocket. Fire at mech and pray."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_rocket_casings_32_32.dmi'
	icon_state = "srm-8"
	base_icon_state = "srm-8"
	caliber = "70mm"
	projectile_type = /obj/projectile/bullet/rocket/shiptest/he

/obj/item/ammo_box/rocket/shiptest_mako_he
	name = "rocket bundle (M-KO-9HE)"
	ammo_type = /obj/item/ammo_casing/rocket/shiptest/a70mm

/obj/item/ammo_casing/rocket/shiptest/a70mm/light
	name = "\improper M-KO-9LE"
	desc = "A 70mm Light Explosive rocket. For when you don't want to cause *too* much collateral damage."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_rocket_casings_32_32.dmi'
	icon_state = "srm-8-light"
	base_icon_state = "srm-8-light"
	caliber = "70mm"
	projectile_type = /obj/projectile/bullet/rocket/shiptest/he/light

/obj/item/ammo_box/rocket/shiptest_mako_le
	name = "rocket bundle (M-KO-9LE)"
	ammo_type = /obj/item/ammo_casing/rocket/shiptest/a70mm/light

/obj/item/ammo_casing/rocket/shiptest/a70mm/hedp
	name = "\improper M-KO-9HEDP"
	desc = "A 70mm High Explosive Dual Purpose rocket. Pointy end toward armor."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_rocket_casings_32_32.dmi'
	icon_state = "84mm-hedp"
	base_icon_state = "84mm-hedp"
	caliber = "70mm"
	projectile_type = /obj/projectile/bullet/rocket/shiptest

/obj/item/ammo_box/rocket/shiptest_mako_hedp
	name = "rocket bundle (M-KO-9HEDP)"
	ammo_type = /obj/item/ammo_casing/rocket/shiptest/a70mm/hedp

/obj/item/ammo_box/magazine/internal/shiptest_pm9
	name = "rocket launcher internal magazine"
	ammo_type = /obj/item/ammo_casing/rocket/shiptest
	caliber = CALIBER_84MM
	max_ammo = 1

/obj/item/ammo_box/magazine/internal/shiptest_mako
	name = "mako internal magazine"
	ammo_type = /obj/item/ammo_casing/rocket/shiptest/a70mm
	caliber = "70mm"
	max_ammo = 4

/obj/item/ammo_box/magazine/internal/shiptest_mako/light
	name = "mako internal magazine"
	ammo_type = /obj/item/ammo_casing/rocket/shiptest/a70mm/light
	caliber = "70mm"
	max_ammo = 4

/obj/projectile/energy/buster/shiptest
	name = "buster blast"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_energy_projectiles_32_32.dmi'
	icon_state = "pulse1"
	damage = 0
	stamina = 0

/obj/item/ammo_casing/energy/shiptest/buster
	projectile_type = /obj/projectile/energy/buster/shiptest
	select_name = "T4L1 buster replica"
	e_cost = 100
	delay = 3 SECONDS
	harmful = FALSE
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/empulse.ogg'
