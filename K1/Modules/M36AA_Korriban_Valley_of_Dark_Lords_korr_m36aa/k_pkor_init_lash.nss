#include "k_inc_utility"

void main() {
	object oKor36_lashowe = GetObjectByTag("kor36_lashowe", 0);
	object oNPC = GetPartyMemberByIndex(0);
	if (((GetIsObjectValid(oKor36_lashowe) && (GetEnteringObject() == oNPC)) && (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01)))) {
		AssignCommand(oKor36_lashowe, ClearAllActions());
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		UT_NPC_InitConversation("kor36_lashowe", "", OBJECT_INVALID);
	}
}
