/*
* Present a valuable item at the Chapel's Altar
*/
/datum/ceremonial_objective/offering
	abstract_type = /datum/ceremonial_objective/offering

	/// Altars this objective listens to for item interactions.
	var/list/obj/structure/altar/of_gods/registered_altars = list()

/// Track the objective by adding an attackby tracker to all altars.
/datum/ceremonial_objective/offering/New(datum/power/theologist/ceremony/new_ceremony_power)
	. = ..()
	for(var/obj/structure/altar/of_gods/altar as anything in GLOB.chaplain_altars)
		if(!ceremony_power?.is_inside_chapel(altar))
			continue
		RegisterSignal(altar, COMSIG_ATOM_ATTACKBY, PROC_REF(on_altar_item_used))
		registered_altars += altar

/// Removes lingering signalers.
/datum/ceremonial_objective/offering/Destroy()
	for(var/obj/structure/altar/of_gods/altar as anything in registered_altars)
		UnregisterSignal(altar, COMSIG_ATOM_ATTACKBY)
	return ..()

/// Checks whether an item fulfills this offering's requirements.
/datum/ceremonial_objective/offering/proc/is_valid_offering(obj/item/offered_item)
	return FALSE

/// Completes this objective and consumes the offering when its mob uses a valid item on a Chapel altar.
/datum/ceremonial_objective/offering/proc/on_altar_item_used(obj/structure/altar/of_gods/source, obj/item/offered_item, mob/living/user, list/modifiers)
	SIGNAL_HANDLER

	if(completed || user != holder || !ceremony_power?.is_inside_chapel(source))
		return
	if(is_valid_offering(offered_item) && complete())
		qdel(offered_item)

/// ==================================
/// 		OBJECTIVES
/// ==================================

/*
* Offer several paychecks worth of wealth.
*/
/datum/ceremonial_objective/offering/wealth
	name = "Tithe"

	/// The credit value the offering must meet or exceed. The default value is only used if the owner does not have a paycheck.
	var/required_credits = 100
	/// How many paychecks worth must we pay?
	var/paycheck_mult = 5
	/// How much must people with the Rich powers pay (proportional to how much their power gives, in fractions).
	var/tax_the_rich = 0.3

/// Determines how much tithe we need to pay.
/datum/ceremonial_objective/offering/wealth/New(datum/power/theologist/ceremony/new_ceremony_power)
	. = ..()
	var/datum/job/holder_job = holder?.mind?.assigned_role

	// Mark 12:41-44
	// “Truly I tell you, this poor widow has put more into the treasury than all the others. They all gave out of their wealth; but she, out of her poverty, put in everything—all she had to live on.”
	// This is to say: the richer you are, the more you must pay for it to mean something.

	// If you have a paycheck, scale it off of that.
	if(holder_job?.paycheck)
		required_credits = holder_job?.paycheck * paycheck_mult

	// Having the rich power makes it cost more proportionally.
	// [insert gif of Homer poking Mr Burns with the money basket]
	var/datum/power/irregular/rich/rich_power = holder?.get_power(/datum/power/irregular/rich)
	if(rich_power)
		required_credits += rich_power.riches * tax_the_rich
		var/datum/power/irregular/filthy_rich/stinking_rich_power = holder?.get_power(/datum/power/irregular/filthy_rich)
		if(stinking_rich_power)
			required_credits += stinking_rich_power.riches * tax_the_rich

	description = "Offer [required_credits] credits or more at the Chapel altar."

/datum/ceremonial_objective/offering/wealth/is_valid_offering(obj/item/offered_item)
	return offered_item.get_item_credit_value() >= required_credits

/*
* Offer a forged item made out of silver.
*/
/datum/ceremonial_objective/offering/silver_weapon
	name = "Silver Weapon"
	/// The forged weapon type required for this offering.
	var/obj/item/required_weapon_type
	/// The material required for the forged weapon.
	var/datum/material/required_material_type = /datum/material/silver

/// Have to be big into holy silver
/datum/ceremonial_objective/offering/silver_weapon/eligible()
	return holder.get_power(/datum/power/theologist/holy_silver)

/// Selects a forged weapon type
/datum/ceremonial_objective/offering/silver_weapon/New(datum/power/theologist/ceremony/new_ceremony_power)
	. = ..()
	required_weapon_type = pick(subtypesof(/obj/item/forging/reagent_weapon))
	description = "Offer a [initial(required_material_type.name)] [initial(required_weapon_type.name)] at the Chapel altar."

/// Returns whether an item is the selected forged weapon made from the right material.
/datum/ceremonial_objective/offering/silver_weapon/is_valid_offering(obj/item/offered_item)
	if(!istype(offered_item, required_weapon_type))
		return FALSE
	return offered_item.custom_materials?[GET_MATERIAL_REF(required_material_type)]
