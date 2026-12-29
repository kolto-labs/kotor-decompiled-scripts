#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_kas"

void sub3(int intParam1, object objectParam2);
void sub1(int intParam1, object objectParam2);

void sub3(int intParam1, object objectParam2) {
	if ((intParam1 == 1) || (intParam1 == 0)) {
		UT_SetPlotBooleanFlag(objectParam2, SW_PLOT_BOOLEAN_02, intParam1);
	}
	return;
}

void sub1(int intParam1, object objectParam2) {
	if ((intParam1 == 1) || (intParam1 == 0)) {
		UT_SetPlotBooleanFlag(objectParam2, SW_PLOT_BOOLEAN_02, intParam1);
	}
	return;
}

void main() {
	object oKas24_poffice_01 = GetObjectByTag("kas24_poffice_01", 0);
	object oPC = GetFirstPC();
	sub1(1, oKas24_poffice_01);
	sub3(1, OBJECT_SELF);
	SetPoachersDeadGlobal((GetPoachersDeadGlobal() + 1));
	NoClicksFor(0.7);
	AssignCommand(oKas24_poffice_01, DelayCommand(0.5, ActionStartConversation(oPC, "", 0, 0, 1, "", "", "", "", "", "")));
	ChangeToStandardFaction(oKas24_poffice_01, 2);
	ChangeToStandardFaction(OBJECT_SELF, 4);
}
