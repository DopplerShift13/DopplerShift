//file defining species changes

//hominin
/datum/species/human/get_species_description()
	return "Fleshy bipeds originating from the Sol system's Earth, \
	though also found on Martian and Venusian colonies."

/datum/species/human/get_species_lore()
	return list("Hominins, or Humans, have a complicated history of endless war and strife. Unlike most species, much of the past of Hominins involves fighting over power, fame, and resources, \
	no matter the price. Nowadays, such conflict has ceased, after the Scarlet War nearly drove them to extinction. With the advent of Pinnacle, many humans see the modern day \
	as a new age of peace to be cared for and moderated in caution.",

	"When creating a Hominin, good questions to ask include: what are your character's thoughts on the Scarlet War? Do they feel that today truly is a new age of peace, \
	or do they feel that such a tragedy could happen again? Are they familiar with Sol's colonies, and if so, did they come from one, or were they born in Pinnacle?"
	)

//lepidopteran
/datum/species/moth/get_species_description()
	return "A species of moth-like bipeds, hailing from a fleet \
	which bears a lost history and hardy community."

/datum/species/moth/get_species_lore()
	return list("The Lepidopterans, or the Mothkin as they're more commonly known, are a species of moth-like bipeds who live among a grand fleet of starships known as the Mothic Fleet. \
	Nowadays, however, they also occupy an important cultural part of Convergence III's vast, sprawling megacities.",

	"Not much is known in the modern day on the origin of the Mothic Fleet. Much of old knowledge is irreversably lost. Mothkin culture heavily involves a spiteful optimism, \
	with many mourning this past but looking forward to the bright future.",

	"When creating a Lepidopteran, good questions to ask include: does your character come from the fleet, or were they born locally? If they came from the fleet, do they miss it? \
	How do they feel about the Mothic Fleet's lost history - if they have thoughts on it at all?"
	)

//soleilan
/datum/species/ethereal
	name = "Soleilan"
	plural_form = "Soleilans"
	inherent_traits = list(
		TRAIT_MUTANT_COLORS,
		TRAIT_FIXED_MUTANT_COLORS, // Has a separate pref for mutant color
		TRAIT_RESISTHEAT //bonus! people of the sun would have no such trouble
	)

/datum/species/ethereal/get_physical_attributes()
	return "Soleilans process electricity as their power supply, not food, and are somewhat resistant to it.\
		They do so via their crystal core, their equivalent of a human heart, which will also encase them in a reviving crystal if they die.\
		They have an inherent heat immunity, but their shell is thin and easily penetrated."

/datum/species/ethereal/get_species_description()
	return "A people born and forged in suns, the Soleilans, \
	or Sunfolk, are heat-immune constructs of crystalline composition \
	and unknown origin."

/datum/species/ethereal/get_species_lore()
	return list("A species of crystalline bipeds who originate from the Sol system's sun, the Soleilans are a people born of starfire, living within cities veiled by the outer edge of the star. \
	Soleilan cities are comparable to space-station architecture - while the species is remarkably immune to pressure and temperature based hazards, Soleilans find comfort in sealed, less-pressurized spaces. \
	Soleilans and Hominins have an intertwined history, both originating from the same Sol system and being the first meeting between two different sophont species. \
	For a long time, Soleilans and Hominins lived among eachother before the forming of Pinnacle.",

	"When creating a Soleilan, good questions to ask include: which sun does your character come from? Do they come from the main Sol or Pinnacle sun-city, or somewhere farther away? \
	Do they prefer it inside of a sun-city, or do they live among Pinnacle's colonies?"
	)

//lacertian
/datum/species/lizard
	name = "Lacertian"
	plural_form = "Lacertians"
	inherent_traits = list(
		TRAIT_MUTANT_COLORS,
		TRAIT_BEAST_EMPATHY, //bonus! beast empathy for the species from the planet with all the beasts. lizards feel kinda boring otherwise in terms of mechanics
	)

/datum/species/lizard/create_pref_temperature_perks()
	var/list/to_add = list()

	to_add += list(list(
		SPECIES_PERK_TYPE = SPECIES_NEUTRAL_PERK,
		SPECIES_PERK_ICON = "thermometer-empty",
		SPECIES_PERK_NAME = "Cold-blooded",
		SPECIES_PERK_DESC = "Lizardpeople have higher tolerance for hot temperatures, but lower \
			tolerance for cold temperatures. Additionally, they cannot self-regulate their body temperature - \
			they are as cold or as warm as the environment around them is. Stay warm!",
	))
	to_add += list(list(
		SPECIES_PERK_TYPE = SPECIES_POSITIVE_PERK,
		SPECIES_PERK_ICON = "fa-fish",
		SPECIES_PERK_NAME = "Survivalist",
		SPECIES_PERK_DESC = "Lacertians are naturally adept at living off the land; catching fish and taming beasts better than others."
	))

	return to_add

/datum/species/lizard/get_physical_attributes()
	return "Lacertians can withstand slightly higher temperatures than most species, but they are very vulnerable to the cold \
	and can't regulate their body-temperature internally, making low-temperature environments extremely deadly to them."

/datum/species/lizard/get_species_description()
	return "A species of cold-blooded bipeds who \
	hail from the far-away Balam system. A people hardened \
	by an adjustment to its highly hostile fauna."

/datum/species/lizard/get_species_lore()
	return list("The Balam system is one whos only habitable planets are hot, close to the sun, and full of hyperevolved, hostile megafaunas. While some see the Lacertians' upbringing here as unlucky, \
	it has made the species' culture one which is hardy and community-focused in combination with their symbiotic relationship with the Teshari, a mindset which would eventually lead to the forming of Pinnacle.",

	"Most modern Lacertians, or Lizardfolk to the physiology-uninclined, live among small, well-defended Goetian colonies alongside the Teshari, as the temperature of Goetia II is most suited to their anatomy, \
	and their knowledge of megafauna defense is incredibly useful in such a similar environment.",

	"When creating a Lacertian, good questions to ask include: does your character come from Balam, or were they born within Pinnacle's safety? Is your character well-versed in Balam's and Goetia's megafauna, \
	or are they less familiar with such towering beasts? How do they feel about working on such a cold planet - do they hate the environment, or like the danger?"
	)

//altershells and holoshells
/datum/species/android
	name = "Altershell"
	plural_form = "Altershells"

/datum/species/android/get_physical_attributes()
	return "Altershells are almost, but not quite, identical to a fully augmented biped. \
	Unlike those, though, they're completely immune to toxins, don't have blood or organs (besides their head), don't get hungry, and can reattach their limbs! \
	That said, an EMP will devastate them and they cannot process chemical reagents."

/datum/species/android/get_species_description()
	return "The first ever fully-synthetic sophont species, \
	developed on Harmony IV-B by Pinnacle to expand the moon's population \
	in the colony's early days, when the workforce was direly needed."

/datum/species/android/get_species_lore()
	return list(
		"In the early days of the Pinnacle colonies, volunteers were hard to come by. Harmony IV-B proved especially unpopular and difficult to colonize, lacking the attractive danger of Goeta II, \
		while also lacking the sheer habitability of Convergence III. Thus, a small team of Pinnacle scientists designed the Altershell, a fully-synthetic sophont species constructed originally for \
		bolstering the workforce and community of Harmonian colonies. Now, however, they're fully and more properly recognized as their own species bearing their own culture, one which primarily revolves \
		around the freedom their synthetic form offers.",

		"When creating an Altershell, good questions to ask include: where was your character's body built, and perhaps, by who, if they even know? Were they built with a purpose in mind? Do they feel \
		self-conscious about their entirely synthetic nature, or do they take pride in it?"
	)

/datum/species/android/holosynth
	name = "Holoshell"
	plural_form = "Holoshells"

/datum/species/android/holosynth/get_species_description()
	return "Holoshells are a subtype of Altershells, comprised of hardlight and compacted into a handy reusable pen."

/datum/species/android/holosynth/get_species_lore()
	return list("During the development of Altershells, Holoshells were developed as a more portable, lightweight counterpart, originally made for data management. Much like their more-solid counterparts, \
	they have since been recognized as their own species, similar in culture to Altershells.",

	"When creating a Holoshell, good questions to ask include: where was your character's hardlight-blueprint designed, and perhaps, by who? Were they built with a purpose in mind? Do they feel \
	self-conscious about their entirely synthetic nature, or do they take pride in it?"
	)

//hemophages
/datum/species/human/genemod/hemophage/get_species_description()
	return "Past bio-weapons and products of the Sol system's Scarlet War, \
	bearing a culture of mourning and respect, Hemophages are the closest \
	real thing to a folkloric vampire."

/datum/species/human/genemod/hemophage/get_species_lore()
	return list("During the Scarlet War - the last of the Hominins' major conflicts - the Hemophage was developed from clones of old soldiers, re-engineered for higher degradability and combat prowess. \
	As the Hemophages turned on their cruel creators, the war lost its meaning as a battle between factions, and simply became a blind fight for survival amidst a rightfully-angry species of bioweapon. \
	Nowadays, mourning and respect of loss are the two greatest aspects of Hemophagic culture; mourn the dead at your feet, and continue in their name. Learn to regret, because to do so is to learn to respect.",

	"When creating a Hemophage, good questions to ask include: how does your character feel about the Scarlet War? Do they feel a sense of cultural guilt, or do they prefer a modern-optimistic outlook? \
	Hemophages often live long lives - just how old are they, and do they remember the Scarlet War? Were they born within Sol, or Pinnacle?"
	)

//gaians
/datum/species/pod
	name = "Gaian"
	plural_form = "Gaians"

/datum/species/pod/get_species_description()
	return "An artificially-designed species of sophont plants created by \
	the same Pinnacle team who designed Altershells during an experiment gone wrong. \
	Despite their accidental creation, Gaians have flourished into a species of their own."

/datum/species/pod/get_species_lore()
	return list("Gaians are a nascent species to the universe, only having come into being within the past fifty years, give or take a decade. Despite this, they have easily integrated into Pinnacle society, \
	and have quickly become recognized as a proper species. Due to their nascency, Gaians can often be awkward, but their culture is very social in spite of this, heavily revolving around communal activity.",

	"When creating a Gaian, good questions to ask include: where was your character grown? Typically, Gaians resemble existing plants to some degree as a blueprint - what plant does yours resemble? \
	Were they one of the original Gaians grown, or are they a new growth - and if so, who grew them, if anyone in particular?"
	)

//metamorphids
/datum/species/golem
	name = "Metamorphid"
	plural_form = "Metamorphids"

/datum/species/golem/get_species_description()
	return "A species of animate construct native to Goetia II, the Metamorphids are a species \
	of sophont, nocturnally-shapeshifting, metamorphic rock, constructed in biped formations by an \
	unknown architect."

/datum/species/golem/get_species_lore()
	return list("It's unknown even to Metamorphids (or Golems, to the layman) where their people come from. Of course, they originate from Goetia II, but as a species of construct, there must have been a designer. \
	This great mystery has given rise to a culture of knowledge and information among Metamorphids - scholars are prized among their communities, and much of their Goetian colonies have \
	schools as the centerpoints of their architecture.",
	"Metamorphids have the odd ability to shapeshift while sleeping, able to alter their form while dreaming. Any given Metamorphid might just look different between today and tomorrow.",

	"When creating a Metamorphid, good questions to ask include: how does your character feel about the unknown nature of their original architect? Do they engage in Metamorphids' highly education-oriented culture, \
	or do they reject it? Do they utilize their shapeshifting at all, and if so, what for? Are they one of the original Metamorphids, or were they constructed by another?"
	)

//gastronid
/datum/species/snail
	name = "Gastronid"
	plural_form = "Gastronids"
	inherent_traits = list(
		TRAIT_MUTANT_COLORS,
		TRAIT_MESON_VISION, //bonus! snails get innate meson, good for optimizing their slow movement by seeing where they're going. also, i think they just deserve something new and fun :)
		TRAIT_NO_SLIP_ALL,
	)

/datum/species/snail/create_pref_unique_perks()
	var/list/to_add = list()
	to_add += list(list(
		SPECIES_PERK_TYPE = SPECIES_POSITIVE_PERK,
		SPECIES_PERK_ICON = FA_ICON_EYE,
		SPECIES_PERK_NAME = "Meson-Antennae",
		SPECIES_PERK_DESC = "Gastronid antennae provide them the equivalent of innate meson vision.",
	))
	to_add += list(list(
		SPECIES_PERK_TYPE = SPECIES_NEUTRAL_PERK,
		SPECIES_PERK_ICON = FA_ICON_RUNNING,
		SPECIES_PERK_NAME = "Turbo",
		SPECIES_PERK_DESC = "Gastronids walk and run very slow, but crawl around very fast. While crawling, they leave a trail of slippery slime behind them.",
	))
	to_add += list(list(
		SPECIES_PERK_TYPE = SPECIES_NEUTRAL_PERK,
		SPECIES_PERK_ICON = FA_ICON_SHRIMP,
		SPECIES_PERK_NAME = "Shelled",
		SPECIES_PERK_DESC = "The back of a Gastronid is covered in an armored shell, which is effectively an unremovable backpack. \
			Good for keeping your things from being stolen, but bad for needing to wear a MODsuit, or disguising.",
	))
	to_add += list(list(
		SPECIES_PERK_TYPE = SPECIES_NEGATIVE_PERK,
		SPECIES_PERK_ICON = FA_ICON_SKULL_CROSSBONES,
		SPECIES_PERK_NAME = "Salty",
		SPECIES_PERK_DESC = "Being evolved from snails, Gastronids are extremely susceptible to salt, which burns them.",
	))
	to_add += list(list(
		SPECIES_PERK_TYPE = SPECIES_NEGATIVE_PERK,
		SPECIES_PERK_ICON = FA_ICON_HAND_FIST,
		SPECIES_PERK_NAME = "Squishy",
		SPECIES_PERK_DESC = "Gastronids are squishy and slimy, making their punches and kicks far less effective than other species.",
	))
	return to_add

/datum/species/snail/get_species_description()
	return "Viscous snail-like folk hailing from a destroyed homeworld, \
	the Gastronids now live among the sparse cities and long canals of \
	Convergence III's swamp-moon, Haze III-B."

/datum/species/snail/get_species_lore()
	return list(
		"Before arriving at Pinnacle, the Gastronids were an obscure, unknown species. However, after their homeworld was razed by an invasive predator only known now by name as the Sparrids, they migrated \
		in search of new habitable worlds, coincidentally stumbling upon post-colonization, post-centralization Pinnacle. This makes the Gastronids a new entry to the galactic scene, a fact that initially induced some cultural whiplash. \
		Since then, however, the Gastronids have settled in well on Haze III-B, even expanding on colonial efforts, resulting in Haze colonies having an interesting mix of architecture between utility-oriented biodomes and large, almost \
		skyscraper-like housing units defined by a colorful, polygonal aesthetic.",

		"When creating a Gastronid, good questions to ask include: how does your character feel about the Sparrids? Do they feel as if the Gastronids are safe now, or do they feel that a similar event could happen again? \
		Do they live among the primary Gastronid colonies on Haze, or elsewhere? If your character is a Gastronid of the elderly variety, do they remember the Sparrids?"
	)

//ichorid
/datum/species/plasmaman
	name = "Ichorid"
	plural_form = "Ichorids"

/datum/species/plasmaman/get_species_description()
	return "Ichorids are the result of Ichor accidents, \
	occurring when an individual is exposed to Ichor for significant periods of time. \
	The result is a living skeleton with an Ichor shell, igniting when exposed to oxygen."

/datum/species/plasmaman/get_species_lore()
	return list("To look at an Ichorid is to look at the history of an incident. The skeleton of another once-living person, now come to life itself with a new sophoncy and personality. While technically considered an independent species, \
		they typically choose to reintegrate into the species and culture their old body once belonged to. Despite their accidental nature, Ichorids are met with acceptance, alongside the same freedoms that any sophont deserves.",

		"When creating an Ichorid, good questions to ask include: what happened to your character's original body to kill them and turn their skeleton into an Ichorid? Some Ichorids retain vague memories of what happened to their \
		old body - does yours? Do they feel self-conscious about their accidental nature, or do they take a countercultural pride in it?"
	)

//ramatan
/datum/species/ramatan
	inherent_traits = list(
		TRAIT_MUTANT_COLORS,
		TRAIT_EXPERT_FISHER,
		TRAIT_RESISTHIGHPRESSURE, //bonus! ramatae come from a gas giant, which has evolved them a resistance to high pressures. ramatae are boring by default imo, i wanted to give them something extra to toy with
	)

/datum/species/ramatan/get_species_description()
	return "An odd species of cartilagenous bipeds living primarily \
	among the floating islands of Shrapnel V, after coming through an anomaly \
	at the gas giant's center."

/datum/species/ramatan/get_species_lore()
	return list("The Ramatae are entirely anomalous in nature. Their body composition is primarily bone cartilage, and despite that, they're a rather durable people. Not much is known of their long-term history, other than \
	having recently come through the anomaly at the center of Shrapnel V, and settling among its floating microatmospheric islands before making contact with Pinnacle. Even in Ramatae culture, the question of where they come from \
	is a mystery - but one would think they would know, given that they're the ones who came through. Yet, somehow, no Ramatan knows, as if their memory was intentionally wiped of a past; a popular theory.",

	"When creating a Ramatan, good questions to ask include: does your character live among Shrapnel V's island villages, or elsewhere? Do they have any thoughts on the Ramatae's mysterious origins, and if so, what are they?"
	)

/datum/species/ramatan/create_pref_unique_perks()
	var/list/to_add = list()

	to_add += list(
		list(
			SPECIES_PERK_TYPE = SPECIES_POSITIVE_PERK,
			SPECIES_PERK_ICON = FA_ICON_GAUGE_HIGH,
			SPECIES_PERK_NAME = "Incompressable",
			SPECIES_PERK_DESC = "Due to their origin among a gas giant, Ramatae are highly resistant to high pressures.",
		),
		list(
			SPECIES_PERK_TYPE = SPECIES_POSITIVE_PERK,
			SPECIES_PERK_ICON = "bone",
			SPECIES_PERK_NAME = "50% Boneless",
			SPECIES_PERK_DESC = "Ramatae have cartilage skeletons, making bone wounds barely a concern.",
		),
		list(
			SPECIES_PERK_TYPE = SPECIES_NEGATIVE_PERK,
			SPECIES_PERK_ICON = "fa-volume-xmark",
			SPECIES_PERK_NAME = "Keep Quiet",
			SPECIES_PERK_DESC = "Ramatae, while adept at sign language and making /noises,/ have underdeveloped larynxes incapable of verbal speech.",
		),
	)

	return to_add

//teshari
/datum/species/teshari/get_species_description()
	return "A species of raptoral avian who hail from the same Balam system \
	as the Lacertians, living now among them on Goetia II. Highly carnivorous, leading to \
	a symbiotic relationship with Lacertian hunters."

/datum/species/teshari/get_species_lore()
	return list("In the cruel, dangerous worlds of the Balam system, only the strongest survives. But strength does not always come conventionally - for the Teshari and Lacertians, it came from a symbiotic relationship. \
	The Teshari, as an exceptionally agile carnivore, would intentionally aggravate the system's megafauna, while Lacertian hunters would go for the kill. Even in the modern day, this relationship continues, but more as ceremonial hunts. \
	Whether it be on Goetia or within Balam, the link between the two species is celebrated with the death of great beasts, and the feast that follows.",

	"When creating a Teshari, good questions to ask include: does your character come from Balam, or were they born within Pinnacle? Some see the ceremonial hunts as overly-indulgent or cruel - how does your character see them, and do they participate? \
	If they do, do they enjoy the hunts, or are they in it only for the feast which follows?"
	)

//zoanir
/datum/species/jelly/roundstartslime
	name = "Zoanir"
	plural_form = "Zoanir"

/datum/species/jelly/roundstartslime/get_species_description()
	return "The result of Sol experiments some time between the Scarlet War and Pinnacle, \
	the Zoanir are a species of biped comprised entirely of jellyfish-like slime, \
	coalesced around a central core."

/datum/species/jelly/roundstartslime/get_species_lore()
	return list("For a time after the Scarlet War, the available workforce was extremely low, mostly due to the equally low population. Scientists were trying all sorts of ways to create artificial life, and the only one to succeed at the time was the Zoanir, \
	a species entirely grown from an artificial material akin to jellyfish membrane. Before efforts to equalize sophont rights began, Zoanir were primarily employed for precision work where human hands were too big, but a malleable slime form would suit perfectly. \
	Since then, however, the Zoanir have been recognized as their own species and culture, and have integrated well into various Pinnacle colonies.",

	"When creating a Zoanir, good questions to ask include: where was your character grown? Were they lab-grown like the original Zoanir, or were they born more conventionally? If lab-grown, was it for a purpose? \
	Do they feel bitter about the Zoanir's ancient past as a workforce replacement?"
	)
