/// Ballistic projectiles using the armor penetration rules from Shiptest.
/obj/projectile/bullet/shiptest
	abstract_type = /obj/projectile/bullet/shiptest
	icon = 'modular_rimstation/shiptest_weapons/icons/bullets.dmi'
	icon_state = "gauss"
	ricochets_max = 5
	ricochet_chance = 30
	ricochet_decay_damage = 0.5
	wound_bonus = -10
	wound_falloff_tile = -2
	embed_falloff_tile = -2

/obj/projectile/bullet/shiptest/proc/penetrate_shiptest_armor(armor)
	if(armor <= 0)
		return armor
	if(armour_penetration >= 0)
		return max(0, armor - armour_penetration)
	if(armour_penetration <= -100)
		return 100
	return armor * (100 / (100 + armour_penetration))

/obj/projectile/bullet/shiptest/c22lr
	name = ".22LR bullet"
	damage = 20
	armour_penetration = -40
	ricochet_incidence_leeway = 20
	ricochet_chance = 65
	// Shiptest uses deciseconds per tile. Rimstation uses tiles per decisecond.
	speed = 1 / 0.4

/obj/projectile/bullet/shiptest/c22lr/surplus
	name = ".22LR surplus bullet"
	speed = 1 / 0.45

/obj/projectile/bullet/shiptest/c22lr/hp
	name = ".22LR HP bullet"
	damage = 24
	armour_penetration = -50
	ricochet_chance = 0
	speed = 1 / 0.45

/obj/projectile/bullet/shiptest/c22lr/ap
	name = ".22LR armor piercing bullet"
	damage = 18
	armour_penetration = -20
	ricochet_chance = 30
	speed = 1 / 0.35

/obj/projectile/bullet/shiptest/c22lr/rubber
	name = ".22LR rubber bullet"
	damage = 4
	stamina = 15
	armour_penetration = -50
	speed = 1 / 0.3
	ricochets_max = 8
	ricochet_incidence_leeway = 70
	ricochet_chance = 130
	ricochet_decay_damage = 0.8
