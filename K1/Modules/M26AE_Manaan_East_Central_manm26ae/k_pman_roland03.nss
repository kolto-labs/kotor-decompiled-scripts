#include "k_inc_man_early"

int MarkRolandEncounterOnce() {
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
	if ((((GetEnteringObject() == GetPartyMemberByIndex(0)) && GetGlobalBoolean("MAN_HRAKERT_START")) && (UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_03) == 0))) {
		if (((GetManaanMainPlotVariable() >= PLOT_HARVEST_STOPPED) && MarkRolandEncounterOnce())) {
			UT_NPC_InitConversation("man26_repdip", "", OBJECT_INVALID);
			UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_03, 1);
		}
		else {
			if ((UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02) == 0)) {
				UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, 1);
				UT_NPC_InitConversation("man26_repdip", "", OBJECT_INVALID);
			}
		}
	}
 }
