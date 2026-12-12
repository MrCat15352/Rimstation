/datum/unit_test/shiptest_disposable_ammunition/Run()
	var/list/projectiles_by_casing = list(
		/obj/item/ammo_casing/shiptest_c22lr = /obj/projectile/bullet/shiptest/c22lr,
		/obj/item/ammo_casing/shiptest_c22lr/surplus = /obj/projectile/bullet/shiptest/c22lr/surplus,
		/obj/item/ammo_casing/shiptest_c22lr/hp = /obj/projectile/bullet/shiptest/c22lr/hp,
		/obj/item/ammo_casing/shiptest_c22lr/ap = /obj/projectile/bullet/shiptest/c22lr/ap,
		/obj/item/ammo_casing/shiptest_c22lr/rubber = /obj/projectile/bullet/shiptest/c22lr/rubber,
	)
	for(var/casing_type in projectiles_by_casing)
		var/obj/item/ammo_casing/casing = allocate(casing_type)
		TEST_ASSERT_EQUAL(casing.loaded_projectile?.type, projectiles_by_casing[casing_type], "Incorrect projectile spawned by [casing_type].")
		TEST_ASSERT(casing.icon_state in icon_states(casing.icon), "Missing live casing state for [casing_type].")
		QDEL_NULL(casing.loaded_projectile)
		casing.update_appearance()
		TEST_ASSERT_EQUAL(casing.icon_state, "pistol-brass-empty", "A spent .22 LR casing must use the empty sprite.")
		TEST_ASSERT(casing.icon_state in icon_states(casing.icon), "Missing spent casing state.")

	var/obj/projectile/bullet/shiptest/round = allocate(/obj/projectile/bullet/shiptest/c22lr)
	TEST_ASSERT_EQUAL(round.penetrate_shiptest_armor(0), 0, "Unarmored targets should receive full damage.")
	TEST_ASSERT_EQUAL(round.penetrate_shiptest_armor(30), 50, "Negative penetration should multiply armor by the Shiptest factor.")
	round.armour_penetration = 10
	TEST_ASSERT_EQUAL(round.penetrate_shiptest_armor(30), 20, "Positive Shiptest penetration should subtract armor points.")

/datum/unit_test/shiptest_disposable_firing/Run()
	var/obj/item/gun/ballistic/automatic/pistol/shiptest_disposable/test_gun = allocate(/obj/item/gun/ballistic/automatic/pistol/shiptest_disposable)
	var/obj/item/ammo_box/magazine/factory_feed = test_gun.magazine
	var/mob/living/carbon/human/gunner = allocate(/mob/living/carbon/human/consistent)
	var/mob/living/carbon/human/victim = allocate(/mob/living/carbon/human/consistent)
	ADD_TRAIT(victim, TRAIT_PIERCEIMMUNE, INNATE_TRAIT)
	TEST_ASSERT(factory_feed, "Disposable pistol should contain its factory feed.")
	TEST_ASSERT_EQUAL(test_gun.get_ammo(), 10, "Factory load must contain ten rounds including the chamber.")
	TEST_ASSERT_EQUAL(factory_feed.ammo_count(), 9, "Nine rounds should remain in the feed after chambering.")
	TEST_ASSERT_NULL(test_gun.GetComponent(/datum/component/gun_safety), "Disposable pistol has no safety in Shiptest.")
	TEST_ASSERT(!test_gun.eject_magazine(gunner, FALSE), "Factory feed must be sealed.")
	TEST_ASSERT_EQUAL(test_gun.magazine, factory_feed, "Failed eject must leave the feed in place.")
	var/obj/item/ammo_box/magazine/spare_feed = allocate(/obj/item/ammo_box/magazine/shiptest_disposable)
	TEST_ASSERT(!test_gun.insert_magazine(gunner, spare_feed, FALSE), "Factory feed must not be replaceable.")

	gunner.put_in_hands(test_gun, forced = TRUE)
	gunner.set_combat_mode(FALSE)
	var/obj/projectile/first_round = test_gun.chambered.loaded_projectile
	first_round.wound_bonus = CANT_WOUND
	TEST_ASSERT(test_gun.melee_attack_chain(gunner, victim), "Disposable pistol should fire point-blank.")
	TEST_ASSERT_EQUAL(victim.get_brute_loss(), 20, "Unarmored .22 LR damage must match Shiptest.")
	TEST_ASSERT_EQUAL(test_gun.get_ammo(), 9, "Firing should consume one round and chamber the next.")
	TEST_ASSERT(test_gun.can_shoot(), "The next round should be ready after firing.")

/datum/unit_test/shiptest_disposable_wield/Run()
	var/obj/item/gun/ballistic/automatic/pistol/shiptest_disposable/test_gun = allocate(/obj/item/gun/ballistic/automatic/pistol/shiptest_disposable)
	var/mob/living/carbon/human/gunner = allocate(/mob/living/carbon/human/consistent)
	gunner.put_in_hands(test_gun, forced = TRUE)
	var/datum/component/two_handed/grip = test_gun.GetComponent(/datum/component/two_handed)
	TEST_ASSERT_NOTNULL(grip, "Disposable pistol should allow a two-handed grip.")
	grip.wield(gunner)
	TEST_ASSERT(HAS_TRAIT(test_gun, TRAIT_WIELDED), "Wielding should reserve the second hand.")
	TEST_ASSERT_EQUAL(test_gun.spread, 7, "Taking a two-handed grip should start with one-handed spread.")
	sleep(0.3 SECONDS)
	TEST_ASSERT_EQUAL(test_gun.spread, 5, "A stable two-handed grip should improve spread.")
	TEST_ASSERT_EQUAL(test_gun.recoil, 0, "A stable two-handed grip should remove camera recoil.")
	grip.unwield(gunner)
	TEST_ASSERT_EQUAL(test_gun.spread, 7, "Unwielding should restore one-handed spread.")
	TEST_ASSERT_EQUAL(test_gun.recoil, 3, "Unwielding should restore one-handed recoil.")
