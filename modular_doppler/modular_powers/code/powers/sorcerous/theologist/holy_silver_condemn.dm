/* Silver weapons work better with condemn!
*/
/datum/power/theologist/holy_silver_condemn
	name = "Condemning Silver"
	desc = "Your silvered weapons serve to extend your holy decree.\
	\nThe bonus damage from Holy Silver now also applies Condemnation equal to the full amount of damage it would deal, before any modifiers are applied.\
	\n(This amount bypasses Condemn's normal damage to Condemnation ratio)"
	security_record_text = "Subject weakens targets when striking them with a silver weapon."
	security_threat = POWER_THREAT_MAJOR
	value = 2

	required_powers = list(/datum/power/theologist/holy_silver, /datum/power/theologist/root/condemned)

	/// The silver power we're attached to
	var/datum/power/theologist/holy_silver/silver_power

/datum/power/theologist/holy_silver_condemn/post_add()
	. = ..()
	RegisterSignal(power_holder, COMSIG_HOLY_SILVER_BONUS_DAMAGE, PROC_REF(on_silver_damage_applied))

/// Applies more condemnation on silver weapon attacks.
/datum/power/theologist/holy_silver_condemn/proc/on_silver_damage_applied(mob/living/attacker, mob/living/target, amount, obj/item/silver_weapon, list/damage_modifiers)
	if(isnull(target) || !amount)
		return

	/// Double check the power's still there, if not retrieve it.
	if(isnull(silver_power))
		silver_power = power_holder?.get_power(/datum/power/theologist/holy_silver)
		if(isnull(silver_power))
			return

	/// Check if the target is condemned
	var/datum/status_effect/power/burden_condemned/condemn_effect = target.has_status_effect(/datum/status_effect/power/burden_condemned)
	if(isnull(condemn_effect))
		return

	condemn_effect.add_condemnation(amount)
