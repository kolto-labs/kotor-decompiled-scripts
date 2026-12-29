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
	object oKor33b_belaya = GetObjectByTag("kor33b_belaya", 0);
	if (((GetEnteringObject() == oNPC) && (!sub1())) && GetIsObjectValid(oKor33b_belaya)) {
		sub3(1);
		UT_NPC_InitConversation("kor33b_belaya", "", OBJECT_INVALID);
	}
}
