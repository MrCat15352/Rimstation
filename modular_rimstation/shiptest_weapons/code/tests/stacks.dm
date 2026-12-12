/datum/unit_test/shiptest_22lr_stacks/Run()
	var/list/casing_by_box_type = list(
		/obj/item/storage/box/shiptest_c22lr = /obj/item/ammo_casing/shiptest_c22lr,
		/obj/item/storage/box/shiptest_c22lr/surplus = /obj/item/ammo_casing/shiptest_c22lr/surplus,
		/obj/item/storage/box/shiptest_c22lr/ap = /obj/item/ammo_casing/shiptest_c22lr/ap,
		/obj/item/storage/box/shiptest_c22lr/hp = /obj/item/ammo_casing/shiptest_c22lr/hp,
		/obj/item/storage/box/shiptest_c22lr/rubber = /obj/item/ammo_casing/shiptest_c22lr/rubber,
	)
	for(var/box_type in casing_by_box_type)
		var/obj/item/storage/box/box = allocate(box_type)
		TEST_ASSERT_EQUAL(length(box.contents), 4, "A Shiptest ammunition carton should contain four stacks.")
		TEST_ASSERT(box.icon_state in icon_states(box.icon), "Missing carton state for [box_type].")
		for(var/obj/item/ammo_box/magazine/shiptest_c22lr_stack/stack in box.contents)
			TEST_ASSERT_EQUAL(stack.ammo_count(FALSE), 25, "Each stack should contain 25 live rounds.")
			var/obj/item/ammo_casing/round = stack.get_round()
			TEST_ASSERT_EQUAL(round?.type, casing_by_box_type[box_type], "A carton must contain the selected ammunition type.")

	var/obj/item/ammo_casing/first_round = allocate(/obj/item/ammo_casing/shiptest_c22lr/hp)
	var/obj/item/ammo_casing/second_round = allocate(/obj/item/ammo_casing/shiptest_c22lr/hp)
	var/obj/item/ammo_box/magazine/shiptest_c22lr_stack/handful = allocate(/obj/item/ammo_box/magazine/shiptest_c22lr_stack, null, first_round, second_round)
	TEST_ASSERT_EQUAL(handful.ammo_count(FALSE), 2, "Combining two loose cartridges must preserve the count.")
	var/mob/living/carbon/human/loader = allocate(/mob/living/carbon/human/consistent)
	var/obj/item/ammo_box/magazine/magazine = allocate(/obj/item/ammo_box/magazine/shiptest_c22lr/himehabu/empty)
	TEST_ASSERT_EQUAL(magazine.try_load(loader, handful, TRUE), 2, "A loose stack should transfer rounds into a compatible magazine.")
	TEST_ASSERT_EQUAL(magazine.ammo_count(FALSE), 2, "Both rounds should reach the magazine.")
	sleep(0.2 SECONDS)
	TEST_ASSERT(QDELETED(handful), "An empty handful should be removed after the transfer.")
