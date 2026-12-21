#include "k_inc_utility"

void main() {
	object oEntering = GetEnteringObject();
	object oTar02_yuntalker = GetObjectByTag("tar02_yuntalker", 0);
	if (((GetIsPC(oEntering) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF))) && UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		AssignCommand(GetPartyMemberByIndex(0), ClearAllActions());
		AssignCommand(oTar02_yuntalker, ActionStartConversation(oTar02_yuntalker, "tar02_yungenda21", 0, 0, 0, "", "", "", "", "", ""));
	}
}
