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
	object oNPC = GetPartyMemberByIndex(0);
	if ((((GetEnteringObject() == oNPC) && (!sub1())) && (GetGlobalBoolean("DAN_BELAYA_DEFECT") == TRUE)) && (GetGlobalNumber("DAN_JUHANI_PLOT") == 2)) {
		sub3(1);
		object oK33b_way_belaya = GetObjectByTag("k33b_way_belaya", 0);
		location lLoc = GetLocation(oK33b_way_belaya);
		DelayCommand(0.5, UT_CreateObject(1, "kor33b_belaya", lLoc));
	}
}
