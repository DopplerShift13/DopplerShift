/*
	You passively heal. Wow.
*/
/datum/power/aberrant/healing_factor
	name = "Healing Factor"
	desc = "Your physical injuries heal without assistance. You heal 0.2 damage per second, randomly split between brute and burn damage while not in critical condition. Wounds such as bleeding still require medical treatment.\
	\nThe more this power heals, the hungrier you become: every 4 health healed amounts to a trivial amount of hunger.\
	\nYou can also actively regrow a missing limb at the cost of a moderate amount of hunger and some blood."
	security_record_text = "Subject passively regenerates any injuries they sustain, and can regrow lost limbs."
	action_path = /datum/action/cooldown/power/aberrant/regrow_limb
	value = 4
	power_flags = POWER_HUMAN_ONLY | POWER_PROCESSES
	required_powers = list(/datum/power/aberrant_root/monstrous)
	magic_flags = NONE // non-magical

	menu_icon = 'icons/mob/actions/actions_changeling.dmi'
	menu_icon_state = "fleshmend"

	/// how much we heal per second
	var/healing = 0.2
	/// How much hunger we generate for every 1 point of healing.
	var/hunger_per_healing = ABERRANT_HUNGER_TRIVIAL * 0.5

/datum/power/aberrant/healing_factor/process(seconds_per_tick)
	// Does not work if you're in crit
	if(power_holder.stat >= SOFT_CRIT)
		return

	var/heal_amt = healing * seconds_per_tick
	if(heal_amt <= 0)
		return

	// Heal the first damaged organic limb we find.
	var/mob/living/carbon/mob = power_holder
	for(var/obj/item/bodypart/bodypart in mob.get_damaged_bodyparts(1, 1, BODYTYPE_ORGANIC))
		var/damage_before = bodypart.get_damage()
		var/updated_bodypart_state = bodypart.heal_damage(heal_amt, heal_amt, required_bodytype = BODYTYPE_ORGANIC)
		var/damage_healed = max(0, damage_before - bodypart.get_damage())
		if(damage_healed > 0)
			spend_hunger(damage_healed * hunger_per_healing, mob)
		if(updated_bodypart_state)
			mob.update_damage_overlays()
		break

/// active of Healing Factor! regrows a single limb with a hefty chunk of hunger and a bit of blood
/datum/action/cooldown/power/aberrant/regrow_limb
	name = "Regrow Limb"
	desc = "Force your body to regrow a missing limb. Costs a major amount of hunger and some of your blood."
	button_icon = 'icons/mob/actions/actions_changeling.dmi'
	button_icon_state = "regenerate" //seems...appropriate enough
	cooldown_time = 30 SECONDS

	cost = ABERRANT_HUNGER_MODERATE
	use_time = 10 SECONDS
	need_hands_free = FALSE // You might be missing your arms. In fact, that's sort of the point.
	var/blood_cost = BLOOD_VOLUME_NORMAL * 0.1

/datum/action/cooldown/power/aberrant/regrow_limb/can_use(mob/living/user, atom/target) //synth+no limb catch
	. = ..()
	if(!.)
		return FALSE
	if((user.mob_biotypes & MOB_ROBOTIC) || isandroid(user))
		owner.balloon_alert(user, "body is synthetic!")
		return FALSE
	if(!length(get_regrowable_limbs(user)))
		owner.balloon_alert(user, "no missing limbs!")
		return FALSE
	return TRUE

/datum/action/cooldown/power/aberrant/regrow_limb/do_use_time(mob/living/user, atom/target)
	user.visible_message(
		span_warning("[user]'s body begins to twist unnaturaly as an iron smell haunts the air..."),
		span_notice("Plasticity and internal migration; coelemic vessels flood with iron and adenosine triphosphates."),
	)
	return ..()

/datum/action/cooldown/power/aberrant/regrow_limb/use_action(mob/living/user, atom/target)
	var/mob/living/carbon/carbon_user = user

	var/list/missing_limbs = get_regrowable_limbs(carbon_user)
	if(!length(missing_limbs))
		owner.balloon_alert(user, "no missing limbs!") //if your limb gets reattached by surgery mid-channel??
		return FALSE

	var/limb_zone = pick(missing_limbs)
	if(!carbon_user.regenerate_limb(limb_zone))
		owner.balloon_alert(user, "regrowth failed!") //catch-all if something else odd happens
		return FALSE

	// remove blood for the limb, and add a splatter
	if(carbon_user.blood_volume)
		carbon_user.blood_volume = max(carbon_user.blood_volume - blood_cost, 0)
	carbon_user.add_splatter_floor(get_turf(carbon_user))
	carbon_user.spray_blood(pick(GLOB.alldirs), 2)
	playsound(carbon_user, 'sound/effects/goresplat.ogg', 50, TRUE)

	var/obj/item/bodypart/new_limb = carbon_user.get_bodypart(limb_zone)
	carbon_user.visible_message(
		span_danger("[carbon_user]'s [new_limb.plaintext_zone] bursts out of [carbon_user.p_their()] stump in a shower of blood!"),
		span_userdanger("Your [new_limb.plaintext_zone] tears its way back out of your body in a shower of blood!"),
	)
	// forceclear scream checks and then scream. AHH!!- this is a rare event, so it won't really spam
	TIMER_COOLDOWN_END(carbon_user, /datum/emote/living/scream)
	TIMER_COOLDOWN_END(carbon_user, "general_emote_audio_cooldown")
	carbon_user.emote("scream", forced = TRUE)
	return TRUE

/// Returns the actual list of limbs our blorbo is missing
/datum/action/cooldown/power/aberrant/regrow_limb/proc/get_regrowable_limbs(mob/living/user)
	if(!iscarbon(user))
		return list()
	var/mob/living/carbon/carbon_user = user
	return carbon_user.get_missing_limbs() & GLOB.limb_zones
