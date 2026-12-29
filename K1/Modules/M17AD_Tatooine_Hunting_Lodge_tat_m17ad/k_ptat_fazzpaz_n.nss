// GetStringByStrRef hotfix

#include "k_inc_tat"

int sub1();

int sub1() {
	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_03);
}

int StartingConditional() {
	int int1 = (sub1() == 0);
	return int1;
}
