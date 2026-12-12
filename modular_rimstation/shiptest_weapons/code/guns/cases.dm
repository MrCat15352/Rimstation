/obj/item/storage/toolbox/guncase/shiptest_ballistic
	abstract_type = /obj/item/storage/toolbox/guncase/shiptest_ballistic
	desc = "A fitted case for a firearm and its magazines."
	icon = 'modular_rimstation/shiptest_weapons/icons/guncase.dmi'
	icon_state = "guncase"
	storage_type = /datum/storage/toolbox/guncase/shiptest
	var/shiptest_magazine_count = 2
	var/shiptest_case_spawn_empty = TRUE

/obj/item/storage/toolbox/guncase/shiptest_ballistic/PopulateContents()
	new weapon_to_spawn(src, shiptest_case_spawn_empty)
	if(extra_to_spawn)
		for(var/magazine_number in 1 to shiptest_magazine_count)
			new extra_to_spawn(src)

/obj/item/storage/toolbox/guncase/shiptest_ballistic/pounder
	name = "Pounder gun case"
	weapon_to_spawn = /obj/item/gun/ballistic/automatic/shiptest_smg/pounder
	extra_to_spawn = /obj/item/ammo_box/magazine/shiptest_c22lr/pounder/empty

/obj/item/storage/toolbox/guncase/shiptest_ballistic/challenger
	name = "Challenger pistol case"
	storage_type = /datum/storage/toolbox/guncase/shiptest_pistol
	weapon_to_spawn = /obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/challenger
	extra_to_spawn = /obj/item/ammo_box/magazine/shiptest_c9mm/challenger/empty

/obj/item/storage/toolbox/guncase/shiptest_ballistic/champion
	name = "Champion gun case"
	weapon_to_spawn = /obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/burst_pistol/champion
	extra_to_spawn = /obj/item/ammo_box/magazine/shiptest_c9mm/challenger/empty

/obj/item/storage/toolbox/guncase/shiptest_ballistic/cm70
	name = "CM-70 pistol case"
	storage_type = /datum/storage/toolbox/guncase/shiptest_pistol
	weapon_to_spawn = /obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/burst_pistol/cm70
	extra_to_spawn = /obj/item/ammo_box/magazine/shiptest_c9mm/cm70/empty

/obj/item/storage/toolbox/guncase/shiptest_ballistic/rattlesnake
	name = "Rattlesnake gun case"
	weapon_to_spawn = /obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/burst_pistol/rattlesnake
	extra_to_spawn = /obj/item/ammo_box/magazine/shiptest_c9mm/rattlesnake/empty

/obj/item/storage/toolbox/guncase/shiptest_ballistic/rattlesnake/pistol
	name = "Rattlesnake pistol case"
	storage_type = /datum/storage/toolbox/guncase/shiptest_pistol

/obj/item/storage/toolbox/guncase/shiptest_ballistic/expedition
	name = "Expedition gun case"
	weapon_to_spawn = /obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/expedition
	extra_to_spawn = /obj/item/ammo_box/magazine/shiptest_c9mm/expedition/empty

/obj/item/storage/toolbox/guncase/shiptest_ballistic/vector
	name = "Vector gun case"
	weapon_to_spawn = /obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/vector
	extra_to_spawn = /obj/item/ammo_box/magazine/shiptest_c9mm/expedition/empty

/obj/item/storage/toolbox/guncase/shiptest_ballistic/cm5
	name = "CM-5 gun case"
	weapon_to_spawn = /obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/cm5
	extra_to_spawn = /obj/item/ammo_box/magazine/shiptest_c9mm/cm5/empty
