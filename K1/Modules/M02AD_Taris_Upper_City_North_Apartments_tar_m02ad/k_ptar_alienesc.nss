#include "k_inc_utility"

void sub1(object objectParam1);

void sub1(object objectParam1) {
	UT_SetPlotBooleanFlag(objectParam1, SW_PLOT_BOOLEAN_10, 1);
}

void main() {
	object object1 = OBJECT_SELF;
	sub1(OBJECT_SELF);
	UT_PlotMoveObject(GetObjectByTag("ptar_wpnpcext", 0), 1);
}
