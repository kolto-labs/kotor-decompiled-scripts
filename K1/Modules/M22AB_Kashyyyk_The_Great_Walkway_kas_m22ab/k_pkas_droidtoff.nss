#include "k_inc_utility"
#include "k_inc_generic"

void sub1(int intParam1);

void sub1(int intParam1) {
	if ((intParam1 == 1) || (intParam1 == 0)) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, intParam1);
	}
	return;
}

void main() {
	object oPC = GetFirstPC();
	object object3 = GetItemPossessedBy(oPC, "kas22_resouceid");
	object oKas22ab_cont_05 = GetObjectByTag("kas22ab_cont_05", 0);
	object oKas22ab_cont_06 = GetObjectByTag("kas22ab_cont_06", 0);
	AssignCommand(oKas22ab_cont_05, ActionUnlockObject(oKas22ab_cont_05));
	AssignCommand(oKas22ab_cont_06, ActionUnlockObject(oKas22ab_cont_06));
	sub1(1);
	DestroyObject(object3, 0.0, 0, 0.0);
}
