/**
 * POWERS
 * All defines related to the powers system
 */

/// Maximum amount of points a player can spend on their powers
#define MAXIMUM_POWER_POINTS 20

#define POWER_PRIORITY_ROOT "Root"
#define POWER_PRIORITY_BASIC "Basic"
#define POWER_PRIORITY_ADVANCED "Advanced"

/// Sources used when recording which preference-selected powers were granted to a mob.
#define POWER_SOURCE_ROUNDSTART "roundstart"
#define POWER_SOURCE_LATEJOIN "latejoin"
#define POWER_SOURCE_GHOST_ROLE "ghost_role"
#define POWER_SOURCE_ADMIN "admin"
#define POWER_SOURCE_OTHER "other"

/// Designations when referring to archetypes.
#define POWER_ARCHETYPE_SORCEROUS "Sorcerous"
#define POWER_ARCHETYPE_RESONANT "Resonant"
#define POWER_ARCHETYPE_MORTAL "Mortal"

/// UI/display sort order for power archetypes.
#define POWER_ARCHETYPE_SORT_SORCEROUS 10
#define POWER_ARCHETYPE_SORT_RESONANT 20
#define POWER_ARCHETYPE_SORT_MORTAL 30

/// Designations when referring to paths.
#define POWER_PATH_THAUMATURGE "Thaumaturge"
#define POWER_PATH_ENIGMATIST "Enigmatist"
#define POWER_PATH_THEOLOGIST "Theologist"
#define POWER_PATH_PSYKER "Psyker"
#define POWER_PATH_CULTIVATOR "Cultivator"
#define POWER_PATH_ABERRANT "Aberrant"
#define POWER_PATH_IMBUED "Imbued"
#define POWER_PATH_WARFIGHTER "Warfighter"
#define POWER_PATH_EXPERT "Expert"
#define POWER_PATH_AUGMENTED "Augmented"
#define POWER_PATH_IRREGULAR "Irregular"

/// UI/display sort order for power paths within their archetype.
#define POWER_PATH_SORT_PRIMARY 10
#define POWER_PATH_SORT_SECONDARY 20
#define POWER_PATH_SORT_TERTIARY 30
#define POWER_PATH_SORT_QUATERNARY 40

/// Color association per power. Generally speaking if you want to use colors, use these.
#define POWER_COLOR_THAUMATURGE "#7266dd"
#define POWER_COLOR_ENIGMATIST "#439c27"
#define POWER_COLOR_THEOLOGIST "#d1c029"
#define POWER_COLOR_PSYKER "#b94398"
#define POWER_COLOR_CULTIVATOR "#66c5dd"
#define POWER_COLOR_ABERRANT "#4F3A57"
#define POWER_COLOR_IMBUED "#e9874f"
#define POWER_COLOR_WARFIGHTER "#ac2222"
#define POWER_COLOR_EXPERT "#38495C"
#define POWER_COLOR_AUGMENTED "#6b6652"
#define POWER_COLOR_IRREGULAR "#cacaca"

/// Bitflags to determine what anti-magic a power interacts with/what type of magic it is.
#define POWER_MAGIC_STANDARD (1<<0)
#define POWER_MAGIC_MENTAL (1<<1)
#define POWER_MAGIC_UNHOLY (1<<2)
#define POWER_MAGIC_SCRYING (1<<3)

// Signals for power actions and power-holder power mutations.
/// Sent right before a power action resolves through use_action: (mob/living/user, atom/target)
#define COMSIG_POWER_ACTION_USED "power_action_used"
/// Sent when a power action successfully resolves (use_action returned TRUE): (mob/living/user, atom/target)
#define COMSIG_POWER_ACTION_SUCCESS "power_action_success"
/// Sent when a power is added to a mob's power list: (datum/power/added_power)
#define COMSIG_MOB_POWER_ADDED "mob_power_added"
/// Sent when a power is removed from a mob's power list: (datum/power/removed_power)
#define COMSIG_MOB_POWER_REMOVED "mob_power_removed"
/// Fired when a healing power collects modifiers for a snapshotted mob-healing calculation.
/// Additive modifiers are summed onto 1 first. Multiplicative bonuses are converted into factors, compounded together, then applied to the additive result as one factor.
/// Args: (atom/healing_target, list/additive_healing_modifiers, list/multiplicative_healing_modifiers)
#define COMSIG_POWER_HEALING_MODIFIERS "power_healing_modifiers"

/// Any traits granted by powers.
#define POWER_TRAIT "power_trait"

/// This power can only be applied to humans.
#define POWER_HUMAN_ONLY (1<<0)
/// This power processes on SSpowers (and should implement power process)
#define POWER_PROCESSES (1<<1)
/// This power is has a visual aspect in that it changes how the player looks. Used in generating dummies.
#define POWER_CHANGES_APPEARANCE (1<<2)
/// This power either has healing mechanics which scale with power healing modifiers or provides those modifiers.
#define POWER_HEALING (1<<3)

/// Security record categories for powers.
#define CAT_POWER_ALL 0
#define CAT_POWER_MINOR_THREAT 1
#define CAT_POWER_MAJOR_THREAT 2

/// Threat level tags used by /datum/power.security_threat
#define POWER_THREAT_MINOR "minor"
#define POWER_THREAT_MAJOR "major"

// Trait for when you are unable to use resonant powers
#define TRAIT_RESONANCE_SILENCED "RESONANCE_SILENCED"

// Trait for when you are immune to resonant powers
#define TRAIT_ANTIRESONANCE "TRAIT_ANTIRESONANCE"

// Trait for when you are immune to resonant powers that reveal any information about you.
#define TRAIT_ANTIRESONANCE_SCRYING "TRAIT_ANTIRESONANCE_SCRYING"

// How much anti resonant stuff should cost by default
#define ANTIRESONANCE_BASE_CHARGE_COST 1

// Listener for dispelling
#define COMSIG_ATOM_DISPEL "atom_dispel"

/// Fired after a successful unarmed hit (i.e. not missed/blocked), right before damage is applied.
/// Args: (mob/living/carbon/attacker, mob/living/carbon/target, obj/item/bodypart/affecting, damage, armor_block, limb_sharpness)
#define COMSIG_HUMAN_UNARMED_HIT "living_unarmed_hit"

/// After a living mob is successfully shoved, this is sent to the shoved mob (mob/living/shover, shove_flags, obj/item/weapon)
#define COMSIG_LIVING_SHOVE_SUCCESS "living_shove_success"

/// Fired after a succesful block in /mob/living/proc/check_block().
/// Args: (atom/hit_by, damage, attack_text, attack_type, armour_penetration, damage_type)
#define COMSIG_LIVING_SUCCESSFUL_BLOCK "living_succesful_block"

// Bitflag return value(s) from handlers:
#define DISPEL_RESULT_DISPELLED (1<<0)

// Bitflags for how dispel should behave
#define DISPEL_CASCADE_CARRIED (1<<0)

// Trait defining that someone can interact remotely with objects. Used by Manipulate and is overall used to bypass range checks on can_interact
#define TRAIT_REMOTE_INTERACT "remote_interact"

// Trait that allows a mob to keep UIs open beyond their normal range.
#define TRAIT_NO_UI_DISTANCE "no_ui_distance"

/// Sent to an object before Psyker Manipulate performs its default interaction: (mob/living/user, right_click)
#define COMSIG_ATOM_PSYKER_MANIPULATE "atom_psyker_manipulate"
/// The target handled the Manipulate interaction and no default interaction should follow.
#define COMPONENT_PSYKER_MANIPULATE_HANDLED (1<<0)

/// Set when an effect has claimed responsibility for an attack's off-hand follow-up.
#define OFFHAND_ATTACK_CLAIMED "offhand_attack_claimed"

/**
 * SORCEROUS
 * All defines related to the sorcerous archetype.
 */

/**
 * SORCEROUS: THAUMATURGE
 * All defines related to the Thaumaturge powers.
 */

// How much mana you practically can cap out at.
#define THAUMATURGE_MAX_MANA (MAXIMUM_POWER_POINTS * THAUMATURGE_MANA_MULT )

// The factor with which we multiply our power points to get our mana.
#define THAUMATURGE_MANA_MULT 2

// How many spells of a type can you prepare max?
#define THAUMATURGE_MAX_CHARGES_BASE 6

// For refund abilities, how much refund chance does each level/degree add.
#define THAUMATURGE_REFUND_MULT_BASE 35
#define THAUMATURGE_REFUND_MULT_AFFINITY 5

// hard cap on refund powers.
#define THAUMATURGE_REFUND_MAX 75

// How long a thaumaturge has to sleep to get their charges. Please make sure that this is BELOW the normal sleep verb's time.
#define THAUMATURGE_SLEEP_TIME 30 SECONDS

// Thaumaturge action resource display modes.
#define THAUMATURGE_RESOURCE_DISPLAY_CHARGES "charges"
#define THAUMATURGE_RESOURCE_DISPLAY_PREP_COST "prep_cost"

// Thresholds for hemomancy whenever you are either low blood or ready to overcast, relative to blood volume normal.
#define THAUMATURGE_HEMOMANCY_LOW_BLOOD_THRESHOLD 0.85
#define THAUMATURGE_HEMOMANCY_OVERCAST_THRESHOLD 1.10

// The minimum affinity you have with your blood hand.
#define THAUMATURGE_HEMOMANCY_MIN_AFFINITY 3
// The maximum affinity you can get with overcasting.
#define THAUMATURGE_HEMOMANCY_MAX_AFFINITY 6
// How much blood cost scales from prep_cost (and UI display) for hemomancy.
#define THAUMATURGE_HEMOMANCY_BLOOD_COST_MULTIPLIER 4
/// Sent by thaumaturge get_affinity for external affinity riders: (mob/living/source, datum/power/thaumaturge/power, affinity_flat_modifiers, affinity_percentage_modifiers)
#define COMSIG_THAUMATURGE_AFFINITY_QUERY "thaumaturge_affinity_query"

/**
 * SORCEROUS: ENIGMATIST
 * All defines related to the enigmatist powers.
 */

/// Standard value for how much damage enigmatist chalk can take.
#define ENIGMATIST_CHALK_STANDARD_INTEGRITY 100

// Standard damages an enigmatist spell can do.
#define ENIGMATIST_CHALK_TRIVIAL_DAMAGE (ENIGMATIST_CHALK_STANDARD_INTEGRITY / 100)
#define ENIGMATIST_CHALK_MINOR_DAMAGE (ENIGMATIST_CHALK_STANDARD_INTEGRITY / 10)
#define ENIGMATIST_CHALK_MODERATE_DAMAGE (ENIGMATIST_CHALK_STANDARD_INTEGRITY / 5)
#define ENIGMATIST_CHALK_MAJOR_DAMAGE (ENIGMATIST_CHALK_STANDARD_INTEGRITY / 2)
#define ENIGMATIST_CHALK_CRUSHING_DAMAGE (ENIGMATIST_CHALK_STANDARD_INTEGRITY)

/// From /obj/item/enigmatist_chalk/click_alt(...): (enigmatist_flags, list/spell_options)
#define COMSIG_ENIGMATIST_CHALK_SELECTION "enigmatist_chalk_selection"

// Bitflags for what type of chalk/power a given chalk/power is.
/// Basic resonant chalks/powers.
#define ENIGMATIST_RESONANT (1<<0)
/// Chalks/powers relating to unsealed lore.
#define ENIGMATIST_UNSEALED (1<<1)
/// Chalks/powers relating to illuminated lore.
#define ENIGMATIST_ILLUMINATED (1<<2)
/// Chalks/powers relating to divided lore.
#define ENIGMATIST_DIVIDED (1<<3)

/// Any Enigmatist lore whatsoever.
#define ENIGMATIST_ANY_ALL (ENIGMATIST_RESONANT|ENIGMATIST_UNSEALED|ENIGMATIST_ILLUMINATED|ENIGMATIST_DIVIDED)

/**
 * SORCEROUS: THEOLOGIST
 * All defines related to the enigmatist powers.
 */

// How much root abilities should heal (max), if they heal.
#define THEOLOGIST_ROOT_HEALING 30

// Healing equates to this much piety.
#define THEOLOGIST_PIETY_HEALING_COEFFICIENT 0.2

// Maximum amount of Piety (chaplain gets double this amount)
#define THEOLOGIST_PIETY_MAX 50

// Max piety mult that the chaplain gets
#define THEOLOGIST_CHAPLAIN_MULT 1.5

// UI location of the Piety element
#define THEOLOGIST_UI_SCREEN_LOC "WEST,CENTER-2:15"

// In case the space is taken up by cultivator
#define THEOLOGIST_ALT_UI_SCREEN_LOC "WEST+1,CENTER-2:15"

// Trait made as to prevent duplicate smites.
#define TRAIT_HAS_SMITE "has_smite"

// The shared cooldown used by all smites when you land a succesful one.
#define THEOLOGIST_SMITE_HIT_COOLDOWN (20 SECONDS)

/// Fired by modular_doppler\modular_powers\code\powers\sorcerous\theologist\_theologist_root_twisted.dm to collect reductions to its healing threshold.
/// Args: (list/healing_threshold_modifiers)
#define COMSIG_THEOLOGIST_TWISTED_HEALING_THRESHOLD_MODIFIERS "theologist_twisted_healing_threshold_modifiers"

/// Fired by modular_doppler\modular_powers\code\powers\sorcerous\theologist\holy_silver.dm to signal we're dealing bonus damage with it.
/// Args: (mob/living/attacker, mob/living/target, amount, obj/item/silver_weapon, list/damage_modifiers)
#define COMSIG_HOLY_SILVER_BONUS_DAMAGE "holy_silver_bonus_damage"

/// Sent after Hallow successfully completes a conversion: (datum/hallow_conversion/recipe, piety_cost)
#define COMSIG_THEOLOGIST_HALLOW_CONVERSION "theologist_hallow_conversion"

/// Sent when we place a Smite onto an object.
/// Args: (mob/living/owner, obj/item/object, /datum/action/cooldown/power/theologist/smite/smite_action)
#define COMSIG_THEOLOGIST_CAST_SMITE "cast_smite"

/// Fired by modular_doppler\modular_powers\code\powers\sorcerous\theologist\divine_protection.dm to collect applicable block chance modifiers.
/// Args: (atom/movable/hitby, damage, attack_text, attack_type, armour_penetration, damage_type, list/block_chance_modifiers)
#define COMSIG_THEOLOGIST_DIVINE_PROTECTION_MODIFIERS "theologist_divine_protection_modifiers"

// Standard Theologian costs
#define THEOLOGIST_PIETY_TRIVIAL (THEOLOGIST_PIETY_MAX / 100)
#define THEOLOGIST_PIETY_MINOR (THEOLOGIST_PIETY_MAX / 10)
#define THEOLOGIST_PIETY_MODERATE (THEOLOGIST_PIETY_MAX / 5)
#define THEOLOGIST_PIETY_MAJOR (THEOLOGIST_PIETY_MAX / 2)
#define THEOLOGIST_PIETY_CRUSHING (THEOLOGIST_PIETY_MAX)

// The Faithful Prayer bonus granted by each completed ceremonial objective.
#define THEOLOGIST_CEREMONY_REWARD 5

/// Return value used by Hallow conversions that cannot complete.

/// Trait given to mobs by Powers to indicate they're 'unholy'. This is not to be confused with TRAIT_EVIL, which changes the mob's moods and behaviour and means they are truly evil.
/// This is just the brand of shame regardless of if its deserved or not.
#define TRAIT_DEEMED_UNHOLY "deemed_unholy"

/**
 * RESONANT
 * All defines related to the resonant archetype.
 */

/**
 * RESONANT: CULTIVATOR
 * All defines related to the cultivator powers.
 */

// Maximum amount of Energy we can have.
#define CULTIVATOR_ENERGY_MAX 1000

// How much energy we get from meditation every 2.5 seconds
#define CULTIVATOR_ENERGY_MEDITATION_POWER 5

// UI location of the Cultivator element
#define CULTIVATOR_UI_SCREEN_LOC "WEST,CENTER-2:15"

// Bonus damage on strikes done while in alignment. Balancing notes: punches have a base 20% miss chance, and this does not stack with martial arts.
#define CULTIVATOR_ALIGNMENT_DAMAGE_BONUS 15

// The max amount of Energy we give from aura farming per second
#define CULTIVATOR_MAX_CULTIVATION_BONUS 3
// The min amount of Energy we give from aura farming per second
#define CULTIVATOR_MIN_CULTIVATION_BONUS 0

// How much does activating the alignment cost
#define CULTIVATOR_ALIGNMENT_ACTIVATION_COST 100

// How much does sustaining the alignment cost
#define CULTIVATOR_ALIGNMENT_UPKEEP_COST 3

// Standard Energy cost defines for Cultivators.
#define CULTIVATOR_ENERGY_TRIVIAL (CULTIVATOR_ENERGY_MAX / 100)
#define CULTIVATOR_ENERGY_MINOR (CULTIVATOR_ENERGY_MAX / 10)
#define CULTIVATOR_ENERGY_MODERATE (CULTIVATOR_ENERGY_MAX / 5)
#define CULTIVATOR_ENERGY_MAJOR (CULTIVATOR_ENERGY_MAX / 2)
#define CULTIVATOR_ENERGY_CRUSHING (CULTIVATOR_ENERGY_MAX)

// Defines SPECIFICALLY for auro farming amounts
#define CULTIVATOR_AURA_FARM_TRIVIAL (CULTIVATOR_MAX_CULTIVATION_BONUS / 100)
#define CULTIVATOR_AURA_FARM_MINOR (CULTIVATOR_MAX_CULTIVATION_BONUS / 10)
#define CULTIVATOR_AURA_FARM_MODERATE (CULTIVATOR_MAX_CULTIVATION_BONUS / 5)
#define CULTIVATOR_AURA_FARM_MAJOR (CULTIVATOR_MAX_CULTIVATION_BONUS / 2)
#define CULTIVATOR_AURA_FARM_CRUSHING (CULTIVATOR_MAX_CULTIVATION_BONUS)

// Cultivator alignment activion/deactivation signals
#define COMSIG_CULTIVATOR_ALIGNMENT_ENABLED "cultivator_alignment_enabled"
#define COMSIG_CULTIVATOR_ALIGNMENT_DISABLED "cultivator_alignment_disabled"

/// Fired before Cultivator alignment armor calc. Used to pass along additional armor increases/decreases to the base value.
/// Args: (datum/action/cooldown/power/cultivator/alignment/alignment_action, list/target_armor_values)
#define COMSIG_CULTIVATOR_MODIFY_ALIGNMENT_ARMOR "cultivator_modify_alignment_armor"

// The trait for Astral Touched's flight upgrades (using AddElementTrait)
#define TRAIT_ASTRAL_TOUCHED_FLIGHT "astral_touched_flight"

/**
 * RESONANT: PSYKER
 * All defines related to the psyker powers.
 */

// Standard stress threshold value for the Psyker's organ.
#define PSYKER_STRESS_STANDARD_THRESHOLD 100
// Standard stress cap for psyker organs.
#define PSYKER_ORGAN_BASE_THRESHOLD 75
// Multiplier added to a Psyker organ's stress threshold for each point invested in the Psyker path.
#define PSYKER_STRESS_THRESHOLD_MULTIPLIER_PER_POINT 0.05

// Standard stress recovery per second before modifiers.
#define PSYKER_STRESS_RECOVERY 1

/// Fired by a Chemotropic gland to collect extra stress recovery rates.
/// Args: (obj/item/organ/resonant/psyker/chemotropic/chemotropic_organ, list/recovery_candidates)
#define COMSIG_PSYKER_CHEMOTROPIC_RECOVERY_CANDIDATES "psyker_chemotropic_recovery_candidates"

// How much meditate recovers.
#define PSYKER_STRESS_MEDITATION_POWER 10
// How much chemotropic gland recovers with substances.
#define PSYKER_STRESS_CHEMOTROPIC_POWER 10

// Standard stress for Psykers. This all goes off of the base organ being 100.
#define PSYKER_STRESS_TRIVIAL (PSYKER_STRESS_STANDARD_THRESHOLD / 100)
#define PSYKER_STRESS_MINOR (PSYKER_STRESS_STANDARD_THRESHOLD / 10)
#define PSYKER_STRESS_MODERATE (PSYKER_STRESS_STANDARD_THRESHOLD / 5)
#define PSYKER_STRESS_MAJOR (PSYKER_STRESS_STANDARD_THRESHOLD / 2)
#define PSYKER_STRESS_CRUSHING (PSYKER_STRESS_STANDARD_THRESHOLD)

// Psyker event tiers.
#define PSYKER_EVENT_TIER_MILD 1
#define PSYKER_EVENT_TIER_SEVERE 2
#define PSYKER_EVENT_TIER_CATASTROPHIC 3

// Psyker event rarities
#define PSYKER_EVENT_RARITY_COMMON 100
#define PSYKER_EVENT_RARITY_UNCOMMON 50
#define PSYKER_EVENT_RARITY_RARE 25
#define PSYKER_EVENT_RARITY_VERYRARE 10

// Standard messages for Psyker Events
#define PSYKER_EVENT_CATASTROPHIC_STANDARD_MESSAGE "You are suddenly hit with a strange sense of clarity, yet also a strange underlying feeling that something is very wrong."

// The trait for Psyker's Levitate power.
#define TRAIT_PSYKER_LEVITATE_FLIGHT "psyker_levitate_flight"

// Efficiency multiplier when using another root's organ
#define PSYKER_MISMATCHED_ORGAN_EFFICIENCY 0.33

/**
 * RESONANT: ABERRANT
 * All defines related to the aberrant powers.
 */

/// The value that the below numbers scale off of, because hunger is a little arbitrary. The reason why is as follows:
/// Starving is 150, Hungry is 250, Fed is 350, Well Fed is 450 Full is 550 and Fat is 600. Fat is a negative soft-cap (you can go above 600) and starving is effectively 0 for our power.
/// So our effective 'range' we want to consider is 150-550 (Starving-Full). We calculate this delta and that is effectively the 0%-100% range of our power's 'resource'
#define ABERRANT_HUNGER_COST_BASE (NUTRITION_LEVEL_FULL - NUTRITION_LEVEL_STARVING)

// Hunger costs, as percentages of a stomach's usable resource range.
#define ABERRANT_HUNGER_TRIVIAL (1 / 100)
#define ABERRANT_HUNGER_MINOR (1 / 10)
#define ABERRANT_HUNGER_MODERATE (1 / 5)
#define ABERRANT_HUNGER_MAJOR (1 / 2)
#define ABERRANT_HUNGER_EXTREME (1)

/// Fired before a raking claw calculates its attack force.
/// Arguments: (obj/item/raking_claw/claw, mob/living/target, list/attack_modifiers)
#define COMSIG_RAKING_CLAW_MODIFY_ATTACK "raking_claw_modify_attack"
/// Fired after a raking claw applies damage to a living target.
/// Arguments: (obj/item/raking_claw/claw, mob/living/target, damage_dealt, unmitigated_damage, obj/item/bodypart/hit_bodypart)
#define COMSIG_RAKING_CLAW_AFTER_DAMAGE "raking_claw_after_damage"
/// Fired after a raking claw finishes butchering a living mob.
/// Arguments: (obj/item/raking_claw/claw, mob/living/target)
#define COMSIG_RAKING_CLAW_BUTCHERED "raking_claw_butchered"

/**
 * RESONANT: IMBUED
 * All defines related to the imbued powers.
 */

/// Fired by /datum/power/imbued_root/enchanted to collect additive percent bonuses to cooldown recovery.
/// Args: (list/recovery_bonus_percents)
#define COMSIG_IMBUED_ENCHANTED_RECOVERY_MODIFIERS "imbued_enchanted_recovery_modifiers"

// Trait that lets you use the riftwalker mechanic.
#define TRAIT_IMBUED_RIFTWALKER "riftwalker"
// Trait that lets you see the riftwalker mechanic.
#define TRAIT_IMBUED_RIFTWALKER_SIGHT_ONLY "riftwalker_sight_only"
// Chance for a standard rift pair to yield a bluespace anomaly core when displaced.
#define RIFTWALKER_STANDARD_RIFT_BLUESPACE_CORE_CHANCE 15
// Chance for a red rift pair to yield a bluespace anomaly core when displaced.
#define RIFTWALKER_RED_RIFT_BLUESPACE_CORE_CHANCE 30

/**MORTAL DEFINES
* I'm literally just using this to define Breacher Knuckle right now
* These things, they take time.
* edit: im also using this to def the mad dog style because it will not allow me to make a new file for melee defines
*/

#define MARTIALART_BREACHERKNUCKLE "breacher knuckle"
#define MARTIALART_MAD_DOG "the mag dog style"

/**
 * MORTAL: WARFIGHTER
 * All defines related to the augmented powers.
 */

// The amount to multiple the effects of all commander powers by.
#define WARFIGHTER_COMMANDER_BASE_MULT 1

// The multiplier bonus for sharing a department with the target as a commander
#define WARFIGHTER_COMMANDER_DEPARTMENT_BONUS 0.3

// The multiplier bonus for being a head of staff as a commander
#define WARFIGHTER_COMMANDER_HEAD_BONUS 0.3

// The global GCD for Warfigher powers
#define WARFIGHTER_COMMANDER_SHARED_COOLDOWN 2 SECONDS

// Trait for the Explosives Specialist power
#define TRAIT_POWER_EXPLOSIVES_SPECIALIST "power_explosives_specialist"

/// Collects additional independent block chances for an active Focused Block.
/// Args: (datum/status_effect/power/focused_block/focused_block_status, list/block_chance_bonuses)
#define COMSIG_POWERS_FOCUSED_BLOCK_BONUS_BLOCK "powers_focused_block_bonus_block"
/// Collects defensive armor penetration for an active Focused Block.
/// Args: (datum/status_effect/power/focused_block/focused_block_status, list/block_armour_penetration_bonuses)
#define COMSIG_POWERS_FOCUSED_BLOCK_BONUS_ARMOUR_PENETRATION "powers_focused_block_bonus_armour_penetration"
/// Queries whether an active Focused Block should decay during its current tick.
/// Args: (datum/status_effect/power/focused_block/focused_block_status)
#define COMSIG_POWERS_FOCUSED_BLOCK_SHOULD_DECAY "powers_focused_block_should_decay"
/// Fired when Focused Block itself successfully blocks an attack.
/// Args: (datum/status_effect/power/focused_block/focused_block_status, current_block_chance)
#define COMSIG_POWERS_FOCUSED_BLOCK_SUCCESSFUL_BLOCK "powers_focused_block_successful_block"
/// Queries whether a successful Focused Block should avoid its shield damage or chance-loss cost.
/// Args: (datum/status_effect/power/focused_block/focused_block_status)
#define COMSIG_POWERS_FOCUSED_BLOCK_PREVENT_BLOCK_COST "powers_focused_block_prevent_block_cost"

// Martial Art define for Tchotchke Style
#define MARTIALART_TCHOTCHKE_STYLE "tchotchke style"

/**
 * MORTAL: Augmented
 * All defines related to the augmented powers.
 */

// Max quality on augments
#define AUGMENTED_PREMIUM_QUALITY_MAX 100

// The quality you start with at roundstart
#define AUGMENTED_PREMIUM_QUALITY_START 75

// How often augments will normally lose quality, and how much.
#define AUGMENTED_DECAY_INTERVAL 4 MINUTES
#define AUGMENTED_DECAY_AMOUNT 1

// Thresholds for Premium Quality tiers. As long as it is above the number = all is good
#define AUGMENTED_PREMIUM_THRESHOLD_OPTIMAL (AUGMENTED_PREMIUM_QUALITY_MAX * 0.75)
#define AUGMENTED_PREMIUM_THRESHOLD_HIGH (AUGMENTED_PREMIUM_QUALITY_MAX * 0.50)
#define AUGMENTED_PREMIUM_THRESHOLD_MEDIUM (AUGMENTED_PREMIUM_QUALITY_MAX * 0.25)
#define AUGMENTED_PREMIUM_THRESHOLD_LOW (AUGMENTED_PREMIUM_QUALITY_MAX * 0)

// Percentage mods for quality.
#define AUGMENTED_PREMIUM_QUALITY_TRIVIAL (AUGMENTED_PREMIUM_QUALITY_MAX / 100)
#define AUGMENTED_PREMIUM_QUALITY_MINOR (AUGMENTED_PREMIUM_QUALITY_MAX / 10)
#define AUGMENTED_PREMIUM_QUALITY_MODERATE (AUGMENTED_PREMIUM_QUALITY_MAX / 5)
#define AUGMENTED_PREMIUM_QUALITY_MAJOR (AUGMENTED_PREMIUM_QUALITY_MAX / 2)
#define AUGMENTED_PREMIUM_QUALITY_CRUSHING (AUGMENTED_PREMIUM_QUALITY_MAX)

// The amount of performance from each. We expect high to be the norm, so that is our 1, instead of optimal.
#define AUGMENTED_PREMIUM_EFFICIENCY_OPTIMAL 1.2
#define AUGMENTED_PREMIUM_EFFICIENCY_HIGH 1
#define AUGMENTED_PREMIUM_EFFICIENCY_MEDIUM 0.85
#define AUGMENTED_PREMIUM_EFFICIENCY_LOW 0.6
#define AUGMENTED_PREMIUM_EFFICIENCY_BROKEN 0

// Refurbish steps
#define AUGMENTED_REFURBISH_OPEN "open"
#define AUGMENTED_REFURBISH_PARTS "parts"
#define AUGMENTED_REFURBISH_CALIBRATE "calibrate"
#define AUGMENTED_REFURBISH_CLOSE "close"

// Used for the prefs to shorthand tell there's nothing in the right or left arm augment slot.
#define AUGMENTED_NO_AUGMENT "None"

// Arm selection overrides for augmented powers.
#define AUGMENTED_ARM_USE_PREFS 0
#define AUGMENTED_ARM_LEFT 1
#define AUGMENTED_ARM_RIGHT 2
#define AUGMENTED_ARM_BOTH 3
