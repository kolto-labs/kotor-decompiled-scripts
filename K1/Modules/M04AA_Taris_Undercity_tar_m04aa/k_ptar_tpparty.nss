#include "k_inc_utility"

void main() {
	object oEntering = GetEnteringObject();
	int int1;
	object oNPC;
	if (((GetIsPC(oEntering) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF))) && UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		int1 = 1;
		while ((int1 < GetPartyMemberCount())) {
			oNPC = GetPartyMemberByIndex(int1);
			AssignCommand(oNPC, ClearAllActions());
			AssignCommand(oNPC, ActionJumpToObject(oEntering, 0));
			(int1++);
		}
	}
}
