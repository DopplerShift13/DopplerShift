#define RESKIN_LINEN "Linen"

/obj/item/storage/bag/plants/setup_reskins()
	AddComponent(/datum/component/reskinable_item, /datum/atom_skin/plant_bag)

/datum/atom_skin/plant_bag
	abstract_type = /datum/atom_skin/plant_bag
	change_base_icon_state = TRUE
	change_worn_icon_state = TRUE

/datum/atom_skin/plant_bag/original
	preview_name = "Original"
	new_icon = 'icons/obj/service/hydroponics/equipment.dmi'
	new_icon_state = "plantbag"
	new_worn_icon = 'icons/mob/clothing/belt.dmi'
	new_worn_icon_state = "plantbag"

/datum/atom_skin/plant_bag/linen
	preview_name = "Linen"
	new_icon = 'modular_doppler/hearthkin/primitive_cooking_additions/icons/plant_bag.dmi'
	new_icon_state = "plantbag_primitive"
	new_worn_icon = 'modular_doppler/hearthkin/primitive_cooking_additions/icons/plant_bag_worn.dmi'
	new_worn_icon_state = "plantbag_primitive"

/// A helper for the primitive variant, for mappers.
/obj/item/storage/bag/plants/primitive
	icon = 'modular_doppler/hearthkin/primitive_cooking_additions/icons/plant_bag.dmi'
	icon_state = "plantbag_primitive"
	worn_icon = 'modular_doppler/hearthkin/primitive_cooking_additions/icons/plant_bag_worn.dmi'
	worn_icon_state = "plantbag_primitive"

/obj/item/storage/bag/plants/primitive/setup_reskins()
	return

/obj/item/storage/bag/plants/portaseeder/setup_reskins()
	return

#undef RESKIN_LINEN
