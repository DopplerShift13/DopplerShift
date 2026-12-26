// Miners pick their firearm from a selection beacon the same way security picks its equipment

/obj/item/signature_beacon/mining_equipment_package
	name = "Explorer Field Loadout Injector"
	desc = "The bleeding edge in JIT supply chains, this device minimizes equipment warehousing costs by ensuring that employee gear remains \
	offset until such time as the employee arrives for work. This one is stocked with firearms cleared for planetside use. Not that planets \
	particularly lack space...actually, hey, yeah, who the hell authorized this?!"

	selection_base_type = /datum/signature_equipment/mining_equipment_package

/datum/signature_equipment/mining_equipment_package/crash
	name = "Crash Lever Rifle Kit"
	desc = "A lever action rifle loaded with .25 Europa hunter rounds, which hit beasts far harder than anything else."
	icon_item_type = /obj/item/gun/ballistic/rifle/crash/mining
	spawned_item_type = /obj/item/storage/toolbox/guncase/modular/mining_crashrifle

/datum/signature_equipment/mining_equipment_package/shotgun
	name = "Double-Barrel Shotgun Kit"
	desc = "A double-barreled shotgun loaded with hunter buckshot, which hits beasts far harder than anything else."
	icon_item_type = /obj/item/gun/ballistic/shotgun/doublebarrel/mining
	spawned_item_type = /obj/item/storage/toolbox/guncase/modular/mining_shotgun

// Lever action case + Crash minin rifle

/obj/item/storage/toolbox/guncase/modular/mining_crashrifle
	name = "lever rifle case"

/obj/item/storage/toolbox/guncase/modular/mining_crashrifle/PopulateContents()
	new /obj/item/gun/ballistic/rifle/crash/mining(src)
	new /obj/item/ammo_box/magazine/ammo_stack/c25euro/hunter/full(src)
	new /obj/item/ammo_box/magazine/ammo_stack/c25euro/hunter/full(src)
	new /obj/item/ammo_box/magazine/ammo_stack/c25euro/hunter/full(src)

// Shotgun case

/obj/item/storage/toolbox/guncase/modular/mining_shotgun
	name = "shotgun case"

/obj/item/storage/toolbox/guncase/modular/mining_shotgun/PopulateContents()
	new /obj/item/gun/ballistic/shotgun/doublebarrel/mining(src)
	new /obj/item/storage/box/lethalshot/mining(src)

//////////////////////////////////////////
/// MINING WEAPONS //////////////////////
/////////////////////////////////////////

/obj/item/gun/ballistic/rifle/crash/mining //crash mining rifle + ammo
	name = "miner's Crash rifle"
	desc = "Potentially more dangerous than crashing on Truth is spending any length of time there intentionally. In addition to hostile fauna, the adverse terrain encourages a smaller \
	form-factor for weapons and tools. \n \n This is a Crash rifle with the stock significantly shortened and barrel swapped out in a carbine-configuration. Considerably more \
	inaccurate, with a smaller internal resevoir, but it still packs a surprisingly hard punch."
	icon_state = "crash_mining"
	SET_BASE_PIXEL(-8, 0) //have to do this despite the parent object having it.
	accepted_magazine_type = /obj/item/ammo_box/magazine/internal/crash/hunter
	spread = 10

/obj/item/gun/ballistic/rifle/crash/mining/add_bayonet_point()
	AddComponent(/datum/component/bayonet_attachable, offset_x = 39, offset_y = 13)

/obj/item/gun/ballistic/rifle/crash/mining/add_seclight_point()
	AddComponent(/datum/component/seclite_attachable, \
		light_overlay_icon = 'icons/obj/weapons/guns/flashlights.dmi', \
		light_overlay = "flight", \
		overlay_x = 24, \
		overlay_y = 8)

/obj/item/ammo_box/magazine/internal/crash/hunter //starts with hunter bullets
	ammo_type = /obj/item/ammo_casing/c25euro/tracer
	max_ammo = 5

/obj/item/ammo_box/magazine/ammo_stack/c25euro/hunter
	name = ".25 europa hunter casings"
	desc = "A stack of .25 europa hunter casings."
	ammo_type = /obj/item/ammo_casing/c25euro/tracer

/obj/item/ammo_box/magazine/ammo_stack/c25euro/hunter/full
	start_empty = FALSE


/obj/item/gun/ballistic/shotgun/doublebarrel/mining //mining double-barrel
	name = "Crusoe\'s Hook"
	desc = "It is easy to manufacture firearms in Crusoe's Rest. Regulations are extremely lax (see: nonexistant) compared to core systems, and multiple material factors also come together \
	to favor the intrepid gunsmith. DRM-locked lathes are rare, prerequisite materials are cheaper, ammunition is plenty, and the market for putting a hole in people is thriving. \
	With a distributed-load approach to gunsmithing, then, this is the logical conclusion. \
	\n \nThe Crusoe\'s Hook is a physible, open-source firearm model that requires little more than a 3D printer, lathe, or particularly steady mechanical hand. It is made out of the \
	barest materials of metal and plastic, and in true open-source fashion, has hundreds of variations and models with their own additional quirks; this one, for example, has a low-light \
	rail-light on top."
	icon = 'modular_doppler/weaponry/icons/obj/guns48x.dmi'
	icon_state = "crusoe_hook"
	base_icon_state = "crusoe_hook"
	lefthand_file = 'modular_doppler/weaponry/icons/mob/inhands/gun_lefthand.dmi'
	righthand_file = 'modular_doppler/weaponry/icons/mob/inhands/gun_righthand.dmi'
	inhand_icon_state = "crusoe_hook"
	inhand_x_dimension = 32
	inhand_y_dimension = 32
	worn_icon = 'modular_doppler/weaponry/icons/mob/worn/guns.dmi'
	worn_icon_state = "crusoe_hook"
	fire_delay = 0.5 SECONDS
	SET_BASE_PIXEL(-12, 0) // looks better with a greater offset, idk why. Oops.
	unique_reskin = null // no reskin or sawnoff variants
	can_be_sawn_off = FALSE
	accepted_magazine_type = /obj/item/ammo_box/magazine/internal/shot/dual/mining

/obj/item/gun/ballistic/shotgun/doublebarrel/mining/add_bayonet_point()
	AddComponent(/datum/component/bayonet_attachable, offset_x = 37, offset_y = 13)

/obj/item/gun/ballistic/shotgun/doublebarrel/mining/add_seclight_point()
	AddComponent(/datum/component/seclite_attachable, \
		light_overlay_icon = 'icons/obj/weapons/guns/flashlights.dmi', \
		light_overlay = "flight", \
		overlay_x = 22, \
		overlay_y = 9)

/obj/item/ammo_box/magazine/internal/shot/dual/mining
	ammo_type = /obj/item/ammo_casing/shotgun/buckshot/mining

/obj/item/storage/box/lethalshot/mining
	name = "box of hunter buckshot shells"
	desc = "A box full of hunter buckshot shells."

/obj/item/storage/box/lethalshot/mining/PopulateContents()
	for(var/i in 1 to 7)
		new /obj/item/ammo_casing/shotgun/buckshot/mining(src)

// hunter buckshot assuming this all hits it's decent dmg. should be higher dps than hunter shot ideally

/obj/item/ammo_casing/shotgun/buckshot/mining
	name = "hunter buckshot shell"
	desc = "A 12 gauge buckshot shell built to do as much damage as possible to the flesh of beasts."
	projectile_type = /obj/projectile/bullet/pellet/shotgun_buckshot/mining
	variance = 35 // this is significantly more inaccurate to encourage you to get up close (why was the default so high, anyway?)

/datum/design/hunter_buckshot
	name = "Hunter Buckshot Shell (Lethal)"
	id = "hunter_buckshot"
	build_type = AUTOLATHE
	materials = list(/datum/material/iron = SMALL_MATERIAL_AMOUNT * 3)
	build_path = /obj/item/ammo_casing/shotgun/buckshot/mining
	category = list(
		RND_CATEGORY_INITIAL,
		RND_CATEGORY_WEAPONS + RND_SUBCATEGORY_WEAPONS_AMMO,
	)

/obj/projectile/bullet/pellet/shotgun_buckshot/mining
	name = "hunter buckshot pellet"
	damage = 3

/obj/projectile/bullet/pellet/shotgun_buckshot/mining/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/bane, mob_biotypes = MOB_BEAST|MOB_MINING, damage_multiplier = 7, requires_combat_mode = FALSE)



