#include "k_inc_utility"

void main() {
	object oPC = GetFirstPC();
	if (((GetEnteringObject() != oPC) || GetGlobalBoolean("300NAR_Visquis_Call"))) {
		return;
	}
	object oWP_303MIRA_MIRA_0 = GetObjectByTag("WP_303MIRA_MIRA_0", 0);
	object oWP_303MIRA_HANHARR_0 = GetObjectByTag("WP_303MIRA_HANHARR_0", 0);
	if ((!GetLocalBoolean(OBJECT_SELF, 31))) {
		CreateObject(1, "p_mira", GetLocation(oWP_303MIRA_MIRA_0), 0);
		CreateObject(1, "p_hanharr", GetLocation(oWP_303MIRA_HANHARR_0), 0);
	}
	object oHanharr = GetObjectByTag("Hanharr", 0);
	object oMira = GetObjectByTag("Mira", 0);
	object o303Mira = GetObjectByTag("303Mira", 0);
	if (GetIsObjectValid(o303Mira)) {
		SetLocalBoolean(OBJECT_SELF, 31, 1);
		AssignCommand(oHanharr, ClearAllActions());
		AssignCommand(oMira, ClearAllActions());
		SetLockOrientationInDialog(oPC, 1);
		AssignCommand(o303Mira, ActionStartConversation(oPC, "303Mira", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
		AssignCommand(oMira, ActionUnequipItem(GetItemInSlot(4, OBJECT_SELF), 0));
		AssignCommand(oHanharr, ActionUnequipItem(GetItemInSlot(4, OBJECT_SELF), 0));
		AssignCommand(oHanharr, ActionUnequipItem(GetItemInSlot(5, OBJECT_SELF), 0));
	}
}
