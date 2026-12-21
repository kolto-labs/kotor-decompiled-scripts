#include "k_inc_switch"
#include "k_inc_circle"

void main() {
	int nUser = GetUserDefinedEventNumber();
	switch (nUser) {
		case 4001:
			{
				object oNpc_mandy_sarge = GetObjectByTag("npc_mandy_sarge", 0);
				if ((!GetIsObjectValid(oNpc_mandy_sarge))) {
				return;
				}
				SetLocalBoolean(oNpc_mandy_sarge, 40, 1);
				object oOpponent = CircleCommon(0);
				AssignCommand(oOpponent, SurrenderToEnemies());
				CancelCombat(GetFirstPC());
				ChangeToStandardFaction(oOpponent, 5);
				NoClicksFor(1.2);
				DelayCommand(1.5, AssignCommand(oNpc_mandy_sarge, ActionStartConversation(GetFirstPC(), "", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
			}
			break;
		case 4444:
			if (((GetGlobalNumber("403DXN_Sith_Attack") == 0) || (GetGlobalNumber("403DXN_Sith_Attack") == 5))) {
				return;
			}
			{
				object oAreaObject = GetFirstObjectInArea(GetArea(GetFirstPC()), 1);
				int nAssassins405 = 0;
				int nAssassins406 = 0;
				while (GetIsObjectValid(oAreaObject)) {
				if ((GetTag(oAreaObject) == "sith_ass_405")) {
					(nAssassins405++);
				}
				else {
					if ((GetTag(oAreaObject) == "sith_ass_406")) {
						(nAssassins406++);
					}
				}
				oAreaObject = GetNextObjectInArea(GetArea(GetFirstPC()), 1);
				}
				if ((nAssassins405 <= 1)) {
				string sSpawn405 = ("sp_sith_rand" + IntToString((Random(3) + 1)));
					CreateObject(1, "sith_ass_405", GetLocation(GetObjectByTag(sSpawn405, 0)), 0);
				}
				if ((nAssassins406 <= 1)) {
				int nLocal = GetLocalNumber(GetArea(GetFirstPC()), 25);
				if (((nLocal > 0) && (nLocal < 20))) {
					string sSpawn406 = ("sp_sith2_rand" + IntToString((Random(2) + 1)));
					CreateObject(1, "sith_ass_406", GetLocation(GetObjectByTag(sSpawn406, 0)), 0);
					SetLocalNumber(GetArea(GetFirstPC()), 25, (nLocal - 1));
				}
				else {
					if ((nLocal == 0)) {
						if ((nAssassins406 == 0)) {
							DelayCommand(1.0, SignalEvent(OBJECT_SELF, EventUserDefined(4445)));
						}
					}
				}
				}
				float fDelay = IntToFloat((Random(5) + 5));
				DelayCommand(fDelay, SignalEvent(OBJECT_SELF, EventUserDefined(4444)));
			}
			break;
		case 4445:
			SetLocalNumber(GetArea(GetFirstPC()), 25, 20);
			{
				object oCircleMandalorian = GetObjectByTag("npc_mandy_sarge", 0);
				AssignCommand(oCircleMandalorian, ClearAllActions());
				AssignCommand(oCircleMandalorian, ActionMoveToObject(GetObjectByTag("wp_sith_search1", 0), 1, 1.0));
				oCircleMandalorian = GetObjectByTag("npc_bralor", 0);
				AssignCommand(oCircleMandalorian, ClearAllActions());
				AssignCommand(oCircleMandalorian, ActionMoveToObject(GetObjectByTag("wp_sith_search2", 0), 1, 1.0));
				oCircleMandalorian = GetObjectByTag("npc_davrel", 0);
				AssignCommand(oCircleMandalorian, ClearAllActions());
				AssignCommand(oCircleMandalorian, ActionMoveToObject(GetObjectByTag("wp_sith_search3", 0), 1, 1.0));
				oCircleMandalorian = GetObjectByTag("npc_kelborn", 0);
				AssignCommand(oCircleMandalorian, ClearAllActions());
				AssignCommand(oCircleMandalorian, ActionMoveToObject(GetObjectByTag("wp_sith_search4", 0), 1, 1.0));
				oCircleMandalorian = GetObjectByTag("npc_tagren", 0);
				AssignCommand(oCircleMandalorian, ClearAllActions());
				AssignCommand(oCircleMandalorian, ActionMoveToObject(GetObjectByTag("wp_sith_search5", 0), 1, 1.0));
				oCircleMandalorian = GetObjectByTag("CircleMandalorian", 0);
				AssignCommand(oCircleMandalorian, ClearAllActions());
				AssignCommand(oCircleMandalorian, ActionMoveToObject(GetObjectByTag("wp_sith_search6", 0), 1, 1.0));
				oCircleMandalorian = GetObjectByTag("CircleMandalorian", 1);
				AssignCommand(oCircleMandalorian, ClearAllActions());
				AssignCommand(oCircleMandalorian, ActionMoveToObject(GetObjectByTag("wp_sith_search7", 0), 1, 1.0));
			}
			break;
	}
}
