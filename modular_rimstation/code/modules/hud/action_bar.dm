/// A separate narrow tab keeps the whole action bar accessible with the palette closed.
/atom/movable/screen/toggle_actions
	name = "Свернуть кнопки действий"
	icon = 'modular_rimstation/icons/action_drawer.dmi'
	icon_state = "collapse"
	screen_loc = null
	mouse_over_pointer = MOUSE_HAND_POINTER
	mouse_opacity = MOUSE_OPACITY_OPAQUE

/atom/movable/screen/toggle_actions/Click(location, control, params)
	return toggle(usr)

/atom/movable/screen/toggle_actions/proc/is_collapsed()
	return icon_state == "expand"

/atom/movable/screen/toggle_actions/proc/toggle(mob/user)
	if(!hud || hud.mymob != user || user.hud_used != hud || hud.hud_version != HUD_STYLE_STANDARD)
		return FALSE
	var/collapsing = !is_collapsed()
	icon_state = collapsing ? "expand" : "collapse"
	name = collapsing ? "Развернуть кнопки действий" : "Свернуть кнопки действий"
	// This includes manually positioned buttons. Keep their screen_loc intact.
	for(var/atom/movable/screen/movable/action_button/button in hud.screen_groups[HUD_GROUP_STATIC])
		button.invisibility = collapsing ? INVISIBILITY_ABSTRACT : initial(button.invisibility)
	hud.hide_landings()
	hud.palette_actions.refresh_actions()
	return TRUE
