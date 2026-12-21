#include "k_inc_262"

void main() {
	object oExiting = GetExitingObject();
	object oOpponent;
	object oSisterDojo = GetObjectByTag("SisterDojo", 0);
	if (GetLocalBoolean(oSisterDojo, 30)) {
		AurPostString("Yo...", 5, 7, 5.0);
		if (GetIsPC(oExiting)) {
			SetLocalBoolean(oSisterDojo, 31, 0);
			FinishDojoFight(0);
			SetLocalBoolean(oSisterDojo, 45, 0);
			AssignCommand(oSisterDojo, SurrenderToEnemies());
			CancelCombat(GetFirstPC());
			ChangeToStandardFaction(oSisterDojo, 5);
			AssignCommand(oSisterDojo, NoClicksFor(1.2));
			object oWp_dojo_handmaiden1 = GetObjectByTag("wp_dojo_handmaiden1", 0);
			DelayCommand(1.0, AssignCommand(oSisterDojo, ActionStartConversation(oExiting, "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
			DelayCommand(1.2, AssignCommand(oSisterDojo, ActionMoveToObject(oWp_dojo_handmaiden1, 0, 1.0)));
			DelayCommand(1.2, AssignCommand(oSisterDojo, ActionDoCommand(SetFacing(GetFacing(oWp_dojo_handmaiden1)))));
			Circle_Lose();
		}
		else {
			if (((GetTag(oExiting) != "SisterDojo") && (GetTag(oExiting) != "Dojo"))) {
				return;
			}
			oOpponent = oExiting;
			if ((!GetLocalBoolean(oOpponent, 46))) {
				return;
			}
			SetLocalBoolean(oOpponent, 46, 0);
			GiveXPToCreature(GetFirstPC(), ((GetLevelByPosition(1, oOpponent) - 1) * 50));
			AssignCommand(oOpponent, SurrenderToEnemies());
			AssignCommand(oOpponent, NoClicksFor(1.2));
			ChangeToStandardFaction(oOpponent, 5);
			if ((GetGlobalNumber("262TEL_Echani_Fights") >= 4)) {
				object oWp_dojo_sister1_defeat;
				if ((GetTag(oOpponent) == "SisterDojo")) {
					oWp_dojo_sister1_defeat = GetObjectByTag("wp_dojo_sister1_defeat", 0);
				}
				else {
					oWp_dojo_sister1_defeat = GetObjectByTag(("wp_dojo_sister" + IntToString(GetLocalNumber(oOpponent, 15))), 0);
				}
				IncrementGlobalNumber("262TEL_Echani_Killed", 1);
				DelayCommand(5.0, AssignCommand(oOpponent, ClearAllActions()));
				DelayCommand(5.0, AssignCommand(oOpponent, ActionForceMoveToObject(oWp_dojo_sister1_defeat, 0, 1.0, 30.0)));
				DelayCommand(5.0, AssignCommand(oOpponent, ActionDoCommand(SetFacing(GetFacing(oWp_dojo_sister1_defeat)))));
				int nGlobal = GetGlobalNumber("262TEL_Echani_Killed");
				if (((GetGlobalNumber("262TEL_Echani_Fights") == 4) && (nGlobal == 2))) {
					Circle_Win();
				}
				else {
					if (((GetGlobalNumber("262TEL_Echani_Fights") == 5) && (nGlobal == 5))) {
						Circle_Win();
					}
				}
			}
			else {
				Circle_Win();
			}
		}
	}
}
