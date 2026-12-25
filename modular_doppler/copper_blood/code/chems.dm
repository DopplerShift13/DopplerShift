/*
	Edits belows are for tizirans being poisoned by silver and being immune to lead.
*/

// Lead wouldn't poison non-iron based blood.
/datum/reagent/lead/on_mob_life(mob/living/carbon/victim)
	var/datum/blood_type/blood_type = victim.get_bloodtype()
	if(blood_type?.restoration_chem != /datum/reagent/iron)
		return
	return ..()

// Silver however would poison copper based blood.
/datum/reagent/silver/on_mob_life(mob/living/carbon/affected_mob, seconds_per_tick, times_fired)
	. = ..()
	var/datum/blood_type/blood_type = affected_mob.get_bloodtype()
	if(blood_type?.restoration_chem == /datum/reagent/copper)
		if(!HAS_TRAIT(affected_mob, TRAIT_NOBREATH))
			affected_mob.adjustOxyLoss(3 * REM * seconds_per_tick, FALSE, required_biotype = affected_biotype, required_respiration_type = affected_respiration_type)
			affected_mob.losebreath += 1 * REM * seconds_per_tick
			. = UPDATE_MOB_HEALTH
			if(prob(10))
				to_chat(affected_mob, span_danger("You're finding it incredibly hard to breathe!"))

// Silver-based medicine that would poison tizirans.
/datum/reagent/medicine/c2/lenturi/on_mob_life(mob/living/carbon/affected_mob, seconds_per_tick, times_fired)
	var/datum/blood_type/blood_type = affected_mob.get_bloodtype()
	if(blood_type?.restoration_chem == /datum/reagent/copper)
		if(!HAS_TRAIT(affected_mob, TRAIT_NOBREATH))
			affected_mob.adjustOxyLoss(3 * REM * seconds_per_tick, FALSE, required_biotype = affected_biotype, required_respiration_type = affected_respiration_type)
			affected_mob.losebreath += 1 * REM * seconds_per_tick
			. = UPDATE_MOB_HEALTH
			if(prob(10))
				to_chat(affected_mob, span_danger("You're finding it incredibly hard to breathe!"))
	return ..()

// See above.
/datum/reagent/toxin/formaldehyde/on_mob_life(mob/living/carbon/affected_mob, seconds_per_tick, times_fired)
	var/datum/blood_type/blood_type = affected_mob.get_bloodtype()
	if(blood_type?.restoration_chem == /datum/reagent/copper)
		if(!HAS_TRAIT(affected_mob, TRAIT_NOBREATH))
			affected_mob.adjustOxyLoss(3 * REM * seconds_per_tick, FALSE, required_biotype = affected_biotype, required_respiration_type = affected_respiration_type)
			affected_mob.losebreath += 1 * REM * seconds_per_tick
			. = UPDATE_MOB_HEALTH
			if(prob(10))
				to_chat(affected_mob, span_danger("You're finding it incredibly hard to breathe!"))
	return ..()

// Silver drink is also bad for tizirans.
/datum/reagent/consumable/ethanol/patron/on_mob_life(mob/living/carbon/affected_mob, seconds_per_tick, times_fired)
	var/datum/blood_type/blood_type = affected_mob.get_bloodtype()
	if(blood_type?.restoration_chem == /datum/reagent/copper)
		if(!HAS_TRAIT(affected_mob, TRAIT_NOBREATH))
			affected_mob.adjustOxyLoss(3 * REM * seconds_per_tick, FALSE, required_biotype = affected_biotype, required_respiration_type = affected_respiration_type)
			affected_mob.losebreath += 1 * REM * seconds_per_tick
			. = UPDATE_MOB_HEALTH
			if(prob(10))
				to_chat(affected_mob, span_danger("You're finding it incredibly hard to breathe!"))
	return ..()
