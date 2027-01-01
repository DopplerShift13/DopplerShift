/datum/supply_pack/imports/wt550
	name = "Smuggled Sindaryo PDW Crate"
	desc = "(*!&@#I know a guy, over on New Gibraltar. He has mountains of these things, I don't know why. \
		Maybe he's a collector or something. It's not important, what is, is that he's willing to part with \
		a few if you have the right kind of compensation.!#@*$"
	hidden = FALSE
	cost = CARGO_CRATE_VALUE * 7
	contains = list(
		/obj/item/gun/ballistic/automatic/wt550 = 2,
		/obj/item/ammo_box/magazine/wt550m9 = 2,
	)
	crate_type = /obj/structure/closet/crate/secure/syndicate/gorlex/weapons/bustedlock

/datum/supply_pack/imports/wt550ammo
	name = "Smuggled Sindaryo Ammo Crate"
	desc = "(*!&@#We never found where he even got all of these, I never think it wise to ask anyway. \
		I'm not going to start pushing the guy with a mountain of clone guns on where he got them all.!#@*$"
	hidden = FALSE
	cost = CARGO_CRATE_VALUE * 4
	contains = list(
		/obj/item/ammo_box/magazine/wt550m9 = 2,
		/obj/item/ammo_box/magazine/wt550m9/wtap = 2,
		/obj/item/ammo_box/magazine/wt550m9/wtic = 2,
	)
	crate_name = "emergency crate"
	crate_type = /obj/structure/closet/crate/secure/syndicate/gorlex/weapons/bustedlock

/datum/supply_pack/security/armory/schiebenmaschine
	name = "Schießenmaschine Multi-Pack"
	desc = "Cutting edge personal defense weapon platforms at affordable prices. Three per pack. Intended for sale to \
	Port Authority certified security contractors."
	cost = CARGO_CRATE_VALUE * 3
	contains = list(
		/obj/item/gun/ballistic/automatic/schiebenmaschine = 3,
	)
	crate_name = "schießenmaschine crate"
