#include "k_inc_end"

void main() {
	if ((UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01) == 0)) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		SetGlobalNumber("END_CARTH_DLG", (GetGlobalNumber("END_CARTH_DLG") + 1));
		AssignCommand(GetFirstPC(), ActionStartConversation(OBJECT_SELF, "end_carth001", 0, 0, 0, "", "", "", "", "", ""));
	}
}
