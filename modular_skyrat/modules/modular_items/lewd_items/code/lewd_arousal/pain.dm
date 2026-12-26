// I guess some people enjoy it.

/// Adds or removes pain, this should be used instead of the modifying the var, due to quirk logic.
/// Makes the human scream and shiver when pain hits the soft limit, provided autoemote is enabled.
/mob/living/proc/adjust_pain(change_amount = 0, mob/living/partner, datum/interaction/interaction, position) // SPLURT EDIT - INTERACTIONS - Simple mobs should also be able to handle pain
