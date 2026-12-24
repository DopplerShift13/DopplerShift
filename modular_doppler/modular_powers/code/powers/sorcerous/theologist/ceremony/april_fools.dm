/// Silly april fools objectives. These should only roll on April Fools as a throw-away gag.

/*
 * Spend time in THE nr1 location for character development
 */
/datum/ceremonial_objective/location/dorms4
	name = "Escapism"
	description = "Spend 10 minutes in Dormitory 4 (or just, the Dormitories in general)."
	area_type = list(/area/station/commons/dorms)
	location_name = "Dormitory 4"

/// A joke's only funny if its not made too often. I don't want to code in rarity just for this edge-case.
/datum/ceremonial_objective/location/dorms4/eligible()
	return (prob(33) && check_holidays(APRIL_FOOLS))
