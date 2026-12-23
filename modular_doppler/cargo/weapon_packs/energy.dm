/datum/supply_pack/security/armory/cybersun_lasers
	name = "Cybersun Modular Laser System"
	desc = "A pack of Cybersun modular laser weapon systems. The manifest lists two Hoshi modular carbines and a single \
	Hyeseong modular rifle."
	cost = CARGO_CRATE_VALUE * 10 // cheap gun, expensive licenses
	contains = list(
		/obj/item/gun/energy/modular_laser_rifle = 1,
		/obj/item/gun/energy/modular_laser_rifle/carbine = 2,
	)

/datum/supply_pack/security/armory/modular_laser_upgrade
	name = "Cybersun Intermodal License Upgrade cartridge"
	desc = "A single pack of a license upgrade cartridge, compatible with the Hoshi and Hyeseong modular laser \
	weapon systems. Authentic Cybersun software is guaranteed."
	cost = CARGO_CRATE_VALUE * 10
	contains = list(
		/obj/item/modular_laser_upgrade = 1,
	)
	crate_name = "ILU cartridge crate"

/datum/supply_pack/security/armory/modular_laser_multipack
	name = "Cybersun Intermodal License Upgrade multipack"
	desc = "A triple-pack of license upgrade cartridges, compatible with the Hoshi and Hyeseong modular laser \
	weapon systems. Authentic Cybersun software is guaranteed."
	cost = CARGO_CRATE_VALUE * 25
	contains = list(
		/obj/item/modular_laser_upgrade = 3,
	)
	crate_name = "ILU cartridge crate"
