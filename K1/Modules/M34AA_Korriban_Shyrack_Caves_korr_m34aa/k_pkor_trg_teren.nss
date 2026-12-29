#include "k_inc_utility"

void sub3(int intParam1);
int sub1();

void sub3(int intParam1) {
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, intParam1);
}

int sub1() {
	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01);
}

void main() {
	object oKor34_monster = GetObjectByTag("kor34_monster", 0);
	if ((GetEnteringObject() == oKor34_monster) && (!sub1())) {
		sub3(1);
		ChangeToStandardFaction(oKor34_monster, 3);
	}
}
