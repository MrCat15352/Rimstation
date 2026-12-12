/datum/unit_test/shiptest_22lr_magazines/Run()
	var/list/magazine_rounds = list(
		/obj/item/ammo_box/magazine/shiptest_c22lr/himehabu = 10,
		/obj/item/ammo_box/magazine/shiptest_c22lr/himehabu/empty = 0,
		/obj/item/ammo_box/magazine/shiptest_c22lr/himehabu/hognose = 8,
		/obj/item/ammo_box/magazine/shiptest_c22lr/himehabu/hognose/empty = 0,
		/obj/item/ammo_box/magazine/shiptest_c22lr/sporting/m17 = 10,
		/obj/item/ammo_box/magazine/shiptest_c22lr/sporting/m17/empty = 0,
		/obj/item/ammo_box/magazine/shiptest_c22lr/sporting/m12_sporter = 25,
		/obj/item/ammo_box/magazine/shiptest_c22lr/sporting/m12_sporter/empty = 0,
		/obj/item/ammo_box/magazine/shiptest_c22lr/pounder = 50,
	)
	for(var/magazine_type in magazine_rounds)
		var/obj/item/ammo_box/magazine/magazine = allocate(magazine_type)
		TEST_ASSERT_EQUAL(magazine.ammo_count(FALSE), magazine_rounds[magazine_type], "Incorrect starting ammo count for [magazine_type].")
		TEST_ASSERT(magazine.icon_state in icon_states(magazine.icon), "Missing initial icon state for [magazine_type].")
		if(magazine.ammo_count(FALSE))
			var/obj/item/ammo_casing/chamber_candidate = magazine.get_round()
			TEST_ASSERT_EQUAL(chamber_candidate?.type, /obj/item/ammo_casing/shiptest_c22lr, "Incorrect casing in [magazine_type].")

	var/obj/item/ammo_box/magazine/shiptest_c22lr/himehabu/magazine = allocate(/obj/item/ammo_box/magazine/shiptest_c22lr/himehabu/empty)
	var/obj/item/ammo_casing/hollow_point = allocate(/obj/item/ammo_casing/shiptest_c22lr/hp)
	var/obj/item/ammo_casing/nine_mm = allocate(/obj/item/ammo_casing/c9mm)
	TEST_ASSERT(magazine.give_round(hollow_point), "A .22 LR magazine should accept hollow-point rounds of its caliber.")
	TEST_ASSERT(!magazine.give_round(nine_mm), "A .22 LR magazine must reject unrelated calibers.")
	magazine.update_appearance()
	TEST_ASSERT_EQUAL(magazine.icon_state, "himehabu_mag-1", "Loading one cartridge should update the ammunition indicator.")
