// GetStringByStrRef hotfix

#include "k_inc_tat"

int sub2();

int sub2() {
	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02);
}

int StartingConditional() {
	int int1 = ((GetFazzaPazzakStateGlobal() == 1) && (sub2() == 0));
	return int1;
}
