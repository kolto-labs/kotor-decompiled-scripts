#include "k_inc_dan"

void main() {
	if (GetIsObjectValid(GetObjectByTag("dan14_bolook", 0))) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
	}
}
