/* Ranged upgrade for Lightning Smite */

/datum/power/theologist/smite/lightning_smite_ranged
	name = "Lightning Shot"
	desc = "Combusting Smite now also applies to the first projectile you fire from an imbued weapon. Hitting anything but a living target will waste the effect. \
	\nIf you are at or above 25 Piety, your shot travels instantly."

	security_record_text = "Subject can imbue projectiles they fire to become a deadly bolt of lightning."
	security_threat = POWER_THREAT_MAJOR
	value = 3

	required_powers = list(/datum/power/theologist/smite/lightning_smite)

/datum/power/theologist/smite/lightning_smite_ranged/add(client/client_source)
	. = ..()
	RegisterSignals(power_holder, list(COMSIG_MOB_POWER_ADDED, COMSIG_MOB_POWER_REMOVED), PROC_REF(on_power_list_changed))
	update_ranged_smite_access()

/datum/power/theologist/smite/lightning_smite_ranged/remove()
	UnregisterSignal(power_holder, list(COMSIG_MOB_POWER_ADDED, COMSIG_MOB_POWER_REMOVED))
	update_ranged_smite_access()
	return ..()

/// Check if we need to update the smite. We use this signaler in the event that the power is given but its prerequisite isn't yet, or someone varedits it on later.
/datum/power/theologist/smite/lightning_smite_ranged/proc/on_power_list_changed(mob/living/source, datum/power/changed_power)
	SIGNAL_HANDLER

	if(changed_power.type != type && changed_power.type != /datum/power/theologist/smite/lightning_smite)
		return
	update_ranged_smite_access()

/// Switches the ranged access depending on current state.
/datum/power/theologist/smite/lightning_smite_ranged/proc/update_ranged_smite_access()
	var/datum/power/theologist/smite/lightning_smite/lightning_smite = power_holder?.get_power(/datum/power/theologist/smite/lightning_smite)
	if(!lightning_smite)
		return
	lightning_smite.can_ranged_smite = !!power_holder?.get_power(type)
