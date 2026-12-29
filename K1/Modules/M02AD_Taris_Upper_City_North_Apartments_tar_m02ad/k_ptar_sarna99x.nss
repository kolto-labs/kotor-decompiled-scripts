#include "k_inc_utility"

void sub1(object objectParam1);

void sub1(object objectParam1) {
	UT_SetPlotBooleanFlag(objectParam1, SW_PLOT_BOOLEAN_10, 1);
}

void main() {
	SetGlobalNumber("Tar_Sarna", 99);
	sub1(GetObjectByTag("sarna021", 0));
	DestroyObject(GetObjectByTag("yungenda021", 0), 0.0, 0, 0.0);
	AssignCommand(GetObjectByTag("sarna021", 0), UT_PlotMoveObject(GetObjectByTag("tar02_swnpcext", 0), 0));
}
