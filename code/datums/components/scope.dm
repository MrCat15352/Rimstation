/// One sight owns the local camera. Keeping the eye on the mob preserves BYOND sight and map clicks.
/mob/var/datum/component/scope/active_scope

/datum/component/scope
	dupe_mode = COMPONENT_DUPE_UNIQUE
	/// Native optics have a per-axis limit relative to half the viewport.
	var/range_modifier = 1
	/// Fixed-distance sights (in tiles) do not gain range on wide monitors.
	var/offset_tiles
	var/zoom_method
	/// Factory action to restore when a removable optic is detached.
	var/item_action_type
	var/require_wield = FALSE
	var/allow_movement = TRUE
	/// Allowed axes. A diagonal requires both bits.
	var/allowed_directions = ALL_CARDINALS
	var/transition_time = 0.2 SECONDS
	var/reticle_type = /atom/movable/screen/fullscreen/scope_reticle
	var/aim_movespeed_modifier
	/// A holder may have an inactive sight and still needs hand-change notifications.
	var/mob/holder
	var/datum/action/item_action/scope_action
	var/mob/viewer
	var/client/view_client
	var/base_x
	var/base_y
	var/offset_x
	var/offset_y
	var/limit_x
	var/limit_y
	/// Optional manual focus within the original limits.
	var/focus_tiles
	/// Optional starting distance in tiles for variable-focus devices.
	var/initial_focus

/datum/component/scope/Initialize(range_modifier = 1, zoom_method = ZOOM_METHOD_RIGHT_CLICK, item_action_type, offset_tiles, transition_time, allow_movement, require_wield, allowed_directions, initial_focus)
	if(!isitem(parent))
		return COMPONENT_INCOMPATIBLE
	src.range_modifier = range_modifier
	src.offset_tiles = offset_tiles
	src.initial_focus = initial_focus
	src.zoom_method = zoom_method
	src.item_action_type = item_action_type
	if(!isnull(transition_time))
		src.transition_time = transition_time
	if(!isnull(allow_movement))
		src.allow_movement = allow_movement
	if(!isnull(allowed_directions))
		src.allowed_directions = allowed_directions
	if(!isnull(require_wield))
		src.require_wield = require_wield
	if(zoom_method == ZOOM_METHOD_WIELD)
		src.require_wield = TRUE
	if(isgun(parent) && !item_action_type)
		src.item_action_type = /datum/action/item_action/weapon_scope

/datum/component/scope/Destroy(force)
	// Forced component deletion skips UnregisterFromParent when the parent is destroyed.
	if(force)
		on_leave()
		scope_action = null
	return ..()

/datum/component/scope/RegisterWithParent()
	RegisterSignal(parent, COMSIG_ITEM_EQUIPPED, PROC_REF(on_equip))
	RegisterSignals(parent, list(COMSIG_MOVABLE_MOVED, COMSIG_ITEM_DROPPED), PROC_REF(on_leave))
	RegisterSignal(parent, COMSIG_ATOM_EXAMINE, PROC_REF(on_examine))
	if(require_wield)
		RegisterSignal(parent, SIGNAL_REMOVETRAIT(TRAIT_WIELDED), PROC_REF(stop_zooming))
	switch(zoom_method)
		if(ZOOM_METHOD_RIGHT_CLICK)
			RegisterSignal(parent, COMSIG_RANGED_ITEM_INTERACTING_WITH_ATOM_SECONDARY, PROC_REF(do_secondary_zoom))
		if(ZOOM_METHOD_WIELD)
			RegisterSignal(parent, SIGNAL_ADDTRAIT(TRAIT_WIELDED), PROC_REF(on_wielded))
	if(isgun(parent))
		RegisterSignal(parent, COMSIG_ITEM_UI_ACTION_SLOT_CHECKED, PROC_REF(check_slot))
	// A mode can add a scope to an already held weapon.
	var/obj/item/item = parent
	if(ismob(item.loc))
		var/mob/user = item.loc
		on_equip(item, user, user.get_slot_by_item(item))
	if(item_action_type)
		set_action(item_action_type)

/datum/component/scope/UnregisterFromParent()
	on_leave()
	var/obj/item/item = parent
	if(!QDELETED(scope_action))
		item.remove_item_action(scope_action)
	scope_action = null
	UnregisterSignal(parent, list(
		COMSIG_ITEM_EQUIPPED,
		COMSIG_MOVABLE_MOVED,
		COMSIG_ITEM_DROPPED,
		COMSIG_ATOM_EXAMINE,
		COMSIG_ITEM_UI_ACTION_SLOT_CHECKED,
		COMSIG_RANGED_ITEM_INTERACTING_WITH_ATOM_SECONDARY,
		SIGNAL_ADDTRAIT(TRAIT_WIELDED),
		SIGNAL_REMOVETRAIT(TRAIT_WIELDED),
	))

/datum/component/scope/proc/set_action(action_type)
	if(!QDELETED(scope_action) && scope_action.type == action_type)
		return
	var/obj/item/item = parent
	if(!QDELETED(scope_action))
		item.remove_item_action(scope_action)
	// add_item_action immediately checks the slot, so assign the reference first.
	scope_action = new action_type(item)
	item.add_item_action(scope_action)
	RegisterSignal(scope_action, COMSIG_ACTION_REMOVED, PROC_REF(stop_zooming))

/datum/component/scope/proc/check_slot(obj/item/source, mob/user, datum/action/action, slot)
	SIGNAL_HANDLER
	if(action == scope_action && (!(slot & ITEM_SLOT_HANDS) || user.get_active_held_item() != source))
		return COMPONENT_ITEM_ACTION_SLOT_INVALID
	return NONE

/datum/component/scope/proc/on_equip(obj/item/source, mob/user, slot)
	SIGNAL_HANDLER
	on_leave()
	if(!(slot & ITEM_SLOT_HANDS))
		return
	holder = user
	RegisterSignal(holder, COMSIG_MOB_SWAP_HANDS, PROC_REF(on_swap))
	RegisterSignal(holder, COMSIG_QDELETING, PROC_REF(on_leave))

/datum/component/scope/proc/on_leave()
	SIGNAL_HANDLER
	stop_zooming()
	if(holder)
		UnregisterSignal(holder, list(COMSIG_MOB_SWAP_HANDS, COMSIG_QDELETING))
		if(!QDELETED(scope_action) && scope_action.owner == holder)
			scope_action.Remove(holder)
		holder = null

/datum/component/scope/proc/on_swap(mob/user, obj/item/current, obj/item/previous)
	SIGNAL_HANDLER
	if(parent != current && parent != previous)
		return
	if(current != parent)
		stop_zooming()
	if(scope_action)
		var/obj/item/item = parent
		item.give_item_action(scope_action, user, ITEM_SLOT_HANDS)

/datum/component/scope/proc/do_secondary_zoom(datum/source, mob/user, atom/target, list/modifiers)
	SIGNAL_HANDLER
	toggle(user)
	return ITEM_INTERACT_BLOCKING

/datum/component/scope/proc/on_wielded(obj/item/source)
	SIGNAL_HANDLER
	zoom(source.loc)

/datum/component/scope/proc/on_examine(datum/source, mob/user, list/examine_list)
	SIGNAL_HANDLER
	switch(zoom_method)
		if(ZOOM_METHOD_RIGHT_CLICK)
			examine_list += span_notice("Use the scope button or <b>right-click</b> at range to toggle your sight.")
		if(ZOOM_METHOD_WIELD)
			examine_list += span_notice("Hold it with both hands to look ahead.")
	if(!offset_tiles)
		examine_list += span_notice("Turn to look in another direction. Use <b>Ctrl + mouse wheel</b> to adjust viewing distance.")

/datum/component/scope/proc/toggle(mob/user)
	if(!user)
		return FALSE
	if(viewer == user)
		stop_zooming()
		return TRUE
	return zoom(user)

/datum/component/scope/proc/can_aim(mob/user)
	if(holder)
		return holder == user && user.get_active_held_item() == parent
	return !isgun(parent) && zoom_method == ZOOM_METHOD_ITEM_ACTION && scope_action?.owner == user

/datum/component/scope/proc/can_use_camera(mob/user)
	var/client/camera = user.client
	return camera && camera.eye == user && camera.perspective == MOB_PERSPECTIVE && !camera.view_size?.is_suppressed && !camera.view_size?.isZooming()

/datum/component/scope/proc/zoom(mob/user)
	if(viewer || !isliving(user) || !isturf(user.loc) || IS_UNCONSCIOUS_OR_CRIT(user) || HAS_TRAIT(user, TRAIT_INCAPACITATED) || user.is_blind())
		return FALSE
	var/obj/item/item = parent
	if(item.loc != user || !can_aim(user) || (require_wield && !HAS_TRAIT(item, TRAIT_WIELDED)) || !can_use_camera(user))
		return FALSE
	if(!user.dir || (user.dir & ~allowed_directions))
		return FALSE

	user.active_scope?.stop_zooming(src)
	viewer = user
	user.active_scope = src
	view_client = user.client
	if(view_client)
		base_x = view_client.pixel_x
		base_y = view_client.pixel_y
		RegisterSignals(view_client, list(COMSIG_CLIENT_SET_EYE, COMSIG_VIEW_SET), PROC_REF(stop_zooming))
	if(!holder)
		RegisterSignal(user, COMSIG_QDELETING, PROC_REF(stop_zooming))
	RegisterSignal(user, COMSIG_ATOM_DIR_CHANGE, PROC_REF(on_turn))
	RegisterSignal(user, COMSIG_MOVABLE_MOVED, PROC_REF(on_walk))
	RegisterSignal(user, COMSIG_LIVING_STATUS_APPLIED, PROC_REF(on_status))
	RegisterSignals(user, stop_signals(), PROC_REF(stop_zooming))
	if(!offset_tiles)
		RegisterSignal(user, COMSIG_MOUSE_SCROLL_ON, PROC_REF(on_scroll))
	ADD_TRAIT(user, TRAIT_USER_SCOPED, REF(src))
	if(aim_movespeed_modifier)
		user.add_movespeed_modifier(aim_movespeed_modifier)
	if(view_client)
		user.playsound_local(parent, 'sound/items/weapons/scope.ogg', 75, TRUE)
		show_reticle(user)
	focus_tiles = initial_focus
	set_limits(view_client?.view || world.view)
	update_offset(user.dir)
	update_button()
	return TRUE

/datum/component/scope/proc/stop_signals()
	var/static/list/signals = list(
		COMSIG_MOB_LOGOUT,
		COMSIG_MOB_CLIENT_LOGIN,
		COMSIG_MOB_RESET_PERSPECTIVE,
		COMSIG_MOB_STATCHANGE,
		COMSIG_LIVING_DEATH,
		COMSIG_MOVABLE_Z_CHANGED,
		COMSIG_MOVABLE_POST_TELEPORT,
		SIGNAL_ADDTRAIT(TRAIT_INCAPACITATED),
		SIGNAL_ADDTRAIT(TRAIT_KNOCKEDOUT),
	)
	return signals

/datum/component/scope/proc/on_status(mob/user, datum/status_effect/effect)
	SIGNAL_HANDLER
	if(istype(effect, /datum/status_effect/grouped/blindness) && user.is_blind())
		stop_zooming()

/datum/component/scope/proc/on_turn(mob/user, old_dir, new_dir)
	SIGNAL_HANDLER
	if(old_dir == new_dir)
		return
	if(!new_dir || (new_dir & ~allowed_directions))
		stop_zooming()
		return
	// The signal fires before BYOND commits user.dir.
	update_offset(new_dir)

/datum/component/scope/proc/on_walk(mob/user, atom/old_loc, direction, forced)
	SIGNAL_HANDLER
	if(!allow_movement || forced || !isturf(user.loc) || old_loc?.z != user.z)
		stop_zooming()
		return
	// A normal step only matters within reach of a map edge.
	var/edge_x = min(user.x - 1, old_loc.x - 1, world.maxx - user.x, world.maxx - old_loc.x)
	var/edge_y = min(user.y - 1, old_loc.y - 1, world.maxy - user.y, world.maxy - old_loc.y)
	if(edge_x * ICON_SIZE_X < limit_x || edge_y * ICON_SIZE_Y < limit_y)
		update_offset(user.dir)

/datum/component/scope/proc/on_scroll(mob/user, atom/over, delta_x, delta_y, params)
	SIGNAL_HANDLER
	var/list/modifiers = params2list(params)
	if(!delta_y || istype(over, /atom/movable/screen) || !LAZYACCESS(modifiers, CTRL_CLICK))
		return
	var/max_tiles = (user.dir & (EAST|WEST)) ? limit_x / ICON_SIZE_X : limit_y / ICON_SIZE_Y
	focus_tiles = clamp(min(focus_tiles || max_tiles, max_tiles) + sign(delta_y), 1, max_tiles)
	update_offset(user.dir)

/datum/component/scope/proc/set_limits(view_size)
	var/list/dimensions = getviewsize(view_size)
	limit_x = round(ICON_SIZE_X * (offset_tiles || range_modifier * dimensions[1] / 2))
	limit_y = round(ICON_SIZE_Y * (offset_tiles || range_modifier * dimensions[2] / 2))

/datum/component/scope/proc/update_offset(direction)
	var/distance_x = focus_tiles ? min(limit_x, focus_tiles * ICON_SIZE_X) : limit_x
	var/distance_y = focus_tiles ? min(limit_y, focus_tiles * ICON_SIZE_Y) : limit_y
	var/new_x = (direction & EAST) ? distance_x : (direction & WEST) ? -distance_x : 0
	var/new_y = (direction & NORTH) ? distance_y : (direction & SOUTH) ? -distance_y : 0
	new_x = clamp(new_x, (1 - viewer.x) * ICON_SIZE_X, (world.maxx - viewer.x) * ICON_SIZE_X)
	new_y = clamp(new_y, (1 - viewer.y) * ICON_SIZE_Y, (world.maxy - viewer.y) * ICON_SIZE_Y)
	if(new_x == offset_x && new_y == offset_y)
		return
	offset_x = new_x
	offset_y = new_y
	move_camera(new_x, new_y, transition_time)

/// Replace any pending movement with an absolute destination. Never add to a previous pan.
/datum/component/scope/proc/move_camera(dx, dy, duration)
	if(view_client)
		animate(view_client, pixel_x = base_x + dx, pixel_y = base_y + dy, time = duration, easing = SINE_EASING)

/datum/component/scope/proc/show_reticle(mob/user)
	return user.overlay_fullscreen("scope", reticle_type, isgun(parent))

/datum/component/scope/proc/stop_zooming(datum/source)
	SIGNAL_HANDLER
	var/mob/user = viewer
	if(!user)
		return
	viewer = null
	UnregisterSignal(user, stop_signals())
	UnregisterSignal(user, list(COMSIG_ATOM_DIR_CHANGE, COMSIG_MOVABLE_MOVED, COMSIG_LIVING_STATUS_APPLIED, COMSIG_MOUSE_SCROLL_ON))
	if(!holder)
		UnregisterSignal(user, COMSIG_QDELETING)
	if(view_client)
		UnregisterSignal(view_client, list(COMSIG_CLIENT_SET_EYE, COMSIG_VIEW_SET))
	if(user.active_scope == src)
		user.active_scope = null
		// Restore the original client even during Logout, when mob.client may already be null.
		move_camera(0, 0, source ? 0 : transition_time)
		user.clear_fullscreen("scope", FALSE)
	if(aim_movespeed_modifier)
		user.remove_movespeed_modifier(aim_movespeed_modifier)
	if(view_client && user.client == view_client && !QDELETED(parent) && !QDELETED(user))
		user.playsound_local(parent, 'sound/items/weapons/scope.ogg', 75, TRUE, frequency = -1)
	view_client = null
	focus_tiles = null
	offset_x = null
	offset_y = null
	update_button()
	REMOVE_TRAIT(user, TRAIT_USER_SCOPED, REF(src))

/datum/component/scope/proc/update_button()
	var/datum/action/item_action/weapon_sight/sight = scope_action
	if(QDELETED(sight) || !istype(sight) || !sight.active_icon_state)
		return
	sight.button_icon_state = viewer ? sight.active_icon_state : initial(sight.button_icon_state)
	sight.build_all_button_icons()

/datum/action/item_action/weapon_sight
	/// Optional icon while looking through this sight.
	var/active_icon_state

/// Use the standard item action group and its incapacitation checks.
/datum/action/item_action/weapon_scope
	parent_type = /datum/action/item_action/weapon_sight
	name = "Toggle Scope"
	desc = "Look along the sights of the weapon in your active hand. Turn to aim. Press again to lower the scope."
	button_icon = 'modular_rimstation/icons/optics.dmi'
	button_icon_state = "scope_off"
	active_icon_state = "scope_on"

/datum/action/item_action/weapon_sight/do_effect(trigger_flags)
	var/obj/item/item = target
	var/datum/component/scope/sight = item?.GetComponent(/datum/component/scope)
	if(!sight || sight.scope_action != src || owner?.get_active_held_item() != item)
		return FALSE
	if(!sight.toggle(owner))
		owner.balloon_alert(owner, sight.require_wield ? "steady with both hands first!" : "cannot aim now!")
		return FALSE
	return TRUE

/datum/action/item_action/hands_free/moth_googles/do_effect(trigger_flags)
	var/obj/item/item = target
	var/datum/component/scope/sight = item?.GetComponent(/datum/component/scope)
	return sight?.toggle(owner)

/// Cosmetic only. Ordinary BYOND map clicks must still supply the exact clicked atom and icon pixels.
/atom/movable/screen/fullscreen/scope_reticle
	icon_state = "scope"
	plane = HUD_PLANE
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
