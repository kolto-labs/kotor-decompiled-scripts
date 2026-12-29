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
	if ((GetEnteringObject() == oNPC) && (!sub1())) {
		sub3(1);
		UT_NPC_InitConversation("kor34_thaliamay", "", OBJECT_INVALID);
	}
}
