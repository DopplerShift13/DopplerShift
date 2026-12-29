/obj/item/ammo_casing/c25euro
	name = ".25 europa casing"
	desc = "The inclusion of europa within the name is, in fact, complete false advertising. \
		The round is much too small to be used against anything there."
	icon = 'modular_doppler/weaponry/icons/obj/casings.dmi'
	icon_state = "25euro"
	caliber = CALIBER_25EUROPA
	projectile_type = /obj/projectile/bullet/c25euro
	ammo_stack_type = /obj/item/ammo_box/magazine/ammo_stack/c25euro

/obj/projectile/bullet/c25euro
	name = ".25 bullet"
	icon = 'modular_doppler/weaponry/icons/projectiles.dmi'
	icon_state = "bullet"
	damage = 30
	wound_bonus = -10
	exposed_wound_bonus = 10
	speed = 1.5

/obj/item/ammo_casing/c25euro/tracer
	name = ".25 europa hunter casing"
	desc = "The inclusion of europa within the name is, in fact, complete false advertising. \
		The round is much too small to be used against anything there. This is a special made \
		hunting round built to do as much damage as possible to the flesh of beasts."
	icon_state = "25euroalt"
	projectile_type = /obj/projectile/bullet/c25euro/tracer

/obj/projectile/bullet/c25euro/tracer
	name = ".25 tracer"
	icon_state = "greentrac"
	damage = 20
	light_system = OVERLAY_LIGHT
	light_range = 1
	light_power = 1.4
	light_color = LIGHT_COLOR_ELECTRIC_GREEN
	light_on = FALSE

/obj/projectile/bullet/c25euro/tracer/fire(fire_angle, atom/direct_target)
	. = ..()
	set_light(l_on = TRUE)
	update_appearance(UPDATE_OVERLAYS) //glow in the dark won't work without dis

/obj/projectile/bullet/c25euro/tracer/on_hit(atom/target, blocked, pierce_hit)
	if(ismineralturf(target))
		var/turf/closed/mineral/mineral_turf = target
		mineral_turf.gets_drilled(firer, FALSE)
		if(range > 0)
			return BULLET_ACT_FORCE_PIERCE
	return ..()

/obj/projectile/bullet/c25euro/tracer/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/bane, mob_biotypes = MOB_BEAST|MOB_MINING, damage_multiplier = 5, requires_combat_mode = FALSE)

/obj/projectile/bullet/c25euro/tracer/update_overlays()
	. = ..()
	var/mutable_appearance/emissive_overlay = emissive_appearance(icon, icon_state, src)
	emissive_overlay.transform = transform
	emissive_overlay.alpha = alpha
	. += emissive_overlay
