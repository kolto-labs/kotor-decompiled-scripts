#include "k_inc_kor37"

void main() {

	object oDroid3 = GetObjectByTag("kor37_bridge3", 0);

	ActionPauseConversation();

	effect eVFX = EffectVisualEffect(VFX_DUR_SHIELD_BLUE_MARK_I);
	DelayCommand(1.0, ApplyEffectToObject(DURATION_TYPE_PERMANENT, eVFX, oDroid3));

	AssignCommand(oDroid3, ClearAllActions());
	AssignCommand(oDroid3, ActionPlayAnimation(KOR_DROID_ANIMATION, 1.0, 6.0));

	ChangeToStandardFaction(oDroid3, STANDARD_FACTION_HOSTILE_1);

	ActionWait(2.0);
	ActionResumeConversation();
}
