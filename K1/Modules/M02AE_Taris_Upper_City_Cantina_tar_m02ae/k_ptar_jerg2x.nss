#include "k_inc_utility"

void sub1(object objectParam1);

void sub1(object objectParam1) {
	UT_SetPlotBooleanFlag(objectParam1, SW_PLOT_BOOLEAN_10, 1);
}

void main() {
	object oTar02_angrywom21;
	object object2 = OBJECT_SELF;
	TakeGoldFromCreature(20, GetPCSpeaker(), 0);
	SetGlobalNumber("Tar_Jergan", 2);
	sub1(OBJECT_SELF);
	DelayCommand(6.0, DestroyObject(object2, 0.0, 0, 0.0));
	UT_PlotMoveObject(GetObjectByTag("tar02_swnpcext", 0), 1);
	oTar02_angrywom21 = CreateObject(1, "tar02_angrywom21", GetLocation(GetObjectByTag("tar02_wpangrywoman", 0)), 0);
	DelayCommand(2.0, AssignCommand(oTar02_angrywom21, ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "")));
}
