#include "k_inc_utility"

void PlayDroidDestruction() {
	ApplyEffectToObject(0, EffectVisualEffect(1028, 0), OBJECT_SELF, 0.0);
	ActionPlayAnimation(21, 1.0, 2.0);
}

void main() {
	object oM4H8 = GetObjectByTag("M4H8", 0);
	ActionPauseConversation();
	ActionWait(6.0);
	ActionResumeConversation();
	UT_TeleportWholeParty(GetObjectByTag("tar02_wpt3h81", 0), GetObjectByTag("tar02_wpt3h82", 0), GetObjectByTag("tar02_wpt3h83", 0));
	AssignCommand(oM4H8, ActionJumpToObject(GetObjectByTag("tar02_wpt3h80", 0), 0));
	DelayCommand(1.0, AssignCommand(oM4H8, PlayDroidDestruction()));
	DelayCommand(3.0, AssignCommand(oM4H8, PlayDroidDestruction()));
	DelayCommand(4.0, ApplyEffectAtLocation(0, EffectVisualEffect(3003, 0), GetLocation(oM4H8), 0.0));
	DelayCommand(4.0, ApplyEffectToObject(0, EffectDeath(0, 1), oM4H8, 0.0));
}
