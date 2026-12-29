#include "k_inc_utility"

void sub1(object objectParam1);

void sub1(object objectParam1) {
	UT_SetPlotBooleanFlag(objectParam1, SW_PLOT_BOOLEAN_10, 1);
}

void main() {
	sub1(GetObjectByTag("Brutalized021", 0));
	AssignCommand(GetObjectByTag("Brutalized021", 0), UT_PlotMoveObject(GetNearestObjectByTag("p_exit", OBJECT_SELF, 1), 0));
}
