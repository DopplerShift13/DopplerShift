/area/awaymission/tranquildrop //Doppler event map by CelineTheYeen. Spa resort on Truth and a few adjacent areas.
	name = "The Tranquil Drop"
	icon_state = "away"
	static_lighting = FALSE
	requires_power = FALSE
	default_gravity = STANDARD_GRAVITY

/area/awaymission/tranquildrop/outside
	name = "Truth Tundra"
	base_lighting_alpha = 120
	base_lighting_color = "#ffffff56"
	icon_state = "awaycontent1"

/area/awaymission/tranquildrop/gas_station
	name = "Pearly's"
	icon_state = "awaycontent2"

/area/awaymission/tranquildrop/employee_housing
	name = "Employee Quarters"
	icon_state = "awaycontent3"

/area/awaymission/tranquildrop/sheriff_office
	name = "Sheriff Office"
	icon_state = "awaycontent4"

/obj/effect/landmark/awaystart/tranquildrop
	name = "The Tranquil Drop away spawn"
	id = AWAYSTART_TRANQUILDROP

// Ghost Roles

/obj/effect/mob_spawn/ghost_role/human/tranquilhotel
	name = "Tranquil Drop Onsen (Hotspring Resort) Staff sleeper"
	desc = "A lifeform stasis unit. These are nominally produced to support long haul travel or to conserve resources in \
	Deep Space installations, but they also serve a thriving secondary market for people who cannot sleep soundly."
	prompt_name = "onsen staff"
	icon_state = "sleeper"
	outfit = /datum/outfit/tranquilstaff
	you_are_text = "You are a staff member of the Tranquil Drop Onsen Resort."
	flavour_text = "In the shielded mountain valleys of Truth, near the larger Cybersun-funded mining settlement of Shinsekai, there \
	is the Tranquil Drop Onsen to cater to weary laborers and bored scientists. Today is a big day as Pallas has rented out the resort \
	and you are the Help meant to make sure they enjoy their stay."
	spawner_job_path = /datum/job/onsen

/obj/effect/mob_spawn/ghost_role/human/tranquilhotel/create(mob/mob_possessor, newname)
	. = ..()

/obj/effect/mob_spawn/ghost_role/human/tranquilhotel/special(mob/living/new_spawn)
	. = ..()
	var/datum/bank_account/remote/bank_account = new(new_spawn.real_name, SSjob.get_job_type(/datum/job/unassigned))
	bank_account.replaceable = FALSE
	new_spawn.add_mob_memory(/datum/memory/key/account, remembered_id = bank_account.account_id)

/obj/effect/mob_spawn/ghost_role/human/tranquilhotelmanager
	name = "Tranquil Drop Onsen (Hotspring Resort) Manager sleeper"
	desc = "A lifeform stasis unit. These are nominally produced to support long haul travel or to conserve resources in \
	Deep Space installations, but they also serve a thriving secondary market for people who cannot sleep soundly."
	prompt_name = "onsen manager"
	icon_state = "sleeper"
	outfit = /datum/outfit/tranquilmanager
	you_are_text = "You are a staff member of the Tranquil Drop Onsen Resort."
	flavour_text = "In the shielded mountain valleys of Truth, near the larger Cybersun-funded mining settlement of Shinsekai, there \
	is the Tranquil Drop Onsen to cater to roudy laborers and complaining scientists. Today is a big day as Pallas has rented out the resort. \
	You've had miners swing picks at you and mercenaries try to threaten your life, so when you said you were going to quit, your boss said \
	\"Here's a gun.\" and promoted you to Management. Prove you deserve the extra pay and unregistered firearm by making sure they enjoy their stay."
	spawner_job_path = /datum/job/onsen/manager

/obj/effect/mob_spawn/ghost_role/human/tranquilhotelmanager/create(mob/mob_possessor, newname)
	. = ..()

/obj/effect/mob_spawn/ghost_role/human/tranquilhotelmanager/special(mob/living/new_spawn)
	. = ..()
	var/datum/bank_account/remote/bank_account = new(new_spawn.real_name, SSjob.get_job_type(/datum/job/unassigned))
	bank_account.replaceable = FALSE
	new_spawn.add_mob_memory(/datum/memory/key/account, remembered_id = bank_account.account_id)

/obj/effect/mob_spawn/ghost_role/human/tranquilgas
	name = "Tranquil Drop Pearly's Staff sleeper"
	desc = "A lifeform stasis unit. These are nominally produced to support long haul travel or to conserve resources in \
	Deep Space installations, but they also serve a thriving secondary market for people who cannot sleep soundly."
	prompt_name = "pearly's staff"
	icon_state = "sleeper"
	outfit = /datum/outfit/tranquilstaff
	you_are_text = "You are a gas clerk near the Tranquil Drop Onsen Resort."
	flavour_text = "In the shielded mountain valleys of Truth, near the larger Cybersun-funded mining settlement of Shinsekai, there \
	is the Tranquil Drop Onsen to cater to weary laborers and bored scientists. You have nothing to do with that, you're just some gas station clerk \
	who probably is saving up Libre until the day you can leave this wretched rock of toil and agony."
	spawner_job_path = /datum/job/pearly

/obj/effect/mob_spawn/ghost_role/human/tranquilgas/create(mob/mob_possessor, newname)
	. = ..()

/obj/effect/mob_spawn/ghost_role/human/tranquilgas/special(mob/living/new_spawn)
	. = ..()
	var/datum/bank_account/remote/bank_account = new(new_spawn.real_name, SSjob.get_job_type(/datum/job/unassigned))
	bank_account.replaceable = FALSE
	new_spawn.add_mob_memory(/datum/memory/key/account, remembered_id = bank_account.account_id)

/obj/effect/mob_spawn/ghost_role/human/tranquilsheriff
	name = "Port Safety Sheriff sleeper"
	desc = "A lifeform stasis unit. These are nominally produced to support long haul travel or to conserve resources in \
	Deep Space installations, but they also serve a thriving secondary market for people who cannot sleep soundly."
	prompt_name = "sheriff"
	icon_state = "sleeper"
	outfit = /datum/outfit/sheriff
	you_are_text = "You are a sheriff stationed near the Tranquil Drop Onsen Resort."
	flavour_text = "The Port Safety Commission often has to pay highly for posistions on Truth because of how unpopular of an assignment \
	it is and either you fell for the pay or were crazy enough to seek the thrill of one of the worse postings out there. Atleast there's some \
	places nearby to get some coffee and talk to some normal people, many out here don't even have that luxury."
	spawner_job_path = /datum/job/sheriff

/obj/effect/mob_spawn/ghost_role/human/tranquilsheriff/create(mob/mob_possessor, newname)
	. = ..()

/obj/effect/mob_spawn/ghost_role/human/tranquilsheriff/special(mob/living/new_spawn)
	. = ..()
	var/datum/bank_account/remote/bank_account = new(new_spawn.real_name, SSjob.get_job_type(/datum/job/unassigned))
	bank_account.replaceable = FALSE
	new_spawn.add_mob_memory(/datum/memory/key/account, remembered_id = bank_account.account_id)

// Jobs and Outfits

/datum/job/onsen
	title = "Onsen Staff"

/datum/job/onsen/manager
	title = "Onsen Manager"

/datum/job/pearly
	title = "Pearly's Fuel Station Clerk"

/datum/job/sheriff
	title = "Port Safety Sheriff"

/obj/item/card/id/away/onsen
	name = "Staff ID"
	desc = "A staff ID, can be used for local businesses and maintenance locations."
	trim = /datum/id_trim/away

/obj/item/card/id/away/onsen/cop
	name = "Sheriff ID"
	desc = "A sheriff ID, issued by the Port Safety."

//YEEHAW PARTNER
/obj/item/storage/belt/holster/detective/sheriff
	name = "sheriff's holster"

/datum/outfit/tranquilstaff
	name = "Onsen Staff"
	uniform = /obj/item/clothing/under/frontier_colonist
	shoes = /obj/item/clothing/shoes/laceup
	back = /obj/item/storage/backpack/satchel/leather
	l_pocket = /obj/item/modular_computer/pda
	id = /obj/item/card/id/away/onsen
	box = /obj/item/storage/box/survival
	backpack_contents = list(
		/obj/item/stack/spacecash/c1000 = 2,
	)

/datum/outfit/tranquilmanager
	name = "Onsen Manager"
	uniform = /obj/item/clothing/under/suit/black_really
	shoes = /obj/item/clothing/shoes/laceup
	back = /obj/item/storage/backpack/satchel/leather
	l_pocket = /obj/item/modular_computer/pda
	id = /obj/item/card/id/away/onsen
	box = /obj/item/storage/box/survival
	backpack_contents = list(
		/obj/item/stack/spacecash/c1000 = 5,
		/obj/item/gun/energy/pulse/pistol/m1911 = 1,
	)

/datum/outfit/sheriff
	name = "Port Safety Sheriff"
	uniform = /obj/item/clothing/under/rank/security/doppler/guard
	suit = /obj/item/clothing/suit/jacket/officer/doppler/ps_b2
	shoes = /obj/item/clothing/shoes/jackboots/sec
	head = /obj/item/clothing/head/hats/sec_cattleman
	back = /obj/item/storage/backpack/satchel/sec
	belt = /obj/item/storage/belt/holster/detective/sheriff
	gloves = /obj/item/clothing/gloves/color/black/security
	l_pocket = /obj/item/modular_computer/pda
	r_pocket = /obj/item/restraints/handcuffs
	id = /obj/item/card/id/away/onsen/cop
	box = /obj/item/storage/box/survival/security
	backpack_contents = list(
		/obj/item/stack/spacecash/c1000 = 5,
		/obj/item/assembly/flash/handheld = 1,
		/obj/item/gun/ballistic/revolver/c38/detective = 1,
	implants = list(/obj/item/implant/mindshield)
	)
