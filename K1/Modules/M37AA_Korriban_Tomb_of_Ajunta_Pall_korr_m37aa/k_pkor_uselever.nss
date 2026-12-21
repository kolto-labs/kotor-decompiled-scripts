#include "k_inc_utility"

void main() {
	ActionPlayAnimation(201, 1.0, 0.0);
	if ((!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01))) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		object oKor37_bridge1 = GetObjectByTag("kor37_bridge1", 0);
		object oKor37_bridge2 = GetObjectByTag("kor37_bridge2", 0);
		object oKor37_bridge3 = GetObjectByTag("kor37_bridge3", 0);
		object oKor37_bridge4 = GetObjectByTag("kor37_bridge4", 0);
		if (((((!GetIsDead(oKor37_bridge1)) || (!GetIsDead(oKor37_bridge2))) || (!GetIsDead(oKor37_bridge3))) || (!GetIsDead(oKor37_bridge4)))) {
			SetGlobalFadeOut(0.1, 1.0, 0.0, 0.0, 0.0);
			if (GetIsObjectValid(oKor37_bridge1)) {
				CancelCombat(oKor37_bridge1);
				AssignCommand(oKor37_bridge1, ClearAllEffects());
				AssignCommand(oKor37_bridge1, ClearAllActions());
				ChangeToStandardFaction(oKor37_bridge1, 5);
			}
			if (GetIsObjectValid(oKor37_bridge2)) {
				CancelCombat(oKor37_bridge2);
				AssignCommand(oKor37_bridge2, ClearAllEffects());
				AssignCommand(oKor37_bridge2, ClearAllActions());
				ChangeToStandardFaction(oKor37_bridge2, 5);
			}
			if (GetIsObjectValid(oKor37_bridge3)) {
				CancelCombat(oKor37_bridge3);
				AssignCommand(oKor37_bridge3, ClearAllEffects());
				AssignCommand(oKor37_bridge3, ClearAllActions());
				ChangeToStandardFaction(oKor37_bridge3, 5);
			}
			if (GetIsObjectValid(oKor37_bridge4)) {
				CancelCombat(oKor37_bridge4);
				AssignCommand(oKor37_bridge4, ClearAllEffects());
				AssignCommand(oKor37_bridge4, ClearAllActions());
				ChangeToStandardFaction(oKor37_bridge4, 5);
			}
			SetGlobalFadeIn(1.0, 1.0, 0.0, 0.0, 0.0);
			UT_NPC_InitConversation("kor37_leverscene", "", OBJECT_INVALID);
		}
	}
}
