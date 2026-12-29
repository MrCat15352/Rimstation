// The base Makarov is also the parent of unrelated pistols. Opt in by exact type.
/obj/item/gun/ballistic/automatic/pistol/Initialize(mapload)
	. = ..()
	switch(type)
		if(/obj/item/gun/ballistic/automatic/pistol, /obj/item/gun/ballistic/automatic/pistol/no_mag, /obj/item/gun/ballistic/automatic/pistol/fire_mag, /obj/item/gun/ballistic/automatic/pistol/contraband, /obj/item/gun/ballistic/automatic/pistol/suppressed)
			setup_rim_build("pm", "pistol")

/obj/item/gun/energy/shiptest/e80
	name = "\improper E-80"
	desc = "A modular Shiptest energy rifle with a removable emitter, controller and power cell."
	icon = 'modular_rimstation/shiptest_weapons/icons/parts_world.dmi'
	icon_state = "e80"
	inhand_icon_state = "e80"
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/parts_left.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/parts_right.dmi'
	worn_icon_state = "gun"
	ammo_type = list(/obj/item/ammo_casing/energy/shiptest/disabler, /obj/item/ammo_casing/energy/shiptest/laser/eoehoma)
	cell_type = /obj/item/stock_parts/power_store/cell/shiptest/standard
	shiptest_compatible_cells = list(/obj/item/stock_parts/power_store/cell/shiptest/standard, /obj/item/stock_parts/power_store/cell/shiptest/upgraded)
	shiptest_charge_display = FALSE
	modifystate = FALSE
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE
	force = 10
	throwforce = 5
	spread = 4
	shiptest_wielded_spread = 2

/obj/item/gun/energy/shiptest/e80/Initialize(mapload, spawn_without_cell = FALSE)
	. = ..()
	setup_rim_build("e80", "e80")

/obj/item/gun
	/// Only present on supported receivers. No lookups in the firing loop of other guns.
	var/datum/rim_gun_build/rim_build

/obj/item/gun/proc/setup_rim_build(family, model)
	if(item_flags & DROPDEL)
		return
	// A generic spray filter would colour every overlay together.
	flags_1 |= UNPAINTABLE_1
	icon = 'modular_rimstation/shiptest_weapons/icons/parts_world.dmi'
	lefthand_file = 'modular_rimstation/shiptest_weapons/icons/parts_left.dmi'
	righthand_file = 'modular_rimstation/shiptest_weapons/icons/parts_right.dmi'
	inhand_icon_state = model
	rim_build = new(src, family, model)
	update_appearance()

/obj/item/gun/click_alt_secondary(mob/user)
	if(!rim_build)
		return ..()
	if(!user.is_holding(src))
		balloon_alert(user, "возьмите оружие в руку!")
		return CLICK_ACTION_BLOCKING
	rim_build.ui_interact(user)
	return CLICK_ACTION_SUCCESS

// Only the E-80 power cell has a swappable housing.
/obj/item/stock_parts/power_store/cell/shiptest
	var/rim_housing

GLOBAL_LIST_INIT(rim_part_names, list(
	"factory" = "Штатный приклад", "skeleton" = "Рамочный приклад", "polymer" = "Полимерный приклад",
	"grip" = "Штатная рукоять", "gripAlt" = "Ореховая рукоять",
	"barrel" = "Ствол с цевьём", "barrelAlt" = "Ствол с тёмным цевьём",
	"bolt" = "Штатный затвор", "boltAlt" = "Светлый затвор",
	"plain" = "Штатный магазин", "curved" = "Удлинённый магазин", "drum" = "Барабан",
	"short" = "Короткий прицел", "long" = "Дальняя оптика", "light" = "Фонарь",
	"brown" = "Бакелитовые накладки", "grey" = "Резиновые накладки",
	"tube" = "Штатный ствол", "tubeAlt" = "Латунная отделка",
	"slide" = "Штатный затвор", "slideAlt" = "Воронёный затвор",
	"flush" = "Штатный магазин", "orange" = "Зажигательный магазин",
	"quiet" = "Глушитель", "lamp" = "Малый фонарь",
	"blue" = "Вилочный излучатель", "red" = "Закрытый излучатель", "gold" = "Ребристый излучатель",
	"tail" = "Штатный приклад", "tailAlt" = "Белый приклад",
	"cell" = "Штатный кожух", "cellAlt" = "Янтарный кожух",
	"control" = "Штатный контроллер", "controlAlt" = "Тёмный контроллер",
	"egrip" = "Штатная рукоять", "egripAlt" = "Белая рукоять",
))

/// Lists are ordered by drawing order, from the frame outward. First entry is factory trim.
GLOBAL_LIST_INIT(rim_part_profiles, list(
	"skm" = list(
		"stock" = list("factory", "skeleton", "polymer"),
		"grip" = list("grip", "gripAlt"),
		"barrel" = list("barrel", "barrelAlt"),
		"bolt" = list("bolt", "boltAlt"),
		"feed" = list("plain", "curved", "drum"),
		"optic" = list("short", "long"),
		"rail" = list("light"),
	),
	"pm" = list(
		"barrel" = list("tube", "tubeAlt"),
		"bolt" = list("slide", "slideAlt"),
		"grip" = list("brown", "grey"),
		"feed" = list("flush", "orange"),
		"rail" = list("quiet", "lamp"),
	),
	"e80" = list(
		"stock" = list("tail", "tailAlt"),
		"grip" = list("egrip", "egripAlt"),
		"control" = list("control", "controlAlt"),
		"feed" = list("cell", "cellAlt"),
		"head" = list("blue", "red", "gold"),
		"optic" = list("short", "long"),
	),
))

/obj/item/rim_gun_part
	name = "weapon part"
	desc = "Сменная деталь. Возьмите оружие в любую руку и нажмите Alt + ПКМ по нему."
	icon = 'modular_rimstation/shiptest_weapons/icons/parts_items.dmi'
	icon_state = "bolt"
	w_class = WEIGHT_CLASS_TINY
	var/family
	var/socket

/obj/item/rim_gun_part/Initialize(mapload, part_family = "skm", part_socket = "bolt", finish = "bolt")
	. = ..()
	family = part_family
	socket = part_socket
	icon_state = finish
	name = "[GLOB.rim_part_names[finish]] ([uppertext(family)])"

/// Keep the larger test boxes restricted to weapon supplies.
/datum/storage/box/rim_gun_parts
	max_slots = 14
	max_specific_storage = WEIGHT_CLASS_NORMAL
	max_total_storage = 30

/datum/storage/box/rim_gun_parts/New()
	. = ..()
	set_holdable(list(
		/obj/item/rim_gun_part,
		/obj/item/shiptest_accessory/scope,
		/obj/item/flashlight/seclite,
		/obj/item/suppressor,
		/obj/item/ammo_box/magazine,
		/obj/item/stock_parts/power_store/cell/shiptest,
		/obj/item/toy/crayon/spraycan,
	))

/obj/item/storage/box/rim_gun_parts
	name = "SKM spare parts"
	storage_type = /datum/storage/box/rim_gun_parts
	desc = "Держите коробку в свободной руке или в рюкзаке. Alt + ПКМ по оружию открывает список деталей."
	var/family = "skm"

/obj/item/storage/box/rim_gun_parts/pm
	name = "Makarov spare parts"
	family = "pm"

/obj/item/storage/box/rim_gun_parts/e80
	name = "E-80 spare parts"
	family = "e80"

/obj/item/storage/box/rim_gun_parts/PopulateContents()
	var/list/profile = GLOB.rim_part_profiles[family]
	for(var/socket in profile)
		if(socket in list("optic", "rail", "feed"))
			continue
		var/list/finishes = profile[socket]
		for(var/index in 2 to length(finishes))
			new /obj/item/rim_gun_part(src, family, socket, finishes[index])
	new /obj/item/toy/crayon/spraycan(src)
	if("optic" in profile)
		new /obj/item/shiptest_accessory/scope(src)
		new /obj/item/shiptest_accessory/long_scope(src)
	if("rail" in profile)
		new /obj/item/flashlight/seclite(src)
	switch(family)
		if("skm")
			new /obj/item/ammo_box/magazine/shiptest_field/skm_762_40(src)
			new /obj/item/ammo_box/magazine/shiptest_field/skm_762_40/extended(src)
			new /obj/item/ammo_box/magazine/shiptest_field/skm_762_40/drum(src)
			new /obj/item/ammo_box/magazine/shiptest_c46/skm(src)
			new /obj/item/ammo_box/magazine/shiptest_c10mm/mongrel(src)
		if("pm")
			new /obj/item/suppressor(src)
			new /obj/item/suppressor/shiptest_cobra(src)
			new /obj/item/ammo_box/magazine/m9mm(src)
			new /obj/item/ammo_box/magazine/m9mm/fire(src)
			new /obj/item/ammo_box/magazine/m9mm/ap(src)
			new /obj/item/ammo_box/magazine/m9mm/hp(src)
		if("e80")
			new /obj/item/stock_parts/power_store/cell/shiptest/standard(src)
			new /obj/item/stock_parts/power_store/cell/shiptest/upgraded(src)

/// Use the normal seclite action, light source and screwdriver removal on both models.
/datum/component/seclite_attachable/rim_parts/on_attackby(obj/item/gun/source, obj/item/attacking_item, mob/attacker, list/modifiers)
	SIGNAL_HANDLER
	if(istype(attacking_item, /obj/item/flashlight/seclite))
		source.balloon_alert(attacker, "установка через Alt + ПКМ!")
		return COMPONENT_NO_AFTERATTACK
	return ..()
