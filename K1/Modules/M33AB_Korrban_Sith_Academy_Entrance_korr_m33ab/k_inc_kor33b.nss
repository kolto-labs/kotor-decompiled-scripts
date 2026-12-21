// Reconstructed Korriban academy entrance dialogue and scene helpers.

#include "k_inc_utility"

int GetMekelRevealGlobal() {
	return GetGlobalBoolean("KOR33_MEKEL_REVEAL");
}

void SetMekelRevealGlobal(int bValue) {
	SetGlobalBoolean("KOR33_MEKEL_REVEAL", bValue);
}

int GetMekelFightFailedLocal() {
	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01);
}

void SetMekelFightFailedLocal(int bValue) {
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, bValue);
}

int GetMekelTalkedToLocal() {
	return UT_GetTalkedToBooleanFlag(OBJECT_SELF);
}

int GetBelayaTriggerFiredLocal() {
	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01);
}

void SetBelayaTriggerFiredLocal(int bValue) {
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, bValue);
}
