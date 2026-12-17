/obj/item/melee/tchotchke_canesword
	name = "\improper Tchotchkean canesword"
	desc = "A fine blade normally encased within a gilded, rune-etched wooden cane-scabbard. Developed \
		alongside magical military technologies for civilian use, these caneswords are oft carried by novice mages and \
		thaumaturges alike as both a fashion statement and a means of defense for both those with and without the gift."
	icon = 'modular_doppler/species_clothes/icons/tchotchke/gear.dmi'
	icon_state = "canesword"
	worn_icon = 'modular_doppler/species_clothes/icons/tchotchke/gear_worn.dmi'	//shouldnt be a worn icon for this. but we have backup
	worn_icon_state = "cane"
	lefthand_file = 'modular_doppler/species_clothes/icons/tchotchke/lefthand_64.dmi'
	righthand_file = 'modular_doppler/species_clothes/icons/tchotchke/righthand_64.dmi'
	inhand_icon_state = "canesword"
	inhand_x_dimension = 64
	icon_angle = -45
	hitsound = 'sound/items/weapons/rapierhit.ogg'
	block_sound = 'sound/items/weapons/parry.ogg'
	obj_flags = CONDUCTS_ELECTRICITY
	sharpness = SHARP_EDGED
	w_class = WEIGHT_CLASS_BULKY
	obj_flags = UNIQUE_RENAME
	tool_behaviour = TOOL_KNIFE
	toolspeed = 1.5
	force = 15
	throwforce = 16		//it's slightly more viable aura with returning
	armour_penetration = 25
	block_chance = 18
	wound_bonus = 0
	exposed_wound_bonus = 10
	demolition_mod = 0.75
	attack_verb_continuous = list("slashes", "slices", "cuts", "stabs", "pierces", "perforates", "ventilates",)
	attack_verb_simple = list("slash", "slice", "cut", "stab", "pierce", "perforate", "ventilate",)
	var/belt_suffix = "_full"
	affinity = 3

//it's a belt for an amazing reason
/obj/item/storage/belt/tchotchkean_cane
	name = "canesword scabbard"
	desc = "A fine wooden scabbard engraved with runes and gilded with a tasteful amount of brass. \
	Conveniently, there is a small loop that allows it to be mounted to a belt."
	icon = 'modular_doppler/species_clothes/icons/tchotchke/gear.dmi'
	icon_state = "canescabbard"
	worn_icon = 'modular_doppler/species_clothes/icons/tchotchke/gear_worn.dmi'
	worn_icon_state = "canescabbard"
	lefthand_file = 'modular_doppler/species_clothes/icons/tchotchke/lefthand.dmi'
	righthand_file = 'modular_doppler/species_clothes/icons/tchotchke/righthand.dmi'
	inhand_icon_state = "canescabbard"
	w_class = WEIGHT_CLASS_BULKY
	obj_flags = UNIQUE_RENAME
	interaction_flags_click = parent_type::interaction_flags_click | NEED_DEXTERITY | NEED_HANDS
	storage_type = /datum/storage/tchotchkean_cane
	//hitting someone with a cane will hurt
	icon_angle = -45
	block_sound = 'sound/items/weapons/block_shield.ogg'	//it's not metal
	attack_verb_continuous = list("thrashes", "cracks", "whacks", "bludgeons",)
	attack_verb_simple = list("thrash", "crack", "whack", "bludgeon",)
	force = 9 			//imagine dual wielding the cane with the sword
	throwforce = 9
	block_chance = 5	//aura
	affinity = 4

/obj/item/storage/belt/tchotchkean_cane/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/update_icon_updates_onmob)

/obj/item/storage/belt/tchotchkean_cane/examine(mob/user)
	. = ..()
	if(length(contents))
		. += span_notice("Alt-click it to quickly draw the blade.")
	. += span_notice("This item can be used to support your weight, preventing limping from any broken bones on your legs you may have.")

/obj/item/storage/belt/tchotchkean_cane/click_alt(mob/user)
	if(length(contents))
		var/obj/item/sword = contents[1]
		user.visible_message(span_notice("[user] takes [sword] out of [src]."), span_notice("You take [sword] out of [src]."))
		user.put_in_hands(sword)
		playsound(user, 'sound/items/sheath.ogg', 50, TRUE)
		update_appearance()
	else
		balloon_alert(user, "it's empty!")
	return CLICK_ACTION_SUCCESS

/obj/item/storage/belt/tchotchkean_cane/update_icon_state()
	icon_state = initial(icon_state)
	worn_icon_state = initial(worn_icon_state)
	inhand_icon_state = initial(inhand_icon_state)
	for(var/obj/item/melee/tchotchke_canesword/belt_content in contents)
		if(belt_content)
			icon_state += belt_content.belt_suffix
			worn_icon_state += belt_content.belt_suffix
			inhand_icon_state += belt_content.belt_suffix
			break
	return ..()

/obj/item/storage/belt/tchotchkean_cane/PopulateContents()
	new /obj/item/melee/tchotchke_canesword(src)
	update_appearance()


/datum/storage/tchotchkean_cane
	max_slots = 1
	do_rustle = FALSE
	max_specific_storage = WEIGHT_CLASS_BULKY
	click_alt_open = FALSE

/datum/storage/tchotchkean_cane/New(atom/parent, max_slots, max_specific_storage, max_total_storage)
	. = ..()
	set_holdable(/obj/item/melee/tchotchke_canesword)

//cane procs
/obj/item/storage/belt/tchotchkean_cane/equipped(mob/living/user, slot, initial)
	..()
	if(!(slot & ITEM_SLOT_HANDS))
		movement_support_del(user)
		//this SUCKS. but it works!
		var/obj/item/hand_test = user.get_active_held_item()
		if (hand_test != null)
			hand_test.equipped(user, ITEM_SLOT_HANDS)
		hand_test = user.get_inactive_held_item()
		if (hand_test != null)
			hand_test.equipped(user, ITEM_SLOT_HANDS)
		return
	movement_support_add(user)

/obj/item/storage/belt/tchotchkean_cane/dropped(mob/living/user, silent = FALSE)
	. = ..()
	movement_support_del(user)

/obj/item/storage/belt/tchotchkean_cane/proc/movement_support_add(mob/living/user)
	RegisterSignal(user, COMSIG_CARBON_LIMPING, PROC_REF(handle_limping))
	return TRUE

/obj/item/storage/belt/tchotchkean_cane/proc/movement_support_del(mob/living/user)
	UnregisterSignal(user, list(COMSIG_CARBON_LIMPING))
	return TRUE

/obj/item/storage/belt/tchotchkean_cane/proc/handle_limping(mob/living/user)
	SIGNAL_HANDLER
	return COMPONENT_CANCEL_LIMP
