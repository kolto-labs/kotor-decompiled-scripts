#include "k_inc_end"

void main() {
	object oEntering = GetEnteringObject();
	if (((GetIsPC(oEntering) == 1) && (UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01) == 0))) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		SetGlobalNumber("End_TraskTalk", 1);
		SetGlobalNumber("END_TRASK_DLG", 28);
		ActionStartConversation(oEntering, "end_trask01", 0, 0, 1, "", "", "", "", "", "");
	}
}
