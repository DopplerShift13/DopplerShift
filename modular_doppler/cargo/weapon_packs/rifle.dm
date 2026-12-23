/datum/supply_pack/security/armory/battle_rifle
	name = "Faline Saint-Marcielle Modele 2490 Crate"
	desc = "The finest in long arm technology, reliable and in a caliber that isn't locked behind a SINGLE DRM paywall."
	cost = CARGO_CRATE_VALUE * 50
	contains = list(
		/obj/item/gun/ballistic/automatic/marcielle = 2,
		/obj/item/gun/ballistic/automatic/marcielle/sport = 1,
		/obj/item/ammo_box/magazine/marcielle = 4,
	)
	crate_name = "battle rifle crate"

/datum/supply_pack/security/armory/br_mag
	name = "Saint-Marcielle Magazine Crate"
	desc = "Six .34 magazines, able to be used in the Saint-Marcielle rifles."
	cost = CARGO_CRATE_VALUE * 7
	contains = list(
		/obj/item/ammo_box/magazine/marcielle = 2,
		/obj/item/ammo_box/magazine/marcielle/special = 2,
		/obj/item/ammo_box/magazine/marcielle/squash =2,
	)
	crate_name = ".34 magazine crate"

/datum/supply_pack/security/armory/lesbiab_rifle
	name = "Tian-Diyu Double-Rifle Crate"
	desc = "Sometimes, you just want something gone. Like just no more."
	cost = CARGO_CRATE_VALUE * 10
	contains = list(
		/obj/item/gun/ballistic/marsian_super_rifle = 2,
	)
	crate_name = "high power rifle crate"

/datum/supply_pack/goody/crash_rifle
	name = "Crash Rifle Single-Pack"
	desc = "A reliable weapon for when you plan on crashing in the middle of nowhere."
	cost = PAYCHECK_COMMAND * 9
	access = ACCESS_WEAPONS
	access_view = ACCESS_WEAPONS
	contains = list(
		/obj/item/gun/ballistic/rifle/crash,
	)

/datum/supply_pack/goody/osako_rifle
	name = "Osako Rifle Single-Pack"
	desc = "Old reliable, though never as overkill as those old Sakhno rifles they keep trying to pawn on us."
	cost = PAYCHECK_COMMAND * 9
	access = ACCESS_WEAPONS
	access_view = ACCESS_WEAPONS
	contains = list(
		/obj/item/gun/ballistic/rifle/osako,
	)
