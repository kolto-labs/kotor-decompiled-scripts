#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_kas"

int sub1();

int sub1() {
	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01);
}

int StartingConditional() {
	int int1 = (((sub1() == 1) && (GetLastPazaakResult() == 1)) && (GetKashyyykPazaakStateGlobal() == 10));
	return int1;
}
