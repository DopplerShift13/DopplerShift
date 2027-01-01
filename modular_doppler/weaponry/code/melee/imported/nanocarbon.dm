//imported as in "not particularly cultural, but not easy to make locally either"
//i'd bet pretty much everywhere with a focus on weaponry could make these, provided they know the patterns
//its just a pretty big investment of infrastructure into something so. almost frivolous !

//antag nonmetallic blades (nanocarbon)
//they're extremely robust but much worse versus armor than most other antag weapons
/datum/armor/item_nanocarbon_weapon
	fire = 100
	acid = 100

/obj/item/knife/nanocarbon_dagger
	name = "nanocarbon dagger"
	desc = "A lightweight, extremely sharp dagger made from a monolithic piece of fused and sintered nanocarbon alloy.\
	Its handle is wrapped in a soft polymer string, and it's finely balanced for throwing. There's not a single piece\
	of metal in this entire thing, and yet it feels solid as any dagger could. It's immaculate.\n\
	The facilities to make blades like this are astonishingly difficult to scrounge together, \
	requiring extensive heat, pressure, care, and an entrepreneurial spirit that is somehow not \
	quenched by the use of those very same facilities for ship repairs."

	icon = 'modular_doppler/weaponry/icons/obj/nanocarbon_blades.dmi'
	base_icon_state = "dagger"
	icon_state = "dagger"
	lefthand_file = 'modular_doppler/weaponry/icons/mob/inhands/nanocarbon_lefthand.dmi'
	righthand_file = 'modular_doppler/weaponry/icons/mob/inhands/nanocarbon_righthand.dmi'
	inhand_icon_state = "dagger"
	worn_icon = 'modular_doppler/weaponry/icons/mob/worn/nanocarbon_worn.dmi'
	worn_icon_state = "dagger"
	icon_angle = -180

	w_class = WEIGHT_CLASS_SMALL
	slot_flags = ITEM_SLOT_MASK | ITEM_SLOT_BELT | ITEM_SLOT_SUITSTORE

	//this thing will fuck you up
	force = 22
	throwforce = 30
	wound_bonus = 5			//rip and tear
	exposed_wound_bonus = 20	//until it is done
	armour_penetration = 10
	block_chance = 4 			//it's not very good at blocking but you can certainly try to parry with it
	demolition_mod = 0.25		//it's too light

	embed_type = /datum/embedding/nanocarbon_dagger

	hitsound = 'sound/items/weapons/bladeslice.ogg'
	throw_speed = 3
	throw_range = 9

	custom_materials = list(/datum/material/nanocarbon = SHEET_MATERIAL_AMOUNT * 4)
	armor_type = /datum/armor/item_nanocarbon_weapon
	resistance_flags = FIRE_PROOF | ACID_PROOF
	attack_verb_continuous = list("cuts", "lacerates", "chops", "slashes", "rips", "tears")
	attack_verb_simple = list("cut", "lacerate", "chop", "slash", "rip", "tear")

/obj/item/knife/nanocarbon_dagger/equipped(mob/living/user, slot, initial)
	..()
	if(slot & ITEM_SLOT_MASK)
		worn_icon_state = "[base_icon_state]_mask"
		user.update_worn_mask()
	else if(slot & ITEM_SLOT_SUITSTORE)
		worn_icon_state = "[base_icon_state]_suit"
		user.update_suit_storage()
	else
		worn_icon_state = base_icon_state
		user.update_worn_belt()

/datum/embedding/nanocarbon_dagger
	pain_mult = 0.5	//it's too light to do much damage jostling. you are genuinely probably better off leaving it in because of how perfect the blade is
	impact_pain_mult = 5	//Ow
	remove_pain_mult = 9	//Bad
	rip_time = 1 SECONDS //rips out easily
	embed_chance = 65 //embed city
	fall_chance = 0.5	//i want these to feel like you can/should leave them in!
	ignore_throwspeed_threshold = TRUE


/obj/item/nanocarbon_sword
	name = "nanocarbon sword"
	desc = "A lightweight, extremely sharp sword made from a monolithic piece of fused and sintered nanocarbon alloy.\
	Its handle is wrapped in a soft polymer string and its handguard cradles your digits nicely. There's not a single \
	piece of metal in this entire thing, but it feels as sturdy as they come. It's wonderful. This'd feel great to throw.\n\
	The facilities to make blades like this are astonishingly difficult to scrounge together, \
	requiring extensive heat, pressure, care, and an entrepreneurial spirit that is somehow not \
	quenched by the use of those very same facilities for ship repairs."

	icon = 'modular_doppler/weaponry/icons/obj/nanocarbon_blades.dmi'
	base_icon_state = "sword"
	icon_state = "sword"
	inhand_x_dimension = 64
	lefthand_file = 'modular_doppler/weaponry/icons/mob/inhands/nanocarbon_lefthand_64.dmi'
	righthand_file = 'modular_doppler/weaponry/icons/mob/inhands/nanocarbon_righthand_64.dmi'
	inhand_icon_state = "sword"
	worn_icon = 'modular_doppler/weaponry/icons/mob/worn/nanocarbon_worn.dmi'
	worn_icon_state = "sword"
	icon_angle = -45

	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_BELT | ITEM_SLOT_BACK | ITEM_SLOT_SUITSTORE
	sharpness = SHARP_EDGED

	//versus unarmored targets this is a total beast
	force = 26
	throwforce = 33
	wound_bonus = 10
	exposed_wound_bonus = 20
	armour_penetration = 25
	block_chance = 22 			//worse at parrying than most
	demolition_mod = 0.25		//it's too light

	embed_type = /datum/embedding/nanocarbon_sword

	custom_materials = list(/datum/material/nanocarbon = SHEET_MATERIAL_AMOUNT * 8)
	armor_type = /datum/armor/item_nanocarbon_weapon
	resistance_flags = FIRE_PROOF | ACID_PROOF
	attack_verb_continuous = list("cuts", "lacerates", "chops", "slashes", "rips", "tears", "stabs", "perforates", "ventilates")
	attack_verb_simple = list("cut", "lacerate", "chop", "slash", "rip", "tear", "stab", "perforate", "ventilate")
	block_sound = 'sound/items/weapons/parry.ogg'


/obj/item/nanocarbon_sword/equipped(mob/living/user, slot, initial)
	..()
	if(slot & ITEM_SLOT_BACK)
		worn_icon_state = "[base_icon_state]_back"
		user.update_worn_back()
	else if(slot & ITEM_SLOT_SUITSTORE)
		worn_icon_state = "[base_icon_state]_suit"
		user.update_suit_storage()
	else
		worn_icon_state = base_icon_state
		user.update_worn_belt()

/datum/embedding/nanocarbon_sword
	pain_mult = 1	//hurts little bit
	impact_pain_mult = 7
	remove_pain_mult = 13	//you'll need it out eventually.
	rip_time = 1.5 SECONDS //rips out easily
	embed_chance = 40 	//pretty prone to it
	fall_chance = 0.5	//i want these to feel like you can/should leave them in
	ignore_throwspeed_threshold = TRUE
