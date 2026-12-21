#include "k_inc_utility"

void main() {
	if ((!GetIsPC(GetEnteringObject()))) {
		return;
	}
	if ((GetGlobalNumber("303NAR_Hanharr_Side") != 1)) {
		return;
	}
	object oWP_303MIRAATT_MIRA_0 = GetObjectByTag("WP_303MIRAATT_MIRA_0", 0);
	if ((!GetLocalBoolean(OBJECT_SELF, 31))) {
		SetLocalBoolean(OBJECT_SELF, 31, 1);
		CreateObject(1, "p_mira", GetLocation(oWP_303MIRAATT_MIRA_0), 0);
	}
	object oMira = GetObjectByTag("Mira", 0);
	object o303MiraAtt = GetObjectByTag("303MiraAtt", 0);
	if ((GetIsObjectValid(o303MiraAtt) && (!GetLocalBoolean(OBJECT_SELF, 32)))) {
		SetLocalBoolean(OBJECT_SELF, 32, 1);
		AssignCommand(oMira, ClearAllActions());
		AssignCommand(o303MiraAtt, ActionStartConversation(GetFirstPC(), "MiraAtt", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
	}
}
