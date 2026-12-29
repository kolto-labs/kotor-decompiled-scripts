#include "k_inc_utility"

void sub1(object objectParam1);

void sub1(object objectParam1) {
	UT_SetPlotBooleanFlag(objectParam1, SW_PLOT_BOOLEAN_10, 1);
}

void main() {
	CreateItemOnObject("ptar_sbpasscrd", GetFirstPC(), 1);
	sub1(GetObjectByTag("sarna021", 0));
	sub1(GetObjectByTag("yungenda021", 0));
}
