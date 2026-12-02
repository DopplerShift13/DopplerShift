/datum/power/theologist
	name = "Theologist Power"
	desc = "We used to call it spells but lets be real here we ditched the spell code for our own snowflake action-code a while ago. The spells system hasn't called in years; its time to let her go. \
	Also tell a developer you're seeing this when you read this; this isn't meant for your eyes. Shoo!"

	archetype = POWER_ARCHETYPE_SORCEROUS
	path = POWER_PATH_THEOLOGIST
	priority = POWER_PRIORITY_BASIC
	magic_flags = POWER_MAGIC_STANDARD
	abstract_parent_type = /datum/power/theologist

	/// Determines if the power should also give unholy sight. Anything that interacts with unholy should have this as TRUE
	var/gives_unholy_sight = FALSE

	/// The component that handles Piety.
	var/datum/component/theologist_piety/piety_component

/datum/power/theologist/post_add()
	// Passes along unholy sight
	if(gives_unholy_sight && power_holder)
		var/has_unholy_sight = FALSE
		for(var/datum/action/action in power_holder.actions)
			if(istype(action, /datum/action/cooldown/power/theologist/unholy_sight))
				has_unholy_sight = TRUE
				break
		if(!has_unholy_sight)
			grant_action(/datum/action/cooldown/power/theologist/unholy_sight)
	ValidatePietyComponent()
	. = ..()

/// Since Theologist has both 3 roots and a persistent resource system, we use a component for handling Piety
/datum/power/theologist/proc/ValidatePietyComponent()
	if(power_holder) // Prevents runtiming on start
		var/mob/living/carrier = power_holder
		piety_component = carrier.GetComponent(/datum/component/theologist_piety)
	if(!piety_component)
		return FALSE
	return piety_component

/// Validation handled in the piety component.
/datum/power/theologist/proc/adjust_piety(amount, override_cap)
	return piety_component.adjust_piety(amount, override_cap)

/// Gets the current piety of the mob.
/datum/power/theologist/proc/get_piety()
	return piety_component.piety

/// Determines whether a living mob is considered unholy by Theologist powers.
/datum/power/theologist/proc/is_unholy(mob/living/target)
	// Holymen should never be unholy.
	if(HAS_TRAIT(target, TRAIT_HOLY))
		return FALSE

	// List of mobs that are definetly unholy
	if(is_type_in_typecache(target, GLOB.unholy_mobs))
		return TRUE
	// Certain powers can deem any living creature unholy.
	if(HAS_TRAIT(target, TRAIT_DEEMED_UNHOLY))
		return TRUE
	// Being undead is VERY unholy!
	if(target.mob_biotypes & MOB_UNDEAD)
		return TRUE
	/// Anyone that has the evil trait (some quirks) or a cultist halo.
	if(HAS_TRAIT(target, TRAIT_EVIL) || HAS_TRAIT(target, TRAIT_CULT_HALO))
		return TRUE
	// At this point we cleared simple mobs so we're dropping them off.
	if(!iscarbon(target))
		return FALSE

	/// Heretic aura/robes because god forbid Heretic has a trait that shows when they have an aura.
	var/datum/antagonist/heretic/heretic_datum = target.mind?.has_antag_datum(/datum/antagonist/heretic)
	if(heretic_datum && (HAS_TRAIT(target, TRAIT_HERETIC_AURA_HIDDEN) || heretic_datum.should_show_aura()))
		return TRUE

	/// CONGRATULATIONS, YOU'RE NOT A BLASPHEMER.
	return FALSE

/// Returns whether the given atom is currently inside the Chapel.
/datum/power/theologist/proc/is_inside_chapel(atom/subject)
	return istype(get_area(subject), /area/station/service/chapel)
