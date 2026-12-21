#include "k_inc_utility"

void main() {
	object oTdroid3;
	string string1;
	int nParam1 = GetScriptParameter(1);
	if ((nParam1 == 0)) {
		oTdroid3 = GetObjectByTag("tdroid", 0);
		string1 = "tdroid";
	}
	if ((nParam1 == 1)) {
		oTdroid3 = GetObjectByTag("tdroid2", 0);
		string1 = "tdroid2";
	}
	if ((nParam1 == 2)) {
		oTdroid3 = GetObjectByTag("tdroid3", 0);
		string1 = "tdroid3";
	}
	int nLevel = GetHitDice(GetFirstPC());
	ActionPauseConversation();
	ActionWait(1.5);
	ActionDoCommand(UT_OverloadConduit(string1, 10.0, 1));
	DelayCommand(1.0, ApplyEffectToObject(0, EffectDamage(100, 8, 0), oTdroid3, 0.0));
	ActionWait(1.0);
	GiveXPToCreature(GetFirstPC(), (nLevel * 20));
	ActionWait(5.0);
	ActionResumeConversation();
}
