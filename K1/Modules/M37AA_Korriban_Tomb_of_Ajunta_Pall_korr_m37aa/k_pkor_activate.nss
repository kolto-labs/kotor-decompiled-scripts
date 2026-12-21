#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	object oNPC = GetPartyMemberByIndex(0);
	SetGlobalBoolean("KOR_DROID_NOSTUN", 1);
	if ((GetEnteringObject() == oNPC)) {
		if ((!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01))) {
			UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
			SetGlobalFadeOut(0.1, 2.0, 0.0, 0.0, 0.0);
			UT_NPC_InitConversation("kor37_actscene", "", OBJECT_INVALID);
			SetGlobalFadeIn(2.0, 1.0, 0.0, 0.0, 0.0);
		}
	}
}
