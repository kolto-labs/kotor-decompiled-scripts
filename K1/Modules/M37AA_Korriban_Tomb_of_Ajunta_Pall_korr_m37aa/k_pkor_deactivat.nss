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
			object object12 = GetObjectByTag("kor37_bridge1", 0);
			object object14 = GetObjectByTag("kor37_bridge2", 0);
			object object16 = GetObjectByTag("kor37_bridge3", 0);
			object object18 = GetObjectByTag("kor37_bridge4", 0);
			if (GetIsObjectValid(object12)) {
				CancelCombat(object12);
				AssignCommand(object12, ClearAllEffects());
				AssignCommand(object12, ClearAllActions());
				ChangeToStandardFaction(object12, 5);
			}
			if (GetIsObjectValid(object14)) {
				CancelCombat(object14);
				AssignCommand(object14, ClearAllEffects());
				AssignCommand(object14, ClearAllActions());
				ChangeToStandardFaction(object14, 5);
			}
			if (GetIsObjectValid(object16)) {
				CancelCombat(object16);
				AssignCommand(object16, ClearAllEffects());
				AssignCommand(object16, ClearAllActions());
				ChangeToStandardFaction(object16, 5);
			}
			if (GetIsObjectValid(object18)) {
				CancelCombat(object18);
				AssignCommand(object18, ClearAllEffects());
				AssignCommand(object18, ClearAllActions());
				ChangeToStandardFaction(object18, 5);
			}
		}
	}
}
