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
	object oKor36_endsith1 = GetObjectByTag("kor36_endsith1", 0);
	if ((GetIsObjectValid(oKor36_endsith1) && (!sub1())) && (GetEnteringObject() == oNPC)) {
		sub3(1);
		UT_NPC_InitConversation("kor36_endsith1", "", OBJECT_INVALID);
	}
}
