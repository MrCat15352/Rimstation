/datum/unit_test/shiptest_range_armor/Run()
	var/obj/structure/mannequin/shiptest_range/target = allocate(/obj/structure/mannequin/shiptest_range)
	var/mob/living/carbon/human/consistent/user = allocate(/mob/living/carbon/human/consistent)
	var/datum/component/hitsplat/shiptest_range/display = target.GetComponent(/datum/component/hitsplat/shiptest_range)
	TEST_ASSERT_NOTNULL(display, "The range target needs a damage display.")
	TEST_ASSERT(target.anchored, "A range target must stay on its mark.")
	user.set_combat_mode(FALSE)
	var/obj/item/clothing/suit/armor/vest/vest = allocate(/obj/item/clothing/suit/armor/vest)
	var/obj/item/clothing/head/helmet/helmet = allocate(/obj/item/clothing/head/helmet)
	var/obj/structure/mannequin/plastic/ordinary = allocate(/obj/structure/mannequin/plastic)
	TEST_ASSERT_NULL(ordinary.GetComponent(/datum/component/hitsplat/shiptest_range), "A normal mannequin gained a range display.")
	TEST_ASSERT_EQUAL(target.icon, ordinary.icon, "The target must use the mannequin sprite sheet.")
	check_hit(target, /obj/projectile/bullet/shiptest/c9mm, BODY_ZONE_CHEST, 20)
	user.put_in_active_hand(vest)
	TEST_ASSERT_EQUAL(target.item_interaction(user, vest, list()), ITEM_INTERACT_SUCCESS, "Could not dress the target with a vest.")
	TEST_ASSERT_EQUAL(target.worn_items["[ITEM_SLOT_OCLOTHING]"], vest, "The vest must be worn, not held.")
	TEST_ASSERT(!user.is_holding(vest), "The same vest was left in the player's hand.")
	// 30% vest with -20 penetration blocks 37.5%, AP subtracts ten points.
	check_hit(target, /obj/projectile/bullet/shiptest/c9mm, BODY_ZONE_CHEST, 12.5)
	check_hit(target, /obj/projectile/bullet/shiptest/c9mm/ap, BODY_ZONE_CHEST, 14.4)
	check_hit(target, /obj/projectile/bullet/shiptest/c9mm, BODY_ZONE_HEAD, 20)
	user.put_in_active_hand(helmet)
	TEST_ASSERT_EQUAL(target.item_interaction(user, helmet, list()), ITEM_INTERACT_SUCCESS, "Could not dress the target with a helmet.")
	TEST_ASSERT_EQUAL(target.worn_items["[ITEM_SLOT_HEAD]"], helmet, "Helmet in the wrong slot.")
	check_hit(target, /obj/projectile/bullet/shiptest/c9mm, BODY_ZONE_HEAD, 12.5)
	var/obj/item/clothing/head/helmet/spare = allocate(/obj/item/clothing/head/helmet)
	user.put_in_active_hand(spare)
	TEST_ASSERT_EQUAL(target.item_interaction(user, spare, list()), ITEM_INTERACT_BLOCKING, "Replaced an occupied slot.")
	TEST_ASSERT(user.is_holding(spare), "The spare helmet was lost.")
	TEST_ASSERT_EQUAL(target.worn_items["[ITEM_SLOT_HEAD]"], helmet, "The original helmet was lost.")
	var/datum/strippable_item/mannequin_slot/slot = GLOB.strippable_mannequin_items[STRIPPABLE_ITEM_SUIT]
	slot.finish_unequip(target, user)
	TEST_ASSERT_NULL(target.worn_items["[ITEM_SLOT_OCLOTHING]"], "The vest must be removable through the strip panel.")
	TEST_ASSERT(user.is_holding(vest), "The player did not get their vest back.")
	check_hit(target, /obj/projectile/bullet/shiptest/c9mm, BODY_ZONE_CHEST, 20)
	TEST_ASSERT_EQUAL(target.get_integrity(), target.max_integrity, "Range targets should not accumulate damage.")

/datum/unit_test/shiptest_range_armor/proc/check_hit(obj/structure/mannequin/shiptest_range/target, projectile_type, zone, expected)
	var/obj/projectile/shot = allocate(projectile_type)
	shot.starting = get_turf(target)
	shot.def_zone = zone
	var/datum/component/hitsplat/shiptest_range/display = target.GetComponent(/datum/component/hitsplat/shiptest_range)
	var/previous = display.readings
	target.projectile_hit(shot, zone)
	TEST_ASSERT_EQUAL(display.readings, previous + 1, "Expected one number per impact.")
	var/obj/effect/overlay/vis/hitsplat/shiptest_range/number = display.hitsplat_positions[display.hitsplat_positions[length(display.hitsplat_positions)]]
	TEST_ASSERT_NOTNULL(number, "No damage overlay created.")
	TEST_ASSERT(number in target.vis_contents, "The number is not attached to the target.")
	TEST_ASSERT(abs(number.damage_amount - expected) < DAMAGE_PRECISION / 2, "Expected [expected] from [projectile_type] hitting [zone], got [number.damage_amount].")
	TEST_ASSERT(findtext(number.maptext, "<b>[expected]</b>"), "Damage did not reach maptext.")
	qdel(number)

/datum/unit_test/shiptest_range_display/Run()
	var/obj/structure/mannequin/shiptest_range/target = allocate(/obj/structure/mannequin/shiptest_range)
	var/datum/component/hitsplat/shiptest_range/display = target.GetComponent(/datum/component/hitsplat/shiptest_range)
	var/obj/projectile/beam/disabler/stun = allocate(/obj/projectile/beam/disabler)
	stun.starting = get_turf(target)
	stun.damage = 0
	stun.stamina = 25
	target.projectile_hit(stun, BODY_ZONE_CHEST)
	TEST_ASSERT_EQUAL(display.readings, 1, "Stamina should not also show a zero for physical damage.")
	var/obj/effect/overlay/vis/hitsplat/shiptest_range/number = display.hitsplat_positions[display.hitsplat_positions[length(display.hitsplat_positions)]]
	TEST_ASSERT_EQUAL(number.damage_amount, 25, "Stamina damage is missing.")
	var/obj/projectile/beam/laser = allocate(/obj/projectile/beam)
	laser.starting = get_turf(target)
	laser.damage = 20
	laser.damage_type = BURN
	target.projectile_hit(laser, BODY_ZONE_CHEST, blocked = 25)
	var/obj/effect/overlay/vis/hitsplat/shiptest_range/burn = display.hitsplat_positions[display.hitsplat_positions[length(display.hitsplat_positions)]]
	TEST_ASSERT_EQUAL(burn.damage_amount, 15, "Burn damage was not reduced.")
	TEST_ASSERT(burn.text_color != number.text_color, "Stamina and burn numbers must be distinguishable.")
	for(var/i in 1 to 12)
		laser.damage = i
		target.projectile_hit(laser, BODY_ZONE_CHEST)
	TEST_ASSERT_EQUAL(display.readings, 14, "A burst lost hits.")
	TEST_ASSERT(QDELETED(number) && QDELETED(burn), "Old hits should leave the display first.")
	var/expected = 4
	for(var/list/used_slot in display.hitsplat_positions)
		var/obj/effect/overlay/vis/hitsplat/shiptest_range/recent = display.hitsplat_positions[used_slot]
		TEST_ASSERT_EQUAL(recent.damage_amount, expected, "The display should retain the last nine numbers in order.")
		expected++
	sleep(2.5 SECONDS)
	for(var/list/position in display.hitsplat_positions)
		TEST_ASSERT_NULL(display.hitsplat_positions[position], "An expired number still occupies a display slot.")

/datum/unit_test/shiptest_range_layers/Run()
	var/obj/structure/mannequin/shiptest_range/target = allocate(/obj/structure/mannequin/shiptest_range)
	var/mob/living/carbon/human/consistent/user = allocate(/mob/living/carbon/human/consistent)
	var/obj/item/clothing/under/color/grey/uniform = allocate(/obj/item/clothing/under/color/grey)
	var/obj/item/clothing/suit/armor/vest/vest = allocate(/obj/item/clothing/suit/armor/vest)
	uniform.set_armor_rating(BULLET, 20)
	user.set_combat_mode(FALSE)
	user.put_in_active_hand(uniform)
	var/datum/strippable_item/mannequin_slot/jumpsuit = GLOB.strippable_mannequin_items[STRIPPABLE_ITEM_JUMPSUIT]
	TEST_ASSERT(jumpsuit.try_equip(target, uniform, user), "The standard mannequin panel rejected the uniform.")
	jumpsuit.finish_equip(target, uniform, user)
	user.put_in_active_hand(vest)
	TEST_ASSERT_EQUAL(target.item_interaction(user, vest, list()), ITEM_INTERACT_SUCCESS, "Could not equip the second layer.")
	TEST_ASSERT_EQUAL(round(target.worn_protection(BODY_ZONE_CHEST, BULLET)), 44, "Two layers must combine multiplicatively.")
	TEST_ASSERT_EQUAL(target.worn_protection(BODY_ZONE_HEAD, BULLET), 0, "Body armor must not protect the head.")
	var/obj/projectile/beam/disabler/stun = allocate(/obj/projectile/beam/disabler)
	stun.starting = get_turf(target)
	stun.damage = 30
	stun.armour_penetration = 0
	target.projectile_hit(stun, BODY_ZONE_CHEST)
	var/datum/component/hitsplat/shiptest_range/display = target.GetComponent(/datum/component/hitsplat/shiptest_range)
	var/obj/effect/overlay/vis/hitsplat/shiptest_range/hit = display.hitsplat_positions[display.hitsplat_positions[length(display.hitsplat_positions)]]
	TEST_ASSERT_EQUAL(hit.damage_amount, 18, "A disabler should use the vest's energy rating.")
	jumpsuit.finish_unequip(target, user)
	TEST_ASSERT_EQUAL(round(target.worn_protection(BODY_ZONE_CHEST, BULLET)), 30, "Removed clothing still grants protection.")
