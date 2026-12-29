/datum/rim_gun_build/ui_host(mob/user)
	return weapon

/datum/rim_gun_build/ui_state(mob/user)
	return GLOB.hands_state

/datum/rim_gun_build/ui_status(mob/user, datum/ui_state/state)
	if(QDELETED(weapon) || !isliving(user) || !user.is_holding(weapon))
		return UI_CLOSE
	return ..()

/datum/rim_gun_build/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "RimWeaponParts", weapon.name)
		ui.open()

/// The TGUI preview uses the actual item layers, including the same empty receiver.
/datum/rim_gun_build/proc/png(file, state)
	var/static/list/images = list()
	var/key = "[file]:[state]"
	if(!images[key])
		images[key] = "data:image/png;base64,[icon2base64(icon(file, state, SOUTH, 1))]"
	return images[key]

/datum/rim_gun_build/ui_static_data(mob/user)
	var/list/sprites = list("base" = png(weapon.icon, model))
	var/list/icons = list()
	for(var/socket in profile)
		for(var/finish in profile[socket])
			sprites[finish] = png(weapon.icon, "[model]_[finish]")
			icons[finish] = png('modular_rimstation/shiptest_weapons/icons/parts_items.dmi', finish)
	if(model == "skm_lmg")
		sprites["open"] = png(weapon.icon, "skm_lmg_bipod_open")
		sprites["shut"] = png(weapon.icon, "skm_lmg_bipod_shut")
	if(model == "skm_carbine" || model == "skm_inteqsmg")
		for(var/finish in profile["stock"])
			sprites["[finish]_folded"] = png(weapon.icon, "[model]_[finish]_folded")
	if(family == "skm")
		sprites["support"] = png(weapon.icon, "[model]_support")
	return list(
		"family" = family, "model" = model, "weapon" = weapon.name,
		"required" = required, "profile" = profile, "labels" = GLOB.rim_part_names,
		"sprites" = sprites, "icons" = icons,
	)

/// Recompute the selection from server-owned items. UI values are never used as object paths or refs to locate().
/datum/rim_gun_build/proc/candidates(socket, mob/living/user, list/items)
	var/list/options = list()
	if(socket == "feed" && !cell_socket)
		return options
	for(var/obj/item/piece as anything in items)
		if(!fits(socket, piece, user))
			continue
		var/key = style(socket, piece)
		if(!options[key] || user.is_holding(piece))
			options[key] = piece
	return options

/datum/rim_gun_build/proc/revision()
	var/list/entries = list("frame/[frame_color]")
	for(var/socket in profile)
		var/obj/item/piece = mounted(socket)
		entries += piece ? "[REF(piece)]/[style(socket, piece)]/[tint(piece)]" : "-"
	return entries.Join("|")

/// Never accept a client-supplied colour or find an arbitrary item by reference.
/datum/rim_gun_build/proc/held_spray(mob/living/user)
	for(var/obj/item/toy/crayon/spraycan/can in user.held_items)
		if(can.actually_paints && can.paint_color && !QDELETED(can))
			return can

/datum/rim_gun_build/proc/paint(mob/living/user, socket, list/params)
	if(!istext(socket) || (socket != "base" && !(socket in profile)))
		return FALSE
	var/obj/item/piece = socket == "base" ? weapon : mounted(socket)
	var/obj/item/toy/crayon/spraycan/can = held_spray(user)
	if(!can || can.is_capped || can.remove_coloring || params["source"] != REF(can))
		return FALSE
	if(QDELETED(piece) || (piece != weapon && piece.loc != weapon))
		return FALSE
	var/paint_color = sanitize_hexcolor(can.paint_color)
	var/current = piece == weapon ? frame_color : tint(piece)
	if(params["color"] != paint_color || current == paint_color || !can.use_charges(user, 1))
		return FALSE
	if(piece == weapon)
		frame_color = paint_color
	else
		var/datum/component/rim_part_paint/finish = piece.LoadComponent(/datum/component/rim_part_paint)
		finish.hex = paint_color
		piece.add_atom_colour(paint_matrix(paint_color), FIXED_COLOUR_PRIORITY)
	playsound(weapon, 'sound/effects/spray.ogg', 25, TRUE)
	return TRUE

/datum/rim_gun_build/ui_data(mob/living/user)
	var/list/installed = list()
	var/list/sources = list()
	var/list/colors = list("base" = frame_color)
	var/list/source_colors = list()
	var/obj/item/toy/crayon/spraycan/can = held_spray(user)
	var/list/spray
	if(can)
		spray = list(
			"source" = REF(can), "color" = sanitize_hexcolor(can.paint_color),
			"capped" = can.is_capped, "empty" = !can.charges_left,
			"removing" = can.remove_coloring,
		)
	var/list/occupied = list()
	var/list/items = inventory(user)
	var/restore = FALSE
	var/unavailable = FALSE
	for(var/socket in profile)
		var/obj/item/piece = mounted(socket)
		installed[socket] = style(socket) || ""
		colors[socket] = tint(piece)
		if(socket == "optic" || socket == "rail")
			var/obj/item/attachment = external_mount(socket)
			if(attachment)
				occupied[socket] = attachment.name
		var/list/available = candidates(socket, user, items)
		for(var/key in available)
			var/obj/item/item = available[key]
			sources[key] = REF(item)
			source_colors[key] = tint(item)
		var/datum/weakref/previous = removed[socket]
		if(!piece && previous)
			restore = TRUE
			if(!(previous.resolve() in items))
				unavailable = TRUE
	var/obj/item/gun/ballistic/automatic/shiptest_smg/rifle = weapon
	var/obj/item/ammo_box/magazine/mag = cell_socket ? null : mounted("feed")
	var/list/matrices = list()
	if(spray)
		matrices[spray["color"]] = paint_matrix(spray["color"])
	for(var/list/palette as anything in list(colors, source_colors))
		for(var/key in palette)
			var/hex = palette[key]
			if(hex && !matrices[hex])
				matrices[hex] = paint_matrix(hex)
	return list(
		"matrices" = matrices,
		"colors" = colors, "sourceColors" = source_colors, "spray" = spray,
		"magazine" = mag ? list("name" = mag.name, "capacity" = mag.max_ammo, "icon" = png(mag.icon, mag.icon_state)) : null,
		"installed" = installed, "sources" = sources, "revision" = revision(), "occupied" = occupied,
		"restore" = restore, "unavailable" = unavailable,
		"folded" = istype(rifle) && rifle.stock_art && !rifle.stock_extended,
		"deployed" = istype(rifle) && !!rifle.bipod_user,
	)

/datum/rim_gun_build/proc/change(mob/living/user, socket, finish, source_ref, list/items)
	if(!istext(socket) || !(socket in profile) || !istext(finish))
		return FALSE
	if(socket == "feed" && !cell_socket)
		return FALSE
	var/obj/item/old = mounted(socket)
	if(finish == "")
		return detach(socket, user)
	if(!(finish in profile[socket]) || style(socket) == finish)
		return FALSE
	// The E-80 housing changes without swapping or charging the cell.
	if(socket == "feed" && old)
		cell_socket.battery.rim_housing = finish
		return TRUE
	if(requires_barrel(finish) && !parts["barrel"])
		return FALSE
	var/list/options = candidates(socket, user, items)
	var/obj/item/replacement = options[finish]
	if(!replacement || source_ref != REF(replacement) || !take(user, replacement))
		return FALSE
	if(old)
		// Keep native handling and attached accessories intact on a cosmetic swap.
		give_back(user, old)
	install(socket, replacement, user)
	return TRUE

/datum/rim_gun_build/proc/apply_action(mob/living/user, action, list/params)
	if(busy || QDELETED(weapon) || QDELETED(user) || !user.is_holding(weapon) || !user.can_perform_action(weapon))
		return FALSE
	if(weapon.firing_burst || params["revision"] != revision())
		return FALSE
	busy = TRUE
	switch(action)
		if("strip")
			. = FALSE
			for(var/socket in profile)
				if(detach(socket, user))
					. = TRUE
		if("assemble")
			. = reassemble(user, inventory(user))
		if("change")
			. = change(user, params["socket"], params["finish"], params["source"], inventory(user))
		if("paint")
			. = paint(user, params["socket"], params)
	busy = FALSE
	if(.)
		if(action != "paint")
			play_handling_sound(action == "assemble" || (action == "change" && params["finish"] != ""))
		SEND_SIGNAL(weapon, COMSIG_UPDATE_AMMO_HUD)
		weapon.update_appearance()
		weapon.update_slot_icon()
		weapon.update_item_action_buttons()

/datum/rim_gun_build/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(.)
		return
	if(ui.user != usr || ui_status(ui.user, state) != UI_INTERACTIVE)
		return FALSE
	if(!apply_action(ui.user, action, params))
		weapon.balloon_alert(ui.user, "проверьте сборку и детали!")
	return TRUE
