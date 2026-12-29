// GetStringByStrRef hotfix

#include "k_inc_tat"

int sub1();

int sub1() {
	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01);
}

int StartingConditional() {
	int int1 = (((sub1() == 1) && (GetLastPazaakResult() == 1)) && (GetFazzaPazzakStateGlobal() == 9));
	return int1;
}
