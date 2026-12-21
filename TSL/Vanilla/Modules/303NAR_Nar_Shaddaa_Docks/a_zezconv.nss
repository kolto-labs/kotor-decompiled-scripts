#include "k_inc_utility"

void main() {
	if ((!GetIsPC(GetEnteringObject()))) {
		return;
	}
	if ((GetGlobalNumber("305NAR_Visquis_Attack") > 0)) {
		return;
	}
	if ((GetGlobalNumber("304NAR_Visquis_Meet") != 1)) {
		return;
	}
	object oWP_ZEZ_0 = GetObjectByTag("WP_ZEZ_0", 0);
	if ((!GetLocalBoolean(OBJECT_SELF, 31))) {
		CreateObject(1, "Npc_vrook002", GetLocation(oWP_ZEZ_0), 0);
	}
	object oZezKaiEl = GetObjectByTag("ZezKaiEl", 0);
	if (GetIsObjectValid(oZezKaiEl)) {
		SetLocalBoolean(OBJECT_SELF, 31, 1);
		AssignCommand(oZezKaiEl, ClearAllActions());
		AssignCommand(oZezKaiEl, ActionStartConversation(GetFirstPC(), "", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
	}
}
