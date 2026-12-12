
/////////////////////////////////
/// FUN SPOILER CONTENT BELOW ///
/////////////////////////////////

/*
	* As the description aludes to in Truthslayer, this particular mythical weapon can be crafted using a crafting recipe only given to that power.
	* This requires all the components used to make Godslayer, plus a silver reagent sword.
	* In turn, you get a blade that deals extreme damage to mining mobs and has a built-in dash similar to Cultivator that recharges on mining mob kill. Also auto-butchers cause its cool and gibby.
	* Limited utility outside of Truth.
*/

/obj/item/melee/truthslayer
	name = "Truthslayer"
	desc = "A silvered longsword, based on the myth of the Truthslayer, they who wandered Truth to cull the hordes; when they were near endless, and were the ones responsible to culling them to the numbers we see now today. Now it is reforged; and though it is a mimmickery, it is exceedingly potent nontheless against those that roam the Icemoon."
	icon = 'modular_doppler/modular_powers/icons/items/weapons.dmi'
	icon_state = "truthslayer"
	inhand_icon_state = "spectral"
	worn_icon_state = "claymore"
	icon_angle = -45
	lefthand_file = 'icons/mob/inhands/weapons/swords_lefthand.dmi'
	righthand_file = 'icons/mob/inhands/weapons/swords_righthand.dmi'
	slot_flags = ITEM_SLOT_BACK
	obj_flags = CONDUCTS_ELECTRICITY
	sharpness = SHARP_EDGED
	w_class = WEIGHT_CLASS_BULKY
	force = 30
	throwforce = 30
	block_chance = 30
	armour_penetration = 30
	hitsound = 'sound/items/weapons/bladeslice.ogg'
	block_sound = 'sound/items/weapons/parry.ogg'
	attack_verb_continuous = list("attacks", "slashes", "slices", "tears", "lacerates", "rips", "dices", "rends")
	attack_verb_simple = list("attack", "slash", "slice", "tear", "lacerate", "rip", "dice", "rend")
	resistance_flags = LAVA_PROOF | FIRE_PROOF | ACID_PROOF
	desc_controls = "Right-click a destination to dash through it and strike any along your path. Killing mining fauna restores a dash charge."

	/// Extra damage to mining mobs
	var/mining_mob_bonus_damage = 100
	/// Number of tiles per second travelled during a dash.
	var/dash_step_delay = 0.05 SECONDS
	/// Furthest destination that can be selected for a dash.
	var/dash_max_distance = 30
	/// Most path steps that a dash can take.
	var/dash_max_steps = 50
	/// Charges currently available for dashing.
	var/dash_charges = 3
	/// Maximum number of dash charges the weapon can store.
	var/max_dash_charges = 3
	/// Prevents another dash while this one is travelling.
	var/dash_active = FALSE

/obj/item/melee/truthslayer/examine(mob/user)
	. = ..()
	. += span_notice("Deals massively increased damage to creatures native to the Icemoon, if you believe in the legends.")
	. += span_notice("It has [dash_charges] of [max_dash_charges] dash charges remaining.")

/obj/item/melee/truthslayer/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/butchering)

/obj/item/melee/truthslayer/attack(mob/living/target_mob, mob/living/user, list/modifiers, list/attack_modifiers)
	var/user_has_truthslayer_power = has_truthslayer_power(user)
	var/was_alive = target_mob.stat != DEAD
	if(user_has_truthslayer_power && ismining(target_mob))
		MODIFY_ATTACK_FORCE(attack_modifiers, mining_mob_bonus_damage)
	. = ..()
	/// On kill effects
	if(user_has_truthslayer_power && ismining(target_mob) && was_alive && target_mob.stat == DEAD)
		playsound(src, 'modular_doppler/modular_powers/sounds/truthslayer/truthslayer_kill.ogg', 60, TRUE)
		restore_dash_charge(user)
		addtimer(CALLBACK(src, PROC_REF(try_auto_butcher), user, target_mob), 0.1 SECONDS)
	return .

/obj/item/melee/truthslayer/pre_attack_secondary(atom/target, mob/living/user, list/modifiers, list/attack_modifiers)
	try_dash(user, target)
	return SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN

/obj/item/melee/truthslayer/ranged_interact_with_atom_secondary(atom/interacting_with, mob/living/user, list/modifiers)
	try_dash(user, interacting_with)
	return ITEM_INTERACT_SUCCESS

/// Dash taken from the ninja katana but retooled to function like the cultivator energy dash.
/// Validation pipeline for the dash.
/obj/item/melee/truthslayer/proc/try_dash(mob/living/user, atom/target)
	if(!has_truthslayer_power(user))
		to_chat(user, span_warning("Your faith is found too lacking to wield the true potential of Truthslayer."))
		return FALSE
	if(dash_active)
		user.balloon_alert(user, "already dashing!")
		return FALSE
	if(dash_charges <= 0)
		user.balloon_alert(user, "no dash charges!")
		return FALSE
	if(user.IsKnockdown())
		user.balloon_alert(user, "knocked down!")
		return FALSE
	if(HAS_TRAIT(user, TRAIT_IMMOBILIZED))
		user.balloon_alert(user, "immobilized!")
		return FALSE
	if(iscarbon(user))
		var/mob/living/carbon/carbon_user = user
		if(carbon_user.legcuffed)
			user.balloon_alert(user, "legcuffed!")
			return FALSE

	/// Maps out distance & path
	var/turf/user_turf = get_turf(user)
	var/turf/target_turf = get_turf(target)
	if(!user_turf || !target_turf || !isopenturf(target_turf))
		user.balloon_alert(user, "invalid destination!")
		return FALSE
	var/list/path = get_path_to(user, target_turf, max_distance = dash_max_distance, mintargetdist = 0, access = user.get_access(), simulated_only = !HAS_TRAIT(user, TRAIT_SPACEWALK), skip_first = TRUE)
	if(!length(path))
		user.balloon_alert(user, "no clear path!")
		return FALSE
	if(path[length(path)] != target_turf)
		path += target_turf

	/// Okay now we're actually dashing.
	dash_charges--
	dash_active = TRUE
	playsound(user, 'sound/effects/magic/repulse.ogg', 30, TRUE)
	INVOKE_ASYNC(src, PROC_REF(dash_along_path), user, path)
	return TRUE

/// Actual dash that moves us along the path and hits everything in a line.
/obj/item/melee/truthslayer/proc/dash_along_path(mob/living/user, list/path)
	ADD_TRAIT(user, TRAIT_IMMOBILIZED, src)

	/// dagger slash vfx
	var/mutable_appearance/dash_slash = mutable_appearance('icons/effects/160x160.dmi', "dagger_slash")
	dash_slash.pixel_x = -64
	dash_slash.pixel_y = -64
	dash_slash.color = COLOR_SILVER
	user.add_overlay(dash_slash)

	/// Makes the mob pass through everything
	var/had_passmob = user.pass_flags & PASSMOB
	user.pass_flags |= PASSMOB

	// Tracks struck mobs
	var/list/struck_targets = list()
	var/steps = 0
	/// Dash start
	for(var/turf/next_turf in path)
		if(steps >= dash_max_steps || QDELETED(user) || user.stat >= DEAD || !has_truthslayer_power(user))
			break
		// Movement + VFX
		var/dir_to_next = get_dir(user, next_turf)
		new /obj/effect/temp_visual/energy_dash_afterimage(user.loc, dir_to_next, COLOR_SILVER)
		var/atom/old_loc = user.loc
		user.Move(next_turf, dir_to_next, FALSE, TRUE)
		if(old_loc == user.loc)
			break
		/// Checks if we want to smack anything along the way.
		for(var/turf/nearby_turf in RANGE_TURFS(1, next_turf))
			for(var/mob/living/target in nearby_turf)
				if(target == user || (target in struck_targets) || !(src in user.held_items))
					continue
				struck_targets += target // prevents multihits
				melee_attack_chain(user, target, list())
		steps++
		SLEEP_CHECK_DEATH(dash_step_delay, user)
	/// Dash end
	if(!QDELETED(user))
		user.cut_overlay(dash_slash)
		if(!had_passmob)
			user.pass_flags &= ~PASSMOB
		REMOVE_TRAIT(user, TRAIT_IMMOBILIZED, src)
	dash_active = FALSE

/// Tries to butcher the mob we just killed because its cool and gory.
/obj/item/melee/truthslayer/proc/try_auto_butcher(mob/living/user, mob/living/target_mob)
	if(QDELETED(user) || QDELETED(target_mob) || target_mob.stat != DEAD || !has_truthslayer_power(user))
		return
	var/datum/component/butchering/butchering_component = GetComponent(/datum/component/butchering)
	butchering_component?.on_butchering(user, target_mob)

/// Gives back a dash charge.
/obj/item/melee/truthslayer/proc/restore_dash_charge(mob/living/user)
	if(!has_truthslayer_power(user))
		return
	if(dash_charges >= max_dash_charges)
		return
	dash_charges = min(dash_charges + 1, max_dash_charges)
	if(user)
		balloon_alert(user, "[dash_charges]/[max_dash_charges] dash charges")

/// Checks if we have the appropriate trait.
/obj/item/melee/truthslayer/proc/has_truthslayer_power(mob/living/user)
	return user?.get_power(/datum/power/theologist/holy_silver_truthslayer)

/// Crafting recipe
/datum/crafting_recipe/truthslayer
	name = "Truthslayer"
	desc = "The legendary, mythical blade of the Truthslayer. Or at least, a mimmickery there-of. Requires a silver reagent sword."
	result = /obj/item/melee/truthslayer
	time = 6 SECONDS
	reqs = list(
		/obj/item/ice_energy_crystal = 1,
		/obj/item/wendigo_skull = 1,
		/obj/item/clockwork_alloy = 1,
		/obj/item/forging/reagent_weapon/sword = 1,
	)
	category = CAT_WEAPON_MELEE
	crafting_flags = CRAFT_CHECK_DENSITY | CRAFT_MUST_BE_LEARNED

/// The sword has to be silver.
/datum/crafting_recipe/truthslayer/check_requirements(mob/user, list/collected_requirements)
	for(var/obj/item/forging/reagent_weapon/sword/silver_sword as anything in collected_requirements[/obj/item/forging/reagent_weapon/sword])
		if(silver_sword.custom_materials?[GET_MATERIAL_REF(/datum/material/silver)])
			return TRUE
	return FALSE
