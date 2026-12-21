#include "k_inc_man_early"

void RestoreCompanionAI() {
	int int1;
	object oNPC;
	int1 = 0;
	while ((int1 <= 2)) {
		oNPC = GetPartyMemberByIndex(int1);
		if ((GetIsObjectValid(oNPC) && (GetFirstPC() != oNPC))) {
			ExecuteScript("k_pman_aion", oNPC, 0xFFFFFFFF);
		}
		(int1++);
	}
}

void RemoveJuhaniEffect(object objectParam1) {
	effect efNext;
	int int1;
	if (GetIsObjectValid(objectParam1)) {
		efNext = GetFirstEffect(objectParam1);
		while ((GetIsEffectValid(efNext) && (!int1))) {
			if ((GetEffectCreator(efNext) == OBJECT_SELF)) {
				RemoveEffect(objectParam1, efNext);
				int1 = 1;
			}
			efNext = GetNextEffect(objectParam1);
		}
	}
}

void main() {
	object oNPC = GetPartyMemberByIndex(1);
	object object3 = GetPartyMemberByIndex(2);
	effect effect1 = EffectLinkEffects(EffectCutSceneParalyze(), EffectVisualEffect(2008, 0));
	int int1 = GetUserDefinedEventNumber();
	switch (int1) {
		case 10:
			ClearAllActions();
			ActionPlayAnimation(0, 1.0, 0.1);
			ActionMoveToObject(GetObjectByTag("wp_cut01", 0), 0, 1.0);
			ActionDoCommand(SignalEvent(GetObjectByTag("dan14ac_cutobj02", 0), EventUserDefined(110)));
			ActionDoCommand(SignalEvent(GetObjectByTag("dan14ac_cutobj01", 0), EventUserDefined(0)));
			break;
		case 20:
			ActionWait(1.0);
			ActionEquipMostDamagingMelee(OBJECT_INVALID, 0);
			ActionWait(1.0);
			ActionDoCommand(SignalEvent(GetObjectByTag("dan14ac_cutobj01", 0), EventUserDefined(0)));
			break;
		case 30:
			if (GetIsObjectValid(oNPC)) {
				ActionCastFakeSpellAtObject(29, oNPC, 0);
				ActionDoCommand(ApplyEffectToObject(2, effect1, oNPC, 0.0));
				ActionWait(0.5);
				ActionDoCommand(SignalEvent(GetObjectByTag("dan14ac_cutobj01", 0), EventUserDefined(0)));
			}
			break;
		case 40:
			if (GetIsObjectValid(object3)) {
				ActionCastFakeSpellAtObject(29, object3, 0);
				ActionDoCommand(ApplyEffectToObject(2, effect1, object3, 0.0));
				ActionWait(0.5);
				ActionDoCommand(SignalEvent(GetObjectByTag("dan14ac_cutobj01", 0), EventUserDefined(0)));
			}
			break;
		case 80:
			ChangeToStandardFaction(OBJECT_SELF, 1);
			ClearAllActions();
			DelayCommand(0.2, GN_DetermineCombatRound(GetFirstPC()));
			break;
		case 1003:
			if ((UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_05) == 0)) {
				ClearAllActions();
				GN_DetermineCombatRound(GetFirstPC());
			}
			break;
		case 1006:
			if (((GetCurrentHitPoints(OBJECT_SELF) < 50) && (UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_05) == 0))) {
				UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_05, 1);
				RemoveJuhaniEffect(oNPC);
				RemoveJuhaniEffect(object3);
				RestoreCompanionAI();
				SetGlobalBoolean("DAN_JUHANI_FIGHT", 0);
				SurrenderToEnemies();
				CancelCombat(GetFirstPC());
				CancelCombat(oNPC);
				CancelCombat(object3);
				NoClicksFor(1.2);
				DelayCommand(0.5, SurrenderToEnemies());
				DelayCommand(1.0, ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", ""));
			}
			break;
		case 1007:
			SetGlobalNumber("DAN_JEDI_PLOT", 4);
			SetGlobalNumber("DAN_JUHANI_PLOT", 2);
			{
				object oDan13_groveflee = GetObjectByTag("dan13_groveflee", 0);
				if (GetIsObjectValid(oDan13_groveflee)) {
					DestroyObject(oDan13_groveflee, 0.0, 0, 0.0);
				}
			}
			break;
	}
}
