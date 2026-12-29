#include "k_inc_utility"

void sub1(object objectParam1);

void sub1(object objectParam1) {
	UT_SetPlotBooleanFlag(objectParam1, SW_PLOT_BOOLEAN_10, 1);
}

void main() {
	object oTar02_wpnpcext = GetObjectByTag("tar02_wpnpcext", 0);
	object oBulliedmer021 = GetObjectByTag("bountyhunt022", 0);
	sub1(oBulliedmer021);
	DelayCommand(3.0, AssignCommand(oBulliedmer021, UT_PlotMoveObject(oTar02_wpnpcext, 0)));
	oBulliedmer021 = GetObjectByTag("bountyhunt023", 0);
	sub1(OBJECT_SELF);
	sub1(oBulliedmer021);
	DelayCommand(3.0, AssignCommand(oBulliedmer021, UT_PlotMoveObject(oTar02_wpnpcext, 0)));
	oBulliedmer021 = GetObjectByTag("bulliedmer021", 0);
	sub1(oBulliedmer021);
	AssignCommand(GetObjectByTag("bulliedmer021", 0), UT_PlotMoveObject(oTar02_wpnpcext, 0));
}
