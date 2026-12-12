/* Silver weapons work REALLY well against mining mobs. Also has a secret.
*/
/datum/power/theologist/holy_silver_truthslayer
	name = "Truthslayer"
	desc = "An mythos surrounds Truth, of an old hunter who long ago had culled the hordes of the unholy to the minute numbers of today, \
	identifyable only by their silvered longsword. You draw from power from this myth.\
	\nMining mobs take 500% more burn damage from Holy Silver."
	security_record_text = "Subject deals massively increased damage to the fauna on Truth when wielding a silver weapon."
	value = 2

	menu_icon = 'modular_doppler/modular_powers/icons/items/weapons.dmi'
	menu_icon_state = "truthslayer"

	required_powers = list(/datum/power/theologist/holy_silver)

	/// The silver power we're attached to
	var/datum/power/theologist/holy_silver/silver_power
	/// The multiplier fraction that we give to attacks with holy silver.
	var/damage_mult = 5

/datum/power/theologist/holy_silver_truthslayer/post_add()
	. = ..()
	RegisterSignal(power_holder, COMSIG_HOLY_SILVER_BONUS_DAMAGE, PROC_REF(on_silver_damage_applied))
	power_holder.mind?.teach_crafting_recipe(/datum/crafting_recipe/truthslayer)

/datum/power/theologist/holy_silver_truthslayer/remove()
	power_holder.mind?.forget_crafting_recipe(/datum/crafting_recipe/truthslayer)
	return ..()

/// Spikes the damage on mining mobs.
/datum/power/theologist/holy_silver_truthslayer/proc/on_silver_damage_applied(mob/living/attacker, mob/living/target, amount, obj/item/silver_weapon, list/damage_modifiers)
	if(isnull(target) || !amount)
		return

	/// Double check the power's still there, if not retrieve it.
	if(isnull(silver_power))
		silver_power = power_holder?.get_power(/datum/power/theologist/holy_silver)
		if(isnull(silver_power))
			return

	/// Check if the target is a mining mob. We don't rly check for unholy since mining mobs are always unholy.
	if(!ismining(target))
		return

	damage_modifiers += damage_mult
