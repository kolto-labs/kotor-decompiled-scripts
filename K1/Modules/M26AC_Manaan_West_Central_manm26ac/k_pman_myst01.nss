#include "k_inc_dan"

void main() {
	object oEntering = GetEnteringObject();
	if (((GetIsPC(oEntering) && HasNeverTriggered()) && UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_05))) {
		AssignCommand(GetObjectByTag("man26_mman", 0), ActionStartConversation(GetFirstPC(), "", 0, 0, 1, "", "", "", "", "", ""));
	}
}
