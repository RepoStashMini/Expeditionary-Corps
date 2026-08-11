/datum/species/ethereal
	name = "\improper Ethereal"
	id = SPECIES_ETHEREAL
	meat = /obj/item/food/meat/slab/human/mutant/ethereal
	mutantlungs = /obj/item/organ/lungs/ethereal
	smoker_lungs = /obj/item/organ/lungs/ethereal/ethereal_smoker
	mutantstomach = /obj/item/organ/stomach/ethereal
	mutanttongue = /obj/item/organ/tongue/ethereal
	mutantheart = /obj/item/organ/heart/ethereal
	exotic_bloodtype = /datum/blood_type/ethereal
	siemens_coeff = 0.5 //They thrive on energy
	payday_modifier = 1.0
	inherent_traits = list(
		TRAIT_MUTANT_COLORS,
		TRAIT_FIXED_MUTANT_COLORS, // Has a separate pref for mutant color
		TRAIT_AGENDER,
	)
	changesource_flags = MIRROR_BADMIN | WABBAJACK | MIRROR_PRIDE | MIRROR_MAGIC | RACE_SWAP | ERT_SPAWN | SLIME_EXTRACT
	species_cookie = /obj/item/food/energybar
	species_language_holder = /datum/language_holder/ethereal
	sexes = FALSE //no fetish content allowed
	// Body temperature for ethereals is much higher than humans as they like hotter environments
	bodytemp_normal = (BODYTEMP_NORMAL + 50)
	bodytemp_heat_damage_limit = FIRE_MINIMUM_TEMPERATURE_TO_SPREAD // about 150C
	// Cold temperatures hurt faster as it is harder to move with out the heat energy
	bodytemp_cold_damage_limit = (T20C - 10) // about 10c
	hair_color_mode = USE_MUTANT_COLOR
	hair_alpha = 140
	facial_hair_alpha = 140

	bodypart_overrides = list(
		BODY_ZONE_L_ARM = /obj/item/bodypart/arm/left/ethereal,
		BODY_ZONE_R_ARM = /obj/item/bodypart/arm/right/ethereal,
		BODY_ZONE_HEAD = /obj/item/bodypart/head/ethereal,
		BODY_ZONE_L_LEG = /obj/item/bodypart/leg/left/ethereal,
		BODY_ZONE_R_LEG = /obj/item/bodypart/leg/right/ethereal,
		BODY_ZONE_CHEST = /obj/item/bodypart/chest/ethereal,
	)

/datum/species/ethereal/on_species_gain(mob/living/carbon/human/new_ethereal, datum/species/old_species, pref_load, regenerate_icons)
	. = ..()
	if(!ishuman(new_ethereal))
		return
	var/obj/item/organ/heart/ethereal/ethereal_heart = new_ethereal.get_organ_slot(ORGAN_SLOT_HEART)
	ethereal_heart.set_ethereal_color(new_ethereal.dna.features[FEATURE_MUTANT_COLOR])
	// Trigger a refresh as lazy attached limbs do not cause those
	var/datum/status_effect/grouped/bodypart_effect/ethereal_glow/glow_status = new_ethereal.has_status_effect(/datum/status_effect/grouped/bodypart_effect/ethereal_glow)
	if (!isnull(glow_status))
		glow_status.refresh_light_color()

/datum/species/ethereal/randomize_features()
	var/list/features = ..()
	features[FEATURE_MUTANT_COLOR] = GLOB.color_list_ethereal[pick(GLOB.color_list_ethereal)]
	return features

/datum/species/ethereal/prepare_human_for_preview(mob/living/carbon/human/human)
	human.dna.features[FEATURE_MUTANT_COLOR] = GLOB.color_list_ethereal["Green"]

/datum/species/ethereal/get_features()
	var/list/features = ..()
	features += "feature_ethcolor"
	return features

/datum/species/ethereal/get_physical_attributes()
	return "Этериэлы используют электричество вместо еды в качестве источника энергии и обладают некоторой устойчивостью к нему.\
		Они перерабатывают энергию с помощью своего кристаллического ядра — аналога человеческого сердца, которое в случае их смерти заключит их в защитный возрождающий кристалл.\
		Однако их кожа очень тонка, и её легко пробить дробящим или рубящим оружием."

/datum/species/ethereal/get_species_description()
	return "Выходцы с планеты Спраут, теократические Этериэлы \
		разделены в социальном плане на касты и поддерживают догму помощи слабым и \
		угнетенным."

/datum/species/ethereal/get_species_lore()
	return list(
		"Этериэлы — вид, коренной для планеты Спраут. \
		Когда они были первоначально обнаружены, они находились на средневековом уровне технологического развития, \
		но из-за своей естественной акклиматизации к электричеству они быстро освоились на крупных объектах НаноТрейзен.",
	)

/datum/species/ethereal/create_pref_unique_perks()
	var/list/to_add = list()

	to_add += list(
		list(
			SPECIES_PERK_TYPE = SPECIES_POSITIVE_PERK,
			SPECIES_PERK_ICON = "bolt",
			SPECIES_PERK_NAME = "Шокирующе вкусно",
			SPECIES_PERK_DESC = "Этериэлы могут питаться электричеством напрямую из АПК, и в остальном они не нуждаются в обычной еде.",
		),
		list(
			SPECIES_PERK_TYPE = SPECIES_POSITIVE_PERK,
			SPECIES_PERK_ICON = "lightbulb",
			SPECIES_PERK_NAME = "Диско-шар",
			SPECIES_PERK_DESC = "Этериэлы пассивно излучают собственный свет в окружающее пространство.",
		),
		list(
			SPECIES_PERK_TYPE = SPECIES_NEUTRAL_PERK,
			SPECIES_PERK_ICON = "gem",
			SPECIES_PERK_NAME = "Кристаллическое ядро",
			SPECIES_PERK_DESC = "В случае смерти сердце Этериэла заключает его в кристалл, возвращая к жизни через некоторое время — ценой перманентной травмы мозга.",
		),
		list(
			SPECIES_PERK_TYPE = SPECIES_NEUTRAL_PERK,
			SPECIES_PERK_ICON = "fist-raised",
			SPECIES_PERK_NAME = "Стихийный боец",
			SPECIES_PERK_DESC = "Этериэлы наносят своими ударами кулаков урон ожогами вместо обычного физического урона.",
		),
		list(
			SPECIES_PERK_TYPE = SPECIES_NEGATIVE_PERK,
			SPECIES_PERK_ICON = "biohazard",
			SPECIES_PERK_NAME = "Голодающий художник",
			SPECIES_PERK_DESC = "Этериэлы начинают получать урон от токсинов, когда уровень их энергии падает до критического голодания.",
		),
	)

	return to_add

/datum/species/ethereal/lustrous //Ethereal pirates with an inherent bluespace prophet trauma.
	name = "Lustrous"
	id = SPECIES_ETHEREAL_LUSTROUS
	examine_limb_id = SPECIES_ETHEREAL
	mutantbrain = /obj/item/organ/brain/lustrous
	mutanttongue = /obj/item/organ/tongue/ethereal/lustrous
	changesource_flags = MIRROR_BADMIN | MIRROR_MAGIC | MIRROR_PRIDE | RACE_SWAP | ERT_SPAWN
	inherent_traits = list(
		TRAIT_MUTANT_COLORS,
		TRAIT_FIXED_MUTANT_COLORS,
		TRAIT_AGENDER,
		TRAIT_NOBREATH,
		TRAIT_RESISTHIGHPRESSURE,
		TRAIT_RESISTLOWPRESSURE,
		TRAIT_VIRUSIMMUNE,
	)
	bodypart_overrides = list(
		BODY_ZONE_HEAD = /obj/item/bodypart/head/ethereal/lustrous,
		BODY_ZONE_L_ARM = /obj/item/bodypart/arm/left/ethereal,
		BODY_ZONE_R_ARM = /obj/item/bodypart/arm/right/ethereal,
		BODY_ZONE_L_LEG = /obj/item/bodypart/leg/left/ethereal,
		BODY_ZONE_R_LEG = /obj/item/bodypart/leg/right/ethereal,
		BODY_ZONE_CHEST = /obj/item/bodypart/chest/ethereal,
	)

/datum/species/ethereal/lustrous/get_physical_attributes()
	return "Сияющие — это то, что остаётся от Этериэла после злоупотребления эзотерическими наркотиками. \
		Они невосприимчивы к давлению и вирусам, способны видеть блюспейс-разломы в реальности и издают крайне странный крик. \
		При этом они остаются уязвимыми к обычному физическому урону."

/datum/species/ethereal/lustrous/randomize_features()
	var/list/features = ..()
	features[FEATURE_MUTANT_COLOR] = GLOB.color_list_lustrous[pick(GLOB.color_list_lustrous)]
	return features
