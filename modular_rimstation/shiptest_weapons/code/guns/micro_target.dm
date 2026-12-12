/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/m17
	name = "Model 17 \"Micro Target\""
	desc = "A lightweight and very accurate target pistol produced by Serene Outdoors. The barrel can be unscrewed for storage. Chambered in .22 LR."
	desc_controls = "Use in hand to grip with two hands. Right-click in hand to cycle the slide. Alt-click while holding to remove the barrel."
	icon = 'modular_rimstation/shiptest_weapons/icons/serene_outdoors.dmi'
	icon_state = "m17"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/serene_left.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/serene_right.dmi'
	inhand_icon_state = "so_generic"
	w_class = WEIGHT_CLASS_SMALL
	accepted_magazine_type = /obj/item/ammo_box/magazine/shiptest_c22lr/sporting/m17
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/himehabu.ogg'
	rack_sound = 'modular_rimstation/shiptest_weapons/sound/rack_small.ogg'
	lock_back_sound = 'modular_rimstation/shiptest_weapons/sound/lock_small.ogg'
	bolt_drop_sound = 'modular_rimstation/shiptest_weapons/sound/drop_small.ogg'
	show_bolt_icon = FALSE
	can_suppress = FALSE
	spread = 35
	wielded_spread = 15
	/// The screw-on barrel reduces spread when the pistol is firmly gripped.
	var/obj/item/shiptest_m17_barrel/barrel

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/m17/Initialize(mapload)
	. = ..()
	barrel = new(src)
	update_barrel()

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/m17/Exited(atom/movable/gone, direction)
	. = ..()
	if(gone == barrel)
		barrel = null
		if(!QDELETED(src))
			update_barrel()

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/m17/proc/update_barrel()
	wielded_spread = barrel ? max(0, initial(wielded_spread) - 30) : initial(wielded_spread)
	update_weight_class(initial(w_class) + (barrel ? 1 : 0))
	if(HAS_TRAIT(src, TRAIT_WIELDED) && !wield_timer)
		set_wielded_stability()
	update_appearance()

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/m17/update_overlays()
	. = ..()
	if(barrel)
		var/mutable_appearance/barrel_overlay = mutable_appearance(barrel.icon, "m17_barrel-attached")
		barrel_overlay.pixel_x = 29
		barrel_overlay.pixel_y = 22
		. += barrel_overlay

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/m17/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	if(!istype(tool, /obj/item/shiptest_m17_barrel))
		return ..()
	if(barrel)
		balloon_alert(user, "barrel already attached!")
		return ITEM_INTERACT_BLOCKING
	if(!user.transferItemToLoc(tool, src))
		return ITEM_INTERACT_BLOCKING
	barrel = tool
	update_barrel()
	balloon_alert(user, "barrel attached")
	return ITEM_INTERACT_SUCCESS

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/m17/click_alt(mob/user)
	if(!barrel || !user.is_holding(src))
		return CLICK_ACTION_BLOCKING
	var/obj/item/removed_barrel = barrel
	removed_barrel.forceMove(drop_location())
	user.put_in_hands(removed_barrel)
	balloon_alert(user, "barrel removed")
	return CLICK_ACTION_SUCCESS

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/m17/no_mag
	spawnwithmagazine = FALSE

/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/m17/empty
	spawn_magazine_type = /obj/item/ammo_box/magazine/shiptest_c22lr/sporting/m17/empty

/obj/item/shiptest_m17_barrel
	name = "Model 17 barrel"
	desc = "The barrel of an M17 'Micro Target'."
	icon = 'modular_rimstation/shiptest_weapons/icons/m17_barrel.dmi'
	icon_state = "m17_barrel"
	w_class = WEIGHT_CLASS_SMALL

/obj/item/storage/toolbox/guncase/shiptest_m17
	name = "pistol case"
	desc = "A large box designed for holding pistols and magazines safely."
	icon = 'modular_rimstation/shiptest_weapons/icons/guncase.dmi'
	icon_state = "guncase"
	storage_type = /datum/storage/toolbox/guncase/shiptest_pistol

/obj/item/storage/toolbox/guncase/shiptest_m17/PopulateContents()
	new /obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/m17/no_mag(src)
	for(var/magazine_number in 1 to 2)
		new /obj/item/ammo_box/magazine/shiptest_c22lr/sporting/m17/empty(src)
