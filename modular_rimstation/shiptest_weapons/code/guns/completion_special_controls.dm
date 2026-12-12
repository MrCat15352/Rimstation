/obj/projectile/bullet/shiptest/game/p50/penetrator/railgun/on_hit(atom/target, blocked, pierce_hit)
	. = ..()
	if(ismecha(target))
		var/obj/vehicle/sealed/mecha/chassis = target
		chassis.take_damage(50)
	return BULLET_ACT_HIT

/obj/item/gun/ballistic/shotgun/shiptest_blasting_hammer
	can_muzzle_flash = FALSE
	var/charge_prepared = FALSE
	var/mob/living/charging_user

/obj/item/gun/ballistic/shotgun/shiptest_blasting_hammer/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/two_handed, force_unwielded = force, force_wielded = 40)

/obj/item/gun/ballistic/shotgun/shiptest_blasting_hammer/Destroy()
	end_hammer_charge()
	return ..()

/obj/item/gun/ballistic/shotgun/shiptest_blasting_hammer/try_fire_gun(atom/target, mob/living/user, params)
	return NONE

/obj/item/gun/ballistic/shotgun/shiptest_blasting_hammer/give_gun_safeties()
	return

/obj/item/gun/ballistic/shotgun/shiptest_blasting_hammer/proc/spend_blank()
	if(!HAS_TRAIT(src, TRAIT_WIELDED) || !istype(chambered, /obj/item/ammo_casing/shiptest/shotgun/blank) || !chambered.loaded_projectile)
		return FALSE
	QDEL_NULL(chambered.loaded_projectile)
	chambered.update_appearance()
	playsound(src, fire_sound, 100, TRUE)
	return TRUE

/obj/item/gun/ballistic/shotgun/shiptest_blasting_hammer/attack(mob/living/target, mob/user)
	. = ..()
	if(!HAS_TRAIT(src, TRAIT_WIELDED))
		return
	var/assisted = spend_blank()
	if(assisted)
		target.Knockdown(1 SECONDS)
		target.flash_act()
		target.apply_damage(40, BRUTE, user.zone_selected)
		new /obj/effect/temp_visual/kinetic_blast(get_turf(target))
	if(!target.anchored)
		var/turf/destination = get_edge_target_turf(target, user.dir)
		target.safe_throw_at(destination, assisted ? rand(5, 6) : rand(1, 2), 2, user, gentle = TRUE)

/obj/item/gun/ballistic/shotgun/shiptest_blasting_hammer/pre_attack(atom/target, mob/living/user, list/modifiers, list/attack_modifiers)
	if(!isliving(target) && user.Adjacent(target) && spend_blank())
		demolition_mod = 10
		addtimer(VARSET_CALLBACK(src, demolition_mod, initial(demolition_mod)), 1)
	return ..()

/obj/item/gun/ballistic/shotgun/shiptest_blasting_hammer/attack_self(mob/living/user)
	if(SEND_SIGNAL(src, COMSIG_ITEM_ATTACK_SELF, user) & COMPONENT_CANCEL_ATTACK_CHAIN)
		return
	return ..()

/obj/item/gun/ballistic/shotgun/shiptest_blasting_hammer/attack_self_secondary(mob/user, modifiers)
	rack(user)
	return SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN

/obj/item/gun/ballistic/shotgun/shiptest_blasting_hammer/update_icon_state()
	. = ..()
	var/count = min(3, (chambered ? 1 : 0) + (magazine?.ammo_count() || 0))
	icon_state = "blasting-[count]"

/obj/item/gun/ballistic/shotgun/shiptest_blasting_hammer/proc/end_hammer_charge()
	if(charging_user)
		UnregisterSignal(charging_user, COMSIG_MOVABLE_BUMP)
		charging_user = null

/obj/item/gun/ballistic/shotgun/shiptest_blasting_hammer/ranged_interact_with_atom(atom/interacting_with, mob/living/user, list/modifiers)
	if(!charge_prepared || charging_user || !HAS_TRAIT(src, TRAIT_WIELDED))
		return NONE
	var/turf/destination = get_turf(interacting_with)
	if(!destination)
		return NONE
	charge_prepared = FALSE
	charging_user = user
	RegisterSignal(user, COMSIG_MOVABLE_BUMP, PROC_REF(on_hammer_collision))
	if(!user.safe_throw_at(destination, get_dist(user, destination), 2, user, callback = CALLBACK(src, PROC_REF(end_hammer_charge)), gentle = TRUE))
		end_hammer_charge()
	return ITEM_INTERACT_SUCCESS

/obj/item/gun/ballistic/shotgun/shiptest_blasting_hammer/proc/on_hammer_collision(mob/living/user, atom/hit_target)
	SIGNAL_HANDLER
	end_hammer_charge()
	if(isliving(hit_target))
		INVOKE_ASYNC(src, TYPE_PROC_REF(/obj/item, attack), hit_target, user)

/datum/action/item_action/shiptest_hammer_charge
	name = "Prepare Hammer Charge"
	desc = "Prepare a lunge towards the next target while wielding the hammer."

/datum/action/item_action/shiptest_hammer_charge/do_effect(trigger_flags)
	var/obj/item/gun/ballistic/shotgun/shiptest_blasting_hammer/hammer = target
	if(!owner.is_holding(hammer))
		return FALSE
	hammer.charge_prepared = !hammer.charge_prepared
	hammer.balloon_alert(owner, hammer.charge_prepared ? "charge prepared" : "charge cancelled")
	return TRUE

/obj/item/shiptest_ted_pack
	desc = "A wearable T.E.D. controller. Deploy the linked projection apparatus while the pack is on your back."
	slot_flags = ITEM_SLOT_BACK
	w_class = WEIGHT_CLASS_BULKY
	slowdown = 1
	inhand_icon_state = "backpack"
	lefthand_file = 'icons/mob/inhands/equipment/backpack_lefthand.dmi'
	righthand_file = 'icons/mob/inhands/equipment/backpack_righthand.dmi'
	actions_types = list(/datum/action/item_action/shiptest_ted_projector)
	var/obj/item/gun/energy/shiptest_chrono/apparatus

/obj/item/shiptest_ted_pack/Destroy()
	QDEL_NULL(apparatus)
	return ..()

/obj/item/shiptest_ted_pack/dropped(mob/user, silent)
	. = ..()
	QDEL_NULL(apparatus)

/obj/item/shiptest_ted_pack/item_action_slot_check(slot, mob/user)
	return slot == ITEM_SLOT_BACK

/datum/action/item_action/shiptest_ted_projector
	name = "Toggle T.E.D. Projector"
	desc = "Deploy the projection apparatus from the worn pack or put it away."

/datum/action/item_action/shiptest_ted_projector/do_effect(trigger_flags)
	var/obj/item/shiptest_ted_pack/pack = target
	if(owner.get_item_by_slot(ITEM_SLOT_BACK) != pack)
		return FALSE
	if(pack.apparatus)
		QDEL_NULL(pack.apparatus)
		return TRUE
	pack.apparatus = new(pack)
	if(!owner.put_in_hands(pack.apparatus))
		QDEL_NULL(pack.apparatus)
		return FALSE
	return TRUE

/obj/item/gun/energy/shiptest_chrono
	var/datum/weakref/pack_reference
	var/obj/item/mod/module/tem/shiptest_handheld/controller

/obj/item/gun/energy/shiptest_chrono/Initialize(mapload)
	. = ..()
	if(!istype(loc, /obj/item/shiptest_ted_pack))
		return INITIALIZE_HINT_QDEL
	pack_reference = WEAKREF(loc)
	controller = new(src)
	controller.projector_reference = WEAKREF(src)

/obj/item/gun/energy/shiptest_chrono/Destroy()
	var/obj/item/shiptest_ted_pack/pack = pack_reference?.resolve()
	if(pack?.apparatus == src)
		pack.apparatus = null
	QDEL_NULL(controller)
	return ..()

/obj/item/gun/energy/shiptest_chrono/before_firing(atom/target, mob/living/user)
	. = ..()
	if(controller.field)
		controller.field_disconnect(controller.field)
	var/obj/projectile/energy/chrono_beam/beam = chambered.loaded_projectile
	beam.tem_weakref = WEAKREF(controller)

/obj/item/gun/energy/shiptest_chrono/can_trigger_gun(mob/living/user, akimbo_usage)
	if(!user.is_holding(src) || user.get_item_by_slot(ITEM_SLOT_BACK) != pack_reference?.resolve())
		return FALSE
	return ..()

/obj/item/mod/module/tem/shiptest_handheld
	var/datum/weakref/projector_reference

/obj/item/mod/module/tem/shiptest_handheld/Destroy()
	field_disconnect(field)
	return ..()

/obj/item/mod/module/tem/shiptest_handheld/field_connect(obj/structure/chrono_field/new_field)
	var/obj/item/gun/energy/shiptest_chrono/gun = projector_reference?.resolve()
	if(!gun || new_field.tem)
		return
	startpos = get_turf(gun)
	field = new_field
	new_field.tem = src

/obj/item/mod/module/tem/shiptest_handheld/field_disconnect(obj/structure/chrono_field/current_field)
	if(current_field?.tem == src)
		current_field.tem = null
	field = null
	startpos = null

/obj/item/mod/module/tem/shiptest_handheld/field_check(obj/structure/chrono_field/current_field)
	var/obj/item/gun/energy/shiptest_chrono/gun = projector_reference?.resolve()
	var/mob/living/shooter = gun?.loc
	if(field == current_field && istype(shooter) && get_turf(gun) == startpos && shooter.body_position == STANDING_UP && !HAS_TRAIT(shooter, TRAIT_INCAPACITATED) && gun.can_trigger_gun(shooter) && current_field in view(3, startpos))
		return TRUE
	field_disconnect(current_field)
	return FALSE

/obj/item/gun/energy/shiptest/support/pulse/prize/Initialize(mapload)
	. = ..()
	SSpoints_of_interest.make_point_of_interest(src)
	var/turf/location = get_turf(src)
	message_admins("A pulse rifle prize has been created at [ADMIN_VERBOSEJMP(location)].")
	log_game("A pulse rifle prize has been created at [AREACOORD(location)].")
	notify_ghosts("Someone won a pulse rifle as a prize!", source = src, header = "Pulse rifle prize")


/obj/projectile/energy/chrono_beam/shiptest/on_hit(atom/target, blocked, pierce_hit)
	var/obj/item/mod/module/tem/shiptest_handheld/controller = tem_weakref?.resolve()
	if(istype(controller) && isliving(target))
		var/obj/structure/chrono_field/shiptest/new_field = new(target.loc, target, controller)
		controller.field_connect(new_field)
		return BULLET_ACT_HIT
	return ..()

/obj/structure/chrono_field/shiptest
	timetokill = 15
