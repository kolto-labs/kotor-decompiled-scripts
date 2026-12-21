#include "k_inc_man_old"

void SetPlayerPersuadedOnceLocal(int bValue) {
	if (((bValue == 1) || (bValue == 0))) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, bValue);
	}
 }

void main() {
	object oPC = GetFirstPC();
	SetPlayerPersuadedOnceLocal(1);
	TakeGoldFromCreature(50, oPC, 0);
 }
