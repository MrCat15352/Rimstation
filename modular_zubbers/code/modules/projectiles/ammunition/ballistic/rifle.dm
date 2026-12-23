// The .310 Strilka is caseless, but it is still a powder-driven ballistic round.
// Keep the soundbank on the casing so every compatible weapon inherits it.
/obj/item/ammo_casing/strilka310
	acoustic_soundbank = /datum/acoustic_soundbank/soundbank_strilka310
	acoustic_soundbank_suppressed = /datum/acoustic_soundbank/soundbank_strilka310_suppressed

/obj/item/ammo_casing/strilka310/phasic
	can_be_printed = FALSE

/obj/item/ammo_casing/stingballer
	name = "stingball pellet"
	desc = "A small metal bearing."
	icon = 'modular_zubbers/icons/obj/weapons/guns/ammo.dmi'
	icon_state = "stingball"
	caliber = CALIBER_STINGBALL
	projectile_type = /obj/projectile/bullet/pellet/stingball

/obj/item/ammo_casing/stingballer/Initialize(mapload)
	. = ..()

	AddElement(/datum/element/caseless)
