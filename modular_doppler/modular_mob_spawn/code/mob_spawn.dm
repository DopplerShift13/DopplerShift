/obj/effect/mob_spawn/ghost_role
	/// List of ghost role restricted species
	var/list/restricted_species = list()

/// Check that the mob being spawned matches the ghost role's species requirements, if any.
/obj/effect/mob_spawn/ghost_role/proc/validate_species(mob/target)
	if(restricted_species.len  && !(target?.client?.prefs?.read_preference(/datum/preference/choiced/species) in restricted_species))
		var/text = "Current loaded character doesn't match required species: "
		var/i = 1
		for(var/datum/species/iterated_species as anything in restricted_species)
			text += "[iterated_species.name]"
			if(i < restricted_species.len)
				text += ", "
			i++
		tgui_alert(target, text)
		return FALSE

// regenerate the appearance at the end of create()
// as safety to make sure the correct appearance is applied
/obj/effect/mob_spawn/ghost_role/human/create(mob/mob_possessor, newname)
	. = ..()
	var/mob/living/carbon/human/spawned_mob = .(mob_possessor, newname)
	// Doing a full organ regeneration here wipes organ-based augments that were just granted on spawn by powers.
	spawned_mob?.dna.species.regenerate_organs(spawned_mob, replace_current = FALSE, visual_only = TRUE)
