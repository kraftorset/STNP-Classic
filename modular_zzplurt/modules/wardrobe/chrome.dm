// Chrome & Style. Cosmetic imports. See CHROME.md.

/obj/item/clothing/under/stnp_chrome_w01
	name = "SolFed civil services uniform"
	desc = "Standard dress for SolFed civil servants."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w01"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	can_adjust = FALSE
	body_parts_covered = CHEST|GROIN|LEGS|ARMS

/datum/loadout_item/uniform/stnp_chrome_w01
	name = "SolFed civil services uniform (STNP W01)"
	item_path = /obj/item/clothing/under/stnp_chrome_w01

/obj/item/clothing/under/stnp_chrome_w02
	name = "SolFed emergency atmospherics uniform"
	desc = "A SolFed uniform for emergency atmospherics crews."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w02"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	can_adjust = FALSE
	body_parts_covered = CHEST|GROIN|LEGS|ARMS

/datum/loadout_item/uniform/stnp_chrome_w02
	name = "SolFed emergency atmospherics uniform (STNP W02)"
	item_path = /obj/item/clothing/under/stnp_chrome_w02

/obj/item/clothing/suit/stnp_chrome_w03
	name = "bluesec jacket"
	desc = "A blue patrol jacket for station security."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w03"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w03
	name = "bluesec jacket (STNP W03)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w03
	restricted_roles = list(JOB_WARDEN, JOB_DETECTIVE, JOB_SECURITY_OFFICER, JOB_HEAD_OF_SECURITY, JOB_CORRECTIONS_OFFICER, JOB_SECURITY_MEDIC)

/obj/item/clothing/suit/stnp_chrome_w04
	name = "bluesec winter jacket"
	desc = "A winter cut of the blue security jacket."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w04"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w04
	name = "bluesec winter jacket (STNP W04)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w04
	restricted_roles = list(JOB_WARDEN, JOB_DETECTIVE, JOB_SECURITY_OFFICER, JOB_HEAD_OF_SECURITY, JOB_CORRECTIONS_OFFICER, JOB_SECURITY_MEDIC)

/obj/item/clothing/head/stnp_chrome_w05
	name = "security beanie with band"
	desc = "A banded knit cap for security officers."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w05"
	supports_variations_flags = CLOTHING_SNOUTED_VARIATION_NO_NEW_ICON

/datum/loadout_item/head/stnp_chrome_w05
	name = "security beanie with band (STNP W05)"
	item_path = /obj/item/clothing/head/stnp_chrome_w05
	restricted_roles = list(JOB_WARDEN, JOB_DETECTIVE, JOB_SECURITY_OFFICER, JOB_HEAD_OF_SECURITY, JOB_CORRECTIONS_OFFICER, JOB_SECURITY_MEDIC)

/obj/item/clothing/suit/stnp_chrome_w06
	name = "EMT labcoat"
	desc = "A lab coat cut for emergency medical staff."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w06"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w06
	name = "EMT labcoat (STNP W06)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w06

/obj/item/clothing/suit/stnp_chrome_w07
	name = "Martian Institute of Technology hoodie"
	desc = "A campus hoodie from the Martian Institute of Technology."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w07"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w07
	name = "Martian Institute of Technology hoodie (STNP W07)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w07

/obj/item/clothing/suit/stnp_chrome_w08
	name = "argyle sweater vest"
	desc = "A sleeveless knit with a diamond pattern."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w08"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w08
	name = "argyle sweater vest (STNP W08)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w08

/obj/item/clothing/suit/stnp_chrome_w09
	name = "black jacket"
	desc = "A plain black jacket that goes with practically anything."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w09"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w09
	name = "black jacket (STNP W09)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w09

/obj/item/clothing/under/stnp_chrome_w10
	name = "blue plaid skirt"
	desc = "A skirt in blue plaid."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w10"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	can_adjust = FALSE
	body_parts_covered = GROIN|LEGS

/datum/loadout_item/uniform/stnp_chrome_w10
	name = "blue plaid skirt (STNP W10)"
	item_path = /obj/item/clothing/under/stnp_chrome_w10

/obj/item/clothing/suit/stnp_chrome_w11
	name = "blue suit jacket"
	desc = "The top half of a blue suit."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w11"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w11
	name = "blue suit jacket (STNP W11)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w11

/obj/item/clothing/under/stnp_chrome_w12
	name = "blue tango dress"
	desc = "A blue dress made for the dance floor."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w12"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	can_adjust = FALSE
	body_parts_covered = CHEST|GROIN|LEGS|ARMS

/datum/loadout_item/uniform/stnp_chrome_w12
	name = "blue tango dress (STNP W12)"
	item_path = /obj/item/clothing/under/stnp_chrome_w12

/obj/item/clothing/under/stnp_chrome_w13
	name = "classic jeans"
	desc = "A pair of everyday denim jeans."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w13"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	can_adjust = FALSE
	body_parts_covered = GROIN|LEGS

/datum/loadout_item/uniform/stnp_chrome_w13
	name = "classic jeans (STNP W13)"
	item_path = /obj/item/clothing/under/stnp_chrome_w13

/obj/item/clothing/suit/stnp_chrome_w14
	name = "driver jacket"
	desc = "A short jacket cut for comfort behind the wheel."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w14"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w14
	name = "driver jacket (STNP W14)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w14

/obj/item/clothing/suit/stnp_chrome_w15
	name = "expensive coat"
	desc = "The price tag is still tucked inside."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w15"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w15
	name = "expensive coat (STNP W15)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w15

/obj/item/clothing/suit/stnp_chrome_w16
	name = "fashionable coat"
	desc = "A coat straight out of a fashion catalogue."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w16"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w16
	name = "fashionable coat (STNP W16)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w16

/obj/item/clothing/suit/stnp_chrome_w17
	name = "first responder jacket"
	desc = "A jacket in first responder colours."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w17"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w17
	name = "first responder jacket (STNP W17)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w17

/obj/item/clothing/under/stnp_chrome_w18
	name = "flame dress"
	desc = "A dress with a flame motif."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w18"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	can_adjust = FALSE
	body_parts_covered = CHEST|GROIN|LEGS|ARMS

/datum/loadout_item/uniform/stnp_chrome_w18
	name = "flame dress (STNP W18)"
	item_path = /obj/item/clothing/under/stnp_chrome_w18

/obj/item/clothing/under/stnp_chrome_w19
	name = "green dress"
	desc = "A simple green dress."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w19"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	can_adjust = FALSE
	body_parts_covered = CHEST|GROIN|LEGS|ARMS

/datum/loadout_item/uniform/stnp_chrome_w19
	name = "green dress (STNP W19)"
	item_path = /obj/item/clothing/under/stnp_chrome_w19

/obj/item/clothing/suit/stnp_chrome_w20
	name = "leather motorcycle jacket"
	desc = "A leather jacket in a classic biker cut."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w20"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w20
	name = "leather motorcycle jacket (STNP W20)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w20

/obj/item/clothing/suit/stnp_chrome_w21
	name = "librarian's tailcoat"
	desc = "A formal tailcoat for the keeper of the stacks."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w21"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w21
	name = "librarian's tailcoat (STNP W21)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w21

/obj/item/clothing/neck/stnp_chrome_w22
	name = "light blue scarf"
	desc = "A soft scarf in pale blue."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w22"

/datum/loadout_item/neck/stnp_chrome_w22
	name = "light blue scarf (STNP W22)"
	item_path = /obj/item/clothing/neck/stnp_chrome_w22

/obj/item/clothing/under/stnp_chrome_w23
	name = "orange dress"
	desc = "A dress in a bright shade of orange."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w23"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	can_adjust = FALSE
	body_parts_covered = CHEST|GROIN|LEGS|ARMS

/datum/loadout_item/uniform/stnp_chrome_w23
	name = "orange dress (STNP W23)"
	item_path = /obj/item/clothing/under/stnp_chrome_w23

/obj/item/clothing/suit/stnp_chrome_w24
	name = "purple suit jacket"
	desc = "A suit jacket for those bored with navy."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w24"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w24
	name = "purple suit jacket (STNP W24)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w24

/obj/item/clothing/neck/stnp_chrome_w25
	name = "striped blue scarf"
	desc = "A striped scarf in shades of blue."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w25"

/datum/loadout_item/neck/stnp_chrome_w25
	name = "striped blue scarf (STNP W25)"
	item_path = /obj/item/clothing/neck/stnp_chrome_w25

/obj/item/clothing/head/stnp_chrome_w26
	name = "black cowboy hat"
	desc = "A broad-brimmed hat in black."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w26"
	supports_variations_flags = CLOTHING_SNOUTED_VARIATION_NO_NEW_ICON

/datum/loadout_item/head/stnp_chrome_w26
	name = "black cowboy hat (STNP W26)"
	item_path = /obj/item/clothing/head/stnp_chrome_w26

/obj/item/clothing/suit/stnp_chrome_w27
	name = "black tracksuit"
	desc = "A black tracksuit for laps around the station."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w27"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w27
	name = "black tracksuit (STNP W27)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w27

/obj/item/clothing/head/stnp_chrome_w28
	name = "boater hat"
	desc = "A summer hat with a flat crown."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w28"
	supports_variations_flags = CLOTHING_SNOUTED_VARIATION_NO_NEW_ICON

/datum/loadout_item/head/stnp_chrome_w28
	name = "boater hat (STNP W28)"
	item_path = /obj/item/clothing/head/stnp_chrome_w28

/obj/item/clothing/suit/stnp_chrome_w29
	name = "dominian great coat"
	desc = "A greatcoat in the formal Dominian style."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w29"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w29
	name = "dominian great coat (STNP W29)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w29

/obj/item/clothing/suit/stnp_chrome_w30
	name = "thermal coat"
	desc = "A thick coat for chilly corridors."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w30"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w30
	name = "thermal coat (STNP W30)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w30

/obj/item/clothing/suit/stnp_chrome_w31
	name = "Adhomian wool coat"
	desc = "A wool coat in the style of Adhomai."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w31"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w31
	name = "Adhomian wool coat (STNP W31)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w31

/obj/item/clothing/suit/stnp_chrome_w32
	name = "Idris Incorporated jacket"
	desc = "A jacket bearing the colours of Idris Incorporated."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w32"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w32
	name = "Idris Incorporated jacket (STNP W32)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w32

/obj/item/clothing/suit/stnp_chrome_w33
	name = "bartender jacket"
	desc = "A jacket for working behind the bar."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w33"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w33
	name = "bartender jacket (STNP W33)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w33

/obj/item/clothing/suit/stnp_chrome_w34
	name = "black greatcoat"
	desc = "A long black coat with a formal cut."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w34"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w34
	name = "black greatcoat (STNP W34)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w34

/obj/item/clothing/suit/stnp_chrome_w35
	name = "blazer"
	desc = "A tailored jacket for casual occasions."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w35"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w35
	name = "blazer (STNP W35)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w35

/obj/item/clothing/suit/stnp_chrome_w36
	name = "blue track jacket"
	desc = "A blue jacket for warming up before a run."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w36"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w36
	name = "blue track jacket (STNP W36)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w36

/obj/item/clothing/suit/stnp_chrome_w37
	name = "cropped leather jacket"
	desc = "A leather jacket cut short at the waist."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w37"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w37
	name = "cropped leather jacket (STNP W37)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w37

/obj/item/clothing/suit/stnp_chrome_w38
	name = "double-breasted Konyanger jacket"
	desc = "A Konyanger jacket with two rows of buttons."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w38"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w38
	name = "double-breasted Konyanger jacket (STNP W38)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w38

/obj/item/clothing/suit/stnp_chrome_w39
	name = "engineering department jacket"
	desc = "A jacket in engineering colours."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w39"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w39
	name = "engineering department jacket (STNP W39)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w39

/obj/item/clothing/suit/stnp_chrome_w40
	name = "fine blue coat"
	desc = "A finely tailored coat in blue."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w40"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w40
	name = "fine blue coat (STNP W40)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w40

/obj/item/clothing/suit/stnp_chrome_w41
	name = "gadpathurian leather coat"
	desc = "A leather coat in the style of Gadpathur."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w41"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w41
	name = "gadpathurian leather coat (STNP W41)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w41

/obj/item/clothing/suit/stnp_chrome_w42
	name = "gadpathurian overcoat"
	desc = "An overcoat with a traditional Gadpathurian cut."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w42"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w42
	name = "gadpathurian overcoat (STNP W42)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w42

/obj/item/clothing/suit/stnp_chrome_w43
	name = "gadpathurian trenchcoat"
	desc = "A long trench coat in the Gadpathurian style."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w43"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w43
	name = "gadpathurian trenchcoat (STNP W43)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w43

/obj/item/clothing/suit/stnp_chrome_w44
	name = "konyang village coat"
	desc = "A coat of the kind worn in rural Konyang."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w44"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w44
	name = "konyang village coat (STNP W44)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w44

/obj/item/clothing/suit/stnp_chrome_w45
	name = "konyanger jacket"
	desc = "An everyday jacket in the style of Konyang."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w45"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w45
	name = "konyanger jacket (STNP W45)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w45

/obj/item/clothing/suit/stnp_chrome_w46
	name = "konyanger jumpjacket"
	desc = "A sporty jumpjacket from Konyang."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w46"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w46
	name = "konyanger jumpjacket (STNP W46)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w46

/obj/item/clothing/suit/stnp_chrome_w47
	name = "long blazer"
	desc = "A blazer with an extended hem."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w47"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w47
	name = "long blazer (STNP W47)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w47

/obj/item/clothing/suit/stnp_chrome_w48
	name = "martian hoodie"
	desc = "A casual hoodie in the Martian style."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w48"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w48
	name = "martian hoodie (STNP W48)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w48

/obj/item/clothing/suit/stnp_chrome_w49
	name = "medical department jacket"
	desc = "A jacket in medical department colours."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w49"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w49
	name = "medical department jacket (STNP W49)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w49

/obj/item/clothing/suit/stnp_chrome_w50
	name = "paramedic jacket"
	desc = "A field jacket for paramedics."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w50"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w50
	name = "paramedic jacket (STNP W50)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w50

/obj/item/clothing/suit/stnp_chrome_w51
	name = "winter jacket"
	desc = "A jacket for the colder months."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w51"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w51
	name = "winter jacket (STNP W51)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w51

/obj/item/clothing/suit/stnp_chrome_w52
	name = "blue visegradi patterned poncho"
	desc = "A blue poncho with a Visegradi pattern."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w52"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w52
	name = "blue visegradi patterned poncho (STNP W52)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w52

/obj/item/clothing/suit/stnp_chrome_w53
	name = "nanotrasen parka"
	desc = "A winter parka in NanoTrasen colours."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w53"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w53
	name = "nanotrasen parka (STNP W53)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w53

/obj/item/clothing/suit/stnp_chrome_w54
	name = "parka"
	desc = "A simple parka for snowy days."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w54"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w54
	name = "parka (STNP W54)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w54

/obj/item/clothing/suit/stnp_chrome_w55
	name = "vintage parka"
	desc = "A parka in a cut from decades past."
	icon = 'modular_zzplurt/modules/wardrobe/chrome_obj.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/chrome_mob.dmi'
	icon_state = "w55"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	body_parts_covered = CHEST|ARMS

/datum/loadout_item/suit/stnp_chrome_w55
	name = "vintage parka (STNP W55)"
	item_path = /obj/item/clothing/suit/stnp_chrome_w55
