/// One authoritative build per gun. Factory parts are ordinary objects, never regenerated on reassembly.
/datum/rim_gun_build
	var/obj/item/gun/weapon
	var/family
	var/model
	var/list/profile
	var/list/required
	/// Only structural parts live here. The native sockets own all other references.
	var/list/parts = list()
	var/list/removed = list()
	var/datum/component/seclite_attachable/rim_parts/light_mount
	var/datum/component/shiptest_cell_socket/cell_socket
	/// Ordered sprite names mapped to reusable appearances for repeated shots.
	var/list/last_layers
	var/list/last_tints
	/// The receiver is drawn separately so its paint never tints attached parts.
	var/frame_color
	var/busy = FALSE

/datum/rim_gun_build/New(obj/item/gun/host, family_id, sprite)
	weapon = host
	family = family_id
	model = sprite
	profile = GLOB.rim_part_profiles[family]
	required = family == "e80" ? list("head", "control", "feed") : list("barrel", "bolt", "feed")
	for(var/socket in profile)
		if(socket in list("feed", "rail", "optic"))
			continue
		parts[socket] = new /obj/item/rim_gun_part(host, family, socket, profile[socket][1])
	if("rail" in profile)
		light_mount = host.AddComponent(/datum/component/seclite_attachable/rim_parts)
	if(family == "e80")
		cell_socket = host.GetComponent(/datum/component/shiptest_cell_socket)
	RegisterSignal(host, COMSIG_ATOM_EXAMINE, PROC_REF(on_examine))
	RegisterSignal(host, COMSIG_ATOM_EXITED, PROC_REF(on_exit))
	RegisterSignal(host, COMSIG_ATOM_UPDATE_OVERLAYS, PROC_REF(on_world))
	RegisterSignal(host, COMSIG_ITEM_GET_WORN_OVERLAYS, PROC_REF(on_worn))
	RegisterSignal(host, COMSIG_ITEM_DROPPED, PROC_REF(on_drop))

/datum/rim_gun_build/Destroy()
	SStgui.close_uis(src)
	weapon = null
	light_mount = null
	cell_socket = null
	parts = null
	removed = null
	return ..()

/datum/rim_gun_build/proc/on_drop(datum/source, mob/user)
	SIGNAL_HANDLER
	SStgui.close_uis(src)

/datum/rim_gun_build/proc/on_examine(datum/source, mob/user, list/examine_list)
	SIGNAL_HANDLER
	examine_list += span_notice("Alt + ПКМ по оружию в любой руке — изменить сборку.")
	if(!complete())
		examine_list += span_warning("Оружие не собрано. Стрельба невозможна.")

/datum/rim_gun_build/proc/on_exit(datum/source, atom/movable/gone)
	SIGNAL_HANDLER
	if(QDELETED(weapon))
		return
	if(!busy && (istype(gone, /obj/item/shiptest_accessory/scope) || istype(gone, /obj/item/flashlight/seclite) || istype(gone, /obj/item/suppressor)))
		play_handling_sound(FALSE)
	if(istype(gone, /obj/item/rim_gun_part))
		var/obj/item/rim_gun_part/part = gone
		if(parts[part.socket] == part)
			parts -= part.socket
			if(!busy)
				weapon.update_appearance(UPDATE_OVERLAYS)
	else if(!istype(gone, /obj/item/ammo_box/magazine) && !istype(gone, /obj/item/stock_parts/power_store/cell/shiptest))
		return
	// Cancel pending shots even if the same part is put back immediately.
	weapon.firing_burst = FALSE
	var/datum/component/automatic_fire/automatic = weapon.GetComponent(/datum/component/automatic_fire)
	automatic?.stop_autofiring()

/datum/rim_gun_build/proc/mounted(socket)
	switch(socket)
		if("feed")
			if(cell_socket)
				return cell_socket.battery
			var/obj/item/gun/ballistic/ballistic = weapon
			return ballistic.magazine
		if("rail")
			if(family == "pm")
				var/obj/item/gun/ballistic/pistol = weapon
				if(pistol.suppressor)
					return pistol.suppressor
			return light_mount?.light
		if("optic")
			return locate(/obj/item/shiptest_accessory/scope) in weapon
	return parts[socket]

/datum/rim_gun_build/proc/complete()
	if(busy)
		return FALSE
	for(var/socket in required)
		var/obj/item/piece = mounted(socket)
		if(QDELETED(piece) || piece.loc != weapon)
			return FALSE
	return TRUE

/datum/rim_gun_build/proc/play_handling_sound(installing)
	var/sound_file = installing ? 'modular_rimstation/shiptest_weapons/sound/mag_insert_alt.ogg' : 'modular_rimstation/shiptest_weapons/sound/mag_release_alt.ogg'
	playsound(weapon, sound_file, 40, TRUE, acoustic_profile = /datum/acoustic_event_profile/weapon_handling)

/// Other Shiptest accessories (e.g. the ammo counter) still use their own controls.
/datum/rim_gun_build/proc/external_mount(socket)
	for(var/obj/item/shiptest_accessory/accessory in weapon)
		if(accessory.slot_category == socket && !istype(accessory, /obj/item/shiptest_accessory/scope))
			return accessory

/datum/rim_gun_build/proc/style(socket, obj/item/piece = null)
	if(!piece)
		piece = mounted(socket)
	if(QDELETED(piece))
		return null
	switch(socket)
		if("optic")
			return istype(piece, /obj/item/shiptest_accessory/long_scope) ? "long" : "short"
		if("rail")
			if(istype(piece, /obj/item/suppressor))
				return "quiet"
			return family == "pm" ? "lamp" : "light"
		if("feed")
			if(cell_socket)
				var/obj/item/stock_parts/power_store/cell/shiptest/battery = piece
				return battery.rim_housing || "cell"
			if(istype(piece, /obj/item/ammo_box/magazine/shiptest_field/skm_762_40/drum))
				return "drum"
			if(istype(piece, /obj/item/ammo_box/magazine/shiptest_field/skm_762_40/extended))
				return "curved"
			if(istype(piece, /obj/item/ammo_box/magazine/m9mm/fire))
				return "orange"
			return profile["feed"][1]
	return piece.icon_state

/// The pistol light attaches to the frame and stays in place without a barrel.
/datum/rim_gun_build/proc/requires_barrel(finish)
	return finish == "quiet" || finish == "light"

/// Only painted objects need to remember the chosen colour after detaching.
/datum/component/rim_part_paint
	var/hex

/datum/rim_gun_build/proc/tint(obj/item/piece)
	if(!islist(piece?.color))
		return null
	var/datum/component/rim_part_paint/paint = piece.GetComponent(/datum/component/rim_part_paint)
	return paint?.hex

/// Recolour the original luminance. Keep a little contrast even on black
/// and brighten dark steel for white paint. The preview uses this same matrix.
/datum/rim_gun_build/proc/paint_matrix(hex)
	var/list/channels = rgb2num(hex)
	var/red = 0.24 + 1.75 * channels[1] / 255
	var/green = 0.24 + 1.75 * channels[2] / 255
	var/blue = 0.24 + 1.75 * channels[3] / 255
	return list(
		0.30 * red, 0.30 * green, 0.30 * blue,
		0.59 * red, 0.59 * green, 0.59 * blue,
		0.11 * red, 0.11 * green, 0.11 * blue,
	)

/datum/rim_gun_build/proc/layers()
	var/list/result = list()
	if(frame_color)
		result[model] = frame_color
	for(var/socket in profile)
		var/obj/item/piece = mounted(socket)
		if(!piece)
			continue
		var/finish = style(socket, piece)
		if(!finish)
			continue
		if(socket == "stock" && (model == "skm_carbine" || model == "skm_inteqsmg"))
			var/obj/item/gun/ballistic/automatic/shiptest_smg/carbine = weapon
			if(!carbine.stock_extended)
				finish = "[finish]_folded"
		result["[model]_[finish]"] = tint(piece)
	if(model == "skm_lmg" && parts["barrel"])
		var/obj/item/gun/ballistic/automatic/shiptest_smg/lmg = weapon
		var/bipod = lmg.bipod_user ? "skm_lmg_bipod_open" : "skm_lmg_bipod_shut"
		result[bipod] = tint(parts["barrel"])
	if(family == "skm" && !parts["bolt"] && mounted("optic"))
		result += "[model]_support"
	return result

/datum/rim_gun_build/proc/on_world(datum/source, list/overlays)
	SIGNAL_HANDLER
	var/list/current = layers()
	if(!deep_compare_list(last_tints, current))
		last_tints = current
		last_layers = list()
		for(var/state in current)
			var/mutable_appearance/layer = mutable_appearance(weapon.icon, state)
			if(current[state])
				layer.color = color_to_full_rgba_matrix(paint_matrix(current[state]))
			last_layers[state] = layer
		if(!busy && ismob(weapon.loc))
			weapon.update_slot_icon()
	for(var/state in last_layers)
		overlays += last_layers[state]

/datum/rim_gun_build/proc/on_worn(datum/source, list/overlays, mutable_appearance/standing, isinhands, icon_file)
	SIGNAL_HANDLER
	if(!isinhands)
		return
	for(var/state in last_layers)
		var/mutable_appearance/world_layer = last_layers[state]
		var/mutable_appearance/hand_layer = mutable_appearance(icon_file, state)
		hand_layer.color = world_layer.color
		overlays += hand_layer

/// Look only at carried items, unlocked personal storage and parts from this build at the user's feet.
/datum/rim_gun_build/proc/inventory(mob/living/user)
	var/list/items = list()
	for(var/obj/item/held as anything in user.held_items)
		if(held && held != weapon)
			items += held
	var/obj/item/backpack = user.get_item_by_slot(ITEM_SLOT_BACK)
	if(backpack?.atom_storage && !backpack.atom_storage.locked)
		items += backpack.contents
	for(var/obj/item/storage/box/rim_gun_parts/kit in items.Copy())
		if(kit.atom_storage && !kit.atom_storage.locked)
			items += kit.contents
	for(var/socket in removed)
		var/datum/weakref/ref = removed[socket]
		var/obj/item/piece = ref.resolve()
		if(piece && isturf(user.loc) && piece.loc == user.loc && !piece.anchored && user.can_perform_action(piece))
			items |= piece
	return items

/datum/rim_gun_build/proc/fits(socket, obj/item/piece, mob/living/user)
	if(QDELETED(piece) || HAS_TRAIT(piece, TRAIT_NODROP) || (piece.item_flags & (ABSTRACT|DROPDEL)))
		return FALSE
	switch(socket)
		if("optic")
			var/obj/item/shiptest_accessory/scope/sight = piece
			return istype(sight) && !sight.host_weapon && !external_mount(socket) && sight.can_mount(weapon, user)
		if("rail")
			return (istype(piece, /obj/item/flashlight/seclite) && !external_mount(socket)) || (family == "pm" && istype(piece, /obj/item/suppressor) && weapon.can_suppress)
		if("feed")
			return cell_socket && is_type_in_list(piece, cell_socket.compatible_cells)
	var/obj/item/rim_gun_part/part = piece
	return istype(part) && part.family == family && part.socket == socket && (part.icon_state in profile[socket])

/// Reserve an already validated inventory item before changing any installed state.
/datum/rim_gun_build/proc/take(mob/living/user, obj/item/piece)
	if(user.is_holding(piece))
		return user.transferItemToLoc(piece, weapon)
	if(isturf(user.loc) && piece.loc == user.loc)
		piece.forceMove(weapon)
	else
		var/obj/item/container = piece.loc
		if(!istype(container) || !container.atom_storage || container.atom_storage.locked)
			return FALSE
		container.atom_storage.remove_single(user, piece, weapon, silent = TRUE)
	return piece.loc == weapon

/datum/rim_gun_build/proc/give_back(mob/living/user, obj/item/piece)
	// Leave the socket first, so the native exit handlers clear actions and references.
	piece.forceMove(user.drop_location())
	user.put_in_hands(piece)

/datum/rim_gun_build/proc/detach(socket, mob/living/user)
	if(socket == "feed" && !cell_socket)
		return FALSE
	var/obj/item/old = mounted(socket)
	if(!old)
		return FALSE
	if(socket == "barrel")
		if(requires_barrel(style("rail")))
			detach("rail", user)
		if(model == "skm_lmg")
			var/obj/item/gun/ballistic/automatic/shiptest_smg/lmg = weapon
			lmg.fold_field_bipod(FALSE)
	removed[socket] = WEAKREF(old)
	give_back(user, old)
	return TRUE

/datum/rim_gun_build/proc/install(socket, obj/item/piece, mob/living/user)
	switch(socket)
		if("optic")
			var/obj/item/shiptest_accessory/scope/sight = piece
			sight.finish_attachment(weapon, user)
		if("rail")
			if(istype(piece, /obj/item/suppressor))
				var/obj/item/gun/ballistic/pistol = weapon
				pistol.install_suppressor(piece)
			else
				light_mount.add_light(piece, user)
		if("feed")
			cell_socket?.set_battery(piece)
		else
			parts[socket] = piece
	removed -= socket

/// Resolve every weak reference first. Never create a replacement for a missing item.
/datum/rim_gun_build/proc/reassemble(mob/living/user, list/items)
	var/list/pending = list()
	for(var/socket in profile)
		var/datum/weakref/ref = removed[socket]
		if(!ref || mounted(socket))
			continue
		var/obj/item/piece = ref.resolve()
		if(!(piece in items) || !fits(socket, piece, user))
			return FALSE
		pending[socket] = piece
	if(!length(pending))
		return FALSE
	if(pending["rail"] && !mounted("barrel") && !pending["barrel"] && requires_barrel(style("rail", pending["rail"])))
		return FALSE
	var/list/reserved = list()
	for(var/socket in pending)
		var/obj/item/piece = pending[socket]
		if(!take(user, piece))
			for(var/obj/item/undo as anything in reserved)
				give_back(user, undo)
			return FALSE
		reserved += piece
	for(var/socket in pending)
		install(socket, pending[socket], user)
	return TRUE
