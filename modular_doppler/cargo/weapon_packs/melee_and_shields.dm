// melee weapons

/datum/supply_pack/security/shortsword
	name = "Shortsword Crate"
	desc = "Two security sheathes, with two security shortswords each. Very good at causing suspects to bleed out."
	cost = CARGO_CRATE_VALUE * 3
	access_view = ACCESS_SECURITY
	contains = list(/obj/item/storage/belt/secsword/deathmatch = 2) //4 swords total
	crate_name = "shortsword crate"

/datum/supply_pack/imports/tajaran_sword
	name = "Imported Tajaran Duelist Sword"
	desc = "Fresh off the finest Coalition smithies. Possibly folded thousands of times. Great hand \
	protection. Vibrational enhancement features not included."
	contraband = TRUE
	cost = CARGO_CRATE_VALUE * 3
	contains = list(
	/obj/item/storage/belt/tajaran_sheath
	)
	discountable = SUPPLY_PACK_RARE_DISCOUNTABLE
	crate_name = "Finest Tajaran Imports"
	crate_type = /obj/structure/closet/crate/wooden

/datum/supply_pack/security/armory/escarabajo
	name = "\improper PA-3S Escarabajo riot shield"
	desc = "A single pack plastitanium riot shield."
	cost = CARGO_CRATE_VALUE * 10
	contains = list(
		/obj/item/shield/escarabajo,
	)
	crate_name = "PA-3S riot shield crate"
