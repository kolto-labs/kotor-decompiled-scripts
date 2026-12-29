#include "k_inc_switch"

void main() {
	int int1 = GetUserDefinedEventNumber();
	switch (int1) {
		case 4001:
			{
				object oHandmaiden = GetObjectByTag("Handmaiden", 0);
				object oPC = GetFirstPC();
				if ((!GetIsObjectValid(oHandmaiden))) {
				return;
				}
				SetLocalBoolean(oHandmaiden, 28, 0);
				SetLocalBoolean(oHandmaiden, 27, 1);
				AssignCommand(oHandmaiden, SurrenderToEnemies());
				CancelCombat(oHandmaiden);
				CancelCombat(GetFirstPC());
				ChangeToStandardFaction(oHandmaiden, 2);
				ChangeToStandardFaction(oPC, 2);
				NoClicksFor(1.2);
				SetMinOneHP(oPC, 0);
				SetMinOneHP(oHandmaiden, 0);
				effect efHeal = EffectHeal((GetMaxHitPoints(oPC) - GetCurrentHitPoints(oPC)));
				ApplyEffectToObject(0, efHeal, oPC, 0.0);
				effect effect3 = EffectHeal((GetMaxHitPoints(oHandmaiden) - GetCurrentHitPoints(oHandmaiden)));
				ApplyEffectToObject(0, effect3, oHandmaiden, 0.0);
				DelayCommand(1.1, AssignCommand(oHandmaiden, ActionStartConversation(oPC, "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
				object oWp_gspawn_handmaiden = GetObjectByTag("wp_gspawn_handmaiden", 0);
				DelayCommand(1.5, AssignCommand(oHandmaiden, ActionMoveToLocation(GetLocation(oWp_gspawn_handmaiden), 0)));
				DelayCommand(1.5, AssignCommand(oHandmaiden, ActionDoCommand(SetFacing(GetFacing(oWp_gspawn_handmaiden)))));
				SetForfeitConditions(0);
				object oCargoDoor = GetObjectByTag("CargoDoor", 0);
				AssignCommand(oCargoDoor, ActionOpenDoor(oCargoDoor));
			}
			break;
		case 1:
			DelayCommand(1.0, ExecuteScript("a_holoworld", GetFirstPC(), 0xFFFFFFFF));
			break;
	}
}
