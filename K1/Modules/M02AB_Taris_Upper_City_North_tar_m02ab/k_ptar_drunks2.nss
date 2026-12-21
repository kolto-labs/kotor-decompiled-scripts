#include "k_inc_tar"

void main() {
	object oEntering = GetEnteringObject();
	string sTag = GetTag(oEntering);
	if ((((sTag == "drunk021") || (sTag == "drunk022")) || (sTag == "drunk023"))) {
		if ((!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01))) {
			UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		}
		else {
			if ((!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02))) {
				UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, 1);
			}
			else {
				UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_03, 1);
			}
		}
	}
	if ((((GetIsPC(oEntering) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF))) && UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_03)) && TAR_GetWearingSithArmor(OBJECT_INVALID))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		UT_NPC_InitConversation("drunk021", "", OBJECT_INVALID);
	}
}
