// BDM megafauna drops loot and karim rifle

/mob/living/simple_animal/hostile/megafauna/blood_drunk_miner/Initialize(mapload) ///We add on init to change the loot table and add the karim + disk
	. = ..()
	loot += list(
		/obj/item/gun/ballistic/automatic/karim,
		/obj/item/disk/design_disk/karim_magazines,
	)

/obj/item/disk/design_disk/karim_magazines
	name = "meontological data-disk"
	desc = "Has the tool forgotten its purpose? It prunes!; but no, it instead quivers in uncertainty at the task ahead. \
		The whole meaning of Violence is realized through a carbonized barrel. Who did this belong to? Was there any purpose to \
		their life besides the bubbling-bubbling of bloodsheed? ...\n \nWas this even a person?\n \nLets you print Karim magazines at an autolathe."
	color = "#2c0d0d" //me when the sprite is literally code

/obj/item/disk/design_disk/karim_magazines/Initialize(mapload)
	. = ..()
	blueprints += new /datum/design/karim_magazine
	blueprints += new /datum/design/karim_magazine/minebot

/datum/design/karim_magazine
	name = "Karim Pulse Rifle Magazine"
	id = "karim_mag"
	build_type = AUTOLATHE
	materials = list(
		/datum/material/iron = SHEET_MATERIAL_AMOUNT * 5,
		/datum/material/diamond = SHEET_MATERIAL_AMOUNT * 1.5,
	)
	build_path = /obj/item/ammo_box/magazine/karim
	category = list(RND_CATEGORY_IMPORTED)

/datum/design/karim_magazine/minebot
	name = "Karim Pulse Rifle Passthrough Magazine"
	id = "karim_mag_minebot"
	materials = list(
		/datum/material/iron = SHEET_MATERIAL_AMOUNT * 5,
		/datum/material/diamond = SHEET_MATERIAL_AMOUNT * 1.5,
		/datum/material/bluespace = SHEET_MATERIAL_AMOUNT * 1,
	)
	build_path = /obj/item/ammo_box/magazine/karim/minebot
