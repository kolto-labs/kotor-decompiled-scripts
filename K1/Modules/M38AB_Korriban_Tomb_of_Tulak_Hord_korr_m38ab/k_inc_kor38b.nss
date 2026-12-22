// Reconstructed Tulak Hord tomb helpers. The original include name is unknown.
#include "k_inc_utility"

int GetFlag() {
	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01);
}

void SetFlag(int nState) {
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, nState);
}

void SetTalkedTo(int nState) {
	UT_SetTalkedToBooleanFlag(OBJECT_SELF, nState);
}
