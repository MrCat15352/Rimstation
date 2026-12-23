/atom/movable/screen/fullscreen/scope_reticle/szot
	icon = 'modular_zubbers/icons/hud/szot_sdc_scope.dmi'

/datum/component/scope/szot
	reticle_type = /atom/movable/screen/fullscreen/scope_reticle/szot

/datum/component/scope/szot/show_reticle(mob/user)
	var/atom/movable/screen/fullscreen/marker = ..()
	var/obj/item/gun/ballistic/automatic/lanca/jastrzab/rifle = parent
	marker.color = rifle.sdc_colour()
	return marker
