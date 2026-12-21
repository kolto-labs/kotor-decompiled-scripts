#include "k_inc_man_early"

int MarkSafeEncounterOnce() {
	int int1;
	if ((UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_10) == 0)) {
		int1 = 1;
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_10, 1);
	}
	return int1;
 }

int GetManaanMainPlotVariable() {
	return GetGlobalNumber("MAN_PLANET_PLOT");
 }

void main() {
	if (((IsObjectPartyMember(GetEnteringObject()) && (GetManaanMainPlotVariable() == PLOT_HARVEST_STOPPED)) && MarkSafeEncounterOnce())) {
		AssignCommand(GetObjectByTag("man28_safe", 0), ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", ""));
	}
 }
