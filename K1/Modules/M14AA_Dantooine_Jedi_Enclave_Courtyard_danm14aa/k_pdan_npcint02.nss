#include "k_inc_dan"

void main() {
	object oEntering = GetEnteringObject();
	if (((GetIsPC(oEntering) && (UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01) == 0)) && IsNPCPartyMember(2))) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		AssignCommand(oEntering, ClearAllActions());
		SetGlobalNumber("DAN_CARTH_ZONE", 3);
		AssignCommand(GetCarth(), ActionStartConversation(oEntering, "", 0, 0, 0, "", "", "", "", "", ""));
	}
}
