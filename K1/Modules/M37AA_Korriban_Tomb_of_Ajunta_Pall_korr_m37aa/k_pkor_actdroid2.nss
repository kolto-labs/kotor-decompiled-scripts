#include "k_inc_kor37"

void main() {

	object oDroid2 = GetObjectByTag("kor37_bridge2", 0);

	ActionPauseConversation();

	effect eVFX = EffectVisualEffect(VFX_DUR_SHIELD_RED_MARK_I);
	DelayCommand(1.0, ApplyEffectToObject(DURATION_TYPE_PERMANENT, eVFX, oDroid2));

	AssignCommand(oDroid2, ClearAllActions());
	AssignCommand(oDroid2, ActionPlayAnimation(KOR_DROID_ANIMATION, 1.0, 6.0));

	ChangeToStandardFaction(oDroid2, STANDARD_FACTION_HOSTILE_1);

	ActionWait(2.0);
	ActionResumeConversation();
}
