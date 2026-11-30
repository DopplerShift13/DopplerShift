/datum/mod_theme/rostam
	name = "rostam"
	desc = "A suit designed during the Third Celestial Alignment, also known as coffin suits due to their peculiar exoskeleton nature."
	extended_desc = "Ah"
	default_skin = "rostam"
	armor_type = /datum/armor/mod_theme_rostam
	atom_flags = PREVENT_CONTENTS_EXPLOSION_1
	complexity_max = DEFAULT_MAX_COMPLEXITY + 5
	max_heat_protection_temperature = ARMOR_MAX_TEMP_PROTECT
	siemens_coefficient = 0
	slowdown_deployed = 0 ///I wanna make this suit slow when it's deactivated but I dunno how...
	ui_theme = "ntOS95"
	resistance_flags = FIRE_PROOF
	inbuilt_modules = list(/obj/item/mod/module/welding/syndicate, /obj/item/mod/module/hearing_protection)
	allowed_suit_storage = list(
		/obj/item/restraints/handcuffs,
		/obj/item/assembly/flash,
		/obj/item/melee/baton,
		/obj/item/melee/energy/sword,
		/obj/item/shield/energy,
	)
	variants = list(
		"rostam" = list(
			MOD_ICON_OVERRIDE = 'modular_doppler/thirdca/icons/mod_rostam_worn.dmi',
			MOD_WORN_ICON_OVERRIDE = 'modular_doppler/thirdca/icons/mod_rostam_worn.dmi',
			/obj/item/clothing/head/mod = list(
				UNSEALED_LAYER = NECK_LAYER,
				UNSEALED_CLOTHING = THICKMATERIAL|STOPSPRESSUREDAMAGE|HEADINTERNALS,
				SEALED_CLOTHING = THICKMATERIAL|STOPSPRESSUREDAMAGE|HEADINTERNALS,
				UNSEALED_INVISIBILITY = HIDEMASK|HIDEEARS|HIDEEYES|HIDEFACE|HIDEHAIR|HIDESNOUT,
				SEALED_INVISIBILITY = HIDEMASK|HIDEEARS|HIDEEYES|HIDEFACE|HIDEHAIR|HIDESNOUT,
				SEALED_COVER = HEADCOVERSMOUTH|HEADCOVERSEYES|PEPPERPROOF,
				UNSEALED_MESSAGE = HELMET_UNSEAL_MESSAGE,
				SEALED_MESSAGE = HELMET_SEAL_MESSAGE,
			),
			/obj/item/clothing/suit/mod = list(
				UNSEALED_CLOTHING = THICKMATERIAL|STOPSPRESSUREDAMAGE,
				SEALED_CLOTHING = STOPSPRESSUREDAMAGE,
				SEALED_INVISIBILITY = HIDEJUMPSUIT,
				UNSEALED_MESSAGE = CHESTPLATE_UNSEAL_MESSAGE,
				SEALED_MESSAGE = CHESTPLATE_SEAL_MESSAGE,
			),
			/obj/item/clothing/gloves/mod = list(
				UNSEALED_CLOTHING = THICKMATERIAL|STOPSPRESSUREDAMAGE,
				SEALED_CLOTHING = STOPSPRESSUREDAMAGE,
				CAN_OVERSLOT = TRUE,
				UNSEALED_MESSAGE = GAUNTLET_UNSEAL_MESSAGE,
				SEALED_MESSAGE = GAUNTLET_SEAL_MESSAGE,
			),
			/obj/item/clothing/shoes/mod = list(
				UNSEALED_CLOTHING = THICKMATERIAL|STOPSPRESSUREDAMAGE,
				SEALED_CLOTHING = STOPSPRESSUREDAMAGE,
				CAN_OVERSLOT = TRUE,
				UNSEALED_MESSAGE = BOOT_UNSEAL_MESSAGE,
				SEALED_MESSAGE = BOOT_SEAL_MESSAGE,
			),
		),
	)

/datum/armor/mod_theme_rostam
	melee = 40
	bullet = 50
	laser = 30
	energy = 30
	bomb = 35
	bio = 100
	fire = 50
	acid = 90
	wound = 25

//Unique Module
/obj/item/mod/module/flashlight/one
	overlay_icon_file = 'modular_doppler/thirdca/icons/mod_rostam_worn.dmi'
	light_range = 3
	overlay_state_inactive = "module_onelight"
	custom = TRUE

/obj/item/mod/module/flashlight/one/generate_worn_overlay(obj/item/source, mutable_appearance/standing)
	. = ..()
	if(!active)
		return
	var/mutable_appearance/light_icon = mutable_appearance(overlay_icon_file, "module_onelight_on", layer = standing.layer + 0.2, appearance_flags = RESET_COLOR)
	light_icon.color = light_color
	. += light_icon

///To anyone it may regard, I was inspired by the Solarian Alliance hardsuit from Aurora Station xoxoxoxo
