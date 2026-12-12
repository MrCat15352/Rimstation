/obj/item/shiptest_accessory/scope
	name = "scope"
	desc = "An attachment for the scope of a weapon. Allows one to aim down the sight."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_accessories_32_32.dmi'
	icon_state = "small_scope"
	slot_category = "optic"
	scope_range = 4 / 7.5

/obj/item/shiptest_accessory/scope/old
	name = "scope"
	desc = "An attachment for the scope of a weapon. Allows one to aim down the sight."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_accessories_32_32.dmi'
	icon_state = "small_scope_old"
	slot_category = "optic"
	scope_range = 4 / 7.5

/obj/item/shiptest_accessory/long_scope
	name = "long range scope"
	desc = "An attachment for the scope of a weapon. Allows one to aim down the sight."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_accessories_32_32.dmi'
	icon_state = "scope"
	slot_category = "optic"
	scope_range = 10 / 7.5

/obj/item/shiptest_accessory/ammo_counter
	name = "ammunition counter"
	desc = "A computerized ammunition tracker for use on conventional firearms. Includes a small toggle for telling the user when ammo is depleted. Capable of mounting on both a railing or scope, depending on the user's preference."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_accessories_32_32.dmi'
	icon_state = "ammo_counter"
	slot_category = "optic"

/obj/item/shiptest_accessory/energy_bayonet
	name = "energy bayonet"
	desc = "Stabby-Stabby"
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_accessories_32_32.dmi'
	icon_state = "ebayonet"
	slot_category = "muzzle"
	force = 3
	light_range = 2
	light_power = 0.6
	light_color = COLOR_RED
	light_system = OVERLAY_LIGHT
	light_on = FALSE

/obj/item/shiptest_accessory/alof
	name = "alof tube"
	desc = "An antiquated spring operated magazine attachment for the HP Beacon. Has a capacity of three rounds."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_accessories_32_32.dmi'
	icon_state = "alof"
	slot_category = "feed"

/obj/item/shiptest_accessory/folding_stock
	name = "folding stock (SKM carbine)"
	desc = "A folding stock that can be attached to certain weapons to improve stability and decreases recoil."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_accessories_32_32.dmi'
	icon_state = "skm-carbine-stock"
	supported_weapon = /obj/item/gun/ballistic/automatic/shiptest_smg/skm24u
	slot_category = "stock"

/obj/item/shiptest_accessory/folding_stock/inteq
	name = "folding stock (inteq)"
	desc = "A folding stock that can be attached to certain weapons to improve stability and decreases recoil."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_accessories_32_32.dmi'
	icon_state = "skm-inteqsmg-stock"
	supported_weapon = /obj/item/gun/ballistic/automatic/shiptest_smg/mongrel
	slot_category = "stock"

/obj/item/shiptest_accessory/folding_stock/spitter
	name = "folding stock (spitter)"
	desc = "A folding stock that can be attached to certain weapons to improve stability and decreases recoil."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_accessories_48_32.dmi'
	icon_state = "spitter_stock"
	supported_weapon = /obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/spitter
	slot_category = "stock"

/obj/item/shiptest_accessory/folding_stock/sidewinder
	name = "folding stock (sidewinder)"
	desc = "A folding stock that can be attached to certain weapons to improve stability and decreases recoil."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_accessories_48_32.dmi'
	icon_state = "sidewinder_stock"
	supported_weapon = /obj/item/gun/ballistic/automatic/shiptest_smg/sidewinder
	slot_category = "stock"

/obj/item/shiptest_accessory/folding_stock/resolution
	name = "folding stock (resolution)"
	desc = "A folding stock that can be attached to certain weapons to improve stability and decreases recoil."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_accessories_48_32.dmi'
	icon_state = "resolution_stock"
	supported_weapon = /obj/item/gun/ballistic/automatic/shiptest_smg/resolution
	slot_category = "stock"

/obj/item/shiptest_accessory/folding_stock/resolution_inteq
	name = "folding stock (resolution inteq)"
	desc = "A folding stock that can be attached to certain weapons to improve stability and decreases recoil."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_accessories_48_32.dmi'
	icon_state = "resolution_inteq_stock"
	supported_weapon = /obj/item/gun/ballistic/automatic/shiptest_smg/resolution/akita
	slot_category = "stock"

/obj/item/shiptest_accessory/folding_stock/pgfpdw
	name = "folding stock (pgfpdw)"
	desc = "A folding stock that can be attached to certain weapons to improve stability and decreases recoil."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_accessories_48_32.dmi'
	icon_state = "pgfpdw_stock"
	supported_weapon = /obj/item/gun/energy/shiptest/sgr9
	slot_category = "stock"

/obj/item/shiptest_accessory/folding_stock/wasp
	name = "folding stock (wasp)"
	desc = "A folding stock that can be attached to certain weapons to improve stability and decreases recoil."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_accessories_48_32.dmi'
	icon_state = "wasp_stock"
	supported_weapon = /obj/item/gun/energy/shiptest/wasp
	slot_category = "stock"

/obj/item/shiptest_accessory/folding_stock/gaboon
	name = "folding stock (gaboon)"
	desc = "A folding stock that can be attached to certain weapons to improve stability and decreases recoil."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_accessories_48_32.dmi'
	icon_state = "gaboon_stock"
	supported_weapon = /obj/item/gun/ballistic/shotgun/shiptest_pump/gaboon
	slot_category = "stock"

/obj/item/shiptest_accessory/folding_stock/discharger
	name = "folding stock (discharger)"
	desc = "A folding stock that can be attached to certain weapons to improve stability and decreases recoil."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_accessories_48_32.dmi'
	icon_state = "discharger_stock"
	supported_weapon = /obj/item/gun/energy/shiptest/discharger
	slot_category = "stock"

/obj/item/shiptest_accessory/folding_stock/discharger_inteq
	name = "folding stock (discharger inteq)"
	desc = "A folding stock that can be attached to certain weapons to improve stability and decreases recoil."
	icon = 'modular_rimstation/shiptest_weapons/icons/completion_accessories_48_32.dmi'
	icon_state = "discharger_inteq_stock"
	supported_weapon = /obj/item/gun/energy/shiptest/vuelo
	slot_category = "stock"
