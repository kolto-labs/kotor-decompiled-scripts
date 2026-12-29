#include "k_inc_utility"
#include "k_inc_generic"

void sub2();

void sub2() {
	object oLev40_jutech = GetObjectByTag("lev40_jutech", 0);
	ClearAllActions();
	ActionUseSkill(2, OBJECT_SELF, 0, OBJECT_INVALID);
	ClearAllActions();
	ActionWait(2.0);
	ActionDoCommand(CutsceneAttack(oLev40_jutech, 115, 1, 100));
	DelayCommand(3.0, SetDialogPlaceableCamera(38));
	DelayCommand(5.5, ApplyEffectToObject(0, EffectDeath(0, 1), oLev40_jutech, 0.0));
}

void main() {
	object oLev40_jutech = GetObjectByTag("lev40_jutech", 0);
	AssignCommand(oLev40_jutech, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1));
	ChangeToStandardFaction(oLev40_jutech, 1);
	DelayCommand(2.0, AssignCommand(GetFirstPC(), sub2()));
	ActionPauseConversation();
	ActionWait(7.0);
	ActionResumeConversation();
}
