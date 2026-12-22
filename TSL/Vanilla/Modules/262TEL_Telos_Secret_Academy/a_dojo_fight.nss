#include "k_inc_dojo"
#include "k_inc_utility"

void StartDojoFight(object oSister) {
	DelayCommand(0.5, AssignCommand(oSister, ActionAttack(GetFirstPC(), 0)));
	DelayCommand(0.5, ChangeToStandardFaction(oSister, 1));
	DelayCommand(0.6, GN_TelosDetermineCombatRound(OBJECT_INVALID));
	DelayCommand(0.2, SetLocalBoolean(oSister, 46, 1));
	DelayCommand(0.2, SetLocalBoolean(oSister, 45, 1));
	SetMinOneHP(oSister, 1);
}

void StopDojoFight() {
	GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1);
	ClearAllActions();
}

void main() {
	RestoreDojoParty();
	object oPC = GetFirstPC();
	object oSisterDojo;
	object oPartyMember;
	int nFights = GetGlobalNumber("262TEL_Echani_Fights");
	int nMode = GetScriptParameter(1);
	int nPartyIndex;
	int nNPC;
	if ((nMode == 4)) {
		SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
		SetGlobalFadeIn(0.5, 2.0, 0.0, 0.0, 0.0);
		AssignCommand(GetFirstPC(), ClearAllEffects());
		GiveItem(GetItemInSlot(1, oPC), oPC);
		int nSpawnIndex = 0;
		nSpawnIndex = 0;
		while ((nSpawnIndex < 4)) {
			{
				object oSister = CreateObject(1, "p_handmaiden010", GetLocation(GetObjectByTag(("wp_dojo_sister" + IntToString((nSpawnIndex + 2))), 0)), 0);
				SetLocalNumber(oSister, 15, (nSpawnIndex + 2));
			}
			(nSpawnIndex++);
		}
		return;
	}
	else {
		if ((nMode == 5)) {
			SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
			SetGlobalFadeIn(0.5, 2.0, 0.0, 0.0, 0.0);
			int nRemoveIndex = 0;
			nRemoveIndex = 0;
			while ((nRemoveIndex < 4)) {
				DestroyObject(GetObjectByTag("Dojo", (3 - nRemoveIndex)), 0.0, 1, 0.0, 0);
				(nRemoveIndex++);
			}
			return;
		}
		else {
			if ((nMode == 6)) {
				SetLocalBoolean(OBJECT_SELF, 30, 0);
				SetLocalBoolean(OBJECT_SELF, 31, 0);
				object oDojo = GetObjectByTag("Dojo", 0);
				if ((!GetIsObjectValid(oDojo))) {
					SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
					SetGlobalFadeIn(0.5, 2.0, 0.0, 0.0, 0.0);
					int nRespawnIndex = 0;
					nRespawnIndex = 0;
					while ((nRespawnIndex < 4)) {
						{
							object oNewSister = CreateObject(1, "p_handmaiden010", GetLocation(GetObjectByTag(("wp_dojo_sister" + IntToString((nRespawnIndex + 2))), 0)), 0);
							SetLocalNumber(oNewSister, 15, (nRespawnIndex + 2));
						}
						(nRespawnIndex++);
					}
				}
				return;
			}
			else {
				if ((nMode == 7)) {
					if ((!GetLocalBoolean(OBJECT_SELF, 21))) {
						SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
						SetGlobalFadeIn(0.5, 2.0, 0.0, 0.0, 0.0);
						int nCleanupIndex = 0;
						nCleanupIndex = 0;
						while ((nCleanupIndex < 4)) {
							DestroyObject(GetObjectByTag("Dojo", (3 - nCleanupIndex)), 0.0, 1, 0.0, 0);
							(nCleanupIndex++);
						}
						SetLocalBoolean(OBJECT_SELF, 21, 1);
					}
					return;
				}
			}
		}
	}
	SetGlobalNumber("403DXN_Battle_CNPCs", (GetPartyMemberCount() - 1));
	nPartyIndex = 0;
	oPC = GetFirstPC();
	while ((GetPartyMemberCount() > 1)) {
		nNPC = 0;
		while ((nNPC <= 12)) {
			if (IsNPCPartyMember(nNPC)) {
				oPartyMember = GetNextPC();
				AurPostString(("NPC: " + GetTag(oPartyMember)), 5, (5 + nPartyIndex), 5.0);
				SetGlobalNumber(("403DXN_Battle_CNPC" + IntToString(nPartyIndex)), nNPC);
				RemovePartyMember(nNPC);
				AssignCommand(oPartyMember, StopDojoFight());
				ChangeToStandardFaction(oPartyMember, 5);
				AssignCommand(oPartyMember, ClearAllActions());
				AssignCommand(GetFirstPC(), ClearAllEffects());
				AssignCommand(oPartyMember, ActionJumpToObject(GetWaypointByTag(("wp_dojo_npc" + IntToString((nPartyIndex + 1)))), 1));
				AssignCommand(oPartyMember, ActionDoCommand(SetCommandable(0, oPartyMember)));
				(nPartyIndex++);
			}
			(nNPC++);
		}
	}
	SetMinOneHP(oPC, 1);
	switch (nMode) {
		case 0:
			SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
			SetGlobalFadeIn(0.5, 2.0, 0.0, 0.0, 0.0);
			oSisterDojo = GetObjectByTag("SisterDojo", 0);
			AssignCommand(oSisterDojo, ClearAllActions());
			AssignCommand(oSisterDojo, ActionJumpToObject(GetObjectByTag("wp_dojo_sister1", 0), 1));
			AssignCommand(oPC, ClearAllActions());
			AssignCommand(oPC, ActionJumpToObject(GetObjectByTag("wp_dojo_pc", 0), 1));
			GiveItem(GetItemInSlot(1, oPC), oPC);
			DelayCommand(1.9, StartDojoFight(oSisterDojo));
			break;
		case 1:
			SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
			SetGlobalFadeIn(0.5, 2.0, 0.0, 0.0, 0.0);
			oSisterDojo = GetObjectByTag("SisterDojo", 0);
			AssignCommand(oSisterDojo, ClearAllActions());
			AssignCommand(oSisterDojo, ActionJumpToObject(GetObjectByTag("wp_dojo_sister1", 0), 1));
			AssignCommand(oPC, ClearAllActions());
			AssignCommand(oPC, ActionJumpToObject(GetObjectByTag("wp_dojo_pc", 0), 1));
			GiveItem(GetItemInSlot(1, oPC), oPC);
			DelayCommand(1.9, StartDojoFight(oSisterDojo));
			{
				int nOpponent = 0;
				nOpponent = 0;
				while ((nOpponent < 1)) {
				{
					object oOpponent = GetObjectByTag("Dojo", nOpponent);
					AssignCommand(oOpponent, ClearAllActions());
					AssignCommand(oOpponent, ActionJumpToObject(GetObjectByTag(("wp_dojo_sister_fight" + IntToString((nOpponent + 1))), 0), 1));
					DelayCommand(1.9, StartDojoFight(oOpponent));
				}
					(nOpponent++);
				}
			}
			break;
		case 2:
			SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
			SetGlobalFadeIn(0.5, 2.0, 0.0, 0.0, 0.0);
			oSisterDojo = GetObjectByTag("SisterDojo", 0);
			AssignCommand(oSisterDojo, ClearAllActions());
			AssignCommand(oSisterDojo, ActionJumpToObject(GetObjectByTag("wp_dojo_sister1", 0), 1));
			AssignCommand(oPC, ClearAllActions());
			AssignCommand(oPC, ActionJumpToObject(GetObjectByTag("wp_dojo_pc", 0), 1));
			GiveItem(GetItemInSlot(1, oPC), oPC);
			DelayCommand(1.9, StartDojoFight(oSisterDojo));
			{
				int nSister = 0;
				nSister = 0;
				while ((nSister < 4)) {
				{
					object oFighter = GetObjectByTag("Dojo", nSister);
					AssignCommand(oFighter, ClearAllActions());
					AssignCommand(oFighter, ActionJumpToObject(GetObjectByTag(("wp_dojo_sister_fight" + IntToString((nSister + 1))), 0), 1));
					DelayCommand(1.9, StartDojoFight(oFighter));
				}
					(nSister++);
				}
			}
			break;
	}
	SetGlobalNumber("262TEL_Echani_Killed", 0);
}
