// Reconstructed Secret Academy circle routines. The original debug text names k_inc_262.
#include "k_inc_generic"

void RestoreCircleParty() {
	int nIndex;
	string sTag;
	int nNPC;
	object oMember;
	nIndex = 0;
	while ((nIndex < GetGlobalNumber("403DXN_Battle_CNPCs"))) {
		nNPC = GetGlobalNumber(("403DXN_Battle_CNPC" + IntToString(nIndex)));
		switch (nNPC) {
			case 4:
				sTag = "handmaiden";
				break;
			case 3:
				sTag = "g0t0";
				break;
			case 2:
				sTag = "mand";
				break;
			case 1:
				sTag = "BaoDur";
				break;
			case 5:
				sTag = "hk47";
				break;
			case 0:
				sTag = "atton";
				break;
			case 6:
				sTag = "kreia";
				break;
			case 8:
				sTag = "t3m4";
				break;
			case 9:
				sTag = "visas";
				break;
			case 7:
				sTag = "mira";
				break;
			case 10:
				sTag = "hanharr";
				break;
			case 11:
				sTag = "disciple";
				break;
		}
		oMember = GetObjectByTag(sTag, 0);
		AddPartyMember(nNPC, oMember);
		SetCommandable(1, oMember);
		ChangeToStandardFaction(oMember, 2);
		AssignCommand(oMember, ClearAllActions());
		AssignCommand(oMember, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 0));
		AurPostString(("Restoring Party Member " + GetTag(oMember)), 5, (3 + nIndex), 5.0);
		(nIndex++);
	}
}

void ResetDojoSister(object oSister, object oWaypoint) {
	DelayCommand(2.0, ApplyEffectToObject(0, EffectHeal((GetMaxHitPoints(oSister) - GetCurrentHitPoints(oSister))), oSister, 0.0));
	ChangeToStandardFaction(oSister, 5);
	AssignCommand(oSister, ClearAllActions());
	DelayCommand(1.0, AssignCommand(oSister, ClearAllActions()));
	DelayCommand(1.2, AssignCommand(oSister, ActionForceMoveToObject(oWaypoint, 0, 1.0, 30.0)));
	DelayCommand(1.2, AssignCommand(oSister, ActionDoCommand(SetFacing(GetFacing(oWaypoint)))));
}

object FinishDojoFight(int bWon) {
	object oSisterDojo;
	object oSisterWaypoint = GetObjectByTag("wp_dojo_sister1", 0);
	object oPC = GetFirstPC();
	int nUnused;
	SetMinOneHP(oPC, 0);
	oSisterDojo = GetObjectByTag("SisterDojo", 0);
	ResetDojoSister(oSisterDojo, oSisterWaypoint);
	DelayCommand(1.1, AssignCommand(oSisterDojo, ActionStartConversation(oPC, "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
	if ((GetGlobalNumber("262TEL_Echani_Fights") == 4)) {
		int nIndex = 0;
		nIndex = 0;
		while ((nIndex < 1)) {
			{
				object oDojo = GetObjectByTag("Dojo", nIndex);
				oSisterWaypoint = GetObjectByTag(("wp_dojo_sister" + IntToString(GetLocalNumber(OBJECT_SELF, 15))), 0);
				ResetDojoSister(oDojo, oSisterWaypoint);
			}
			(nIndex++);
		}
	}
	else {
		if ((GetGlobalNumber("262TEL_Echani_Fights") == 5)) {
			int nIndex = 0;
			nIndex = 0;
			while ((nIndex < 4)) {
				{
					object oDojo = GetObjectByTag("Dojo", nIndex);
					oSisterWaypoint = GetObjectByTag(("wp_dojo_sister" + IntToString(GetLocalNumber(OBJECT_SELF, 15))), 0);
					ResetDojoSister(oDojo, oSisterWaypoint);
				}
				(nIndex++);
			}
		}
	}
	SetForfeitConditions(0);
	RestoreCircleParty();
	return oSisterDojo;
}

void Circle_Win() {
	object oSister = FinishDojoFight(1);
	object oPC = GetFirstPC();
	int nFights = GetGlobalNumber("262TEL_Echani_Fights");
	SetLocalBoolean(oSister, 31, 1);
	SetGlobalNumber("262TEL_Echani_Fights", (nFights + 1));
	AurPostString(("Victory! " + IntToString((nFights + 1))), 5, 5, 5.0);
}

void Circle_Lose() {
	AurPostString("k_inc_262: Circle_Lose", 5, 5, 3.0);
	object oSister = FinishDojoFight(0);
	object oPC = GetFirstPC();
	SetLocalBoolean(oSister, 40, 1);
	SetLocalBoolean(oSister, 50, 0);
	SetLocalBoolean(oSister, 51, 1);
	SetLocalBoolean(oSister, 52, 0);
	if ((GetGlobalNumber("262TEL_Echani_Fights") == 5)) {
		SetLocalBoolean(oSister, 35, 1);
	}
}
