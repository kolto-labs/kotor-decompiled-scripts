#include "k_inc_utility"

void main() {
	object oNPC;
	object oLev40_wppartyc;
	int int1;
	ActionPauseConversation();
	SetGlobalFadeOut(0.0, 1.0, 0.0, 0.0, 0.0);
	DelayCommand(1.0, AssignCommand(OBJECT_SELF, ActionJumpToObject(GetObjectByTag("lev40_wpoffhelp", 0), 0)));
	int1 = 0;
	while ((int1 < GetPartyMemberCount())) {
		oNPC = GetPartyMemberByIndex(int1);
		switch (int1) {
			case 0:
				oLev40_wppartyc = GetObjectByTag("lev40_wppartya", 0);
				break;
			case 1:
				oLev40_wppartyc = GetObjectByTag("lev40_wppartyb", 0);
				break;
			default:
				oLev40_wppartyc = GetObjectByTag("lev40_wppartyc", 0);
		}
		DelayCommand(1.0, AssignCommand(oNPC, ActionJumpToObject(oLev40_wppartyc, 0)));
		(int1++);
	}
	DelayCommand(1.0, ActionResumeConversation());
	DelayCommand(1.0, SetGlobalFadeIn(0.0, 1.0, 0.0, 0.0, 0.0));
	SetLocked(GetObjectByTag("lev40_bridgedoor", 0), 0);
	SetGlobalNumber("LEV_BRIDGEDEFENSE", 3);
}
