/datum/job/detective
	// moves this job over to service to reflect their non-port safety status. they keep the gun tho >:3

	display_order = JOB_DISPLAY_ORDER_INVESTIGATOR
	paycheck_department = ACCOUNT_SRV
	departments_list = list(
		/datum/job_department/service,
		)

	// removes unused tg revolver and ammo from the detective's mail goodies list, adds the new ammo and some detectivey stuff to fill out the missing slots.
	mail_goodies = list(
		/obj/item/storage/fancy/cigarettes = 25,
		/obj/item/ammo_box/magazine/ammo_stack/c6ng/full = 5,
		/obj/item/ammo_box/magazine/ammo_stack/c6ng/full/rubber = 5,
		/obj/item/reagent_containers/cup/glass/bottle/whiskey = 2,
		/obj/item/toy/crayon/white = 1,
		/obj/item/pen/fountain = 2,
		/obj/item/storage/box/evidence = 5,
		/obj/item/card/id/advanced/plainclothes = 5,
	)


// removes their baton
/datum/outfit/job/detective
	name = "Investigator"
	backpack_contents = list(
		/obj/item/detective_scanner = 1,
		/obj/item/storage/box/evidence = 1,
		)


// makes their PDA not red
/obj/item/modular_computer/pda/detective
	name = "investigator PDA"
	greyscale_colors = "#805A2F#3f444d"
	inserted_item = /obj/item/pen/fountain
	starting_programs = list(
		/datum/computer_file/program/records/security,
	)
