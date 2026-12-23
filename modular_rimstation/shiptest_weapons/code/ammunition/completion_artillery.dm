/obj/projectile/bullet/shiptest_artillery
	name = "80mm shell"
	icon_state = "mortar"
	// Shiptest uses deciseconds per tile. Rimstation uses tiles per decisecond.
	speed = 1 / 3
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_artillery_projectiles_32_32.dmi'

/obj/projectile/bullet/shiptest_artillery/he
	blast_devastation = 1
	blast_heavy = 2
	blast_light = 5
	blast_flame = 3
	blast_flash = 0

/obj/projectile/bullet/shiptest_artillery/incend
	blast_devastation = 0
	blast_heavy = 2
	blast_light = 3
	blast_flame = 7
	blast_flash = 0
	incendiary_radius = 4
	incendiary_heat = 20

/obj/projectile/bullet/shiptest_artillery/smoke
	blast_devastation = 0
	blast_heavy = 0
	blast_light = 1
	blast_flame = 3
	blast_flash = 0
	smoke_amount = 10

/obj/projectile/bullet/shiptest_artillery/flare
	flare = TRUE

/obj/projectile/bullet/shiptest_artillery/airburst
	blast_devastation = 0
	blast_heavy = 0
	blast_light = 2
	blast_flame = 3
	blast_flash = 0
	fragmentation = /obj/item/grenade/frag

/obj/projectile/bullet/shiptest_artillery/howi
	name = "150mm shell"
	icon_state = "howi"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_artillery_projectiles_32_32.dmi'

/obj/projectile/bullet/shiptest_artillery/howi/he
	blast_devastation = 1
	blast_heavy = 6
	blast_light = 7
	blast_flame = 7
	blast_flash = 0

/obj/projectile/bullet/shiptest_artillery/howi/incend
	blast_devastation = 0
	blast_heavy = 3
	blast_light = 0
	blast_flame = 3
	blast_flash = 0
	incendiary_radius = 5
	incendiary_heat = 30

/obj/projectile/bullet/shiptest_artillery/howi/airburst
	blast_devastation = 0
	blast_heavy = 3
	blast_light = 5
	blast_flame = 7
	blast_flash = 0
	fragmentation = /obj/item/grenade/frag/mega

/obj/projectile/bullet/shiptest_artillery/rocket
	name = "rocket"
	icon_state = "rocket"
	speed = 1 / 1
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_artillery_projectiles_32_32.dmi'

/obj/projectile/bullet/shiptest_artillery/rocket/he
	blast_devastation = 1
	blast_heavy = 2
	blast_light = 5
	blast_flame = 3
	blast_flash = 3

/obj/projectile/bullet/shiptest_artillery/rocket/incend
	blast_devastation = 0
	blast_heavy = 2
	blast_light = 3
	blast_flame = 7
	blast_flash = 0
	incendiary_radius = 4
	incendiary_heat = 20

/obj/item/shiptest_artillery_shell
	name = "80mm mortar shell"
	desc = "An unlabeled 80mm mortar shell, probably a casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_artillery_shells_32_32.dmi'
	icon_state = "mortar_ammo_he"
	w_class = WEIGHT_CLASS_SMALL

/obj/item/shiptest_artillery_shell/airburst
	name = "\improper 80mm airburst mortar shell"
	desc = "An 80mm mortar shell, loaded with an a shrapnel payload, detonated midair for maximum infantry damage."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_artillery_shells_32_32.dmi'
	icon_state = "mortar_ammo_airburst"
	w_class = WEIGHT_CLASS_SMALL
	shell_projectile = /obj/projectile/bullet/shiptest_artillery/airburst

/obj/item/storage/box/shiptest_artillery_rounds/airburst
	name = "crate of 80mm airburst mortar shells"
	round_type = /obj/item/shiptest_artillery_shell/airburst
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_artillery_shells_32_32.dmi'
	icon_state = "mortar_ammo_airburst"

/obj/item/shiptest_artillery_shell/flare
	name = "\improper 80mm flare mortar shell"
	desc = "An 80mm mortar shell, loaded with an illumination flare, far slimmer than your typical 80mm shell. Can be fired out of larger cannons."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_artillery_shells_32_32.dmi'
	icon_state = "mortar_ammo_flare"
	w_class = WEIGHT_CLASS_SMALL
	shell_projectile = /obj/projectile/bullet/shiptest_artillery/flare

/obj/item/storage/box/shiptest_artillery_rounds/flare
	name = "crate of 80mm flare mortar shells"
	round_type = /obj/item/shiptest_artillery_shell/flare
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_artillery_shells_32_32.dmi'
	icon_state = "mortar_ammo_flare"

/obj/item/shiptest_artillery_shell/he
	name = "\improper 80mm high explosive mortar shell"
	desc = "An 80mm mortar shell, loaded with a high explosive charge."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_artillery_shells_32_32.dmi'
	icon_state = "mortar_ammo_he"
	w_class = WEIGHT_CLASS_SMALL
	shell_projectile = /obj/projectile/bullet/shiptest_artillery/he

/obj/item/storage/box/shiptest_artillery_rounds/he
	name = "crate of 80mm high explosive mortar shells"
	round_type = /obj/item/shiptest_artillery_shell/he
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_artillery_shells_32_32.dmi'
	icon_state = "mortar_ammo_he"

/obj/item/shiptest_artillery_shell/howitzer
	name = "\improper 150mm artillery shell"
	desc = "An unlabeled 150mm shell, probably a casing."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_artillery_shells_64_64.dmi'
	icon_state = "howitzer"
	w_class = WEIGHT_CLASS_BULKY
	shell_caliber = "150 mm"

/obj/item/shiptest_artillery_shell/howitzer/airburst
	name = "\improper 150mm airburst artillery shell"
	desc = "An 150mm artillery shell, loaded with an a shrapnel payload, detonated midair for maximum infantry damage."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_artillery_shells_64_64.dmi'
	icon_state = "howitzer_ammo_airburst"
	w_class = WEIGHT_CLASS_BULKY
	shell_projectile = /obj/projectile/bullet/shiptest_artillery/howi/airburst

/obj/item/storage/box/shiptest_artillery_rounds/howitzer/airburst
	name = "crate of 150mm airburst artillery shells"
	round_type = /obj/item/shiptest_artillery_shell/howitzer/airburst
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_artillery_shells_64_64.dmi'
	icon_state = "howitzer_ammo_airburst"

/obj/item/shiptest_artillery_shell/howitzer/flare
	name = "\improper 150mm flare artillery shell"
	desc = "An 150mm artillery shell, loaded with an illumination flare, lighting up large radius while dazzling anyone in the area."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_artillery_shells_64_64.dmi'
	icon_state = "howitzer_ammo_flare"
	w_class = WEIGHT_CLASS_BULKY
	shell_projectile = /obj/projectile/bullet/shiptest_artillery/flare

/obj/item/storage/box/shiptest_artillery_rounds/howitzer/flare
	name = "crate of 150mm flare artillery shells"
	round_type = /obj/item/shiptest_artillery_shell/howitzer/flare
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_artillery_shells_64_64.dmi'
	icon_state = "howitzer_ammo_flare"

/obj/item/shiptest_artillery_shell/howitzer/he
	name = "\improper 150mm artillery shell"
	desc = "An 150mm incendiary shell, loaded with a high explosive charge."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_artillery_shells_64_64.dmi'
	icon_state = "howitzer_ammo"
	w_class = WEIGHT_CLASS_BULKY
	shell_projectile = /obj/projectile/bullet/shiptest_artillery/howi/he

/obj/item/storage/box/shiptest_artillery_rounds/howitzer/he
	name = "crate of 150mm artillery shells"
	round_type = /obj/item/shiptest_artillery_shell/howitzer/he
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_artillery_shells_64_64.dmi'
	icon_state = "howitzer_ammo"

/obj/item/shiptest_artillery_shell/howitzer/incendiary
	name = "\improper 150mm incendiary artillery shell"
	desc = "An 150mm artillery shell, loaded with explosives to punch through light structures then burn out whatever is on the other side. Will ruin their day and skin."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_artillery_shells_64_64.dmi'
	icon_state = "howitzer_ammo_incend"
	w_class = WEIGHT_CLASS_BULKY
	shell_projectile = /obj/projectile/bullet/shiptest_artillery/howi/incend

/obj/item/storage/box/shiptest_artillery_rounds/howitzer/incendiary
	name = "crate of 150mm incendiary artillery shells"
	round_type = /obj/item/shiptest_artillery_shell/howitzer/incendiary
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_artillery_shells_64_64.dmi'
	icon_state = "howitzer_ammo_incend"

/obj/item/shiptest_artillery_shell/howitzer/smoke
	name = "\improper 150mm smoke artillery shell"
	desc = "An 150mm artillery shell, loaded with smoke dispersal agents. Can be fired at friendlies more-or-less safely."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_artillery_shells_64_64.dmi'
	icon_state = "howitzer_ammo_smoke"
	w_class = WEIGHT_CLASS_BULKY
	shell_projectile = /obj/projectile/bullet/shiptest_artillery/smoke

/obj/item/storage/box/shiptest_artillery_rounds/howitzer/smoke
	name = "crate of 150mm smoke artillery shells"
	round_type = /obj/item/shiptest_artillery_shell/howitzer/smoke
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_artillery_shells_64_64.dmi'
	icon_state = "howitzer_ammo_smoke"

/obj/item/shiptest_artillery_shell/incendiary
	name = "\improper 80mm incendiary mortar shell"
	desc = "An 80mm mortar shell, loaded with a napalm charge."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_artillery_shells_32_32.dmi'
	icon_state = "mortar_ammo_inc"
	w_class = WEIGHT_CLASS_SMALL
	shell_projectile = /obj/projectile/bullet/shiptest_artillery/incend

/obj/item/storage/box/shiptest_artillery_rounds/incendiary
	name = "crate of 80mm incendiary mortar shells"
	round_type = /obj/item/shiptest_artillery_shell/incendiary
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_artillery_shells_32_32.dmi'
	icon_state = "mortar_ammo_inc"

/obj/item/shiptest_artillery_shell/rocket/he
	name = "\improper 200mm rocket"
	desc = "A 200mm guided rocket loaded with explosives, meant to be used at long range."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_artillery_shells_32_32.dmi'
	icon_state = "mortar_ammo_he"
	w_class = WEIGHT_CLASS_SMALL
	shell_projectile = /obj/projectile/bullet/shiptest_artillery/rocket/he
	shell_caliber = "200 mm"

/obj/item/storage/box/shiptest_artillery_rounds/rocket/he
	name = "crate of 200mm rockets"
	round_type = /obj/item/shiptest_artillery_shell/rocket/he
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_artillery_shells_32_32.dmi'
	icon_state = "mortar_ammo_he"

/obj/item/shiptest_artillery_shell/rocket/incendiary
	name = "\improper 200mm incendiary rocket"
	desc = "A 200mm guided rocket loaded with an incendiary payload with a minor side of explosive."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_artillery_shells_32_32.dmi'
	icon_state = "mortar_ammo_inc"
	w_class = WEIGHT_CLASS_SMALL
	shell_projectile = /obj/projectile/bullet/shiptest_artillery/rocket/incend
	shell_caliber = "200 mm"

/obj/item/storage/box/shiptest_artillery_rounds/rocket/incendiary
	name = "crate of 200mm incendiary rockets"
	round_type = /obj/item/shiptest_artillery_shell/rocket/incendiary
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_artillery_shells_32_32.dmi'
	icon_state = "mortar_ammo_inc"

/obj/item/shiptest_artillery_shell/smoke
	name = "\improper 80mm smoke mortar shell"
	desc = "An 80mm mortar shell, loaded with smoke dispersal agents. Can be fired at friendlies more-or-less safely. Way slimmer than your typical 80mm."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_artillery_shells_32_32.dmi'
	icon_state = "mortar_ammo_smoke"
	w_class = WEIGHT_CLASS_SMALL
	shell_projectile = /obj/projectile/bullet/shiptest_artillery/smoke

/obj/item/storage/box/shiptest_artillery_rounds/smoke
	name = "crate of 80mm smoke mortar shells"
	round_type = /obj/item/shiptest_artillery_shell/smoke
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_artillery_shells_32_32.dmi'
	icon_state = "mortar_ammo_smoke"
