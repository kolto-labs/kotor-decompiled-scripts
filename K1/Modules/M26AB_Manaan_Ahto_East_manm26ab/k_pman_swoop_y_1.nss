#include "k_inc_man_old"

void SetPlayerPersuadedOnceLocal(int bValue) {
	if (((bValue == 1) || (bValue == 0))) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, bValue);
	}
 }

int GetPlayerPersuadedOnceLocal() {
	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02);
 }

int StartingConditional() {
	if (((GetManaanRaceStateGlobal() > 0) && (GetPlayerPersuadedOnceLocal() == 0))) {
		SetPlayerPersuadedOnceLocal(1);
		return 1;
	}
	else {
		return 0;
	}
 }
