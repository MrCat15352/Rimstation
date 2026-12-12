/obj/machinery/porta_turret/shiptest/ruin
	name = "turret"
	desc = "A turret that shoots at its enemies."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 9
	shot_delay = 1.5 SECONDS
	max_integrity = 200
	integrity_failure = 0.5
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/plasma_cutter.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/plasma_cutter.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/beam/shiptest/disabler
	lethal_projectile = /obj/projectile/beam/laser/shiptest_support_beam_laser
	shiptest_faction_callout = "Shiptest ruin"
	faction = list("neutral", "turret")
	mode = 1
	shiptest_hostile_profile = TRUE
	req_access = list(ACCESS_SECURITY)

/obj/item/shiptest_turret_kit/ruin
	name = "ruin turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ruin

/obj/machinery/porta_turret/shiptest/ship
	name = "turret"
	desc = "A turret that shoots at its enemies."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 9
	shot_delay = 1.5 SECONDS
	max_integrity = 200
	integrity_failure = 0.5
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/plasma_cutter.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/plasma_cutter.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/beam/shiptest/disabler
	lethal_projectile = /obj/projectile/beam/laser/shiptest_support_beam_laser
	shiptest_faction_callout = "Shiptest ship"
	faction = list("neutral", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship
	name = "ship turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship

/obj/machinery/porta_turret/shiptest/ruin/burst
	name = "Suppressor Turret"
	desc = "A triple-volley burst energy turret often employed in low-budget planetary operations to deter local fauna, as well as any other latent threats. It is universally bemoaned by frontier mechanics due to its exceedingly fragile design, which has sparked a tradition of tallying repairs on the outer casing."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 9
	shot_delay = 40
	max_integrity = 200
	integrity_failure = 0.7
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/taser2.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/e-fire.ogg'
	shiptest_burst_size = 3
	shiptest_burst_delay = 8
	shiptest_spread = 30
	stun_projectile = /obj/projectile/beam/disabler/weak/shiptest_platform_beam_disabler_weak
	lethal_projectile = /obj/projectile/beam/laser/shiptest_platform_beam_laser_light
	shiptest_faction_callout = "Shiptest ruin"
	faction = list("neutral", "turret")
	mode = 1
	shiptest_hostile_profile = TRUE
	req_access = list(ACCESS_SECURITY)

/obj/item/shiptest_turret_kit/ruin_burst
	name = "Suppressor Turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ruin/burst

/obj/machinery/porta_turret/shiptest/ruin/cave_base
	name = "high-gain laser cannon"
	desc = "A completely novel design, one you're fairly certain you have never seen before. Seems to fire laser bolts in triplicate."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 16
	shot_delay = 50
	max_integrity = 100
	integrity_failure = 0
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/lasercannonfire.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/lasercannonfire.ogg'
	shiptest_burst_size = 3
	shiptest_burst_delay = 7
	shiptest_spread = 5
	stun_projectile = /obj/projectile/beam/laser/shiptest_platform_beam_laser_heavylaser
	lethal_projectile = /obj/projectile/beam/laser/shiptest_platform_beam_laser_heavylaser
	shiptest_faction_callout = "Shiptest ruin"
	faction = list("turret", "Forward_Ops_Post")
	mode = 1
	shiptest_hostile_profile = TRUE
	req_access = list(ACCESS_SECURITY)

/obj/item/shiptest_turret_kit/ruin_cave_base
	name = "high-gain laser cannon kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ruin/cave_base

/obj/machinery/porta_turret/shiptest/ruin/frontiersmen
	name = "Spitter Turret"
	desc = "A juryrigged mishmash of a 9mm SMG and targetting system. Stand clear!"
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 6
	shot_delay = 15
	max_integrity = 180
	integrity_failure = 0.6
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_lethal"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/spitter.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/spitter.ogg'
	shiptest_burst_size = 4
	shiptest_burst_delay = 3
	shiptest_spread = 30
	stun_projectile = /obj/projectile/bullet/shiptest/c9mm
	lethal_projectile = /obj/projectile/bullet/shiptest/c9mm
	shiptest_faction_callout = "Shiptest ruin"
	faction = list("Frontiersmen", "turret")
	mode = 1
	shiptest_hostile_profile = TRUE
	req_access = list(ACCESS_SECURITY)

/obj/item/shiptest_turret_kit/ruin_frontiersmen
	name = "Spitter Turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ruin/frontiersmen

/obj/machinery/porta_turret/shiptest/ruin/nanotrasen
	name = "Sharplite Defense Turret"
	desc = "A cheap and effective turret designed by Sharplite and purchased and installed on most Nanotrasen Vessels."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 10
	shot_delay = 10
	max_integrity = 160
	integrity_failure = 0.6
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_lethal"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/taser2.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/sharplite-fire.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/beam/shiptest/disabler/nanotrasen
	lethal_projectile = /obj/projectile/beam/shiptest/laser/nanotrasen
	shiptest_faction_callout = "Shiptest ruin"
	faction = list("playerNanotrasen", "turret")
	mode = 1
	shiptest_hostile_profile = TRUE
	req_access = list(ACCESS_SECURITY)

/obj/item/shiptest_turret_kit/ruin_nanotrasen
	name = "Sharplite Defense Turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ruin/nanotrasen

/obj/machinery/porta_turret/shiptest/ruin/ramzi
	name = "Resistance Turret"
	desc = "A midline turret manufactured by the Gorlex Marauders during the ICW. Most surviving examples have experienced less than stellar upkeep."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 9
	shot_delay = 16
	max_integrity = 180
	integrity_failure = 0.6
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/hydra.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/hydra.ogg'
	shiptest_burst_size = 2
	shiptest_burst_delay = 8
	shiptest_spread = 5
	stun_projectile = /obj/projectile/bullet/shiptest/a556_42/rubber
	lethal_projectile = /obj/projectile/bullet/shiptest/a556_42
	shiptest_faction_callout = "Shiptest ruin"
	faction = list("Ramzi Clique", "turret")
	mode = 1
	shiptest_hostile_profile = TRUE
	req_access = list(ACCESS_SECURITY)

/obj/item/shiptest_turret_kit/ruin_ramzi
	name = "Resistance Turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ruin/ramzi

/obj/machinery/porta_turret/shiptest/ruin/warra
	name = "Sharplite Defense Turret"
	desc = "A cheap and effective turret designed by Sharplite and purchased and installed on most Makosso-Warra Vessels."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 10
	shot_delay = 10
	max_integrity = 160
	integrity_failure = 0.6
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_lethal"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/taser2.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/sharplite-fire.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/beam/shiptest/disabler/sharplite
	lethal_projectile = /obj/projectile/beam/shiptest/laser/sharplite
	shiptest_faction_callout = "Shiptest ruin"
	faction = list("playerWarra", "turret")
	mode = 1
	shiptest_hostile_profile = TRUE
	req_access = list(ACCESS_SECURITY)

/obj/item/shiptest_turret_kit/ruin_warra
	name = "Sharplite Defense Turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ruin/warra

/obj/machinery/porta_turret/shiptest/ship/ballistic
	name = "turret"
	desc = "A ballistic machine gun auto-turret."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 9
	shot_delay = 1.5 SECONDS
	max_integrity = 200
	integrity_failure = 0.5
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/shot.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/shot.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/bullet/shiptest/c9mm/rubber/shiptest_platform_bullet_turret_rubber
	lethal_projectile = /obj/projectile/bullet/shiptest_platform_bullet_turret
	shiptest_faction_callout = "Shiptest ship"
	faction = list("neutral", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_ballistic
	name = "ballistic turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/ballistic

/obj/machinery/porta_turret/shiptest/ship/clip
	name = "Clover Mintaka"
	desc = "Clover Photonic's offering for the Confederated League's 476FS \"Defense System\" competition, the Mintaka (and its sister systems, the Alnitak and Ori) handily beat out the Lunatex \"Vigil\" line during the final round of testing, and earned a prestigous contract."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 8
	shot_delay = 10
	max_integrity = 200
	integrity_failure = 0.3
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_lethal"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/e-fire.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/e-fire.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/beam/shiptest/disabler
	lethal_projectile = /obj/projectile/beam/laser/shiptest_support_beam_laser_assault
	shiptest_faction_callout = "Shiptest ship"
	faction = list("playerMinuteman", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_clip
	name = "Clover Mintaka kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/clip

/obj/machinery/porta_turret/shiptest/ship/elysium
	name = "Scrapped SKM Turret"
	desc = "A scrappy turret designed by Separatist's Ahisa'i. It's pretty much just a SKM with some stolen turret machinery. Effective!"
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 9
	shot_delay = 15
	max_integrity = 150
	integrity_failure = 0.5
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/spitter.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/smg_heavy.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/bullet/shiptest/a762_40/rubber
	lethal_projectile = /obj/projectile/bullet/shiptest/a762_40
	shiptest_faction_callout = "Shiptest ship"
	faction = list("playerElysium", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_elysium
	name = "Scrapped SKM Turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/elysium

/obj/machinery/porta_turret/shiptest/ship/frontiersmen
	name = "Spitter Turret"
	desc = "A juryrigged mishmash of a 9mm SMG and targetting system. Stand clear!"
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 6
	shot_delay = 15
	max_integrity = 180
	integrity_failure = 0.6
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/spitter.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/spitter.ogg'
	shiptest_burst_size = 4
	shiptest_burst_delay = 3
	shiptest_spread = 30
	stun_projectile = /obj/projectile/bullet/shiptest/c9mm
	lethal_projectile = /obj/projectile/bullet/shiptest/c9mm
	shiptest_faction_callout = "Shiptest ship"
	faction = list("Pirates", "Turret")
	shiptest_hostile_profile = TRUE
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_frontiersmen
	name = "Spitter Turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/frontiersmen

/obj/machinery/porta_turret/shiptest/ship/hardliners
	name = "Verdict Turret"
	desc = "A turret traditionally found mounted on mercenary vessels in the frontier. Reported to be of good make by Turret Lover Monthly (December, 502FSC)"
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 9
	shot_delay = 25
	max_integrity = 200
	integrity_failure = 0.5
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/sidewinder.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/sidewinder.ogg'
	shiptest_burst_size = 4
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/bullet/shiptest/c57x39mm/rubber
	lethal_projectile = /obj/projectile/bullet/shiptest/c57x39mm
	shiptest_faction_callout = "Shiptest ship"
	faction = list("Hardliners", "playerSyndicate", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_hardliners
	name = "Verdict Turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/hardliners

/obj/machinery/porta_turret/shiptest/ship/inteq
	name = "Vanguard Turret"
	desc = "A turret designed by IRMG engineers for defending ships from hostile flora, fauna, and people (and Elzousa, which count as flora and people)."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 9
	shot_delay = 20
	max_integrity = 200
	integrity_failure = 0.4
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/skm.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/skm.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/bullet/shiptest/a762_40/rubber
	lethal_projectile = /obj/projectile/bullet/shiptest/a762_40
	shiptest_faction_callout = "Shiptest ship"
	faction = list("playerInteq", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_inteq
	name = "Vanguard Turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/inteq

/obj/machinery/porta_turret/shiptest/ship/nanotrasen
	name = "Sharplite Defense Turret"
	desc = "A cheap and effective turret designed by Sharplite and purchased and installed on most vessels of the Nanotrasen-alliance."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 10
	shot_delay = 10
	max_integrity = 160
	integrity_failure = 0.6
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_lethal"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/taser2.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/sharplite-fire.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/beam/shiptest/disabler/nanotrasen
	lethal_projectile = /obj/projectile/beam/shiptest/laser/nanotrasen
	shiptest_faction_callout = "Shiptest ship"
	faction = list("playerNanotrasen", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_nanotrasen
	name = "Sharplite Defense Turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/nanotrasen

/obj/machinery/porta_turret/shiptest/ship/ngr
	name = "Oasis Turret"
	desc = "A turret manufactured by the New Gorlex Republic for its ships and installations. Proudly manufactured within the nation!"
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 9
	shot_delay = 20
	max_integrity = 200
	integrity_failure = 0.5
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/sidewinder.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/sidewinder.ogg'
	shiptest_burst_size = 3
	shiptest_burst_delay = 3
	shiptest_spread = 5
	stun_projectile = /obj/projectile/bullet/shiptest/c57x39mm/rubber
	lethal_projectile = /obj/projectile/bullet/shiptest/c57x39mm
	shiptest_faction_callout = "Shiptest ship"
	faction = list("New Gorlex Republic", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_ngr
	name = "Oasis Turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/ngr

/obj/machinery/porta_turret/shiptest/ship/pgf
	name = "Etherbor Defensive Mount"
	desc = "A less portable Etherbor offering, the EDM is a self-directed linkage of energy weapons, designed to keep intruders away from Gezenan vessels."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 9
	shot_delay = 1.5 SECONDS
	max_integrity = 250
	integrity_failure = 0.4
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_lethal"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/kalixpistol.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/kalixsmg.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/beam/shiptest/hitscan/disabler
	lethal_projectile = /obj/projectile/beam/shiptest/hitscan/kalix/pgf/assault
	shiptest_faction_callout = "Shiptest ship"
	faction = list("playerGezena", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_pgf
	name = "Etherbor Defensive Mount kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/pgf

/obj/machinery/porta_turret/shiptest/ship/ramzi
	name = "Resistance Turret"
	desc = "A midline turret manufactured by the Gorlex Marauders during the ICW. Most surviving examples have experienced less than stellar upkeep."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 9
	shot_delay = 16
	max_integrity = 180
	integrity_failure = 0.6
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/hydra.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/hydra.ogg'
	shiptest_burst_size = 2
	shiptest_burst_delay = 8
	shiptest_spread = 5
	stun_projectile = /obj/projectile/bullet/shiptest/a556_42/rubber
	lethal_projectile = /obj/projectile/bullet/shiptest/a556_42
	shiptest_faction_callout = "Shiptest ship"
	faction = list("Ramzi Renegade", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_ramzi
	name = "Resistance Turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/ramzi

/obj/machinery/porta_turret/shiptest/ship/solcon
	name = "Type Fauchard Emplacement"
	desc = "A long range turret manufactured by the Solarbundswaffenkammer. It is rated for combat usage, and has a higher than average lethality index."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 14
	shot_delay = 40
	max_integrity = 200
	integrity_failure = 0.6
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/claris.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/claris.ogg'
	shiptest_burst_size = 4
	shiptest_burst_delay = 3
	shiptest_spread = 10
	stun_projectile = /obj/projectile/bullet/shiptest/powered/gauss/hc
	lethal_projectile = /obj/projectile/bullet/shiptest/powered/gauss
	shiptest_faction_callout = "Shiptest ship"
	faction = list("playerSolCon", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_solcon
	name = "Type Fauchard Emplacement kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/solcon

/obj/machinery/porta_turret/shiptest/ship/solfed
	name = "Solarian Gauss Turret"
	desc = "An effective gauss defence system used by Solfed's vessels. Uses ferromagnetic pellets."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 10
	shot_delay = 15
	max_integrity = 200
	integrity_failure = 0.5
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/shot.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/gar.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/bullet/shiptest/a556_42/rubber
	lethal_projectile = /obj/projectile/bullet/shiptest/powered/gauss
	shiptest_faction_callout = "Shiptest ship"
	faction = list("playerSolFed", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_solfed
	name = "Solarian Gauss Turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/solfed

/obj/machinery/porta_turret/shiptest/ship/warra
	name = "Sharplite Defense Turret"
	desc = "A cheap and effective turret designed by Sharplite and purchased and installed on most Makosso-Warra Vessels."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 10
	shot_delay = 10
	max_integrity = 160
	integrity_failure = 0.6
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_lethal"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/taser2.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/sharplite-fire.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/beam/shiptest/disabler/sharplite
	lethal_projectile = /obj/projectile/beam/shiptest/laser/sharplite
	shiptest_faction_callout = "Shiptest ship"
	faction = list("playerWarra", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_warra
	name = "Sharplite Defense Turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/warra

/obj/machinery/porta_turret/shiptest/ship/weak
	name = "Old Laser Turret"
	desc = "A turret built with substandard parts and run down further with age. Still capable of delivering lethal lasers to the odd space carp, but not much else."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 9
	shot_delay = 1.5 SECONDS
	max_integrity = 120
	integrity_failure = 0.5
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/plasma_cutter.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/plasma_cutter.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/beam/disabler/weak/shiptest_platform_beam_disabler_weak
	lethal_projectile = /obj/projectile/beam/laser/shiptest_platform_beam_weak_penetrator
	shiptest_faction_callout = "Shiptest ship"
	faction = list("neutral", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_weak
	name = "Old Laser Turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/weak

/obj/machinery/porta_turret/shiptest/syndicate/assault_pod_4_36x30mm
	name = "machine gun turret (4.6x30mm)"
	desc = "Syndicate exterior defense turret chambered for 4.6x30mm rounds. Designed to be fitted to assault pods, it uses low calliber bullets to save space."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 7
	shot_delay = 1.5 SECONDS
	max_integrity = 100
	integrity_failure = 0.5
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_stun"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/smg_heavy.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/smg_heavy.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/bullet/shiptest_platform_bullet_weakbullet3
	lethal_projectile = /obj/projectile/bullet/shiptest_platform_bullet_weakbullet3
	shiptest_faction_callout = "Shiptest syndicate"
	faction = list("neutral", "turret")
	req_access = list(ACCESS_SECURITY)

/obj/item/shiptest_turret_kit/syndicate_assault_pod_4_36x30mm
	name = "machine gun turret (4.6x30mm) kit"
	turret_type = /obj/machinery/porta_turret/shiptest/syndicate/assault_pod_4_36x30mm

/obj/machinery/porta_turret/shiptest/syndicate/exterior_7_62mm
	name = "machine gun turret (7.62)"
	desc = "Syndicate exterior defense turret chambered for 7.62 rounds. Designed to down intruders with heavy calliber bullets."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 7
	shot_delay = 1.5 SECONDS
	max_integrity = 200
	integrity_failure = 0.5
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_stun"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/skm.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/skm.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/bullet/shiptest_platform_bullet
	lethal_projectile = /obj/projectile/bullet/shiptest_platform_bullet
	shiptest_faction_callout = "Shiptest syndicate"
	faction = list("neutral", "turret")
	req_access = list(ACCESS_SECURITY)

/obj/item/shiptest_turret_kit/syndicate_exterior_7_62mm
	name = "machine gun turret (7.62) kit"
	turret_type = /obj/machinery/porta_turret/shiptest/syndicate/exterior_7_62mm

/obj/machinery/porta_turret/shiptest/syndicate/grenade_40mm
	name = "mounted grenade launcher (40mm)"
	desc = "Syndicate 40mm grenade launcher defense turret. If you've had this much time to look at it, you're probably already dead."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 7
	shot_delay = 1.5 SECONDS
	max_integrity = 200
	integrity_failure = 0.5
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie_grenade"
	icon_state = "syndie_grenade"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/rocket_launch.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/rocket_launch.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/bullet/a40mm
	lethal_projectile = /obj/projectile/bullet/a40mm
	shiptest_faction_callout = "Shiptest syndicate"
	faction = list("neutral", "turret")
	req_access = list(ACCESS_SECURITY)

/obj/item/shiptest_turret_kit/syndicate_grenade_40mm
	name = "mounted grenade launcher (40mm) kit"
	turret_type = /obj/machinery/porta_turret/shiptest/syndicate/grenade_40mm

/obj/machinery/porta_turret/shiptest/syndicate/interior_45
	name = "machine gun turret (.45)"
	desc = "Syndicate interior defense turret chambered for .45 rounds. Designed to down intruders without damaging the hull."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 7
	shot_delay = 1.5 SECONDS
	max_integrity = 200
	integrity_failure = 0.5
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_stun"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/cattleman.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/cattleman.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/bullet/shiptest_platform_bullet_midbullet
	lethal_projectile = /obj/projectile/bullet/shiptest_platform_bullet_midbullet
	shiptest_faction_callout = "Shiptest syndicate"
	faction = list("neutral", "turret")
	req_access = list(ACCESS_SECURITY)

/obj/item/shiptest_turret_kit/syndicate_interior_45
	name = "machine gun turret (.45) kit"
	turret_type = /obj/machinery/porta_turret/shiptest/syndicate/interior_45

/obj/machinery/porta_turret/shiptest/syndicate/no_access
	name = "turret"
	desc = "A ballistic machine gun/grenade auto-turret."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 9
	shot_delay = 1.5 SECONDS
	max_integrity = 200
	integrity_failure = 0.5
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_stun"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/plasma_cutter.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/plasma_cutter.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/beam/shiptest/disabler
	lethal_projectile = /obj/projectile/beam/laser/shiptest_support_beam_laser
	shiptest_faction_callout = "Shiptest syndicate"
	faction = list("Hivemind Host")
	mode = 1
	use_power = NO_POWER_USE
	req_access = list(ACCESS_CENT_GENERAL)

/obj/item/shiptest_turret_kit/syndicate_no_access
	name = "no access turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/syndicate/no_access

/obj/machinery/porta_turret/shiptest/ruin/frontiersmen/heavy
	name = "Mulcher Turret"
	desc = "An abombination made out of the components of a Shredder and an automatic targetting system. Careful now."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 8
	shot_delay = 20
	max_integrity = 180
	integrity_failure = 0.6
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_lethal"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/shredder.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/shredder.ogg'
	shiptest_burst_size = 6
	shiptest_burst_delay = 2
	shiptest_spread = 30
	stun_projectile = /obj/projectile/bullet/shiptest/game/shotgun/beanbag
	lethal_projectile = /obj/projectile/bullet/shiptest/game/shotgun
	shiptest_faction_callout = "Shiptest ruin"
	faction = list("Frontiersmen", "turret")
	mode = 1
	shiptest_hostile_profile = TRUE
	req_access = list(ACCESS_SECURITY)

/obj/item/shiptest_turret_kit/ruin_frontiersmen_heavy
	name = "Mulcher Turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ruin/frontiersmen/heavy

/obj/machinery/porta_turret/shiptest/ruin/frontiersmen/light
	name = "Pounder Turret"
	desc = "A low caliber SMG with an atrociously high cycle rate, frankensteined together with a targetting assembly."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 6
	shot_delay = 15
	max_integrity = 180
	integrity_failure = 0.6
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_lethal"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/pounder.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/pounder.ogg'
	shiptest_burst_size = 10
	shiptest_burst_delay = 1
	shiptest_spread = 45
	stun_projectile = /obj/projectile/bullet/shiptest/c22lr
	lethal_projectile = /obj/projectile/bullet/shiptest/c22lr
	shiptest_faction_callout = "Shiptest ruin"
	faction = list("Frontiersmen", "turret")
	mode = 1
	shiptest_hostile_profile = TRUE
	req_access = list(ACCESS_SECURITY)

/obj/item/shiptest_turret_kit/ruin_frontiersmen_light
	name = "Pounder Turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ruin/frontiersmen/light

/obj/machinery/porta_turret/shiptest/ruin/nanotrasen/heavy
	name = "Sharplite Defense Cannon"
	desc = "A heavy laser mounting designed by Sharplite for usage on Nanotrasen vessels."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 10
	shot_delay = 10
	max_integrity = 250
	integrity_failure = 0.6
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_lethal"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/taser2.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/lasercannonfire.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/beam/shiptest/disabler/nanotrasen
	lethal_projectile = /obj/projectile/beam/laser/shiptest_platform_beam_laser_nanotrasen_heavylaser
	shiptest_faction_callout = "Shiptest ruin"
	faction = list("playerNanotrasen", "turret")
	mode = 1
	shiptest_hostile_profile = TRUE
	req_access = list(ACCESS_SECURITY)

/obj/item/shiptest_turret_kit/ruin_nanotrasen_heavy
	name = "Sharplite Defense Cannon kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ruin/nanotrasen/heavy

/obj/machinery/porta_turret/shiptest/ruin/nanotrasen/light
	name = "Sharplite LDS"
	desc = "A cheap and effective 'defensive system' designed by Sharplite for installation on Nanotrasen vessels."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 10
	shot_delay = 10
	max_integrity = 160
	integrity_failure = 0.6
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_lethal"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/taser2.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/sharplite-fire.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/beam/shiptest/disabler/nanotrasen
	lethal_projectile = /obj/projectile/beam/shiptest/laser/nanotrasen/weak
	shiptest_faction_callout = "Shiptest ruin"
	faction = list("playerNanotrasen", "turret")
	mode = 1
	shiptest_hostile_profile = TRUE
	req_access = list(ACCESS_SECURITY)

/obj/item/shiptest_turret_kit/ruin_nanotrasen_light
	name = "Sharplite LDS kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ruin/nanotrasen/light

/obj/machinery/porta_turret/shiptest/ruin/ramzi/heavy
	name = "Revolt Turret"
	desc = "A durable turret manufactured by the Gorlex Marauders during the ICW. Some reported examples used anti-vehicle munitions. Most surviving examples are poorly maintained."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 12
	shot_delay = 20
	max_integrity = 300
	integrity_failure = 0.6
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/cmf90.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/cmf90.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 8
	shiptest_spread = 5
	stun_projectile = /obj/projectile/bullet/shiptest_platform_bullet_a65clip_rubber
	lethal_projectile = /obj/projectile/bullet/shiptest/a65clip
	shiptest_faction_callout = "Shiptest ruin"
	faction = list("Ramzi Clique", "turret")
	mode = 1
	shiptest_hostile_profile = TRUE
	req_access = list(ACCESS_SECURITY)

/obj/item/shiptest_turret_kit/ruin_ramzi_heavy
	name = "Revolt Turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ruin/ramzi/heavy

/obj/machinery/porta_turret/shiptest/ruin/ramzi/light
	name = "Strike Turret"
	desc = "A light turret manufactured by the Gorlex Marauders during the ICW. Most surviving examples are poorly maintained."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 8
	shot_delay = 16
	max_integrity = 140
	integrity_failure = 0.6
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/cobra.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/cobra.ogg'
	shiptest_burst_size = 2
	shiptest_burst_delay = 6
	shiptest_spread = 5
	stun_projectile = /obj/projectile/bullet/shiptest/c45/rubber
	lethal_projectile = /obj/projectile/bullet/shiptest/c45
	shiptest_faction_callout = "Shiptest ruin"
	faction = list("Ramzi Clique", "turret")
	mode = 1
	shiptest_hostile_profile = TRUE
	req_access = list(ACCESS_SECURITY)

/obj/item/shiptest_turret_kit/ruin_ramzi_light
	name = "Strike Turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ruin/ramzi/light

/obj/machinery/porta_turret/shiptest/ruin/ramzi/super_heavy
	name = "Rebellion Turret"
	desc = "A durable anti-vehicle turret system manufactured by the Gorlex Marauders during the ICW. Most users are unable to get more parts for the turret, leading to a slow reduction in the amount of redundant, working parts."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 14
	shot_delay = 30
	max_integrity = 350
	integrity_failure = 0.7
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/completion_745711278b_shot.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/completion_745711278b_shot.ogg'
	shiptest_burst_size = 2
	shiptest_burst_delay = 8
	shiptest_spread = 5
	stun_projectile = /obj/projectile/bullet/shiptest/game/p50/soporific
	lethal_projectile = /obj/projectile/bullet/shiptest/game/p50
	shiptest_faction_callout = "Shiptest ruin"
	faction = list("Ramzi Clique", "turret")
	mode = 1
	shiptest_hostile_profile = TRUE
	req_access = list(ACCESS_SECURITY)

/obj/item/shiptest_turret_kit/ruin_ramzi_super_heavy
	name = "Rebellion Turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ruin/ramzi/super_heavy

/obj/machinery/porta_turret/shiptest/ruin/warra/heavy
	name = "Sharplite Defense Cannon"
	desc = "A heavy laser mounting designed by Sharplite for usage on Makosso-Warra vessels."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 10
	shot_delay = 10
	max_integrity = 250
	integrity_failure = 0.6
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_lethal"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/taser2.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/lasercannonfire.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/beam/shiptest/disabler/sharplite
	lethal_projectile = /obj/projectile/beam/laser/heavy/shiptest_platform_beam_laser_heavylaser_sharplite
	shiptest_faction_callout = "Shiptest ruin"
	faction = list("playerWarra", "turret")
	mode = 1
	shiptest_hostile_profile = TRUE
	req_access = list(ACCESS_SECURITY)

/obj/item/shiptest_turret_kit/ruin_warra_heavy
	name = "Sharplite Defense Cannon kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ruin/warra/heavy

/obj/machinery/porta_turret/shiptest/ruin/warra/light
	name = "Sharplite LDS"
	desc = "A cheap and effective 'defensive system' designed by Sharplite for installation on Makosso-Warra vessels."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 10
	shot_delay = 10
	max_integrity = 160
	integrity_failure = 0.6
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_lethal"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/taser2.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/sharplite-fire.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/beam/disabler/weak/shiptest_platform_beam_disabler_weak_sharplite
	lethal_projectile = /obj/projectile/beam/laser/shiptest_platform_beam_laser_light_sharplite
	shiptest_faction_callout = "Shiptest ruin"
	faction = list("playerWarra", "turret")
	mode = 1
	shiptest_hostile_profile = TRUE
	req_access = list(ACCESS_SECURITY)

/obj/item/shiptest_turret_kit/ruin_warra_light
	name = "Sharplite LDS kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ruin/warra/light

/obj/machinery/porta_turret/shiptest/ship/clip/heavy
	name = "Clover Ori"
	desc = "Clover Photonic's heaviest entry in the Confederated League's 476FS \"Defense System\" competition, the Ori's results demolished the handily beat out the Lunatex \"Vigil Sword\" during testing, earning better marks on durability, effectiveness, and reaction rate."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 10
	shot_delay = 20
	max_integrity = 300
	integrity_failure = 0.3
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_lethal"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/e-fire.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/e40_las.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/beam/shiptest/disabler
	lethal_projectile = /obj/projectile/beam/laser/heavy/shiptest_platform_beam_laser_heavylaser_assault
	shiptest_faction_callout = "Shiptest ship"
	faction = list("playerMinuteman", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_clip_heavy
	name = "Clover Ori kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/clip/heavy

/obj/machinery/porta_turret/shiptest/ship/clip/light
	name = "Clover Alnitak"
	desc = "Clover Photonic's light turret system, unveiled as part of Clover's defense line-up in the early 470s. While lacking the punch of its sister systems, it still presents a hassle to circumvent."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 6
	shot_delay = 10
	max_integrity = 200
	integrity_failure = 0.4
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_lethal"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/e-fire.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/e-fire.ogg'
	shiptest_burst_size = 2
	shiptest_burst_delay = 4
	shiptest_spread = 5
	stun_projectile = /obj/projectile/beam/shiptest/disabler
	lethal_projectile = /obj/projectile/beam/laser/shiptest_platform_beam_laser_light
	shiptest_faction_callout = "Shiptest ship"
	faction = list("playerMinuteman", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_clip_light
	name = "Clover Alnitak kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/clip/light

/obj/machinery/porta_turret/shiptest/ship/elysium/heavy
	name = "Scrapped .308 Heavy Turret"
	desc = "A bit more advanced turret designed by Separatist's Ahisa'i. It has some high quality sensors and uses a more powerful caliber."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 15
	shot_delay = 20
	max_integrity = 150
	integrity_failure = 0.5
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/cmf90.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/completion_745711278b_shot.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/bullet/shiptest/a308/rubber
	lethal_projectile = /obj/projectile/bullet/shiptest/a308
	shiptest_faction_callout = "Shiptest ship"
	faction = list("playerElysium", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_elysium_heavy
	name = "Scrapped .308 Heavy Turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/elysium/heavy

/obj/machinery/porta_turret/shiptest/ship/elysium/light
	name = "Scrapped 10x22mm Light Turret"
	desc = "A light Separatist's Ahisai'i turret. Shoots 10x22mm projectiles at a close range."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 5
	shot_delay = 5
	max_integrity = 100
	integrity_failure = 0.5
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/vector_fire.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/sidewinder.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/bullet/shiptest/c10mm/rubber
	lethal_projectile = /obj/projectile/bullet/shiptest/c10mm
	shiptest_faction_callout = "Shiptest ship"
	faction = list("playerElysium", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_elysium_light
	name = "Scrapped 10x22mm Light Turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/elysium/light

/obj/machinery/porta_turret/shiptest/ship/frontiersmen/heavy
	name = "Mulcher Turret"
	desc = "An abombination made out of the components of a Shredder and an automatic targetting system. Careful now."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 8
	shot_delay = 20
	max_integrity = 180
	integrity_failure = 0.6
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/shredder.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/shredder.ogg'
	shiptest_burst_size = 6
	shiptest_burst_delay = 2
	shiptest_spread = 30
	stun_projectile = /obj/projectile/bullet/shiptest/game/shotgun/beanbag
	lethal_projectile = /obj/projectile/bullet/shiptest/game/shotgun
	shiptest_faction_callout = "Shiptest ship"
	faction = list("Pirates", "Turret")
	shiptest_hostile_profile = TRUE
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_frontiersmen_heavy
	name = "Mulcher Turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/frontiersmen/heavy

/obj/machinery/porta_turret/shiptest/ship/frontiersmen/light
	name = "Pounder Turret"
	desc = "A low caliber SMG with an atrociously high cycle rate, frankensteined together with a targetting assembly."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 6
	shot_delay = 15
	max_integrity = 180
	integrity_failure = 0.6
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/pounder.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/pounder.ogg'
	shiptest_burst_size = 10
	shiptest_burst_delay = 1
	shiptest_spread = 45
	stun_projectile = /obj/projectile/bullet/shiptest/c22lr
	lethal_projectile = /obj/projectile/bullet/shiptest/c22lr
	shiptest_faction_callout = "Shiptest ship"
	faction = list("Pirates", "Turret")
	shiptest_hostile_profile = TRUE
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_frontiersmen_light
	name = "Pounder Turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/frontiersmen/light

/obj/machinery/porta_turret/shiptest/ship/hardliners/heavy
	name = "Acquittal Turret"
	desc = "A heavy turret often found mounted as an after-market modification on mercenary vessels."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 14
	shot_delay = 30
	max_integrity = 200
	integrity_failure = 0.5
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/f4.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/f4.ogg'
	shiptest_burst_size = 2
	shiptest_burst_delay = 3
	shiptest_spread = 5
	stun_projectile = /obj/projectile/bullet/shiptest/a308/rubber
	lethal_projectile = /obj/projectile/bullet/shiptest/a308
	shiptest_faction_callout = "Shiptest ship"
	faction = list("Hardliners", "playerSyndicate", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_hardliners_heavy
	name = "Acquittal Turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/hardliners/heavy

/obj/machinery/porta_turret/shiptest/ship/hardliners/light
	name = "Discharge Turret"
	desc = "A light turret typically found mounted on mercenary and independent vessels as a cheap, aftermarket modification."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 7
	shot_delay = 12
	max_integrity = 200
	integrity_failure = 0.5
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/cobra.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/cobra.ogg'
	shiptest_burst_size = 2
	shiptest_burst_delay = 4
	shiptest_spread = 5
	stun_projectile = /obj/projectile/bullet/shiptest/c45/rubber
	lethal_projectile = /obj/projectile/bullet/shiptest/c45
	shiptest_faction_callout = "Shiptest ship"
	faction = list("Hardliners", "playerSyndicate", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_hardliners_light
	name = "Discharge Turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/hardliners/light

/obj/machinery/porta_turret/shiptest/ship/inteq/heavy
	name = "Vanguard Overwatch Turret"
	desc = "A turret designed by IRMG engineers to provide long range defensive fire on their installations. Has a habit of leaving big holes."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 12
	shot_delay = 20
	max_integrity = 200
	integrity_failure = 0.4
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/f4.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/f4.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/bullet/shiptest/a308/rubber
	lethal_projectile = /obj/projectile/bullet/shiptest/a308
	shiptest_faction_callout = "Shiptest ship"
	faction = list("playerInteq", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_inteq_heavy
	name = "Vanguard Overwatch Turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/inteq/heavy

/obj/machinery/porta_turret/shiptest/ship/inteq/light
	name = "Close-In Vanguard Turret"
	desc = "A light turret designed by IRMG engineers for the the task of defending from close-in encounters. Low power, high speed."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 5
	shot_delay = 20
	max_integrity = 200
	integrity_failure = 0.4
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/vector_fire.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/vector_fire.ogg'
	shiptest_burst_size = 4
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/bullet/shiptest/c10mm/rubber
	lethal_projectile = /obj/projectile/bullet/shiptest/c10mm
	shiptest_faction_callout = "Shiptest ship"
	faction = list("playerInteq", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_inteq_light
	name = "Close-In Vanguard Turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/inteq/light

/obj/machinery/porta_turret/shiptest/ship/inteq/point_defence
	name = "IRMG Point Defence Turret"
	desc = "A light turret modified by IRMG engineers. Originally meant to defend ships against missile barrages, it now serves as a formidable anti-fauna powerhouse, equipped with powerful long-range sensors."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 12
	shot_delay = 0.5
	max_integrity = 200
	integrity_failure = 0.4
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/uzi.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/uzi.ogg'
	shiptest_burst_size = 4
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/bullet/shiptest/game/shotgun/rubbershot
	lethal_projectile = /obj/projectile/bullet/shiptest/game/shotgun/bof
	shiptest_faction_callout = "Shiptest ship"
	faction = list("playerInteq", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_inteq_point_defence
	name = "IRMG Point Defence Turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/inteq/point_defence

/obj/machinery/porta_turret/shiptest/ship/nanotrasen/heavy
	name = "Sharplite Defense Cannon"
	desc = "A heavy laser mounting designed by Sharplite for usage on Nanotrasen vessels."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 10
	shot_delay = 10
	max_integrity = 250
	integrity_failure = 0.6
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_lethal"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/taser2.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/lasercannonfire.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/beam/shiptest/disabler/nanotrasen
	lethal_projectile = /obj/projectile/beam/laser/shiptest_platform_beam_laser_nanotrasen_heavylaser
	shiptest_faction_callout = "Shiptest ship"
	faction = list("playerNanotrasen", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_nanotrasen_heavy
	name = "Sharplite Defense Cannon kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/nanotrasen/heavy

/obj/machinery/porta_turret/shiptest/ship/nanotrasen/light
	name = "Sharplite LDS"
	desc = "A cheap and effective 'defensive system' designed by Sharplite for installation on Nanotrasen vessels."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 10
	shot_delay = 10
	max_integrity = 160
	integrity_failure = 0.6
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_lethal"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/taser2.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/sharplite-fire.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/beam/shiptest/disabler/nanotrasen/weak
	lethal_projectile = /obj/projectile/beam/shiptest/laser/nanotrasen/weak
	shiptest_faction_callout = "Shiptest ship"
	faction = list("playerNanotrasen", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_nanotrasen_light
	name = "Sharplite LDS kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/nanotrasen/light

/obj/machinery/porta_turret/shiptest/ship/nanotrasen/pulse
	name = "Sharplite Pulse Cannon"
	desc = "A pulse cannon mounting designed by Sharplite. Not sold to any purchasers and exclusively used on Nanotrasen Vessels."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 10
	shot_delay = 10
	max_integrity = 250
	integrity_failure = 0.6
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_lethal"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/taser2.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/heavy_laser.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/beam/shiptest/disabler/nanotrasen
	lethal_projectile = /obj/projectile/beam/pulse/shiptest_support_beam_pulse
	shiptest_faction_callout = "Shiptest ship"
	faction = list("playerNanotrasen", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_nanotrasen_pulse
	name = "Sharplite Pulse Cannon kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/nanotrasen/pulse

/obj/machinery/porta_turret/shiptest/ship/ngr/heavy
	name = "Cliff Turret"
	desc = "A heavy turret manufactured by the New Gorlex Republic for its ships and installations. Has a reputation of being extremely dangerous."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 14
	shot_delay = 30
	max_integrity = 200
	integrity_failure = 0.5
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/cmf90.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/cmf90.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 3
	shiptest_spread = 5
	stun_projectile = /obj/projectile/bullet/shiptest_platform_bullet_a65clip_rubber
	lethal_projectile = /obj/projectile/bullet/shiptest/a65clip
	shiptest_faction_callout = "Shiptest ship"
	faction = list("New Gorlex Republic", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_ngr_heavy
	name = "Cliff Turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/ngr/heavy

/obj/machinery/porta_turret/shiptest/ship/ngr/light
	name = "Sonoran Turret"
	desc = "A light turret manufactured by the New Gorlex Republic for its ships and installations. Proudly manufactured within the Nation, using locally produced munitions!"
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 7
	shot_delay = 12
	max_integrity = 200
	integrity_failure = 0.5
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/cobra.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/cobra.ogg'
	shiptest_burst_size = 2
	shiptest_burst_delay = 4
	shiptest_spread = 5
	stun_projectile = /obj/projectile/bullet/shiptest/c45/rubber
	lethal_projectile = /obj/projectile/bullet/shiptest/c45
	shiptest_faction_callout = "Shiptest ship"
	faction = list("New Gorlex Republic", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_ngr_light
	name = "Sonoran Turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/ngr/light

/obj/machinery/porta_turret/shiptest/ship/pgf/heavy
	name = "Etherbor Point-Defense System"
	desc = "A high-powered defensive turret manufactured by Etherbor. The EPDS contains heavy energy weapons linked in tandem."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 12
	shot_delay = 1.5 SECONDS
	max_integrity = 250
	integrity_failure = 0.4
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_lethal"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/kalixpistol.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/heavy_laser.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/beam/shiptest/hitscan/disabler/heavy
	lethal_projectile = /obj/projectile/beam/shiptest/hitscan/kalix/pgf/sniper
	shiptest_faction_callout = "Shiptest ship"
	faction = list("playerGezena", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_pgf_heavy
	name = "Etherbor Point-Defense System kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/pgf/heavy

/obj/machinery/porta_turret/shiptest/ship/pgf/light
	name = "Etherbor Deterrent System"
	desc = "A light turret manufactured by Etherbor. It offers a lightweight assembly of energy weapons to accost nearby foes."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 9
	shot_delay = 1.5 SECONDS
	max_integrity = 250
	integrity_failure = 0.4
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_lethal"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/kalixpistol.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/kalixsmg.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/beam/shiptest/hitscan/disabler
	lethal_projectile = /obj/projectile/beam/shiptest/hitscan/kalix/pgf
	shiptest_faction_callout = "Shiptest ship"
	faction = list("playerGezena", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_pgf_light
	name = "Etherbor Deterrent System kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/pgf/light

/obj/machinery/porta_turret/shiptest/ship/ramzi/heavy
	name = "Revolt Turret"
	desc = "A durable turret manufactured by the Gorlex Marauders during the ICW. Some reported examples used anti-vehicle munitions. Most surviving examples are poorly maintained."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 12
	shot_delay = 20
	max_integrity = 300
	integrity_failure = 0.6
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/cmf90.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/cmf90.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 8
	shiptest_spread = 5
	stun_projectile = /obj/projectile/bullet/shiptest_platform_bullet_a65clip_rubber
	lethal_projectile = /obj/projectile/bullet/shiptest/a65clip
	shiptest_faction_callout = "Shiptest ship"
	faction = list("Ramzi Renegade", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_ramzi_heavy
	name = "Revolt Turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/ramzi/heavy

/obj/machinery/porta_turret/shiptest/ship/ramzi/light
	name = "Strike Turret"
	desc = "A light turret manufactured by the Gorlex Marauders during the ICW. Most surviving examples are poorly maintained."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 8
	shot_delay = 16
	max_integrity = 140
	integrity_failure = 0.6
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/cobra.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/cobra.ogg'
	shiptest_burst_size = 2
	shiptest_burst_delay = 6
	shiptest_spread = 5
	stun_projectile = /obj/projectile/bullet/shiptest/c45/rubber
	lethal_projectile = /obj/projectile/bullet/shiptest/c45
	shiptest_faction_callout = "Shiptest ship"
	faction = list("Ramzi Renegade", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_ramzi_light
	name = "Strike Turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/ramzi/light

/obj/machinery/porta_turret/shiptest/ship/ramzi/super_heavy
	name = "Rebellion Turret"
	desc = "A durable anti-vehicle turret system manufactured by the Gorlex Marauders during the ICW. Most users are unable to get more parts for the turret, leading to a slow reduction in the amount of redundant, working parts."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 14
	shot_delay = 30
	max_integrity = 350
	integrity_failure = 0.7
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/completion_745711278b_shot.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/completion_745711278b_shot.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 8
	shiptest_spread = 5
	stun_projectile = /obj/projectile/bullet/shiptest/game/p50/soporific
	lethal_projectile = /obj/projectile/bullet/shiptest/game/p50
	shiptest_faction_callout = "Shiptest ship"
	faction = list("Ramzi Renegade", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_ramzi_super_heavy
	name = "Rebellion Turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/ramzi/super_heavy

/obj/machinery/porta_turret/shiptest/ship/solcon/lance
	name = "Type Glaive Emplacement"
	desc = "A heavy turret emplacement manufactured by the Solarbundswaffenkammer. Long cycle time between volleys is the only weakness attributed to the turret, as it is effective against targets up to exo-armor."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 16
	shot_delay = 60
	max_integrity = 300
	integrity_failure = 0.5
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/gar.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/gar.ogg'
	shiptest_burst_size = 3
	shiptest_burst_delay = 4
	shiptest_spread = 10
	stun_projectile = /obj/projectile/bullet/shiptest/powered/gauss/lance/hc
	lethal_projectile = /obj/projectile/bullet/shiptest/powered/gauss/lance
	shiptest_faction_callout = "Shiptest ship"
	faction = list("playerSolCon", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_solcon_lance
	name = "Type Glaive Emplacement kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/solcon/lance

/obj/machinery/porta_turret/shiptest/ship/solcon/slug
	name = "Type Guisarme Emplacement"
	desc = "A short range turret emplacement manufactured by the Solarbundswaffenkammer. The slug rounds used have given it a reputation for incredible effect against unarmored targets, and performance issues at range."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 8
	shot_delay = 25
	max_integrity = 300
	integrity_failure = 0.6
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/claris.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/claris.ogg'
	shiptest_burst_size = 2
	shiptest_burst_delay = 5
	shiptest_spread = 10
	stun_projectile = /obj/projectile/bullet/shiptest/powered/gauss/slug/hc
	lethal_projectile = /obj/projectile/bullet/shiptest/powered/gauss/slug
	shiptest_faction_callout = "Shiptest ship"
	faction = list("playerSolCon", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_solcon_slug
	name = "Type Guisarme Emplacement kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/solcon/slug

/obj/machinery/porta_turret/shiptest/ship/solfed/heavy
	name = "Solarian Heavy Gauss Turret"
	desc = "A powerful heavy gauss defence system used by Solfed's vessels. Uses ferromagnetic lances."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 20
	shot_delay = 20
	max_integrity = 300
	integrity_failure = 0.5
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/magrifle.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/claris.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/bullet/shiptest_platform_bullet_a65clip_rubber
	lethal_projectile = /obj/projectile/bullet/shiptest/powered/gauss/lance
	shiptest_faction_callout = "Shiptest ship"
	faction = list("playerSolFed", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_solfed_heavy
	name = "Solarian Heavy Gauss Turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/solfed/heavy

/obj/machinery/porta_turret/shiptest/ship/solfed/light
	name = "Solarian Light Gauss Turret"
	desc = "A close-range light gauss 'defence system' used by Solfed's vessels. Uses ferromagnetic slugs."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 8
	shot_delay = 10
	max_integrity = 200
	integrity_failure = 0.5
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/vector_fire.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/modelh.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/bullet/shiptest/c9mm/rubber
	lethal_projectile = /obj/projectile/bullet/shiptest/powered/gauss/slug
	shiptest_faction_callout = "Shiptest ship"
	faction = list("playerSolFed", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_solfed_light
	name = "Solarian Light Gauss Turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/solfed/light

/obj/machinery/porta_turret/shiptest/ship/syndicate/ballistic
	name = "Gorlex Ballistic Defence"
	desc = "A ballistic turret designed by the Gorlex Maurauders. A standart defence system."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 9
	shot_delay = 1.5 SECONDS
	max_integrity = 200
	integrity_failure = 0.5
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/sidewinder.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/sidewinder.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/bullet/shiptest/c57x39mm/rubber
	lethal_projectile = /obj/projectile/bullet/shiptest/c57x39mm
	shiptest_faction_callout = "Shiptest ship"
	faction = list("playerSyndicate", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_syndicate_ballistic
	name = "Gorlex Ballistic Defence kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/syndicate/ballistic

/obj/machinery/porta_turret/shiptest/ship/syndicate/weak
	name = "turret"
	desc = "A low powered turret designed by the Gorlex Maurauders. Effectively weaponizes mining equipment."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 9
	shot_delay = 1.5 SECONDS
	max_integrity = 200
	integrity_failure = 0.5
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/plasma_cutter.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/plasma_cutter.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/beam/shiptest/disabler
	lethal_projectile = /obj/projectile/beam/laser/shiptest_support_beam_laser
	shiptest_faction_callout = "Shiptest ship"
	faction = list("neutral", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_syndicate_weak
	name = "syndicate weak turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/syndicate/weak

/obj/machinery/porta_turret/shiptest/ship/warra/heavy
	name = "Sharplite Defense Cannon"
	desc = "A heavy laser mounting designed by Sharplite for usage on Makosso-Warra vessels."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 10
	shot_delay = 10
	max_integrity = 250
	integrity_failure = 0.6
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_lethal"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/taser2.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/lasercannonfire.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/beam/shiptest/disabler/sharplite
	lethal_projectile = /obj/projectile/beam/laser/heavy/shiptest_platform_beam_laser_heavylaser_sharplite
	shiptest_faction_callout = "Shiptest ship"
	faction = list("playerWarra", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_warra_heavy
	name = "Sharplite Defense Cannon kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/warra/heavy

/obj/machinery/porta_turret/shiptest/ship/warra/light
	name = "Sharplite LDS"
	desc = "A cheap and effective 'defensive system' designed by Sharplite for installation on Makosso-Warra vessels."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 10
	shot_delay = 10
	max_integrity = 160
	integrity_failure = 0.6
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_lethal"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/taser2.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/sharplite-fire.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/beam/disabler/weak/shiptest_platform_beam_disabler_weak_sharplite
	lethal_projectile = /obj/projectile/beam/laser/shiptest_platform_beam_laser_light_sharplite
	shiptest_faction_callout = "Shiptest ship"
	faction = list("playerWarra", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_warra_light
	name = "Sharplite LDS kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/warra/light

/obj/machinery/porta_turret/shiptest/ship/warra/pulse
	name = "Sharplite Pulse Cannon"
	desc = "A pulse cannon mounting designed by Sharplite. Not sold to any purchasers and exclusively used on Makosso-Warra Vessels."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 10
	shot_delay = 10
	max_integrity = 250
	integrity_failure = 0.6
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_lethal"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/taser2.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/heavy_laser.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/beam/shiptest/disabler/sharplite
	lethal_projectile = /obj/projectile/beam/pulse/shiptest_platform_beam_pulse_sharplite_turret
	shiptest_faction_callout = "Shiptest ship"
	faction = list("playerWarra", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_warra_pulse
	name = "Sharplite Pulse Cannon kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/warra/pulse

/obj/machinery/porta_turret/shiptest/syndicate/no_access/assault_pod_4_36x30mm
	name = "machine gun turret (4.6x30mm)"
	desc = "Syndicate exterior defense turret chambered for 4.6x30mm rounds. Designed to be fitted to assault pods, it uses low calliber bullets to save space."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 9
	shot_delay = 1.5 SECONDS
	max_integrity = 100
	integrity_failure = 0.5
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_stun"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/smg_heavy.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/smg_heavy.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/bullet/shiptest_platform_bullet_weakbullet3
	lethal_projectile = /obj/projectile/bullet/shiptest_platform_bullet_weakbullet3
	shiptest_faction_callout = "Shiptest syndicate"
	faction = list("Hivemind Host")
	mode = 1
	use_power = NO_POWER_USE
	req_access = list(ACCESS_CENT_GENERAL)

/obj/item/shiptest_turret_kit/syndicate_no_access_assault_pod_4_36x30mm
	name = "machine gun turret (4.6x30mm) kit"
	turret_type = /obj/machinery/porta_turret/shiptest/syndicate/no_access/assault_pod_4_36x30mm

/obj/machinery/porta_turret/shiptest/syndicate/no_access/energy
	name = "turret"
	desc = "An energy blaster auto-turret."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 9
	shot_delay = 1.5 SECONDS
	max_integrity = 200
	integrity_failure = 0.5
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_lethal"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/taser.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/laser.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/energy/electrode/shiptest_support_energy_electrode
	lethal_projectile = /obj/projectile/beam/laser/shiptest_support_beam_laser
	shiptest_faction_callout = "Shiptest syndicate"
	faction = list("Hivemind Host")
	mode = 1
	use_power = NO_POWER_USE
	req_access = list(ACCESS_CENT_GENERAL)

/obj/item/shiptest_turret_kit/syndicate_no_access_energy
	name = "no access energy turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/syndicate/no_access/energy

/obj/machinery/porta_turret/shiptest/syndicate/no_access/exterior_7_62mm
	name = "machine gun turret (7.62)"
	desc = "Syndicate exterior defense turret chambered for 7.62 rounds. Designed to down intruders with heavy calliber bullets."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 9
	shot_delay = 1.5 SECONDS
	max_integrity = 200
	integrity_failure = 0.5
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_stun"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/skm.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/skm.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/bullet/shiptest_platform_bullet
	lethal_projectile = /obj/projectile/bullet/shiptest_platform_bullet
	shiptest_faction_callout = "Shiptest syndicate"
	faction = list("Hivemind Host")
	mode = 1
	use_power = NO_POWER_USE
	req_access = list(ACCESS_CENT_GENERAL)

/obj/item/shiptest_turret_kit/syndicate_no_access_exterior_7_62mm
	name = "machine gun turret (7.62) kit"
	turret_type = /obj/machinery/porta_turret/shiptest/syndicate/no_access/exterior_7_62mm

/obj/machinery/porta_turret/shiptest/syndicate/no_access/grenade_40mm
	name = "mounted grenade launcher (40mm)"
	desc = "Syndicate 40mm grenade launcher defense turret. If you've had this much time to look at it, you're probably already dead."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 9
	shot_delay = 1.5 SECONDS
	max_integrity = 200
	integrity_failure = 0.5
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie_grenade"
	icon_state = "syndie_grenade"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/rocket_launch.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/rocket_launch.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/bullet/a40mm
	lethal_projectile = /obj/projectile/bullet/a40mm
	shiptest_faction_callout = "Shiptest syndicate"
	faction = list("Hivemind Host")
	mode = 1
	use_power = NO_POWER_USE
	req_access = list(ACCESS_CENT_GENERAL)

/obj/item/shiptest_turret_kit/syndicate_no_access_grenade_40mm
	name = "mounted grenade launcher (40mm) kit"
	turret_type = /obj/machinery/porta_turret/shiptest/syndicate/no_access/grenade_40mm

/obj/machinery/porta_turret/shiptest/syndicate/no_access/interior_45
	name = "machine gun turret (.45)"
	desc = "Syndicate interior defense turret chambered for .45 rounds. Designed to down intruders without damaging the hull."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 9
	shot_delay = 1.5 SECONDS
	max_integrity = 200
	integrity_failure = 0.5
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_stun"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/cattleman.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/cattleman.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/bullet/shiptest_platform_bullet_midbullet
	lethal_projectile = /obj/projectile/bullet/shiptest_platform_bullet_midbullet
	shiptest_faction_callout = "Shiptest syndicate"
	faction = list("Hivemind Host")
	mode = 1
	use_power = NO_POWER_USE
	req_access = list(ACCESS_CENT_GENERAL)

/obj/item/shiptest_turret_kit/syndicate_no_access_interior_45
	name = "machine gun turret (.45) kit"
	turret_type = /obj/machinery/porta_turret/shiptest/syndicate/no_access/interior_45

/obj/machinery/porta_turret/shiptest/ruin/nanotrasen/light/sniper
	name = "Sharplite Long-Range LDS"
	desc = "A long-ranged 'defensive system' designed by Sharplite for installation on Nanotrasen stations."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 10
	shot_delay = 15
	max_integrity = 160
	integrity_failure = 0.6
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_lethal"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/taser2.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/sharplite-fire.ogg'
	shiptest_burst_size = 2
	shiptest_burst_delay = 3
	shiptest_spread = 5
	stun_projectile = /obj/projectile/beam/shiptest/disabler/nanotrasen/weak
	lethal_projectile = /obj/projectile/beam/shiptest/laser/nanotrasen/weak
	shiptest_faction_callout = "Shiptest ruin"
	faction = list("playerNanotrasen", "turret")
	mode = 1
	shiptest_hostile_profile = TRUE
	req_access = list(ACCESS_SECURITY)

/obj/item/shiptest_turret_kit/ruin_nanotrasen_light_sniper
	name = "Sharplite Long-Range LDS kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ruin/nanotrasen/light/sniper

/obj/machinery/porta_turret/shiptest/ruin/warra/light/sniper
	name = "Sharplite Long-Range LDS"
	desc = "A long-ranged 'defensive system' designed by Sharplite for installation on Makosso-Warra stations."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 10
	shot_delay = 15
	max_integrity = 160
	integrity_failure = 0.6
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_lethal"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/taser2.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/sharplite-fire.ogg'
	shiptest_burst_size = 2
	shiptest_burst_delay = 3
	shiptest_spread = 5
	stun_projectile = /obj/projectile/beam/disabler/weak/shiptest_platform_beam_disabler_weak_sharplite
	lethal_projectile = /obj/projectile/beam/laser/shiptest_platform_beam_laser_light_sharplite
	shiptest_faction_callout = "Shiptest ruin"
	faction = list("playerWarra", "turret")
	mode = 1
	shiptest_hostile_profile = TRUE
	req_access = list(ACCESS_SECURITY)

/obj/item/shiptest_turret_kit/ruin_warra_light_sniper
	name = "Sharplite Long-Range LDS kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ruin/warra/light/sniper

/obj/machinery/porta_turret/shiptest/ship/nanotrasen/light/mining_base
	name = "Sharplite LDS"
	desc = "A cheap and effective 'defensive system' designed by Sharplite for installation on Nanotrasen vessels."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 10
	shot_delay = 10
	max_integrity = 160
	integrity_failure = 0.6
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_lethal"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/taser2.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/sharplite-fire.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/beam/shiptest/disabler/nanotrasen/weak
	lethal_projectile = /obj/projectile/beam/shiptest/laser/nanotrasen/weak
	shiptest_faction_callout = "Shiptest ship"
	faction = list("playerNanotrasen", "turret")
	mode = 1
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_nanotrasen_light_mining_base
	name = "nanotrasen light mining base turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/nanotrasen/light/mining_base

/obj/machinery/porta_turret/shiptest/ship/syndicate/ballistic/heavy
	name = "Heavy Gorlex Ballistic Defence"
	desc = "A heavy ballistic turret designed by the Gorlex Maurauders. An extremely powerful defence system."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 9
	shot_delay = 1.5 SECONDS
	max_integrity = 300
	integrity_failure = 0.5
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/cmf90.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/cmf90.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/bullet/shiptest_platform_bullet_a65clip_rubber
	lethal_projectile = /obj/projectile/bullet/shiptest/a65clip
	shiptest_faction_callout = "Shiptest ship"
	faction = list("playerSyndicate", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_syndicate_ballistic_heavy
	name = "Heavy Gorlex Ballistic Defence kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/syndicate/ballistic/heavy

/obj/machinery/porta_turret/shiptest/ship/syndicate/ballistic/light
	name = "Light Gorlex Ballistic Defence"
	desc = "A low powered ballistic turret designed by the Gorlex Maurauders. Fires classic .45 projectiles."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 9
	shot_delay = 1.5 SECONDS
	max_integrity = 200
	integrity_failure = 0.5
	reqpower = 500
	on = TRUE
	base_icon_state = "syndie"
	icon_state = "syndie_off"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/cobra.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/cobra.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/bullet/shiptest/c45/rubber
	lethal_projectile = /obj/projectile/bullet/shiptest/c45
	shiptest_faction_callout = "Shiptest ship"
	faction = list("playerSyndicate", "turret")
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_syndicate_ballistic_light
	name = "Light Gorlex Ballistic Defence kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/syndicate/ballistic/light

/obj/machinery/porta_turret/shiptest/ship/warra/light/mining_base
	name = "Sharplite LDS"
	desc = "A cheap and effective 'defensive system' designed by Sharplite for installation on Makosso-Warra vessels."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 10
	shot_delay = 10
	max_integrity = 160
	integrity_failure = 0.6
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_lethal"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/taser2.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/sharplite-fire.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/beam/disabler/weak/shiptest_platform_beam_disabler_weak_sharplite
	lethal_projectile = /obj/projectile/beam/laser/shiptest_platform_beam_laser_light_sharplite
	shiptest_faction_callout = "Shiptest ship"
	faction = list("playerWarra", "turret")
	mode = 1
	req_access = list(ACCESS_SECURITY)
	shiptest_emp_protection = TRUE

/obj/item/shiptest_turret_kit/ship_warra_light_mining_base
	name = "warra light mining base turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/ship/warra/light/mining_base

/obj/machinery/porta_turret/shiptest/syndicate/no_access/energy/heavy
	name = "turret"
	desc = "An energy blaster auto-turret."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 9
	shot_delay = 1.5 SECONDS
	max_integrity = 200
	integrity_failure = 0.5
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_lethal"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/taser.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/lasercannonfire.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/energy/electrode/shiptest_support_energy_electrode
	lethal_projectile = /obj/projectile/beam/laser/shiptest_platform_beam_laser_heavylaser
	shiptest_faction_callout = "Shiptest syndicate"
	faction = list("Hivemind Host")
	mode = 1
	use_power = NO_POWER_USE
	req_access = list(ACCESS_CENT_GENERAL)

/obj/item/shiptest_turret_kit/syndicate_no_access_energy_heavy
	name = "no access energy heavy turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/syndicate/no_access/energy/heavy

/obj/machinery/porta_turret/shiptest/syndicate/no_access/energy/raven
	name = "turret"
	desc = "An energy blaster auto-turret."
	parent_type = /obj/machinery/porta_turret/shiptest
	scan_range = 9
	shot_delay = 1.5 SECONDS
	max_integrity = 200
	integrity_failure = 0.5
	reqpower = 500
	on = TRUE
	base_icon_state = "standard"
	icon_state = "standard_lethal"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_turrets_32_32.dmi'
	stun_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/laser.ogg'
	lethal_projectile_sound = 'modular_rimstation/shiptest_weapons/sound/laser.ogg'
	shiptest_burst_size = 1
	shiptest_burst_delay = 5
	shiptest_spread = 5
	stun_projectile = /obj/projectile/beam/laser/shiptest_support_beam_laser
	lethal_projectile = /obj/projectile/beam/laser/shiptest_support_beam_laser
	shiptest_faction_callout = "Shiptest syndicate"
	faction = list("neutral","silicon","turret")
	mode = 1
	use_power = NO_POWER_USE
	req_access = list(ACCESS_CENT_GENERAL)

/obj/item/shiptest_turret_kit/syndicate_no_access_energy_raven
	name = "no access energy raven turret kit"
	turret_type = /obj/machinery/porta_turret/shiptest/syndicate/no_access/energy/raven

/obj/item/shiptest_turret_kit/manned
	name = "manned turret kit"
	turret_type = /obj/machinery/deployable_turret

/obj/item/shiptest_turret_kit/manned_hmg
	name = "manned turret hmg kit"
	turret_type = /obj/machinery/deployable_turret/hmg

/obj/item/shiptest_turret_kit/manned_ultimate
	name = "manned turret ultimate kit"
	turret_type = /obj/machinery/deployable_turret/ultimate

/obj/machinery/deployable_turret/elysium/shiptest
	name = "Ручной пулемёт Элизиума"
	desc = "Оснащён одним стволом и стреляет калибром 9 мм. Стреляет очередью из трёх выстрелов."
	projectile_type = /obj/projectile/bullet/shiptest/c9mm
	max_integrity = 250
	anchored = TRUE
	number_of_shots = 3
	cooldown_duration = 2 SECONDS
	rate_of_fire = 1
	can_be_undeployed = TRUE
	icon_state = "hmg"
	firesound = 'modular_rimstation/shiptest_weapons/sound/turret9mm.ogg'
	overheatsound = 'modular_rimstation/shiptest_weapons/sound/smgrack.ogg'
	spawned_on_undeploy = /obj/item/shiptest_turret_kit/manned_elysium
	parent_type = /obj/machinery/deployable_turret

/obj/item/shiptest_turret_kit/manned_elysium
	name = "Elysium manned turret kit"
	turret_type = /obj/machinery/deployable_turret/elysium/shiptest
