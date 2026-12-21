/obj/item/clothing/glasses/techno_visor
	name = "techno-visor"
	desc = "A complicated, curved visor with a network of cameras that allow vision through it. \
		Has the unique ability to consume the traits of specialized huds and glasses it touches, \
		becoming like the much lamer piece of eyewear it just destroyed. Surely it's fine to have this \
		so close to your eyes."
	icon = 'modular_doppler/super_glasses/icons/visors.dmi'
	icon_state = "black"
	worn_icon = 'modular_doppler/super_glasses/icons/worn/visors.dmi'
	supported_bodyshapes = null
	bodyshape_icon_files = null
	worn_icon_state = "black"
	obj_flags = UNIQUE_RENAME

/obj/item/clothing/glasses/techno_visor/setup_reskins()
	AddComponent(/obj/item/clothing/glasses/techno_visor, /datum/atom_skin/technovisor, TRUE)

/datum/atom_skin/technovisor
	abstract_type = /datum/atom_skin/technovisor
	change_base_icon_state = TRUE
	change_worn_icon_state = TRUE

/datum/atom_skin/technovisor/tactical_black
	preview_name = "Tactical Black"
	new_icon_state = "black"
	new_worn_icon_state = "black"

/datum/atom_skin/technovisor/shiny_steel
	preview_name = "Shiny Steel"
	new_icon_state = "shiny"
	new_worn_icon_state = "shiny"

/datum/atom_skin/technovisor/polished_copper
	preview_name = "Polished Copper"
	new_icon_state = "copper"
	new_worn_icon_state = "copper"

/datum/atom_skin/technovisor/display_green
	preview_name = "Display Green"
	new_icon_state = "green"
	new_worn_icon_state = "green"

/datum/atom_skin/technovisor/vintage_computer
	preview_name = "Vintage Computer"
	new_icon_state = "vintage"
	new_worn_icon_state = "vintage"

/datum/atom_skin/technovisor/violent_red
	preview_name = "Violent Red"
	new_icon_state = "violent"
	new_worn_icon_state = "violent"

/obj/item/clothing/glasses/techno_visor/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/glasses_stats_thief)

/obj/item/clothing/glasses/techno_visor/change_glass_color(new_color_type)
	if(glass_colour_type)
		RemoveElement(/datum/element/wearable_client_colour, glass_colour_type, ITEM_SLOT_EYES, forced = forced_glass_color, comsig_toggle = COMSIG_CLICK_CTRL)
	glass_colour_type = new_color_type
	if(glass_colour_type)
		AddElement(/datum/element/wearable_client_colour, glass_colour_type, ITEM_SLOT_EYES, forced = forced_glass_color, comsig_toggle = COMSIG_CLICK_CTRL)

/obj/item/clothing/glasses/welding/tech
	name = "anti-flash tech visor"
	desc = "Protects the eyes from bright flashes, as well as having to look your patients in the eyes."
	icon = 'modular_doppler/super_glasses/icons/visors.dmi'
	icon_state = "techweld"
	worn_icon = 'modular_doppler/super_glasses/icons/worn/visors.dmi'
	inhand_icon_state = "welding-g"
	supported_bodyshapes = null
	bodyshape_icon_files = null
	glass_colour_type = /datum/client_colour/glass_colour/orange
	slot_flags = ITEM_SLOT_EYES | ITEM_SLOT_HEAD
	layer = ABOVE_BODY_FRONT_HEAD_LAYER

/obj/item/clothing/glasses/welding/tech/visor_toggling()
	. = ..()
	alternate_worn_layer = ABOVE_BODY_FRONT_HEAD_LAYER
