/datum/embedding/bullet/shiptest_tracker
	embed_chance = 100
	fall_chance = 0
	jostle_chance = 1
	jostle_pain_mult = 2
	pain_stam_pct = 0.4
	pain_mult = 1
	rip_time = 10 SECONDS
	stealthy_embed = FALSE

/obj/item/shrapnel/bullet/shiptest_tracker
	abstract_type = /obj/item/shrapnel/bullet/shiptest_tracker
	var/tracking_timer

/obj/item/shrapnel/bullet/shiptest_tracker/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/gps, "*TRAC")
	tracking_timer = QDEL_IN_STOPPABLE(src, 5 MINUTES)

/obj/item/shrapnel/bullet/shiptest_tracker/Destroy()
	deltimer(tracking_timer)
	return ..()

/obj/item/shrapnel/bullet/shiptest_tracker/a65clip
	name = "6.5mm Tracker"

/obj/item/shrapnel/bullet/shiptest_tracker/a8_50r
	name = "8x50mm Tracker"
