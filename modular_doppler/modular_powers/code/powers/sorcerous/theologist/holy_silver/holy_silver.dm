/* 	* Silver weapons in your hands are stronger. Larp!
*/
/datum/power/theologist/holy_silver
	name = "Holy Silver"
	desc = "You believe in the holy properties that silver wields, empowering any weapon made out of the material.\
	\nWhen using any weapon made out of silver, you deal 10% of the weapon's base damage as additional burn damage, or 20% if they are unholy.\
	\nDoes not affect magic immune creatures."
	security_record_text = "Subject wields burn marks on targets when striking them with a silver weapon."
	security_threat = POWER_THREAT_MAJOR
	value = 2

	required_powers = list(/datum/power/theologist/root)
	required_allow_subtypes = TRUE

	menu_icon = 'icons/obj/antags/eldritch.dmi'
	menu_icon_state = "rune_carver"

	/// Fraction of the damage we deal again as burn
	var/extra_burn_damage = 0.1
	/// Fraction of the damage but for unholy
	var/extra_burn_damage_unholy = 0.2

	/// List of niche items that aren't silver reagent weapons BUT realistically should count anyway.
	var/silver_items_adoption_list = list(
		/obj/item/pickaxe/silver,
		/obj/item/stack/sheet/mineral/silver,
		/obj/item/stack/ore/silver,
		/obj/item/coin/silver,
		/obj/item/stack/tile/mineral/silver,
		/obj/item/reagent_containers/cup/glass/trophy/silver_cup,
		/obj/item/melee/baton/telescopic/silver,
		/obj/item/melee/truthslayer,
	)

	/// Weak references to items carrying this power's holy-silver component.
	var/list/managed_item_refs = list()

/datum/power/theologist/holy_silver/post_add()
	. = ..()
	RegisterSignal(power_holder, COMSIG_MOB_UPDATE_HELD_ITEMS, PROC_REF(on_held_items_updated))
	RegisterSignal(power_holder, COMSIG_MOB_EXAMINING, PROC_REF(on_examine))
	refresh_held_items(power_holder)

/datum/power/theologist/holy_silver/remove()
	UnregisterSignal(power_holder, list(COMSIG_MOB_UPDATE_HELD_ITEMS, COMSIG_MOB_EXAMINING))
	remove_all_managed_items()
	return ..()

/// Calls the function responsible for checking for silver items when the mob's held items change.
/datum/power/theologist/holy_silver/proc/on_held_items_updated(mob/living/power_owner)
	SIGNAL_HANDLER
	refresh_held_items(power_owner)

/// Tells the mob when a weapon qualifies for holy silver.
/datum/power/theologist/holy_silver/proc/on_examine(mob/living/viewer, atom/examined_atom, list/examine_list)
	SIGNAL_HANDLER
	if(!is_silver_weapon(examined_atom))
		return

	examine_list += "<font color='[COLOR_GRAY]'><b>This is a silver weapon!</b></font>"

/// Check if there's silver in our hands.
/datum/power/theologist/holy_silver/proc/refresh_held_items(mob/living/power_owner)
	if(!istype(power_owner))
		return

	clear_invalid_managed_refs()
	for(var/obj/item/held_item as anything in power_owner.held_items)
		if(is_silver_weapon(held_item))
			add_silver_buff(power_owner, held_item)

/// Checks if the item is either a reagent weapon made out of silver or is on the special silver item list.
/datum/power/theologist/holy_silver/proc/is_silver_weapon(obj/item/held_item)
	if(!istype(held_item))
		return FALSE

	/// If its in the exception list.
	if(is_type_in_list(held_item, silver_items_adoption_list))
		return TRUE

	/// If its a regent weapon or not.
	return held_item.GetComponent(/datum/component/reagent_weapon) && held_item.custom_materials?[GET_MATERIAL_REF(/datum/material/silver)]

/// Adds the component and tracks it.
/datum/power/theologist/holy_silver/proc/add_silver_buff(mob/living/power_owner, obj/item/held_item)
	if(QDELETED(held_item))
		return

	var/datum/component/holy_silver/holy_silver_component = held_item.GetComponent(/datum/component/holy_silver)
	if(holy_silver_component?.belongs_to(power_owner))
		track_managed_item(held_item)
		return

	QDEL_NULL(holy_silver_component)
	held_item.AddComponent(/datum/component/holy_silver, power_owner, src)
	track_managed_item(held_item)

/// Adds a weakref to the item and tracks it for our power.
/datum/power/theologist/holy_silver/proc/track_managed_item(obj/item/managed_item)
	var/datum/weakref/item_ref = WEAKREF(managed_item)
	if(item_ref in managed_item_refs)
		return

	managed_item_refs += item_ref

/// Removes deleted/invalid weakrefs
/datum/power/theologist/holy_silver/proc/clear_invalid_managed_refs()
	for(var/datum/weakref/item_ref as anything in managed_item_refs.Copy())
		if(!item_ref?.resolve())
			managed_item_refs -= item_ref

/// Dumps the whole weakref list.
/datum/power/theologist/holy_silver/proc/remove_all_managed_items()
	for(var/datum/weakref/item_ref as anything in managed_item_refs.Copy())
		var/obj/item/managed_item = item_ref?.resolve()
		var/datum/component/holy_silver/holy_silver_component = managed_item?.GetComponent(/datum/component/holy_silver)
		if(holy_silver_component?.belongs_to(power_holder))
			qdel(holy_silver_component)

	managed_item_refs.Cut()

/*
	* Anything the mob holds that is silver gets the holy silver component. This doesn't go away until someone else touches it, because it needs to apply to thrown weapons as well.
	* By default it is just a damage rider, but a few upgrades gives it some extra util.
*/
/datum/component/holy_silver
	dupe_mode = COMPONENT_DUPE_HIGHLANDER

	/// The power holder who is linked to this item.
	var/datum/weakref/owner_ref
	/// The holy-silver power that determines the bonus damage multiplier.
	var/datum/weakref/power_ref

/datum/component/holy_silver/Initialize(mob/living/power_owner, datum/power/theologist/holy_silver/source_power)
	. = ..()
	if(!isitem(parent) || !istype(power_owner) || !istype(source_power))
		return COMPONENT_INCOMPATIBLE

	owner_ref = WEAKREF(power_owner)
	power_ref = WEAKREF(source_power)

/datum/component/holy_silver/RegisterWithParent()
	RegisterSignal(parent, COMSIG_ITEM_ATTACK_ZONE, PROC_REF(on_item_attack_zone))
	RegisterSignal(parent, COMSIG_MOVABLE_IMPACT_ZONE, PROC_REF(on_thrown_impact_zone))
	RegisterSignal(parent, COMSIG_ITEM_PICKUP, PROC_REF(on_item_picked_up))
	RegisterSignal(parent, COMSIG_ITEM_EQUIPPED, PROC_REF(on_item_equipped))

/datum/component/holy_silver/UnregisterFromParent()
	UnregisterSignal(parent, list(COMSIG_ITEM_ATTACK_ZONE, COMSIG_MOVABLE_IMPACT_ZONE, COMSIG_ITEM_PICKUP, COMSIG_ITEM_EQUIPPED))

/datum/component/holy_silver/Destroy(force)
	owner_ref = null
	power_ref = null
	return ..()

/// Checks who is the registered owner
/datum/component/holy_silver/proc/belongs_to(mob/living/possible_owner)
	return owner_ref?.resolve() == possible_owner

/// Removes the component if someone else scoops it.
/datum/component/holy_silver/proc/on_item_picked_up(obj/item/source, mob/taker)
	SIGNAL_HANDLER
	if(taker != owner_ref?.resolve())
		qdel(src)

/// Removes the component if someone else equips it.
/datum/component/holy_silver/proc/on_item_equipped(obj/item/source, mob/equipper, slot)
	SIGNAL_HANDLER
	if(equipper != owner_ref?.resolve())
		qdel(src)

/// On melee hit,
/datum/component/holy_silver/proc/on_item_attack_zone(obj/item/source, mob/living/target, mob/living/user, hit_zone)
	SIGNAL_HANDLER
	if(user != owner_ref?.resolve())
		return

	apply_holy_silver_damage(target, source, source.force, hit_zone, get_dir(user, target))

/// On thrown hit.
/datum/component/holy_silver/proc/on_thrown_impact_zone(obj/item/source, mob/living/target, hit_zone, blocked, datum/thrownthing/throwingdatum)
	SIGNAL_HANDLER
	if(blocked || throwingdatum?.get_thrower() != owner_ref?.resolve())
		return

	apply_holy_silver_damage(target, source, source.throwforce, hit_zone, get_dir(throwingdatum.get_thrower(), target))

/// Applies the damage rider.
/datum/component/holy_silver/proc/apply_holy_silver_damage(mob/living/target, obj/item/source, base_damage, hit_zone, attack_direction)
	var/datum/power/theologist/holy_silver/holy_silver_power = power_ref?.resolve()
	if(!istype(target) || !istype(holy_silver_power) || target.can_block_magic(MAGIC_RESISTANCE, charge_cost = 0))
		return

	var/damage_multiplier = holy_silver_power.is_unholy(target) ? holy_silver_power.extra_burn_damage_unholy : holy_silver_power.extra_burn_damage
	var/bonus_damage = base_damage * damage_multiplier
	if(bonus_damage <= 0)
		return

	/// Sends the signal for upgrades
	var/mob/living/owner = owner_ref?.resolve()
	var/list/damage_modifiers = list()
	if(owner)
		SEND_SIGNAL(owner, COMSIG_HOLY_SILVER_BONUS_DAMAGE, target, bonus_damage, source, damage_modifiers)
	for(var/damage_modifier in damage_modifiers) // allows passing along damage mods.
		bonus_damage *= damage_modifier

	/// Applies the actual damage.
	var/armor_block = min(target.run_armor_check(def_zone = hit_zone, attack_flag = MELEE, armour_penetration = source.armour_penetration, weak_against_armour = source.weak_against_armour), ARMOR_MAX_BLOCK)
	target.apply_damage(damage = bonus_damage, damagetype = BURN, def_zone = hit_zone, blocked = armor_block, wound_bonus = source.wound_bonus, exposed_wound_bonus = source.exposed_wound_bonus, sharpness = source.get_sharpness(), attack_direction = attack_direction, attacking_item = source)
