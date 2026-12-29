#include "k_inc_utility"

void sub1(object objectParam1);

void sub1(object objectParam1) {
	UT_SetPlotBooleanFlag(objectParam1, SW_PLOT_BOOLEAN_10, 1);
}

void main() {
	sub1(OBJECT_SELF);
	BarkString(OBJECT_INVALID, 36844);
	DelayCommand(1.0, StartNewModule("tar_m03af", "", "", "", "", "", "", ""));
}
