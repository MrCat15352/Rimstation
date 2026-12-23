/// Placed directly on CentCom. The standard mannequin owns the items, slots and worn overlays.
/obj/structure/mannequin/shiptest_range
	name = "CentCom range mannequin"
	desc = "A reinforced training mannequin that displays the damage passing through its clothing."
	desc_controls = "Click with clothing outside combat mode to equip it. Drag the mannequin onto yourself to change or remove equipment."
	icon_state = "mannequin_plastic_male"
	body_type = MALE
	material = "plastic"
	anchored = TRUE
	resistance_flags = INDESTRUCTIBLE | FIRE_PROOF | ACID_PROOF | LAVA_PROOF

/obj/structure/mannequin/shiptest_range/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/hitsplat/shiptest_range)

/obj/structure/mannequin/shiptest_range/wrench_act(mob/living/user, obj/item/tool)
	balloon_alert(user, "fixed to the range!")
	return ITEM_INTERACT_BLOCKING

/obj/structure/mannequin/shiptest_range/examine(mob/user)
	. = ..()
	. += span_notice("Red numbers show physical damage, orange shows burns and blue shows stamina loss.")
	var/datum/component/hitsplat/shiptest_range/display = GetComponent(/datum/component/hitsplat/shiptest_range)
	if(display?.last_reading)
		. += span_notice("Last reading: [display.last_reading]")

/// Shortcut to the same slots and transfer checks used by the mannequin's strip panel.
/obj/structure/mannequin/shiptest_range/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	if(user.combat_mode || !isclothing(tool))
		return ..()
	if(!user.can_perform_action(src, FORBID_TELEKINESIS_REACH) || user.get_active_held_item() != tool)
		return ITEM_INTERACT_BLOCKING

	for(var/key in GLOB.strippable_mannequin_items)
		var/datum/strippable_item/mannequin_slot/slot = GLOB.strippable_mannequin_items[key]
		if(!(slot.item_slot & tool.slot_flags) || slot.get_item(src))
			continue
		if(!slot.try_equip(src, tool, user) || !slot.start_equip(src, tool, user))
			return ITEM_INTERACT_BLOCKING
		if(!user.Adjacent(src) || slot.get_item(src))
			return ITEM_INTERACT_BLOCKING
		slot.finish_equip(src, tool, user)
		return slot.get_item(src) == tool ? ITEM_INTERACT_SUCCESS : ITEM_INTERACT_BLOCKING

	balloon_alert(user, "no free slot!")
	return ITEM_INTERACT_BLOCKING

/// Match human bodypart coverage and multiplicative armor stacking. Read live slot
/// contents so changing a layer through either interaction takes effect immediately.
/obj/structure/mannequin/shiptest_range/proc/worn_protection(zone, armor_flag)
	if(!armor_flag)
		return 0
	var/part = body_zone2cover_flags(check_zone(zone)) & (HEAD | CHEST | ARMS | LEGS)
	var/unblocked = 100
	for(var/slot in worn_items)
		var/obj/item/clothing/layer_item = worn_items[slot]
		if(istype(layer_item) && (layer_item.body_parts_covered & part))
			unblocked *= (100 - min(layer_item.get_armor_rating(armor_flag), 100)) * 0.01
	return 100 - unblocked

/obj/structure/mannequin/shiptest_range/check_projectile_armor(def_zone, obj/projectile/impacting_projectile, is_silent)
	var/protection = worn_protection(def_zone, impacting_projectile.armor_flag)
	if(istype(impacting_projectile, /obj/projectile/bullet/shiptest))
		var/obj/projectile/bullet/shiptest/imported = impacting_projectile
		return imported.penetrate_shiptest_armor(protection)
	if(protection <= 0)
		return protection
	if(impacting_projectile.weak_against_armour)
		protection *= ARMOR_WEAKENED_MULTIPLIER
	return max(0, PENETRATE_ARMOUR(protection, impacting_projectile.armour_penetration))

/// Only the visual portion of hitsplat is needed. Objects don't emit mob damage signals.
/datum/component/hitsplat/shiptest_range
	hitsplat_type = /obj/effect/overlay/vis/hitsplat/shiptest_range
	var/readings = 0
	var/last_reading
	hitsplat_positions = list(
		list(0, 24) = null, list(-20, 24) = null, list(20, 24) = null,
		list(0, 36) = null, list(-20, 36) = null, list(20, 36) = null,
		list(0, 48) = null, list(-20, 48) = null, list(20, 48) = null,
	)

/datum/component/hitsplat/shiptest_range/Initialize()
	if(!istype(parent, /obj/structure/mannequin/shiptest_range))
		return COMPONENT_INCOMPATIBLE

/datum/component/hitsplat/shiptest_range/RegisterWithParent()
	RegisterSignal(parent, COMSIG_ATOM_BULLET_ACT, PROC_REF(on_projectile))
	RegisterSignal(parent, COMSIG_ATOM_AFTER_ATTACKEDBY, PROC_REF(on_melee))

/datum/component/hitsplat/shiptest_range/UnregisterFromParent()
	UnregisterSignal(parent, list(COMSIG_ATOM_BULLET_ACT, COMSIG_ATOM_AFTER_ATTACKEDBY))

/datum/component/hitsplat/shiptest_range/proc/on_projectile(atom/source, obj/projectile/shot, zone, piercing_hit, blocked)
	SIGNAL_HANDLER
	// Use the same cap as apply_projectile_effects. Secondary stamina has its own uncapped check.
	var/primary = shot.damage * (100 - min(ARMOR_MAX_BLOCK, blocked)) * 0.01
	var/secondary = shot.stamina * (100 - blocked) * 0.01
	if(primary > 0)
		show_reading(primary, shot.damage_type, zone)
	if(secondary > 0)
		show_reading(secondary, STAMINA, zone)
	if(primary <= 0 && secondary <= 0)
		show_reading(0, null, zone)

/datum/component/hitsplat/shiptest_range/proc/on_melee(obj/structure/mannequin/shiptest_range/target, obj/item/weapon, mob/living/user, list/modifiers, list/attack_modifiers)
	SIGNAL_HANDLER
	var/hit_force = CALCULATE_FORCE(weapon, attack_modifiers)
	if(hit_force <= 0)
		return
	var/zone = user.zone_selected
	var/protection = target.worn_protection(zone, MELEE)
	if(protection > 0)
		protection = max(0, PENETRATE_ARMOUR(protection, weapon.armour_penetration))
	show_reading(max(0, hit_force * (100 - protection) * 0.01), weapon.damtype, zone)

/datum/component/hitsplat/shiptest_range/proc/show_reading(amount, damage_kind, zone)
	readings++
	var/rounded = round(amount, DAMAGE_PRECISION)
	last_reading = "[rounded] [damage_kind || "damage"] ([parse_zone(check_zone(zone))])"
	spawn_hitsplat(rounded, damage_kind)

/datum/component/hitsplat/shiptest_range/add_hitsplat(obj/effect/new_hitsplat)
	// Move the used slot to the back so a full display replaces the oldest number.
	var/list/position = hitsplat_positions[1]
	if(hitsplat_positions[position])
		qdel(hitsplat_positions[position])
	. = ..()
	hitsplat_positions.Cut(1, 2)
	hitsplat_positions[position] = new_hitsplat
	var/base_height = new_hitsplat.pixel_z
	animate(new_hitsplat, pixel_z = base_height + 18, time = 1.2 SECONDS, easing = SINE_EASING|EASE_OUT)
	animate(pixel_z = base_height + 28, alpha = 0, time = 0.8 SECONDS)

/obj/effect/overlay/vis/hitsplat/shiptest_range
	icon_state = null
	lore_accurate = FALSE
	maptext_x = -16
	maptext_width = 64

/obj/effect/overlay/vis/hitsplat/shiptest_range/set_damage_amount(damage_number, damage_type)
	. = ..()
	switch(damage_type)
		if(BRUTE)
			text_color = "#ff7373"
		if(BURN)
			text_color = "#ffb44a"
		if(STAMINA)
			text_color = "#73d9ff"
		if(TOX)
			text_color = "#91ed78"
		else
			text_color = "#ffffff"
	maptext = MAPTEXT("<span style='text-align: center; color: [text_color]; -dm-text-outline: 1px #14161c'><b>[damage_amount]</b></span>")
