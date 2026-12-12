/obj/machinery/shiptest_artillery
	name = "howitzer"
	desc = "A manual, crew-operated and towable howitzer, will rain down shells on any of your foes."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_artillery_64_64.dmi'
	icon_state = "howitzer_deployed"
	max_integrity = 400
	layer = ABOVE_MOB_LAYER
	pixel_x = -16
	max_spread = 2
	reload_time = 1 SECONDS
	cool_off_time = 10 SECONDS
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/howitzer_fire.ogg'
	reload_sound = 'modular_rimstation/shiptest_weapons/sound/tat36_reload.ogg'
	fall_sound = 'modular_rimstation/shiptest_weapons/sound/howitzer_whistle.ogg'

/obj/machinery/shiptest_artillery/mortar
	name = "mortar"
	desc = "A manual, crew-operated mortar system intended to rain down shells on anything it's aimed at. Less accurate than a proper artillery cannon, but still useful neverless. Needs to be set down first to fire."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_artillery_32_32.dmi'
	icon_state = "mortar_deployed"
	max_integrity = 250
	layer = ABOVE_MOB_LAYER
	pixel_x = 0
	max_spread = 5
	reload_time = 0.5 SECONDS
	cool_off_time = 1 SECONDS
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/mortar_fire.ogg'
	reload_sound = 'modular_rimstation/shiptest_weapons/sound/mortar_reload.ogg'
	fall_sound = 'modular_rimstation/shiptest_weapons/sound/howitzer_whistle.ogg'
	artillery_caliber = "80 mm"
	packed_type = /obj/item/shiptest_artillery_kit/mortar

/obj/machinery/shiptest_artillery/vls
	name = "\improper missile launch tube"
	desc = "A tube covered with a hatch, letting out guided missles upon being fired."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_artillery_64_32.dmi'
	icon_state = "vls_deployed"
	max_integrity = 1000
	layer = BELOW_OBJ_LAYER
	pixel_x = 0
	max_spread = 0
	reload_time = 2 SECONDS
	cool_off_time = 2 SECONDS
	fire_sound = 'modular_rimstation/shiptest_weapons/sound/rocket_launch.ogg'
	reload_sound = 'modular_rimstation/shiptest_weapons/sound/tat36_reload.ogg'
	fall_sound = 'modular_rimstation/shiptest_weapons/sound/rocket_whistle.ogg'
	artillery_caliber = "200 mm"
	packed_type = null
	can_be_unanchored = FALSE

/obj/item/shiptest_artillery_kit/howitzer
	name = "folded howitzer"
	artillery_type = /obj/machinery/shiptest_artillery
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_artillery_64_64.dmi'
	icon_state = "howitzer"

/obj/item/shiptest_artillery_kit/mortar
	name = "folded mortar"
	artillery_type = /obj/machinery/shiptest_artillery/mortar
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_artillery_32_32.dmi'
	icon_state = "mortar"

/obj/item/shiptest_artillery_kit/vls
	name = "vertical launch tube kit"
	artillery_type = /obj/machinery/shiptest_artillery/vls
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_artillery_64_32.dmi'
	icon_state = "vls_deployed"
