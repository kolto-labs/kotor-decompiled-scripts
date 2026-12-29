#include "k_inc_utility"

void sub1(object objectParam1);

void sub1(object objectParam1) {
	UT_SetPlotBooleanFlag(objectParam1, SW_PLOT_BOOLEAN_10, 1);
}

void main() {
	sub1(GetObjectByTag("blackvulka034", 0));
	sub1(GetObjectByTag("blackvulka035", 0));
	sub1(GetObjectByTag("canderous033", 0));
}
