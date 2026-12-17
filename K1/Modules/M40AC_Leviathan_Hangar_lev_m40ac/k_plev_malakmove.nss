#include "k_inc_utility"

void main() {
	int int1;
	object oNPC;
	object oLev40_wpconfc;
	AssignCommand(GetObjectByTag("lev40_blastdoorb", 0), ActionOpenDoor(OBJECT_SELF));
	int1 = 0;
	while ((int1 < GetPartyMemberCount())) {
		oNPC = GetPartyMemberByIndex(int1);
		switch (int1) {
			case 0:
				oLev40_wpconfc = GetObjectByTag("lev40_wpconfa", 0);
				break;
			case 1:
				oLev40_wpconfc = GetObjectByTag("lev40_wpconfb", 0);
				break;
			default:
				oLev40_wpconfc = GetObjectByTag("lev40_wpconfc", 0);
				break;
		}
		UT_TeleportPartyMember(oNPC, GetLocation(oLev40_wpconfc));
		(int1++);
	}
	UT_ActionPauseConversation(5.0);
	DelayCommand(1.0, ActionMoveToObject(GetObjectByTag("lev40_wpmalak", 0), 0, 1.0));
}
