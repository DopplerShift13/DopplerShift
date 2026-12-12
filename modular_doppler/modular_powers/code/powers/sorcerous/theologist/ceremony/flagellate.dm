/*
*	Hurt yourself. This one's a bit more morbid and requires flagellation. Scales higher if you have the self heal from burden revered.
*/

/datum/ceremonial_objective/flagellate
	name = "Flagellate"

	/// How much damage you must take from yourself to complete the objective
	var/damage_requirement = 100
	/// How much damage you have done to yourself
	var/damage_taken
	/// How much extra damage you need to do to yourself if you have the self-heal from Burden Revered?
	var/damage_extra_requirement = 60

/// You have to have the titular power.
/datum/ceremonial_objective/flagellate/eligible()
	return holder.get_power(/datum/power/theologist/flagellant)

/datum/ceremonial_objective/flagellate/get_progress_text()
	return "Damage dealt to self: [round(damage_taken)]"

/// Registers the global death listener used to identify eligible sacrifices.
/datum/ceremonial_objective/flagellate/New(datum/power/theologist/ceremony/new_ceremony_power)
	. = ..()
	RegisterSignal(holder, COMSIG_MOB_APPLY_DAMAGE, PROC_REF(on_item_harm))
	RegisterSignal(holder, COMSIG_HUMAN_GOT_PUNCHED, PROC_REF(on_unarmed_harm))
	description = "Hurt yourself for a total of [damage_requirement] damage."

	/// If you have the self heal from burden revered this would be a tad too easy. Gotta spice it up a lil bit
	if(holder.get_power(/datum/power/theologist/revered_self_heal))
		damage_requirement += damage_extra_requirement

/// Removes the listener from this objective if its still there.
/datum/ceremonial_objective/flagellate/Destroy()
	if(!completed)
		UnregisterSignal(holder, list(COMSIG_MOB_APPLY_DAMAGE, COMSIG_HUMAN_GOT_PUNCHED))
	return ..()

/// Checks for self-harm with an item.
/datum/ceremonial_objective/flagellate/proc/on_item_harm(datum/source, damage, damage_type, bodypart, blocked, wound_bonus, exposed_wound_bonus, sharpness, attack_direction, attacking_item)
	SIGNAL_HANDLER
	if(!isitem(attacking_item))
		return
	if(get_attack_source_mob(attacking_item) != holder)
		return
	damage_taken += damage

	/// checks completion
	if(damage_taken >= damage_requirement)
		complete_and_unregister()

/// Checks for self-harm with some unarmed method (e.g punches, bites, etc.), since mob_apply_damage can't actually tell the source of an unarmed attack.
/datum/ceremonial_objective/flagellate/proc/on_unarmed_harm(datum/source, mob/living/carbon/human/attacker, damage, attack_type, obj/item/bodypart/affecting, final_armor_block, kicking, limb_sharpness)
	SIGNAL_HANDLER
	if(attacker != holder || !ishuman(holder))
		return

	/// We need to calc the would-be damage mitigation to know how much we would actually be taking from hurting ourselves..
	var/mob/living/carbon/human/human_holder = holder
	var/total_block = final_armor_block + human_holder.physiology?.damage_resistance + human_holder.dna?.species?.damage_modifier
	var/damage_amount = damage * ((100 - total_block) / 100)
	damage_amount *= human_holder.get_incoming_damage_modifier(damage_amount, attack_type, affecting, limb_sharpness, get_dir(attacker, human_holder))

	damage_taken += damage_amount
	/// checks completion
	if(damage_taken >= damage_requirement)
		complete_and_unregister()

/// Basically tidy up after ourselves and complete the objective
/datum/ceremonial_objective/flagellate/proc/complete_and_unregister()
	if(complete())
		UnregisterSignal(holder, list(COMSIG_MOB_APPLY_DAMAGE, COMSIG_HUMAN_GOT_PUNCHED))

/// Shamelessly copied from flagellate
/// Returns the mob's attacker based on what htey were hit by
/datum/ceremonial_objective/flagellate/proc/get_attack_source_mob(atom/hit_by)
	if(ismob(hit_by))
		return hit_by
	if(istype(hit_by, /obj/projectile))
		var/obj/projectile/projectile = hit_by
		if(ismob(projectile.firer))
			return projectile.firer
		return null
	if(istype(hit_by, /obj/item))
		var/obj/item/item = hit_by
		if(ismob(item.loc))
			return item.loc
	return null
