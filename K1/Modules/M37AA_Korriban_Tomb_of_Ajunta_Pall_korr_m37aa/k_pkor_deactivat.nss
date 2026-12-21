#include "k_inc_utility"

void main() {
	object oNPC = GetPartyMemberByIndex(0);
	SetGlobalBoolean("KOR_DROID_NOSTUN", 0);
	if ((GetExitingObject() == oNPC)) {
		if ((!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02))) {
			UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, 1);
			object oKor37_bridge1 = GetObjectByTag("kor37_bridge1", 0);
			object oKor37_bridge2 = GetObjectByTag("kor37_bridge2", 0);
			object oKor37_bridge3 = GetObjectByTag("kor37_bridge3", 0);
			object oKor37_bridge4 = GetObjectByTag("kor37_bridge4", 0);
			if (((((!GetIsDead(oKor37_bridge1)) || (!GetIsDead(oKor37_bridge2))) || (!GetIsDead(oKor37_bridge3))) || (!GetIsDead(oKor37_bridge4)))) {
				SetGlobalFadeOut(0.1, 2.0, 0.0, 0.0, 0.0);
				CancelCombat(oKor37_bridge1);
				CancelCombat(oKor37_bridge2);
				CancelCombat(oKor37_bridge3);
				CancelCombat(oKor37_bridge4);
				UT_NPC_InitConversation("kor37_deactscene", "", OBJECT_INVALID);
				DelayCommand(2.0, SetGlobalFadeIn(0.0, 1.0, 0.0, 0.0, 0.0));
			}
		}
		else {
			object oBridge1 = GetObjectByTag("kor37_bridge1", 0);
			object oBridge2 = GetObjectByTag("kor37_bridge2", 0);
			object oBridge3 = GetObjectByTag("kor37_bridge3", 0);
			object oBridge4 = GetObjectByTag("kor37_bridge4", 0);
			if (GetIsObjectValid(oBridge1)) {
				CancelCombat(oBridge1);
				AssignCommand(oBridge1, ClearAllEffects());
				AssignCommand(oBridge1, ClearAllActions());
				ChangeToStandardFaction(oBridge1, 5);
			}
			if (GetIsObjectValid(oBridge2)) {
				CancelCombat(oBridge2);
				AssignCommand(oBridge2, ClearAllEffects());
				AssignCommand(oBridge2, ClearAllActions());
				ChangeToStandardFaction(oBridge2, 5);
			}
			if (GetIsObjectValid(oBridge3)) {
				CancelCombat(oBridge3);
				AssignCommand(oBridge3, ClearAllEffects());
				AssignCommand(oBridge3, ClearAllActions());
				ChangeToStandardFaction(oBridge3, 5);
			}
			if (GetIsObjectValid(oBridge4)) {
				CancelCombat(oBridge4);
				AssignCommand(oBridge4, ClearAllEffects());
				AssignCommand(oBridge4, ClearAllActions());
				ChangeToStandardFaction(oBridge4, 5);
			}
		}
	}
}
