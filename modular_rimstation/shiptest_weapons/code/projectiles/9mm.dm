/obj/projectile/bullet/shiptest/c9mm
	name = "9mm bullet"
	damage = 20
	armour_penetration = -20
	// Shiptest uses deciseconds per tile. Rimstation uses tiles per decisecond.
	speed = 1 / 0.4
	embed_type = /datum/embedding/bullet/c9mm

/obj/projectile/bullet/shiptest/c9mm/surplus
	name = "9mm surplus bullet"
	speed = 1 / 0.45

/obj/projectile/bullet/shiptest/c9mm/ap
	name = "9mm armor-piercing bullet"
	damage = 18
	armour_penetration = 10
	speed = 1 / 0.35

/obj/projectile/bullet/shiptest/c9mm/hp
	name = "9mm hollow point bullet"
	damage = 30
	armour_penetration = -30
	speed = 1 / 0.45

/obj/projectile/bullet/shiptest/c9mm/rubber
	name = "9mm rubber bullet"
	damage = 5
	stamina = 30
	armour_penetration = -40
	speed = 1 / 0.5
