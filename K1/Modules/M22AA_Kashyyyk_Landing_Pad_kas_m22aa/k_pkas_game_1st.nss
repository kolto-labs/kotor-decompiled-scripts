#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_kas"

int sub2();

int sub2() {
	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02);
}

int StartingConditional() {
	int int1 = ((GetKashyyykPazaakStateGlobal() == 0) && (sub2() == 0));
	return int1;
}
