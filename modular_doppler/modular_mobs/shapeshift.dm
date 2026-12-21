// makes shapeshifted mobs inherit their creator's faction. otherwise, tamed mobs and such will just instantly attack you when you shapeshift
/datum/status_effect/shapechange_mob/from_spell/on_creation(mob/living/new_owner, mob/living/caster, datum/action/cooldown/spell/shapeshift/source_spell)
	. = ..()
	var/friend_ref = REF(caster)
	if (!new_owner.faction.Find(friend_ref))
		new_owner.faction |= friend_ref
