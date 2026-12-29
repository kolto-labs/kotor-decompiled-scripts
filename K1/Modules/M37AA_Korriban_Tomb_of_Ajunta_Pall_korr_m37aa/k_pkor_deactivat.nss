#include "k_inc_utility"

void main() {
	object oNPC = GetPartyMemberByIndex(0);
	SetGlobalBoolean("KOR_DROID_NOSTUN", 0);
	if (GetExitingObject() == oNPC) {
		if (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02)) {
			UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, 1);
			object oKor37_bridge1 = GetObjectByTag("kor37_bridge1", 0);
			object oKor37_bridge2 = GetObjectByTag("kor37_bridge2", 0);
			object oKor37_bridge3 = GetObjectByTag("kor37_bridge3", 0);
			object oKor37_bridge4 = GetObjectByTag("kor37_bridge4", 0);
			if ((((!GetIsDead(oKor37_bridge1)) || (!GetIsDead(oKor37_bridge2))) || (!GetIsDead(oKor37_bridge3))) || (!GetIsDead(oKor37_bridge4))) {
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
			object oTarget = GetObjectByTag("kor37_bridge1", 0);
			object oTarget2 = GetObjectByTag("kor37_bridge2", 0);
			object oTarget3 = GetObjectByTag("kor37_bridge3", 0);
			object oTarget4 = GetObjectByTag("kor37_bridge4", 0);
			if (GetIsObjectValid(oTarget)) {
				CancelCombat(oTarget);
				AssignCommand(oTarget, ClearAllEffects());
				AssignCommand(oTarget, ClearAllActions());
				ChangeToStandardFaction(oTarget, 5);
			}
			if (GetIsObjectValid(oTarget2)) {
				CancelCombat(oTarget2);
				AssignCommand(oTarget2, ClearAllEffects());
				AssignCommand(oTarget2, ClearAllActions());
				ChangeToStandardFaction(oTarget2, 5);
			}
			if (GetIsObjectValid(oTarget3)) {
				CancelCombat(oTarget3);
				AssignCommand(oTarget3, ClearAllEffects());
				AssignCommand(oTarget3, ClearAllActions());
				ChangeToStandardFaction(oTarget3, 5);
			}
			if (GetIsObjectValid(oTarget4)) {
				CancelCombat(oTarget4);
				AssignCommand(oTarget4, ClearAllEffects());
				AssignCommand(oTarget4, ClearAllActions());
				ChangeToStandardFaction(oTarget4, 5);
			}
		}
	}
}
