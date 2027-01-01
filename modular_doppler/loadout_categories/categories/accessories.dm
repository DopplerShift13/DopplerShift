// Where?? Did the accessories tab go ??

/datum/loadout_item/accessory/ear_tag
	name = "Ear Tag"
	item_path = /obj/item/clothing/accessory/ear_tag
	tag_examine_description = TRUE

/datum/loadout_item/accessory/ear_tag/get_item_information()
	. = ..()
	.[FA_ICON_CIRCLE_EXCLAMATION] = "Customizable tag contents!"

/datum/loadout_item/accessory/ear_tag/on_equip_item(obj/item/equipped_item, list/item_details, mob/living/carbon/human/equipper, datum/outfit/outfit, visuals_only = FALSE)
	. = ..()
	if(visuals_only)
		return
	var/obj/item/clothing/accessory/ear_tag/our_tag = equipped_item
	var/prefs_label = item_details?[INFO_TAG_TEXT]
	our_tag.display = prefs_label ? prefs_label : null

/datum/loadout_item/accessory/vaporizer
	name = "Hydro-Vaporizer"
	item_path = /obj/item/clothing/accessory/vaporizer //Needing the item for breathing already puts it in your inventory, but people might want it for other stuff

/datum/loadout_item/accessory/deaf_pin
	name = "Deaf Personnel Pin"
	item_path = /obj/item/clothing/accessory/deaf_pin

/datum/loadout_item/accessory/dogtags
	name = "Dog Tags"
	item_path = /obj/item/clothing/accessory/dogtag
