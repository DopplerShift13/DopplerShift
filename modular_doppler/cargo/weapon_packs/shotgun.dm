/datum/supply_pack/security/armory/ballistic
	name = "Combat Shotguns Crate"
	desc = "For when the enemy absolutely needs to be replaced with lead. \
		Contains three Matragano Modello 20 combat shotguns to fill this spot."
	cost = CARGO_CRATE_VALUE * 17.5
	contains = list(
		/obj/item/gun/ballistic/shotgun/automatic/combat = 3,
		/obj/item/storage/belt/bandolier = 3,
	)
	crate_name = "combat shotguns crate"

/datum/supply_pack/security/armory/riot_shotguns
	name = "Riot Shotguns Crate"
	desc = "For when the enemy needs just a little lead. \
		Contains three Matragano PS 2 shotguns to fill this spot."
	cost = CARGO_CRATE_VALUE * 12
	contains = list(
		/obj/item/gun/ballistic/shotgun/riot = 3,
		/obj/item/storage/belt/bandolier = 3,
	)
	crate_name = "riot shotguns crate"

/datum/supply_pack/goody/ballistic_single
	name = "Riot Shotgun Single-Pack"
	desc = "Sometimes you just need a little more gun, contains one Matragano PS 2."
	cost = PAYCHECK_COMMAND * 9
	access = ACCESS_WEAPONS
	access_view = ACCESS_WEAPONS
	contains = list(
		/obj/item/gun/ballistic/shotgun/riot,
	)

