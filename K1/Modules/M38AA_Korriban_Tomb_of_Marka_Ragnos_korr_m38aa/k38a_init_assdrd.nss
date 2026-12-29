#include "k_inc_utility"

void sub5(int intParam1);
int sub1();

void sub5(int intParam1) {
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, intParam1);
}

int sub1() {
	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01);
}

void main() {
	object oPC = GetFirstPC();
	object oNPC = GetPartyMemberByIndex(0);
	if ((GetEnteringObject() == oNPC) && (sub1() == 0)) {
		AssignCommand(oNPC, ClearAllActions());
		object oK38a_assassindrd = GetObjectByTag("k38a_assassindrd", 0);
		AssignCommand(oK38a_assassindrd, ClearAllActions());
		AssignCommand(oPC, ClearAllActions());
		UT_NPC_InitConversation("k38a_assassindrd", "", OBJECT_INVALID);
		sub5(1);
	}
}
