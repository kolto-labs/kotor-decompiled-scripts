#include "k_inc_dan"

void main() {
	if (UT_GetPlotBooleanFlag(GetObjectByTag("dan13_cort", 0), SW_PLOT_BOOLEAN_03) == FALSE) {
		UT_SetPlotBooleanFlag(GetObjectByTag("dan13_cort", 0), SW_PLOT_BOOLEAN_03, 1);
		UT_NPC_InitConversation("dan13_cort", "", OBJECT_INVALID);
	}
}
