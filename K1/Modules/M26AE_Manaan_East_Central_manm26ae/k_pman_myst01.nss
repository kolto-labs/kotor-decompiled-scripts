#include "k_inc_dan"

void main() {
	object oEntering = GetEnteringObject();
	if (GetIsPC(oEntering) && UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_05 && HasNeverTriggered())) {
		AurPostString("Man should init", 5, 5, 5.0);
		UT_NPC_InitConversation("man26_mman");
	}
}
