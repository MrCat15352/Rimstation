/obj/item/ammo_box/magazine/shiptest_field
	abstract_type = /obj/item/ammo_box/magazine/shiptest_field
	/// Maps count thresholds, highest first, to matching factory artwork.
	var/list/count_icon_states

/obj/item/ammo_box/magazine/shiptest_field/update_icon_state()
	. = ..()
	icon_state = initial(icon_state)
	var/remaining = ammo_count()
	for(var/threshold in count_icon_states)
		if(remaining >= text2num(threshold))
			icon_state = count_icon_states[threshold]
			return

/obj/item/ammo_box/magazine/shiptest_field/f4_compatible
	abstract_type = /obj/item/ammo_box/magazine/shiptest_field/f4_compatible

/obj/item/storage/box/shiptest_field_ammo
	parent_type = /obj/item/storage/box/shiptest_c22lr
	abstract_type = /obj/item/storage/box/shiptest_field_ammo
	var/stack_count = 4

/obj/item/storage/box/shiptest_field_ammo/PopulateContents()
	for(var/stack_number in 1 to stack_count)
		new stack_type(src)
