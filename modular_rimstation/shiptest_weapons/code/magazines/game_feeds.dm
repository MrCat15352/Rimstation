// A revolver rotates fixed slots, including the empty ones.
/obj/item/ammo_box/magazine/internal/cylinder/shiptest
	abstract_type = /obj/item/ammo_box/magazine/internal/cylinder/shiptest

/obj/item/ammo_box/magazine/internal/cylinder/shiptest/Initialize(mapload)
	. = ..()
	if(start_empty)
		stored_ammo.len = max_ammo

/obj/item/ammo_box/magazine/internal/cylinder/shiptest/cylinder_rev4570
	name = "hunting revolver cylinder"
	ammo_type = /obj/item/ammo_casing/shiptest/a4570
	caliber = "Shiptest .45-70"
	max_ammo = 6
	start_empty = FALSE

/obj/item/ammo_box/magazine/internal/cylinder/shiptest/cylinder_rev4570/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/internal/cylinder/shiptest/cylinder_rev38
	name = "detective revolver cylinder"
	ammo_type = /obj/item/ammo_casing/shiptest/c38
	caliber = "Shiptest .38"
	max_ammo = 6
	start_empty = FALSE

/obj/item/ammo_box/magazine/internal/cylinder/shiptest/cylinder_rev38/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/internal/cylinder/shiptest/cylinder_pepperbox
	name = "pepperbox revolver cylinder"
	ammo_type = /obj/item/ammo_casing/shiptest/a357
	caliber = "Shiptest .357"
	max_ammo = 5
	start_empty = FALSE

/obj/item/ammo_box/magazine/internal/cylinder/shiptest/cylinder_pepperbox/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/internal/cylinder/shiptest/cylinder
	name = "revolver cylinder"
	ammo_type = /obj/item/ammo_casing/shiptest/a357
	caliber = "Shiptest .357"
	max_ammo = 6
	start_empty = FALSE

/obj/item/ammo_box/magazine/internal/cylinder/shiptest/cylinder/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/internal/cylinder/shiptest/grenadelauncher
	name = "grenade launcher internal magazine"
	ammo_type = /obj/item/ammo_casing/a40mm
	caliber = CALIBER_40MM
	max_ammo = 1
	start_empty = FALSE

/obj/item/ammo_box/magazine/internal/cylinder/shiptest/grenadelauncher/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/internal/cylinder/shiptest/cylinder_rev44_montagne
	name = "montagne revolver cylinder"
	ammo_type = /obj/item/ammo_casing/shiptest/a44roum
	caliber = "Shiptest .44 Roumain"
	max_ammo = 6
	start_empty = FALSE

/obj/item/ammo_box/magazine/internal/cylinder/shiptest/cylinder_rev44_montagne/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/internal/cylinder/shiptest/cylinder_rev44
	name = "cattleman revolver cylinder"
	ammo_type = /obj/item/ammo_casing/shiptest/a44roum
	caliber = "Shiptest .44 Roumain"
	max_ammo = 6
	start_empty = FALSE

/obj/item/ammo_box/magazine/internal/cylinder/shiptest/cylinder_rev44/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/internal/cylinder/shiptest/derr38
	name = "derringer muzzle"
	ammo_type = /obj/item/ammo_casing/shiptest/c38
	caliber = "Shiptest .38"
	max_ammo = 2
	start_empty = FALSE

/obj/item/ammo_box/magazine/internal/cylinder/shiptest/derr38/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/internal/cylinder/shiptest/derr357
	name = "derringer muzzle"
	ammo_type = /obj/item/ammo_casing/shiptest/a357
	caliber = "Shiptest .357"
	max_ammo = 2
	start_empty = FALSE

/obj/item/ammo_box/magazine/internal/cylinder/shiptest/derr357/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_field/c44_firestorm_mag
	name = "stick magazine (.44 Roumain)"
	desc = "A 24-round stick magazine for the toploading Firestorm submachine gun. These rounds do moderate damage, and perform adequately against armor."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_magazines_32_32.dmi'
	icon_state = "firestorm_mag-1"
	base_icon_state = "firestorm_mag"
	caliber = "Shiptest .44 Roumain"
	ammo_type = /obj/item/ammo_casing/shiptest/a44roum
	max_ammo = 24
	count_icon_states = list("1" = "firestorm_mag-1", "0" = "firestorm_mag-0")
	w_class = WEIGHT_CLASS_SMALL

/obj/item/ammo_box/magazine/shiptest_field/c44_firestorm_mag/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_field/c44_firestorm_mag/pan
	name = "pan magazine (.44 Roumain)"
	desc = "A bulky, 40-round pan magazine for the toploading Firestorm submachine gun. The rate of fire may be low, but this much ammo can mow through anything."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_magazines_32_32.dmi'
	icon_state = "firestorm_pan"
	base_icon_state = "firestorm_pan"
	caliber = "Shiptest .44 Roumain"
	ammo_type = /obj/item/ammo_casing/shiptest/a44roum
	max_ammo = 40
	count_icon_states = null
	w_class = WEIGHT_CLASS_NORMAL

/obj/item/ammo_box/magazine/shiptest_field/c44_firestorm_mag/pan/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/internal/shiptest/vickland
	name = "Vickland battle rifle internal magazine"
	ammo_type = /obj/item/ammo_casing/shiptest/a8_50r
	caliber = "Shiptest 8x50mmR"
	max_ammo = 10
	start_empty = FALSE

/obj/item/ammo_box/magazine/internal/shiptest/vickland/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_field/illestren_a850r
	name = "en bloc clip (8x50mmR)"
	desc = "A 5-round en bloc clip for the Illestren Hunting Rifle. These rounds do good damage with significant armor penetration."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_magazines_32_32.dmi'
	icon_state = "enbloc_858"
	base_icon_state = "enbloc_858"
	caliber = "Shiptest 8x50mmR"
	ammo_type = /obj/item/ammo_casing/shiptest/a8_50r
	max_ammo = 5
	count_icon_states = list("5" = "enbloc_858-5", "4" = "enbloc_858-4", "3" = "enbloc_858-3", "2" = "enbloc_858-2", "1" = "enbloc_858-1", "0" = "enbloc_858-0")
	w_class = WEIGHT_CLASS_TINY

/obj/item/ammo_box/magazine/shiptest_field/illestren_a850r/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/internal/shiptest/boltaction_polymer
	name = "polymer bolt action rifle internal magazine"
	ammo_type = /obj/item/ammo_casing/shiptest/a762_40
	caliber = "Shiptest 7.62x40mm"
	max_ammo = 5
	start_empty = FALSE

/obj/item/ammo_box/magazine/internal/shiptest/boltaction_polymer/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/internal/shiptest/boltaction_smile
	name = "smile internal magazine"
	ammo_type = /obj/item/ammo_casing/shiptest/a300
	caliber = "Shiptest a300"
	max_ammo = 5
	start_empty = FALSE

/obj/item/ammo_box/magazine/internal/shiptest/boltaction_smile/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/internal/shiptest/boltaction_solgov
	name = "SSG-669C internal magazine"
	ammo_type = /obj/item/ammo_casing/shiptest/a858
	caliber = "Shiptest a858"
	max_ammo = 5
	start_empty = FALSE

/obj/item/ammo_box/magazine/internal/shiptest/boltaction_solgov/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_field/sniper_rounds
	name = "anti-material rifle magazine (.50 BMG)"
	desc = "A large, heavy 6-round box magazine designed for the sniper rifle. These rounds deal absurd damage, able to delimb targets, knock them on their feet, and bypass most protective equipment."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_magazines_32_32.dmi'
	icon_state = "50bmgsniper_mag-1"
	base_icon_state = "50bmgsniper_mag"
	caliber = "Shiptest .50 BMG"
	ammo_type = /obj/item/ammo_casing/shiptest/p50
	max_ammo = 6
	count_icon_states = list("1" = "50bmgsniper_mag-1", "0" = "50bmgsniper_mag-0")
	w_class = WEIGHT_CLASS_NORMAL

/obj/item/ammo_box/magazine/shiptest_field/sniper_rounds/penetrator
	name = "anti-material rifle magazine (.50 BMG penetrator)"
	desc = "A large, heavy 5-round box magazine designed for the sniper rifle. These penetrator rounds deal incredible damage and will penetrate most structures, though they don't knock down or delimb targets."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_magazines_32_32.dmi'
	icon_state = "50bmgsniper_mag-1"
	base_icon_state = "50bmgsniper_mag"
	caliber = "Shiptest .50 BMG"
	ammo_type = /obj/item/ammo_casing/shiptest/p50/penetrator
	max_ammo = 5
	count_icon_states = list("1" = "50bmgsniper_mag-1", "0" = "50bmgsniper_mag-0")
	w_class = WEIGHT_CLASS_NORMAL

/obj/item/ammo_box/magazine/shiptest_field/sniper_rounds/soporific
	name = "anti-material rifle magazine (.50 BMG soporific)"
	desc = "A large, heavy 3-round box magazine designed for the sniper rifle. These soporific rounds are completely non-lethal, but render targets asleep for a little under a minute."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_magazines_32_32.dmi'
	icon_state = "50bmgsniper_mag-1"
	base_icon_state = "50bmgsniper_mag"
	caliber = "Shiptest .50 BMG"
	ammo_type = /obj/item/ammo_casing/shiptest/p50/soporific
	max_ammo = 3
	count_icon_states = list("1" = "50bmgsniper_mag-1", "0" = "50bmgsniper_mag-0")
	w_class = WEIGHT_CLASS_NORMAL

/obj/item/ammo_box/magazine/shiptest_field/sniper_rounds/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_field/g36
	name = "\improper G36 magazine"
	desc = "Polymer 30-round standart assault rifle magazine 5.56x45mm."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_magazines_32_32.dmi'
	icon_state = "g36_mag"
	base_icon_state = "g36_mag"
	caliber = "Shiptest 5.56x45mm"
	ammo_type = /obj/item/ammo_casing/shiptest/a556_45
	max_ammo = 30
	count_icon_states = list("1" = "g36_mag-1", "0" = "g36_mag-0")
	w_class = WEIGHT_CLASS_SMALL

/obj/item/ammo_box/magazine/shiptest_field/g36/drum
	custom_materials = list(/datum/material/iron = SHEET_MATERIAL_AMOUNT + 75 * 2 * SMALL_MATERIAL_AMOUNT)
	name = "\improper G36 drum magazine"
	desc = "Polymer 75-round assault rifle drum 5.56x45mm."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_magazines_32_32.dmi'
	icon_state = "g36drum_mag"
	base_icon_state = "g36drum_mag"
	caliber = "Shiptest 5.56x45mm"
	ammo_type = /obj/item/ammo_casing/shiptest/a556_45
	max_ammo = 75
	count_icon_states = list("1" = "g36drum_mag-1", "0" = "g36drum_mag-0")
	w_class = WEIGHT_CLASS_SMALL

/obj/item/ammo_box/magazine/shiptest_field/g36/drum/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_field/g36/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_field/g36/sh
	name = "\improper G36-SH magazine"
	desc = "Polymer 20-round assault rifle magazine 5.56x45mm."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_magazines_32_32.dmi'
	icon_state = "g36sh_mag"
	base_icon_state = "g36sh_mag"
	caliber = "Shiptest 5.56x45mm"
	ammo_type = /obj/item/ammo_casing/shiptest/a556_45
	max_ammo = 20
	count_icon_states = list("1" = "g36sh_mag-1", "0" = "g36sh_mag-0")
	w_class = WEIGHT_CLASS_SMALL

/obj/item/ammo_box/magazine/shiptest_field/g36/sh/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_field/morita1
	name = "\improper assault rifle magazine (.308)"
	desc = "A simple assault rifle magazine designed to chamber .308."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_magazines_32_32.dmi'
	icon_state = "morita1_mag"
	base_icon_state = "morita1_mag"
	caliber = "Shiptest .308"
	ammo_type = /obj/item/ammo_casing/shiptest/a308
	max_ammo = 25
	count_icon_states = list("1" = "morita1_mag-1", "0" = "morita1_mag-0")
	w_class = WEIGHT_CLASS_SMALL

/obj/item/ammo_box/magazine/shiptest_field/morita1/drum
	name = "\improper drum assault rifle magazine (.308)"
	desc = "A simple assault rifle magazine designed to chamber .308."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_magazines_32_32.dmi'
	icon_state = "morita1_drum_mag"
	base_icon_state = "morita1_drum_mag"
	caliber = "Shiptest .308"
	ammo_type = /obj/item/ammo_casing/shiptest/a308
	max_ammo = 50
	count_icon_states = list("1" = "morita1_drum_mag-1", "0" = "morita1_drum_mag-0")
	w_class = WEIGHT_CLASS_SMALL

/obj/item/ammo_box/magazine/shiptest_field/morita1/drum/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_field/morita1/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_field/morita1/small
	name = "\improper small assault rifle magazine (.308)"
	desc = "A simple assault rifle magazine designed to chamber .308."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_magazines_32_32.dmi'
	icon_state = "morita1_small_mag"
	base_icon_state = "morita1_small_mag"
	caliber = "Shiptest .308"
	ammo_type = /obj/item/ammo_casing/shiptest/a308
	max_ammo = 10
	count_icon_states = list("1" = "morita1_small_mag-1", "0" = "morita1_small_mag-0")
	w_class = WEIGHT_CLASS_SMALL

/obj/item/ammo_box/magazine/shiptest_field/morita1/small/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_field/saiga
	name = "\improper saiga 6 bullet short magazine"
	desc = "A simple saiga magazine designed to chamber .410."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_magazines_32_32.dmi'
	icon_state = "6_bullet-1"
	base_icon_state = "6_bullet"
	caliber = "Shiptest 410x76mm"
	ammo_type = /obj/item/ammo_casing/shiptest/a410
	max_ammo = 6
	count_icon_states = list("1" = "6_bullet-1", "0" = "6_bullet-0")
	w_class = WEIGHT_CLASS_SMALL

/obj/item/ammo_box/magazine/shiptest_field/saiga/drum
	name = "\improper saiga 14 bullet drum magazine"
	desc = "A simple saiga magazine designed to chamber 410x76mm."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_magazines_32_32.dmi'
	icon_state = "drum-1"
	base_icon_state = "drum"
	caliber = "Shiptest 410x76mm"
	ammo_type = /obj/item/ammo_casing/shiptest/a410
	max_ammo = 14
	count_icon_states = list("1" = "drum-1", "0" = "drum-0")
	w_class = WEIGHT_CLASS_NORMAL

/obj/item/ammo_box/magazine/shiptest_field/saiga/drum/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_field/saiga/drum/flechette
	name = "shotgun drum magazine (12g flechette)"
	desc = "A simple saiga magazine designed to chamber 410x76mm."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_magazines_32_32.dmi'
	icon_state = "drum_flechette-1"
	base_icon_state = "drum"
	caliber = "Shiptest 410x76mm"
	ammo_type = /obj/item/ammo_casing/shiptest/a410/a410_flechette
	max_ammo = 14
	count_icon_states = list("1" = "drum-1", "0" = "drum-0")
	w_class = WEIGHT_CLASS_NORMAL

/obj/item/ammo_box/magazine/shiptest_field/saiga/drum/slug
	name = "shotgun drum magazine (12g slugs)"
	desc = "A simple saiga magazine designed to chamber 410x76mm."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_magazines_32_32.dmi'
	icon_state = "drum_slug-1"
	base_icon_state = "drum"
	caliber = "Shiptest 410x76mm"
	ammo_type = /obj/item/ammo_casing/shiptest/a410/a410_slug
	max_ammo = 14
	count_icon_states = list("1" = "drum-1", "0" = "drum-0")
	w_class = WEIGHT_CLASS_NORMAL

/obj/item/ammo_box/magazine/shiptest_field/saiga/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_field/saiga/flechette
	name = "shotgun magazine (12g flechette)"
	desc = "A simple saiga magazine designed to chamber .410."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_magazines_32_32.dmi'
	icon_state = "6_bullet_flechette-1"
	base_icon_state = "6_bullet"
	caliber = "Shiptest 410x76mm"
	ammo_type = /obj/item/ammo_casing/shiptest/a410/a410_flechette
	max_ammo = 6
	count_icon_states = list("1" = "6_bullet-1", "0" = "6_bullet-0")
	w_class = WEIGHT_CLASS_SMALL

/obj/item/ammo_box/magazine/shiptest_field/saiga/medium
	name = "\improper saiga 9 bullet magazine"
	desc = "A simple saiga magazine designed to chamber 410x76mm."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_magazines_32_32.dmi'
	icon_state = "9_bullet-1"
	base_icon_state = "9_bullet"
	caliber = "Shiptest 410x76mm"
	ammo_type = /obj/item/ammo_casing/shiptest/a410
	max_ammo = 9
	count_icon_states = list("1" = "9_bullet-1", "0" = "9_bullet-0")
	w_class = WEIGHT_CLASS_SMALL

/obj/item/ammo_box/magazine/shiptest_field/saiga/medium/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_field/saiga/medium/flechette
	name = "shotgun medium magazine (12g flechette)"
	desc = "A simple saiga magazine designed to chamber 410x76mm."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_magazines_32_32.dmi'
	icon_state = "9_bullet_flechette-1"
	base_icon_state = "9_bullet"
	caliber = "Shiptest 410x76mm"
	ammo_type = /obj/item/ammo_casing/shiptest/a410/a410_flechette
	max_ammo = 9
	count_icon_states = list("1" = "9_bullet-1", "0" = "9_bullet-0")
	w_class = WEIGHT_CLASS_SMALL

/obj/item/ammo_box/magazine/shiptest_field/saiga/medium/slug
	name = "shotgun medium magazine (12g slugs)"
	desc = "A simple saiga magazine designed to chamber 410x76mm."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_magazines_32_32.dmi'
	icon_state = "9_bullet_slug-1"
	base_icon_state = "9_bullet"
	caliber = "Shiptest 410x76mm"
	ammo_type = /obj/item/ammo_casing/shiptest/a410/a410_slug
	max_ammo = 9
	count_icon_states = list("1" = "9_bullet-1", "0" = "9_bullet-0")
	w_class = WEIGHT_CLASS_SMALL

/obj/item/ammo_box/magazine/shiptest_field/saiga/slug
	name = "shotgun magazine (12g slugs)"
	desc = "A simple saiga magazine designed to chamber .410."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_magazines_32_32.dmi'
	icon_state = "6_bullet_slug-1"
	base_icon_state = "6_bullet"
	caliber = "Shiptest 410x76mm"
	ammo_type = /obj/item/ammo_casing/shiptest/a410/a410_slug
	max_ammo = 6
	count_icon_states = list("1" = "6_bullet-1", "0" = "6_bullet-0")
	w_class = WEIGHT_CLASS_SMALL

/obj/item/ammo_box/magazine/shiptest_field/swiss
	name = "\improper Swiss Cheese Magazine (5.56x42mm CLIP)"
	desc = "A deft, 30-round magazine for the Swiss Cheese assault rifle. These rounds do moderate damage with good armor penetration."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_magazines_32_32.dmi'
	icon_state = "swissmag-1"
	base_icon_state = "swissmag"
	caliber = "5.56x42mm CLIP"
	ammo_type = /obj/item/ammo_casing/shiptest/a556_42
	max_ammo = 30
	count_icon_states = list("1" = "swissmag-1", "0" = "swissmag-0")
	w_class = WEIGHT_CLASS_SMALL

/obj/item/ammo_box/magazine/shiptest_field/swiss/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_field/pistol556mm
	name = "Pistole C magazine (5.56mm HITP caseless)"
	desc = "A 12-round, double-stack magazine for the Pistole C pistol. These rounds do okay damage with average performance against armor."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_magazines_32_32.dmi'
	icon_state = "pistolec_mag-12"
	base_icon_state = "pistolec_mag"
	caliber = "Shiptest 5.56mm caseless"
	ammo_type = /obj/item/ammo_casing/shiptest/c556mm
	max_ammo = 12
	count_icon_states = list("12" = "pistolec_mag-12", "10" = "pistolec_mag-10", "5" = "pistolec_mag-5", "1" = "pistolec_mag-1", "0" = "pistolec_mag-0")
	w_class = WEIGHT_CLASS_SMALL

/obj/item/ammo_box/magazine/shiptest_field/pistol556mm/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_field/m12_shredder
	name = "belt box (12g)"
	desc = "A 40-round belt box for the Shredder heavy machine gun."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_magazines_32_32.dmi'
	icon_state = "shredder_mag-1"
	base_icon_state = "shredder_mag"
	caliber = "Shiptest 12ga"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/buckshot
	max_ammo = 40
	count_icon_states = list("1" = "shredder_mag-1", "0" = "shredder_mag-0")
	w_class = WEIGHT_CLASS_NORMAL

/obj/item/ammo_box/magazine/shiptest_field/m12_shredder/slug
	name = "belt box (12g slug)"
	desc = "A 40-round belt box for the Shredder heavy machine gun."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_magazines_32_32.dmi'
	icon_state = "shredder_mag_slug-1"
	base_icon_state = "shredder_mag_slug"
	caliber = "Shiptest 12ga"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun
	max_ammo = 40
	count_icon_states = list("1" = "shredder_mag_slug-1", "0" = "shredder_mag_slug-0")
	w_class = WEIGHT_CLASS_NORMAL

/obj/item/ammo_box/magazine/shiptest_field/m12_shredder/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_field/rifle47x33mm
	custom_materials = list(/datum/material/iron = SHEET_MATERIAL_AMOUNT + 100 * 2 * SMALL_MATERIAL_AMOUNT)
	name = "\improper Solarian LMG magazine (4.73x33mm caseless)"
	desc = "A large, 100-round magazine for the Solar machine gun. These rounds do moderate damage with good armor penetration."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_magazines_32_32.dmi'
	icon_state = "47x33mm-50"
	base_icon_state = "47x33mm"
	caliber = "Shiptest 4.73x33mm caseless"
	ammo_type = /obj/item/ammo_casing/shiptest/c47x33mm
	max_ammo = 100
	count_icon_states = list("50" = "47x33mm-50", "45" = "47x33mm-45", "40" = "47x33mm-40", "35" = "47x33mm-35", "30" = "47x33mm-30", "25" = "47x33mm-25", "20" = "47x33mm-20", "15" = "47x33mm-15", "10" = "47x33mm-10", "5" = "47x33mm-5", "0" = "47x33mm-0")
	w_class = WEIGHT_CLASS_NORMAL

/obj/item/ammo_box/magazine/shiptest_field/rifle47x33mm/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_field/m12g_bulldog
	name = "shotgun box magazine (12g buckshot)"
	desc = "A single-stack, 8-round box magazine for the Bulldog shotgun and it's derivatives."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_magazines_32_32.dmi'
	icon_state = "bulldog_mag-1"
	base_icon_state = "bulldog_mag"
	caliber = "Shiptest 12ga"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/buckshot
	max_ammo = 8
	count_icon_states = list("1" = "bulldog_mag-1", "0" = "bulldog_mag-0")
	w_class = WEIGHT_CLASS_SMALL

/obj/item/ammo_box/magazine/shiptest_field/m12g_bulldog/drum
	name = "shotgun drum magazine (12g buckshot)"
	desc = "A bulky 12-round drum designed for the Bulldog shotgun and it's derivatives."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_magazines_32_32.dmi'
	icon_state = "bulldog_drum-1"
	base_icon_state = "bulldog_drum"
	caliber = "Shiptest 12ga"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/buckshot
	max_ammo = 12
	count_icon_states = list("1" = "bulldog_drum-1", "0" = "bulldog_drum-0")
	w_class = WEIGHT_CLASS_NORMAL

/obj/item/ammo_box/magazine/shiptest_field/m12g_bulldog/drum/dragon
	name = "shotgun drum magazine (12g dragon's breath)"
	desc = "A bulky 12-round drum designed for the Bulldog shotgun and it's derivatives."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_magazines_32_32.dmi'
	icon_state = "bulldog_drum-1"
	base_icon_state = "bulldog_drum"
	caliber = "Shiptest 12ga"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/dragonsbreath
	max_ammo = 12
	count_icon_states = list("1" = "bulldog_drum-1", "0" = "bulldog_drum-0")
	w_class = WEIGHT_CLASS_NORMAL

/obj/item/ammo_box/magazine/shiptest_field/m12g_bulldog/drum/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_field/m12g_bulldog/drum/meteor
	name = "shotgun drum magazine (12g meteor slugs)"
	desc = "A bulky 12-round drum designed for the Bulldog shotgun and it's derivatives."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_magazines_32_32.dmi'
	icon_state = "bulldog_drum-1"
	base_icon_state = "bulldog_drum"
	caliber = "Shiptest 12ga"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/meteorslug
	max_ammo = 12
	count_icon_states = list("1" = "bulldog_drum-1", "0" = "bulldog_drum-0")
	w_class = WEIGHT_CLASS_NORMAL

/obj/item/ammo_box/magazine/shiptest_field/m12g_bulldog/drum/slug
	name = "shotgun drum magazine (12g slugs)"
	desc = "A bulky 12-round drum designed for the Bulldog shotgun and it's derivatives."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_magazines_32_32.dmi'
	icon_state = "bulldog_drum-1"
	base_icon_state = "bulldog_drum"
	caliber = "Shiptest 12ga"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun
	max_ammo = 12
	count_icon_states = list("1" = "bulldog_drum-1", "0" = "bulldog_drum-0")
	w_class = WEIGHT_CLASS_NORMAL

/obj/item/ammo_box/magazine/shiptest_field/m12g_bulldog/drum/stun
	name = "shotgun drum magazine (12g taser slugs)"
	desc = "A bulky 12-round drum designed for the Bulldog shotgun and it's derivatives."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_magazines_32_32.dmi'
	icon_state = "bulldog_drum-1"
	base_icon_state = "bulldog_drum"
	caliber = "Shiptest 12ga"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/stunslug
	max_ammo = 12
	count_icon_states = list("1" = "bulldog_drum-1", "0" = "bulldog_drum-0")
	w_class = WEIGHT_CLASS_NORMAL

/obj/item/ammo_box/magazine/shiptest_field/m12g_bulldog/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_field/m12g_bulldog/slug
	name = "shotgun box magazine (12g Slugs)"
	desc = "A single-stack, 8-round box magazine for the Bulldog shotgun and it's derivatives."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_magazines_32_32.dmi'
	icon_state = "bulldog_mag-1"
	base_icon_state = "bulldog_mag"
	caliber = "Shiptest 12ga"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun
	max_ammo = 8
	count_icon_states = list("1" = "bulldog_mag-1", "0" = "bulldog_mag-0")
	w_class = WEIGHT_CLASS_SMALL

/obj/item/ammo_box/magazine/internal/shiptest/hammer
	name = "oneshot rocket launcher magazine"
	ammo_type = /obj/item/ammo_casing/rocket
	caliber = CALIBER_84MM
	max_ammo = 1
	start_empty = FALSE

/obj/item/ammo_box/magazine/internal/shiptest/shot_buckmaster
	name = "Buckmaster internal magazine"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/buckshot
	caliber = "Shiptest 12ga"
	max_ammo = 6
	start_empty = FALSE

/obj/item/ammo_box/magazine/internal/shiptest/shot_buckmaster/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/internal/shiptest/shot_tube_rubbershot
	name = "dual feed shotgun internal tube"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/rubbershot
	caliber = "Shiptest 12ga"
	max_ammo = 5
	start_empty = FALSE

/obj/item/ammo_box/magazine/internal/shiptest/shot_tube_rubbershot/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_field/m12g_slammer
	name = "slammer box magazine (12g buckshot)"
	desc = "A single-stack, 6-round box magazine for the Slammer shotgun and it's derivatives."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_magazines_32_32.dmi'
	icon_state = "slammer_mag-1"
	base_icon_state = "slammer_mag"
	caliber = "Shiptest 12ga"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/buckshot
	max_ammo = 6
	count_icon_states = list("1" = "slammer_mag-1", "0" = "slammer_mag-0")
	w_class = WEIGHT_CLASS_SMALL

/obj/item/ammo_box/magazine/shiptest_field/m12g_slammer/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/internal/shiptest/shot_brimstone
	name = "shotgun internal magazine"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/buckshot
	caliber = "Shiptest 12ga"
	max_ammo = 5
	start_empty = FALSE

/obj/item/ammo_box/magazine/internal/shiptest/shot_brimstone/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_field/cm15_12g
	name = "CM-15 magazine (12g buckshot)"
	desc = "An almost straight, 8-round magazine designed for the CM-15 shotgun."
	icon = 'modular_rimstation/shiptest_weapons/icons/game_magazines_32_32.dmi'
	icon_state = "cm15_mag-1"
	base_icon_state = "cm15_mag"
	caliber = "Shiptest 12ga"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/buckshot
	max_ammo = 8
	count_icon_states = list("1" = "cm15_mag-1", "0" = "cm15_mag-0")
	w_class = WEIGHT_CLASS_SMALL

/obj/item/ammo_box/magazine/shiptest_field/cm15_12g/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/shiptest_field/cm15_12g/incendiary
	name = "CM-15 magazine (12g incendiary)"
	desc = "An almost straight, 8-round magazine designed for the CM-15 shotgun. This one was loaded with incendiary slugs. Be careful!"
	icon = 'modular_rimstation/shiptest_weapons/icons/game_magazines_32_32.dmi'
	icon_state = "cm15_mag-1"
	base_icon_state = "cm15_mag"
	caliber = "Shiptest 12ga"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/incendiary
	max_ammo = 8
	count_icon_states = list("1" = "cm15_mag-1", "0" = "cm15_mag-0")
	w_class = WEIGHT_CLASS_SMALL

/obj/item/ammo_box/magazine/internal/shiptest/shot_beacon
	name = "beacon internal magazine"
	ammo_type = /obj/item/ammo_casing/shiptest/a4570
	caliber = "Shiptest .45-70"
	max_ammo = 2
	start_empty = FALSE

/obj/item/ammo_box/magazine/internal/shiptest/shot_beacon/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/internal/shiptest/shot_riot
	name = "riot shotgun internal magazine"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/buckshot
	caliber = "Shiptest 12ga"
	max_ammo = 8
	start_empty = FALSE

/obj/item/ammo_box/magazine/internal/shiptest/shot_riot/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/internal/shiptest/shot_gaboon
	name = "gaboon internal magazine"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/buckshot
	caliber = "Shiptest 12ga"
	max_ammo = 5
	start_empty = FALSE

/obj/item/ammo_box/magazine/internal/shiptest/shot_gaboon/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/internal/shiptest/shot_improvised
	name = "improvised shotgun internal magazine"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/improvised
	caliber = "Shiptest 12ga"
	max_ammo = 1
	start_empty = FALSE

/obj/item/ammo_box/magazine/internal/shiptest/shot_improvised/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/internal/shiptest/shot_twobore
	name = "two-bore shotgun internal magazine"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/buckshot/twobore
	caliber = "Shiptest twobore"
	max_ammo = 2
	start_empty = FALSE

/obj/item/ammo_box/magazine/internal/shiptest/shot_twobore/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/internal/shiptest/shot_dual
	name = "double-barrel shotgun internal magazine"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/beanbag
	caliber = "Shiptest 12ga"
	max_ammo = 2
	start_empty = FALSE

/obj/item/ammo_box/magazine/internal/shiptest/shot_dual/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/internal/shiptest/shot_winchester
	name = "winchester internal magazine"
	ammo_type = /obj/item/ammo_casing/shiptest/c38
	caliber = "Shiptest .38"
	max_ammo = 12
	start_empty = FALSE

/obj/item/ammo_box/magazine/internal/shiptest/shot_winchester/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/internal/shiptest/shot_winchester_absolution
	name = "absolution internal magazine"
	ammo_type = /obj/item/ammo_casing/shiptest/a357
	caliber = "Shiptest .357"
	max_ammo = 8
	start_empty = FALSE

/obj/item/ammo_box/magazine/internal/shiptest/shot_winchester_absolution/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/internal/shiptest/shot_winchester_conflagration
	name = "conflagration internal magazine"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/buckshot
	caliber = "Shiptest 12ga"
	max_ammo = 5
	start_empty = FALSE

/obj/item/ammo_box/magazine/internal/shiptest/shot_winchester_conflagration/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/internal/shiptest/shot_winchester_pyre
	name = "pyre internal magazine"
	ammo_type = /obj/item/ammo_casing/shiptest/a4570
	caliber = "Shiptest .45-70"
	max_ammo = 5
	start_empty = FALSE

/obj/item/ammo_box/magazine/internal/shiptest/shot_winchester_pyre/empty
	start_empty = TRUE

/obj/item/ammo_box/magazine/internal/shiptest/shot_tube_rubbershot/buckshot
	name = "dual feed shotgun internal tube"
	ammo_type = /obj/item/ammo_casing/shiptest/shotgun/buckshot
	start_empty = FALSE

/obj/item/ammo_box/magazine/internal/shiptest/shot_tube_rubbershot/buckshot/empty
	start_empty = TRUE

/obj/item/ammo_box/speedloader/shiptest/a300
	name = "stripper clip (.300 Magnum)"
	desc = "A 5-round stripper clip for the Scout Rifle. These rounds do great damage with significant armor penetration."
	ammo_type = /obj/item/ammo_casing/shiptest/a300
	caliber = "Shiptest a300"
	max_ammo = 5
	multiple_sprites = AMMO_BOX_PER_BULLET
	icon = 'modular_rimstation/shiptest_weapons/icons/game_speedloaders.dmi'
	icon_state = "300m"
	base_icon_state = "300m"
	multiple_sprite_use_base = TRUE

/obj/item/ammo_box/speedloader/shiptest/a300/empty
	name = "stripper clip (.300 Magnum)"
	desc = "A 5-round stripper clip for the Scout Rifle. These rounds do great damage with significant armor penetration."
	ammo_type = /obj/item/ammo_casing/shiptest/a300
	caliber = "Shiptest a300"
	max_ammo = 5
	multiple_sprites = AMMO_BOX_PER_BULLET
	icon = 'modular_rimstation/shiptest_weapons/icons/game_speedloaders.dmi'
	icon_state = "300m"
	base_icon_state = "300m"
	multiple_sprite_use_base = TRUE
	start_empty = TRUE

/obj/item/ammo_box/speedloader/shiptest/a357
	name = "speed loader (.357)"
	desc = "A 6-round speed loader for quickly reloading .357 revolvers. These rounds do good damage with average performance against armor."
	ammo_type = /obj/item/ammo_casing/shiptest/a357
	caliber = "Shiptest .357"
	max_ammo = 6
	multiple_sprites = AMMO_BOX_PER_BULLET
	icon = 'modular_rimstation/shiptest_weapons/icons/game_speedloaders.dmi'
	icon_state = "speedloader_357-6"
	base_icon_state = "speedloader_357"
	multiple_sprite_use_base = TRUE

/obj/item/ammo_box/speedloader/shiptest/a357/empty
	name = "speed loader (.357)"
	desc = "A 6-round speed loader for quickly reloading .357 revolvers. These rounds do good damage with average performance against armor."
	ammo_type = /obj/item/ammo_casing/shiptest/a357
	caliber = "Shiptest .357"
	max_ammo = 6
	multiple_sprites = AMMO_BOX_PER_BULLET
	icon = 'modular_rimstation/shiptest_weapons/icons/game_speedloaders.dmi'
	icon_state = "speedloader_357-6"
	base_icon_state = "speedloader_357"
	multiple_sprite_use_base = TRUE
	start_empty = TRUE

/obj/item/ammo_box/speedloader/shiptest/a357/hp
	name = "speed loader (.357 hollow point)"
	desc = "A 6-round speed loader for quickly reloading .357 revolvers. These hollow point rounds do incredible damage against soft targets, but are nearly ineffective against armored ones."
	ammo_type = /obj/item/ammo_casing/shiptest/a357/hp
	caliber = "Shiptest .357"
	max_ammo = 6
	multiple_sprites = AMMO_BOX_PER_BULLET
	icon = 'modular_rimstation/shiptest_weapons/icons/game_speedloaders.dmi'
	icon_state = "speedloader_357-6"
	base_icon_state = "speedloader_357"
	multiple_sprite_use_base = TRUE

/obj/item/ammo_box/speedloader/shiptest/a357/match
	name = "speed loader (.357 match)"
	desc = "A 6-round speed loader for quickly reloading .357 revolvers. These match rounds travel faster, perform better against armor, and can ricochet off targets."
	ammo_type = /obj/item/ammo_casing/shiptest/a357/match
	caliber = "Shiptest .357"
	max_ammo = 6
	multiple_sprites = AMMO_BOX_PER_BULLET
	icon = 'modular_rimstation/shiptest_weapons/icons/game_speedloaders.dmi'
	icon_state = "speedloader_357-6"
	base_icon_state = "speedloader_357"
	multiple_sprite_use_base = TRUE

/obj/item/ammo_box/speedloader/shiptest/a44roum_speedloader
	name = "speed loader (.44)"
	desc = "Designed to quickly reload revolvers."
	ammo_type = /obj/item/ammo_casing/shiptest/a44roum
	caliber = "Shiptest .44 Roumain"
	max_ammo = 6
	multiple_sprites = AMMO_BOX_PER_BULLET
	icon = 'modular_rimstation/shiptest_weapons/icons/game_speedloaders.dmi'
	icon_state = "speedloader_38-6"
	base_icon_state = "speedloader_38"
	multiple_sprite_use_base = TRUE

/obj/item/ammo_box/speedloader/shiptest/a44roum_speedloader/empty
	name = "speed loader (.44)"
	desc = "Designed to quickly reload revolvers."
	ammo_type = /obj/item/ammo_casing/shiptest/a44roum
	caliber = "Shiptest .44 Roumain"
	max_ammo = 6
	multiple_sprites = AMMO_BOX_PER_BULLET
	icon = 'modular_rimstation/shiptest_weapons/icons/game_speedloaders.dmi'
	icon_state = "speedloader_38-6"
	base_icon_state = "speedloader_38"
	multiple_sprite_use_base = TRUE
	start_empty = TRUE

/obj/item/ammo_box/speedloader/shiptest/a4570
	name = "stripper clip (.45-70)"
	desc = "A 5-round stripper clip for the Pyre Rifle. These rounds do devastating damage with average armor penetration."
	ammo_type = /obj/item/ammo_casing/shiptest/a4570
	caliber = "Shiptest .45-70"
	max_ammo = 5
	multiple_sprites = AMMO_BOX_PER_BULLET
	icon = 'modular_rimstation/shiptest_weapons/icons/game_speedloaders.dmi'
	icon_state = "850-5"
	base_icon_state = "850"
	multiple_sprite_use_base = TRUE

/obj/item/ammo_box/speedloader/shiptest/a4570/empty
	name = "stripper clip (.45-70)"
	desc = "A 5-round stripper clip for the Pyre Rifle. These rounds do devastating damage with average armor penetration."
	ammo_type = /obj/item/ammo_casing/shiptest/a4570
	caliber = "Shiptest .45-70"
	max_ammo = 5
	multiple_sprites = AMMO_BOX_PER_BULLET
	icon = 'modular_rimstation/shiptest_weapons/icons/game_speedloaders.dmi'
	icon_state = "850-5"
	base_icon_state = "850"
	multiple_sprite_use_base = TRUE
	start_empty = TRUE

/obj/item/ammo_box/speedloader/shiptest/a858
	name = "stripper clip (8x58mm)"
	desc = "A 5-round stripper clip for the SSG-669C rifle. These rounds do good damage with significant armor penetration."
	ammo_type = /obj/item/ammo_casing/shiptest/a858
	caliber = "Shiptest a858"
	max_ammo = 5
	multiple_sprites = AMMO_BOX_PER_BULLET
	icon = 'modular_rimstation/shiptest_weapons/icons/game_speedloaders.dmi'
	icon_state = "enbloc_858"
	base_icon_state = "enbloc_858"
	multiple_sprite_use_base = TRUE

/obj/item/ammo_box/speedloader/shiptest/a858/empty
	name = "stripper clip (8x58mm)"
	desc = "A 5-round stripper clip for the SSG-669C rifle. These rounds do good damage with significant armor penetration."
	ammo_type = /obj/item/ammo_casing/shiptest/a858
	caliber = "Shiptest a858"
	max_ammo = 5
	multiple_sprites = AMMO_BOX_PER_BULLET
	icon = 'modular_rimstation/shiptest_weapons/icons/game_speedloaders.dmi'
	icon_state = "enbloc_858"
	base_icon_state = "enbloc_858"
	multiple_sprite_use_base = TRUE
	start_empty = TRUE

/obj/item/ammo_box/speedloader/shiptest/c38
	name = "speed loader (.38 special)"
	desc = "A 6-round speed loader for quickly reloading .38 special revolvers. These rounds do okay damage, but struggle against armor."
	ammo_type = /obj/item/ammo_casing/shiptest/c38
	caliber = "Shiptest .38"
	max_ammo = 6
	multiple_sprites = AMMO_BOX_PER_BULLET
	icon = 'modular_rimstation/shiptest_weapons/icons/game_speedloaders.dmi'
	icon_state = "speedloader_38-6"
	base_icon_state = "speedloader_38"
	multiple_sprite_use_base = TRUE

/obj/item/ammo_box/speedloader/shiptest/c38/dumdum
	name = "speed loader (.38 dum-dum)"
	desc = "A 6-round speed loader for quickly reloading .38 special revolvers. These dum-dum bullets shatter on impact and embed in the target's innards. However, they're nearly ineffective against armor and do okay damage."
	ammo_type = /obj/item/ammo_casing/shiptest/c38/dumdum
	caliber = "Shiptest .38"
	max_ammo = 6
	multiple_sprites = AMMO_BOX_PER_BULLET
	icon = 'modular_rimstation/shiptest_weapons/icons/game_speedloaders.dmi'
	icon_state = "speedloader_38-6"
	base_icon_state = "speedloader_38"
	multiple_sprite_use_base = TRUE

/obj/item/ammo_box/speedloader/shiptest/c38/empty
	name = "speed loader (.38 special)"
	desc = "A 6-round speed loader for quickly reloading .38 special revolvers. These rounds do okay damage, but struggle against armor."
	ammo_type = /obj/item/ammo_casing/shiptest/c38
	caliber = "Shiptest .38"
	max_ammo = 6
	multiple_sprites = AMMO_BOX_PER_BULLET
	icon = 'modular_rimstation/shiptest_weapons/icons/game_speedloaders.dmi'
	icon_state = "speedloader_38-6"
	base_icon_state = "speedloader_38"
	multiple_sprite_use_base = TRUE
	start_empty = TRUE

/obj/item/ammo_box/speedloader/shiptest/c38/hotshot
	name = "speed loader (.38 hot shot)"
	desc = "A 6-round speed loader for quickly reloading .38 special revolvers. These hot shot bullets contain an incendiary payload that set targets alight."
	ammo_type = /obj/item/ammo_casing/shiptest/c38/hotshot
	caliber = "Shiptest .38"
	max_ammo = 6
	multiple_sprites = AMMO_BOX_PER_BULLET
	icon = 'modular_rimstation/shiptest_weapons/icons/game_speedloaders.dmi'
	icon_state = "speedloader_38-6"
	base_icon_state = "speedloader_38"
	multiple_sprite_use_base = TRUE

/obj/item/ammo_box/speedloader/shiptest/c38/iceblox
	name = "speed loader (.38 iceblox)"
	desc = "A 6-round speed loader for quickly reloading .38 special revolvers. These iceblox bullets contain a cryogenic payload that chills targets."
	ammo_type = /obj/item/ammo_casing/shiptest/c38/iceblox
	caliber = "Shiptest .38"
	max_ammo = 6
	multiple_sprites = AMMO_BOX_PER_BULLET
	icon = 'modular_rimstation/shiptest_weapons/icons/game_speedloaders.dmi'
	icon_state = "speedloader_38-6"
	base_icon_state = "speedloader_38"
	multiple_sprite_use_base = TRUE

/obj/item/ammo_box/speedloader/shiptest/c38/match
	name = "speed loader (.38 match)"
	desc = "A 6-round speed loader for quickly reloading .38 special revolvers. These match rounds travel faster, perform better against armor, and can ricochet off targets."
	ammo_type = /obj/item/ammo_casing/shiptest/c38/match
	caliber = "Shiptest .38"
	max_ammo = 6
	multiple_sprites = AMMO_BOX_PER_BULLET
	icon = 'modular_rimstation/shiptest_weapons/icons/game_speedloaders.dmi'
	icon_state = "speedloader_38-6"
	base_icon_state = "speedloader_38"
	multiple_sprite_use_base = TRUE

/obj/item/ammo_box/speedloader/shiptest/c38/match/bouncy
	name = "speed loader (.38 rubber)"
	desc = "A 6-round speed loader for quickly reloading .38 special revolvers. These rounds are incredibly bouncy and MOSTLY nonlethal, making them great to show off trickshots with."
	ammo_type = /obj/item/ammo_casing/shiptest/c38/match/bouncy
	caliber = "Shiptest .38"
	max_ammo = 6
	multiple_sprites = AMMO_BOX_PER_BULLET
	icon = 'modular_rimstation/shiptest_weapons/icons/game_speedloaders.dmi'
	icon_state = "speedloader_38-6"
	base_icon_state = "speedloader_38"
	multiple_sprite_use_base = TRUE

/obj/item/ammo_box/speedloader/shiptest/c38/trac
	name = "speed loader (.38 TRAC)"
	desc = "A 6-round speed loader for quickly reloading .38 special revolvers. These TRAC rounds do pitiful damage, but embed a tracking device in targets hit."
	ammo_type = /obj/item/ammo_casing/shiptest/c38/trac
	caliber = "Shiptest .38"
	max_ammo = 6
	multiple_sprites = AMMO_BOX_PER_BULLET
	icon = 'modular_rimstation/shiptest_weapons/icons/game_speedloaders.dmi'
	icon_state = "speedloader_38-6"
	base_icon_state = "speedloader_38"
	multiple_sprite_use_base = TRUE

/obj/item/ammo_box/speedloader/shiptest/vickland_a8_50r
	name = "stripper clip (8x50mmR)"
	desc = "An 5-round stripper clip for the Vickland battle rifle. These rounds do good damage with significant armor penetration."
	ammo_type = /obj/item/ammo_casing/shiptest/a8_50r
	caliber = "Shiptest 8x50mmR"
	max_ammo = 5
	multiple_sprites = AMMO_BOX_PER_BULLET
	icon = 'modular_rimstation/shiptest_weapons/icons/game_speedloaders.dmi'
	icon_state = "850-5"
	base_icon_state = "850"
	multiple_sprite_use_base = TRUE

/obj/item/ammo_box/speedloader/shiptest/vickland_a8_50r/empty
	name = "stripper clip (8x50mmR)"
	desc = "An 5-round stripper clip for the Vickland battle rifle. These rounds do good damage with significant armor penetration."
	ammo_type = /obj/item/ammo_casing/shiptest/a8_50r
	caliber = "Shiptest 8x50mmR"
	max_ammo = 5
	multiple_sprites = AMMO_BOX_PER_BULLET
	icon = 'modular_rimstation/shiptest_weapons/icons/game_speedloaders.dmi'
	icon_state = "850-5"
	base_icon_state = "850"
	multiple_sprite_use_base = TRUE
	start_empty = TRUE

/obj/item/ammo_box/magazine/internal/shiptest/hammer/hedp
	ammo_type = /obj/item/ammo_casing/rocket/heap

/obj/item/ammo_box/magazine/internal/shiptest/shot_winchester/presawn
	name = "winchester internal magazine"
	ammo_type = /obj/item/ammo_casing/shiptest/c38
	caliber = "Shiptest .38"
	max_ammo = 7

/obj/item/ammo_box/magazine/internal/shiptest/shot_winchester/presawn/empty
	start_empty = TRUE
