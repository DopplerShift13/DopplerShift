// right click a drone shell to set its access
/mob/living/circuit_drone/attackby_secondary(obj/item/weapon, mob/living/user, list/modifiers, list/attack_modifiers)
	if(length(weapon.GetAccess())) // matches ids, PDAs, wallets, etc
		var/datum/component/shell/shell_component = GetComponent(/datum/component/shell)
		if(!shell_component?.locked)
			var/list/access_components = GetComponents(/datum/component/simple_access)
			if(length(access_components))
				var/datum/component/simple_access/access_component = access_components[1] // there SHOULD only be one of these, but using raw GetComponent runtimes because there technically can be multiple
				access_component.access = weapon.GetAccess()
			else
				AddComponent(/datum/component/simple_access, weapon.GetAccess())
			balloon_alert(user, "access updated")
			return SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN
	return ..()

/mob/living/circuit_drone/examine(mob/user)
	. = ..()
	. += span_notice("Right-click with an ID to update its access, allowing it to open airlocks.")
