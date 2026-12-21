#include "k_inc_utility"

void main() {
	object oNPC = GetPartyMemberByIndex(0);
	object oKor35_captive9 = GetObjectByTag("kor35_captive9", 0);
	if (((((GetEnteringObject() == oNPC) && (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01))) && GetIsObjectValid(oKor35_captive9)) && (!GetGlobalBoolean("KOR_END_HOSTILE")))) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		UT_NPC_InitConversation("kor35_duelconv", "", OBJECT_INVALID);
	}
}
