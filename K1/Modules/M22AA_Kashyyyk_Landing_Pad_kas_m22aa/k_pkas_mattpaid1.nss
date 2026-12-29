#include "k_inc_utility"
#include "k_inc_generic"

void sub1(int intParam1);

void sub1(int intParam1) {
	if ((intParam1 == 1) || (intParam1 == 0)) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_03, intParam1);
	}
	return;
}

void main() {
	object oPC = GetFirstPC();
	GiveGoldToCreature(oPC, 500);
	sub1(1);
}
