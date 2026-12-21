#include "k_inc_utility"

void main() {
	object oNPC = GetPartyMemberByIndex(0);
	object oKor37_freedon = GetObjectByTag("kor37_freedon", 0);
	if ((((!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01)) && GetIsObjectValid(oKor37_freedon)) && (GetEnteringObject() == oNPC))) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		SetCommandable(1, oKor37_freedon);
		UT_NPC_InitConversation("kor37_freedon", "", OBJECT_INVALID);
	}
}
