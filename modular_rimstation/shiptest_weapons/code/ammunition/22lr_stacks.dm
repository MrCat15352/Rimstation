/obj/item/ammo_box/magazine/shiptest_stack
	abstract_type = /obj/item/ammo_box/magazine/shiptest_stack
	desc = "A pile of live rounds."
	icon = 'modular_rimstation/shiptest_weapons/icons/22lr_casings.dmi'
	icon_state = "pistol-brass"
	ammo_box_multiload = AMMO_BOX_MULTILOAD_OUT | AMMO_BOX_MULTILOAD_OUT_LOADED
	w_class = WEIGHT_CLASS_SMALL

/obj/item/ammo_box/magazine/shiptest_stack/Initialize(mapload, obj/item/ammo_casing/shiptest/first_round, obj/item/ammo_casing/shiptest/second_round)
	if(first_round && second_round)
		ammo_type = first_round.type
		icon_state = initial(first_round.icon_state)
		name = "handful of [first_round.name]s"
		custom_materials = null
		start_empty = TRUE
	. = ..()
	if(first_round && second_round)
		give_round(first_round)
		give_round(second_round)
	update_appearance()

/obj/item/ammo_box/magazine/shiptest_stack/is_compatible_round(obj/item/ammo_casing/new_round)
	return new_round?.loaded_projectile && ..()

/obj/item/ammo_box/magazine/shiptest_stack/update_overlays()
	. = ..()
	for(var/extra_round in 2 to length(stored_ammo))
		var/mutable_appearance/casing = mutable_appearance(icon, icon_state)
		casing.pixel_x = rand(-8, 8)
		casing.pixel_y = rand(-8, 8)
		casing.transform = matrix().Turn(round(45 * rand(0, 32) / 2))
		. += casing

/obj/item/ammo_box/magazine/shiptest_stack/remove_from_stored_ammo(atom/movable/gone)
	if(length(stored_ammo) == 1)
		// Unlike a magazine, a handful has no container material left.
		set_custom_materials(null)
	. = ..()
	if(!length(stored_ammo) && !QDELETED(src))
		// Native loading still updates the source box after the last round moves.
		addtimer(CALLBACK(src, PROC_REF(discard_empty_stack)), 0, TIMER_UNIQUE)

/obj/item/ammo_box/magazine/shiptest_stack/proc/discard_empty_stack()
	if(!length(stored_ammo))
		qdel(src)

/obj/item/ammo_box/magazine/shiptest_stack/throw_impact(atom/hit_atom, datum/thrownthing/throwingdatum)
	. = ..()
	if(QDELETED(src))
		return
	var/turf/drop_turf = get_turf(src)
	for(var/obj/item/ammo_casing/round as anything in ammo_list())
		round.forceMove(drop_turf)
		round.bounce_away(FALSE, NONE)

/obj/item/ammo_box/magazine/shiptest_c22lr_stack
	parent_type = /obj/item/ammo_box/magazine/shiptest_stack
	name = "handful of .22 LR bullet casings"
	ammo_type = /obj/item/ammo_casing/shiptest_c22lr
	max_ammo = 25
	custom_materials = list(/datum/material/iron = 25 * SMALL_MATERIAL_AMOUNT)

/obj/item/ammo_box/magazine/shiptest_c22lr_stack/surplus
	name = "handful of .22 LR surplus bullet casings"
	icon_state = "pistol-brass-surplus"
	ammo_type = /obj/item/ammo_casing/shiptest_c22lr/surplus

/obj/item/ammo_box/magazine/shiptest_c22lr_stack/ap
	name = "handful of .22 LR AP bullet casings"
	icon_state = "pistol-brass-ap"
	ammo_type = /obj/item/ammo_casing/shiptest_c22lr/ap

/obj/item/ammo_box/magazine/shiptest_c22lr_stack/hp
	name = "handful of .22 LR HP bullet casings"
	icon_state = "pistol-brass-hollow"
	ammo_type = /obj/item/ammo_casing/shiptest_c22lr/hp

/obj/item/ammo_box/magazine/shiptest_c22lr_stack/rubber
	name = "handful of .22 LR rubber bullet casings"
	icon_state = "pistol-brass-rubber"
	ammo_type = /obj/item/ammo_casing/shiptest_c22lr/rubber

/obj/item/ammo_casing/shiptest/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	if(tool == src || !stack_type || !istype(tool, /obj/item/ammo_casing/shiptest))
		return ..()
	var/obj/item/ammo_casing/shiptest/other_round = tool
	if(type != other_round.type || name != other_round.name || !loaded_projectile || !other_round.loaded_projectile)
		balloon_alert(user, "requires matching live rounds!")
		return ITEM_INTERACT_BLOCKING
	if((item_flags & IN_STORAGE) || (other_round.item_flags & IN_STORAGE) || HAS_TRAIT(tool, TRAIT_NODROP) || HAS_TRAIT(src, TRAIT_NODROP))
		return ITEM_INTERACT_BLOCKING
	var/obj/item/ammo_box/magazine/shiptest_stack/stack = new stack_type(drop_location(), src, other_round)
	user.put_in_hands(stack)
	return ITEM_INTERACT_SUCCESS

/obj/item/storage/box/shiptest_c22lr
	name = "box of .22 LR ammo"
	desc = "A box of standard .22 LR ammo."
	icon = 'modular_rimstation/shiptest_weapons/icons/22lr_boxes.dmi'
	icon_state = "22lrbox"
	illustration = null
	foldable_result = null
	custom_materials = list(/datum/material/iron = 200)
	/// Each box holds four prefilled stacks of twenty-five rounds.
	var/stack_type = /obj/item/ammo_box/magazine/shiptest_c22lr_stack

/obj/item/storage/box/shiptest_c22lr/PopulateContents()
	for(var/stack_number in 1 to 4)
		new stack_type(src)

/obj/item/storage/box/shiptest_c22lr/surplus
	name = "box of surplus .22 LR ammo"
	desc = "A box of low-quality .22 LR ammo."
	icon_state = "22lrbox-surplus"
	stack_type = /obj/item/ammo_box/magazine/shiptest_c22lr_stack/surplus

/obj/item/storage/box/shiptest_c22lr/ap
	name = "box of .22 LR AP ammo"
	desc = "A box of standard .22 LR AP ammo, designed to penetrate through armor at the cost of total damage."
	icon_state = "22lrbox-ap"
	stack_type = /obj/item/ammo_box/magazine/shiptest_c22lr_stack/ap

/obj/item/storage/box/shiptest_c22lr/hp
	name = "box of .22 LR HP ammo"
	desc = "A box of standard .22 LR HP ammo, designed to cause massive tissue damage at the cost of armor penetration."
	icon_state = "22lrbox-hp"
	stack_type = /obj/item/ammo_box/magazine/shiptest_c22lr_stack/hp

/obj/item/storage/box/shiptest_c22lr/rubber
	name = "box of .22 LR rubber ammo"
	desc = "A box of standard .22 LR rubber ammo."
	icon_state = "22lrbox-rubbershot"
	stack_type = /obj/item/ammo_box/magazine/shiptest_c22lr_stack/rubber
