/obj/projectile/beam/laser/accelerator/shiptest_nanotrasen
	name = "accelerator laser"
	damage = 10
	armour_penetration = 30

/obj/projectile/beam/laser/accelerator/shiptest_nanotrasen/reduce_range()
	. = ..()
	damage = min(60, damage - 3)

/obj/projectile/beam/shiptest_scatter
	damage = 20
	armour_penetration = -10

/obj/projectile/beam/shiptest_scatter/reduce_range()
	. = ..()
	damage = max(0, damage - 1)
	armour_penetration = max(-35, armour_penetration - 5)

/obj/projectile/bullet/shiptest_bof
	name = "4.6x30mm BoF"
	damage = 10

/obj/projectile/bullet/shiptest_bof/on_hit(atom/target, blocked, pierce_hit)
	var/mob/living/fauna = target
	if(istype(fauna) && (FACTION_MINING in fauna.faction) && blocked < 100)
		fauna.apply_damage(50, BRUTE)
	return ..()

/obj/projectile/bullet/shiptest_cy_sweet
	name = "CY-SWEET disruptor round"
	damage = 5
	// Shiptest uses deciseconds per tile. Rimstation uses tiles per decisecond.
	speed = 1 / 1.2

/obj/projectile/bullet/shiptest_cy_sweet/on_hit(atom/target, blocked, pierce_hit)
	. = ..()
	if(iscarbon(target) && blocked < 100)
		var/mob/living/carbon/caught = target
		caught.adjust_fire_stacks(8)
		caught.ignite_mob()
		radiation_pulse(caught, max_range = 0, threshold = RAD_FULL_INSULATION)

/obj/projectile/bullet/dart/shiptest_metalfoam/Initialize(mapload)
	. = ..()
	reagents.add_reagent(/datum/reagent/aluminium, 15)
	reagents.add_reagent(/datum/reagent/foaming_agent, 5)
	reagents.add_reagent(/datum/reagent/toxin/acid/fluacid, 5)

/obj/projectile/bullet/dart/shiptest_tranq
	name = "syringe"
	icon_state = "syringeproj"

/obj/projectile/bullet/dart/shiptest_tranq/Initialize(mapload)
	. = ..()
	reagents.add_reagent(/datum/reagent/medicine/morphine, 7)

/obj/projectile/bullet/shiptest_flechette
	name = "flechette"
	damage = 16
	armour_penetration = 35

/obj/projectile/bullet/shiptest_flechette/reduce_range()
	. = ..()
	damage = max(0, damage - 1)

/obj/projectile/bullet/shrapnel/shiptest_hot
	name = "white-hot metal slag"
	damage = 8
	range = 8
	armour_penetration = -35
	damage_type = BURN

/obj/projectile/bullet/shrapnel/shiptest_hot/on_hit(atom/target, blocked, pierce_hit)
	. = ..()
	if(iscarbon(target) && blocked < 100)
		var/mob/living/carbon/caught = target
		caught.adjust_fire_stacks(15)
		caught.ignite_mob()

/obj/projectile/bullet/shrapnel/shiptest_spicy
	name = "radioactive slag"
	damage_type = BURN
	damage = 10
	range = 8
	armour_penetration = -35

/obj/projectile/bullet/shrapnel/shiptest_spicy/on_hit(atom/target, blocked, pierce_hit)
	. = ..()
	if(iscarbon(target) && blocked < 100)
		radiation_pulse(target, max_range = 0, threshold = RAD_FULL_INSULATION)

/obj/projectile/bullet/shiptest_support_bullet_spur/spur
	name = "spur bullet"
	damage = 40

/obj/projectile/energy/shiptest_dragnet
	name = "energy netting"
	icon_state = "e_netting"
	damage = 10
	damage_type = STAMINA
	range = 10

/obj/projectile/energy/shiptest_dragnet/Initialize(mapload)
	. = ..()
	SpinAnimation()

/obj/projectile/energy/shiptest_dragnet/on_hit(atom/target, blocked, pierce_hit)
	. = ..()
	if(!isliving(target) || blocked >= 100)
		return
	var/turf/impact = get_turf(target)
	if(locate(/obj/effect/nettingportal) in impact)
		return
	var/obj/item/gun/energy/e_gun/dragnet/launcher = fired_from
	if(istype(launcher))
		new /obj/effect/nettingportal(impact, launcher.linked_beacon)
	else
		new /obj/effect/nettingportal(impact)

/obj/projectile/energy/shiptest_dragnet/on_range()
	do_sparks(1, TRUE, src)
	return ..()

/obj/projectile/energy/shiptest_plasmabolt
	name = "ionized plasma"
	damage = 25
	armour_penetration = -15
	range = 8
	damage_type = BURN
	icon_state = "blastwave"
	color = "#00ff00"
	var/heat_power = 6

/obj/projectile/energy/shiptest_plasmabolt/on_hit(atom/target, blocked, pierce_hit)
	. = ..()
	var/mob/living/carbon/caught = target
	if(!istype(caught) || blocked >= 100)
		return
	caught.adjust_bodytemperature(heat_power)
	if(prob(35))
		caught.adjust_fire_stacks(15)
		caught.ignite_mob()
	else if(caught.on_fire)
		caught.adjust_fire_stacks(10)

/obj/projectile/energy/tesla/shiptest_explosive
	power = 5000
	zap_in_flight = FALSE

/obj/projectile/energy/tesla/shiptest_explosive/on_hit(atom/target, blocked, pierce_hit)
	explosion(get_turf(src), flame_range = 3, explosion_cause = src)
	return ..()

/obj/projectile/energy/shiptest_snare_bola
	name = "energy bola"
	icon_state = "e_snare"
	damage = 0
	range = 10

/obj/projectile/energy/shiptest_snare_bola/on_hit(atom/target, blocked, pierce_hit)
	. = ..()
	var/turf/impact = get_turf(target)
	var/obj/item/restraints/legcuffs/bola/energy/bola = new(impact)
	if(blocked < 100)
		bola.ensnare(target)

/obj/projectile/energy/shiptest_snare_bola/on_range()
	new /obj/item/restraints/legcuffs/bola/energy(get_turf(src))
	return ..()

/obj/projectile/shiptest_flame_trace
	name = "flame spray"
	icon_state = "blastwave"
	range = 5
	damage = 0
	pass_flags = PASSMOB

/obj/projectile/shiptest_flame_trace/Moved(atom/old_loc, dir, forced = FALSE, list/old_locs)
	. = ..()
	var/turf/open/current_location = get_turf(src)
	if(istype(current_location))
		current_location.hotspot_expose(850, CELL_VOLUME)

/obj/projectile/hallucination/shiptest_taser
	parent_type = /obj/projectile/hallucination/disabler
	name = "electrode"
	icon_state = "spark"

/obj/projectile/hallucination/shiptest_taser/apply_effect_to_hallucinator(mob/living/afflicted)
	afflicted.Paralyze(2 SECONDS)
	afflicted.adjust_stamina_loss(35)

/obj/item/ammo_casing/arrow/shiptest_despawning
	item_flags = DROPDEL

/obj/item/ammo_box/shiptest_shuffler
	abstract_type = /obj/item/ammo_box/shiptest_shuffler

/obj/item/ammo_box/shiptest_shuffler/attack_self_secondary(mob/user, modifiers)
	stored_ammo = shuffle(stored_ammo)
	playsound(src, 'sound/items/weapons/gun/shotgun/insert_shell.ogg', 50, TRUE)
	balloon_alert(user, "shells shuffled")
	return SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN

/obj/item/ammo_box/shiptest_shuffler/examine(mob/user)
	. = ..()
	. += span_notice("Right-click in hand to shuffle the shells.")

/obj/machinery/deployable_turret/spotlight/shiptest
	var/spotlight_enabled = FALSE

/obj/machinery/deployable_turret/spotlight/shiptest/attack_hand(mob/living/user, list/modifiers)
	. = ..()
	if(!powered() || (machine_stat & BROKEN))
		return .
	spotlight_enabled = !spotlight_enabled
	update_appearance()
	return TRUE

/obj/machinery/deployable_turret/spotlight/shiptest/power_change()
	. = ..()
	if(!powered() || (machine_stat & BROKEN))
		spotlight_enabled = FALSE
		update_appearance()

/obj/machinery/deployable_turret/spotlight/shiptest/update_icon_state()
	. = ..()
	icon_state = spotlight_enabled ? "searchlight_on" : "searchlight_off"
	set_light_power(spotlight_enabled ? 10 : 0)

/obj/machinery/deployable_turret/spotlight/shiptest/fire_helper(mob/user)
	if(!spotlight_enabled || HAS_TRAIT(user, TRAIT_INCAPACITATED) || !(user in buckled_mobs))
		return
	update_positioning()
	if(!isturf(target_turf) || target_turf.density || get_dist(src, target_turf) > 10 || !is_in_sight(src, target_turf))
		return
	new /obj/effect/temp_visual/shiptest_spotlight_beam(target_turf)

/obj/effect/temp_visual/shiptest_spotlight_beam
	name = "spotlight beam"
	icon_state = null
	light_range = 5
	light_power = 5
	duration = 0.3 SECONDS

/obj/effect/temp_visual/shiptest_spotlight_beam/Initialize(mapload)
	. = ..()
	for(var/mob/living/carbon/nearby in viewers(2, src))
		nearby.flash_act()


/obj/projectile/beam/shiptest_hitscan
	hitscan = TRUE

/obj/projectile/beam/shiptest_hitscan/aiming
	damage = 0
	stamina = 0
	range = 150

/obj/item/gun/energy/shiptest/support/particle_rifle
	var/client/aiming_client
	var/mob/living/aiming_user
	var/turf/aim_start
	var/datum/weakref/aimed_target
	var/aim_params
	var/datum/beam/aim_indicator
	var/aim_timer
	var/aim_ready = FALSE
	var/aimed_release = FALSE

/obj/item/gun/energy/shiptest/support/particle_rifle/on_shiptest_drop(datum/source, mob/user)
	SIGNAL_HANDLER
	. = ..()
	UnregisterSignal(user, COMSIG_MOB_CLIENT_LOGIN)
	stop_aiming_input()

/obj/item/gun/energy/shiptest/support/particle_rifle/Destroy()
	stop_aiming_input()
	return ..()

/obj/item/gun/energy/shiptest/support/particle_rifle/on_shiptest_equip(datum/source, mob/user, slot)
	SIGNAL_HANDLER
	. = ..()
	if(!(slot & ITEM_SLOT_HANDS))
		UnregisterSignal(user, COMSIG_MOB_CLIENT_LOGIN)
		stop_aiming_input()
		return
	RegisterSignal(user, COMSIG_MOB_CLIENT_LOGIN, PROC_REF(bind_aiming_input), override = TRUE)
	bind_aiming_input(user)

/obj/item/gun/energy/shiptest/support/particle_rifle/proc/bind_aiming_input(mob/user)
	SIGNAL_HANDLER
	if(!user.is_holding(src) || !user.client || user.client == aiming_client)
		return
	stop_aiming_input()
	aiming_client = user.client
	aiming_user = user
	RegisterSignal(aiming_client, COMSIG_CLIENT_MOUSEDOWN, PROC_REF(on_aim_pressed))
	RegisterSignals(user, list(COMSIG_MOVABLE_MOVED, SIGNAL_REMOVETRAIT(TRAIT_USER_SCOPED)), PROC_REF(cancel_aim))
	RegisterSignal(user, COMSIG_MOB_LOGOUT, PROC_REF(stop_aiming_input))

/obj/item/gun/energy/shiptest/support/particle_rifle/on_shiptest_swap(mob/user, obj/item/current, obj/item/previous)
	SIGNAL_HANDLER
	cancel_aim()
	return ..()

/obj/item/gun/energy/shiptest/support/particle_rifle/proc/stop_aiming_input()
	SIGNAL_HANDLER
	cancel_aim()
	if(aiming_client)
		UnregisterSignal(aiming_client, COMSIG_CLIENT_MOUSEDOWN)
	if(aiming_user)
		UnregisterSignal(aiming_user, list(COMSIG_MOVABLE_MOVED, SIGNAL_REMOVETRAIT(TRAIT_USER_SCOPED), COMSIG_MOB_LOGOUT))
	aiming_client = null
	aiming_user = null

/obj/item/gun/energy/shiptest/support/particle_rifle/proc/can_start_aim()
	var/datum/component/scope/scope = GetComponent(/datum/component/scope/shiptest_energy)
	var/datum/component/gun_safety/shiptest/safety = GetComponent(/datum/component/gun_safety/shiptest)
	return aiming_user?.get_active_held_item() == src && scope?.viewer == aiming_user && HAS_TRAIT(src, TRAIT_WIELDED) && !safety?.safety_currently_on && !fire_cd && can_shoot() && !HAS_TRAIT(aiming_user, TRAIT_INCAPACITATED)

/obj/item/gun/energy/shiptest/support/particle_rifle/proc/on_aim_pressed(client/source, atom/target, turf/location, control, params)
	SIGNAL_HANDLER
	var/list/modifiers = params2list(params)
	if(LAZYACCESS(modifiers, SHIFT_CLICK) || LAZYACCESS(modifiers, CTRL_CLICK) || LAZYACCESS(modifiers, MIDDLE_CLICK) || LAZYACCESS(modifiers, RIGHT_CLICK) || LAZYACCESS(modifiers, ALT_CLICK))
		return
	if(!can_start_aim() || aiming_user.throw_mode)
		return
	if(isnull(location) || istype(target, /atom/movable/screen))
		if(!istype(target, /atom/movable/screen/click_catcher))
			return // A HUD click must not start a charged shot.
		target = parse_caught_click_modifiers(modifiers, get_turf(source.eye), source)
		params = list2params(modifiers)
	if(!target || !get_turf(target) || aiming_user.Adjacent(target))
		return
	source.click_intercept_time = world.time
	cancel_aim()
	aim_start = get_turf(aiming_user)
	RegisterSignal(source, COMSIG_CLIENT_MOUSEUP, PROC_REF(on_aim_released))
	RegisterSignal(source, COMSIG_CLIENT_MOUSEDRAG, PROC_REF(on_aim_drag))
	aim_at(target, params)

/obj/item/gun/energy/shiptest/support/particle_rifle/proc/on_aim_drag(client/source, atom/drag_start, atom/new_target, turf/drag_origin, turf/new_location, initial_control, final_control, params)
	SIGNAL_HANDLER
	if(!new_location)
		if(istype(new_target, /atom/movable/screen) && !istype(new_target, /atom/movable/screen/click_catcher))
			return
		var/list/modifiers = params2list(params)
		new_target = parse_caught_click_modifiers(modifiers, get_turf(source.eye), source)
		params = list2params(modifiers)
	if(!new_target || !get_turf(new_target) || aimed_target?.resolve() == new_target)
		return
	aim_at(new_target, params)

/obj/item/gun/energy/shiptest/support/particle_rifle/proc/aim_at(atom/target, params)
	aimed_target = WEAKREF(target)
	aim_params = params
	aim_ready = shiptest_aim_delay <= 0
	draw_aim_indicator()
	if(aim_timer)
		deltimer(aim_timer)
	if(!aim_ready)
		aim_timer = addtimer(CALLBACK(src, PROC_REF(mark_aim_ready)), shiptest_aim_delay, TIMER_STOPPABLE)

/obj/item/gun/energy/shiptest/support/particle_rifle/proc/mark_aim_ready()
	aim_timer = null
	if(!can_start_aim())
		cancel_aim()
		return
	aim_ready = TRUE
	draw_aim_indicator()

/obj/item/gun/energy/shiptest/support/particle_rifle/proc/draw_aim_indicator()
	QDEL_NULL(aim_indicator)
	var/atom/target = aimed_target?.resolve()
	if(QDELETED(target))
		return
	var/atom/endpoint = target
	var/list/turfs = get_line(aim_start, target)
	for(var/turf/tile as anything in turfs)
		if(tile != aim_start && tile.density)
			endpoint = tile
			break
	aim_indicator = aiming_user.Beam(endpoint, icon_state = "b_beam", maxdistance = 150, beam_color = aim_ready ? COLOR_GREEN : COLOR_RED, alpha = 150)

/obj/item/gun/energy/shiptest/support/particle_rifle/proc/on_aim_released(client/source, atom/target, turf/location, control, params)
	SIGNAL_HANDLER
	var/atom/final_target = aimed_target?.resolve()
	var/last_mouse_params = aim_params
	var/mob/living/shooter = aiming_user
	var/release_valid = aim_ready && final_target && get_turf(shooter) == aim_start && can_start_aim()
	cancel_aim()
	if(release_valid)
		INVOKE_ASYNC(src, PROC_REF(release_aimed_shot), final_target, shooter, last_mouse_params)
	return COMPONENT_CLIENT_MOUSEUP_INTERCEPT

/obj/item/gun/energy/shiptest/support/particle_rifle/proc/release_aimed_shot(atom/target, mob/living/user, params)
	if(QDELETED(target) || user != aiming_user || !can_start_aim())
		return
	aimed_release = TRUE
	try_fire_gun(target, user, params)
	aimed_release = FALSE

/obj/item/gun/energy/shiptest/support/particle_rifle/proc/cancel_aim()
	SIGNAL_HANDLER
	if(aiming_client)
		UnregisterSignal(aiming_client, list(COMSIG_CLIENT_MOUSEUP, COMSIG_CLIENT_MOUSEDRAG))
	if(aim_timer)
		deltimer(aim_timer)
		aim_timer = null
	QDEL_NULL(aim_indicator)
	aimed_target = null
	aim_start = null
	aim_params = null
	aim_ready = FALSE

/obj/item/gun/energy/shiptest/support/particle_rifle/process_fire(atom/target, mob/living/user, message = TRUE, params = null, zone_override = "", bonus_spread = 0)
	if(!aimed_release)
		balloon_alert(user, "scope in, hold and release to shoot!")
		return NONE
	return ..()
